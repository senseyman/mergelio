import 'dart:convert';

import '../../domain/forge/conversation.dart';
import '../../domain/forge/ci_log.dart';
import '../../domain/forge/forge.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/pull_request_proposal.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_host.dart';
import '../../domain/forge/models.dart';
import '../../domain/forge/review_comments.dart';
import 'etag_cache.dart';
import 'forge_http.dart';
import 'gitlab_parse.dart';
import 'link_header.dart';

/// Access to one project on gitlab.com or a self-managed GitLab: every read,
/// and the merge request writes a person has chosen to allow.
class GitlabForge implements Forge, ForgeActions {
  @override
  final ForgeHost host;

  final ForgeHttp _http;
  final EtagCache _cache;

  /// Upper bound on pages followed for one list — a backstop, not the usual
  /// reason paging ends. Without it a project with thousands of open requests
  /// could spend a whole session's budget filling one sidebar section.
  final int maxPages;

  GitlabForge({
    required this.host,
    required ForgeHttp http,
    EtagCache? cache,
    this.maxPages = 5,
  }) : // The public parameter is named for callers; the field stays
       // private, so this cannot become an initializing formal.
       // ignore: prefer_initializing_formals
       _http = http,
       _cache = cache ?? EtagCache();

  /// The largest page GitLab serves; asking for more is silently clamped.
  static const _maxPerPage = 100;

  /// One API url for this project.
  ///
  /// GitLab addresses a project by its full path as a single escaped path
  /// segment (`group%2Fsub%2Fapp`). Neither `Uri.https` nor `pathSegments`
  /// can express that: the first escapes the percent sign again, the second
  /// turns the escaped slashes back into separators. Building the string and
  /// parsing it is what leaves exactly one level of escaping on the wire.
  Uri _projectUrl(
    String path, [
    Map<String, String> query = const {},
    int perPage = _maxPerPage,
  ]) =>
      Uri.parse(
        '${host.server.apiBase}/projects'
        '/${Uri.encodeComponent(host.projectPath)}$path',
      ).replace(
        queryParameters: {
          'per_page': '${perPage.clamp(1, _maxPerPage)}',
          ...query,
        },
      );

  /// Characters git forbids in a ref, plus a few that would change the shape
  /// of the url the ref is spliced into.
  static final _unusableInRef = RegExp(r'''[\x00-\x20\x7f~^:?*%#\[\]\\"<>|]''');

  /// Refuses a ref that cannot safely become part of a url.
  ///
  /// It rejects rather than rewrites: a caller must never be able to mistake
  /// this for a sanitiser and use a "cleaned" value that never existed.
  /// Escaping already makes a `..` inert here, but a ref carrying one is
  /// broken in a way worth refusing rather than asking the forge about.
  void _rejectUnusableRef(String ref) {
    final segments = ref.split('/');
    if (ref.isEmpty ||
        _unusableInRef.hasMatch(ref) ||
        segments.any((s) => s.isEmpty || s == '.' || s == '..')) {
      // The detail is fixed text: it is echoed verbatim by toString(), so the
      // ref itself must not appear in it.
      throw const ForgeMalformed('refusing an unusable ref');
    }
  }

  Object? _decode(String body) {
    try {
      return jsonDecode(body);
    } on FormatException {
      // Fixed text: the detail is echoed verbatim, so no part of the body
      // may appear in it.
      throw const ForgeMalformed('response was not valid json');
    }
  }

