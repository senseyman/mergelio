// Decoded GitHub JSON turned into the app's own models.
//
// Every read here is defensive. These parsers run against whatever the API
// actually sends, which is not always what its documentation describes, and a
// field that has changed shape must cost the user one missing row rather than
// a crashed client.

import '../../domain/forge/ci_log.dart';
import '../../domain/forge/models.dart';

/// [value] when it is a JSON object, else null.
Map<String, Object?>? _obj(Object? value) =>
    value is Map<String, Object?> ? value : null;

/// [value] when it is a non-empty string, else null.
String? _str(Object? value) =>
    value is String && value.isNotEmpty ? value : null;

int? _int(Object? value) => value is int ? value : null;

DateTime? _time(Object? value) {
  final raw = _str(value);
  if (raw == null) return null;
  return DateTime.tryParse(raw)?.toUtc();
}

/// The account a forge object belongs to. A deleted account arrives as null,
/// and that is not worth dropping the row over.
ForgeUser _user(Object? value) {
  final json = _obj(value);
  return ForgeUser(
    login: _str(json?['login']) ?? 'unknown',
    avatarUrl: _str(json?['avatar_url']) ?? '',
  );
}

PullRequestState _pullState(Map<String, Object?> json) {
  // merged_at outranks state: a landed request carries state "closed" too, and
  // collapsing it to closed would lose the distinction shown in the UI.
  if (_str(json['merged_at']) != null) return PullRequestState.merged;
  if (json['draft'] == true) return PullRequestState.draft;
  return _str(json['state']) == 'closed'
      ? PullRequestState.closed
      : PullRequestState.open;
}

