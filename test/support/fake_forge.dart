import 'dart:async';

import 'package:mergelio/domain/forge/forge.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/ci_log.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/forge/review_comments.dart';

/// A [Forge] whose answers and failures a test controls directly.
///
/// Each method can be armed with an error so a single failing call can be
/// exercised without failing the rest, and each call is counted so refresh
/// and caching behaviour can be asserted.
class FakeForge implements Forge {
  String? trunk;

  @override
  final ForgeHost host;

  final List<PullRequest> pullRequestsResult;
  final List<Issue> issuesResult;
  final ChecksSummary checksResult;

  /// Answers by the ref asked about, consulted before [checksResult]. Left
  /// mutable so a test can move a commit's CI along between reads.
  final Map<String, ChecksSummary> checksBySha;

  /// Failures by the ref asked about, so one commit's CI can fail while the
  /// rest answer.
  final Map<String, ForgeError> checksErrorsBySha = {};

  /// Details by number. A number with no entry answers [ForgeNotVisible],
  /// the way a forge answers for a request it does not have.
  final Map<int, PullRequestDetail> details;

  /// Issue details by number. A number with no entry answers
  /// [ForgeNotVisible].
  final Map<int, IssueDetail> issueDetails;

  /// Conversations by number, used for both pull requests and issues. A
  /// number with no entry answers [ForgeNotVisible].
  final Map<int, Conversation> conversations;

  /// Not final, so a test can make one conversation read fail and the next
  /// succeed.
  ForgeError? conversationError;
  int conversationCalls = 0;

  /// When set, a conversation read waits on it before answering, so a test
  /// can act while the read is still under way.
  Completer<void>? conversationGate;

  Future<Conversation> _conversation(int number) async {
    conversationCalls++;
    await conversationGate?.future;
    final error = conversationError;
    if (error != null) throw error;
    final c = conversations[number];
    if (c == null) throw const ForgeNotVisible();
    return c;
  }

  @override
  Future<Conversation> pullRequestConversation(int number) =>
      _conversation(number);

  @override
  Future<Conversation> issueConversation(int number) => _conversation(number);

  /// Not final, so a test can make one issue read fail and the next succeed.
  ForgeError? issueError;
  int issueCalls = 0;

  /// Not final, so a test can make one list read fail and the next succeed.
  ForgeError? pullRequestsError;
  final ForgeError? pullRequestsForBranchError;
  final ForgeError? issuesError;
  final ForgeError? checksError;

  /// Not final, so a test can make one detail lookup fail and the next
  /// succeed.
  ForgeError? pullRequestError;

  int pullRequestsCalls = 0;
  int pullRequestsForBranchCalls = 0;
  int issuesCalls = 0;
  int checksCalls = 0;
  int pullRequestCalls = 0;

  /// Refs asked about, in order, so a test can prove a commit was queried.
  final List<String> checkedRefs = [];

  FakeForge({
    required this.host,
    List<PullRequest> pullRequests = const [],
    List<Issue> issues = const [],
    ChecksSummary? checks,
    this.pullRequestsError,
    this.pullRequestsForBranchError,
    this.issuesError,
    this.checksError,
    this.pullRequestError,
    this.details = const {},
    this.issueDetails = const {},
    this.issueError,
    this.conversations = const {},
    Map<String, ChecksSummary>? checksBySha,
  }) : checksBySha = checksBySha ?? {},
       pullRequestsResult = pullRequests,
       issuesResult = issues,
       checksResult =
           checks ?? const ChecksSummary(overall: ChecksOverall.none);

  /// When set, a list read waits on it before answering, so a test can act
  /// while the read is under way.
  Future<void>? pullRequestsHold;

  @override
  Future<List<PullRequest>> pullRequests({int limit = 50}) async {
    pullRequestsCalls++;
    final hold = pullRequestsHold;
    if (hold != null) await hold;
    final error = pullRequestsError;
    if (error != null) throw error;
    return pullRequestsResult.take(limit).toList(growable: false);
  }

  @override
  Future<List<PullRequest>> pullRequestsForBranch(
    String branch, {
    int limit = 50,
  }) async {
    pullRequestsForBranchCalls++;
    final error = pullRequestsForBranchError;
    if (error != null) throw error;
    return pullRequestsResult
        .where((p) => p.sourceBranch == branch)
        .take(limit)
        .toList(growable: false);
  }

