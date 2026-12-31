import 'ci_log.dart';
import 'forge_error.dart';
import 'forge_host.dart';
import 'models.dart';

/// Read access to one repository on one forge.
///
/// Implementations answer for a single repository fixed at construction, so
/// no method takes a project argument. Every method either returns data or
/// throws a [ForgeError]; none returns an empty list to mean failure.
///
/// This is the only forge type the UI layers know about. They never see
/// HTTP, JSON, or a status code, which is what lets them be tested against a
/// fake with no network at all.
abstract class Forge {
  /// The repository this instance answers for.
  ForgeHost get host;

  /// Open requests, most recently updated first, capped at [limit].
  Future<List<PullRequest>> pullRequests({int limit = 50});

  /// Open requests whose source branch is [branch], capped at [limit].
  /// Usually zero or one, but a branch can back more than one request across
  /// different targets.
  Future<List<PullRequest>> pullRequestsForBranch(
    String branch, {
    int limit = 50,
  });

  /// Request [number] with its description, whatever its state. Throws
  /// [ArgumentError] for a number no forge hands out, and [ForgeError] when
  /// the request cannot be read — including when it is not visible, since
  /// without it there is nothing left to show.
  Future<PullRequestDetail> pullRequest(int number);

  /// CI status for [ref], which may be a sha or a branch name. A repository
  /// with no CI configured reports [ChecksOverall.none] rather than throwing.
  Future<ChecksSummary> checksForRef(String ref);

  /// The CI runs for commit [sha] and their jobs, newest first where the
  /// forge orders them. A commit nothing ran for has none. [sha] must be a
  /// full or abbreviated commit id; anything else is refused as
  /// [ForgeMalformed] before a request goes out.
  Future<List<CiRun>> ciRuns(String sha);

  /// The log of the job with [jobId] ([CiJob.id], for a job with
  /// [CiJob.hasLog]), cut to its last [maxChars] characters. [ArgumentError]
  /// for an id this forge never hands out.
  Future<JobLog> jobLog(String jobId, {int maxChars = kJobLogTail});

  /// Open issues, most recently updated first, capped at [limit].
  Future<List<Issue>> issues({int limit = 50});

  /// Issue [number] with its description, whatever its state. Throws
  /// [ArgumentError] for a number no forge hands out, and [ForgeError] when
  /// the issue cannot be read — including when it is not visible, or when the
  /// number names a pull request rather than an issue.
  Future<IssueDetail> issue(int number);

  /// Everything said on pull request [number]: comments, reviews and diff
  /// threads, oldest first. Throws [ArgumentError] for `number < 1`
  /// synchronously, before any request, and [ForgeError] otherwise.
  Future<Conversation> pullRequestConversation(int number);

  /// Everything said on issue [number], oldest first. Throws [ArgumentError]
  /// for `number < 1` synchronously, before any request, and [ForgeError]
  /// otherwise.
  Future<Conversation> issueConversation(int number);

  /// The branch this repository treats as its trunk, or null when the forge
  /// did not say — because the repository is not visible, or answered
  /// without naming one.
  ///
  /// Callers use it to decide whether naming a branch tells a reader
  /// anything. Never substitute a guess: assuming "main" hides exactly the
  /// pull requests whose target is worth pointing out.
  Future<String?> defaultBranch();
}
