import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/conversation.dart';
import 'package:mergelio/domain/forge/models.dart';

DateTime t(int n) => DateTime.utc(2026, 1, n);
ForgeUser u(String login) => ForgeUser(login: login);

ConversationEntry comment(String id, DateTime? at) => ConversationEntry.comment(
  ForgeComment(id: id, author: u('a'), createdAt: at),
);

ConversationReview review(String login, ReviewVerdict v, DateTime? at) =>
    ConversationEntry.review(
      id: '$login-$v-$at',
      author: u(login),
      submittedAt: at,
      verdict: v,
    ) as ConversationReview;

ConversationEntry thread(String id, DateTime? at) => ConversationEntry.thread(
  id: id,
  comments: [ForgeComment(id: '$id-c', author: u('a'), createdAt: at)],
);

List<String> ids(Conversation c) => [
  for (final e in c.entries)
    switch (e) {
      ConversationComment(:final comment) => comment.id,
      ConversationReview(:final id) => id,
      ConversationThread(:final id) => id,
    },
];

void main() {
  test('sorts entries oldest first, untimed last in input order', () {
    final c = assembleConversation([
      comment('c2', t(2)),
      ConversationEntry.review(
        id: 'r1',
        author: u('a'),
        submittedAt: t(1),
        verdict: ReviewVerdict.approved,
      ),
      comment('A', null),
      thread('th', t(3)),
      comment('B', null),
    ]);
    expect(ids(c), ['r1', 'c2', 'th', 'A', 'B']);
  });

  test('cutoff keeps a true prefix', () {
    final c = assembleConversation([
      comment('1', t(1)),
      comment('2', t(2)),
      comment('3', t(3)),
    ], cutoff: t(2));
    expect(ids(c), ['1', '2']);
    expect(c.truncated, isTrue);
    expect(c.shownUntil, t(2));
  });

  test('cutoff drops untimed entries', () {
    final c = assembleConversation([
      comment('1', t(1)),
      comment('x', null),
    ], cutoff: t(2));
    expect(ids(c), ['1']);
  });

  test('truncated with no cutoff keeps every entry and has no date', () {
    final c = assembleConversation([
      comment('1', t(1)),
      comment('x', null),
    ], truncated: true);
    expect(ids(c), ['1', 'x']);
    expect(c.truncated, isTrue);
    expect(c.shownUntil, isNull);
  });

  test('no cutoff is not truncated', () {
    final c = assembleConversation([comment('1', t(1))]);
    expect(c.truncated, isFalse);
    expect(c.shownUntil, isNull);
  });

  test('standing verdict is each reviewer latest decisive review', () {
    final v = standingVerdicts([
      review('dave', ReviewVerdict.approved, t(1)),
      review('bob', ReviewVerdict.approved, t(1)),
      review('carol', ReviewVerdict.changesRequested, t(1)),
      review('bob', ReviewVerdict.commented, t(2)),
      review('carol', ReviewVerdict.approved, t(2)),
      review('dave', ReviewVerdict.dismissed, t(2)),
    ]);
    expect([for (final x in v) x.reviewer.login], ['bob', 'carol']);
    expect(
      [for (final x in v) x.verdict],
      [ReviewVerdict.approved, ReviewVerdict.approved],
    );
  });

  test('latestTime ignores untimed', () {
    expect(
      latestTime([comment('1', t(1)), comment('x', null), comment('3', t(3))]),
      t(3),
    );
    expect(latestTime(const []), isNull);
  });

  test('thread at is its first comment time', () {
    expect(thread('th', t(5)).at, t(5));
  });

  test('cutoff also drops thread replies written after it', () {
    final c = assembleConversation([
      ConversationEntry.thread(
        id: 'th',
        comments: [
          ForgeComment(id: 'open', author: u('a'), createdAt: t(1)),
          ForgeComment(id: 'early', author: u('b'), createdAt: t(2)),
          ForgeComment(id: 'late', author: u('a'), createdAt: t(4)),
          ForgeComment(id: 'untimed', author: u('b')),
        ],
      ),
    ], cutoff: t(3));
    final th = c.entries.single as ConversationThread;
    expect([for (final x in th.comments) x.id], ['open', 'early']);
  });

  test('replies are kept whole when nothing was cut', () {
    final c = assembleConversation([
      ConversationEntry.thread(
        id: 'th',
        comments: [
          ForgeComment(id: 'open', author: u('a'), createdAt: t(1)),
          ForgeComment(id: 'untimed', author: u('b')),
        ],
      ),
    ]);
    expect((c.entries.single as ConversationThread).comments, hasLength(2));
  });

  test('comment count counts every comment in a thread', () {
    final c = assembleConversation([
      comment('c', t(1)),
      review('bob', ReviewVerdict.approved, t(2)),
      ConversationEntry.thread(
        id: 'th',
        comments: [
          ForgeComment(id: '1', author: u('a'), createdAt: t(3)),
          ForgeComment(id: '2', author: u('b'), createdAt: t(4)),
          ForgeComment(id: '3', author: u('a'), createdAt: t(5)),
        ],
      ),
    ]);
    expect(conversationCommentCount(c), 5);
  });
}