  /// Reads pages until [limit] usable rows are in hand or [maxPages] is
  /// reached, concatenating the decoded lists.
  ///
  /// The result's `cut` is true when rows were left behind: paging reached
  /// [maxPages] while the last response still linked to a further page, or a
  /// response named a next page on a host this caller will not follow.
  /// Ending on [limit] is not a cut: the caller asked for no more than it
  /// got.
  Future<({List<Object?> items, bool cut})> _readList(
    Uri url, {
    required int limit,
    required int Function(List<Object?>) usableCount,
  }) async {
    final items = <Object?>[];
    Uri? next = url;
    var cut = false;
    for (var page = 0; page < maxPages && next != null; page++) {
      final response = await _http.get(next, ifNoneMatch: _cache.etagFor(next));
      final String body;
      final String? link;
      if (response.notModified) {
        final cached = _cache.bodyFor(next);
        if (cached == null) {
          throw const ForgeMalformed('cache miss on a revalidated response');
        }
        body = cached;
        // A 304 may omit the Link header; the page's own is still current,
        // since the validator just said nothing about the page changed.
        link = response.headers['link'] ?? _cache.linkFor(next);
      } else {
        link = response.headers['link'];
        _cache.store(next, response.etag, response.body, link: link);
        body = response.body;
      }
      final decoded = _decode(body);
      if (decoded is List) items.addAll(decoded);
      if (usableCount(items) >= limit) break;
      final requested = next;
      next = nextPageUrl(link, requestedFrom: requested);
      // Rows were left behind when the last page the loop may fetch still
      // links onward, or when the forge named a next page this caller
      // refuses to follow — the refusal protects the token, but the rows
      // past it are just as missing.
      if ((page == maxPages - 1 && next != null) ||
          (next == null && hasNextLink(link))) {
        cut = true;
      }
    }
    return (items: items, cut: cut);
  }

  Uri _mergeRequestsUrl(Map<String, String> query, int limit) => _projectUrl(
    '/merge_requests',
    {'state': 'opened', 'order_by': 'updated_at', 'sort': 'desc', ...query},
    limit,
  );

  @override
  Future<List<PullRequest>> pullRequests({int limit = 50}) async {
    final items = (await _readList(
      _mergeRequestsUrl(const {}, limit),
      limit: limit,
      usableCount: (items) => parseMergeRequests(items).length,
    )).items;
    return parseMergeRequests(items).take(limit).toList(growable: false);
  }

  @override
  Future<List<PullRequest>> pullRequestsForBranch(
    String branch, {
    int limit = 50,
  }) async {
    final items = (await _readList(
      _mergeRequestsUrl({'source_branch': branch}, limit),
      limit: limit,
      usableCount: (items) => parseMergeRequests(items).length,
    )).items;
    return parseMergeRequests(items).take(limit).toList(growable: false);
  }

  @override
  Future<PullRequestDetail> pullRequest(int number) {
    // Checked before anything goes out, and thrown rather than returned as a
    // failed future, so a bad number is a caller's bug and never a request.
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readMergeRequest(number);
  }

  Future<PullRequestDetail> _readMergeRequest(int number) async {
    // Addressed by iid, the number a person sees; the global id would name a
    // different merge request.
    final url = Uri.parse(
      '${host.server.apiBase}/projects'
      '/${Uri.encodeComponent(host.projectPath)}/merge_requests/$number',
    );
    final body = await fetchWithCache(_http, _cache, url);
    final detail = parseMergeRequestDetail(_decode(body));
    // The number decides which ref is fetched and which page a link opens,
    // so an answer about another request cannot stand in for this one.
    if (detail == null || detail.request.number != number) {
      throw const ForgeMalformed('response did not describe the request');
    }
    return detail;
  }

  @override
  Future<ChecksSummary> checksForRef(String ref) async {
    _rejectUnusableRef(ref);
    // A branch name carries slashes that belong to the ref, not to the url,
    // so the ref is one escaped segment for the same reason the project path
    // is.
    final json = await _optionalJson(
      _projectUrl('/repository/commits/${Uri.encodeComponent(ref)}/statuses'),
    );
    return parseCommitStatuses(json);
  }

  /// Reads one url, treating "not visible" as "not configured".
  ///
  /// A commit the token cannot see and a project with no CI are the same
  /// thing to a row: nothing to report, which is not a failure.
  Future<Object?> _optionalJson(Uri url) async {
    try {
      final body = await fetchWithCache(_http, _cache, url);
      return _decode(body);
    } on ForgeNotVisible {
      return null;
    }
  }

  @override
  Future<String?> defaultBranch() async {
    final json = await _optionalJson(_projectUrl(''));
    if (json is! Map) return null;
    final branch = json['default_branch'];
    return branch is String && branch.isNotEmpty ? branch : null;
  }

