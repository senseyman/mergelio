import 'models.dart';

/// Puts [entries] in reading order: oldest first, entries with no time last
/// in the order given. With a [cutoff], keeps only entries up to and
/// including it and marks the result truncated; entries with no time are
/// dropped then, since where they belong is unknown. With [truncated] and
/// no [cutoff], a list stopped early but gave no time to trim to, so every
/// entry is kept and the result is marked truncated with no date.
Conversation assembleConversation(
  List<ConversationEntry> entries, {
  List<ReviewerVerdict> verdicts = const [],
  DateTime? cutoff,
  bool truncated = false,
}) {
  final indexed = [for (var i = 0; i < entries.length; i++) (i, entries[i])];
  indexed.sort((a, b) {
    final x = a.$2.at;
    final y = b.$2.at;
    if (x == null && y == null) return a.$1.compareTo(b.$1);
    if (x == null) return 1;
    if (y == null) return -1;
    final c = x.compareTo(y);
    return c != 0 ? c : a.$1.compareTo(b.$1);
  });
  var sorted = [for (final e in indexed) e.$2];
  if (cutoff != null) {
    sorted = [
      for (final e in sorted)
        if (e.at != null && !e.at!.isAfter(cutoff)) e,
    ];
  }
  return Conversation(
    entries: sorted,
    verdicts: verdicts,
    truncated: truncated || cutoff != null,
    shownUntil: cutoff,
  );
}

/// Each reviewer's standing decision: their latest approving, requesting or
/// dismissing review, with dismissed ones removed. Plain comments never
/// change a decision. Sorted by login.
List<ReviewerVerdict> standingVerdicts(Iterable<ConversationReview> reviews) {
  final latest = <String, ConversationReview>{};
  for (final r in reviews) {
    if (r.verdict != ReviewVerdict.approved &&
        r.verdict != ReviewVerdict.changesRequested &&
        r.verdict != ReviewVerdict.dismissed) {
      continue;
    }
    final prev = latest[r.author.login];
    final a = prev?.submittedAt;
    final b = r.submittedAt;
    final newer = prev == null || a == null || (b != null && !b.isBefore(a));
    if (newer) latest[r.author.login] = r;
  }
  final logins = latest.keys.toList()..sort();
  return [
    for (final l in logins)
      if (latest[l]!.verdict != ReviewVerdict.dismissed)
        ReviewerVerdict(
          reviewer: latest[l]!.author,
          verdict: latest[l]!.verdict,
        ),
  ];
}

/// The latest time among [entries], ignoring those with none.
DateTime? latestTime(Iterable<ConversationEntry> entries) {
  DateTime? best;
  for (final e in entries) {
    final t = e.at;
    if (t != null && (best == null || t.isAfter(best))) best = t;
  }
  return best;
}
