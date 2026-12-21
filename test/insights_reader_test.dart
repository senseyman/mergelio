import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/insights.dart';

import 'support/hermetic_git.dart';

/// Scripts git by exact argument list and records calls and timeouts.
class _FakeGit implements GitService {
  final calls = <List<String>>[];
  final responses = <String, GitResult>{};
  final timeouts = <String, Duration?>{};
  final cancels = <String, GitCancel?>{};

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    calls.add(args);
    final key = args.join(' ');
    timeouts[key] = timeout;
    cancels[key] = cancel;
    return responses[key] ?? const GitResult(0, '', '');
  }

  @override
  Future<String> version() async => 'git version 2.55.0';
  @override
  Future<bool> isRepository(String path) async => true;
}

/// A git service that cannot be sent to another isolate.
class _Unsendable extends _FakeGit {
  final port = ReceivePort();

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async => GitResult(0, _record('ann', 1), '');
}

String _logKey(int limit, String head) => [
  'log',
  '-z',
  '--no-merges',
  '--no-renames',
  '--no-show-signature',
  '--no-color',
  '--numstat',
  '--format=$kInsightFormat',
  '--max-count=${limit + 1}',
  '--end-of-options',
  head,
].join(' ');

String _record(String name, int secs) =>
    '\x1e${'a' * 40}\x1f$name\x1f$name@x.io\x1f$secs\x00\n1\t0\tf\x00';

void main() {
  group('InsightsReader with scripted git', () {
    late _FakeGit git;
    late InsightsReader reader;
    const head = 'cafe0000cafe0000cafe0000cafe0000cafe0000';

    setUp(() {
      git = _FakeGit();
      reader = InsightsReader(git, '/repo');
    });

    test('head is the resolved HEAD commit', () async {
      git.responses['rev-parse --verify --quiet HEAD^{commit}'] =
          const GitResult(0, '$head\n', '');
      expect(await reader.head(), head);
    });

    test('head is null in a repository with no commits', () async {
      git.responses['rev-parse --verify --quiet HEAD^{commit}'] =
          const GitResult(1, '', '');
      expect(await reader.head(), isNull);
    });

    test('reads history from the pinned head with a long timeout', () async {
      git.responses[_logKey(2, head)] = GitResult(
        0,
        _record('ann', 100) + _record('bo', 50),
        '',
      );
      final cancel = GitCancel();
      final log = await reader.load(head, limit: 2, cancel: cancel);
      expect(log.head, head);
      expect(log.truncated, isFalse);
      expect(log.commits.map((c) => c.name), ['ann', 'bo']);
      expect(git.timeouts[_logKey(2, head)], const Duration(minutes: 3));
      expect(git.cancels[_logKey(2, head)], same(cancel));
    });

    test('one commit past the limit marks the log truncated', () async {
      git.responses[_logKey(2, head)] = GitResult(
        0,
        _record('ann', 3) + _record('bo', 2) + _record('cy', 1),
        '',
      );
      final log = await reader.load(head, limit: 2);
      expect(log.truncated, isTrue);
      expect(log.commits.map((c) => c.name), ['ann', 'bo']);
    });

    test('a skipped record still counts toward the limit', () async {
      final bad = '\x1e${'a' * 40}\x1fmal\x1fm@x.io\x1f99999999999999\x00';
      git.responses[_logKey(2, head)] = GitResult(
        0,
        _record('ann', 3) + bad + _record('cy', 1),
        '',
      );
      final log = await reader.load(head, limit: 2);
      expect(log.truncated, isTrue);
      // The unreadable one is gone; what is left still fits the limit.
      expect(log.commits.map((c) => c.name), ['ann', 'cy']);
    });

    test('a failing log throws', () async {
      git.responses[_logKey(2, head)] = const GitResult(128, '', 'fatal: x');
      expect(() => reader.load(head, limit: 2), throwsA(isA<GitException>()));
    });
  });

  test('parsing off-isolate does not drag the git service along', () async {
    // The app's git service holds a provider ref, which cannot cross an
    // isolate; a parse closure that captured the reader would fail only there.
    final git = _Unsendable();
    addTearDown(git.port.close);
    final log = await InsightsReader(git, '/r').load('h', cancel: GitCancel());
    expect(log.commits.single.name, 'ann');
  });

  group('InsightsReader against real git', () {
    late Directory dir;
    const git = HermeticGit();

    Future<void> run(List<String> args, {Map<String, String>? env}) async {
      final r = await Process.run(
        'git',
        args,
        workingDirectory: dir.path,
        environment: {
          'GIT_CONFIG_GLOBAL': '/dev/null',
          'GIT_CONFIG_NOSYSTEM': '1',
          ...?env,
        },
      );
      expect(r.exitCode, 0, reason: '${r.stderr}');
    }

    Future<void> commit(String who, String email, String date) => run(
      ['commit', '-q', '-m', 'c'],
      env: {
        'GIT_AUTHOR_NAME': who,
        'GIT_AUTHOR_EMAIL': email,
        'GIT_AUTHOR_DATE': date,
        'GIT_COMMITTER_NAME': who,
        'GIT_COMMITTER_EMAIL': email,
        'GIT_COMMITTER_DATE': date,
      },
    );

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('insights');
      await run(['init', '-q', '-b', 'main']);
    });

    tearDown(() => dir.delete(recursive: true));

    test('reads numstat, binary files and mailmap identities', () async {
      File('${dir.path}/a.txt').writeAsStringSync('one\ntwo\n');
      File('${dir.path}/logo.bin').writeAsBytesSync([0, 1, 2, 0, 255]);
      await run(['add', '.']);
      await commit('Ann Old', 'old@x.io', '2026-01-05T10:00:00Z');

      File('${dir.path}/a.txt').writeAsStringSync('one\n3\n4\n');
      File('${dir.path}/.mailmap')
          .writeAsStringSync('Ann Lee <ann@x.io> Ann Old <old@x.io>\n');
      await run(['add', '.']);
      await commit('Ann Lee', 'ann@x.io', '2026-01-06T10:00:00Z');

      final reader = InsightsReader(git, dir.path);
      final head = await reader.head();
      expect(head, isNotNull);
      final log = await reader.load(head!);

      expect(log.commits, hasLength(2));
      // The mailmap folds the old identity into the new one.
      expect(log.commits.map((c) => c.email).toSet(), {'ann@x.io'});
      final newest = log.commits.first;
      expect(
        {for (final f in newest.files) f.path: (f.added, f.deleted)},
        {'a.txt': (2, 1), '.mailmap': (1, 0)},
      );
      final first = log.commits.last;
      expect(
        {for (final f in first.files) f.path: (f.added, f.deleted)},
        {'a.txt': (2, 0), 'logo.bin': (0, 0)},
      );
      expect(first.time.toUtc(), DateTime.utc(2026, 1, 5, 10));
    });

    test('an empty repository has no head', () async {
      expect(await InsightsReader(git, dir.path).head(), isNull);
    });
  });
}