  @override
  Future<List<Issue>> issues({int limit = 50}) async {
    final List<Object?> items;
    try {
      items = (await _readList(
        _projectUrl('/issues', {
          'state': 'opened',
          'order_by': 'updated_at',
          'sort': 'desc',
        }, limit),
        limit: limit,
        usableCount: (items) => parseGitlabIssues(items).length,
      )).items;
    } on ForgeNotVisible {
      // A project can switch its issue tracker off, and GitLab answers 403
      // or 404 for the endpoint then. It answers the same way for a project
      // this token cannot see at all, and does so deliberately, so the two
      // cannot be told apart here. Reading both as "nothing open" is a
      // trade: a switched-off tracker is reported honestly, and a project
      // the token has no access to shows an empty issues section instead of
      // saying so. The merge-request section has no such ambiguity to
      // absorb, so it still reports that same project as not visible — the
      // two sections can disagree about one project, and that is this catch
      // showing. Every other failure still reaches the caller.
      return const [];
    }
    return parseGitlabIssues(items).take(limit).toList(growable: false);
  }

  @override
  Future<IssueDetail> issue(int number) {
    // Checked before anything goes out, and thrown rather than returned as a
    // failed future, so a bad number is a caller's bug and never a request.
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readIssue(number);
  }

  Future<IssueDetail> _readIssue(int number) async {
    // Addressed by iid, the number a person sees; the global id would name a
    // different issue.
    final url = Uri.parse(
      '${host.server.apiBase}/projects'
      '/${Uri.encodeComponent(host.projectPath)}/issues/$number',
    );
    final body = await fetchWithCache(_http, _cache, url);
    final detail = parseGitlabIssueDetail(_decode(body));
    if (detail == null || detail.issue.number != number) {
      throw const ForgeMalformed('response did not describe the issue');
    }
    return detail;
  }

  @override
  Future<Conversation> pullRequestConversation(int number) {
    // Thrown rather than returned as a failed future, like pullRequest(): a
    // bad number is a caller's bug and never a request.
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readMergeRequestConversation(number);
  }

  @override
  Future<Conversation> issueConversation(int number) {
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readIssueConversation(number);
  }

  /// Reads every discussion page up to [maxPages]; the row limit is
  /// effectively unlimited because every comment matters.
  Future<({List<Object?> items, bool cut})> _readDiscussions(String path) =>
      _readList(
        _projectUrl(path),
        limit: 1 << 30,
        usableCount: (items) => items.length,
      );

  /// Where a list that stopped early leaves the timeline: nothing after its
  /// newest parsed entry can be trusted to be complete. A cut list with no
  /// timed entry yields no cutoff: it is not trimmed, but is still reported
  /// as cut.
  DateTime? _cutTime(bool cut, List<ConversationEntry> entries) =>
      cut ? latestTime(entries) : null;

  Future<Conversation> _readIssueConversation(int number) async {
    // Addressed by iid, the number a person sees.
    final list = await _readDiscussions('/issues/$number/discussions');
    final entries = parseGitlabDiscussions(list.items);
    return assembleConversation(
      entries,
      cutoff: _cutTime(list.cut, entries),
      truncated: list.cut,
    );
  }

  Future<Conversation> _readMergeRequestConversation(int number) async {
    final results = await Future.wait<Object>([
      _readDiscussions('/merge_requests/$number/discussions'),
      _readApprovals(number),
    ]);
    final list = results[0] as ({List<Object?> items, bool cut});
    final verdicts = results[1] as List<ReviewerVerdict>;
    final entries = parseGitlabDiscussions(list.items);
    // Approvals carry no timestamp, so a truncated conversation cannot trim
    // them to its cutoff; they are shown as the current standing.
    return assembleConversation(
      entries,
      verdicts: verdicts,
      cutoff: _cutTime(list.cut, entries),
      truncated: list.cut,
    );
  }

