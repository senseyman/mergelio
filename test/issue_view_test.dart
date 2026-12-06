import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/issue_view.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/issue/issue_view.dart';
import 'package:mergelio/ui/workspace/forge_presentation.dart';

import 'support/fake_forge.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

IssueDetail _detail({
  IssueState state = IssueState.open,
  String body = 'Steps to reproduce',
}) => IssueDetail(
  issue: Issue(
    number: 3,
    title: 'Crash on open',
    state: state,
    author: const ForgeUser(login: 'ann'),
    labels: const ['bug'],
  ),
  body: body,
);

typedef _Harness = ({ProviderContainer c, FakeForge? forge, List<Uri> opened});

Future<_Harness> _pump(
  WidgetTester tester, {
  IssueDetail? detail,
  ForgeError? error,
  Conversation? conversation,
  ForgeError? conversationError,
  bool offForge = false,
  bool launchSucceeds = true,
  Completer<void>? conversationGate,
}) async {
  tester.view.physicalSize = const Size(1200, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final forge = offForge
      ? null
      : FakeForge(
          host: _host,
          issueDetails: {3: detail ?? _detail()},
          issueError: error,
          conversations: {3: conversation ?? const Conversation()},
        );
  forge?.conversationError = conversationError;
  forge?.conversationGate = conversationGate;
  final opened = <Uri>[];
  final c = ProviderContainer(
    overrides: [
      forgeProvider.overrideWith((ref, path) async => forge),
      forgeHostProvider.overrideWith(
        (ref, path) async => offForge ? null : _host,
      ),
      forgeLaunchUrlProvider.overrideWithValue((url) async {
        opened.add(url);
        return launchSucceeds;
      }),
      issueTargetProvider.overrideWith((ref) => (repoPath: '/repo', number: 3)),
      settingsProvider.overrideWith(
        (ref) => SettingsController(
          InMemorySettingsRepository(),
          const AppSettings(),
        ),
      ),
    ],
  );
  addTearDown(c.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: const Scaffold(body: IssueView()),
      ),
    ),
  );
  // A held read keeps a spinner turning, which never settles.
  if (conversationGate == null) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
    await tester.pump();
  }
  return (c: c, forge: forge, opened: opened);
}

ForgeComment _comment(String id, String login, String body) => ForgeComment(
  id: id,
  author: ForgeUser(login: login),
  createdAt: DateTime.now().subtract(const Duration(days: 2)),
  body: body,
);

AppLocalizations _l(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(IssueView)));

