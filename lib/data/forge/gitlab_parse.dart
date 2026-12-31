// Decoded GitLab JSON turned into the app's own models.
//
// Every read here is defensive in the same way the GitHub parser is:
// parsers run against what the API actually sends, not always what the
// documentation describes, so a field that changed shape costs the user
// one missing row, never a crashed client.

import '../../domain/forge/ci_log.dart';
import '../../domain/forge/models.dart';

/// [value] as a JSON object, else null.
Map<String, Object?>? _obj(Object? value) =>
    value is Map<String, Object?> ? value : null;

/// [value] as a non-empty string, else null.
String? _str(Object? value) =>
    value is String && value.isNotEmpty ? value : null;

int? _int(Object? value) => value is int ? value : null;

DateTime? _time(Object? value) {
  final raw = _str(value);
  if (raw == null) return null;
  return DateTime.tryParse(raw)?.toUtc();
}

/// The account a forge object belongs to. A deleted account arrives as
/// null, which is not worth dropping the row over.
ForgeUser _user(Object? value) {
  final json = _obj(value);
  return ForgeUser(
    login: _str(json?['username']) ?? 'unknown',
    displayName: _str(json?['name']) ?? '',
    avatarUrl: _str(json?['avatar_url']) ?? '',
  );
}

/// A merge request's state, GitLab's `state`, `draft` and legacy
/// `work_in_progress` fields carry between them.
///
/// `draft` outranks `state`: a draft the author has not marked ready must
/// never be collapsed into plain open, and older GitLab releases only ever
/// sent `work_in_progress`, so that spelling is read the same way.
PullRequestState _mergeRequestState(Map<String, Object?> json) {
  if (json['draft'] == true || json['work_in_progress'] == true) {
    return PullRequestState.draft;
  }
  return switch (_str(json['state'])) {
    'merged' => PullRequestState.merged,
    'closed' => PullRequestState.closed,
    // 'locked' means the discussion is frozen, not that the request left
    // open, so it belongs with open rather than closed.
    _ => PullRequestState.open,
  };
}

/// Merge requests from a `/merge_requests` response.
///
/// Entries missing a number, title, either branch, or a head sha are
/// skipped: there is no row worth drawing without them, and no safe value
/// to invent for a commit reference.
List<PullRequest> parseMergeRequests(Object? json) {
  if (json is! List) return const [];
  final out = <PullRequest>[];
  for (final entry in json) {
    final item = _obj(entry);
    if (item == null) continue;
    // `iid` is the number a person sees and a URL uses. The global `id`
    // addresses an entirely different merge request in a different
    // project and must never surface here.
    final number = _int(item['iid']);
    final title = _str(item['title']);
    final sourceBranch = _str(item['source_branch']);
    final targetBranch = _str(item['target_branch']);
    final headSha = _str(item['sha']);
    // The number names a local branch and a ref to fetch, so one no forge
    // hands out drops the entry like any other field it cannot do without.
    if (number == null ||
        number < 1 ||
        title == null ||
        sourceBranch == null ||
        targetBranch == null ||
        headSha == null) {
      continue;
    }
    out.add(
      PullRequest(
        number: number,
        title: title,
        state: _mergeRequestState(item),
        author: _user(item['author']),
        sourceBranch: sourceBranch,
        targetBranch: targetBranch,
        headSha: headSha,
        updatedAt: _time(item['updated_at']),
      ),
    );
  }
  return List.unmodifiable(out);
}

/// One request from a single-request response, with its description, or null
/// when the body lacks what a request needs. A missing or null description
/// reads as empty: the forges send null when nothing was written.
PullRequestDetail? parseMergeRequestDetail(Object? json) {
  final request = parseMergeRequests([json]).firstOrNull;
  if (request == null) return null;
  final body = _obj(json)?['description'];
  return PullRequestDetail(request: request, body: body is String ? body : '');
}

/// One issue from a single-issue response, with its description, or null when
/// the body lacks what an issue needs. A missing or null description reads as
/// empty.
IssueDetail? parseGitlabIssueDetail(Object? json) {
  final issue = parseGitlabIssues([json]).firstOrNull;
  if (issue == null) return null;
  final body = _obj(json)?['description'];
  return IssueDetail(issue: issue, body: body is String ? body : '');
}

