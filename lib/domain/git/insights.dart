import 'dart:isolate';

import 'git_service.dart';

/// Per-commit header for the insights log: sha, author name, author email
/// and author time, unit-separated. Name and email are the mailmapped ones, so
/// one person committing under two addresses is counted once.
const kInsightFormat = '%x1e%H%x1f%aN%x1f%aE%x1f%at';

/// Lines one commit changed in one file. A binary file is touched with no
/// lines counted.
class InsightFile {
  final String path;
  final int added;
  final int deleted;
  const InsightFile({
    required this.path,
    required this.added,
    required this.deleted,
  });
}

/// One non-merge commit as the insights see it.
class InsightCommit {
  final String name;
  final String email;
  final DateTime time;
  final List<InsightFile> files;
  const InsightCommit({
    required this.name,
    required this.email,
    required this.time,
    required this.files,
  });
}

/// Parses `git log -z --numstat --format=<kInsightFormat>`. Each record is
/// the header, a NUL, then (when the commit changed files) a newline and one
/// NUL-terminated `added<TAB>deleted<TAB>path` entry per file. A record that
/// does not read as one is skipped.
List<InsightCommit> parseInsightLog(String raw) {
  final out = <InsightCommit>[];
  // A record starts the output or follows the NUL that ends the one before.
  // Splitting on the bare marker would also cut a path that contains it.
  final body = raw.startsWith('\x1e') ? raw.substring(1) : raw;
  for (final piece in body.split('\x00\x1e')) {
    // The split took the previous record's closing NUL; put it back.
    final record = '$piece\x00';
    final headerEnd = record.indexOf('\x00');
    if (headerEnd < 0) continue;
    final header = record.substring(0, headerEnd).split('\x1f');
    if (header.length != 4) continue;
    final secs = int.tryParse(header[3]);
    // Past what a DateTime holds: a corrupt or forged date, not worth failing
    // the whole history over.
    if (secs == null || secs.abs() > _maxEpochSeconds) continue;
    var rest = record.substring(headerEnd + 1);
    if (rest.startsWith('\n')) rest = rest.substring(1);
    final files = <InsightFile>[];
    for (final entry in rest.split('\x00')) {
      final a = entry.indexOf('\t');
      if (a < 0) continue;
      final d = entry.indexOf('\t', a + 1);
      if (d < 0) continue;
      files.add(
        InsightFile(
          path: entry.substring(d + 1),
          added: int.tryParse(entry.substring(0, a)) ?? 0,
          deleted: int.tryParse(entry.substring(a + 1, d)) ?? 0,
        ),
      );
    }
    out.add(
      InsightCommit(
        name: header[1],
        email: header[2],
        time: DateTime.fromMillisecondsSinceEpoch(secs * 1000),
        files: files,
      ),
    );
  }
  return out;
}

/// How far back the activity chart reaches; older commits share its first
/// bar.
const _drawnYears = 100;

/// The largest magnitude, in seconds, a [DateTime] can stand for.
const _maxEpochSeconds = 8640000000000;

/// The history the insights were read from: newest first, pinned to [head].
class InsightLog {
  final String? head;
  final List<InsightCommit> commits;

  /// More commits exist past [commits]; the oldest history is left out.
  final bool truncated;

  const InsightLog({
    required this.head,
    required this.commits,
    required this.truncated,
  });

  static const empty = InsightLog(head: null, commits: [], truncated: false);
}

/// Reads the history the insights are drawn from.
class InsightsReader {
  final GitService git;
  final String repoPath;
  const InsightsReader(this.git, this.repoPath);

  /// Walking a long history with per-file stats takes a while; git's default
  /// budget would kill it on a large repository.
  static const _timeout = Duration(minutes: 3);

  /// How many commits are read at most, newest first.
  static const defaultLimit = 20000;

  /// The commit HEAD points at, or null when there is none yet.
  Future<String?> head() async {
    final r = await git.run([
      'rev-parse',
      '--verify',
      '--quiet',
      'HEAD^{commit}',
    ], repoPath: repoPath);
    if (!r.ok) return null;
    final sha = r.out;
    return sha.isEmpty ? null : sha;
  }