  /// When set, a detail lookup waits on it before answering, so a test can
  /// act while the lookup is under way.
  Future<void>? pullRequestHold;

  @override
  Future<PullRequestDetail> pullRequest(int number) async {
    pullRequestCalls++;
    final hold = pullRequestHold;
    if (hold != null) await hold;
    final error = pullRequestError;
    if (error != null) throw error;
    final detail = details[number];
    if (detail == null) throw const ForgeNotVisible();
    return detail;
  }

  @override
  Future<IssueDetail> issue(int number) async {
    issueCalls++;
    final error = issueError;
    if (error != null) throw error;
    final detail = issueDetails[number];
    if (detail == null) throw const ForgeNotVisible();
    return detail;
  }

  @override
  Future<ChecksSummary> checksForRef(String ref) async {
    checksCalls++;
    checkedRefs.add(ref);
    final error = checksError ?? checksErrorsBySha[ref];
    if (error != null) throw error;
    return checksBySha[ref] ?? checksResult;
  }

  @override
  Future<List<Issue>> issues({int limit = 50}) async {
    issuesCalls++;
    final error = issuesError;
    if (error != null) throw error;
    return issuesResult.take(limit).toList(growable: false);
  }

  @override
  Future<String?> defaultBranch() async => trunk;

  /// CI runs by commit, and logs by job id, for [ciRuns] and [jobLog].
  final Map<String, List<CiRun>> ciRunsBySha = {};
  final Map<String, JobLog> jobLogs = {};
  Object? ciError;
  final List<String> ciRunReads = [];
  final List<String> jobLogReads = [];

  @override
  Future<List<CiRun>> ciRuns(String sha) async {
    ciRunReads.add(sha);
    final error = ciError;
    if (error != null) throw error;
    return ciRunsBySha[sha] ?? const [];
  }

  @override
  Future<JobLog> jobLog(String jobId, {int maxChars = kJobLogTail}) async {
    jobLogReads.add(jobId);
    final log = jobLogs[jobId];
    if (log == null) throw const ForgeNotVisible();
    return log;
  }
}

/// A [FakeForge] that also takes writes, recording each one instead of
/// sending it anywhere.
class FakeWritableForge extends FakeForge implements ForgeActions {
  FakeWritableForge({
    required super.host,
    super.conversations,
    super.issueDetails,
    this.access = const WriteAllowed(confirmed: true),
    Set<ReviewDecision>? decisions,
  }) : reviewDecisions =
           decisions ??
           const {ReviewDecision.approve, ReviewDecision.requestChanges};

  @override
  final Set<ReviewDecision> reviewDecisions;

  /// What [writeAccess] answers. Not final, so a test can change it.
  ForgeWriteAccess access;
  int writeAccessCalls = 0;

  /// Armed to make the next writes fail: a ForgeError as the forge would
  /// answer, or an ArgumentError as a refused argument would.
  Object? writeError;

  /// When set, a write waits on it, so a test can act while one is under way.
  Completer<void>? writeGate;

  final List<(int, String)> comments = [];
  final List<(int, String, String)> replies = [];
  final List<(int, ReviewDecision, String, String)> reviews = [];

  /// Each line review sent: number, diff, comments, decision, summary.
  final List<(int, ReviewDiffRefs, List<DraftComment>, ReviewDecision?, String)>
  lineReviews = [];
  final List<(int, MergeMethod, String)> merges = [];
  final List<(int, bool)> openChanges = [];
  final List<String> reruns = [];

  /// What [mergeMethods] answers. Not final, so a test can change it.
  Set<MergeMethod> methods = const {
    MergeMethod.merge,
    MergeMethod.squash,
    MergeMethod.rebase,
  };
  int mergeMethodsCalls = 0;

  /// What [rerunFailedChecks] says it restarted and had refused.
  RerunResult rerunResult = const RerunResult(started: 1, refused: 0);

  /// Armed to make reading merge methods fail.
  Object? methodsError;

  @override
  Future<Set<MergeMethod>> mergeMethods() async {
    mergeMethodsCalls++;
    final error = methodsError;
    if (error != null) throw error;
    return methods;
  }

