import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/ai/conflict_prompt.dart';
import 'package:mergelio/domain/git/conflict.dart';

const _diff3 = '''
a
<<<<<<< ours
x = 1
||||||| base
x = 0
=======
x = 2
>>>>>>> theirs
b
<<<<<<< ours
y
||||||| base
=======
z
>>>>>>> theirs
''';

void main() {
  group('diff3 base', () {
    test('parseConflicts keeps the base section', () {
      final hunks = parseConflicts(_diff3).whereType<ConflictHunk>().toList();
      expect(hunks[0].ours, ['x = 1']);
      expect(hunks[0].base, ['x = 0']);
      expect(hunks[0].theirs, ['x = 2']);
      expect(hunks[1].base, isEmpty);
    });

    test('plain markers have no base', () {
      final h = parseConflicts('<<<<<<< a\n1\n=======\n2\n>>>>>>> b\n')
          .whereType<ConflictHunk>()
          .single;
      expect(h.base, isNull);
    });

    test('bases line up with the file hunk for hunk', () {
      expect(diff3Bases(_diff3, 2), [
        ['x = 0'],
        <String>[],
      ]);
    });

    test('a different hunk count gives no bases rather than wrong ones', () {
      expect(diff3Bases(_diff3, 3), [null, null, null]);
    });
  });

  group('surrounding lines', () {
    final parts = parseConflicts(
      '${List.generate(30, (i) => 'pre$i').join('\n')}\n'
      '<<<<<<< a\n1\n=======\n2\n>>>>>>> b\n'
      'post0\npost1\n',
    );

    test('the last lines before and the first after', () {
      final hunk = parts.indexWhere((p) => p is ConflictHunk);
      final (:before, :after) = conflictContext(parts, hunk, lines: 5);
      expect(before, ['pre25', 'pre26', 'pre27', 'pre28', 'pre29']);
      expect(after, ['post0', 'post1']);
    });
  });

  group('conflictPrompt', () {
    const input = ConflictPromptInput(
      path: 'lib/calc.py',
      ours: ['x = 1'],
      theirs: ['x = 2'],
      base: ['x = 0'],
      before: ['def f():'],
      after: ['return x'],
      oursLabel: 'main',
      theirsLabel: 'topic',
      oursIntent: 'Use one',
      theirsIntent: 'Use two',
    );

    test('carries every side, the context and both intents', () {
      final m = conflictPrompt(input);
      expect(m.first.role, 'system');
      expect(m.first.content, contains('only'));
      final u = m.last.content;
      for (final s in [
        'lib/calc.py',
        'x = 0',
        'x = 1',
        'x = 2',
        'def f():',
        'return x',
        'main',
        'topic',
        'Use one',
        'Use two',
      ]) {
        expect(u, contains(s), reason: s);
      }
    });

    test('without a base says so instead of leaving a blank section', () {
      final m = conflictPrompt(
        const ConflictPromptInput(
          path: 'f',
          ours: ['a'],
          theirs: ['b'],
          oursLabel: 'o',
          theirsLabel: 't',
        ),
      );
      expect(m.last.content, contains('(not available)'));
    });

    test('the last line restates the reply shape', () {
      final last = conflictPrompt(input).last.content
          .trimRight()
          .split('\n')
          .last;
      expect(last, contains('merged lines'));
    });
  });

  group('cleanMergedLines', () {
    test('plain lines come back as they are, indentation kept', () {
      expect(cleanMergedLines('    x = 3\n    y = 4\n'), [
        '    x = 3',
        '    y = 4',
      ]);
    });

    test('fences and thinking go', () {
      expect(cleanMergedLines('<think>hm</think>\n```python\n    x = 3\n```'), [
        '    x = 3',
      ]);
    });

    test('an answer still holding conflict markers is refused', () {
      expect(cleanMergedLines('<<<<<<< a\nx\n=======\ny\n>>>>>>> b'), isNull);
    });

    test('nothing is null', () {
      expect(cleanMergedLines(''), isNull);
      expect(cleanMergedLines('```\n```'), isNull);
    });
  });

  group('trimEchoedContext', () {
    test('a repeated line from below the conflict goes', () {
      expect(
        trimEchoedContext(
          ['def d(a: float):', '    check()', '    return a'],
          before: ['# calc'],
          after: ['    return a', '', 'def add():'],
          ours: ['def d(a: float):'],
          theirs: ['def d(a):', '    check()'],
        ),
        ['def d(a: float):', '    check()'],
      );
    });

    test('a repeated line from above goes too', () {
      expect(
        trimEchoedContext(
          ['# calc', 'x = 3'],
          before: ['import os', '# calc'],
          after: const [],
          ours: ['x = 1'],
          theirs: ['x = 2'],
        ),
        ['x = 3'],
      );
    });

    test('a line a side really has is kept', () {
      expect(
        trimEchoedContext(
          ['x = 3', '}'],
          before: const [],
          after: ['}'],
          ours: ['x = 1', '}'],
          theirs: ['x = 2'],
        ),
        ['x = 3', '}'],
      );
    });

    test('the last line says not to repeat the surrounding code', () {
      final last = conflictPrompt(
        const ConflictPromptInput(
          path: 'f',
          ours: ['a'],
          theirs: ['b'],
          oursLabel: 'o',
          theirsLabel: 't',
        ),
      ).last.content.trimRight().split('\n').last;
      expect(last, contains('not repeat'));
    });
  });

  group('lineByLineMerge', () {
    test('each line changed on one side only merges exactly', () {
      expect(
        lineByLineMerge(
          base: ['def label(x):', '    return "x=" + str(x)'],
          ours: ['def label(x: int) -> str:', '    return "x=" + str(x)'],
          theirs: ['def label(x):', '    return f"x={x}"'],
        ),
        ['def label(x: int) -> str:', '    return f"x={x}"'],
      );
    });

    test('the same change on both sides is fine', () {
      expect(lineByLineMerge(base: ['a'], ours: ['b'], theirs: ['b']), ['b']);
    });

    test('a line both sides changed differently is not mechanical', () {
      expect(lineByLineMerge(base: ['a'], ours: ['b'], theirs: ['c']), isNull);
    });

    test('different line counts are not mechanical', () {
      expect(
        lineByLineMerge(base: ['a'], ours: ['a', 'x'], theirs: ['b']),
        isNull,
      );
      // A line only theirs added would otherwise be dropped.
      expect(
        lineByLineMerge(base: ['a'], ours: ['b'], theirs: ['a', 'x']),
        isNull,
      );
    });

    test('no base, no merge', () {
      expect(lineByLineMerge(base: null, ours: ['a'], theirs: ['b']), isNull);
    });
  });
}
