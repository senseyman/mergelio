import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/concurrency.dart';
import 'package:mergelio/domain/git/blame.dart';
import 'package:mergelio/domain/git/diff.dart';
import 'package:mergelio/domain/git/git_reader.dart';
import 'package:mergelio/domain/git/git_service.dart';
import 'package:mergelio/domain/git/lane_layout.dart';
import 'package:mergelio/domain/git/line_history.dart';
import 'package:mergelio/domain/git/models.dart';

const _fs = '\x1f';

/// A linear history of [n] commits in the graph walk's `-z` format, newest
/// first, each with a long subject so the output passes the size threshold
/// with few records.
String _log(int n, {int from = 0}) => [
  for (var i = from; i < from + n; i++)
    [
      'c$i'.padRight(40, '0'),
      if (i < from + n - 1 || from + n < 4000)
        'c${i + 1}'.padRight(40, '0')
      else
        '',
      'Author $i',
      'a$i@example.com',
      '2026-07-0${1 + i % 9}T10:00:00+02:00',
      i == 0 ? 'HEAD -> refs/heads/main' : '',
      'Subject $i ${'x' * 200}',
    ].join(_fs),
].join('\x00');

/// Answers every `git log` with [log] and anything else with nothing. Holds a
/// port, which no isolate message may carry: work that captured this service
/// on its way to a background isolate fails instead of passing by luck.
class _ScriptedGit implements GitService {
  final String log;
  final RawReceivePort _port = RawReceivePort();

  _ScriptedGit(this.log);

  void close() => _port.close();

  @override
  Future<GitResult> run(
    List<String> args, {
    String? repoPath,
    Duration? timeout,
    Map<String, String>? environment,
    GitCancel? cancel,
    String? stdin,
  }) async {
    if (args.first == 'log') return GitResult(0, log, '');
    return const GitResult(0, '', '');
  }

  @override
  Future<bool> isRepository(String path) async => true;

  @override
  Future<String> version() async => 'git version 2.50.0';
}

