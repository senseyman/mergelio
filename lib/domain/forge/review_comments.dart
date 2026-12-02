import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../git/diff.dart';
import 'forge_actions.dart';

// Comments written on lines of a pull request's diff, held until they are
// sent as one review, and the shapes each forge wants them in.

/// Where one diff line sits in both versions of the file. A line exists on
/// one side only when added or removed, but both counters run through every
/// line: GitLab names a line by the pair, and the counter of the side a line
/// is missing from says where it falls between that side's lines.
class DiffAnchor {
  final DiffLineType type;
  final int oldPos;
  final int newPos;

  const DiffAnchor({
    required this.type,
    required this.oldPos,
    required this.newPos,
  });

  /// The line number in the old version, or null for an added line.
  int? get oldLine => type == DiffLineType.add ? null : oldPos;

  /// The line number in the new version, or null for a removed line.
  int? get newLine => type == DiffLineType.del ? null : newPos;

  /// Reading order in the hunk: a removed line comes before the added line
  /// sharing its new counter, as git prints them.
  bool isAfter(DiffAnchor other) =>
      oldPos > other.oldPos || newPos > other.newPos;

  @override
  bool operator ==(Object other) =>
      other is DiffAnchor &&
      other.type == type &&
      other.oldPos == oldPos &&
      other.newPos == newPos;

  @override
  int get hashCode => Object.hash(type, oldPos, newPos);

  @override
  String toString() => 'DiffAnchor($type, $oldPos, $newPos)';
}

/// The anchor of every line of [hunk], in order.
List<DiffAnchor> hunkAnchors(DiffHunk hunk) {
  // A side with no lines in the hunk is printed as starting at 0, and kept
  // so: GitLab counts from the same 0 when it names an added line of a new
  // file or a removed line of a deleted one.
  var oldPos = hunk.oldStart;
  var newPos = hunk.newStart;
  return [
    for (final line in hunk.lines)
      () {
        final a = DiffAnchor(type: line.type, oldPos: oldPos, newPos: newPos);
        if (line.type != DiffLineType.add) oldPos++;
        if (line.type != DiffLineType.del) newPos++;
        return a;
      }(),
  ];
}

/// The commits a pull request's diff is read between: [baseSha] where head
/// forked from the target, [startSha] the target's tip, [headSha] the head.
/// A comment is about the diff these name, and nowhere else.
class ReviewDiffRefs {
  final String baseSha;
  final String startSha;
  final String headSha;

  const ReviewDiffRefs({
    required this.baseSha,
    required this.startSha,
    required this.headSha,
  });

  @override
  bool operator ==(Object other) =>
      other is ReviewDiffRefs &&
      other.baseSha == baseSha &&
      other.startSha == startSha &&
      other.headSha == headSha;

  @override
  int get hashCode => Object.hash(baseSha, startSha, headSha);
}

/// One comment on a line, or a run of lines in one hunk, not yet sent.
/// [path] is the file's path in the new version; [oldPath] is set when the
/// file was renamed.
class DraftComment {
  final int id;
  final String path;
  final String? oldPath;
  final DiffAnchor start;
  final DiffAnchor end;
  final String body;

  const DraftComment({
    required this.id,
    required this.path,
    required this.oldPath,
    required this.start,
    required this.end,
    required this.body,
  });

  bool get isRun => start != end;

  DraftComment withBody(String body) => DraftComment(
    id: id,
    path: path,
    oldPath: oldPath,
    start: start,
    end: end,
    body: body,
  );
}

/// The comments written on one request's diff and not yet sent, with the
/// diff they were written on.
class PendingReview {
  final ReviewDiffRefs diff;
  final List<DraftComment> comments;

  /// Set when the forge said its diff is no longer [diff]: these comments
  /// can then only be discarded, whatever the review on screen still shows.
  final bool moved;
  final int _nextId;

  const PendingReview({required this.diff})
    : comments = const [],
      moved = false,
      _nextId = 1;

  const PendingReview._(
    this.diff,
    this.comments,
    this._nextId, {
    this.moved = false,
  });

  PendingReview markMoved() =>
      PendingReview._(diff, comments, _nextId, moved: true);