  /// Every non-merge commit reachable from [head], up to [limit] of them.
  /// Merges are left out: their changes were already counted in the commits
  /// they bring in. Parsing runs off the calling isolate.
  Future<InsightLog> load(
    String head, {
    int limit = defaultLimit,
    GitCancel? cancel,
  }) async {
    final r = await git.run(
      [
        'log',
        '-z',
        '--no-merges',
        '--no-renames',
        // A configured log.showSignature would mix verifier output into the
        // stream.
        '--no-show-signature',
        '--no-color',
        '--numstat',
        '--format=$kInsightFormat',
        '--max-count=${limit + 1}',
        '--end-of-options',
        head,
      ],
      repoPath: repoPath,
      timeout: _timeout,
      cancel: cancel,
    );
    if (!r.ok) throw GitException('git log for insights failed', r);
    final raw = r.stdout;
    final commits = await Isolate.run(() => parseInsightLog(raw));
    // Counted on git's records, not the parsed ones: a record the parser
    // skips was still one of the commits git was asked for.
    final truncated = _recordCount(raw) > limit;
    return InsightLog(
      head: head,
      commits: commits.length > limit ? commits.sublist(0, limit) : commits,
      truncated: truncated,
    );
  }
}

/// Records in raw insights-log output: one at the start, then one after each
/// NUL that a record marker follows. A path cannot hold a NUL, so this does
/// not miscount.
int _recordCount(String raw) {
  if (raw.isEmpty) return 0;
  var n = raw.startsWith('\x1e') ? 1 : 0;
  for (
    var i = raw.indexOf('\x00\x1e');
    i >= 0;
    i = raw.indexOf('\x00\x1e', i + 2)
  ) {
    n++;
  }
  return n;
}

/// How far back the insights look.
enum InsightPeriod {
  all(null),
  year(365),
  quarter(90),
  month(30);

  final int? days;
  const InsightPeriod(this.days);

  /// The earliest moment counted, as whole days back from the start of the
  /// day [now] falls on; null for all of history.
  DateTime? since(DateTime now) {
    final d = days;
    if (d == null) return null;
    // A year back is the same date last year, not 365 days, so the cutoff
    // does not drift by a day across a leap day.
    if (this == InsightPeriod.year) {
      return DateTime(now.year - 1, now.month, now.day);
    }
    return DateTime(now.year, now.month, now.day - d);
  }
}

/// How wide each bar of the activity chart is.
enum ActivityStep { week, month, year }

/// Commits in the week or month starting at [start].
class ActivityBucket {
  final DateTime start;
  final int commits;
  const ActivityBucket(this.start, this.commits);
}

/// One person's share of the history, keyed by [key] — the lowercased email,
/// or the name when there is no email.
class ContributorStat {
  final String key;
  final String name;
  final String email;
  final int commits;
  final int added;
  final int deleted;
  final DateTime first;
  final DateTime last;
  const ContributorStat({
    required this.key,
    required this.name,
    required this.email,
    required this.commits,
    required this.added,
    required this.deleted,
    required this.first,
    required this.last,
  });
}

/// How often one file changed.
class FileStat {
  final String path;
  final int commits;
  final int added;
  final int deleted;
  const FileStat({
    required this.path,
    required this.commits,
    required this.added,
    required this.deleted,
  });
}

/// What the insights panel shows for one period and, optionally, one author.
class InsightSummary {
  final int commits;
  final int added;
  final int deleted;
  final int filesTouched;
  final DateTime? first;
  final DateTime? last;

  /// Everyone who committed in the period, busiest first — kept whole when an
  /// author is picked, so another one can be picked from it.
  final List<ContributorStat> contributors;

  /// The most-changed files, busiest first.
  final List<FileStat> files;
  final List<ActivityBucket> activity;
  final ActivityStep step;

  const InsightSummary({
    required this.commits,
    required this.added,
    required this.deleted,
    required this.filesTouched,
    required this.first,
    required this.last,
    required this.contributors,
    required this.files,
    required this.activity,
    required this.step,
  });
}

String contributorKey(InsightCommit c) =>
    c.email.isEmpty ? c.name : c.email.toLowerCase();

class _Person {
  final String name;
  final String email;
  int commits = 0;
  int added = 0;
  int deleted = 0;
  DateTime first;
  DateTime last;
  _Person(this.name, this.email, DateTime at) : first = at, last = at;
}

class _File {
  int commits = 0;
  int added = 0;
  int deleted = 0;
}

/// Monday of the week [t] falls in, at midnight.
DateTime _weekStart(DateTime t) =>
    DateTime(t.year, t.month, t.day - (t.weekday - DateTime.monday));

