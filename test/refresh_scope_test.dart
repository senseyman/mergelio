import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/state/bisect.dart';
import 'package:mergelio/state/repo_actions.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/repo_watcher.dart';
import 'package:mergelio/state/workspace.dart';
import 'package:mergelio/state/worktrees.dart';

/// Records every git command, by its first argument.
class _Recording implements GitService {
  final GitService _inner;
  final calls = <String>[];

  /// Holds the next `git status` until completed: a load overtaken by a newer
  /// one while it waits on git.
  Completer<void>? holdNextStatus;

  _Recording(this._inner);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    calls.add(args.first);
    final hold = holdNextStatus;
    if (hold != null && args.first == 'status') {
      holdNextStatus = null;
      await hold.future;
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
  group('refreshScopeOf', () {
    const repo = '/work/repo';
    RefreshScope of(String path) => refreshScopeOf(repo, '$repo/$path');

    test('a file in the working tree changes the working tree only', () {
      expect(of('lib/main.dart'), RefreshScope.workingTree);
      expect(of('README.md'), RefreshScope.workingTree);
      expect(of('.github/workflows/ci.yml'), RefreshScope.workingTree);
      expect(of('.gitignore'), RefreshScope.workingTree);
    });

    test('the index changes the working tree only', () {
      expect(of('.git/index'), RefreshScope.workingTree);
    });

    test('refs, HEAD and the rest of .git change everything', () {
      for (final p in [
        '.git/HEAD',
        '.git/refs/heads/main',
        '.git/refs/stash',
        '.git/refs/remotes/origin/main',
        '.git/packed-refs',
        '.git/config',
        '.git/logs/HEAD',
        '.git/MERGE_HEAD',
        '.git/rebase-merge/done',
        '.git/modules/sub/HEAD',
        '.git/worktrees/wt/HEAD',
      ]) {
        expect(of(p), RefreshScope.full, reason: p);
      }
    });

    test("a nested repository's own .git changes everything", () {
      // A submodule cloned in place keeps its git dir in the working tree; a
      // commit there moves what the submodule list reports.
      expect(of('sub/.git/HEAD'), RefreshScope.full);
      expect(of('sub/.git/refs/heads/main'), RefreshScope.full);
      expect(of('sub/.git'), RefreshScope.full, reason: 'its pointer file');
      expect(of('sub/src/a.dart'), RefreshScope.workingTree);
      expect(of('notes.git/readme'), RefreshScope.workingTree);
    });

    test('submodule and worktree pointers change everything', () {
      expect(of('.gitmodules'), RefreshScope.full);
      expect(of('nested/.gitmodules'), RefreshScope.workingTree);
      expect(of('.git'), RefreshScope.full, reason: "a linked worktree's file");
    });

    test('anything outside the working tree changes everything', () {
      // A linked worktree's git dir lives in the main repository.
      expect(
        refreshScopeOf(repo, '/work/main/.git/worktrees/wt/HEAD'),
        RefreshScope.full,
      );
      expect(refreshScopeOf(repo, '/work/repository'), RefreshScope.full);
    });

    test('git metadata in another letter case changes everything', () {
      // Windows and macOS file systems ignore case; the event may not match.
      expect(of('.GIT/HEAD'), RefreshScope.full);
      expect(of('.Git/refs/heads/main'), RefreshScope.full);
      expect(of('.GITMODULES'), RefreshScope.full);
      expect(of('sub/.GIT/HEAD'), RefreshScope.full);
      expect(of('.git/INDEX'), RefreshScope.workingTree);
    });

    test('a Windows path is classified the same way', () {
      const win = r'C:\work\repo';
      expect(
        refreshScopeOf(win, r'C:\work\repo\lib\main.dart'),
        RefreshScope.workingTree,
      );
      expect(
        refreshScopeOf(win, r'C:\work\repo\.git\index'),
        RefreshScope.workingTree,
      );
      expect(refreshScopeOf(win, r'C:\work\repo\.git\HEAD'), RefreshScope.full);
    });

    test('a burst is as wide as the widest change in it', () {
      expect(
        RefreshScope.workingTree.widen(RefreshScope.workingTree),
        RefreshScope.workingTree,
      );
      expect(
        RefreshScope.workingTree.widen(RefreshScope.full),
        RefreshScope.full,
      );
      expect(
        RefreshScope.full.widen(RefreshScope.workingTree),
        RefreshScope.full,
      );
    });
  });

  group('a scoped reload', () {
    late Directory dir;
    const svc = SystemGitService();

    Future<void> g(List<String> args) async {
      final r = await svc.run(args, repoPath: dir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')}: ${r.err}');
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mergelio_scope_');
      await g(['init', '-q', '-b', 'main']);
      await g(['config', 'user.email', 't@e.com']);
      await g(['config', 'user.name', 'T']);
      await g(['config', 'commit.gpgsign', 'false']);
      await File('${dir.path}/a.txt').writeAsString('A\n');
      await g(['add', '.']);
      await g(['commit', '-q', '-m', 'first']);
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    Future<(ProviderContainer, _Recording)> loaded() async {
      final git = _Recording(svc);
      final c = ProviderContainer(
        overrides: [gitServiceProvider.overrideWithValue(git)],
      );
      addTearDown(c.dispose);
      await c.read(repoDataProvider(dir.path).future);
      git.calls.clear();
      return (c, git);
    }

    test('of the working tree reads status alone', () async {
      final (c, git) = await loaded();
      final before = await c.read(repoDataProvider(dir.path).future);

      await File('${dir.path}/a.txt').writeAsString('edited\n');
      reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
      final after = await c.read(repoDataProvider(dir.path).future);

      expect(git.calls, ['status']);
      expect(after.working.single.path, 'a.txt');
      expect(after.branches, before.branches);
      expect(after.commits, before.commits);
    });

    test(
      'of the working tree leaves the operation and bisect reads alone',
      () async {
        final (c, git) = await loaded();
        // Both shown on the main screen, and both read git on every rebuild.
        final op = c.listen(pendingOpProvider(dir.path), (_, _) {});
        final bisect = c.listen(bisectStateProvider(dir.path), (_, _) {});
        addTearDown(op.close);
        addTearDown(bisect.close);
        await c.read(pendingOpProvider(dir.path).future);
        await c.read(bisectStateProvider(dir.path).future);
        git.calls.clear();

        await File('${dir.path}/a.txt').writeAsString('edited\n');
        reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
        await c.read(repoDataProvider(dir.path).future);
        await c.read(pendingOpProvider(dir.path).future);
        await c.read(bisectStateProvider(dir.path).future);
        await Future<void>.delayed(const Duration(milliseconds: 50));

        expect(git.calls, ['status']);
      },
    );

    test('a full one finds an operation started outside the app', () async {
      final (c, git) = await loaded();
      final op = c.listen(pendingOpProvider(dir.path), (_, _) {});
      addTearDown(op.close);
      expect(await c.read(pendingOpProvider(dir.path).future), isNull);

      // A conflicting merge leaves MERGE_HEAD and moves no ref.
      await g(['checkout', '-q', '-b', 'side']);
      await File('${dir.path}/a.txt').writeAsString('side\n');
      await g(['commit', '-q', '-am', 'side']);
      await g(['checkout', '-q', 'main']);
      await File('${dir.path}/a.txt').writeAsString('main\n');
      await g(['commit', '-q', '-am', 'main']);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      await c.read(repoDataProvider(dir.path).future);
      await svc.run(['merge', 'side'], repoPath: dir.path);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      await c.read(repoDataProvider(dir.path).future);

      expect(await c.read(pendingOpProvider(dir.path).future), isNotNull);
    });

    test(
      'of the working tree re-reads submodules staged outside the app',
      () async {
        final child = await Directory.systemTemp.createTemp(
          'mergelio_scope_sub_',
        );
        addTearDown(() => child.delete(recursive: true));
        Future<void> gc(List<String> a) async {
          final r = await svc.run(a, repoPath: child.path);
          if (!r.ok) throw StateError(r.err);
        }

        await gc(['init', '-q', '-b', 'main']);
        await gc([
          '-c',
          'user.name=T',
          '-c',
          'user.email=t@e',
          '-c',
          'commit.gpgsign=false',
          'commit',
          '-q',
          '--allow-empty',
          '-m',
          'c1',
        ]);
        await g([
          '-c',
          'protocol.file.allow=always',
          'submodule',
          'add',
          '-q',
          child.path,
          'sub',
        ]);
        await g(['commit', '-q', '-m', 'add sub']);
        final (c, git) = await loaded();
        final before = (await c.read(repoDataProvider(dir.path).future))
            .submodules
            .single
            .sha;

        final sub = '${dir.path}/sub';
        final r = await svc.run([
          '-c',
          'user.name=T',
          '-c',
          'user.email=t@e',
          '-c',
          'commit.gpgsign=false',
          'commit',
          '-q',
          '--allow-empty',
          '-m',
          'c2',
        ], repoPath: sub);
        expect(r.ok, isTrue, reason: r.err);
        await g(['add', 'sub']);
        reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
        final after = await c.read(repoDataProvider(dir.path).future);

        expect(after.submodules.single.sha, isNot(before));
      },
    );

    test('a full one reads the refs again', () async {
      final (c, git) = await loaded();

      await g(['branch', 'topic']);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      final after = await c.read(repoDataProvider(dir.path).future);

      expect(git.calls, contains('for-each-ref'));
      expect(after.branches.map((b) => b.name), contains('topic'));
    });

    test('a full request folded into a working-tree one wins', () async {
      final (c, git) = await loaded();

      await g(['branch', 'topic']);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
      final after = await c.read(repoDataProvider(dir.path).future);

      expect(after.branches.map((b) => b.name), contains('topic'));
    });

    test('a reload nobody scoped reads everything', () async {
      final (c, git) = await loaded();

      await g(['branch', 'topic']);
      c.invalidate(repoDataProvider(dir.path));
      final after = await c.read(repoDataProvider(dir.path).future);

      expect(after.branches.map((b) => b.name), contains('topic'));
    });

    test(
      'a working-tree request is used up by the reload it asked for',
      () async {
        final (c, git) = await loaded();

        reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
        await c.read(repoDataProvider(dir.path).future);
        await g(['branch', 'topic']);
        c.invalidate(repoDataProvider(dir.path));
        final after = await c.read(repoDataProvider(dir.path).future);

        expect(after.branches.map((b) => b.name), contains('topic'));
      },
    );

    test('a full load overtaken by another leaves no refs behind', () async {
      final (c, git) = await loaded();
      final sub = c.listen(repoDataProvider(dir.path), (_, _) {});
      addTearDown(sub.close);

      // A full load reads the refs, then stalls on git status ...
      final held = Completer<void>();
      git.holdNextStatus = held;
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      c.read(repoDataProvider(dir.path));
      await Future<void>.delayed(const Duration(milliseconds: 300));
      // ... while a branch is made and a second full load reads it.
      await g(['branch', 'topic']);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      await c.read(repoDataProvider(dir.path).future);
      // The first finishes last, holding refs read before the branch.
      held.complete();
      await Future<void>.delayed(const Duration(milliseconds: 200));

      reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
      final after = await c.read(repoDataProvider(dir.path).future);

      expect(after.branches.map((b) => b.name), contains('topic'));
    });

    test('a load overtaken by a newer one leaves no refs behind', () async {
      final (c, git) = await loaded();
      final sub = c.listen(repoDataProvider(dir.path), (_, _) {});
      addTearDown(sub.close);

      // A working-tree load stalls on git status ...
      final held = Completer<void>();
      git.holdNextStatus = held;
      reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
      c.read(repoDataProvider(dir.path));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      // ... while a branch is made and a full load reads it and finishes.
      await g(['branch', 'topic']);
      reloadRepoData(c.invalidate, dir.path, RefreshScope.full);
      await c.read(repoDataProvider(dir.path).future);
      // Only now does the overtaken load get its status and finish.
      held.complete();
      await Future<void>.delayed(const Duration(milliseconds: 200));

      reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
      final after = await c.read(repoDataProvider(dir.path).future);

      expect(after.branches.map((b) => b.name), contains('topic'));
    });

    test(
      'with nothing read yet a working-tree reload reads everything',
      () async {
        final git = _Recording(svc);
        final c = ProviderContainer(
          overrides: [gitServiceProvider.overrideWithValue(git)],
        );
        addTearDown(c.dispose);

        reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
        final data = await c.read(repoDataProvider(dir.path).future);

        expect(git.calls, contains('for-each-ref'));
        expect(data.branches.map((b) => b.name), ['main']);
      },
    );

    test(
      'a raised page limit still pages in on a working-tree reload',
      () async {
        for (final n in ['b', 'c', 'd']) {
          await File('${dir.path}/$n').writeAsString(n);
          await g(['add', n]);
          await g(['commit', '-q', '-m', n]);
        }
        final git = _Recording(svc);
        final c = ProviderContainer(
          overrides: [
            gitServiceProvider.overrideWithValue(git),
            commitLimitProvider(dir.path).overrideWith((_) => 2),
          ],
        );
        addTearDown(c.dispose);
        await c.read(repoDataProvider(dir.path).future);

        reloadRepoData(c.invalidate, dir.path, RefreshScope.workingTree);
        c.read(commitLimitProvider(dir.path).notifier).state = 4;
        final data = await c.read(repoDataProvider(dir.path).future);

        expect(data.commits, hasLength(4));
      },
    );
  });

  group('the watcher', () {
    late Directory dir;
    const svc = SystemGitService();

    Future<void> g(List<String> args) async {
      final r = await svc.run(args, repoPath: dir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')}: ${r.err}');
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mergelio_scope_watch_');
      await g(['init', '-q', '-b', 'main']);
      await g(['config', 'user.email', 't@e.com']);
      await g(['config', 'user.name', 'T']);
      await g(['config', 'commit.gpgsign', 'false']);
      await File('${dir.path}/a.txt').writeAsString('A\n');
      await g(['add', '.']);
      await g(['commit', '-q', '-m', 'first']);
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    Future<void> until(bool Function() done) async {
      for (var i = 0; i < 80 && !done(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    }

    test('a file saved from an editor is read with status alone', () async {
      final git = _Recording(svc);
      final c = ProviderContainer(
        overrides: [
          gitServiceProvider.overrideWithValue(git),
          // As on macOS and Windows, where the watch sees inside `.git`.
          watchSeesGitDirProvider.overrideWithValue(true),
        ],
      );
      addTearDown(c.dispose);
      c.read(workspaceProvider.notifier).openRepo(dir.path);
      final sub = c.listen(repoDataProvider(dir.path), (_, _) {});
      addTearDown(sub.close);
      // Shown, as the worktree section shows it, so a reload would re-run it.
      final wts = c.listen(worktreesProvider(dir.path), (_, _) {});
      addTearDown(wts.close);
      c.read(repoWatcherProvider);
      await c.read(repoDataProvider(dir.path).future);
      await c.read(worktreesProvider(dir.path).future);
      // Let the watch settle past the events of the first read.
      await Future<void>.delayed(const Duration(milliseconds: 900));
      git.calls.clear();

      await File('${dir.path}/a.txt').writeAsString('edited\n');
      var working = 0;
      await until(() {
        working =
            c.read(repoDataProvider(dir.path)).valueOrNull?.working.length ?? 0;
        return working == 1;
      });

      expect(working, 1, reason: 'the save never reached the view');
      expect(git.calls, isNot(contains('for-each-ref')));
      expect(git.calls, isNot(contains('worktree')));
      expect(git.calls.where((c) => c == 'status'), isNotEmpty);
    });
  });

  group('the watcher, where it cannot see inside .git', () {
    late Directory dir;
    const svc = SystemGitService();

    Future<void> g(List<String> args) async {
      final r = await svc.run(args, repoPath: dir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')}: ${r.err}');
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mergelio_scope_blind_');
      await g(['init', '-q', '-b', 'main']);
      await g(['config', 'user.email', 't@e.com']);
      await g(['config', 'user.name', 'T']);
      await g(['config', 'commit.gpgsign', 'false']);
      await File('${dir.path}/a.txt').writeAsString('A\n');
      await g(['add', '.']);
      await g(['commit', '-q', '-m', 'first']);
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    test('a working-tree event still reads the refs again', () async {
      // Linux delivers only the top level of a recursive watch: a commit made
      // in a terminal shows up as nothing but the file it added, so that event
      // has to stand for whatever else happened.
      final c = ProviderContainer(
        overrides: [watchSeesGitDirProvider.overrideWithValue(false)],
      );
      addTearDown(c.dispose);
      c.read(workspaceProvider.notifier).openRepo(dir.path);
      final sub = c.listen(repoDataProvider(dir.path), (_, _) {});
      addTearDown(sub.close);
      c.read(repoWatcherProvider);
      await c.read(repoDataProvider(dir.path).future);
      await Future<void>.delayed(const Duration(milliseconds: 900));

      await g(['branch', 'topic']);
      await File('${dir.path}/a.txt').writeAsString('edited\n');

      var names = <String>[];
      for (var i = 0; i < 80; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        final d = c.read(repoDataProvider(dir.path)).valueOrNull;
        names = [for (final b in d?.branches ?? const []) b.name];
        if (names.contains('topic')) break;
      }

      expect(names, contains('topic'));
    });

    test('is assumed on Linux and nowhere else', () {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      expect(c.read(watchSeesGitDirProvider), !Platform.isLinux);
    });
  });

  group('the watcher, on a burst', () {
    late Directory dir;
    const svc = SystemGitService();

    Future<void> g(List<String> args) async {
      final r = await svc.run(args, repoPath: dir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')}: ${r.err}');
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mergelio_scope_burst_');
      await g(['init', '-q', '-b', 'main']);
      await g(['config', 'user.email', 't@e.com']);
      await g(['config', 'user.name', 'T']);
      await g(['config', 'commit.gpgsign', 'false']);
      await File('${dir.path}/a.txt').writeAsString('A\n');
      await g(['add', '.']);
      await g(['commit', '-q', '-m', 'first']);
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    test('that moves a ref among file saves reads the refs again', () async {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      c.read(workspaceProvider.notifier).openRepo(dir.path);
      final sub = c.listen(repoDataProvider(dir.path), (_, _) {});
      addTearDown(sub.close);
      c.read(repoWatcherProvider);
      await c.read(repoDataProvider(dir.path).future);
      await Future<void>.delayed(const Duration(milliseconds: 900));

      // One settle window: a save, a branch, and a save after it — the last
      // event alone is only the working tree.
      await File('${dir.path}/a.txt').writeAsString('one\n');
      await g(['branch', 'topic']);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await File('${dir.path}/b.txt').writeAsString('two\n');

      var names = <String>[];
      for (var i = 0; i < 80; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        final d = c.read(repoDataProvider(dir.path)).valueOrNull;
        names = [for (final b in d?.branches ?? const []) b.name];
        if (names.contains('topic') && (d?.working.length ?? 0) == 2) break;
      }

      expect(names, contains('topic'), reason: 'the new branch went unseen');
    });
  });

  test('nothing reloads the repository data around the scoped reload', () {
    // A reload that skips reloadRepoData carries no scope and reads
    // everything, which is safe; one that marks a scope and then reloads by
    // another route is not. Keep every reload going through the one door.
    final offenders = <String>[];
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      if (f.path.endsWith('state/repo_data.dart')) continue;
      final text = f.readAsStringSync();
      if (RegExp(r'(invalidate|refresh)\(\s*repoDataProvider').hasMatch(text)) {
        offenders.add(f.path);
      }
    }
    expect(offenders, isEmpty);
  });
}
