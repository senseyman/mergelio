import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/review_comments.dart';
import 'package:mergelio/domain/git/diff.dart';

final _head = 'a' * 40;
final _base = 'b' * 40;
final _start = 'c' * 40;

final _refs = ReviewDiffRefs(baseSha: _base, startSha: _start, headSha: _head);

DiffHunk _hunk() => const DiffHunk(
  header: '@@ -10,4 +10,4 @@',
  oldStart: 10,
  newStart: 10,
  lines: [
    DiffLine(type: DiffLineType.context, oldNo: 10, newNo: 10, text: 'a'),
    DiffLine(type: DiffLineType.del, oldNo: 11, text: 'b'),
    DiffLine(type: DiffLineType.del, oldNo: 12, text: 'c'),
    DiffLine(type: DiffLineType.add, newNo: 11, text: 'B'),
    DiffLine(type: DiffLineType.context, oldNo: 13, newNo: 12, text: 'd'),
  ],
);

DraftComment _draft({
  required DiffAnchor start,
  DiffAnchor? end,
  String path = 'lib/a.dart',
  String? oldPath,
  String body = 'Why?',
}) => DraftComment(
  id: 1,
  path: path,
  oldPath: oldPath,
  start: start,
  end: end ?? start,
  body: body,
);

void main() {
  group('hunk anchors', () {
    test('walk both counters, carrying the other side through changes', () {
      final a = hunkAnchors(_hunk());

      expect(a, const [
        DiffAnchor(type: DiffLineType.context, oldPos: 10, newPos: 10),
        DiffAnchor(type: DiffLineType.del, oldPos: 11, newPos: 11),
        DiffAnchor(type: DiffLineType.del, oldPos: 12, newPos: 11),
        DiffAnchor(type: DiffLineType.add, oldPos: 13, newPos: 11),
        DiffAnchor(type: DiffLineType.context, oldPos: 13, newPos: 12),
      ]);
    });

    test('a removed line has no new line, an added one no old line', () {
      final a = hunkAnchors(_hunk());

      expect((a[1].oldLine, a[1].newLine), (11, null));
      expect((a[3].oldLine, a[3].newLine), (null, 11));
      expect((a[0].oldLine, a[0].newLine), (10, 10));
    });

    test('an empty side keeps the 0 git printed, as GitLab counts it', () {
      final added = hunkAnchors(
        const DiffHunk(
          header: '@@ -0,0 +1,2 @@',
          oldStart: 0,
          newStart: 1,
          lines: [
            DiffLine(type: DiffLineType.add, newNo: 1, text: 'x'),
            DiffLine(type: DiffLineType.add, newNo: 2, text: 'y'),
          ],
        ),
      );
      final removed = hunkAnchors(
        const DiffHunk(
          header: '@@ -1,2 +0,0 @@',
          oldStart: 1,
          newStart: 0,
          lines: [
            DiffLine(type: DiffLineType.del, oldNo: 1, text: 'x'),
            DiffLine(type: DiffLineType.del, oldNo: 2, text: 'y'),
          ],
        ),
      );

      expect(added.map((e) => e.newLine), [1, 2]);
      expect(added.map((e) => e.oldLine), [null, null]);
      expect(added.map((e) => e.oldPos), [0, 0]);
      expect(removed.map((e) => e.oldLine), [1, 2]);
      expect(removed.map((e) => e.newPos), [0, 0]);
      expect(gitlabLineCode('n.dart', added.first), endsWith('_0_1'));
    });
  });

  group('GitHub review comment', () {
    test('one line on the new side is RIGHT with no start', () {
      final a = hunkAnchors(_hunk());

      expect(githubReviewComment(_draft(start: a[3])), {
        'path': 'lib/a.dart',
        'body': 'Why?',
        'line': 11,
        'side': 'RIGHT',
      });
    });

    test('a removed line is LEFT on its old number', () {
      final a = hunkAnchors(_hunk());

      expect(githubReviewComment(_draft(start: a[1])), {
        'path': 'lib/a.dart',
        'body': 'Why?',
        'line': 11,
        'side': 'LEFT',
      });
    });

    test('a context line is RIGHT', () {
      final a = hunkAnchors(_hunk());

      final c = githubReviewComment(_draft(start: a[0]));
      expect((c['line'], c['side']), (10, 'RIGHT'));
    });

    test('a run names both ends, each with its side', () {
      final a = hunkAnchors(_hunk());

      expect(githubReviewComment(_draft(start: a[1], end: a[4])), {
        'path': 'lib/a.dart',
        'body': 'Why?',
        'start_line': 11,
        'start_side': 'LEFT',
        'line': 12,
        'side': 'RIGHT',
      });
    });

    test('a renamed file is commented under its new path', () {
      final a = hunkAnchors(_hunk());

      final c = githubReviewComment(
        _draft(start: a[0], path: 'new.dart', oldPath: 'old.dart'),
      );
      expect(c['path'], 'new.dart');
    });
  });

  group('GitLab position', () {
    String code(String path, int o, int n) =>
        '${sha1.convert(utf8.encode(path))}_${o}_$n';

    test('one added line carries only new_line, and both paths', () {
      final a = hunkAnchors(_hunk());

      final p = gitlabPosition(
        _draft(start: a[3], path: 'new.dart', oldPath: 'old.dart'),
        _refs,
      );

      expect(p['position_type'], 'text');
      expect(p['base_sha'], _base);
      expect(p['start_sha'], _start);
      expect(p['head_sha'], _head);
      expect(p['new_path'], 'new.dart');
      expect(p['old_path'], 'old.dart');
      expect(p['new_line'], 11);
      expect(p.containsKey('old_line'), isFalse);
      expect(p.containsKey('line_range'), isFalse);
    });

    test('a context line carries both lines', () {
      final a = hunkAnchors(_hunk());

      final p = gitlabPosition(_draft(start: a[0]), _refs);

      expect((p['old_line'], p['new_line']), (10, 10));
      expect(p['old_path'], 'lib/a.dart');
    });

    test('a run adds a line range keyed by line codes', () {
      final a = hunkAnchors(_hunk());

      final p = gitlabPosition(_draft(start: a[1], end: a[3]), _refs);

      expect(p['new_line'], 11);
      expect(p.containsKey('old_line'), isFalse);
      expect(p['line_range'], {
        'start': {
          'line_code': code('lib/a.dart', 11, 11),
          'type': 'old',
          'old_line': 11,
        },
        'end': {
          'line_code': code('lib/a.dart', 13, 11),
          'type': 'new',
          'new_line': 11,
        },
      });
    });

    test('a range end on a context line has no type', () {
      final a = hunkAnchors(_hunk());

      final p = gitlabPosition(_draft(start: a[3], end: a[4]), _refs);
      final end = (p['line_range'] as Map)['end'] as Map;

      expect(end.containsKey('type'), isFalse);
      expect((end['old_line'], end['new_line']), (13, 12));
    });
  });

  group('checking a line review', () {
    final a = hunkAnchors(_hunk());
    final one = [_draft(start: a[0])];
    const both = {ReviewDecision.approve, ReviewDecision.requestChanges};

    test('a comment review with comments and no text passes', () {
      checkLineReview(both, null, _refs, one, '');
    });

    test('no comments is refused', () {
      expect(
        () => checkLineReview(both, null, _refs, const [], 'x'),
        throwsArgumentError,
      );
    });

    test('a comment with no text is refused', () {
      expect(
        () => checkLineReview(both, null, _refs, [
          _draft(start: a[0], body: ' \n'),
        ], ''),
        throwsArgumentError,
      );
    });

    test('a short sha is refused', () {
      expect(
        () => checkLineReview(
          both,
          null,
          ReviewDiffRefs(baseSha: 'abc', startSha: _start, headSha: _head),
          one,
          '',
        ),
        throwsArgumentError,
      );
    });

    test('a decision the forge does not record is refused', () {
      expect(
        () => checkLineReview(
          const {ReviewDecision.approve},
          ReviewDecision.requestChanges,
          _refs,
          one,
          'fix',
        ),
        throwsArgumentError,
      );
    });

    test('request changes still needs its own text', () {
      expect(
        () => checkLineReview(
          both,
          ReviewDecision.requestChanges,
          _refs,
          one,
          '',
        ),
        throwsArgumentError,
      );
    });

    test('a run whose end precedes its start is refused', () {
      expect(
        () => checkLineReview(both, null, _refs, [
          _draft(start: a[4], end: a[0]),
        ], ''),
        throwsArgumentError,
      );
    });

    test('an empty path is refused', () {
      expect(
        () => checkLineReview(both, null, _refs, [
          _draft(start: a[0], path: ''),
        ], ''),
        throwsArgumentError,
      );
    });
  });

  group('pending review', () {
    final a = hunkAnchors(_hunk());

    test('adding numbers drafts and keeps them in order', () {
      var p = PendingReview(diff: _refs);
      p = p.add(path: 'x', oldPath: null, start: a[0], end: a[0], body: 'one');
      p = p.add(path: 'x', oldPath: null, start: a[1], end: a[2], body: 'two');

      expect(p.comments.map((c) => c.body), ['one', 'two']);
      expect(p.comments[0].id, isNot(p.comments[1].id));
    });

    test('edit and remove address a draft by id', () {
      var p = PendingReview(diff: _refs)
          .add(path: 'x', oldPath: null, start: a[0], end: a[0], body: 'one');
      final id = p.comments.single.id;

      p = p.edit(id, 'changed');
      expect(p.comments.single.body, 'changed');

      p = p.remove(id);
      expect(p.comments, isEmpty);
    });

    test('ids are not reused after a removal', () {
      var p = PendingReview(diff: _refs)
          .add(path: 'x', oldPath: null, start: a[0], end: a[0], body: 'one');
      final first = p.comments.single.id;
      p = p.remove(first);
      p = p.add(path: 'x', oldPath: null, start: a[0], end: a[0], body: 'two');

      expect(p.comments.single.id, isNot(first));
    });

    test('drafts ending on a line are found by path and anchor', () {
      final p = PendingReview(diff: _refs)
          .add(path: 'x', oldPath: null, start: a[1], end: a[2], body: 'r')
          .add(path: 'y', oldPath: null, start: a[2], end: a[2], body: 's');

      expect(p.endingAt('x', a[2]).map((c) => c.body), ['r']);
      expect(p.endingAt('x', a[1]), isEmpty);
    });
  });
}