/// Pull requests from a `/pulls` response.
///
/// Entries missing a number, a title or their branch refs are skipped: there
/// is nothing useful to show for one, and skipping costs a row where throwing
/// would cost the whole list.
List<PullRequest> parsePullRequests(Object? json) {
  if (json is! List) return const [];
  final out = <PullRequest>[];
  for (final entry in json) {
    final item = _obj(entry);
    if (item == null) continue;
    final number = _int(item['number']);
    final title = _str(item['title']);
    final head = _obj(item['head']);
    final base = _obj(item['base']);
    final sourceBranch = _str(head?['ref']);
    final targetBranch = _str(base?['ref']);
    final headSha = _str(head?['sha']);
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
        state: _pullState(item),
        author: _user(item['user']),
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
PullRequestDetail? parsePullRequestDetail(Object? json) {
  final request = parsePullRequests([json]).firstOrNull;
  if (request == null) return null;
  final body = _obj(json)?['body'];
  return PullRequestDetail(request: request, body: body is String ? body : '');
}

/// One issue from a single-issue response, with its description, or null when
/// the body lacks what an issue needs — or describes a pull request, which
/// GitHub also serves from the issues endpoint. A missing or null description
/// reads as empty.
IssueDetail? parseIssueDetail(Object? json) {
  final issue = parseIssues([json]).firstOrNull;
  if (issue == null) return null;
  final body = _obj(json)?['body'];
  return IssueDetail(issue: issue, body: body is String ? body : '');
}

/// What is left of the hourly budget, from a `/rate_limit` response.
///
/// Null when the shape cannot be read. A missing budget is shown as nothing
/// at all rather than as a guess, because a wrong number here would be read
/// as fact.
ForgeRateLimit? parseRateLimit(Object? json) {
  final core = _obj(_obj(_obj(json)?['resources'])?['core']);
  if (core == null) return null;
  final limit = _int(core['limit']);
  final remaining = _int(core['remaining']);
  if (limit == null || remaining == null) return null;
  final reset = _int(core['reset']);
  return ForgeRateLimit(
    remaining: remaining,
    limit: limit,
    resetAt: reset == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(reset * 1000, isUtc: true),
  );
}

/// A check run's state, which two fields carry between them.
///
/// While a run has not finished there is no conclusion yet and status decides;
/// once it completes, the conclusion does. An unrecognised value on either
/// lands on [CheckState.unknown], which the summary treats as not-green.
CheckState _checkRunState(Map<String, Object?> json) {
  switch (_str(json['status'])) {
    case 'queued':
    case 'waiting':
    case 'pending':
      return CheckState.queued;
    case 'in_progress':
      return CheckState.running;
    case 'completed':
      break;
    default:
      return CheckState.unknown;
  }
  switch (_str(json['conclusion'])) {
    case 'success':
      return CheckState.success;
    case 'failure':
    case 'timed_out':
    case 'action_required':
      return CheckState.failure;
    case 'cancelled':
      return CheckState.cancelled;
    case 'skipped':
    case 'neutral':
    case 'stale':
      return CheckState.skipped;
    default:
      return CheckState.unknown;
  }
}

/// A legacy commit status's state.
CheckState _commitStatusState(Object? value) {
  switch (_str(value)) {
    case 'success':
      return CheckState.success;
    case 'pending':
      return CheckState.running;
    case 'failure':
    case 'error':
      return CheckState.failure;
    default:
      return CheckState.unknown;
  }
}

/// The CI for one commit, from both APIs that carry it.
///
/// Older integrations post commit statuses; Actions and modern apps post check
/// runs. A repository may use either, both or neither, so both payloads are
/// optional and the two run lists are simply concatenated — the summary's own
/// precedence rules decide what they add up to.
ChecksSummary parseChecks({Object? combinedStatus, Object? checkRuns}) {
  final runs = <CheckRun>[];

  final statuses = _obj(combinedStatus)?['statuses'];
  if (statuses is List) {
    for (final entry in statuses) {
      final item = _obj(entry);
      final name = _str(item?['context']);
      if (item == null || name == null) continue;
      runs.add(
        CheckRun(
          name: name,
          state: _commitStatusState(item['state']),
          detailsHint: _str(item['description']) ?? '',
        ),
      );
    }
  }

  final checks = _obj(checkRuns)?['check_runs'];
  if (checks is List) {
    for (final entry in checks) {
      final item = _obj(entry);
      final name = _str(item?['name']);
      if (item == null || name == null) continue;
      runs.add(
        CheckRun(
          name: name,
          state: _checkRunState(item),
          detailsHint: _str(_obj(item['output'])?['title']) ?? '',
        ),
      );
    }
  }

  return ChecksSummary.from(List.unmodifiable(runs));
}

/// Label names from an issue's `labels` array, skipping anything that is not
/// a named object.
List<String> _labels(Object? value) {
  if (value is! List) return const [];
  final names = <String>[];
  for (final entry in value) {
    final name = _str(_obj(entry)?['name']);
    if (name != null) names.add(name);
  }
  return List.unmodifiable(names);
}

/// Issues from an `/issues` response.
///
/// Pull requests are filtered out. GitHub models every pull request as an
/// issue too, and returns them from this endpoint carrying an extra
/// `pull_request` key; left in, they would repeat the pull request list in
/// full inside the issue list.
List<Issue> parseIssues(Object? json) {
  if (json is! List) return const [];
  final out = <Issue>[];
  for (final entry in json) {
    final item = _obj(entry);
    if (item == null) continue;
    if (item.containsKey('pull_request')) continue;
    final number = _int(item['number']);
    final title = _str(item['title']);
    if (number == null || title == null) continue;
    out.add(
      Issue(
        number: number,
        title: title,
        state: _str(item['state']) == 'closed'
            ? IssueState.closed
            : IssueState.open,
        author: _user(item['user']),
        labels: _labels(item['labels']),
        updatedAt: _time(item['updated_at']),
      ),
    );
  }
  return List.unmodifiable(out);
}

/// GitHub ids are JSON numbers; the models carry them as decimal strings.
String? _id(Object? value) => _int(value)?.toString();

ForgeComment? _comment(Map<String, Object?> json) {
  final id = _id(json['id']);
  if (id == null) return null;
  return ForgeComment(
    id: id,
    author: _user(json['user']),
    createdAt: _time(json['created_at']),
    body: json['body'] is String ? json['body'] as String : '',
  );
}

/// Plain comments on a pull request or issue. Entries without an id are
/// skipped.
List<ConversationEntry> parseGithubIssueComments(Object? json) {
  if (json is! List) return const [];
  final out = <ConversationEntry>[];
  for (final item in json) {
    final obj = _obj(item);
    if (obj == null) continue;
    final comment = _comment(obj);
    if (comment != null) out.add(ConversationEntry.comment(comment));
  }
  return List.unmodifiable(out);
}

ReviewVerdict _verdict(Object? state) => switch (state) {
  'APPROVED' => ReviewVerdict.approved,
  'CHANGES_REQUESTED' => ReviewVerdict.changesRequested,
  'COMMENTED' => ReviewVerdict.commented,
  'DISMISSED' => ReviewVerdict.dismissed,
  _ => ReviewVerdict.unknown,
};

/// Submitted reviews, every verdict included (verdicts are derived from the
/// full set). Pending reviews belong to their author alone and are skipped.
List<ConversationReview> parseGithubReviews(Object? json) {
  if (json is! List) return const [];
  final out = <ConversationReview>[];
  for (final item in json) {
    final obj = _obj(item);
    if (obj == null) continue;
    final id = _id(obj['id']);
    if (id == null || obj['state'] == 'PENDING') continue;
    out.add(
      ConversationEntry.review(
        id: id,
        author: _user(obj['user']),
        submittedAt: _time(obj['submitted_at']),
        verdict: _verdict(obj['state']),
        body: obj['body'] is String ? obj['body'] as String : '',
      ) as ConversationReview,
    );
  }
  return List.unmodifiable(out);
}

/// Whether a review earns a row of its own: a bare "commented" review is only
/// the envelope for its inline threads.
bool isShownReview(ConversationReview r) =>
    !(r.verdict == ReviewVerdict.commented && r.body.trim().isEmpty);

String _lastLines(Object? hunk, int count) {
  if (hunk is! String || hunk.isEmpty) return '';
  final lines = hunk.split('\n');
  return lines.skip(lines.length > count ? lines.length - count : 0).join('\n');
}

DiffSide? _side(Object? value) => switch (value) {
  'LEFT' => DiffSide.left,
  'RIGHT' => DiffSide.right,
  _ => null,
};

/// Inline review comments grouped into threads by their root comment. A reply
/// whose root is absent becomes a thread of its own.
List<ConversationThread> parseGithubReviewThreads(Object? json) {
  if (json is! List) return const [];
  final parsed = <({Map<String, Object?> raw, ForgeComment comment})>[];
  for (final item in json) {
    final obj = _obj(item);
    if (obj == null) continue;
    final comment = _comment(obj);
    if (comment != null) parsed.add((raw: obj, comment: comment));
  }
  final ids = {for (final p in parsed) p.comment.id};
  final roots = <String>[];
  final members = <String, List<ForgeComment>>{};
  final rootRaw = <String, Map<String, Object?>>{};
  for (final p in parsed) {
    final parent = _id(p.raw['in_reply_to_id']);
    final key = parent != null && ids.contains(parent) ? parent : p.comment.id;
    if (!members.containsKey(key)) {
      roots.add(key);
      members[key] = [];
    }
    members[key]!.add(p.comment);
    if (key == p.comment.id) rootRaw[key] = p.raw;
  }
  final out = <ConversationThread>[];
  for (final key in roots) {
    final raw =
        rootRaw[key] ?? parsed.firstWhere((p) => p.comment.id == key).raw;
    final line = _int(raw['line']);
    out.add(
      ConversationThread(
        id: key,
        path: _str(raw['path']) ?? '',
        line: line ?? _int(raw['original_line']),
        startLine: _int(raw['start_line']) ?? _int(raw['original_start_line']),
        excerpt: _lastLines(raw['diff_hunk'], 4),
        commitSha:
            _str(raw['commit_id']) ?? _str(raw['original_commit_id']) ?? '',
        side: _side(raw['side']),
        outdated: line == null,
        comments: List.unmodifiable(members[key]!),
      ),
    );
  }
  return List.unmodifiable(out);
}

/// A URL a forge sent, when it is an absolute https one worth opening.
Uri? _webUrl(Object? value) {
  final raw = _str(value);
  final uri = raw == null ? null : Uri.tryParse(raw);
  return uri != null && uri.isAbsolute && uri.scheme == 'https' ? uri : null;
}

/// The CI runs for one commit, from its check runs, the workflow runs that
/// started for it, and its legacy commit statuses.
///
/// A check run belongs to a check suite. Actions makes one suite per workflow
/// run, so a suite with a workflow run takes that run's name and page; any
/// other suite — a third-party app's — stands under the app's name, with no
/// log to read through the API. Commit statuses come last, as one group.
/// Runs keep the order their first check run arrived in.
///
/// [workflowJobs] are `/actions/runs/:id/jobs` answers by workflow run id,
/// for the runs [workflowsWithoutCheckRuns] named: they stand in for check
/// runs that could not be read.
List<CiRun> parseCiRuns({
  Object? checkRuns,
  Object? workflowRuns,
  Object? combinedStatus,
  Map<int, Object?> workflowJobs = const {},
}) {
  final workflows = <int, Map<String, Object?>>{};
  final wr = _obj(workflowRuns)?['workflow_runs'];
  if (wr is List) {
    for (final entry in wr) {
      final item = _obj(entry);
      final suite = item?['check_suite_id'];
      if (item != null && suite is int) workflows[suite] = item;
    }
  }

  final order = <String>[];
  final names = <String, String>{};
  final urls = <String, Uri?>{};
  final jobs = <String, List<CiJob>>{};
  final checks = _obj(checkRuns)?['check_runs'];
  if (checks is List) {
    for (final entry in checks) {
      final item = _obj(entry);
      final name = _str(item?['name']);
      final id = item?['id'];
      if (item == null || name == null || id is! int) continue;
      final suite = _obj(item['check_suite'])?['id'];
      final app = _obj(item['app']);
      final workflow = suite is int ? workflows[suite] : null;
      final String key;
      if (workflow != null && workflow['id'] is int) {
        key = '${workflow['id']}';
        names[key] = _str(workflow['name']) ?? name;
        urls[key] = _webUrl(workflow['html_url']);
      } else {
        key = suite is int ? 'suite:$suite' : 'app:${_str(app?['slug'])}';
        names[key] = _str(app?['name']) ?? _str(app?['slug']) ?? name;
        urls.putIfAbsent(key, () => null);
      }
      if (!jobs.containsKey(key)) order.add(key);
      (jobs[key] ??= []).add(
        CiJob(
          id: '$id',
          name: name,
          state: _checkRunState(item),
          hint: _str(_obj(item['output'])?['title']) ?? '',
          startedAt: _time(item['started_at']),
          finishedAt: _time(item['completed_at']),
          webUrl: _webUrl(item['html_url']) ?? _webUrl(item['details_url']),
          // Only Actions serves a job's log through the REST API.
          hasLog: _str(app?['slug']) == 'github-actions',
        ),
      );
    }
  }

  for (final item in workflows.values) {
    final id = item['id'];
    if (id is! int || jobs.containsKey('$id')) continue;
    final listed = _obj(workflowJobs[id])?['jobs'];
    if (listed is! List) continue;
    final key = '$id';
    final found = <CiJob>[];
    for (final entry in listed) {
      final job = _obj(entry);
      final jobId = job?['id'];
      final name = _str(job?['name']);
      if (job == null || jobId is! int || name == null) continue;
      found.add(
        CiJob(
          id: '$jobId',
          name: name,
          state: _checkRunState(job),
          startedAt: _time(job['started_at']),
          finishedAt: _time(job['completed_at']),
          webUrl: _webUrl(job['html_url']),
          hasLog: true,
        ),
      );
    }
    if (found.isEmpty && workflowJobs[id] == null) continue;
    order.add(key);
    names[key] = _str(item['name']) ?? key;
    urls[key] = _webUrl(item['html_url']);
    jobs[key] = found;
  }

  final runs = [
    for (final key in order)
      CiRun(
        id: key,
        name: names[key]!,
        state: ciStateOf(jobs[key]!.map((j) => j.state)),
        webUrl: urls[key],
        // The API lists check runs in no useful order; by name, shards and
        // matrix entries line up the way their names count.
        jobs: List.unmodifiable(
          [...jobs[key]!]..sort((x, y) => compareJobNames(x.name, y.name)),
        ),
      ),
  ];

  final statuses = _obj(combinedStatus)?['statuses'];
  if (statuses is List) {
    final statusJobs = <CiJob>[];
    for (final entry in statuses) {
      final item = _obj(entry);
      final name = _str(item?['context']);
      if (item == null || name == null) continue;
      statusJobs.add(
        CiJob(
          id: '${item['id'] ?? name}',
          name: name,
          state: _commitStatusState(item['state']),
          hint: _str(item['description']) ?? '',
          webUrl: _webUrl(item['target_url']),
        ),
      );
    }
    if (statusJobs.isNotEmpty) {
      runs.add(
        CiRun(
          id: kStatusesRunId,
          name: '',
          state: ciStateOf(statusJobs.map((j) => j.state)),
          jobs: List.unmodifiable(statusJobs),
        ),
      );
    }
  }
  return List.unmodifiable(runs);
}

/// Orders two job names case-insensitively, reading each run of digits as
/// one number, so `Tests (2/4)` comes before `Tests (10/12)`.
int compareJobNames(String a, String b) {
  final digits = RegExp(r'\d+|\D+');
  final xs = digits.allMatches(a.toLowerCase()).map((m) => m[0]!).toList();
  final ys = digits.allMatches(b.toLowerCase()).map((m) => m[0]!).toList();
  for (var i = 0; i < xs.length && i < ys.length; i++) {
    final x = xs[i], y = ys[i];
    final nx = int.tryParse(x), ny = int.tryParse(y);
    final c = nx != null && ny != null ? nx.compareTo(ny) : x.compareTo(y);
    if (c != 0) return c;
  }
  final c = xs.length.compareTo(ys.length);
  return c != 0 ? c : a.compareTo(b);
}

/// The workflow runs in a `/actions/runs` answer that none of the check runs
/// belong to, by id, so their jobs can be read from the runs instead.
List<int> workflowsWithoutCheckRuns({Object? checkRuns, Object? workflowRuns}) {
  final suites = <int>{};
  final checks = _obj(checkRuns)?['check_runs'];
  if (checks is List) {
    for (final entry in checks) {
      final suite = _obj(_obj(entry)?['check_suite'])?['id'];
      if (suite is int) suites.add(suite);
    }
  }
  final ids = <int>[];
  final wr = _obj(workflowRuns)?['workflow_runs'];
  if (wr is List) {
    for (final entry in wr) {
      final item = _obj(entry);
      final id = item?['id'];
      final suite = item?['check_suite_id'];
      if (id is int && !suites.contains(suite)) ids.add(id);
    }
  }
  return ids;
}
