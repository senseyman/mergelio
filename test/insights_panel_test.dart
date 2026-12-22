import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/git/insights.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/insights.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/insight/repo_insights_panel.dart';

ContributorStat _person(String name, int commits, {int added = 10}) =>
    ContributorStat(
      key: '${name.toLowerCase()}@x.io',
      name: name,
      email: '${name.toLowerCase()}@x.io',
      commits: commits,
      added: added,
      deleted: 2,
      first: DateTime(2026, 1, 5),
      last: DateTime(2026, 6, 1),
    );

InsightSummary _summary({
  int commits = 12,
  List<ContributorStat>? contributors,
  List<FileStat>? files,
  List<ActivityBucket>? activity,
}) => InsightSummary(
  commits: commits,
  added: 340,
  deleted: 120,
  filesTouched: 7,
  first: commits == 0 ? null : DateTime(2026, 1, 5),
  last: commits == 0 ? null : DateTime(2026, 6, 1),
  contributors: contributors ?? [_person('Ann', 9), _person('Bo', 3, added: 4)],
  files:
      files ??
      const [
        FileStat(path: 'lib/hot.dart', commits: 7, added: 200, deleted: 90),
        FileStat(path: 'README.md', commits: 2, added: 5, deleted: 1),
      ],
  activity:
      activity ??
      [
        ActivityBucket(DateTime(2026, 6, 1), 4),
        ActivityBucket(DateTime(2026, 6, 8), 0),
        ActivityBucket(DateTime(2026, 6, 15), 8),
      ],
  step: ActivityStep.week,
);

