import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/state/create_pull_request.dart';
import 'package:mergelio/state/forge.dart';

import 'support/fake_forge.dart';
import 'support/hermetic_git.dart';

void main() {
  late Directory dir;
  late String repo;

  Future<String> g(List<String> args, {String? at}) async {
    final r = await const HermeticGit().run(args, repoPath: at ?? repo);
    if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
    return r.out;
  }

  Future<void> commit(
    String message, [
    Map<String, String> files = const {},
  ]) async {
    for (final MapEntry(:key, :value) in files.entries) {
      final f = File('$repo/$key');
      f.parent.createSync(recursive: true);
      f.writeAsStringSync(value);
    }
    await g(['add', '-A']);
    await g(['commit', '-q', '--allow-empty', '-m', message]);
  }

  ProviderContainer container({
    ForgeKind kind = ForgeKind.github,
    String? trunk = 'main',
  }) {
    final forge = FakeForge(
      host: ForgeHost(
        kind: kind,
        host: '${kind.name}.com',
        owner: 'o',
        repo: 'r',
      ),
    )..trunk = trunk;
    final c = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(const HermeticGit()),
        forgeProvider.overrideWith((ref, p) async => forge),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  Future<PullRequestProposal> read(ProviderContainer c, String branch) {
    final key = (repoPath: repo, rev: 'refs/heads/$branch', branch: branch);
    // Kept alive while read: the provider disposes once nobody listens.
    final sub = c.listen(pullRequestProposalProvider(key), (_, _) {});
    addTearDown(sub.close);
    return c.read(pullRequestProposalProvider(key).future);
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_proposal_');
    repo = '${dir.path}/r';
    final remote = '${dir.path}/remote.git';
    await Directory(repo).create();
    await g(['init', '-q', '-b', 'main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'T']);
    await commit('base', {
      '.github/pull_request_template.md': '## What\n',
      '.gitlab/merge_request_templates/Default.md': '## MR\n',
    });
    await g(['init', '-q', '--bare', remote], at: dir.path);
    await g(['remote', 'add', 'origin', remote]);
    await g(['push', '-q', 'origin', 'main']);
    await g(['fetch', '-q', 'origin']);
    await g(['checkout', '-q', '-b', 'feat/add-x']);
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  test('targets the default branch, titles from the one commit, fills the template', () async {
    await commit('Add x\n\nbecause');

    final p = await read(container(), 'feat/add-x');

    expect(p.target, 'main');
    expect(p.title, 'Add x');
    expect(p.body, '## What\n');
  });

  test('several commits title from the branch', () async {
    await commit('one');
    await commit('two');

    expect((await read(container(), 'feat/add-x')).title, 'Feat/add x');
  });

  test('GitLab fills its own template', () async {
    await commit('Add x');
    final p = await read(container(kind: ForgeKind.gitlab), 'feat/add-x');
    expect(p.body, '## MR\n');
  });

  test('no default branch from the forge leaves the target open', () async {
    await commit('Add x');
    final p = await read(container(trunk: null), 'feat/add-x');
    expect(p.target, isNull);
    // Nothing to count the commits against, so the branch names it.
    expect(p.title, 'Feat/add x');
  });

  test('no template: a lone commit\'s body is the description', () async {
    // Gone from the default branch on origin, and from the branch.
    await g(['checkout', '-q', 'main']);
    await g(['rm', '-q', '-r', '.github']);
    await commit('drop template');
    await g(['push', '-q', 'origin', 'main']);
    await g(['fetch', '-q', 'origin']);
    await g(['checkout', '-q', 'feat/add-x']);
    await g(['rebase', '-q', 'main']);
    await commit('Add x\n\nbecause');
    expect((await read(container(), 'feat/add-x')).body, 'because');
  });

  test('the template is the default branch\'s, as origin has it', () async {
    // The branch edits the template; the request still starts from the
    // repository's own.
    await commit('Add x', {'.github/pull_request_template.md': 'edited\n'});
    expect((await read(container(), 'feat/add-x')).body, '## What\n');
  });

  test('a template added after the branch was cut is still used', () async {
    await g(['rm', '-q', '-r', '.github']);
    await commit('Add x');
    expect((await read(container(), 'feat/add-x')).body, '## What\n');
  });

  test('with no default branch known, the branch\'s own template', () async {
    await commit('Add x', {'.github/pull_request_template.md': 'mine\n'});
    expect((await read(container(trunk: null), 'feat/add-x')).body, 'mine\n');
  });

  group('localAheadProvider', () {
    Future<int?> ahead(String local, String name) {
      final c = container();
      final key = (repoPath: repo, local: local, remoteName: name);
      final sub = c.listen(localAheadProvider(key), (_, _) {});
      addTearDown(sub.close);
      return c.read(localAheadProvider(key).future);
    }

    test('counts what the branch has that origin\'s copy lacks', () async {
      await commit('one');
      await commit('two');
      await g(['push', '-q', 'origin', 'feat/add-x']);
      await g(['fetch', '-q', 'origin']);
      await commit('three');
      expect(await ahead('feat/add-x', 'feat/add-x'), 1);
    });

    test('a branch behind origin has nothing to push', () async {
      await commit('one');
      await g(['push', '-q', 'origin', 'feat/add-x']);
      await g(['fetch', '-q', 'origin']);
      await g(['reset', '-q', '--hard', 'HEAD~1']);
      expect(await ahead('feat/add-x', 'feat/add-x'), 0);
    });

    test('a branch origin lacks cannot be counted', () async {
      expect(await ahead('feat/add-x', 'nope'), isNull);
    });
  });
}