  /// Approvals are best-effort: a project that hides them from this account
  /// still has a readable discussion.
  Future<List<ReviewerVerdict>> _readApprovals(int number) async {
    try {
      final body = await fetchWithCache(
        _http,
        _cache,
        _projectUrl('/merge_requests/$number/approvals'),
      );
      return parseGitlabApprovals(_decode(body));
    } on ForgeNotVisible {
      return const [];
    }
  }

  // ---------------------------------------------------------------------------
  // CI

  /// A commit id, full or abbreviated: the only thing a CI read takes, so
  /// nothing else reaches a URL path.
  static final _commitIdPattern = RegExp(r'^[0-9a-fA-F]{7,64}$');

  /// A job id: forges hand out positive integers.
  static final _jobIdPattern = RegExp(r'^[1-9][0-9]{0,18}$');

  /// The most pipelines, newest refs first, shown for one commit.
  static const _maxPipelinesShown = 5;

  @override
  Future<List<CiRun>> ciRuns(String sha) async {
    if (!_commitIdPattern.hasMatch(sha)) {
      throw const ForgeMalformed('refusing an unusable commit id');
    }
    // Read through the cache: while a pipeline runs these are read again
    // every few seconds, and an unchanged answer costs a 304.
    final list = await fetchWithCache(
      _http,
      _cache,
      _projectUrl('/pipelines', {'sha': sha}, 20),
    );
    // One read per pipeline shown, so only the newest few refs are: a commit
    // behind many merge requests would otherwise cost a read for each.
    final pipelines = newestPipelines(_decode(list)).take(_maxPipelinesShown);
    return [
      for (final p in pipelines)
        parsePipelineRun(
          p,
          _decode(
            await fetchWithCache(
              _http,
              _cache,
              _projectUrl('/pipelines/${p.id}/jobs'),
            ),
          ),
        ),
    ];
  }

  @override
  Future<JobLog> jobLog(String jobId, {int maxChars = kJobLogTail}) async {
    if (!_jobIdPattern.hasMatch(jobId)) {
      throw ArgumentError.value(jobId, 'jobId', 'not a job id');
    }
    final response = await _http.get(_projectApi('/jobs/$jobId/trace'));
    return tailOfLogOffThread(response.body, maxChars: maxChars);
  }

  // ---------------------------------------------------------------------------
  // Writes

  /// One API url for this project, with no paging query: a write names one
  /// thing, and a stray `per_page` on it would only confuse a reader of the
  /// logs. Escaped the same way, and for the same reason, as [_projectUrl].
  Uri _projectApi(String path) => Uri.parse(
    '${host.server.apiBase}/projects'
    '/${Uri.encodeComponent(host.projectPath)}$path',
  );

  /// A discussion id: GitLab's are hex digests. It is spliced into a URL
  /// path, so anything that could change the path's shape is refused.
  static final _discussionId = RegExp(r'^[0-9A-Za-z]+$');

  @override
  Set<ReviewDecision> get reviewDecisions => const {
    // The REST API has no "request changes" verdict to submit.
    ReviewDecision.approve,
  };

  @override
  Future<ForgeWriteAccess> writeAccess() async {
    if (!_http.hasToken) return const WriteNoToken();
    final ForgeHttpResponse response;
    try {
      response = await _http.get(
        Uri.parse('${host.server.apiBase}/personal_access_tokens/self'),
      );
    } on ForgeUnauthenticated {
      return const WriteAllowed(confirmed: false);
    } on ForgeNotVisible {
      // Older instances lack the endpoint, and tokens other than personal
      // ones may not read it. Neither says the token cannot write.
      return const WriteAllowed(confirmed: false);
    }
    final json = _decode(response.body);
    final scopes = json is Map ? json['scopes'] : null;
    if (scopes is! List) return const WriteAllowed(confirmed: false);
    return scopes.contains('api')
        ? const WriteAllowed(confirmed: true)
        : const WriteReadOnly('api');
  }

  @override
  Future<void> commentOnPullRequest(int number, String body) {
    checkWriteNumber(number);
    checkWriteBody(body);
    return _note(number, body);
  }

  Future<void> _note(int number, String body) =>
      _http.post(_projectApi('/merge_requests/$number/notes'), {'body': body});