/// Folds [commits] (newest first) into what the panel shows. [since] drops
/// older commits; [author] — a [ContributorStat.key] — narrows everything
/// but the contributor list. The activity runs from [since], or the oldest
/// commit, up to [now], with empty weeks or months kept so quiet stretches
/// show; spans past a year are drawn by month, past twenty years by year.
/// Commits dated after [now] are drawn in the current bar.
InsightSummary summarizeInsights(
  List<InsightCommit> commits, {
  DateTime? since,
  String? author,
  required DateTime now,
  int topFiles = 50,
}) {
  final people = <String, _Person>{};
  final files = <String, _File>{};
  final times = <DateTime>[];
  var added = 0;
  var deleted = 0;
  DateTime? first;
  DateTime? last;

  for (final c in commits) {
    if (since != null && c.time.isBefore(since)) continue;
    final key = contributorKey(c);
    var lines = (0, 0);
    for (final f in c.files) {
      lines = (lines.$1 + f.added, lines.$2 + f.deleted);
    }
    final p = people.putIfAbsent(key, () => _Person(c.name, c.email, c.time));
    p.commits++;
    p.added += lines.$1;
    p.deleted += lines.$2;
    if (c.time.isBefore(p.first)) p.first = c.time;
    if (c.time.isAfter(p.last)) p.last = c.time;

    if (author != null && key != author) continue;
    times.add(c.time);
    added += lines.$1;
    deleted += lines.$2;
    if (first == null || c.time.isBefore(first)) first = c.time;
    if (last == null || c.time.isAfter(last)) last = c.time;
    for (final f in c.files) {
      final s = files.putIfAbsent(f.path, _File.new);
      s.commits++;
      s.added += f.added;
      s.deleted += f.deleted;
    }
  }

  final contributors =
      [
        for (final e in people.entries)
          ContributorStat(
            key: e.key,
            name: e.value.name,
            email: e.value.email,
            commits: e.value.commits,
            added: e.value.added,
            deleted: e.value.deleted,
            first: e.value.first,
            last: e.value.last,
          ),
      ]..sort((a, b) {
        final byCommits = b.commits.compareTo(a.commits);
        if (byCommits != 0) return byCommits;
        final byLines = (b.added + b.deleted).compareTo(a.added + a.deleted);
        if (byLines != 0) return byLines;
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });

  final fileStats =
      [
        for (final e in files.entries)
          FileStat(
            path: e.key,
            commits: e.value.commits,
            added: e.value.added,
            deleted: e.value.deleted,
          ),
      ]..sort((a, b) {
        final byCommits = b.commits.compareTo(a.commits);
        if (byCommits != 0) return byCommits;
        final byLines = (b.added + b.deleted).compareTo(a.added + a.deleted);
        if (byLines != 0) return byLines;
        return a.path.compareTo(b.path);
      });

  final start = since ?? first;
  // The chart runs up to [now] and back at most [_drawnYears]: a commit dated
  // past either end (a skewed clock, a forged date) lands in the end bar, so
  // no date can stretch the chart to thousands of bars.
  final floorStart = DateTime(now.year - _drawnYears);
  final from = start == null || start.isAfter(floorStart) ? start : floorStart;
  final span = from == null ? 0 : now.difference(from).inDays;
  final step = span > 366 * 20
      ? ActivityStep.year
      : span > 366
      ? ActivityStep.month
      : ActivityStep.week;
  final activity = from == null || times.isEmpty
      ? const <ActivityBucket>[]
      : _buckets(times, from, now, step);

  return InsightSummary(
    commits: times.length,
    added: added,
    deleted: deleted,
    filesTouched: files.length,
    first: first,
    last: last,
    contributors: contributors,
    files: fileStats.length > topFiles
        ? fileStats.sublist(0, topFiles)
        : fileStats,
    activity: activity,
    step: step,
  );
}

List<ActivityBucket> _buckets(
  List<DateTime> times,
  DateTime from,
  DateTime to,
  ActivityStep step,
) {
  DateTime floor(DateTime t) => switch (step) {
    ActivityStep.week => _weekStart(t),
    ActivityStep.month => DateTime(t.year, t.month),
    ActivityStep.year => DateTime(t.year),
  };
  DateTime next(DateTime t) => switch (step) {
    // Calendar arithmetic, not a Duration, so a DST change cannot shift the
    // boundary off midnight.
    ActivityStep.week => DateTime(t.year, t.month, t.day + 7),
    ActivityStep.month => DateTime(t.year, t.month + 1),
    ActivityStep.year => DateTime(t.year + 1),
  };
  final counts = <DateTime, int>{};
  for (final t in times) {
    final k = floor(t.isAfter(to) ? to : (t.isBefore(from) ? from : t));
    counts[k] = (counts[k] ?? 0) + 1;
  }
  final end = floor(to.isBefore(from) ? from : to);
  return [
    for (var b = floor(from); !b.isAfter(end); b = next(b))
      ActivityBucket(b, counts[b] ?? 0),
  ];
}