/// One job's state, or null when the job carries no outcome to report. An
/// unrecognised value lands on [CheckState.unknown] so a status version this
/// client has never seen is never reported passing.
CheckState? _statusState(Map<String, Object?> json) {
  // A job GitLab allowed to fail does not fail the pipeline, so reporting
  // failure here would claim a verdict GitLab itself never reached.
  // Unknown leaves it mixed, claiming nothing either way.
  if (json['allow_failure'] == true && _str(json['status']) == 'failed') {
    return CheckState.unknown;
  }
  return switch (_str(json['status'])) {
    'created' || 'pending' => CheckState.queued,
    'running' => CheckState.running,
    'success' => CheckState.success,
    'failed' => CheckState.failure,
    'canceled' => CheckState.cancelled,
    // Skipped is an outcome GitLab actually reached: the job was considered
    // and deliberately not run.
    'skipped' => CheckState.skipped,
    // A manual job waiting for someone to press it is not an outcome at
    // all, and GitLab does not hold the pipeline's own verdict back for
    // one. Carrying it as any state would leave a fully green,
    // manually-gated pipeline reading as something other than green here,
    // disagreeing with what GitLab itself shows.
    'manual' => null,
    _ => CheckState.unknown,
  };
}

/// CI for one commit, from a `/repository/commits/<ref>/statuses`
/// response.
///
/// The endpoint returns every attempt at a job, so a retried job appears
/// more than once under one name. Only the newest attempt counts: ids
/// increase, and letting an old failure stand alongside the green retry
/// that replaced it would report the commit red forever, since
/// ChecksSummary ranks failure highest.
///
/// A job with no outcome of its own is still tracked by name here and
/// dropped at the end, rather than skipped on the way in, so that the newest
/// attempt keeps deciding: an older attempt it replaced must not stand in
/// for a result that no longer exists.
ChecksSummary parseCommitStatuses(Object? json) {
  if (json is! List) return const ChecksSummary(overall: ChecksOverall.none);
  final newest = <String, ({int id, CheckRun? run})>{};
  for (final entry in json) {
    final item = _obj(entry);
    final name = _str(item?['name']);
    if (item == null || name == null) continue;
    final id = _int(item['id']) ?? 0;
    final existing = newest[name];
    if (existing != null && existing.id >= id) continue;
    final state = _statusState(item);
    newest[name] = (
      id: id,
      run: state == null
          ? null
          : CheckRun(
              name: name,
              state: state,
              detailsHint: _str(item['description']) ?? '',
            ),
    );
  }
  return ChecksSummary.from(
    List.unmodifiable([for (final entry in newest.values) ?entry.run]),
  );
}

/// Labels, since GitLab sends them as plain strings.
List<String> _labels(Object? value) {
  if (value is! List) return const [];
  final names = <String>[];
  for (final entry in value) {
    final name = _str(entry);
    if (name != null) names.add(name);
  }
  return List.unmodifiable(names);
}

/// Issues from an `/issues` response.
///
/// Unlike GitHub, merge requests live on their own endpoint, so nothing
/// needs to be filtered back out here.
List<Issue> parseGitlabIssues(Object? json) {
  if (json is! List) return const [];
  final out = <Issue>[];
  for (final entry in json) {
    final item = _obj(entry);
    if (item == null) continue;
    final number = _int(item['iid']);
    final title = _str(item['title']);
    if (number == null || title == null) continue;
    out.add(
      Issue(
        number: number,
        title: title,
        state: _str(item['state']) == 'closed'
            ? IssueState.closed
            : IssueState.open,
        author: _user(item['author']),
        labels: _labels(item['labels']),
        updatedAt: _time(item['updated_at']),
      ),
    );
  }
  return List.unmodifiable(out);
}

/// One person-written note as a comment. A note without an id has nothing
/// to key a row on, so it is skipped.
ForgeComment? _note(Map<String, Object?> note) {
  final id = _int(note['id']);
  if (id == null) return null;
  return ForgeComment(
    id: '$id',
    author: _user(note['author']),
    createdAt: _time(note['created_at']),
    body: note['body'] is String ? note['body'] as String : '',
  );
}