  PendingReview add({
    required String path,
    required String? oldPath,
    required DiffAnchor start,
    required DiffAnchor end,
    required String body,
  }) => PendingReview._(
    diff,
    [
      ...comments,
      DraftComment(
        id: _nextId,
        path: path,
        oldPath: oldPath,
        start: start,
        end: end,
        body: body,
      ),
    ],
    _nextId + 1,
    moved: moved,
  );

  PendingReview edit(int id, String body) => PendingReview._(
    diff,
    [for (final c in comments) c.id == id ? c.withBody(body) : c],
    _nextId,
    moved: moved,
  );

  PendingReview remove(int id) => PendingReview._(
    diff,
    [
      for (final c in comments)
        if (c.id != id) c,
    ],
    _nextId,
    moved: moved,
  );

  /// The drafts on [path] whose last line is [anchor] — where they show.
  List<DraftComment> endingAt(String path, DiffAnchor anchor) => [
    for (final c in comments)
      if (c.path == path && c.end == anchor) c,
  ];
}

String _githubSide(DiffAnchor a) => a.newLine != null ? 'RIGHT' : 'LEFT';
int _githubLine(DiffAnchor a) => a.newLine ?? a.oldLine!;

/// [draft] as one entry of a GitHub review's `comments`. A line present in
/// the new version is addressed there; a removed line on the old side.
Map<String, Object?> githubReviewComment(DraftComment draft) => {
  'path': draft.path,
  'body': draft.body,
  if (draft.isRun) ...{
    'start_line': _githubLine(draft.start),
    'start_side': _githubSide(draft.start),
  },
  'line': _githubLine(draft.end),
  'side': _githubSide(draft.end),
};

/// GitLab's name for a diff line: the new path's SHA-1, then the old and new
/// counters.
String gitlabLineCode(String newPath, DiffAnchor a) =>
    '${sha1.convert(utf8.encode(newPath))}_${a.oldPos}_${a.newPos}';

Map<String, Object?> _gitlabRangeEnd(String newPath, DiffAnchor a) => {
  'line_code': gitlabLineCode(newPath, a),
  if (a.type == DiffLineType.add) 'type': 'new',
  if (a.type == DiffLineType.del) 'type': 'old',
  'old_line': ?a.oldLine,
  'new_line': ?a.newLine,
};

/// The `position` GitLab wants for [draft] on the diff [refs] name. The
/// comment sits on its last line; a run also names its first.
Map<String, Object?> gitlabPosition(DraftComment draft, ReviewDiffRefs refs) =>
    {
      'position_type': 'text',
      'base_sha': refs.baseSha,
      'start_sha': refs.startSha,
      'head_sha': refs.headSha,
      'old_path': draft.oldPath ?? draft.path,
      'new_path': draft.path,
      'old_line': ?draft.end.oldLine,
      'new_line': ?draft.end.newLine,
      if (draft.isRun)
        'line_range': {
          'start': _gitlabRangeEnd(draft.path, draft.start),
          'end': _gitlabRangeEnd(draft.path, draft.end),
        },
    };

/// Checks a review carrying line comments before it is sent: comments to
/// send, each with text and a path, each run in reading order, full commit
/// ids, and a decision this forge records with the text it needs. A null
/// [decision] is a review that only comments.
void checkLineReview(
  Set<ReviewDecision> offered,
  ReviewDecision? decision,
  ReviewDiffRefs refs,
  List<DraftComment> comments,
  String body,
) {
  if (comments.isEmpty) {
    throw ArgumentError.value(comments, 'comments', 'must not be empty');
  }
  if (decision != null) checkReview(offered, decision, refs.headSha, body);
  checkWriteSha(refs.headSha);
  checkWriteSha(refs.baseSha);
  checkWriteSha(refs.startSha);
  for (final c in comments) {
    checkWriteBody(c.body);
    if (c.path.isEmpty) {
      throw ArgumentError.value(c.path, 'path', 'must not be empty');
    }
    if (c.start.isAfter(c.end)) {
      throw ArgumentError.value(c, 'comments', 'run ends before it starts');
    }
  }
}