void main() {
  late List<InsightKey> asked;

  Future<void> pump(
    WidgetTester tester, {
    InsightSummary Function(InsightKey key)? summary,
    InsightLog log = const InsightLog(
      head: 'abc',
      commits: [],
      truncated: false,
    ),
    double width = 1000,
  }) async {
    asked = [];
    tester.view.physicalSize = Size(width, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          insightLogProvider.overrideWith((ref, repo) async => log),
          insightSummaryProvider.overrideWith((ref, key) async {
            asked.add(key);
            return (summary ?? (_) => _summary())(key);
          }),
          settingsProvider.overrideWith(
            (ref) => SettingsController(
              InMemorySettingsRepository(),
              const AppSettings(),
            ),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(extensions: [AppTokens.dark()]),
          home: const Scaffold(
            body: SingleChildScrollView(
              child: RepoInsightsPanel(repoPath: '/r'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens on all of history for everyone', (tester) async {
    await pump(tester);
    expect(
      find.textContaining('Dates are when each change was written'),
      findsOneWidget,
    );
    expect(asked.first, (repo: '/r', period: InsightPeriod.all, author: null));
  });

  testWidgets('shows the totals, contributors and busiest files', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('Ann'), findsOneWidget);
    expect(find.text('Bo'), findsOneWidget);
    expect(find.text('lib/hot.dart'), findsOneWidget);
    expect(find.text('README.md'), findsOneWidget);
    expect(find.text('Commit activity'), findsOneWidget);
  });

  testWidgets('a period chip asks for that window', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Last 90 days'));
    await tester.pumpAndSettle();
    expect(asked.last.period, InsightPeriod.quarter);
    expect(asked.last.author, isNull);
  });

  testWidgets('picking a contributor narrows to them, and back', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Bo'));
    await tester.pumpAndSettle();
    expect(asked.last.author, 'bo@x.io');
    // The filter names who is shown and clears from there.
    final chip = find.widgetWithText(InputChip, 'Bo');
    expect(chip, findsOneWidget);
    await tester.tap(
      find.descendant(of: chip, matching: find.byIcon(Icons.close)),
    );
    await tester.pumpAndSettle();
    expect(asked.last.author, isNull);
    expect(find.byType(InputChip), findsNothing);
  });

  testWidgets('tapping the picked contributor again clears the filter', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Bo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bo').last);
    await tester.pumpAndSettle();
    expect(asked.last.author, isNull);
  });

  testWidgets('a quiet period says so instead of drawing empty lists', (
    tester,
  ) async {
    await pump(
      tester,
      summary: (_) => _summary(
        commits: 0,
        contributors: const [],
        files: const [],
        activity: const [],
      ),
    );
    expect(find.text('No commits in this period.'), findsOneWidget);
    expect(find.text('Commit activity'), findsNothing);
  });

  testWidgets('a failure after a good load is shown, not the old numbers', (
    tester,
  ) async {
    await pump(
      tester,
      summary: (key) => key.period == InsightPeriod.month
          ? throw StateError('walk failed')
          : _summary(),
    );
    expect(find.text('lib/hot.dart'), findsOneWidget);
    await tester.tap(find.text('Last 30 days'));
    await tester.pumpAndSettle();
    expect(find.text('Could not read the history.'), findsOneWidget);
    expect(find.textContaining('walk failed'), findsOneWidget);
    expect(find.text('lib/hot.dart'), findsNothing);
    // The choices stay, so another period can still be picked.
    await tester.tap(find.text('All time'));
    await tester.pumpAndSettle();
    expect(find.text('lib/hot.dart'), findsOneWidget);
  });

  testWidgets('the picked author keeps their name in a period without them', (
    tester,
  ) async {
    await pump(
      tester,
      summary: (key) => key.period == InsightPeriod.month
          ? _summary(
              commits: 0,
              contributors: const [],
              files: const [],
              activity: const [],
            )
          : _summary(),
    );
    await tester.tap(find.text('Bo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Last 30 days'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(InputChip, 'Bo'), findsOneWidget);
    expect(find.text('bo@x.io'), findsNothing);
    // No tiles to contradict the empty period.
    expect(find.text('No commits in this period.'), findsOneWidget);
    expect(find.text('Contributors'), findsNothing);
  });

  testWidgets('a failed history read can be tried again', (tester) async {
    var walks = 0;
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          insightLogProvider.overrideWith((ref, repo) async {
            walks++;
            if (walks == 1) throw StateError('git log timed out');
            return const InsightLog(head: 'abc', commits: [], truncated: false);
          }),
          insightSummaryProvider.overrideWith((ref, key) async {
            await ref.watch(insightLogProvider(key.repo).future);
            return _summary();
          }),
          settingsProvider.overrideWith(
            (ref) => SettingsController(
              InMemorySettingsRepository(),
              const AppSettings(),
            ),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(extensions: [AppTokens.dark()]),
          home: const Scaffold(
            body: SingleChildScrollView(
              child: RepoInsightsPanel(repoPath: '/r'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Could not read the history.'), findsOneWidget);
    // Another period replays the same failure; only a retry walks again.
    await tester.tap(find.text('Last 30 days'));
    await tester.pumpAndSettle();
    expect(walks, 1);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(walks, 2);
    expect(find.text('lib/hot.dart'), findsOneWidget);
  });

  testWidgets('a cut-off history says how much was counted', (tester) async {
    await pump(
      tester,
      log: const InsightLog(head: 'abc', commits: [], truncated: true),
    );
    expect(
      find.textContaining('Only the latest 20,000 commits are counted'),
      findsOneWidget,
    );
  });

  testWidgets('a long contributor list folds behind show all', (tester) async {
    await pump(
      tester,
      summary: (_) => _summary(
        contributors: [for (var i = 0; i < 14; i++) _person('P$i', 20 - i)],
      ),
    );
    expect(find.text('P0'), findsOneWidget);
    expect(find.text('P13'), findsNothing);
    await tester.tap(find.text('Show all (14)'));
    await tester.pumpAndSettle();
    expect(find.text('P13'), findsOneWidget);
  });

  testWidgets('hovering a bar names its week and count', (tester) async {
    await pump(tester);
    final chart = find.byType(ActivityChart);
    final box = tester.getRect(chart);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    // The last of three bars.
    await mouse.moveTo(Offset(box.right - box.width / 6, box.center.dy));
    await tester.pumpAndSettle();
    expect(find.textContaining('8 commits'), findsOneWidget);
    await mouse.moveTo(Offset(box.left + box.width / 6, box.center.dy));
    await tester.pumpAndSettle();
    expect(find.textContaining('4 commits'), findsOneWidget);
  });

  for (final width in [336.0, 520.0, 1000.0]) {
    testWidgets('lays out without overflow at ${width}px', (tester) async {
      await pump(
        tester,
        width: width,
        summary: (_) => _summary(
          contributors: [
            _person('Somebody With A Remarkably Long Display Name', 120),
          ],
          files: const [
            FileStat(
              path: 'lib/a/very/deeply/nested/directory/structure/file.dart',
              commits: 1000,
              added: 123456,
              deleted: 65432,
            ),
          ],
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
