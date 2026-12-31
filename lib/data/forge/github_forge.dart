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
import 'github_parse.dart';
import 'link_header.dart';

/// Access to one repository on github.com or GitHub Enterprise Server: every
/// read, and the pull request writes a person has chosen to allow.
class GitHubForge implements Forge, ForgeActions {
  @override
  final ForgeHost host;

  final ForgeHttp _http;
  final EtagCache _cache;

  /// Upper bound on pages followed for one list, and a backstop rather than
  /// the usual reason paging ends: a list normally stops as soon as it holds
  /// the rows it was asked for. This bounds the case where it never does —
  /// a repository whose pages are mostly entries this caller discards would
  /// otherwise spend a whole rate limit filling one sidebar section.
  final int maxPages;

  GitHubForge({
    required this.host,
    required ForgeHttp http,
    EtagCache? cache,
    this.maxPages = 5,
  }) : // The public parameter is named for callers; the field stays
       // private, so this cannot become an initializing formal.
       // ignore: prefer_initializing_formals
       _http = http,
       _cache = cache ?? EtagCache();

  /// The largest page GitHub will serve. Asking for more is not an error; it
  /// is silently clamped, which would leave the request describing a page it
  /// never gets.
  static const _maxPerPage = 100;

  Uri _repoUrl(
    String path, [
    Map<String, String> query = const {},
    int perPage = _maxPerPage,
  ]) => host.server.api('/repos/${host.owner}/${host.repo}$path', {
    'per_page': '${perPage.clamp(1, _maxPerPage)}',
    ...query,
  });

  /// Characters git forbids in a ref, plus the few that would change the shape
  /// of the URL a ref is spliced into.
  static final _unusableInRef = RegExp(r'''[\x00-\x20\x7f~^:?*%#\[\]\\"<>|]''');

  /// Refuses a ref that cannot safely become part of a URL path.
  ///
  /// This rejects rather than rewrites, and returns nothing, so no caller can
  /// mistake it for a sanitiser and use a "cleaned" value that never existed.
  ///
  /// A branch name legitimately contains `/`, and GitHub wants those slashes
  /// literal, so they are kept. A `.` or `..` segment is a different matter:
  /// Uri resolves it away, so an unchecked ref addresses a different
  /// repository under this caller's token. Git forbids both in a real ref, so
  /// refusing them costs nothing that was ever going to work.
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

  /// Decodes one response body, or reports it as unreadable.
  Object? _decode(String body) {
    try {
      return jsonDecode(body);
    } on FormatException {
      // The detail is fixed text: it is echoed verbatim by toString(), so the
      // body itself must not appear in it.
      throw const ForgeMalformed('response was not valid json');
    }
  }

  /// Reads [url], and the pages it links onward to while it still needs them,
  /// concatenating the decoded lists.
  ///
  /// Paging stops as soon as [usableCount] reports [limit] rows in hand, or
  /// at [maxPages], whichever comes first. The count is of rows a caller can
  /// actually use rather than of raw entries, because an endpoint can answer
  /// with entries that are dropped on the way out — the issues endpoint
  /// includes pull requests — and counting those would end the list short.
  ///
  /// The result's `cut` is true when rows were left behind: paging reached
  /// [maxPages] while the last response still linked to a further page, or a
  /// response named a next page on a host this caller will not follow.
  /// Ending on [limit] is not a cut: the caller asked for no more than it
  /// got.
  ///
  /// This repeats fetchWithCache rather than calling it because paging needs
  /// the response headers to find the next link, and fetchWithCache returns
  /// only a body. Collapsing the two would mean leaking headers out of it for
  /// one caller.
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

  @override
  Future<List<PullRequest>> pullRequests({int limit = 50}) async {
    final items = (await _readList(
      _repoUrl('/pulls', {
        'state': 'open',
        'sort': 'updated',
        'direction': 'desc',
      }, limit),
      limit: limit,
      usableCount: (items) => parsePullRequests(items).length,
    )).items;
    return parsePullRequests(items).take(limit).toList(growable: false);
  }

