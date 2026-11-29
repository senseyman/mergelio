import 'models.dart';

/// Puts [entries] in reading order: oldest first, entries with no time last
/// in the order given. With a [cutoff], keeps only entries up to and
/// including it and marks the result truncated; entries with no time are
/// dropped then, since where they belong is unknown, and so are thread
/// replies written after the cutoff. With [truncated] and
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
    bool shown(DateTime? at) => at != null && !at.isAfter(cutoff);
    sorted = [
      for (final e in sorted)
        if (shown(e.at))
          // A thread is placed by its opening comment, but its replies run
          // on; one written after the cutoff is past the point the
          // conversation claims to be complete up to.
          switch (e) {
            ConversationThread(:final comments) => e.copyWith(
              comments: [
                for (final c in comments)
                  if (shown(c.createdAt)) c,
              ],
            ),
            _ => e,
          },
    ];
  }
  return Conversation(
    entries: sorted,
    verdicts: verdicts,
    truncated: truncated || cutoff != null,
    shownUntil: cutoff,
  );
}

/// How many comments [conversation] holds: a thread counts each of its
/// comments, so a reply is counted like any other comment.
int conversationCommentCount(Conversation conversation) {
  var n = 0;
  for (final e in conversation.entries) {
    n += switch (e) {
      ConversationThread(:final comments) => comments.length,
      _ => 1,
    };
  }
  return n;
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
