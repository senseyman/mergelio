import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/git/insights.dart';

/// One commit as `git log -z --numstat --format=<kInsightFormat>` prints it.
String _record(
  String sha,
  String name,
  String email,
  DateTime at,
  List<String> numstat,
) {
  final secs = at.millisecondsSinceEpoch ~/ 1000;
  final files = numstat.map((l) => '$l\x00').join();
  return '\x1e$sha\x1f$name\x1f$email\x1f$secs\x00'
      '${files.isEmpty ? '' : '\n$files'}';
}

InsightCommit _c(
  String email,
  DateTime at, {
  String? name,
  List<InsightFile> files = const [],
}) => InsightCommit(
  name: name ?? email.split('@').first,
  email: email,
  time: at,
  files: files,
);

InsightFile _f(String path, [int added = 1, int deleted = 0]) =>
    InsightFile(path: path, added: added, deleted: deleted);

void main() {
  group('parseInsightLog', () {
    test('reads author, time and every numstat line', () {
      final at = DateTime(2026, 3, 4, 12);
      final raw =
          _record('a' * 40, 'Ann Lee', 'ann@x.io', at, [
            '3\t1\tlib/a.dart',
            '0\t7\tREADME.md',
          ]) +
          _record('b' * 40, 'Bo', 'bo@x.io', at, ['1\t0\tb.txt']);

      final commits = parseInsightLog(raw);

      expect(commits, hasLength(2));
      expect(commits[0].name, 'Ann Lee');
      expect(commits[0].email, 'ann@x.io');
      expect(commits[0].time, at);
      expect(commits[0].files.map((f) => (f.path, f.added, f.deleted)), [
        ('lib/a.dart', 3, 1),
        ('README.md', 0, 7),
      ]);
      expect(commits[1].files.single.path, 'b.txt');
    });

    test('a binary file counts as touched with no lines', () {
      final raw = _record('a' * 40, 'Ann', 'ann@x.io', DateTime(2026), [
        '-\t-\tlogo.png',
      ]);
      final file = parseInsightLog(raw).single.files.single;
      expect((file.path, file.added, file.deleted), ('logo.png', 0, 0));
    });

    test('keeps tabs and newlines inside a path', () {
      final raw = _record('a' * 40, 'Ann', 'ann@x.io', DateTime(2026), [
        '1\t2\tweird\tname\nhere.txt',
      ]);
      expect(
        parseInsightLog(raw).single.files.single.path,
        'weird\tname\nhere.txt',
      );
    });

    test('a commit that changed no file still counts', () {
      final raw =
          _record('a' * 40, 'Ann', 'ann@x.io', DateTime(2026), []) +
          _record('b' * 40, 'Bo', 'bo@x.io', DateTime(2026), ['1\t1\tx']);
      final commits = parseInsightLog(raw);
      expect(commits, hasLength(2));
      expect(commits[0].files, isEmpty);
      expect(commits[1].files.single.path, 'x');
    });

    test('a path holding the record separator keeps its commit', () {
      final raw =
          _record('a' * 40, 'Ann', 'ann@x.io', DateTime(2026), [
            '1\t0\todd\x1ename',
          ]) +
          _record('b' * 40, 'Bo', 'bo@x.io', DateTime(2026), ['1\t1\tx']);
      final commits = parseInsightLog(raw);
      expect(commits.map((c) => c.name), ['Ann', 'Bo']);
      expect(commits.first.files.single.path, 'odd\x1ename');
    });

    test('a timestamp past what a date can hold skips only its commit', () {
      final good = _record('b' * 40, 'Bo', 'bo@x.io', DateTime(2026), [
        '1\t1\tx',
      ]);
      final raw = '\x1e${'a' * 40}\x1fMal\x1fm@x.io\x1f99999999999999\x00$good';
      expect(parseInsightLog(raw).map((c) => c.name), ['Bo']);
    });

    test('empty output is no commits', () {
      expect(parseInsightLog(''), isEmpty);
      expect(parseInsightLog('\n'), isEmpty);
    });

    test('skips a record it cannot read instead of failing', () {
      final good = _record('b' * 40, 'Bo', 'bo@x.io', DateTime(2026), [
        '1\t1\tx',
      ]);
      final raw = '\x1egarbage\x00$good';
      expect(parseInsightLog(raw).single.name, 'Bo');
    });
  });

  group('summarizeInsights', () {
    final now = DateTime(2026, 6, 30, 12);

    test('totals commits, lines and distinct files', () {
      final s = summarizeInsights([
        _c('ann@x.io', DateTime(2026, 6, 1), files: [_f('a', 3, 1), _f('b')]),
        _c('bo@x.io', DateTime(2026, 5, 1), files: [_f('a', 2, 2)]),
      ], now: now);
      expect(s.commits, 2);
      expect(s.added, 6);
      expect(s.deleted, 3);
      expect(s.filesTouched, 2);
      expect(s.first, DateTime(2026, 5, 1));
      expect(s.last, DateTime(2026, 6, 1));
    });

    test('one contributor per email, case-insensitive, newest name wins', () {
      // Newest first, as git log lists them.
      final s = summarizeInsights([
        _c('Ann@X.io', DateTime(2026, 6, 2), name: 'Ann Lee'),
        _c('ann@x.io', DateTime(2026, 6, 1), name: 'ann'),
        _c('bo@x.io', DateTime(2026, 5, 1)),
      ], now: now);
      expect(s.contributors, hasLength(2));
      final ann = s.contributors.first;
      expect(ann.name, 'Ann Lee');
      expect(ann.commits, 2);
      expect(ann.first, DateTime(2026, 6, 1));
      expect(ann.last, DateTime(2026, 6, 2));
    });

    test('an author with no email is told apart by name', () {
      final s = summarizeInsights([
        _c('', DateTime(2026, 6, 2), name: 'Ann'),
        _c('', DateTime(2026, 6, 1), name: 'Bo'),
      ], now: now);
      expect(s.contributors.map((c) => c.name), unorderedEquals(['Ann', 'Bo']));
    });

    test('contributors rank by commits, then lines, then name', () {
      final s = summarizeInsights([
        _c('cy@x.io', DateTime(2026, 6, 3), files: [_f('a', 1)]),
        _c('bo@x.io', DateTime(2026, 6, 3), files: [_f('a', 9)]),
        _c('al@x.io', DateTime(2026, 6, 3), files: [_f('a', 1)]),
        _c('dee@x.io', DateTime(2026, 6, 2)),
        _c('dee@x.io', DateTime(2026, 6, 1)),
      ], now: now);
      expect(s.contributors.map((c) => c.key), [
        'dee@x.io',
        'bo@x.io',
        'al@x.io',
        'cy@x.io',
      ]);
    });

    test('files rank by commits touching them, then lines, capped', () {
      final s = summarizeInsights(
        [
          _c('a@x.io', DateTime(2026, 6, 3), files: [_f('hot'), _f('big', 50)]),
          _c('a@x.io', DateTime(2026, 6, 2), files: [_f('hot'), _f('cold')]),
        ],
        now: now,
        topFiles: 2,
      );
      expect(s.files.map((f) => (f.path, f.commits, f.added)), [
        ('hot', 2, 2),
        ('big', 1, 50),
      ]);
      expect(s.filesTouched, 3);
    });

    test('since drops older commits', () {
      final s = summarizeInsights(
        [
          _c('ann@x.io', DateTime(2026, 6, 20), files: [_f('new')]),
          _c('bo@x.io', DateTime(2025, 1, 1), files: [_f('old')]),
        ],
        since: DateTime(2026, 6, 1),
        now: now,
      );
      expect(s.commits, 1);
      expect(s.contributors.single.key, 'ann@x.io');
      expect(s.files.single.path, 'new');
    });

    test('author narrows files and activity but not the contributor list', () {
      final s = summarizeInsights(
        [
          _c('ann@x.io', DateTime(2026, 6, 20), files: [_f('mine')]),
          _c('bo@x.io', DateTime(2026, 6, 19), files: [_f('theirs')]),
        ],
        author: 'ann@x.io',
        now: now,
      );
      expect(s.commits, 1);
      expect(s.files.single.path, 'mine');
      expect(s.activity.fold<int>(0, (n, b) => n + b.commits), 1);
      // The list stays whole so another author can be picked from it.
      expect(s.contributors, hasLength(2));
    });

    test('weekly buckets from Monday, empty weeks kept, up to now', () {
      final s = summarizeInsights(
        [
          // Wednesday 2026-06-17 and Thursday 2026-06-04.
          _c('a@x.io', DateTime(2026, 6, 17, 10)),
          _c('a@x.io', DateTime(2026, 6, 4, 10)),
          _c('a@x.io', DateTime(2026, 6, 3, 10)),
        ],
        since: DateTime(2026, 6, 1),
        now: now,
      );
      expect(s.step, ActivityStep.week);
      expect(s.activity.map((b) => (b.start, b.commits)), [
        (DateTime(2026, 6, 1), 2),
        (DateTime(2026, 6, 8), 0),
        (DateTime(2026, 6, 15), 1),
        (DateTime(2026, 6, 22), 0),
        (DateTime(2026, 6, 29), 0),
      ]);
    });

    test('monthly buckets once the span passes a year', () {
      final s = summarizeInsights([
        _c('a@x.io', DateTime(2026, 6, 3)),
        _c('a@x.io', DateTime(2025, 3, 15)),
      ], now: now);
      expect(s.step, ActivityStep.month);
      expect(s.activity.first.start, DateTime(2025, 3));
      expect(s.activity.last.start, DateTime(2026, 6));
      expect(s.activity, hasLength(16));
      expect(s.activity.first.commits, 1);
      expect(s.activity.last.commits, 1);
    });

    test('a stray ancient date draws years, not thousands of months', () {
      final s = summarizeInsights([
        _c('a@x.io', DateTime(2026, 6, 3)),
        _c('a@x.io', DateTime(1970, 1, 1)),
      ], now: now);
      expect(s.step, ActivityStep.year);
      expect(s.activity.first.start, DateTime(1970));
      expect(s.activity.last.start, DateTime(2026));
      expect(s.activity, hasLength(57));
    });

    test('dates far from now fold into the end bars, never thousands', () {
      for (final odd in [
        DateTime(100000),
        DateTime(275000),
        DateTime(-200000),
      ]) {
        final s = summarizeInsights([
          _c('a@x.io', odd),
          _c('a@x.io', DateTime(2026, 6, 3)),
        ], now: now);
        expect(s.activity.length, lessThanOrEqualTo(101), reason: '$odd');
        expect(s.activity.fold<int>(0, (n, b) => n + b.commits), 2);
      }
    });

    test('a commit dated after now is drawn in the current bar', () {
      final s = summarizeInsights(
        [
          _c('a@x.io', DateTime(2030, 1, 1)),
          _c('a@x.io', DateTime(2026, 6, 3)),
        ],
        since: DateTime(2026, 6, 1),
        now: now,
      );
      expect(s.step, ActivityStep.week);
      expect(s.activity.last.start, DateTime(2026, 6, 29));
      expect(s.activity.last.commits, 1);
    });

    test(
      'a future-dated commit gets a bar without flooding a short window',
      () {
        final s = summarizeInsights(
          [
            _c('a@x.io', DateTime(2100, 1, 1)),
            _c('a@x.io', DateTime(2026, 6, 20)),
          ],
          since: DateTime(2026, 6, 1),
          now: now,
        );
        expect(s.activity.length, lessThanOrEqualTo(200));
        expect(s.activity.fold<int>(0, (n, b) => n + b.commits), 2);
      },
    );

    test('no commits gives an empty summary', () {
      final s = summarizeInsights(const [], now: now);
      expect(s.commits, 0);
      expect(s.contributors, isEmpty);
      expect(s.files, isEmpty);
      expect(s.activity, isEmpty);
      expect(s.first, isNull);
    });
  });

  group('InsightPeriod.since', () {
    final now = DateTime(2026, 6, 30, 15);
    test('all time has no cutoff', () {
      expect(InsightPeriod.all.since(now), isNull);
    });
    test('a year back is the same date last year, across a leap day', () {
      expect(
        InsightPeriod.year.since(DateTime(2028, 3, 1, 9)),
        DateTime(2027, 3, 1),
      );
    });

    test('windows count back whole days from the start of today', () {
      expect(InsightPeriod.month.since(now), DateTime(2026, 5, 31));
      expect(InsightPeriod.quarter.since(now), DateTime(2026, 4, 1));
      expect(InsightPeriod.year.since(now), DateTime(2025, 6, 30));
    });
  });
}
