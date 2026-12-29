import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/lane_layout.dart';
import 'package:mergelio/domain/git/models.dart';

Commit _c(String sha, List<String> parents) => Commit(
  sha: sha,
  message: sha,
  author: 'T',
  authorEmail: 't@e',
  date: DateTime(2026),
  parents: parents,
);

void main() {
  group('assignLanes', () {
    // A merge of a feature branch back into main:
    //   merge -> [m1 (main), f2 (feature tip)]
    //   f2 -> [f1]     f1 -> [m1] (branched from main)
    //   m1 -> [m0]     m0 -> [] (root)
    // Newest-first topological order.
    final laned = assignLanes([
      _c('merge', ['m1', 'f2']),
      _c('f2', ['f1']),
      _c('f1', ['m1']),
      _c('m1', ['m0']),
      _c('m0', []),
    ]);
    Commit at(String sha) => laned.firstWhere((c) => c.sha == sha);

    test('merge commit sits on the main lane and records mergeFrom', () {
      final m = at('merge');
      expect(m.merge, isTrue);
      expect(m.lane, 0);
      expect(m.ci, 0);
      expect(m.mergeFrom, isNotNull);
      expect(m.mergeFrom, isNot(0));
    });

    test('feature tip takes a second lane with its own colour', () {
      final f = at('f2');
      expect(f.lane, 1);
      expect(f.ci, 1);
      expect(f.through, [0, 1]);
      expect(f.branchStart, isFalse);
    });

    test('feature base is a branchStart joining the main lane', () {
      final f = at('f1');
      expect(f.lane, 1);
      expect(f.branchStart, isTrue);
      expect(f.through, [0]);
      // Its first parent m1 continues on lane 0, so the connector merges down
      // into lane 0.
      expect(f.branchInto, 0);
    });

    test('a non-branchStart commit has no branchInto', () {
      expect(at('f2').branchInto, isNull);
      expect(at('m1').branchInto, isNull);
    });

    test('only commits no child was waiting for are tips', () {
      expect(at('merge').tip, isTrue);
      expect(at('f2').tip, isFalse);
      expect(at('m1').tip, isFalse);
      expect(at('m0').tip, isFalse);
    });

    test('mainline commits stay on lane 0', () {
      expect(at('m1').lane, 0);
      expect(at('m0').lane, 0);
      expect(at('m0').branchStart, isFalse);
    });

    test('a straight chain uses a single lane', () {
      final chain = assignLanes([
        _c('c', ['b']),
        _c('b', ['a']),
        _c('a', []),
      ]);
      expect(chain.every((c) => c.lane == 0), isTrue);
      expect(chain.every((c) => c.mergeFrom == null), isTrue);
    });
  });

  group('hidden parents', () {
    // A stash on main: stash -> [m1 (base), idx (index snapshot, not shown)].
    final laned = assignLanes(
      [
        _c('stash', ['m1', 'idx']),
        _c('m1', ['m0']),
        _c('m0', []),
      ],
      hidden: {'idx'},
    );
    Commit at(String sha) => laned.firstWhere((c) => c.sha == sha);

    test('take no lane and draw no merge', () {
      expect(at('stash').mergeFrom, isNull);
      for (final c in laned) {
        expect(c.through, everyElement(0), reason: c.sha);
      }
    });

    test('stay in the commit itself', () {
      expect(at('stash').parents, ['m1', 'idx']);
    });

    test('a parent merely not loaded yet still keeps its lane', () {
      // Past the end of a page, history goes on: that lane is real.
      final paged = assignLanes([
        _c('merge', ['m1', 'f1']),
        _c('m1', ['m0']),
      ]);
      expect(paged.last.through, contains(1));
    });
  });

  group('LaneLayout continued across pages', () {
    // Random DAGs in newest-first order: commit i only names parents older
    // than itself, so index order is already a valid topological order.
    List<Commit> randomHistory(int seed, int n) {
      final rnd = Random(seed);
      return [
        for (var i = 0; i < n; i++)
          _c('c$i', [
            if (i < n - 1 && rnd.nextInt(10) > 0)
              'c${i + 1 + rnd.nextInt(min(4, n - 1 - i))}',
            if (i < n - 2 && rnd.nextInt(4) == 0)
              'c${i + 1 + rnd.nextInt(n - 1 - i)}',
          ]),
      ];
    }

    test('laying out in two pages matches laying out at once', () {
      for (var seed = 0; seed < 40; seed++) {
        final history = randomHistory(seed, 30);
        final whole = assignLanes(history);
        for (var cut = 0; cut <= history.length; cut++) {
          final layout = LaneLayout();
          final paged = [
            ...layout.add(history.sublist(0, cut)),
            ...layout.add(history.sublist(cut)),
          ];
          expect(paged, whole, reason: 'seed $seed, cut at $cut');
        }
      }
    });

    test('the frontier is the unloaded parents still waited for', () {
      final layout = LaneLayout()
        ..add([
          _c('merge', ['m1', 'f1']),
          _c('m1', ['m0']),
        ]);
      expect(layout.frontier, {'m0', 'f1'});
    });

    test('a hidden parent is not part of the frontier', () {
      final layout = LaneLayout()
        ..add(
          [
            _c('stash', ['m1', 'idx']),
          ],
          hidden: {'idx'},
        );
      expect(layout.frontier, {'m1'});
    });

    test('a copy continues without moving the original', () {
      final layout = LaneLayout()
        ..add([
          _c('m1', ['m0']),
        ]);
      final copy = layout.copy()..add([_c('m0', [])]);
      expect(layout.frontier, {'m0'});
      expect(copy.frontier, isEmpty);
    });
  });
}
