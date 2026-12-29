import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_reader.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/graph_ref_filter.dart';
import 'package:mergelio/domain/git/lane_layout.dart';
import 'package:mergelio/domain/git/models.dart';

/// Integration tests: build a real repository with the system `git` binary and
/// read it back through [GitReader].
void main() {
  late Directory dir;
  const svc = SystemGitService();

  Future<void> g(List<String> args) async {
    final r = await svc.run(args, repoPath: dir.path);
    if (!r.ok) {
      throw StateError('git ${args.join(' ')} failed: ${r.err}');
    }
  }

  Future<void> write(String name, String content) =>
      File('${dir.path}/$name').writeAsString(content);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_reader_');
    await g(['init', '-q']);
    await g(['symbolic-ref', 'HEAD', 'refs/heads/main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'Tester']);
    await g(['config', 'commit.gpgsign', 'false']);

    await write('a.txt', '1\n');
    await g(['add', 'a.txt']);
    await g(['commit', '-q', '-m', 'A']);

    await g(['checkout', '-q', '-b', 'feature']);
    await write('b.txt', 'b\n');
    await g(['add', 'b.txt']);
    await g(['commit', '-q', '-m', 'B on feature']);

    await g(['checkout', '-q', 'main']);
    await write('a.txt', '2\n');
    await g(['add', 'a.txt']);
    await g(['commit', '-q', '-m', 'C on main']);

    await g(['merge', '--no-ff', '-m', 'Merge feature', 'feature']);
    await g(['tag', 'v1.0']);

    // Working-tree state: one staged add, one unstaged modify, one untracked.
    await write('d.txt', 'd\n');
    await g(['add', 'd.txt']);
    await write('a.txt', '3\n');
    await write('e.txt', 'untracked\n');
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  GitReader reader() => GitReader(svc, dir.path);

  test("keeps the author's UTC offset alongside the instant", () async {
    await g([
      'commit',
      '--allow-empty',
      '-q',
      '-m',
      'Zoned',
      '--date=2026-07-02T14:33:00+05:30',
    ]);
    final head = (await reader().commits()).first;
    expect(head.message, 'Zoned');
    expect(head.dateOffset, const Duration(hours: 5, minutes: 30));
    // The instant itself is unchanged: 14:33 at +05:30 is 09:03 UTC.
    expect(head.date.toUtc(), DateTime.utc(2026, 7, 2, 9, 3));
  });

  test(
    'a commit authored west of Greenwich carries a negative offset',
    () async {
      await g([
        'commit',
        '--allow-empty',
        '-q',
        '-m',
        'Western',
        '--date=2026-07-02T09:00:00-08:00',
      ]);
      final head = (await reader().commits()).first;
      expect(head.dateOffset, const Duration(hours: -8));
    },
  );

  test('reads commits with a two-parent merge and ref decoration', () async {
    final commits = await reader().commits();
    expect(commits, isNotEmpty);

    final merge = commits.firstWhere((c) => c.merge);
    expect(merge.parents.length, 2);
    expect(merge.message, 'Merge feature');

    final hasMainHead = commits.any(
      (c) => c.refs.any((r) => r.kind == RefKind.local && r.name == 'main'),
    );
    expect(hasMainHead, isTrue);
  });

  group('commit bodies', () {
    Future<void> commitWithBody() => g([
      'commit',
      '--allow-empty',
      '-q',
      '-m',
      'Subject line',
      '-m',
      'First body paragraph.\n\nSecond paragraph.',
      '-m',
      'Co-authored-by: Ada <ada@example.com>',
    ]);

    test('the history walk reads subjects only', () async {
      await commitWithBody();
      final head = (await reader().commits()).first;
      expect(head.message, 'Subject line');
      expect(head.body, isEmpty);
      expect(head.coauthor, isFalse);
    });

    test('neither page of the walk asks git for descriptions', () async {
      final formats = <String>[];
      final spy = _ArgsSpy(svc, (args) {
        formats.addAll(args.where((a) => a.startsWith('--pretty=')));
      });
      final r = GitReader(spy, dir.path);
      final first = await r.commitPage(maxCount: 1);
      final layout = LaneLayout()..add(first.commits, hidden: first.hidden);
      await r.commitPageAfter(
        frontier: layout.frontier,
        loaded: {for (final c in first.commits) c.sha},
        stashShas: const [],
        hidden: first.hidden,
      );

      expect(formats, hasLength(2));
      for (final f in formats) {
        expect(f, isNot(contains('%b')));
        expect(f, isNot(contains('%B')));
      }
    });

    test('commitBody reads the description below the subject', () async {
      await commitWithBody();
      final head = (await reader().commits()).first;
      expect(
        await reader().commitBody(head.sha),
        'First body paragraph.\n\nSecond paragraph.\n\n'
        'Co-authored-by: Ada <ada@example.com>',
      );
    });

    test('a commit with no description has an empty body', () async {
      final root = (await reader().commits()).firstWhere(
        (c) => c.parents.isEmpty,
      );
      expect(await reader().commitBody(root.sha), isEmpty);
    });

    test('a commit git does not have has no body', () async {
      expect(
        await reader().commitBody('0123456789abcdef0123456789abcdef01234567'),
        isNull,
      );
    });

    test('a revision that looks like an option is not taken as one', () async {
      expect(await reader().commitBody('--all'), isNull);
    });

    test('one commit read on its own still carries its body', () async {
      await commitWithBody();
      final sha = (await reader().commits()).first.sha;
      final one = await reader().commit(sha);
      expect(one!.body, startsWith('First body paragraph.'));
      expect(one.coauthor, isTrue);
    });
  });

  group('mentionsCoauthor', () {
    test('finds the trailer in any case', () {
      expect(mentionsCoauthor('x\n\nco-authored-by: A <a@x>'), isTrue);
      expect(mentionsCoauthor('Co-Authored-By: A <a@x>'), isTrue);
    });

    test('a description without one is not co-authored', () {
      expect(mentionsCoauthor(''), isFalse);
      expect(mentionsCoauthor('Authored by me alone.'), isFalse);
    });
  });

  test('assignLanes places the merge and gives it mergeFrom', () async {
    final laned = assignLanes(await reader().commits());
    final merge = laned.firstWhere((c) => c.merge);
    expect(merge.mergeFrom, isNotNull);
    expect(laned.any((c) => c.lane > 0), isTrue);
  });

  test('reads local branches with current flag', () async {
    final branches = await reader().branches();
    final names = branches.map((b) => b.name).toSet();
    expect(names, containsAll(<String>['main', 'feature']));
    expect(branches.firstWhere((b) => b.name == 'main').current, isTrue);
    expect(branches.firstWhere((b) => b.name == 'feature').current, isFalse);
  });

  test('reads the upstream ref of a tracking branch', () async {
    // Point feature at main as its upstream, leave main untracked.
    await g(['branch', '--set-upstream-to=main', 'feature']);
    final branches = await reader().branches();
    expect(branches.firstWhere((b) => b.name == 'feature').upstream, 'main');
    expect(branches.firstWhere((b) => b.name == 'main').upstream, '');
  });

  test('reads tags', () async {
    expect(await reader().tags(), contains('v1.0'));
  });

  test('reads tag tips peeled to the tagged commit', () async {
    final head = (await svc.run([
      'rev-parse',
      'HEAD',
    ], repoPath: dir.path)).stdout.trim();
    final first = (await svc.run([
      'rev-list',
      '--max-parents=0',
      'HEAD',
    ], repoPath: dir.path)).stdout.trim();
    await g(['tag', '--no-sign', '-a', '-m', 'Old', 'v0.1', first]);
    final blob = (await svc.run([
      'rev-parse',
      'HEAD:a.txt',
    ], repoPath: dir.path)).stdout.trim();
    await g(['tag', 'blobtag', blob]);

    final refs = await reader().tagRefs();
    final tips = {for (final r in refs) r.name: r.tip};

    expect(tips['v1.0'], head);
    // Annotated: the tag object's target, not the tag object itself.
    expect(tips['v0.1'], first);
    // Points at no commit, so nothing in the graph to select.
    expect(tips['blobtag'], '');
    expect(refs.map((r) => r.name), containsAll(['v1.0', 'v0.1', 'blobtag']));
  });

  test('lists files changed by a commit', () async {
    final commits = await reader().commits();
    final root = commits.firstWhere((c) => c.parents.isEmpty);
    final merge = commits.firstWhere((c) => c.merge);

    final rootFiles = await reader().commitFiles(root.sha);
    expect(rootFiles, hasLength(1));
    expect(rootFiles.single.path, 'a.txt');
    expect(rootFiles.single.change, GitChange.added);

    // A merge shows its first-parent diff: only what the merged branch brought
    // in (b.txt), never files that changed solely on the mainline (a.txt was
    // modified by 'C on main', which is the merge's first parent).
    final mergeFiles = await reader().commitFiles(merge.sha);
    expect(mergeFiles.map((f) => f.path), ['b.txt']);
  });

  test('parses staged, unstaged and untracked working files', () async {
    final files = {for (final f in await reader().status()) f.path: f};

    expect(files['d.txt']?.isStaged, isTrue);
    expect(files['a.txt']?.isUnstaged, isTrue);
    expect(files['e.txt']?.isUntracked, isTrue);
  });

  test(
    'lists files inside a wholly-untracked directory individually',
    () async {
      await Directory('${dir.path}/imgs').create();
      await write('imgs/one.png', 'a\n');
      await write('imgs/two.png', 'b\n');

      final paths = {for (final f in await reader().status()) f.path};

      // git collapses an entirely-untracked directory to a single 'imgs/' entry
      // unless all untracked files are requested; the tree must see each file.
      expect(paths, containsAll(['imgs/one.png', 'imgs/two.png']));
      expect(paths, isNot(contains('imgs/')));
    },
  );

  test('stashes carry their commit sha and appear in the graph', () async {
    // Two stashes on top of the existing repo.
    await write('a.txt', 'stash-one\n');
    await g(['stash', 'push', '-q', '-m', 'one']);
    await write('a.txt', 'stash-two\n');
    await g(['stash', 'push', '-q', '-m', 'two']);

    final stashes = await reader().stashes();
    expect(stashes, hasLength(2));
    expect(stashes.every((s) => s.sha.isNotEmpty), isTrue);

    final shas = (await reader().commits()).map((c) => c.sha).toSet();
    // Every stash node (including the older stash@{1}) is in the graph.
    expect(shas, containsAll(stashes.map((s) => s.sha)));
  });

  test(
    'a stash internal index/untracked commits are not graph nodes',
    () async {
      await write('a.txt', 'changed\n');
      await write('extra.txt', 'untracked\n');
      await g(['stash', 'push', '-q', '-u', '-m', 'with-untracked']);

      final stashSha = (await reader().stashes()).first.sha;
      final shas = (await reader().commits()).map((c) => c.sha).toSet();
      expect(shas, contains(stashSha)); // the stash itself shows

      // rev-list --parents: '<stash> <base> <index> <untracked>'. The index and
      // untracked snapshot commits must not appear as graph nodes.
      final parents = (await svc.run(
        ['rev-list', '--no-walk', '--parents', stashSha],
        repoPath: dir.path,
      )).out.split(' ').where((s) => s.isNotEmpty).toList();
      final aux = parents.skip(2).toList(); // skip stash sha + base parent
      expect(aux, isNotEmpty);
      for (final a in aux) {
        expect(shas, isNot(contains(a)));
      }
    },
  );

  group('a stash in the graph', () {
    /// Lanes still running below the last row: a stash whose snapshot parents
    /// are laid out keeps one open for each, to the bottom.
    Set<int> openAtBottom(List<Commit> laned) {
      final last = laned.last;
      return {...last.through}..remove(last.lane);
    }

    Future<List<Commit>> laidOut() async {
      final page = await reader().commitPage();
      return assignLanes(page.commits, hidden: page.hidden);
    }

    test('keeps its real parents: replaying it needs them', () async {
      await write('a.txt', 'changed\n');
      await write('extra.txt', 'untracked\n');
      await g(['stash', 'push', '-q', '-u', '-m', 'with-untracked']);

      final stash = (await reader().stashes()).first;
      final page = await reader().commitPage();
      final node = page.commits.firstWhere((c) => c.sha == stash.sha);

      // Base, index snapshot, untracked snapshot — git treats it as a merge,
      // so a cherry-pick or revert of it has to name a mainline.
      expect(node.parents, hasLength(3));
      expect(page.hidden, containsAll(node.parents.skip(1)));
    });

    test('leaves no lane running past the history', () async {
      await write('a.txt', 'changed\n');
      await g(['stash', 'push', '-q', '-m', 'plain']);
      await write('a.txt', 'changed again\n');
      await write('extra.txt', 'untracked\n');
      await g(['stash', 'push', '-q', '-u', '-m', 'with-untracked']);

      final laned = await laidOut();

      expect(openAtBottom(laned), isEmpty);
      expect(laned.map((c) => c.lane).reduce((a, b) => a > b ? a : b), 1);
    });

    test('draws no merge line into its snapshots', () async {
      await write('a.txt', 'changed\n');
      await write('extra.txt', 'untracked\n');
      await g(['stash', 'push', '-q', '-u', '-m', 'with-untracked']);

      final stash = (await reader().stashes()).first;
      final node = (await laidOut()).firstWhere((c) => c.sha == stash.sha);

      expect(node.mergeFrom, isNull);
    });
  });

  group('commitPageAfter', () {
    // History the first page cannot reach through parents alone: a stash
    // with snapshots, an annotated tag on an old commit, and an unrelated
    // branch whose tip may sort past any page boundary.
    setUp(() async {
      await g(['tag', '-a', '-m', 'old', 'v0.1', 'HEAD~2']);
      await g(['stash', 'push', '-q', '-u', '-m', 'wip']);
      await g(['checkout', '-q', '--orphan', 'island']);
      await g(['rm', '-rfq', '.']);
      for (final n in ['i1', 'i2']) {
        await write('$n.txt', '$n\n');
        await g(['add', '$n.txt']);
        await g(['commit', '-q', '-m', n]);
      }
      await g(['checkout', '-q', 'main']);
    });

    Future<List<String>> stashShas() async => [
      for (final s in await reader().stashes()) s.sha,
    ];

    /// Pages through the whole history [size] commits at a time, the way the
    /// graph does: one first page, then continuations until none is truncated.
    Future<List<Commit>> pageThrough(
      GitReader r,
      int size, {
      GraphRefFilter filter = GraphRefFilter.none,
    }) async {
      final first = await r.commitPage(maxCount: size, filter: filter);
      final layout = LaneLayout()..add(first.commits, hidden: first.hidden);
      final all = [...first.commits];
      final stashes = [for (final s in await r.stashes()) s.sha];
      var more = first.truncated;
      while (more) {
        final next = await r.commitPageAfter(
          frontier: layout.frontier,
          loaded: {for (final c in all) c.sha},
          stashShas: stashes,
          hidden: first.hidden,
          maxCount: size,
          filter: filter,
        );
        expect(next, isNotNull, reason: 'refs did not move');
        layout.add(next!.commits, hidden: first.hidden);
        all.addAll(next.commits);
        more = next.truncated;
      }
      expect(layout.frontier, isEmpty, reason: 'a lane still open at the end');
      return all;
    }

    // Every commit sits above all of its parents that are in the list.
    void expectTopological(List<Commit> commits) {
      final seen = <String>{};
      for (final c in commits.reversed) {
        for (final p in c.parents) {
          if (commits.any((o) => o.sha == p)) {
            expect(seen, contains(p), reason: '${c.sha} above its parent $p');
          }
        }
        seen.add(c.sha);
      }
    }

    // Pages may come out in another order than one walk over the whole history
    // would give: git breaks ties between unrelated commits by where the walk
    // started, and a continuation starts somewhere else. What paging promises
    // is every commit once, each above its parents. Commits made in the same
    // second are where those ties show up.
    test('random histories page to every commit once, in order', () async {
      for (var seed = 0; seed < 12; seed++) {
        final repo = await Directory.systemTemp.createTemp('mergelio_dag_');
        addTearDown(() => repo.delete(recursive: true));
        await svc.run(['init', '-q'], repoPath: repo.path);
        final rnd = Random(seed);
        final script = StringBuffer();
        const n = 20;
        for (var i = 1; i <= n; i++) {
          script.write('commit refs/heads/b${rnd.nextInt(4)}\nmark :$i\n');
          // One second for every commit: git orders ties by walk start.
          final msg = 'c$i';
          script.write('committer T <t@e> 1700000000 +0000\n');
          script.write('data ${msg.length}\n$msg\n');
          if (i > 1 && rnd.nextInt(8) > 0) {
            script.write('from :${1 + rnd.nextInt(i - 1)}\n');
            if (i > 2 && rnd.nextInt(3) == 0) {
              script.write('merge :${1 + rnd.nextInt(i - 1)}\n');
            }
          } else {
            // A new root: an unrelated history, joined later or never.
            script.write('deleteall\n');
          }
          script.write('\n');
          if (rnd.nextInt(4) == 0) {
            script.write('reset refs/tags/t$i\nfrom :$i\n\n');
          }
        }
        final imported = await svc.run(
          ['fast-import', '--quiet', '--force'],
          repoPath: repo.path,
          stdin: script.toString(),
        );
        expect(imported.ok, isTrue, reason: imported.err);

        final r = GitReader(svc, repo.path);
        final whole = await r.commitPage();
        for (final size in [1, 3, 7]) {
          final paged = await pageThrough(r, size);
          final why = 'seed $seed, pages of $size';
          expect(paged, hasLength(whole.commits.length), reason: why);
          expect(
            paged.map((c) => c.sha).toSet(),
            whole.commits.map((c) => c.sha).toSet(),
            reason: why,
          );
          expectTopological(paged);
        }
      }
    });

    test('the rest of history follows any first page exactly once', () async {
      final whole = await reader().commitPage();
      for (var size = 1; size <= whole.commits.length; size++) {
        final first = await reader().commitPage(maxCount: size);
        final layout = LaneLayout()..add(first.commits, hidden: first.hidden);
        final rest = (await reader().commitPageAfter(
          frontier: layout.frontier,
          loaded: {for (final c in first.commits) c.sha},
          stashShas: await stashShas(),
          hidden: first.hidden,
        ))!;
        final all = [...first.commits, ...rest.commits];

        expect(
          all.map((c) => c.sha).toList()..sort(),
          whole.commits.map((c) => c.sha).toList()..sort(),
          reason: 'first page of $size',
        );
        expect(rest.truncated, isFalse);
        expectTopological(all);
      }
    });

    test('paging one commit at a time reaches the root', () async {
      final whole = await reader().commitPage();
      final first = await reader().commitPage(maxCount: 1);
      final layout = LaneLayout()..add(first.commits, hidden: first.hidden);
      final all = [...first.commits];
      var more = first.truncated;
      while (more) {
        final next = (await reader().commitPageAfter(
          frontier: layout.frontier,
          loaded: {for (final c in all) c.sha},
          stashShas: await stashShas(),
          hidden: first.hidden,
          maxCount: 1,
        ))!;
        layout.add(next.commits, hidden: next.hidden);
        all.addAll(next.commits);
        more = next.truncated;
        expect(all.length, lessThanOrEqualTo(whole.commits.length));
      }

      expect(all, hasLength(whole.commits.length));
      expect(
        all.map((c) => c.sha).toSet(),
        whole.commits.map((c) => c.sha).toSet(),
      );
      expect(layout.frontier, isEmpty);
    });

    test('carries decorations and leaves stash snapshots out', () async {
      final stash = (await reader().stashes()).first;
      final first = await reader().commitPage(maxCount: 1);
      final layout = LaneLayout()..add(first.commits, hidden: first.hidden);
      final rest = (await reader().commitPageAfter(
        frontier: layout.frontier,
        loaded: {for (final c in first.commits) c.sha},
        stashShas: await stashShas(),
        hidden: first.hidden,
      ))!;
      final all = [...first.commits, ...rest.commits];

      expect(all.where((c) => c.sha == stash.sha), hasLength(1));
      final snapshots = all
          .firstWhere((c) => c.sha == stash.sha)
          .parents
          .skip(1);
      expect(rest.hidden, containsAll(snapshots));
      for (final s in snapshots) {
        expect(all.map((c) => c.sha), isNot(contains(s)));
      }
      expect(
        all.expand((c) => c.refs).map((r) => r.name),
        containsAll(['island', 'v0.1']),
      );
    });

    test(
      'a ref that moved since the shown page is reported, not walked',
      () async {
        // A commit landing between the page and its continuation: its parent is
        // shown, so walking from it would list shown history a second time.
        final first = await reader().commitPage();
        final layout = LaneLayout()..add(first.commits, hidden: first.hidden);
        await write('late.txt', 'late\n');
        await g(['add', 'late.txt']);
        await g(['commit', '-q', '-m', 'late']);

        final rest = await reader().commitPageAfter(
          frontier: layout.frontier,
          // Only the new commit itself: the walk never reaches a shown one.
          maxCount: 1,
          loaded: {for (final c in first.commits) c.sha},
          stashShas: await stashShas(),
          hidden: first.hidden,
        );

        expect(rest, isNull);
      },
    );

    test('a hidden branch stays hidden across pages', () async {
      await g(['checkout', '-q', '-b', 'secret']);
      await write('s.txt', 's\n');
      await g(['add', 's.txt']);
      await g(['commit', '-q', '-m', 'secret work']);
      await g(['checkout', '-q', 'main']);
      const filter = GraphRefFilter(hidden: {'refs/heads/secret'});

      final whole = await reader().commitPage(filter: filter);
      final paged = await pageThrough(reader(), 1, filter: filter);

      expect(paged.map((c) => c.message), isNot(contains('secret work')));
      expect(paged, hasLength(whole.commits.length));
      expect(
        paged.map((c) => c.sha).toSet(),
        whole.commits.map((c) => c.sha).toSet(),
      );
    });

    test('a soloed branch pages through its own history only', () async {
      const filter = GraphRefFilter(solo: {'refs/heads/island'});

      final whole = await reader().commitPage(filter: filter);
      final paged = await pageThrough(reader(), 1, filter: filter);

      expect(paged.map((c) => c.message), ['i2', 'i1']);
      expect(paged.map((c) => c.sha), whole.commits.map((c) => c.sha));
    });

    test('a commit gone from under the shown page is reported', () async {
      // A stash dropped and pruned while the page was on screen.
      final first = await reader().commitPage(maxCount: 1);
      final layout = LaneLayout()..add(first.commits, hidden: first.hidden);

      final rest = await reader().commitPageAfter(
        frontier: layout.frontier,
        loaded: {for (final c in first.commits) c.sha},
        stashShas: ['0123456789abcdef0123456789abcdef01234567'],
        hidden: first.hidden,
      );

      expect(rest, isNull);
    });

    test('nothing left to walk is an empty, final page', () async {
      final whole = await reader().commitPage();
      final layout = LaneLayout()..add(whole.commits, hidden: whole.hidden);
      final rest = (await reader().commitPageAfter(
        frontier: layout.frontier,
        loaded: {for (final c in whole.commits) c.sha},
        stashShas: await stashShas(),
        hidden: whole.hidden,
        maxCount: 5,
      ))!;
      expect(rest.commits, isEmpty);
      expect(rest.truncated, isFalse);
    });
  });

  group('squashLinks', () {
    late Directory sdir;

    Future<void> sg(List<String> args) async {
      final r = await svc.run(args, repoPath: sdir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
    }

    Future<void> swrite(String name, String content) =>
        File('${sdir.path}/$name').writeAsString(content);

    setUp(() async {
      sdir = await Directory.systemTemp.createTemp('mergelio_squash_');
      await sg(['init', '-q']);
      await sg(['symbolic-ref', 'HEAD', 'refs/heads/main']);
      await sg(['config', 'user.email', 't@example.com']);
      await sg(['config', 'user.name', 'Tester']);
      await sg(['config', 'commit.gpgsign', 'false']);

      await swrite('base.txt', 'base\n');
      await sg(['add', '.']);
      await sg(['commit', '-q', '-m', 'base']);

      await sg(['checkout', '-q', '-b', 'feature']);
      await swrite('f1.txt', '1\n');
      await sg(['add', '.']);
      await sg(['commit', '-q', '-m', 'feat 1']);
      await swrite('f2.txt', '2\n');
      await sg(['add', '.']);
      await sg(['commit', '-q', '-m', 'feat 2']);

      // Squash-merge feature onto main: one new commit, no parent edge.
      await sg(['checkout', '-q', 'main']);
      await sg(['merge', '--squash', 'feature']);
      await sg(['commit', '-q', '-m', 'Squash feature (#1)']);

      // An unrelated open branch that was NOT merged — must not be linked.
      await sg(['checkout', '-q', '-b', 'open']);
      await swrite('o.txt', 'o\n');
      await sg(['add', '.']);
      await sg(['commit', '-q', '-m', 'open work']);
      await sg(['checkout', '-q', 'main']);
    });

    tearDown(() async {
      if (await sdir.exists()) await sdir.delete(recursive: true);
    });

    test('links a squash-merged branch tip to its landing commit', () async {
      final r = GitReader(svc, sdir.path);
      final branches = await r.branches();
      final links = await r.squashLinks(branches, into: 'main');

      final featureTip = (await svc.run([
        'rev-parse',
        'feature',
      ], repoPath: sdir.path)).out;
      final landing = (await svc.run([
        'rev-parse',
        'main',
      ], repoPath: sdir.path)).out;

      expect(links, hasLength(1));
      expect(links.single.fromSha, featureTip);
      expect(links.single.toSha, landing);
    });

    test('does not link an open, unmerged branch', () async {
      final r = GitReader(svc, sdir.path);
      final branches = await r.branches();
      final links = await r.squashLinks(branches, into: 'main');
      final openTip = (await svc.run([
        'rev-parse',
        'open',
      ], repoPath: sdir.path)).out;
      expect(links.map((l) => l.fromSha), isNot(contains(openTip)));
    });

    test('answers branches already merged into the target without probing '
        'each one', () async {
      // Branches sitting on the target's history can never be squash-merged
      // onto it, and a repository accumulates plenty of them. One listing
      // settles them all, so only the unmerged branches cost a merge-base.
      await sg(['branch', 'old', 'main~1']);
      await sg(['branch', 'same', 'main']);
      final counting = _CountingGit(svc);
      final r = GitReader(counting, sdir.path);
      final branches = await r.branches();
      counting.calls.clear();

      final links = await r.squashLinks(branches, into: 'main');

      expect(links, hasLength(1));
      expect(
        counting.calls.where((a) => a.first == 'merge-base'),
        hasLength(2),
        reason: 'only feature and open are off main',
      );
    });
  });
}

/// Records every command a reader sends, so a test can assert on how many
/// subprocesses a read costs.
class _CountingGit implements GitService {
  final GitService _inner;
  final calls = <List<String>>[];

  _CountingGit(this._inner);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) {
    calls.add(args);
    return _inner.run(
      args,
      repoPath: repoPath,
      timeout: timeout,
      environment: environment,
      cancel: cancel,
      stdin: stdin,
    );
  }

  @override
  Future<String> version() => _inner.version();

  @override
  Future<bool> isRepository(String path) => _inner.isRepository(path);
}

/// Passes every call through, showing [onRun] the arguments first.
class _ArgsSpy implements GitService {
  final GitService _inner;
  final void Function(List<String> args) onRun;

  _ArgsSpy(this._inner, this.onRun);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) {
    onRun(args);
    return _inner.run(
      args,
      repoPath: repoPath,
      timeout: timeout,
      environment: environment,
      cancel: cancel,
      stdin: stdin,
    );
  }

  @override
  Future<bool> isRepository(String path) => _inner.isRepository(path);

  @override
  Future<String> version() => _inner.version();
}