  @override
  Future<List<PullRequest>> pullRequestsForBranch(
    String branch, {
    int limit = 50,
  }) async {
    final items = (await _readList(
      _repoUrl('/pulls', {
        'state': 'open',
        // The head filter is owner-qualified. Without the owner prefix GitHub
        // ignores it and answers with every open request in the repository.
        'head': '${host.owner}:$branch',
      }, limit),
      limit: limit,
      usableCount: (items) => parsePullRequests(items).length,
    )).items;
    return parsePullRequests(items).take(limit).toList(growable: false);
  }

  @override
  Future<PullRequestDetail> pullRequest(int number) {
    // Checked before anything goes out, and thrown rather than returned as a
    // failed future, so a bad number is a caller's bug and never a request.
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readPullRequest(number);
  }

  Future<PullRequestDetail> _readPullRequest(int number) async {
    final body = await fetchWithCache(
      _http,
      _cache,
      host.server.api('/repos/${host.owner}/${host.repo}/pulls/$number'),
    );
    final detail = parsePullRequestDetail(_decode(body));
    // The number decides which ref is fetched and which page a link opens,
    // so an answer about another request cannot stand in for this one.
    if (detail == null || detail.request.number != number) {
      throw const ForgeMalformed('response did not describe the request');
    }
    return detail;
  }

  @override
  Future<ChecksSummary> checksForRef(String ref) async {
    // Either endpoint may be absent for a repository, or invisible to this
    // token. Neither case is a failure of the other, and a repository with no
    // CI at all simply has nothing to report.
    _rejectUnusableRef(ref);
    final combined = await _optionalObject(_repoUrl('/commits/$ref/status'));
    final checkRuns = await _optionalObject(
      _repoUrl('/commits/$ref/check-runs'),
    );
    return parseChecks(combinedStatus: combined, checkRuns: checkRuns);
  }

  /// A commit id, full or abbreviated: the only thing a CI read takes, so
  /// nothing else reaches a URL path.
  static final _commitId = RegExp(r'^[0-9a-fA-F]{7,64}$');

  /// A job id: forges hand out positive integers.
  static final _jobId = RegExp(r'^[1-9][0-9]{0,18}$');

  @override
  Future<List<CiRun>> ciRuns(String sha) async {
    if (!_commitId.hasMatch(sha)) {
      throw const ForgeMalformed('refusing an unusable commit id');
    }
    // Three reads, each optional: a repository can have Actions off, no
    // apps, or no legacy statuses, and a missing one costs only its share.
    final checkRuns = await _checkRunPages(
      _repoUrl('/commits/$sha/check-runs', const {}, 100),
    );
    final workflowRuns = await _optionalObject(
      _repoUrl('/actions/runs', {'head_sha': sha}, 100),
    );
    final statuses = await _optionalObject(_repoUrl('/commits/$sha/status'));
    // A workflow run whose jobs the check runs did not carry — a token
    // allowed Actions but not Checks, or a commit past their page — has its
    // jobs read from the run itself. Workflows already covered cost nothing.
    final missing = workflowsWithoutCheckRuns(
      checkRuns: checkRuns,
      workflowRuns: workflowRuns,
    );
    final workflowJobs = <int, Object?>{
      for (final id in missing.take(_maxWorkflowsRead))
        id: await _optionalObject(
          _repoUrl('/actions/runs/$id/jobs', {'filter': 'latest'}, 100),
        ),
    };
    return parseCiRuns(
      checkRuns: checkRuns,
      workflowRuns: workflowRuns,
      combinedStatus: statuses,
      workflowJobs: workflowJobs,
    );
  }

  /// A commit's check runs across their pages, at most [maxPages] of them,
  /// as one `check_runs` object; null when they cannot be read. A commit can
  /// have more check runs than one page holds, and a failure on a later page
  /// would otherwise go unseen.
  Future<Object?> _checkRunPages(Uri url) async {
    final all = <Object?>[];
    Uri? next = url;
    for (var page = 0; page < maxPages && next != null; page++) {
      final ForgeHttpResponse response;
      try {
        response = await _http.get(next, ifNoneMatch: _cache.etagFor(next));
      } on ForgeNotVisible {
        if (page == 0) return null;
        break;
      }
      final String body;
      final String? link;
      if (response.notModified) {
        final cached = _cache.bodyFor(next);
        if (cached == null) {
          throw const ForgeMalformed('cache miss on a revalidated response');
        }
        body = cached;
        link = response.headers['link'] ?? _cache.linkFor(next);
      } else {
        link = response.headers['link'];
        _cache.store(next, response.etag, response.body, link: link);
        body = response.body;
      }
      final decoded = _decode(body);
      final runs = decoded is Map ? decoded['check_runs'] : null;
      if (runs is List) all.addAll(runs);
      next = nextPageUrl(link, requestedFrom: next);
    }
    return {'check_runs': all};
  }

