import 'forge_error.dart';
import 'review_comments.dart';

// Writing to a forge: what may be sent, and whether this token may send it.
// Kept apart from the read-only Forge interface so that everything that only
// reads — and every fake standing in for it — stays untouched by writes.

/// What a reviewer concludes when submitting a review. A plain comment is
/// not one: it is sent with [ForgeActions.commentOnPullRequest].
enum ReviewDecision { approve, requestChanges }

/// How a request's commits land on its target branch.
enum MergeMethod { merge, squash, rebase }

/// Whether [decision] means anything without text. An approval stands on its
/// own; a request for changes that says nothing is not one.
bool reviewNeedsBody(ReviewDecision decision) =>
    decision != ReviewDecision.approve;

/// What the token in use may do on this repository, as far as the forge
/// says.
sealed class ForgeWriteAccess {
  const ForgeWriteAccess();
}

/// Writes may be tried. [confirmed] is false when the forge does not report
/// what a token may do — a fine-grained GitHub token, or a GitLab that keeps
/// it to itself — so a refusal can still come back from the write itself.
class WriteAllowed extends ForgeWriteAccess {
  final bool confirmed;
  const WriteAllowed({required this.confirmed});

  @override
  bool operator ==(Object other) =>
      other is WriteAllowed && other.confirmed == confirmed;
  @override
  int get hashCode => Object.hash(WriteAllowed, confirmed);
  @override
  String toString() => 'WriteAllowed(confirmed: $confirmed)';
}

/// The token can read here but not write; [scope] is the one it lacks.
class WriteReadOnly extends ForgeWriteAccess {
  final String scope;
  const WriteReadOnly(this.scope);

  @override
  bool operator ==(Object other) =>
      other is WriteReadOnly && other.scope == scope;
  @override
  int get hashCode => Object.hash(WriteReadOnly, scope);
  @override
  String toString() => 'WriteReadOnly($scope)';
}

/// No token is on file for this forge, so nothing can be written.
class WriteNoToken extends ForgeWriteAccess {
  const WriteNoToken();

  @override
  bool operator ==(Object other) => other is WriteNoToken;
  @override
  int get hashCode => (WriteNoToken).hashCode;
  @override
  String toString() => 'WriteNoToken';
}

/// Why writing is not offered right now.
enum WriteBlock {
  /// The person has not turned forge actions on.
  off,

  /// The repository is not on a forge this app knows.
  noForge,

  /// No token is on file for the forge.
  noToken,

  /// The token may read but not write.
  readOnly,
}

/// Why writing is blocked, or null when it may be tried. [access] is null
/// when the repository is not on a forge. The switch comes first: with it
/// off nothing about the token was ever asked.
WriteBlock? writeBlock({
  required bool enabled,
  required ForgeWriteAccess? access,
}) {
  if (!enabled) return WriteBlock.off;
  return switch (access) {
    null => WriteBlock.noForge,
    WriteNoToken() => WriteBlock.noToken,
    WriteReadOnly() => WriteBlock.readOnly,
    WriteAllowed() => null,
  };
}

/// Write access to one repository's pull requests.
///
/// Every method checks its arguments before anything goes out and throws
/// [ArgumentError] synchronously for one no forge would accept, so a caller's
/// bug never becomes a request. Failures from the forge arrive as
/// `ForgeError`s.
abstract class ForgeActions {
  /// The review decisions this forge can record.
  Set<ReviewDecision> get reviewDecisions;

  /// What the token in use may do here. Asks the forge at most once per
  /// call, and never when there is no token.
  Future<ForgeWriteAccess> writeAccess();

  /// Adds a plain comment to request [number].
  Future<void> commentOnPullRequest(int number, String body);

  /// Adds [body] to the thread [threadId] on request [number] — an id as the
  /// conversation read from this same forge reported it.
  Future<void> replyToThread(int number, String threadId, String body);

  /// Records [decision] on request [number] for the commit [headSha] the
  /// reviewer was looking at.
  Future<void> submitReview(
    int number, {
    required ReviewDecision decision,
    required String headSha,
    String body = '',
  });

  /// Sends [comments], written on lines of the diff [diff] names, as one
  /// review on request [number], with [decision] when one was made and
  /// [body] as its summary. A null [decision] is a review that only
  /// comments.
  ///
  /// Throws [ForgeDiffMoved] without writing anything when the forge can
  /// tell its diff is no longer [diff]. When the forge records the decision
  /// apart from the comments and the comments then fail, the decision
  /// stands and a [ForgeApprovedCommentFailed] says so.
  Future<void> submitLineReview(
    int number, {
    required ReviewDiffRefs diff,
    required List<DraftComment> comments,
    ReviewDecision? decision,
    String body = '',
  });

  /// The merge methods this repository allows, as far as the forge says.
  /// A read, made only when a merge is about to be offered.
  Future<Set<MergeMethod>> mergeMethods();

  /// Merges request [number] with [method]. The forge refuses when the
  /// request's head is no longer [headSha], so a push made since the review
  /// opened is never merged unseen. The merge commit, if any, is made by the
  /// forge.
  Future<void> mergePullRequest(
    int number, {
    required MergeMethod method,
    required String headSha,
  });

  /// Closes request [number], or reopens it when [open].
  Future<void> setPullRequestOpen(int number, {required bool open});

