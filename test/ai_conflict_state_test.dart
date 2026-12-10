import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/conflict.dart';
import 'package:mergelio/state/ai_conflict.dart';
import 'package:mergelio/state/merge_session.dart';

import 'support/hermetic_git.dart';

void main() {
  late Directory dir;
  const git = HermeticGit();

  Future<void> g(List<String> args) async {
    await git.run(args, repoPath: dir.path);
  }

  Future<void> write(String f, String c) =>
      File('${dir.path}/$f').writeAsString(c);

  Future<ConflictFile> conflicted(String f) async => ConflictFile(
    path: f,
    parts: parseConflicts(await File('${dir.path}/$f').readAsString()),
  );

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('mergelio_ai_conflict_');
    await g(['init', '-q', '-b', 'main']);
    await g(['config', 'user.email', 't@example.com']);
    await g(['config', 'user.name', 'Tester']);
    await write('calc.py', 'a\nb\nx = 0\nc\nd\ne\nf\ng\nh\ni\ny = 0\nj\n');
    await g(['add', '.']);
    await g(['commit', '-q', '-m', 'base']);
    await g(['checkout', '-q', '-b', 'topic']);
    await write('calc.py', 'a\nb\nx = 2\nc\nd\ne\nf\ng\nh\ni\ny = 2\nj\n');
    await g(['commit', '-q', '-am', 'Use two everywhere']);
    await g(['checkout', '-q', 'main']);
    await write('calc.py', 'a\nb\nx = 1\nc\nd\ne\nf\ng\nh\ni\ny = 1\nj\n');
    await g(['commit', '-q', '-am', 'Use one everywhere']);
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  test('a merge conflict gets each base and both intents', () async {
    await g(['merge', 'topic']);
    final before = await File('${dir.path}/calc.py').readAsString();
    final f = await conflicted('calc.py');
    expect(f.hunkIndices, hasLength(2));

    final src = await conflictAiSource(git, dir.path, f);
    expect(src.bases[f.hunkIndices[0]], ['x = 0']);
    expect(src.bases[f.hunkIndices[1]], ['y = 0']);
    expect(src.oursIntent, 'Use one everywhere');
    expect(src.theirsIntent, 'Use two everywhere');
    // The working file is never touched.
    expect(await File('${dir.path}/calc.py').readAsString(), before);
  });

  test('a file the user already partly edited gets no bases', () async {
    await g(['merge', 'topic']);
    // One conflict resolved by hand: the file now has one hunk, git's
    // version still has two, so nothing can be matched up.
    final text = await File('${dir.path}/calc.py').readAsString();
    final first = text.indexOf('<<<<<<<');
    final end = text.indexOf('>>>>>>>', first);
    final eol = text.indexOf('\n', end);
    await write(
      'calc.py',
      '${text.substring(0, first)}x = 3\n${text.substring(eol + 1)}',
    );
    final f = await conflicted('calc.py');
    final src = await conflictAiSource(git, dir.path, f);
    expect(f.hunkIndices, hasLength(1));
    expect(src.bases[f.hunkIndices.single], isNull);
  });

  test('a cherry-pick names the picked commit as theirs', () async {
    final sha = (await git.run(['rev-parse', 'topic'], repoPath: dir.path)).out;
    await g(['cherry-pick', sha]);
    final f = await conflicted('calc.py');
    final src = await conflictAiSource(git, dir.path, f);
    expect(src.theirsIntent, 'Use two everywhere');
  });

  test('input for one conflict carries its sides, base and context', () async {
    await g(['merge', 'topic']);
    final f = await conflicted('calc.py');
    final src = await conflictAiSource(git, dir.path, f);
    final input = conflictAiInput(
      f,
      f.hunkIndices[1],
      src,
      oursLabel: 'main',
      theirsLabel: 'topic',
    );
    expect(input.ours, ['y = 1']);
    expect(input.theirs, ['y = 2']);
    expect(input.base, ['y = 0']);
    expect(input.before.last, 'i');
    expect(input.after.first, 'j');
    expect(input.theirsLabel, 'topic');
  });
}
