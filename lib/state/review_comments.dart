import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/forge/review_comments.dart';
import 'review.dart';

/// One request, wherever it is reviewed from: comments written on it belong
/// to it, not to one opening of the review.
typedef PendingReviewKey = ({String repoPath, int number});

/// The line comments written on a request and not yet sent, or null when
/// there are none.
class PendingReviewNotifier extends StateNotifier<PendingReview?> {
  PendingReviewNotifier() : super(null);

  /// Adds a comment written on the diff [diff] names. Comments in one review
  /// are all about one diff, so with comments already pending on another
  /// this throws [StateError]; the caller sends or discards those first.
  void add(
    ReviewDiffRefs diff, {
    required String path,
    required String? oldPath,
    required DiffAnchor start,
    required DiffAnchor end,
    required String body,
  }) {
    final current = state;
    if (current != null && current.diff != diff) {
      throw StateError('comments are pending on another diff');
    }
    state = (current ?? PendingReview(diff: diff)).add(
      path: path,
      oldPath: oldPath,
      start: start,
      end: end,
      body: body,
    );
  }

  void edit(int id, String body) {
    final current = state;
    if (current != null) state = current.edit(id, body);
  }

  /// Removes one comment; removing the last ends the pending review.
  void remove(int id) {
    final current = state;
    if (current == null) return;
    final next = current.remove(id);
    state = next.comments.isEmpty ? null : next;
  }

  /// Records that the forge no longer shows the diff these comments were
  /// written on.
  void markMoved() {
    final current = state;
    if (current != null) state = current.markMoved();
  }

  void discard() => state = null;
}

/// Pending line comments per request. Kept for the session even with
/// nothing watching, so closing the review, or switching repositories, does
/// not throw away what was written. Not saved to disk.
final pendingReviewProvider =
    StateNotifierProvider.family<
      PendingReviewNotifier,
      PendingReview?,
      PendingReviewKey
    >((ref, key) => PendingReviewNotifier());

/// The diff line comments on [target] would be about, or null when its lines
/// are not a request's diff: no request, read tip to tip rather than from
/// the fork point, or no fork point at all.
ReviewDiffRefs? commentableDiff(ReviewTarget target, ReviewSummary summary) {
  final mergeBase = summary.mergeBase;
  if (target.pullRequest == null || !target.threeDot || mergeBase == null) {
    return null;
  }
  return ReviewDiffRefs(
    baseSha: mergeBase,
    startSha: summary.baseSha,
    headSha: summary.headSha,
  );
}