  /// The most workflow runs whose jobs are read on their own for one commit.
  static const _maxWorkflowsRead = 10;

  @override
  Future<JobLog> jobLog(String jobId, {int maxChars = kJobLogTail}) async {
    if (!_jobId.hasMatch(jobId)) {
      throw ArgumentError.value(jobId, 'jobId', 'not a job id');
    }
    // The API answers with a redirect to signed storage elsewhere, which is
    // followed without the token.
    final text = await _http.getHandingOff(
      host.server.api(
        '/repos/${host.owner}/${host.repo}/actions/jobs/$jobId/logs',
      ),
    );
    return tailOfLogOffThread(text, maxChars: maxChars);
  }

  /// Reads one object, treating "not visible" as "not configured".
  @override
  Future<String?> defaultBranch() async {
    final json = await _optionalObject(_repoUrl(''));
    if (json is! Map) return null;
    final branch = json['default_branch'];
    return branch is String && branch.isNotEmpty ? branch : null;
  }

  Future<Object?> _optionalObject(Uri url) async {
    try {
      final body = await fetchWithCache(_http, _cache, url);
      return _decode(body);
    } on ForgeNotVisible {
      return null;
    }
  }

  @override
  Future<List<Issue>> issues({int limit = 50}) async {
    final List<Object?> items;
    try {
      items = (await _readList(
        _repoUrl('/issues', {
          'state': 'open',
          'sort': 'updated',
          'direction': 'desc',
        }, limit),
        limit: limit,
        usableCount: (items) => parseIssues(items).length,
      )).items;
    } on ForgeServerFault catch (e) {
      // A repository can switch its issue tracker off, and forks and mirrors
      // often have. GitHub answers 410 Gone for the endpoint then. Nothing is
      // broken, so reporting a server fault would blame the forge for a
      // deliberate setting — there is simply no tracker, and nothing open.
      // Narrow on purpose: every other fault still reaches the caller.
      if (e.status != 410) rethrow;
      return const [];
    }
    return parseIssues(items).take(limit).toList(growable: false);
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
    final body = await fetchWithCache(
      _http,
      _cache,
      host.server.api('/repos/${host.owner}/${host.repo}/issues/$number'),
    );
    // A pull request answered from this endpoint parses as nothing, so it
    // lands here too rather than being shown as an issue.
    final detail = parseIssueDetail(_decode(body));
    if (detail == null || detail.issue.number != number) {
      throw const ForgeMalformed('response did not describe the issue');
    }
    return detail;
  }

  @override
  Future<Conversation> pullRequestConversation(int number) {
    // Thrown rather than returned as a failed future, like issue(): a bad
    // number is a caller's bug and never a request.
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readPullRequestConversation(number);
  }

  @override
  Future<Conversation> issueConversation(int number) {
    if (number < 1) {
      throw ArgumentError.value(number, 'number', 'must be positive');
    }
    return _readIssueConversation(number);
  }

  /// Reads a whole conversation list. Paging is bounded only by [maxPages];
  /// the row limit is effectively unlimited because every comment matters.
  Future<({List<Object?> items, bool cut})> _readConversationList(
    String path,
  ) => _readList(
    _repoUrl(path),
    limit: 1 << 30,
    usableCount: (items) => items.length,
  );

  /// Where a list that stopped early leaves the timeline: nothing after its
  /// newest parsed entry can be trusted to be complete.
  DateTime? _cutTime(bool cut, List<ConversationEntry> entries) =>
      cut ? latestTime(entries) : null;

  /// The earliest of the given cutoffs, or null when no list was cut.
  DateTime? _earliest(Iterable<DateTime?> times, Iterable<bool> cuts) {
    DateTime? best;
    var anyCut = false;
    for (final c in cuts) {
      anyCut = anyCut || c;
    }
    if (!anyCut) return null;
    for (final t in times) {
      if (t != null && (best == null || t.isBefore(best))) best = t;
    }
    return best;
  }

