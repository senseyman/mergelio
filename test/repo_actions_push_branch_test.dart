import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/git/git_providers.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/repo_actions.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';

import 'support/hermetic_git.dart';

void main() {
  late Directory dir;
  late String repo;
  late ProviderContainer c;

  Future<String> g(List<String> args, {String? at}) async {
    final r = await const HermeticGit().run(args, repoPath: at ?? repo);
    if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
    return r.out;
  }

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_push_branch_act_');
    repo = '${dir.path}/r';
    final remote = '${dir.path}/remote.git';
    await Directory(repo).create();
    await g(['init', '-q', '-b', 'main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'T']);
    await g(['commit', '-q', '--allow-empty', '-m', 'base']);
    await g(['init', '-q', '--bare', remote], at: dir.path);
    await g(['remote', 'add', 'origin', remote]);
    c = ProviderContainer(
      overrides: [
        gitServiceProvider.overrideWithValue(const HermeticGit()),
        settingsProvider.overrideWith(
          (ref) => SettingsController(
            InMemorySettingsRepository(),
            const AppSettings(),
          ),
        ),
      ],
    );
  });

  tearDown(() async {
    c.dispose();
    await dir.delete(recursive: true);
  });

  test('a push made for a new request says nothing on success: the '
      'request\'s own confirmation follows', () async {
    final actions = c.read(repoActionsProvider(repo));

    final ok = await actions.pushBranch(
      'main',
      remoteName: 'main',
      setUpstream: true,
    );

    expect(ok, isTrue);
    expect(c.read(toastProvider), isEmpty);
  });

  test('a failed push is still reported', () async {
    final actions = c.read(repoActionsProvider(repo));
    await g(['remote', 'set-url', 'origin', '${dir.path}/missing.git']);

    final ok = await actions.pushBranch(
      'main',
      remoteName: 'main',
      setUpstream: false,
    );

    expect(ok, isFalse);
    expect(c.read(toastProvider).single.kind, ToastKind.error);
  });
}