  @override
  Future<void> replyToThread(int number, String threadId, String body) {
    checkWriteNumber(number);
    if (!_discussionId.hasMatch(threadId)) {
      throw ArgumentError.value(threadId, 'threadId', 'not a discussion id');
    }
    checkWriteBody(body);
    return _http.post(
      _projectApi('/merge_requests/$number/discussions/$threadId/notes'),
      {'body': body},
    );
  }

  @override
  Future<void> submitReview(
    int number, {
    required ReviewDecision decision,
    required String headSha,
    String body = '',
  }) {
    checkWriteNumber(number);
    checkReview(reviewDecisions, decision, headSha, body);
    // Only an approval is offered here; checkReview refused the rest.
    return _approve(number, headSha, body);
  }

  Future<void> _approveOnly(int number, String headSha) async {
    try {
      // The sha makes GitLab refuse the approval if the request moved past
      // the commit the reviewer saw.
      await _http.post(_projectApi('/merge_requests/$number/approve'), {
        'sha': headSha,
      });
    } on ForgeUnauthenticated {
      // GitLab answers 401 to someone who is not an eligible approver, with
      // a token that read this very request a moment ago.
      throw const ForgeForbidden();
    }
  }

  @override
  Future<void> submitLineReview(
    int number, {
    required ReviewDiffRefs diff,
    required List<DraftComment> comments,
    ReviewDecision? decision,
    String body = '',
  }) async {
    checkWriteNumber(number);
    checkLineReview(reviewDecisions, decision, diff, comments, body);
    final forgeDiff = await _diffRefs(number);
    if (forgeDiff == null) {
      throw const ForgeMalformed('merge request without diff refs');
    }
    // A position names the commits it is read between, and a comment placed
    // by line numbers from another diff would sit on the wrong lines. The
    // target's tip may have moved without changing the diff; the fork point
    // and head may not.
    if (forgeDiff.headSha != diff.headSha ||
        forgeDiff.baseSha != diff.baseSha) {
      throw const ForgeDiffMoved();
    }
    final drafts = _projectApi('/merge_requests/$number/draft_notes');
    // Publishing sends every draft this person has on the request, including
    // ones written on GitLab itself, so none may be waiting. It also means
    // any draft found after a failure below is one of these.
    if ((await _draftIds(drafts, perPage: 1)).isNotEmpty) {
      throw const ForgeDraftsPending();
    }
    final approving = decision == ReviewDecision.approve;
    if (approving) await _approveOnly(number, diff.headSha);
    // Drafts, then one publish: GitLab shows the comments together, as a
    // review, and none of them before all are written.
    final made = <int>[];
    try {
      for (final c in comments) {
        made.add(
          await _draftNote(drafts, {
            'note': c.body,
            'position': gitlabPosition(c, forgeDiff),
          }),
        );
      }
      if (body.trim().isNotEmpty) {
        made.add(await _draftNote(drafts, {'note': body}));
      }
      await _http.post(Uri.parse('$drafts/bulk_publish'), const {});
    } on ForgeError catch (e) {
      // Left behind, the drafts would sit unpublished in the person's
      // review on GitLab, and the next attempt would publish them twice. A
      // draft whose create answer gave no id is found by listing.
      final left = {...made};
      try {
        left.addAll(await _draftIds(drafts, perPage: 100));
      } on ForgeError {
        // Fall back to the ones known.
      }
      for (final id in left) {
        try {
          await _http.delete(Uri.parse('$drafts/$id'));
        } on ForgeError {
          // Best effort: the error that matters is the one being reported.
        }
      }
      if (approving) throw ForgeApprovedCommentFailed(e);
      rethrow;
    }
  }

  /// The ids of this person's drafts on the request [drafts] lists.
  Future<List<int>> _draftIds(Uri drafts, {required int perPage}) async {
    final response = await _http.get(
      drafts.replace(queryParameters: {'per_page': '$perPage'}),
    );
    final json = _decode(response.body);
    if (json is! List) throw const ForgeMalformed('draft notes not a list');
    return [
      for (final d in json)
        if (d is Map && d['id'] is int) d['id'] as int,
    ];
  }