void main() {
  testWidgets('shows number, title, state, author and labels', (tester) async {
    await _pump(tester);

    expect(find.text('#3'), findsOneWidget);
    expect(find.text('Crash on open'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    expect(find.textContaining('ann'), findsOneWidget);
    expect(find.textContaining('bug'), findsOneWidget);
  });

  testWidgets('a closed issue says Closed', (tester) async {
    await _pump(tester, detail: _detail(state: IssueState.closed));

    expect(find.text('Closed'), findsOneWidget);
    expect(find.text('Open'), findsNothing);
  });

  testWidgets('renders the description as Markdown', (tester) async {
    await _pump(tester, detail: _detail(body: '# Heading'));

    expect(find.text('Heading'), findsOneWidget);
    expect(find.text('# Heading'), findsNothing);
  });

  testWidgets('an empty description says so', (tester) async {
    await _pump(tester, detail: _detail(body: '  '));

    expect(find.text(_l(tester).rvPrNoDescription), findsOneWidget);
  });

  testWidgets('a forge failure is worded like the sidebar', (tester) async {
    await _pump(tester, error: const ForgeNotVisible());

    expect(
      find.text(
        forgePanelMessage(const ForgeNotVisible(), _l(tester), _host.server),
      ),
      findsOneWidget,
    );
    expect(find.text('Crash on open'), findsNothing);
  });

  testWidgets('off any forge, says it could not be read', (tester) async {
    await _pump(tester, offForge: true);

    expect(find.text(_l(tester).issueViewNoForge), findsOneWidget);
    expect(find.text(_l(tester).rvPrNoDescription), findsNothing);
  });

  testWidgets('close puts the issue away', (tester) async {
    final h = await _pump(tester);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(h.c.read(issueTargetProvider), isNull);
  });

  testWidgets('the browser control opens the issue page', (tester) async {
    final h = await _pump(tester);

    await tester.tap(find.byTooltip('Open in browser'));
    await tester.pumpAndSettle();

    expect(h.opened.single.path, '/o/r/issues/3');
  });

  testWidgets('a launch nothing handled is reported', (tester) async {
    final h = await _pump(tester, launchSucceeds: false);

    await tester.tap(find.byTooltip('Open in browser'));
    await tester.pumpAndSettle();

    expect(h.c.read(toastProvider).single.kind, ToastKind.error);
    // Let the toast time out so no timer outlives the test.
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('refresh reads the issue again', (tester) async {
    final h = await _pump(tester);

    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();

    expect(h.forge!.issueCalls, 2);
  });

  testWidgets('fits narrow centre columns', (tester) async {
    await _pump(tester);
    for (final width in [336.0, 800.0, 1200.0]) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'at $width');
    }
  });

  testWidgets('issue view lists comments under the description', (
    tester,
  ) async {
    await _pump(
      tester,
      conversation: Conversation(
        entries: [
          ConversationEntry.comment(_comment('1', 'bob', 'Same here')),
          ConversationEntry.comment(_comment('2', 'cy', 'Fixed on main')),
        ],
      ),
    );

    final l = _l(tester);
    expect(find.text('Steps to reproduce'), findsOneWidget);
    expect(find.text(l.convCommentsTitleCount(2)), findsOneWidget);
    expect(find.text('Same here'), findsOneWidget);
    expect(find.text('Fixed on main'), findsOneWidget);
    final description = tester.getTopLeft(find.text('Steps to reproduce'));
    final label = tester.getTopLeft(find.text(l.convCommentsTitleCount(2)));
    final first = tester.getTopLeft(find.text('Same here'));
    expect(description.dy, lessThan(label.dy));
    expect(label.dy, lessThan(first.dy));
  });

  testWidgets('refresh reads both the issue and its comments again', (
    tester,
  ) async {
    final h = await _pump(tester);
    expect(h.forge!.issueCalls, 1);
    expect(h.forge!.conversationCalls, 1);

    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();

    expect(h.forge!.issueCalls, 2);
    expect(h.forge!.conversationCalls, 2);
  });

  testWidgets('the comments count includes every reply in a thread', (
    tester,
  ) async {
    await _pump(
      tester,
      conversation: Conversation(
        entries: [
          ConversationEntry.comment(_comment('1', 'bob', 'Same here')),
          ConversationEntry.thread(
            id: 't',
            comments: [
              _comment('2', 'cy', 'Which build?'),
              _comment('3', 'bob', 'Nightly'),
              _comment('4', 'cy', 'Thanks'),
            ],
          ),
        ],
      ),
    );

    expect(find.text(_l(tester).convCommentsTitleCount(4)), findsOneWidget);
  });

  testWidgets('refresh waits until the comments have answered', (tester) async {
    final gate = Completer<void>();
    final h = await _pump(tester, conversationGate: gate);
    expect(h.forge!.issueCalls, 1);
    expect(h.forge!.conversationCalls, 1);

    // The issue has answered; its comments have not.
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pump();
    expect(h.forge!.conversationCalls, 1);

    gate.complete();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();
    expect(h.forge!.conversationCalls, 2);
  });

  testWidgets('a comments failure keeps the description', (tester) async {
    await _pump(tester, conversationError: const ForgeNotVisible());

    final l = _l(tester);
    expect(find.text('Crash on open'), findsOneWidget);
    expect(find.text('Steps to reproduce'), findsOneWidget);
    expect(find.text(l.convCommentsTitle), findsOneWidget);
    expect(
      find.text(forgePanelMessage(const ForgeNotVisible(), l, _host.server)),
      findsOneWidget,
    );
  });

  testWidgets('an issue with no comments says no comments yet', (tester) async {
    await _pump(tester);

    final l = _l(tester);
    expect(find.text(l.convCommentsTitleCount(0)), findsOneWidget);
    expect(find.text(l.convEmpty), findsOneWidget);
  });

  testWidgets('comments fit narrow centre columns', (tester) async {
    const login = 'a-very-long-login-name-that-keeps-going-and-going';
    const opening = 'Reproduced on every platform';
    await _pump(
      tester,
      conversation: Conversation(
        entries: [
          ConversationEntry.comment(
            _comment('1', login, '$opening ${'word ' * 200}'),
          ),
        ],
      ),
    );
    for (final width in [336.0, 480.0, 800.0]) {
      tester.view.physicalSize = Size(width, 800);
      addTearDown(tester.view.reset);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'at $width');
      expect(find.textContaining(opening), findsOneWidget, reason: 'at $width');
      expect(find.textContaining(login), findsOneWidget, reason: 'at $width');
    }
  });
}
