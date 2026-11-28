import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/ui/common/forge_conversation.dart';

ForgeComment _comment(String id, String login, String body) => ForgeComment(
  id: id,
  author: ForgeUser(login: login),
  createdAt: DateTime.now().subtract(const Duration(days: 2)),
  body: body,
);

Future<void> _pump(
  WidgetTester tester,
  Conversation conversation, {
  double width = 800,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ForgeConversationList(
              conversation: conversation,
              padding: const EdgeInsets.all(8),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Color? _colorOf(WidgetTester tester, String text) =>
    tester.widget<Text>(find.text(text)).style?.color;

void main() {
  final tokens = AppTokens.dark();

  testWidgets('renders comments, reviews with badges and threads in order', (
    tester,
  ) async {
    await _pump(
      tester,
      Conversation(
        entries: [
          ConversationEntry.comment(_comment('1', 'alice', 'First words')),
          ConversationEntry.review(
            id: 'r1',
            author: const ForgeUser(login: 'bob'),
            submittedAt: DateTime.now().subtract(const Duration(days: 1)),
            verdict: ReviewVerdict.changesRequested,
            body: 'Split it',
          ),
          const ConversationEntry.review(
            id: 'r2',
            author: ForgeUser(login: 'carol'),
            verdict: ReviewVerdict.approved,
          ),
          const ConversationEntry.review(
            id: 'r3',
            author: ForgeUser(login: 'dave'),
            verdict: ReviewVerdict.dismissed,
          ),
          ConversationEntry.thread(
            id: 't1',
            path: 'lib/a.dart',
            line: 12,
            comments: [_comment('2', 'erin', 'Thread words')],
          ),
        ],
      ),
    );

    final first = tester.getTopLeft(find.text('First words')).dy;
    final split = tester.getTopLeft(find.text('Split it')).dy;
    final carol = tester.getTopLeft(find.textContaining('carol')).dy;
    final thread = tester.getTopLeft(find.text('Thread words')).dy;
    expect(first < split && split < carol && carol < thread, isTrue);

    expect(find.textContaining('alice · 2'), findsOneWidget);
    expect(_colorOf(tester, 'Changes requested'), tokens.danger);
    expect(_colorOf(tester, 'Approved'), tokens.success);
    expect(_colorOf(tester, 'Dismissed'), tokens.textMuted);
    expect(find.text('lib/a.dart:12'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows verdict summary only when there are verdicts', (
    tester,
  ) async {
    final entries = [
      ConversationEntry.comment(_comment('1', 'alice', 'Hello')),
    ];
    await _pump(tester, Conversation(entries: entries));
    expect(find.textContaining('Approved:'), findsNothing);
    expect(find.textContaining('Changes requested:'), findsNothing);

    await _pump(
      tester,
      Conversation(
        entries: entries,
        verdicts: const [
          ReviewerVerdict(
            reviewer: ForgeUser(login: 'a'),
            verdict: ReviewVerdict.approved,
          ),
          ReviewerVerdict(
            reviewer: ForgeUser(login: 'b'),
            verdict: ReviewVerdict.approved,
          ),
          ReviewerVerdict(
            reviewer: ForgeUser(login: 'c'),
            verdict: ReviewVerdict.changesRequested,
          ),
        ],
      ),
    );
    expect(find.text('Approved: a, b · Changes requested: c'), findsOneWidget);
  });

  testWidgets('thread header shows path and range, outdated and resolved '
      'pills', (tester) async {
    await _pump(
      tester,
      Conversation(
        entries: [
          ConversationEntry.thread(
            id: 't1',
            path: 'lib/b.dart',
            startLine: 120,
            line: 124,
            excerpt: '+ final x = 1;',
            outdated: true,
            resolved: true,
            comments: [_comment('2', 'bob', 'Why?')],
          ),
          ConversationEntry.thread(
            id: 't2',
            path: 'lib/c.dart',
            line: 5,
            resolved: false,
            comments: [_comment('3', 'bob', 'Again')],
          ),
        ],
      ),
    );

    expect(find.text('lib/b.dart:120–124'), findsOneWidget);
    expect(find.text('lib/c.dart:5'), findsOneWidget);
    expect(find.text('Outdated'), findsOneWidget);
    expect(find.text('Resolved'), findsOneWidget);
    final excerpt = tester.widget<Text>(find.text('+ final x = 1;'));
    expect(excerpt.style?.color, tokens.textMuted);
    expect(excerpt.style?.fontFamily, isNotNull);
  });

  testWidgets('a thread with no path shows no file header', (tester) async {
    await _pump(
      tester,
      Conversation(
        entries: [
          ConversationEntry.thread(
            id: 't1',
            line: 3,
            comments: [_comment('2', 'bob', 'Loose note')],
          ),
        ],
      ),
    );

    expect(find.text('Loose note'), findsOneWidget);
    expect(find.textContaining(':3'), findsNothing);
  });

  testWidgets('empty conversation says no comments yet', (tester) async {
    await _pump(tester, const Conversation());
    expect(find.text('No comments yet.'), findsOneWidget);
  });

  testWidgets('the cut note dates a UTC cutoff in local time', (tester) async {
    // Late in the UTC day, so any zone east of UTC lands on the next date.
    final at = DateTime.utc(2026, 11, 12, 23, 30);
    await _pump(
      tester,
      Conversation(
        entries: [ConversationEntry.comment(_comment('1', 'alice', 'Hi'))],
        truncated: true,
        shownUntil: at,
      ),
    );
    final local = DateFormat.yMMMd('en').format(at.toLocal());
    expect(
      find.text('Discussion shown up to $local. Open in browser for the rest.'),
      findsOneWidget,
    );
  });

  testWidgets('truncated conversation shows the cut note', (tester) async {
    await _pump(
      tester,
      Conversation(
        entries: [ConversationEntry.comment(_comment('1', 'alice', 'Hi'))],
        truncated: true,
        shownUntil: DateTime(2026, 11, 12),
      ),
    );
    expect(
      find.text(
        'Discussion shown up to Nov 12, 2026. Open in browser for the rest.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a cut with no date still says the list is partial', (
    tester,
  ) async {
    await _pump(
      tester,
      Conversation(
        entries: [ConversationEntry.comment(_comment('1', 'alice', 'Hi'))],
        truncated: true,
      ),
    );
    expect(
      find.text(
        'Only part of the discussion is shown. Open in browser for the rest.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a body with a relative image renders without throwing', (
    tester,
  ) async {
    await _pump(
      tester,
      Conversation(
        entries: [
          ConversationEntry.comment(
            _comment(
              '1',
              'alice',
              'Look: ![shot](docs/shot.png) and [x](y.md)',
            ),
          ),
        ],
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.textContaining('alice'), findsOneWidget);
  });

  testWidgets('no overflow at 336, 480 and 800 px', (tester) async {
    final login = 'a-very-long-login-name-that-goes-on-${'x' * 40}';
    final path = 'lib/${'deeply/nested/' * 8}file_with_a_long_name.dart';
    final conversation = Conversation(
      verdicts: [
        ReviewerVerdict(
          reviewer: ForgeUser(login: login),
          verdict: ReviewVerdict.approved,
        ),
        ReviewerVerdict(
          reviewer: ForgeUser(login: login),
          verdict: ReviewVerdict.changesRequested,
        ),
      ],
      entries: [
        ConversationEntry.comment(_comment('1', login, 'Body')),
        ConversationEntry.review(
          id: 'r',
          author: ForgeUser(login: login),
          verdict: ReviewVerdict.changesRequested,
        ),
        ConversationEntry.thread(
          id: 't',
          path: path,
          startLine: 1000,
          line: 1200,
          outdated: true,
          resolved: true,
          excerpt: 'x' * 300,
          comments: [_comment('2', login, 'Reply')],
        ),
      ],
      truncated: true,
      shownUntil: DateTime(2026, 11, 12),
    );
    for (final width in [336.0, 480.0, 800.0]) {
      await _pump(tester, conversation, width: width);
      expect(tester.takeException(), isNull, reason: 'at $width px');
    }
  });
}