  Future<int> _draftNote(Uri url, Map<String, Object?> json) async {
    final response = await _http.post(url, json);
    final decoded = _decode(response.body);
    final id = decoded is Map ? decoded['id'] : null;
    if (id is! int) throw const ForgeMalformed('draft note without id');
    return id;
  }

  /// The commits GitLab reads request [number]'s latest diff between, or
  /// null when it does not say. Read fresh: a cached answer could be the
  /// diff from before a push.
  Future<ReviewDiffRefs?> _diffRefs(int number) async {
    final response = await _http.get(_projectApi('/merge_requests/$number'));
    final json = _decode(response.body);
    final refs = json is Map ? json['diff_refs'] : null;
    if (refs is! Map) return null;
    final base = refs['base_sha'];
    final start = refs['start_sha'];
    final head = refs['head_sha'];
    if (base is! String || start is! String || head is! String) return null;
    return ReviewDiffRefs(baseSha: base, startSha: start, headSha: head);
  }

  Future<void> _approve(int number, String headSha, String body) async {
    await _approveOnly(number, headSha);
    // An approval carries no text of its own; the text follows it as a note,
    // and only once the approval stood, so it never reads as one that failed.
    if (body.trim().isEmpty) return;
    try {
      await _note(number, body);
    } on ForgeError catch (e) {
      throw ForgeApprovedCommentFailed(e);
    }
  }

  @override
  Future<Set<MergeMethod>> mergeMethods() async {
    final json = _decode(await fetchWithCache(_http, _cache, _projectApi('')));
    // Rebasing is the project's merge method, not a choice made per merge,
    // so it is never offered here. Squashing is, unless the project rules
    // it out or requires it.
    final squash = json is Map ? json['squash_option'] : null;
    return switch (squash) {
      'never' => {MergeMethod.merge},
      'always' => {MergeMethod.squash},
      _ => {MergeMethod.merge, MergeMethod.squash},
    };
  }

  @override
  Future<void> mergePullRequest(
    int number, {
    required MergeMethod method,
    required String headSha,
  }) {
    checkWriteNumber(number);
    checkWriteSha(headSha);
    if (method == MergeMethod.rebase) {
      throw ArgumentError.value(method, 'method', 'not offered here');
    }
    return _merge(number, method, headSha);
  }

  Future<void> _merge(int number, MergeMethod method, String headSha) async {
    try {
      await _http.put(_projectApi('/merge_requests/$number/merge'), {
        // Refused with 409 when the head moved past what was reviewed.
        'sha': headSha,
        'squash': method == MergeMethod.squash,
      });
    } on ForgeUnauthenticated {
      // As with approving: GitLab answers 401 to someone who may not merge,
      // with a token that was accepted a moment ago.
      throw const ForgeForbidden();
    }
  }

  @override
  Future<void> setPullRequestOpen(int number, {required bool open}) {
    checkWriteNumber(number);
    return _http.put(_projectApi('/merge_requests/$number'), {
      'state_event': open ? 'reopen' : 'close',
    });
  }

  @override
  Future<int> createPullRequest({
    required String source,
    required String target,
    required String title,
    String body = '',
    bool draft = false,
  }) {
    checkNewPullRequest(source: source, target: target, title: title);
    return _createMergeRequest({
      'source_branch': source,
      'target_branch': target,
      'title': gitlabDraftTitle(title, draft: draft),
      'description': body,
    });
  }

  Future<int> _createMergeRequest(Map<String, Object?> json) async {
    final response = await _http.post(_projectApi('/merge_requests'), json);
    final created = _decode(response.body);
    // The project-scoped number; `id` is global and names nothing here.
    final iid = created is Map ? created['iid'] : null;
    if (iid is! int || iid < 1) {
      throw const ForgeMalformed('created merge request has no number');
    }
    return iid;
  }

  @override
  Future<int> createIssue({required String title, String body = ''}) {
    checkNewIssue(title);
    return _createIssue({'title': title, 'description': body});
  }

