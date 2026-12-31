import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';

/// Where a pull request or merge request stands. A draft is an open request
/// its author has marked not-ready; the forges model that as a flag, and it is
/// collapsed here because it reads as its own state.
enum PullRequestState { open, draft, merged, closed }

enum IssueState { open, closed }

/// One CI job's outcome. [unknown] is what a state this version does not
/// recognise becomes: a forge adding one must not crash a running client, and
/// must not be reported as passing.
enum CheckState {
  queued,
  running,
  success,
  failure,
  cancelled,
  skipped,
  unknown,
}

/// What the CI for a commit amounts to, once every job is taken together.
enum ChecksOverall { none, running, success, failure, mixed }

/// Someone on a forge. Display names are optional and frequently absent.
@freezed
abstract class ForgeUser with _$ForgeUser {
  const ForgeUser._();
  const factory ForgeUser({
    required String login,
    @Default('') String displayName,
    @Default('') String avatarUrl,
  }) = _ForgeUser;

  /// The name to put on screen: whichever of the two the forge actually has.
  String get shown => displayName.isEmpty ? login : displayName;
}

/// A pull request on GitHub or a merge request on GitLab.
@freezed
abstract class PullRequest with _$PullRequest {
  const factory PullRequest({
    /// The number a human sees and a URL carries — GitHub's `number`, GitLab's
    /// `iid`. GitLab's global `id` is a different number that addresses a
    /// different request, and must never be used here.
    required int number,
    required String title,
    required PullRequestState state,
    required ForgeUser author,
    required String sourceBranch,
    required String targetBranch,

    /// Commit at the head of the source branch. CI is fetched separately and
    /// keyed by this, so a request list and a branch badge asking about the
    /// same commit share one answer.
    required String headSha,
    DateTime? updatedAt,
  }) = _PullRequest;
}

/// One request read on its own, with the description the list endpoints
/// leave out. [body] is the author's Markdown as written, empty when there is
/// none.
@freezed
abstract class PullRequestDetail with _$PullRequestDetail {
  const factory PullRequestDetail({
    required PullRequest request,
    @Default('') String body,
  }) = _PullRequestDetail;
}

@freezed
abstract class Issue with _$Issue {
  const factory Issue({
    required int number,
    required String title,
    required IssueState state,
    required ForgeUser author,
    @Default(<String>[]) List<String> labels,
    DateTime? updatedAt,
  }) = _Issue;
}

/// One issue read on its own, with the description the list endpoint leaves
/// out. [body] is the author's Markdown as written, empty when there is none.
@freezed
abstract class IssueDetail with _$IssueDetail {
  const factory IssueDetail({required Issue issue, @Default('') String body}) =
      _IssueDetail;
}

/// One CI job. [detailsHint] is whatever short explanation the forge offered,
/// and may be empty.
@freezed
abstract class CheckRun with _$CheckRun {
  const factory CheckRun({
    required String name,
    required CheckState state,
    @Default('') String detailsHint,
  }) = _CheckRun;
}

/// One job of a CI run: a GitHub Actions job or check run, a GitLab job.
@freezed
abstract class CiJob with _$CiJob {
  const CiJob._();
  const factory CiJob({
    /// The forge's id for the job, as text. Opaque to everything but the
    /// forge that issued it.
    required String id,
    required String name,
    required CheckState state,
    DateTime? startedAt,
    DateTime? finishedAt,

    /// The job's page on the forge, when it has one.
    Uri? webUrl,

    /// A one-line summary the job posted about itself, if any: a check
    /// run's output title, a commit status's description.
    @Default('') String hint,

    /// Whether the forge serves this job's log through its API. A check run
    /// posted by a third-party app has none: its details live on that app.
    @Default(false) bool hasLog,
  }) = _CiJob;

  /// Whether the job is still to finish, so its log can still grow.
  bool get active => state == CheckState.queued || state == CheckState.running;

  /// Whether the job can be started again from here: it ran on the forge's
  /// own CI ([hasLog] — an outside app's check is restarted on that app) and
  /// has an outcome. A job skipped or waiting for someone never ran to
  /// restart.
  bool get rerunnable =>
      hasLog &&
      (state == CheckState.failure ||
          state == CheckState.cancelled ||
          state == CheckState.success);
}

/// The [CiRun.id] of the run gathering a commit's legacy commit statuses.
/// It has no name of its own: the interface names it in its own language.
const kStatusesRunId = 'statuses';

/// One CI run for a commit — a GitHub workflow run (or the check runs one app
/// posted), a GitLab pipeline — and its jobs.
@freezed
abstract class CiRun with _$CiRun {
  const CiRun._();
  const factory CiRun({
    required String id,
    required String name,
    required CheckState state,
    Uri? webUrl,
    @Default(<CiJob>[]) List<CiJob> jobs,
  }) = _CiRun;