/// Conversation entries from a `/discussions` response, in the order sent.
///
/// System notes (label changes, assignments, state changes) are history, not
/// conversation, so they are dropped, and a discussion left with nothing
/// disappears. A standalone note is a plain comment; a note with replies, or
/// anchored to a diff line, is a thread.
List<ConversationEntry> parseGitlabDiscussions(Object? json) {
  if (json is! List) return const [];
  final out = <ConversationEntry>[];
  for (final entry in json) {
    final discussion = _obj(entry);
    final id = _str(discussion?['id']);
    final rawNotes = discussion?['notes'];
    if (discussion == null || id == null || rawNotes is! List) continue;

    final notes = <Map<String, Object?>>[];
    final comments = <ForgeComment>[];
    for (final raw in rawNotes) {
      final note = _obj(raw);
      if (note == null || note['system'] == true) continue;
      final comment = _note(note);
      if (comment == null) continue;
      notes.add(note);
      comments.add(comment);
    }
    if (notes.isEmpty) continue;

    final first = notes.first;
    // Only resolvable threads have a state; the thread is resolved when
    // every note in it is.
    final resolved = first['resolvable'] == true
        ? notes.every((n) => n['resolved'] == true)
        : null;
    final position = first['type'] == 'DiffNote'
        ? _obj(first['position'])
        : null;
    // A diff note keeps its file anchor even when GitLab marks it
    // individual; only an unanchored lone note is a plain comment.
    if (position == null && discussion['individual_note'] == true) {
      out.add(ConversationEntry.comment(comments.first));
      continue;
    }
    if (position == null) {
      out.add(
        ConversationEntry.thread(
          id: id,
          resolved: resolved,
          comments: comments,
        ),
      );
      continue;
    }

    final newLine = _int(position['new_line']);
    final oldLine = _int(position['old_line']);
    final start = _obj(_obj(position['line_range'])?['start']);
    out.add(
      ConversationEntry.thread(
        id: id,
        path: _str(position['new_path']) ?? _str(position['old_path']) ?? '',
        line: newLine ?? oldLine,
        startLine: start == null
            ? null
            : _int(start['new_line']) ?? _int(start['old_line']),
        commitSha: _str(position['head_sha']) ?? '',
        side: newLine != null
            ? DiffSide.right
            : (oldLine != null ? DiffSide.left : null),
        resolved: resolved,
        comments: comments,
      ),
    );
  }
  return List.unmodifiable(out);
}

/// Approvers from a merge request's `/approvals` response, by username.
List<ReviewerVerdict> parseGitlabApprovals(Object? json) {
  final approvedBy = _obj(json)?['approved_by'];
  if (approvedBy is! List) return const [];
  final out = <ReviewerVerdict>[];
  for (final entry in approvedBy) {
    final user = _obj(_obj(entry)?['user']);
    if (user == null) continue;
    out.add(
      ReviewerVerdict(reviewer: _user(user), verdict: ReviewVerdict.approved),
    );
  }
  out.sort((a, b) => a.reviewer.login.compareTo(b.reviewer.login));
  return List.unmodifiable(out);
}

Uri? _webUrl(Object? value) {
  final raw = _str(value);
  final uri = raw == null ? null : Uri.tryParse(raw);
  return uri != null && uri.isAbsolute && uri.scheme == 'https' ? uri : null;
}

/// The pipelines in a `/pipelines?sha=` response worth showing: the newest
/// one per ref, newest first. One commit can have a pipeline per ref — the
/// branch's and a merge request's — and an older one on the same ref was
/// replaced by the newer.
List<({int id, String ref, Uri? webUrl})> newestPipelines(Object? json) {
  if (json is! List) return const [];
  final newest = <String, ({int id, String ref, Uri? webUrl})>{};
  for (final entry in json) {
    final item = _obj(entry);
    final id = _int(item?['id']);
    final ref = _str(item?['ref']);
    if (item == null || id == null || id < 1 || ref == null) continue;
    final seen = newest[ref];
    if (seen == null || id > seen.id) {
      newest[ref] = (id: id, ref: ref, webUrl: _webUrl(item['web_url']));
    }
  }
  return newest.values.toList()..sort((a, b) => b.id.compareTo(a.id));
}

/// One pipeline and its jobs, from a `/pipelines/:id/jobs` response.
CiRun parsePipelineRun(
  ({int id, String ref, Uri? webUrl}) pipeline,
  Object? json,
) {
  final jobs = <CiJob>[];
  if (json is List) {
    for (final entry in json) {
      final item = _obj(entry);
      final id = _int(item?['id']);
      final name = _str(item?['name']);
      if (item == null || id == null || name == null) continue;
      jobs.add(
        CiJob(
          id: '$id',
          name: name,
          // A manual job waiting for someone is listed, as GitLab lists it,
          // but holds no outcome; it reads as skipped.
          state: _statusState(item) ?? CheckState.skipped,
          startedAt: _time(item['started_at']),
          finishedAt: _time(item['finished_at']),
          webUrl: _webUrl(item['web_url']),
          hasLog: true,
        ),
      );
    }
  }
  return CiRun(
    id: '${pipeline.id}',
    name: pipeline.ref,
    state: ciStateOf(jobs.map((j) => j.state)),
    webUrl: pipeline.webUrl,
    jobs: List.unmodifiable(jobs),
  );
}
