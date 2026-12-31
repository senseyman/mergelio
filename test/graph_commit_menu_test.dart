import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/git/lane_layout.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ci_badges.dart';
import 'package:mergelio/state/feedback.dart';
import 'package:mergelio/state/notes.dart';
import 'package:mergelio/state/repo_data.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/bisect.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/state/workspace.dart';
import 'package:mergelio/ui/graph/graph_view.dart';

// As the graph walk reads it: subject only, the description read on its own.
Commit _c(String sha, {List<String> parents = const []}) => Commit(
  sha: sha,
  message: 'msg $sha',
  author: 'Tester',
  authorEmail: 't@e',
  date: DateTime(2026, 7, 1),
  parents: parents,
);

void main() {
  String? clipboard;

  setUp(() {
    clipboard = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            clipboard = (call.arguments as Map)['text'] as String?;
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<void> openMenu(
    WidgetTester tester, {
    String body = 'the body',
    // Overrides [body]: the description as a read still running.
    Future<String?> Function()? bodyRead,
    // Whether something already holds the description, the way the details
    // panel does for the commit it shows, so the menu knows it up front.
    bool bodyKnown = false,
    Map<String, String> notes = const {},
    // Overrides [notes]: the index as a read still running or failed.
    Future<Map<String, String>> Function()? index,
    List<String> parents = const [],
  }) async {
    final workspace = WorkspaceController()..openRepo('/r');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          graphCiBadgesProvider.overrideWith((ref, p) async => const {}),
          workspaceProvider.overrideWith((ref) => workspace),
          bisectStateProvider('/r').overrideWith((ref) => null),
          commitBodyProvider.overrideWith(
            (ref, key) => bodyRead != null ? bodyRead() : Future.value(body),
          ),
          noteIndexProvider('/r').overrideWith(
            (ref) => index != null ? index() : Future.value(notes),
          ),
          settingsProvider.overrideWith(
            (ref) => SettingsController(
              InMemorySettingsRepository(),
              const AppSettings(),
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: [AppTokens.dark()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: GraphList(
              data: RepoData(
                commits: assignLanes([_c('aaa', parents: parents)]),
                branches: const [Branch(name: 'main', current: true)],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (bodyKnown) {
      final container = ProviderScope.containerOf(
        tester.element(find.byType(GraphList)),
      );
      final sub = container.listen(
        commitBodyProvider((repo: '/r', sha: 'aaa')),
        (_, _) {},
      );
      addTearDown(sub.close);
      await tester.pumpAndSettle();
    }

    final row = tester.getCenter(find.text('msg aaa'));
    final gesture = await tester.startGesture(row, buttons: kSecondaryButton);
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets('the menu offers editing and copying the message', (
    tester,
  ) async {
    await openMenu(tester);

    expect(find.text('Edit message…'), findsOneWidget);
    expect(find.text('Copy summary'), findsOneWidget);
    expect(find.text('Copy description'), findsOneWidget);
    expect(find.text('Copy message'), findsOneWidget);
    expect(find.text('Copy SHA'), findsOneWidget);
  });

  testWidgets('a commit with one parent can be split', (tester) async {
    await openMenu(tester, parents: const ['p1']);
    expect(find.text('Split commit…'), findsOneWidget);
  });

  testWidgets('a root or merge commit is not offered a split', (tester) async {
    await openMenu(tester);
    expect(find.text('Split commit…'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    await openMenu(tester, parents: const ['p1', 'p2']);
    expect(find.text('Split commit…'), findsNothing);
  });

  testWidgets('copy summary puts the subject line on the clipboard', (
    tester,
  ) async {
    await openMenu(tester);

    await tester.tap(find.text('Copy summary'));
    await tester.pumpAndSettle();

    expect(clipboard, 'msg aaa');
  });

  testWidgets('copy message joins subject and body', (tester) async {
    await openMenu(tester);

    await tester.tap(find.text('Copy message'));
    await tester.pumpAndSettle();

    expect(clipboard, 'msg aaa\n\nthe body');
  });

  testWidgets('copy description reads the body for the commit', (tester) async {
    await openMenu(tester);

    await tester.tap(find.text('Copy description'));
    await tester.pumpAndSettle();

    expect(clipboard, 'the body');
  });

  testWidgets('a commit known to have no body offers no description copy', (
    tester,
  ) async {
    await openMenu(tester, body: '', bodyKnown: true);

    expect(find.text('Copy summary'), findsOneWidget);
    expect(find.text('Copy description'), findsNothing);
    expect(find.text('Copy message'), findsNothing);
  });

  testWidgets('the menu opens at once while the body is still read', (
    tester,
  ) async {
    final pending = Completer<String?>();
    await openMenu(tester, bodyRead: () => pending.future);

    // Not known to be empty, so both are offered rather than waited on.
    expect(find.text('Copy description'), findsOneWidget);
    expect(find.text('Copy message'), findsOneWidget);

    await tester.tap(find.text('Copy message'));
    await tester.pumpAndSettle();
    expect(clipboard, isNull, reason: 'copied before the body arrived');

    pending.complete('late body');
    await tester.pumpAndSettle();
    expect(clipboard, 'msg aaa\n\nlate body');
  });

  testWidgets('closing the menu lets go of the body it read', (tester) async {
    await openMenu(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(GraphList)),
    );
    final key = commitBodyProvider((repo: '/r', sha: 'aaa'));
    expect(container.exists(key), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(container.exists(key), isFalse);
  });

  testWidgets('a body that cannot be read copies nothing and says so', (
    tester,
  ) async {
    await openMenu(tester, bodyRead: () async => null);

    await tester.tap(find.text('Copy message'));
    await tester.pumpAndSettle();

    expect(clipboard, isNull, reason: 'a message missing its description');
    final container = ProviderScope.containerOf(
      tester.element(find.byType(GraphList)),
    );
    expect(
      container.read(toastProvider).map((t) => t.title),
      contains("Could not read this commit's message"),
    );
  });

  testWidgets('a body known unreadable still offers both copies', (
    tester,
  ) async {
    // Unreadable is not empty: the items stay, and say why when picked.
    await openMenu(tester, bodyRead: () async => null, bodyKnown: true);

    expect(find.text('Copy description'), findsOneWidget);
    expect(find.text('Copy message'), findsOneWidget);
  });

  testWidgets('a body that turns out empty copies the summary alone', (
    tester,
  ) async {
    await openMenu(tester, body: '');

    await tester.tap(find.text('Copy message'));
    await tester.pumpAndSettle();
    expect(clipboard, 'msg aaa');
  });

  testWidgets('a description that turns out empty copies nothing', (
    tester,
  ) async {
    await openMenu(tester, body: '');

    await tester.tap(find.text('Copy description'));
    await tester.pumpAndSettle();
    expect(clipboard, isNull);
  });

  testWidgets('a commit without a note offers to add one', (tester) async {
    await openMenu(tester);

    expect(find.text('Add note…'), findsOneWidget);
    expect(find.text('Edit note…'), findsNothing);
    expect(find.text('Remove note'), findsNothing);
  });

  testWidgets('a commit with a note offers to edit or remove it', (
    tester,
  ) async {
    await openMenu(tester, notes: const {'aaa': 'blob1'});

    expect(find.text('Add note…'), findsNothing);
    expect(find.text('Edit note…'), findsOneWidget);
    expect(find.text('Remove note'), findsOneWidget);
  });

  testWidgets('the menu opens at once while the notes are still listed', (
    tester,
  ) async {
    final pending = Completer<Map<String, String>>();
    await openMenu(tester, index: () => pending.future);

    expect(find.text('Add note…'), findsOneWidget);
    expect(find.text('Copy SHA'), findsOneWidget);
  });

  testWidgets('a notes list that failed still offers to add one', (
    tester,
  ) async {
    await openMenu(tester, index: () => Future.error(StateError('no git')));

    expect(find.text('Add note…'), findsOneWidget);
    expect(find.text('Remove note'), findsNothing);
  });

  testWidgets('Remove note reads as a removal', (tester) async {
    await openMenu(tester, notes: const {'aaa': 'blob1'});

    final text = tester.widget<Text>(find.text('Remove note'));
    expect(text.style?.color, AppTokens.dark().danger);
  });
}