  Future<int> _createIssue(Map<String, Object?> json) async {
    final response = await _http.post(_projectApi('/issues'), json);
    final created = _decode(response.body);
    // The project-scoped number; `id` is global and names nothing here.
    final iid = created is Map ? created['iid'] : null;
    if (iid is! int || iid < 1) {
      throw const ForgeMalformed('created issue has no number');
    }
    return iid;
  }

  @override
  Future<void> commentOnIssue(int number, String body) {
    checkWriteNumber(number);
    checkWriteBody(body);
    return _http.post(_projectApi('/issues/$number/notes'), {'body': body});
  }

  @override
  Future<void> setIssueOpen(int number, {required bool open}) {
    checkWriteNumber(number);
    return _http.put(_projectApi('/issues/$number'), {
      'state_event': open ? 'reopen' : 'close',
    });
  }

  @override
  Future<List<String>> issueLabels() async {
    // Read fresh, every page up to [maxPages], on this host only.
    final names = <String>[];
    Uri? next = _projectUrl('/labels');
    for (var page = 0; page < maxPages && next != null; page++) {
      final response = await _http.get(next);
      final list = _decode(response.body);
      if (list is List) {
        for (final item in list) {
          if (item is Map && item['name'] is String) {
            names.add(item['name'] as String);
          }
        }
      }
      next = nextPageUrl(response.headers['link'], requestedFrom: next);
    }
    return names;
  }

  @override
  Future<void> editIssueLabels(
    int number, {
    required Set<String> add,
    required Set<String> remove,
  }) {
    checkWriteNumber(number);
    checkLabelEdit(add, remove);
    // GitLab takes each side as one comma-separated string, so a name with a
    // comma in it would arrive as two labels.
    for (final name in [...add, ...remove]) {
      if (name.contains(',')) {
        throw ArgumentError.value(name, 'label', 'must not contain a comma');
      }
    }
    // Only what changes is named, so a label put on by someone else since
    // the issue was read here stays on.
    return _http.put(_projectApi('/issues/$number'), {
      if (add.isNotEmpty) 'add_labels': add.join(','),
      if (remove.isNotEmpty) 'remove_labels': remove.join(','),
    });
  }

  @override
  Future<void> rerunJob(String jobId) async {
    if (!_jobIdPattern.hasMatch(jobId)) {
      throw ArgumentError.value(jobId, 'jobId', 'not a job id');
    }
    await _http.post(_projectApi('/jobs/$jobId/retry'), const {});
  }

  @override
  Future<RerunResult> rerunFailedChecks(String headSha) {
    checkWriteSha(headSha);
    return _retryFailed(headSha);
  }

  Future<RerunResult> _retryFailed(String headSha) async {
    // Read fresh, not through the cache: what failed a moment ago is the
    // whole question. Every page, up to [maxPages], on this host only.
    final json = <Object?>[];
    Uri? next = _projectUrl('/pipelines', {'sha': headSha});
    for (var page = 0; page < maxPages && next != null; page++) {
      final response = await _http.get(next);
      final list = _decode(response.body);
      if (list is List) json.addAll(list);
      next = nextPageUrl(response.headers['link'], requestedFrom: next);
    }
    // One commit can have a pipeline per ref — the branch's and the merge
    // request's. Only the newest of each says where that ref stands; an
    // older failure a later run already replaced is not worth retrying.
    final newest = <String, ({int id, Object? status})>{};
    for (final p in json) {
      if (p is! Map) continue;
      final id = p['id'];
      final ref = p['ref'];
      if (id is! int || id < 1 || ref is! String) continue;
      final seen = newest[ref];
      if (seen == null || id > seen.id) {
        newest[ref] = (id: id, status: p['status']);
      }
    }
    // A cancelled pipeline is left alone: someone stopped it on purpose.
    final retry = [
      for (final p in newest.values)
        if (p.status == 'failed') p.id,
    ]..sort();
    return restartEach(
      retry,
      (id) => _http.post(_projectApi('/pipelines/$id/retry'), const {}),
    );
  }
}