  /// Opens a request to merge the branch [source] into [target], both on
  /// this repository, and returns the number the forge gave it. A [draft]
  /// is marked as one, in whatever way this forge records it.
  Future<int> createPullRequest({
    required String source,
    required String target,
    required String title,
    String body = '',
    bool draft = false,
  });

  /// Starts again the CI runs on [headSha] that failed and that this forge
  /// can restart, and says how many were restarted and how many the forge
  /// refused. CI reported by an outside service cannot be restarted here.
  Future<RerunResult> rerunFailedChecks(String headSha);

  /// Starts again the one CI job with [jobId] ([CiJob.id], for a finished
  /// job of this forge's own CI). [ArgumentError] for an id this forge never
  /// hands out; a job the forge will not restart comes back as a refusal.
  Future<void> rerunJob(String jobId);

  /// Opens an issue on this repository and returns the number the forge
  /// gave it.
  Future<int> createIssue({required String title, String body = ''});

  /// Adds a plain comment to issue [number].
  Future<void> commentOnIssue(int number, String body);

  /// Closes issue [number], or reopens it when [open].
  Future<void> setIssueOpen(int number, {required bool open});

  /// The names of the labels an issue here can carry, as the forge lists
  /// them. A read, made only when labels are about to be edited.
  Future<List<String>> issueLabels();

  /// Puts the labels [add] on issue [number] and takes [remove] off it,
  /// leaving every other label it carries as it is — including one put on
  /// since this caller last read the issue.
  Future<void> editIssueLabels(
    int number, {
    required Set<String> add,
    required Set<String> remove,
  });
}

/// What turns the labels [current] into [chosen]: the names to put on and
/// the names to take off. Both empty when nothing changed.
({Set<String> add, Set<String> remove}) labelChanges(
  Iterable<String> current,
  Iterable<String> chosen,
) {
  final had = current.toSet();
  final want = chosen.toSet();
  return (add: want.difference(had), remove: had.difference(want));
}

/// Checks a label edit before it is sent: something to change, no blank
/// name, and no name both put on and taken off.
void checkLabelEdit(Set<String> add, Set<String> remove) {
  if (add.isEmpty && remove.isEmpty) {
    throw ArgumentError('nothing to change');
  }
  for (final name in [...add, ...remove]) {
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'label', 'must not be blank');
    }
  }
  if (add.intersection(remove).isNotEmpty) {
    throw ArgumentError('a label cannot be both added and removed');
  }
}

/// Checks a new issue before it is sent: a forge refuses one without a
/// title.
void checkNewIssue(String title) {
  if (title.trim().isEmpty) {
    throw ArgumentError.value(title, 'title', 'must not be empty');
  }
}

/// What re-running failed CI came to: runs restarted, and runs the forge
/// refused to restart. Both zero when nothing had failed.
class RerunResult {
  final int started;
  final int refused;
  const RerunResult({required this.started, required this.refused});

  @override
  bool operator ==(Object other) =>
      other is RerunResult &&
      other.started == started &&
      other.refused == refused;
  @override
  int get hashCode => Object.hash(started, refused);
  @override
  String toString() => 'RerunResult(started: $started, refused: $refused)';
}

/// Restarts each of [ids] with [restart] and says how many took.
///
/// One the forge refuses — too old to re-run, already running again, not
/// allowed — does not stop the rest, since each run stands on its own. Only
/// when every one was refused does the first refusal reach the caller, so a
/// refusal is never reported as "nothing to restart". A failure that is not
/// a refusal (offline, rate limited) stops at once.
Future<RerunResult> restartEach(
  List<int> ids,
  Future<void> Function(int id) restart,
) async {
  var count = 0;
  var refused = 0;
  ForgeError? firstRefusal;
  for (final id in ids) {
    try {
      await restart(id);
      count++;
    } on ForgeError catch (e) {
      if (e is! ForgeRejected && e is! ForgeForbidden) rethrow;
      firstRefusal ??= e;
      refused++;
    }
  }
  final refusal = firstRefusal;
  if (count == 0 && refusal != null) throw refusal;
  return RerunResult(started: count, refused: refused);
}

final _fullSha = RegExp(r'^(?:[0-9a-f]{40}|[0-9a-f]{64})$');

/// Checks what every write shares. Thrown, not returned, so it cannot be
/// mistaken for a sanitiser.
void checkWriteNumber(int number) {
  if (number < 1) {
    throw ArgumentError.value(number, 'number', 'must be positive');
  }
}

void checkWriteBody(String body) {
  if (body.trim().isEmpty) {
    throw ArgumentError.value(body, 'body', 'must not be empty');
  }
}

void checkWriteSha(String sha) {
  if (!_fullSha.hasMatch(sha)) {
    throw ArgumentError.value(sha, 'headSha', 'must be a full commit id');
  }
}

/// Checks a review before it is sent: a decision this forge records, a full
/// commit id, and text where the decision needs it.
void checkReview(
  Set<ReviewDecision> offered,
  ReviewDecision decision,
  String headSha,
  String body,
) {
  if (!offered.contains(decision)) {
    throw ArgumentError.value(decision, 'decision', 'not offered here');
  }
  checkWriteSha(headSha);
  if (reviewNeedsBody(decision)) checkWriteBody(body);
}
