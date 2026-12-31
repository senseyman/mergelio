import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/git_reader.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/merge_prediction.dart';

void main() {
  group('parseMergePredictions', () {
    test('reads clean and conflicted results in order', () {
      const out =
          '0\x00aaaa\x00f.txt\x00dir/g.txt\x00\x00'
          '1\x00bbbb\x00\x00';
      expect(parseMergePredictions(out), [
        const MergePrediction(conflicts: ['f.txt', 'dir/g.txt']),
        const MergePrediction(conflicts: []),
      ]);
    });

    test('a result cut off mid-way is not counted', () {
      expect(parseMergePredictions('0\x00aaaa\x00f.txt\x00'), isEmpty);
      expect(parseMergePredictions(''), isEmpty);
    });

    test('output that is not a result ends the reading', () {
      expect(parseMergePredictions('fatal: oops\x00t\x00\x00'), isEmpty);
      expect(
        parseMergePredictions('1\x00t\x00\x00junk\x00t\x00\x00'),
        hasLength(1),
      );
    });

    test('a path with spaces and unicode is kept whole', () {
      expect(
        parseMergePredictions('0\x00t\x00my file ✓.txt\x00\x00')
            .single
            .conflicts,
        ['my file ✓.txt'],
      );
    });

    test('a prediction is clean when nothing conflicts', () {
      expect(const MergePrediction(conflicts: []).clean, isTrue);
      expect(const MergePrediction(conflicts: ['a']).clean, isFalse);
    });
  });

  test('a run that fails for another reason is not run again', () async {
    // A timeout or a killed git is not a refused pair: resuming would only
    // fail the same way once per remaining pair.
    var runs = 0;
    final r = GitReader(
      _Scripted((args) {
        runs++;
        return const GitResult(-1, '1\x00t\x00\x00', 'git timed out');
      }),
      '/r',
    );
    final result = await r.predictMerges([
      for (var i = 0; i < 5; i++) (ours: 'a', theirs: 'b$i'),
    ]);
    expect(runs, 1);
    expect(result.first!.clean, isTrue);
    expect(result.skip(1), everyElement(isNull));
  });

  test('a git that times out leaves every pair unknown', () async {
    final r = GitReader(
      _Scripted((args) => throw GitException('git timed out')),
      '/r',
    );
    final result = await r.predictMerges([(ours: 'a', theirs: 'b')]);
    expect(result.single, isNull);
  });

  test('a refusal under a translated git still resumes', () async {
    var runs = 0;
    final r = GitReader(
      _Scripted((args) {
        runs++;
        return runs == 1
            ? const GitResult(128, '1\x00t\x00\x00', 'фатально: відмова')
            : const GitResult(0, '0\x00t\x00f\x00\x00', '');
      }),
      '/r',
    );
    final result = await r.predictMerges([
      (ours: 'a', theirs: 'b'),
      (ours: 'a', theirs: 'lone'),
      (ours: 'a', theirs: 'c'),
    ]);
    expect(runs, 2);
    expect(result[1], isNull);
    expect(result[2]!.conflicts, ['f']);
  });

  test('a long batch is given more than the default time', () async {
    Duration? asked;
    final r = GitReader(
      _Scripted((args, {Duration? timeout}) {
        asked = timeout;
        return const GitResult(0, '1\x00t\x00\x00', '');
      }),
      '/r',
    );
    await r.predictMerges([(ours: 'a', theirs: 'b')]);
    expect(asked, isNotNull);
    expect(asked!, greaterThan(const Duration(seconds: 30)));
  });

  group('GitReader.predictMerges (real git)', () {
    late Directory dir;
    const svc = SystemGitService();
    GitReader reader() => GitReader(svc, dir.path);

    Future<String> g(List<String> args) async {
      final r = await svc.run(args, repoPath: dir.path);
      if (!r.ok) throw StateError('git ${args.join(' ')}: ${r.err}');
      return r.out;
    }

    Future<void> write(String name, String text) =>
        File('${dir.path}/$name').writeAsString(text);

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('mergelio_predict_');
      await g(['init', '-q', '-b', 'main']);
      await g(['config', 'user.email', 't@e']);
      await g(['config', 'user.name', 'T']);
      await g(['config', 'commit.gpgsign', 'false']);
      await write('f.txt', 'a\nb\nc\n');
      await g(['add', '.']);
      await g(['commit', '-qm', 'base']);
      await g(['checkout', '-qb', 'topic']);
      await write('f.txt', 'a\nTOPIC\nc\n');
      await g(['commit', '-qam', 'topic']);
      await g(['checkout', '-qb', 'side', 'main']);
      await write('new.txt', 'x\n');
      await g(['add', '.']);
      await g(['commit', '-qm', 'side']);
      await g(['checkout', '-q', 'main']);
      await write('f.txt', 'a\nMAIN\nc\n');
      await g(['commit', '-qam', 'main']);
      await g(['checkout', '-q', '--orphan', 'lone']);
      await g(['rm', '-rfq', '.']);
      await write('z.txt', 'z\n');
      await g(['add', '.']);
      await g(['commit', '-qm', 'lone']);
      await g(['checkout', '-q', 'main']);
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    test('predicts each pair, leaving the working tree alone', () async {
      final status = await g(['status', '--porcelain']);
      final result = await reader().predictMerges([
        (ours: 'main', theirs: 'topic'),
        (ours: 'main', theirs: 'side'),
      ]);

      expect(result[0]!.conflicts, ['f.txt']);
      expect(result[1]!.clean, isTrue);
      expect(await g(['status', '--porcelain']), status);
      expect(await g(['rev-parse', '--abbrev-ref', 'HEAD']), 'main');
    });

    test('an unrelated branch is unknown and the rest still answer', () async {
      final result = await reader().predictMerges([
        (ours: 'main', theirs: 'topic'),
        (ours: 'main', theirs: 'lone'),
        (ours: 'main', theirs: 'side'),
      ]);

      expect(result[0]!.conflicts, ['f.txt']);
      expect(result[1], isNull);
      expect(result[2]!.clean, isTrue);
    });

    test('nothing to predict asks git nothing', () async {
      expect(await reader().predictMerges(const []), isEmpty);
    });

    test('a revision with a line break cannot slip in another pair', () async {
      // Each pair is one stdin line; a newline inside one would add a line
      // and shift every answer after it onto the wrong branch.
      final result = await reader().predictMerges([
        (ours: 'main', theirs: 'side\nmain topic'),
        (ours: 'main', theirs: 'side'),
      ]);
      expect(result[0], isNull);
      expect(result[1]!.clean, isTrue);
    });

    test('a revision that looks like an option is not passed to git', () async {
      final result = await reader().predictMerges([
        (ours: 'main', theirs: '--help'),
      ]);
      expect(result.single, isNull);
    });
  });
}

/// Answers every git command with [answer].
class _Scripted implements GitService {
  final Function answer;
  _Scripted(this.answer);

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async => answer is GitResult Function(List<String>, {Duration? timeout})
      ? (answer as dynamic)(args, timeout: timeout) as GitResult
      : (answer as dynamic)(args) as GitResult;

  @override
  Future<bool> isRepository(String path) async => true;

  @override
  Future<String> version() async => 'git version 2.50.0';
}
