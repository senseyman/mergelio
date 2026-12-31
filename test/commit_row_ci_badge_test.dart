import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/ui/graph/commit_row.dart';
import 'package:mergelio/ui/graph/rail_metrics.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    ChecksOverall? ci,
    double width,
  ) async {
    tester.view.physicalSize = Size(width, 200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [AppTokens.dark()]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CommitRow(
            commit: Commit(
              sha: 'a' * 40,
              message: 'A commit with a long enough subject to squeeze',
              author: 'Ana',
              authorEmail: 'a@e',
              date: DateTime(2026),
            ),
            branchLabels: const [],
            metrics: const RailMetrics(),
            maxLane: 0,
            cols: const {},
            selected: false,
            ciState: ci,
            onTap: () {},
          ),
        ),
      ),
    );
    await tester.pump();
  }

  for (final (state, label) in [
    (ChecksOverall.failure, 'CI failed'),
    (ChecksOverall.success, 'CI passed'),
    (ChecksOverall.running, 'CI running'),
    (ChecksOverall.mixed, 'CI finished with mixed results'),
  ]) {
    testWidgets('a commit whose CI is $state says so', (tester) async {
      await pump(tester, state, 900);
      expect(find.byTooltip(label), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(label)), findsWidgets);
    });
  }

  testWidgets('no CI, or none known, shows nothing', (tester) async {
    await pump(tester, null, 900);
    expect(find.byTooltip('CI failed'), findsNothing);
    await pump(tester, ChecksOverall.none, 900);
    expect(find.byTooltip('CI passed'), findsNothing);
  });

  for (final width in [336.0, 600.0]) {
    testWidgets('fits a $width px graph', (tester) async {
      await pump(tester, ChecksOverall.failure, width);
      expect(tester.takeException(), isNull);
    });
  }
}