  @override
  Future<void> mergePullRequest(
    int number, {
    required MergeMethod method,
    required String headSha,
  }) => _write(() => merges.add((number, method, headSha)));

  @override
  Future<void> setPullRequestOpen(int number, {required bool open}) =>
      _write(() => openChanges.add((number, open)));

  /// Each request opened: source, target, title, body, draft.
  final List<(String, String, String, String, bool)> created = [];

  /// The number [createPullRequest] hands back.
  int createdNumber = 12;

  @override
  Future<int> createPullRequest({
    required String source,
    required String target,
    required String title,
    String body = '',
    bool draft = false,
  }) async {
    await _write(() => created.add((source, target, title, body, draft)));
    return createdNumber;
  }

  @override
  Future<RerunResult> rerunFailedChecks(String headSha) async {
    await _write(() => reruns.add(headSha));
    return rerunResult;
  }

  /// Each job restarted on its own, by id.
  final List<String> jobReruns = [];

  @override
  Future<void> rerunJob(String jobId) => _write(() => jobReruns.add(jobId));

  /// Each issue opened: title, body.
  final List<(String, String)> createdIssues = [];

  /// The number [createIssue] hands back.
  int createdIssueNumber = 21;

  final List<(int, String)> issueComments = [];
  final List<(int, bool)> issueOpenChanges = [];

  /// Each label edit: number, added, removed.
  final List<(int, Set<String>, Set<String>)> labelEdits = [];

  /// What [issueLabels] answers. Not final, so a test can change it.
  List<String> repoLabels = const ['bug', 'docs', 'enhancement'];
  int issueLabelsCalls = 0;

  /// Armed to make reading the labels fail.
  Object? labelsError;

  @override
  Future<int> createIssue({required String title, String body = ''}) async {
    await _write(() => createdIssues.add((title, body)));
    return createdIssueNumber;
  }

  @override
  Future<void> commentOnIssue(int number, String body) =>
      _write(() => issueComments.add((number, body)));

  @override
  Future<void> setIssueOpen(int number, {required bool open}) =>
      _write(() => issueOpenChanges.add((number, open)));

  @override
  Future<List<String>> issueLabels() async {
    issueLabelsCalls++;
    final error = labelsError;
    if (error != null) throw error;
    return repoLabels;
  }

  @override
  Future<void> editIssueLabels(
    int number, {
    required Set<String> add,
    required Set<String> remove,
  }) => _write(() => labelEdits.add((number, add, remove)));

  /// Armed to make the next access checks fail.
  ForgeError? accessError;

  @override
  Future<ForgeWriteAccess> writeAccess() async {
    writeAccessCalls++;
    final error = accessError;
    if (error != null) throw error;
    return access;
  }

  Future<void> _write(void Function() record) async {
    await writeGate?.future;
    final error = writeError;
    if (error != null) throw error;
    record();
  }

  @override
  Future<void> commentOnPullRequest(int number, String body) =>
      _write(() => comments.add((number, body)));

  @override
  Future<void> replyToThread(int number, String threadId, String body) =>
      _write(() => replies.add((number, threadId, body)));

  @override
  Future<void> submitReview(
    int number, {
    required ReviewDecision decision,
    required String headSha,
    String body = '',
  }) => _write(() => reviews.add((number, decision, headSha, body)));

  @override
  Future<void> submitLineReview(
    int number, {
    required ReviewDiffRefs diff,
    required List<DraftComment> comments,
    ReviewDecision? decision,
    String body = '',
  }) => _write(() => lineReviews.add((number, diff, comments, decision, body)));
}

/// [summary]'s checks as the one run a review lists them under, each job
/// with a log, numbered from 1.
List<CiRun> runsFromSummary(ChecksSummary? summary) =>
    summary == null || summary.runs.isEmpty
    ? const []
    : [
        CiRun(
          id: '1',
          name: 'CI',
          state: ciStateOf(summary.runs.map((r) => r.state)),
          jobs: [
            for (var i = 0; i < summary.runs.length; i++)
              CiJob(
                id: '${i + 1}',
                name: summary.runs[i].name,
                state: summary.runs[i].state,
                hint: summary.runs[i].detailsHint,
                hasLog: true,
              ),
          ],
        ),
      ];