  Future<Conversation> _readIssueConversation(int number) async {
    final list = await _readConversationList('/issues/$number/comments');
    final entries = parseGithubIssueComments(list.items);
    return assembleConversation(
      entries,
      cutoff: _earliest([_cutTime(list.cut, entries)], [list.cut]),
      truncated: list.cut,
    );
  }

  Future<Conversation> _readPullRequestConversation(int number) async {
    final lists = await Future.wait([
      _readConversationList('/issues/$number/comments'),
      _readConversationList('/pulls/$number/reviews'),
      _readConversationList('/pulls/$number/comments'),
    ]);
    final comments = parseGithubIssueComments(lists[0].items);
    final reviews = parseGithubReviews(lists[1].items);
    final threads = parseGithubReviewThreads(lists[2].items);
    final shown = reviews.where(isShownReview).toList();
    final cutoff = _earliest(
      [
        _cutTime(lists[0].cut, comments),
        _cutTime(lists[1].cut, reviews),
        _cutTime(lists[2].cut, threads),
      ],
      [lists[0].cut, lists[1].cut, lists[2].cut],
    );
    // A review after the cutoff is not on screen, so it must not decide a
    // verdict either; one with no time cannot be placed, so it is left out.
    final standing = cutoff == null
        ? reviews
        : reviews.where(
            (r) => r.submittedAt != null && !r.submittedAt!.isAfter(cutoff),
          );
    return assembleConversation(
      [...comments, ...shown, ...threads],
      verdicts: standingVerdicts(standing),
      cutoff: cutoff,
      truncated: lists.any((l) => l.cut),
    );
  }

  // ---------------------------------------------------------------------------
  // Writes

  Uri _repoApi(String path) =>
      host.server.api('/repos/${host.owner}/${host.repo}$path');

  /// A review comment id: GitHub's are integers, and this one is spliced
  /// into a URL path, so anything else could address another endpoint.
  static final _commentId = RegExp(r'^[0-9]+$');

  @override
  Set<ReviewDecision> get reviewDecisions => const {
    ReviewDecision.approve,
    ReviewDecision.requestChanges,
  };

  @override
  Future<ForgeWriteAccess> writeAccess() async {
    if (!_http.hasToken) return const WriteNoToken();
    // Read directly rather than through the cache: the scope header is what
    // this call is for, and the cache keeps only bodies.
    final response = await _http.get(_repoApi(''));
    final scopesHeader = response.headers['x-oauth-scopes'];
    // Fine-grained tokens and app tokens report no scopes at all; what they
    // may do only shows when a write is tried.
    if (scopesHeader == null) return const WriteAllowed(confirmed: false);
    final scopes = {
      for (final s in scopesHeader.split(','))
        if (s.trim().isNotEmpty) s.trim(),
    };
    final json = _decode(response.body);
    // Unknown privacy counts as private: asking for the wider scope is the
    // answer that cannot turn out wrong.
    final public = json is Map && json['private'] == false;
    if (scopes.contains('repo') || (public && scopes.contains('public_repo'))) {
      return const WriteAllowed(confirmed: true);
    }
    return WriteReadOnly(public ? 'public_repo' : 'repo');
  }

  @override
  Future<void> commentOnPullRequest(int number, String body) {
    checkWriteNumber(number);
    checkWriteBody(body);
    // A pull request's own comments live on the issue it shares a number
    // with; /pulls/n/comments holds only line comments.
    return _http.post(_repoApi('/issues/$number/comments'), {'body': body});
  }