  bool get active =>
      jobs.any((j) => j.active) ||
      state == CheckState.queued ||
      state == CheckState.running;
}

/// A job's log as read: its text, cut to its last part when it was longer
/// than worth holding, which [truncated] says.
@freezed
abstract class JobLog with _$JobLog {
  const factory JobLog({required String text, @Default(false) bool truncated}) =
      _JobLog;
}

/// What is left of the forge's hourly budget.
@freezed
abstract class ForgeRateLimit with _$ForgeRateLimit {
  const factory ForgeRateLimit({
    required int remaining,
    required int limit,
    DateTime? resetAt,
  }) = _ForgeRateLimit;
}

/// Every CI job for one commit, plus what they add up to.
@freezed
abstract class ChecksSummary with _$ChecksSummary {
  const ChecksSummary._();
  const factory ChecksSummary({
    required ChecksOverall overall,
    @Default(<CheckRun>[]) List<CheckRun> runs,
  }) = _ChecksSummary;

  /// Derives the overall state from [runs].
  ///
  /// Order matters: a failure outranks work still in progress, because a red
  /// job is actionable before the rest finish. Anything that is neither a
  /// success nor a failure nor in progress — skipped, cancelled, or a state
  /// this version does not know — leaves the result mixed rather than green,
  /// so an unrecognised outcome is never reported as passing.
  factory ChecksSummary.from(List<CheckRun> runs) {
    if (runs.isEmpty) {
      return const ChecksSummary(overall: ChecksOverall.none);
    }
    final states = runs.map((r) => r.state).toList(growable: false);
    final ChecksOverall overall;
    if (states.contains(CheckState.failure)) {
      overall = ChecksOverall.failure;
    } else if (states.contains(CheckState.queued) ||
        states.contains(CheckState.running)) {
      overall = ChecksOverall.running;
    } else if (states.every((s) => s == CheckState.success)) {
      overall = ChecksOverall.success;
    } else {
      overall = ChecksOverall.mixed;
    }
    return ChecksSummary(overall: overall, runs: runs);
  }
}

/// What a reviewer concluded when submitting a review. [unknown] is what a
/// state this version does not recognise becomes.
enum ReviewVerdict { approved, changesRequested, commented, dismissed, unknown }

/// Which side of a diff a review thread is anchored to.
enum DiffSide { left, right }

/// One comment by someone on a request or issue.
@freezed
abstract class ForgeComment with _$ForgeComment {
  const factory ForgeComment({
    required String id,
    required ForgeUser author,
    DateTime? createdAt,
    @Default('') String body,
  }) = _ForgeComment;
}

/// One item in a conversation: a plain comment, a submitted review, or a
/// thread of comments anchored to a line of the diff.
@freezed
sealed class ConversationEntry with _$ConversationEntry {
  const ConversationEntry._();

  const factory ConversationEntry.comment(ForgeComment comment) =
      ConversationComment;

  const factory ConversationEntry.review({
    required String id,
    required ForgeUser author,
    DateTime? submittedAt,
    required ReviewVerdict verdict,
    @Default('') String body,
  }) = ConversationReview;

  const factory ConversationEntry.thread({
    required String id,
    @Default('') String path,
    int? line,
    int? startLine,
    @Default('') String excerpt,
    @Default('') String commitSha,
    DiffSide? side,
    @Default(false) bool outdated,
    bool? resolved,
    required List<ForgeComment> comments,
  }) = ConversationThread;

  /// When this entry happened, or null when the forge did not say. A thread
  /// is dated by its first comment.
  DateTime? get at => switch (this) {
    ConversationComment(:final comment) => comment.createdAt,
    ConversationReview(:final submittedAt) => submittedAt,
    ConversationThread(:final comments) =>
      comments.isEmpty ? null : comments.first.createdAt,
  };
}

/// A reviewer's standing decision on a request.
@freezed
abstract class ReviewerVerdict with _$ReviewerVerdict {
  const factory ReviewerVerdict({
    required ForgeUser reviewer,
    required ReviewVerdict verdict,
  }) = _ReviewerVerdict;
}

/// Everything said on a request or issue, oldest first. When [truncated], the
/// forge held more than could be read and [shownUntil] is the time up to
/// which the entries are complete.
@freezed
abstract class Conversation with _$Conversation {
  const factory Conversation({
    @Default([]) List<ConversationEntry> entries,
    @Default([]) List<ReviewerVerdict> verdicts,
    @Default(false) bool truncated,
    DateTime? shownUntil,
  }) = _Conversation;
}