void main() {
  group('a page of history', () {
    test('comes back laid out when given a layout to continue', () async {
      final git = _ScriptedGit(_log(30));
      addTearDown(git.close);
      final r = GitReader(git, '/r');

      final raw = await r.commitPage(maxCount: 30);
      final laid = await r.commitPage(maxCount: 30, layout: LaneLayout());

      expect(laid.commits, assignLanes(raw.commits));
      expect(laid.layout, isNotNull);
      expect(raw.layout, isNull, reason: 'no layout asked for, none done');
      expect(laid.branchColors, branchLaneColors(laid.commits));
      expect(raw.branchColors, isNull);
    });

    test('leaves the layout it was given as it was', () async {
      final git = _ScriptedGit(_log(30));
      addTearDown(git.close);
      final layout = LaneLayout();

      final page = await GitReader(git, '/r').commitPage(layout: layout);

      expect(layout.frontier, isEmpty, reason: 'a cached layout moved');
      expect(page.layout!.frontier, isNotEmpty);
    });

    test('a large one is parsed and laid out off the UI isolate', () async {
      final big = _log(2000);
      expect(big.length, greaterThan(offThreadLogChars));
      final git = _ScriptedGit(big);
      addTearDown(git.close);
      final r = GitReader(git, '/r');
      final before = offThreadRuns;

      final page = await r.commitPage(maxCount: 2000, layout: LaneLayout());

      expect(offThreadRuns, before + 1);
      expect(page.commits, hasLength(2000));
      expect(page.truncated, isTrue);
      expect(page.commits.first.refs.map((g) => g.name), contains('main'));
      expect(page.commits.last.lane, 0);
    });

    test('a small one stays on this isolate', () async {
      final git = _ScriptedGit(_log(30));
      addTearDown(git.close);
      final before = offThreadRuns;

      await GitReader(git, '/r').commitPage(layout: LaneLayout());

      expect(offThreadRuns, before);
    });

    test('a large continuation is laid out off the UI isolate too', () async {
      final git = _ScriptedGit(_log(2000, from: 2000));
      addTearDown(git.close);
      final r = GitReader(git, '/r');
      final first = LaneLayout()
        ..add([
          Commit(
            sha: 'c1999'.padRight(40, '0'),
            message: 'm',
            author: 'a',
            authorEmail: 'e',
            date: DateTime(2026),
            parents: ['c2000'.padRight(40, '0')],
          ),
        ]);
      final before = offThreadRuns;

      final page = await r.commitPageAfter(
        frontier: first.frontier,
        loaded: {'c1999'.padRight(40, '0')},
        stashShas: const [],
        hidden: const {},
        maxCount: 2000,
        layout: first,
      );

      expect(offThreadRuns, before + 1);
      expect(page!.commits, hasLength(2000));
      expect(page.commits.first.lane, 0, reason: 'continued the open lane');
      expect(first.frontier, {'c2000'.padRight(40, '0')});
    });
  });

  group('a large real history', () {
    // Merges, tags, a stash with its snapshots and non-ASCII text, all on a
    // page past the threshold: what comes back across the isolate must be
    // exactly what laying the plain page out here would give.
    late Directory repo;
    late GitReader r;
    const svc = SystemGitService();

    const n = 900;

    setUpAll(() async {
      repo = await Directory.systemTemp.createTemp('mergelio_big_');
      await svc.run(['init', '-q'], repoPath: repo.path);
      final rnd = Random(7);
      final script = StringBuffer();
      // Six branches growing side by side, merging into one another now and
      // then, so every commit stays reachable and lanes run in parallel.
      final last = <int, int>{};
      for (var i = 1; i <= n; i++) {
        final b = rnd.nextInt(6);
        final msg = 'Тема $i — ${'s' * 150}';
        script
          ..write('commit refs/heads/b$b\nmark :$i\n')
          ..write('committer Ада <a@e> ${1700000000 + i} +0200\n')
          ..write('data ${utf8.encode(msg).length}\n$msg\n');
        final from = last[b] ?? (i > 1 ? i - 1 : null);
        if (from != null) script.write('from :$from\n');
        final others = [
          for (final e in last.entries)
            if (e.key != b) e.value,
        ];
        if (others.isNotEmpty && rnd.nextInt(5) == 0) {
          script.write('merge :${others[rnd.nextInt(others.length)]}\n');
        }
        script.write(
          'M 644 inline f${i % 40}.txt\ndata ${'$i'.length}\n$i\n\n',
        );
        last[b] = i;
        if (rnd.nextInt(30) == 0) {
          script.write('reset refs/tags/t$i\nfrom :$i\n\n');
        }
      }
      // A stash: a commit on a branch tip with an index and an untracked
      // snapshot as its second and third parents.
      script
        ..write('commit refs/mergelio-test/idx\nmark :${n + 1}\n')
        ..write('committer A <a@e> 1700009000 +0000\ndata 3\nidx\n')
        ..write('from :$n\n\n')
        ..write('commit refs/mergelio-test/untracked\nmark :${n + 2}\n')
        ..write('committer A <a@e> 1700009000 +0000\ndata 2\nun\n')
        ..write('deleteall\n\n')
        ..write('commit refs/mergelio-test/stash\nmark :${n + 3}\n')
        ..write('committer A <a@e> 1700009001 +0000\ndata 9\nWIP stash\n')
        ..write('from :$n\nmerge :${n + 1}\nmerge :${n + 2}\n\n');
      final imported = await svc.run(
        ['fast-import', '--quiet'],
        repoPath: repo.path,
        stdin: script.toString(),
      );
      expect(imported.ok, isTrue, reason: imported.err);
      final stash = await svc.run([
        'rev-parse',
        'refs/mergelio-test/stash',
      ], repoPath: repo.path);
      await svc.run([
        'stash',
        'store',
        '-m',
        'wip',
        stash.out,
      ], repoPath: repo.path);
      for (final ref in ['idx', 'untracked', 'stash']) {
        await svc.run([
          'update-ref',
          '-d',
          'refs/mergelio-test/$ref',
        ], repoPath: repo.path);
      }
      r = GitReader(svc, repo.path);
    });

    tearDownAll(() => repo.delete(recursive: true));

    test('a laid-out page matches laying the plain page out here', () async {
      final raw = await r.commitPage();
      expect(raw.commits.length, greaterThan(n));
      expect(raw.hidden, hasLength(2), reason: 'the stash snapshots');
      expect(raw.commits.where((c) => c.merge), isNotEmpty);
      final before = offThreadRuns;

      final laid = await r.commitPage(layout: LaneLayout());

      expect(offThreadRuns, before + 1);
      final here = LaneLayout();
      expect(laid.commits, here.add(raw.commits, hidden: raw.hidden));
      expect(laid.layout!.frontier, here.frontier);
      expect(laid.branchColors, branchLaneColors(laid.commits));
    });

    test('a laid-out continuation matches continuing here', () async {
      final first = await r.commitPage(maxCount: 100, layout: LaneLayout());
      final loaded = {for (final c in first.commits) c.sha};
      final stashes = [for (final s in await r.stashes()) s.sha];
      final raw = await r.commitPageAfter(
        frontier: first.layout!.frontier,
        loaded: loaded,
        stashShas: stashes,
        hidden: first.hidden,
      );
      final before = offThreadRuns;

      final laid = await r.commitPageAfter(
        loaded: loaded,
        stashShas: stashes,
        hidden: first.hidden,
        layout: first.layout,
      );

      expect(offThreadRuns, before + 1);
      final here = first.layout!.copy();
      expect(laid!.commits, here.add(raw!.commits, hidden: first.hidden));
      expect(laid.layout!.frontier, here.frontier);
    });

    test('a frontier that is not the layout\'s is refused', () async {
      final first = await r.commitPage(maxCount: 100, layout: LaneLayout());
      expect(
        () => r.commitPageAfter(
          frontier: const {'0123456789abcdef0123456789abcdef01234567'},
          loaded: {for (final c in first.commits) c.sha},
          stashShas: const [],
          hidden: first.hidden,
          layout: first.layout,
        ),
        throwsA(isA<AssertionError>()),
      );
    });
  });

  group('a diff', () {
    String bigDiff(int files) => [
      for (var i = 0; i < files; i++) ...[
        'diff --git a/f$i.txt b/f$i.txt',
        'index 1111111..2222222 100644',
        '--- a/f$i.txt',
        '+++ b/f$i.txt',
        '@@ -1,2 +1,2 @@',
        ' context ${'y' * 120}',
        '-old ${'y' * 120}',
        '+new ${'y' * 120}',
      ],
    ].join('\n');

    test('a large one is parsed off the UI isolate', () async {
      final raw = bigDiff(1000);
      expect(raw.length, greaterThan(offThreadDiffChars));
      final before = offThreadRuns;

      final files = await parseUnifiedDiffOffThread(raw);

      expect(offThreadRuns, before + 1);
      expect(files, hasLength(1000));
      expect(files.last.path, 'f999.txt');
      expect(files.last.hunks.single.lines, hasLength(3));
    });

    test('a small one stays on this isolate', () async {
      final before = offThreadRuns;
      final files = await parseUnifiedDiffOffThread(bigDiff(2));
      expect(offThreadRuns, before);
      expect(files, hasLength(2));
    });
  });

  group('line history', () {
    test('a large one is parsed off the UI isolate', () async {
      final rec = StringBuffer();
      for (var i = 0; i < 400; i++) {
        rec
          ..write('\x00')
          ..write(
            [
              'c$i'.padRight(40, '0'),
              '',
              'A',
              'a@e',
              '2026-07-01T10:00:00+00:00',
              '',
              'Subject $i',
              '',
            ].join(_fs),
          )
          ..write(
            '\ndiff --git a/f b/f\n--- a/f\n+++ b/f\n@@ -1 +1 @@\n'
            '-${'o' * 400}\n+${'n' * 400}\n',
          );
      }
      final raw = rec.toString();
      expect(raw.length, greaterThan(offThreadDiffChars));
      final before = offThreadRuns;

      final entries = await parseLineHistoryOffThread(raw);

      expect(offThreadRuns, before + 1);
      expect(entries, hasLength(400));
      expect(entries.first.commit.message, 'Subject 0');
    });
  });

  group('blame', () {
    String porcelain(int lines) => [
      for (var i = 0; i < lines; i++) ...[
        '${'b' * 40} ${i + 1} ${i + 1} 1',
        'author Author $i',
        'author-mail <a@e>',
        'summary s',
        'filename f.txt',
        '\tline $i ${'z' * 80}',
      ],
    ].join('\n');

    test('a large one is parsed off the UI isolate', () async {
      final raw = porcelain(2000);
      expect(raw.length, greaterThan(offThreadDiffChars));
      final before = offThreadRuns;

      final lines = await parseBlameOffThread(raw);

      expect(offThreadRuns, before + 1);
      expect(lines, hasLength(2000));
      expect(lines.last.author, 'Author 1999');
    });

    test('a small one stays on this isolate', () async {
      final before = offThreadRuns;
      final lines = await parseBlameOffThread(porcelain(3));
      expect(offThreadRuns, before);
      expect(lines, hasLength(3));
    });
  });
}