  @override
  Future<void> replyToThread(int number, String threadId, String body) {
    checkWriteNumber(number);
    if (!_commentId.hasMatch(threadId)) {
      throw ArgumentError.value(threadId, 'threadId', 'not a comment id');
    }
    checkWriteBody(body);
    return _http.post(_repoApi('/pulls/$number/comments/$threadId/replies'), {
      'body': body,
    });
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
    return _http.post(_repoApi('/pulls/$number/reviews'), {
      // Records the verdict against the commit the reviewer saw, not
      // whatever the head has become by the time the request lands.
      'commit_id': headSha,
      'event': switch (decision) {
        ReviewDecision.approve => 'APPROVE',
        ReviewDecision.requestChanges => 'REQUEST_CHANGES',
      },
      'body': body,
    });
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
    await _checkDiff(number, diff);
    // One request: GitHub publishes the review and every comment in it
    // together or not at all, and refuses a comment on a line its own diff
    // at commit_id does not show.
    await _http.post(_repoApi('/pulls/$number/reviews'), {
      'commit_id': diff.headSha,
      'event': switch (decision) {
        null => 'COMMENT',
        ReviewDecision.approve => 'APPROVE',
        ReviewDecision.requestChanges => 'REQUEST_CHANGES',
      },
      // Sent even when empty, as the other reviews are: GitHub documents it
      // as required for a comment review.
      'body': body,
      'comments': [for (final c in comments) githubReviewComment(c)],
    });
  }

  /// Throws [ForgeDiffMoved] unless request [number]'s diff is still [diff]:
  /// the same head, forked from the target at the same commit. GitHub would
  /// otherwise place each comment by line number on whatever its diff now
  /// shows. Read fresh, never from the cache, which may predate a push.
  Future<void> _checkDiff(int number, ReviewDiffRefs diff) async {
    final json = _decode((await _http.get(_repoApi('/pulls/$number'))).body);
    final head = _sha(json, 'head');
    final tip = _sha(json, 'base');
    if (head == null || tip == null) {
      throw const ForgeMalformed('pull request without commits');
    }
    if (head != diff.headSha) throw const ForgeDiffMoved();
    // The target moving on does not change the diff unless the fork point
    // moved with it — a force-push or a new target — which only a
    // comparison says.
    if (tip == diff.startSha) return;
    final compared = _decode(
      (await _http.get(_repoApi('/compare/$tip...$head'))).body,
    );
    final base = compared is Map ? compared['merge_base_commit'] : null;
    final baseSha = base is Map ? base['sha'] : null;
    if (baseSha is! String) {
      throw const ForgeMalformed('comparison without a fork point');
    }
    if (baseSha != diff.baseSha) throw const ForgeDiffMoved();
  }

  /// `json[side].sha` when it is a full commit id, which is also what makes
  /// it safe to put in a URL path.
  static String? _sha(Object? json, String side) {
    final part = json is Map ? json[side] : null;
    final sha = part is Map ? part['sha'] : null;
    return sha is String && RegExp(r'^[0-9a-f]{40,64}$').hasMatch(sha)
        ? sha
        : null;
  }

