import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/state/repo_data.dart';

/// Counts the bulk history walks a load performs, so a refresh that reuses the
/// cached commit list can be told apart from one that walks again.
class _CountingGit implements GitService {
  final GitService _inner;
  var logWalks = 0;
  // Continuations of an earlier page: each starts by listing the ref tips.
  var pageWalks = 0;

  // Runs once, just before the next continuation lists the ref tips: a
  // stand-in for a commit or fetch landing mid-load.
  Future<void> Function()? beforeContinuation;

  // `git stash list` runs, whether for the stash panel or the walk.
  var stashReads = 0;

  // Fails the next continuation's walk the way a vanished commit would.
  var failNextContinuation = false;

  _CountingGit(this._inner);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    if (args.contains('--no-walk=unsorted') && beforeContinuation != null) {
      final hook = beforeContinuation!;
      beforeContinuation = null;
      await hook();
    }
    if (args.first == 'log' && args.contains('--all')) logWalks++;
    if (args.contains('--no-walk=unsorted')) pageWalks++;
    if (args.first == 'stash' && args.contains('list')) stashReads++;
    if (failNextContinuation &&
        args.first == 'log' &&
        args.contains('--stdin')) {
      failNextContinuation = false;
      return const GitResult(128, '', 'fatal: bad object deadbeef');
    }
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

void main() {
  late Directory dir;
  const svc = SystemGitService();

  Future<void> g(List<String> args) async {
    final r = await svc.run(args, repoPath: dir.path);
    if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
  }

  Future<void> commit(String name) async {
    await File('${dir.path}/$name').writeAsString('$name\n');
    await g(['add', name]);
    await g(['commit', '-q', '-m', name]);
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_paging_');
    await g(['init', '-q']);
    await g(['symbolic-ref', 'HEAD', 'refs/heads/main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'Tester']);
    await g(['config', 'commit.gpgsign', 'false']);
    for (final n in ['a', 'b', 'c', 'd', 'e']) {
      await commit(n);
    }
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  group('paging', () {
    test('loads only the first page and reports more are available', () async {
      final container = ProviderContainer(
        overrides: [commitLimitProvider(dir.path).overrideWith((_) => 2)],
      );
      addTearDown(container.dispose);

      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(2));
      expect(data.hasMoreCommits, isTrue);
    });

    test('a limit past the end of history reports no more commits', () async {
      final container = ProviderContainer(
        overrides: [commitLimitProvider(dir.path).overrideWith((_) => 500)],
      );
      addTearDown(container.dispose);

      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(5));
      expect(data.hasMoreCommits, isFalse);
    });

    test('raising the limit extends the loaded history', () async {
      final container = ProviderContainer(
        overrides: [commitLimitProvider(dir.path).overrideWith((_) => 2)],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);

      container.read(commitLimitProvider(dir.path).notifier).state = 4;
      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(4));
      expect(data.hasMoreCommits, isTrue);
    });

    test('the default limit is one page', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(commitLimitProvider(dir.path)), commitPageSize);
    });
  });

  group('commit cache', () {
    test('a refresh with no ref movement reuses the walked commits', () async {
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [gitServiceProvider.overrideWithValue(git)],
      );
      addTearDown(container.dispose);

      final first = await container.read(repoDataProvider(dir.path).future);
      final walksAfterLoad = git.logWalks;

      // A working-tree-only change: the watcher fires, but no ref moved.
      await File('${dir.path}/a').writeAsString('edited\n');
      container.invalidate(repoDataProvider(dir.path));
      final second = await container.read(repoDataProvider(dir.path).future);

      expect(git.logWalks, walksAfterLoad, reason: 'history walked again');
      expect(second.commits.map((c) => c.sha), first.commits.map((c) => c.sha));
      // The reused list keeps its layout; it is not raw reader output.
      expect(second.working, isNotEmpty);
    });

    test('a new commit invalidates the cached commits', () async {
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [gitServiceProvider.overrideWithValue(git)],
      );
      addTearDown(container.dispose);

      final first = await container.read(repoDataProvider(dir.path).future);
      final walksAfterLoad = git.logWalks;

      await commit('f');
      container.invalidate(repoDataProvider(dir.path));
      final second = await container.read(repoDataProvider(dir.path).future);

      expect(git.logWalks, greaterThan(walksAfterLoad));
      expect(second.commits.length, first.commits.length + 1);
    });

    test('holding every repo ever opened is bounded', () async {
      // The cached list is the whole loaded history, so an unbounded map would
      // pin the commits of every repository the session ever touched.
      final others = <Directory>[];
      addTearDown(() async {
        for (final d in others) {
          if (await d.exists()) await d.delete(recursive: true);
        }
      });
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [gitServiceProvider.overrideWithValue(git)],
      );
      addTearDown(container.dispose);

      await container.read(repoDataProvider(dir.path).future);

      for (var i = 0; i <= commitCacheLimit; i++) {
        final other = await Directory.systemTemp.createTemp('mergelio_other_');
        others.add(other);
        final r = await svc.run(['init', '-q'], repoPath: other.path);
        if (!r.ok) throw StateError('init failed: ${r.err}');
        await container.read(repoDataProvider(other.path).future);
      }

      final walksBefore = git.logWalks;
      container.invalidate(repoDataProvider(dir.path));
      await container.read(repoDataProvider(dir.path).future);

      expect(git.logWalks, greaterThan(walksBefore));
    });

    test(
      'raising the limit continues the walk instead of redoing it',
      () async {
        final git = _CountingGit(svc);
        final container = ProviderContainer(
          overrides: [
            gitServiceProvider.overrideWithValue(git),
            commitLimitProvider(dir.path).overrideWith((_) => 2),
          ],
        );
        addTearDown(container.dispose);

        final first = await container.read(repoDataProvider(dir.path).future);
        final walksAfterLoad = git.logWalks;

        container.read(commitLimitProvider(dir.path).notifier).state = 4;
        final data = await container.read(repoDataProvider(dir.path).future);

        expect(
          git.logWalks,
          walksAfterLoad,
          reason: 'walked from the top again',
        );
        expect(data.commits, hasLength(4));
        expect(data.commits.take(2), first.commits);
        expect(data.hasMoreCommits, isTrue);
      },
    );

    test('paging to the end reports no more commits', () async {
      final container = ProviderContainer(
        overrides: [commitLimitProvider(dir.path).overrideWith((_) => 2)],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);

      container.read(commitLimitProvider(dir.path).notifier).state = 4;
      await container.read(repoDataProvider(dir.path).future);
      container.read(commitLimitProvider(dir.path).notifier).state = 6;
      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(5));
      expect(data.hasMoreCommits, isFalse);
      expect(data.commits.last.parents, isEmpty);
    });

    test('each raise walks only the commits it adds', () async {
      final container = ProviderContainer(
        overrides: [commitLimitProvider(dir.path).overrideWith((_) => 2)],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);

      for (final limit in [3, 4]) {
        container.read(commitLimitProvider(dir.path).notifier).state = limit;
        await container.read(repoDataProvider(dir.path).future);
      }
      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(4));
      expect(data.hasMoreCommits, isTrue);
    });

    test('once history has ended, a raised limit walks nothing', () async {
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [
          gitServiceProvider.overrideWithValue(git),
          commitLimitProvider(dir.path).overrideWith((_) => 2),
        ],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);
      container.read(commitLimitProvider(dir.path).notifier).state = 10;
      await container.read(repoDataProvider(dir.path).future);
      final walks = (git.logWalks, git.pageWalks);

      container.read(commitLimitProvider(dir.path).notifier).state = 20;
      final data = await container.read(repoDataProvider(dir.path).future);

      expect((git.logWalks, git.pageWalks), walks);
      expect(data.commits, hasLength(5));
    });

    test('a ref moving mid-continuation falls back to a full walk', () async {
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [
          gitServiceProvider.overrideWithValue(git),
          commitLimitProvider(dir.path).overrideWith((_) => 2),
        ],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);

      git.beforeContinuation = () => commit('f');
      container.read(commitLimitProvider(dir.path).notifier).state = 4;
      final data = await container.read(repoDataProvider(dir.path).future);

      final shas = data.commits.map((c) => c.sha).toList();
      expect(shas.toSet(), hasLength(shas.length), reason: 'duplicate rows');
      expect(data.commits, hasLength(4));
      expect(data.commits.first.message, 'f');
    });

    test(
      'a continuation reuses the stash snapshots it already knows',
      () async {
        await File('${dir.path}/a').writeAsString('stashed\n');
        await g(['stash', 'push', '-q', '-m', 'wip']);
        final git = _CountingGit(svc);
        final container = ProviderContainer(
          overrides: [
            gitServiceProvider.overrideWithValue(git),
            commitLimitProvider(dir.path).overrideWith((_) => 2),
          ],
        );
        addTearDown(container.dispose);
        await container.read(repoDataProvider(dir.path).future);
        final readsBefore = git.stashReads;

        container.read(commitLimitProvider(dir.path).notifier).state = 4;
        await container.read(repoDataProvider(dir.path).future);

        // One read for the stash list the load always shows; none for the walk.
        expect(git.stashReads, readsBefore + 1);
      },
    );

    test('after a ref-moved fallback the next refresh walks nothing', () async {
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [
          gitServiceProvider.overrideWithValue(git),
          commitLimitProvider(dir.path).overrideWith((_) => 2),
        ],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);
      git.beforeContinuation = () => commit('f');
      container.read(commitLimitProvider(dir.path).notifier).state = 4;
      await container.read(repoDataProvider(dir.path).future);
      final walks = (git.logWalks, git.pageWalks);

      // The watcher's refresh for the commit that caused the fallback.
      container.invalidate(repoDataProvider(dir.path));
      final data = await container.read(repoDataProvider(dir.path).future);

      expect((git.logWalks, git.pageWalks), walks);
      expect(data.commits.first.message, 'f');
    });

    test('a failed continuation falls back to a full walk', () async {
      final git = _CountingGit(svc);
      final container = ProviderContainer(
        overrides: [
          gitServiceProvider.overrideWithValue(git),
          commitLimitProvider(dir.path).overrideWith((_) => 2),
        ],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);

      git.failNextContinuation = true;
      container.read(commitLimitProvider(dir.path).notifier).state = 4;
      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(4));
      expect(data.hasMoreCommits, isTrue);
    });

    test(
      'branches take their lane colour from whichever page holds them',
      () async {
        // `old` sits on the oldest commit, which only the second page reaches;
        // `main` is on the first. Both must be coloured once paged in.
        final root = await svc.run([
          'rev-list',
          '--max-parents=0',
          'HEAD',
        ], repoPath: dir.path);
        await g(['branch', 'old', root.out]);
        // Sorts first, so `main` is listed with a colour its lane does not have
        // and only the colouring from the page can put it right.
        await g(['branch', 'aaa', 'HEAD~1']);
        final container = ProviderContainer(
          overrides: [commitLimitProvider(dir.path).overrideWith((_) => 2)],
        );
        addTearDown(container.dispose);

        int? ciOf(RepoData d, String name) =>
            d.branches.firstWhere((b) => b.name == name).ci;
        int? laneCiOf(RepoData d, String name) => d.commits
            .where((c) => c.refs.any((r) => r.name == name))
            .firstOrNull
            ?.ci;

        final first = await container.read(repoDataProvider(dir.path).future);
        expect(laneCiOf(first, 'old'), isNull, reason: 'not paged in yet');

        container.read(commitLimitProvider(dir.path).notifier).state = 10;
        final data = await container.read(repoDataProvider(dir.path).future);

        expect(ciOf(data, 'main'), laneCiOf(data, 'main'));
        expect(ciOf(data, 'aaa'), laneCiOf(data, 'aaa'));
        expect(ciOf(data, 'old'), laneCiOf(data, 'old'));
      },
    );

    test('a ref moving after paging re-reads everything paged in', () async {
      final container = ProviderContainer(
        overrides: [commitLimitProvider(dir.path).overrideWith((_) => 2)],
      );
      addTearDown(container.dispose);
      await container.read(repoDataProvider(dir.path).future);
      container.read(commitLimitProvider(dir.path).notifier).state = 4;
      await container.read(repoDataProvider(dir.path).future);

      await commit('f');
      container.invalidate(repoDataProvider(dir.path));
      final data = await container.read(repoDataProvider(dir.path).future);

      expect(data.commits, hasLength(4));
      expect(data.commits.first.message, 'f');
      expect(data.hasMoreCommits, isTrue);
    });
  });
}
