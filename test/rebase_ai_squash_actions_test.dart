import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/domain/git/rebase_plan.dart';
import 'package:mergelio/state/repo_actions.dart';

import 'support/hermetic_git.dart';

void main() {
  late Directory dir;
  const svc = HermeticGit();

  Future<void> g(List<String> args) async {
    final r = await svc.run(args, repoPath: dir.path);
    if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
  }

  Future<String> out(List<String> args) async =>
      (await svc.run(args, repoPath: dir.path)).out;

  Future<String> commit(String file, String content, String msg) async {
    await File('${dir.path}/$file').writeAsString(content);
    await g(['add', '.']);
    await g(['commit', '-q', '-m', msg]);
    return out(['rev-parse', 'HEAD']);
  }

  File marker() => File('${dir.path}/.git/$kAiSquashMarkerFile');

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_ai_squash_');
    await g(['init', '-q', '-b', 'main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'Tester']);
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  ProviderContainer container() {
    final c = ProviderContainer(
      overrides: [gitServiceProvider.overrideWithValue(svc)],
    );
    addTearDown(c.dispose);
    return c;
  }

  test('a squash rebase with AI asks about the commit it produced', () async {
    final c = container();
    final actions = c.read(repoActionsProvider(dir.path));
    final base = await commit('base.txt', 'base\n', 'base');
    final a = await commit('a.txt', 'a\n', 'add a');
    final b = await commit('b.txt', 'b\n', 'add b');
    final d = await commit('d.txt', 'd\n', 'add d');

    await actions.rebase(base, [
      RebaseStep(a, RebaseAction.pick),
      RebaseStep(b, RebaseAction.squash),
      RebaseStep(d, RebaseAction.pick),
    ], aiSquash: true);

    final squashed = await out(['rev-parse', 'HEAD^']);
    expect(
      await out(['log', '-1', '--format=%B', squashed]),
      contains('add b'),
    );
    expect(c.read(aiSquashRequestProvider(dir.path)), [squashed]);
    expect(await marker().exists(), isFalse);
  });

  test('without AI nothing is asked and no marker is written', () async {
    final c = container();
    final actions = c.read(repoActionsProvider(dir.path));
    final base = await commit('base.txt', 'base\n', 'base');
    final a = await commit('a.txt', 'a\n', 'add a');
    final b = await commit('b.txt', 'b\n', 'add b');

    await actions.rebase(base, [
      RebaseStep(a, RebaseAction.pick),
      RebaseStep(b, RebaseAction.squash),
    ]);

    expect(c.read(aiSquashRequestProvider(dir.path)), isNull);
    expect(await marker().exists(), isFalse);
  });

  test('a marker left by an aborted rebase is not read later', () async {
    final c = container();
    final actions = c.read(repoActionsProvider(dir.path));
    final base = await commit('base.txt', 'base\n', 'base');
    final a = await commit('a.txt', 'a\n', 'add a');
    final b = await commit('b.txt', 'b\n', 'add b');
    await marker().writeAsString('$a\n');

    await actions.rebase(base, [
      RebaseStep(a, RebaseAction.pick),
      RebaseStep(b, RebaseAction.squash),
    ]);

    expect(c.read(aiSquashRequestProvider(dir.path)), isNull);
  });

  test('a conflict stop keeps the request until the rebase is done', () async {
    final c = container();
    final actions = c.read(repoActionsProvider(dir.path));
    final base = await commit('f.txt', 'one\n', 'base');
    final a = await commit('a.txt', 'a\n', 'add a');
    final b = await commit('b.txt', 'b\n', 'add b');
    final x = await commit('f.txt', 'two\n', 'change f');
    // Dropping x's parent edit is not possible; instead reorder so x lands
    // before a, then make a conflicting edit in the working copy of history.
    await g(['checkout', '-q', '-b', 'side', base]);
    await commit('f.txt', 'three\n', 'side change f');
    final onto = await out(['rev-parse', 'HEAD']);
    await g(['checkout', '-q', 'main']);

    await actions.rebase(onto, [
      RebaseStep(a, RebaseAction.pick),
      RebaseStep(b, RebaseAction.squash),
      RebaseStep(x, RebaseAction.pick),
    ], aiSquash: true);

    expect(await actions.isRebaseInProgress(), isTrue);
    expect(c.read(aiSquashRequestProvider(dir.path)), isNull);

    // A commit noted that is not on this branch is not asked about.
    // The pre-rebase commit was rewritten, so it is no longer on the branch.
    await marker().writeAsString('$a\n', mode: FileMode.append);
    await File('${dir.path}/f.txt').writeAsString('resolved\n');
    await g(['add', 'f.txt']);
    await actions.continueOp();

    expect(await actions.isRebaseInProgress(), isFalse);
    final squashed = await out(['rev-parse', 'HEAD^']);
    expect(c.read(aiSquashRequestProvider(dir.path)), [squashed]);
  });

  test('rewordCommits gives several commits new messages at once', () async {
    final c = container();
    final actions = c.read(repoActionsProvider(dir.path));
    await commit('base.txt', 'base\n', 'base');
    final one = await commit('a.txt', 'a\n', 'one');
    await commit('b.txt', 'b\n', 'two');
    final three = await commit('c.txt', 'c\n', 'three');

    // Newest first: the oldest must still be found to start below it.
    await actions.rewordCommits({three: 'Three new', one: 'One new\n\nBody'});

    expect(await out(['log', '--format=%s']), 'Three new\ntwo\nOne new\nbase');
    expect(await out(['log', '-1', '--format=%b', 'HEAD~2']), 'Body');
    expect(await actions.isRebaseInProgress(), isFalse);
  });

  test(
    'rewordCommits carries branches stacked on the rewritten commits',
    () async {
      final c = container();
      final actions = c.read(repoActionsProvider(dir.path));
      await commit('base.txt', 'base\n', 'base');
      final one = await commit('a.txt', 'a\n', 'one');
      await g(['branch', 'stacked']);
      await commit('b.txt', 'b\n', 'two');

      await actions.rewordCommits({one: 'One new'});

      expect(await out(['log', '-1', '--format=%s', 'stacked']), 'One new');
      expect(
        await out(['rev-parse', 'stacked']),
        await out(['rev-parse', 'HEAD^']),
      );
    },
  );

  test('rewordCommits leaves a commit with a blank message alone', () async {
    final c = container();
    final actions = c.read(repoActionsProvider(dir.path));
    await commit('base.txt', 'base\n', 'base');
    final one = await commit('a.txt', 'a\n', 'one');
    final two = await commit('b.txt', 'b\n', 'two');

    await actions.rewordCommits({one: '  \n ', two: 'Two new'});

    expect(await out(['log', '--format=%s']), 'Two new\none\nbase');
  });
}