  @override
  Future<Set<MergeMethod>> mergeMethods() async {
    final json = _decode(await fetchWithCache(_http, _cache, _repoApi('')));
    // GitHub shows these settings only to a token that may push; one it
    // hides counts as allowed, and a merge it does not allow is refused by
    // the forge with its own reason.
    bool allowed(String key) => json is! Map || json[key] != false;
    return {
      if (allowed('allow_merge_commit')) MergeMethod.merge,
      if (allowed('allow_squash_merge')) MergeMethod.squash,
      if (allowed('allow_rebase_merge')) MergeMethod.rebase,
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
    return _http.put(_repoApi('/pulls/$number/merge'), {
      // Refused with 409 when the head moved past what was reviewed.
      'sha': headSha,
      'merge_method': switch (method) {
        MergeMethod.merge => 'merge',
        MergeMethod.squash => 'squash',
        MergeMethod.rebase => 'rebase',
      },
    });
  }

  @override
  Future<void> setPullRequestOpen(int number, {required bool open}) {
    checkWriteNumber(number);
    return _http.patch(_repoApi('/pulls/$number'), {
      'state': open ? 'open' : 'closed',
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
    return _createPullRequest({
      'head': source,
      'base': target,
      'title': title,
      'body': body,
      'draft': draft,
    });
  }

  Future<int> _createPullRequest(Map<String, Object?> json) async {
    final response = await _http.post(_repoApi('/pulls'), json);
    final created = _decode(response.body);
    final number = created is Map ? created['number'] : null;
    if (number is! int || number < 1) {
      throw const ForgeMalformed('created pull request has no number');
    }
    return number;
  }

  /// Conclusions GitHub can re-run the failed jobs of. A cancelled run is
  /// left alone: someone stopped it on purpose.
  static const _rerunnable = {'failure', 'timed_out', 'startup_failure'};

  @override
  Future<RerunResult> rerunFailedChecks(String headSha) {
    checkWriteSha(headSha);
    return _rerunFailed(headSha);
  }

  Future<RerunResult> _rerunFailed(String headSha) async {
    final runs = await _readFreshPages(
      _repoUrl('/actions/runs', {'head_sha': headSha}),
      (json) => json is Map ? json['workflow_runs'] : null,
    );
    final ids = <int>[];
    for (final run in runs) {
      if (run is! Map) continue;
      final id = run['id'];
      // The id is spliced into the path; only a real number may be.
      if (id is! int || id < 1) continue;
      if (run['status'] != 'completed') continue;
      if (!_rerunnable.contains(run['conclusion'])) continue;
      ids.add(id);
    }
    return restartEach(
      ids,
      (id) =>
          _http.post(_repoApi('/actions/runs/$id/rerun-failed-jobs'), const {}),
    );
  }

  @override
  Future<void> rerunJob(String jobId) async {
    if (!_jobId.hasMatch(jobId)) {
      throw ArgumentError.value(jobId, 'jobId', 'not a job id');
    }
    await _http.post(_repoApi('/actions/jobs/$jobId/rerun'), const {});
  }

  @override
  Future<int> createIssue({required String title, String body = ''}) {
    checkNewIssue(title);
    return _createIssue({'title': title, 'body': body});
  }

  Future<int> _createIssue(Map<String, Object?> json) async {
    final response = await _http.post(_repoApi('/issues'), json);
    final created = _decode(response.body);
    final number = created is Map ? created['number'] : null;
    if (number is! int || number < 1) {
      throw const ForgeMalformed('created issue has no number');
    }
    return number;
  }

  @override
  Future<void> commentOnIssue(int number, String body) {
    checkWriteNumber(number);
    checkWriteBody(body);
    return _http.post(_repoApi('/issues/$number/comments'), {'body': body});
  }

  @override
  Future<void> setIssueOpen(int number, {required bool open}) {
    checkWriteNumber(number);
    return _http.patch(_repoApi('/issues/$number'), {
      'state': open ? 'open' : 'closed',
    });
  }

  @override
  Future<List<String>> issueLabels() async {
    final items = await _readFreshPages(_repoUrl('/labels'), (json) => json);
    return [
      for (final item in items)
        if (item is Map && item['name'] is String) item['name'] as String,
    ];
  }

  @override
  Future<void> editIssueLabels(
    int number, {
    required Set<String> add,
    required Set<String> remove,
  }) {
    checkWriteNumber(number);
    checkLabelEdit(add, remove);
    return _editIssueLabels(number, add, remove);
  }

  // GitHub can only add labels in bulk; taking one off names it in the URL
  // path, where a name such as `..` would address another endpoint. So the
  // whole set is written — worked out from the labels the issue has right
  // now, read past the cache, so one put on by someone else a moment ago
  // stays on.
  Future<void> _editIssueLabels(
    int number,
    Set<String> add,
    Set<String> remove,
  ) async {
    final response = await _http.get(_repoApi('/issues/$number'));
    // A pull request reads as nothing here, and is not edited as an issue.
    final detail = parseIssueDetail(_decode(response.body));
    if (detail == null || detail.issue.number != number) {
      throw const ForgeMalformed('response did not describe the issue');
    }
    final labels = {...detail.issue.labels, ...add}..removeAll(remove);
    await _http.put(_repoApi('/issues/$number/labels'), {
      'labels': labels.toList(),
    });
  }

  /// Every page of a list read fresh, not through the cache — what failed a
  /// moment ago is the whole question — up to [maxPages], following only a
  /// next link on this host. [items] picks the list out of one page's body.
  Future<List<Object?>> _readFreshPages(
    Uri url,
    Object? Function(Object? json) items,
  ) async {
    final all = <Object?>[];
    Uri? next = url;
    for (var page = 0; page < maxPages && next != null; page++) {
      final response = await _http.get(next);
      final list = items(_decode(response.body));
      if (list is List) all.addAll(list);
      next = nextPageUrl(response.headers['link'], requestedFrom: next);
    }
    return all;
  }
}
