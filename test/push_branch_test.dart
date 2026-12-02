import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/git_writer.dart';

import 'support/hermetic_git.dart';

void main() {
  late Directory dir;
  late String repo;
  late String remote;

  Future<GitResult> run(List<String> args, {String? at}) =>
      const HermeticGit().run(args, repoPath: at ?? repo);

  Future<String> g(List<String> args, {String? at}) async {
    final r = await run(args, at: at);
    if (!r.ok) throw StateError('git ${args.join(' ')} failed: ${r.err}');
    return r.out;
  }

  GitWriter writer() => GitWriter(const HermeticGit(), repo);

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_push_branch_');
    repo = '${dir.path}/r';
    remote = '${dir.path}/remote.git';
    await Directory(repo).create();
    await g(['init', '-q', '-b', 'main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'T']);
    await g(['commit', '-q', '--allow-empty', '-m', 'base']);
    await g(['init', '-q', '--bare', remote], at: dir.path);
    await g(['remote', 'add', 'origin', remote]);
    await g(['push', '-q', 'origin', 'main']);
    // A branch that is not checked out: pushing it must not need HEAD.
    await g(['branch', 'feat']);
    await g(['commit', '-q', '--allow-empty', '-m', 'on main only']);
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  test('publishes a branch under the given name and tracks it', () async {
    await writer().pushBranch(
      'feat',
      remote: 'origin',
      remoteName: 'topic/feat',
      setUpstream: true,
    );

    expect(
      await g(['rev-parse', 'refs/heads/topic/feat'], at: remote),
      await g(['rev-parse', 'feat']),
    );
    expect(
      await g(['rev-parse', '--abbrev-ref', 'feat@{u}']),
      'origin/topic/feat',
    );
    // The checked-out branch is left where it was.
    expect(await g(['branch', '--show-current']), 'main');
  });

  test('without setUpstream the tracking is left alone', () async {
    await writer().pushBranch(
      'feat',
      remote: 'origin',
      remoteName: 'feat',
      setUpstream: false,
    );
    expect((await run(['rev-parse', '--abbrev-ref', 'feat@{u}'])).ok, isFalse);
  });

  test('never forces: a push that is not a fast-forward fails', () async {
    await g(['push', '-q', 'origin', 'main:refs/heads/feat']);
    await expectLater(
      writer().pushBranch(
        'feat',
        remote: 'origin',
        remoteName: 'feat',
        setUpstream: false,
      ),
      throwsA(isA<GitException>()),
    );
  });
}
