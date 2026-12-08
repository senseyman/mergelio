// Preferences sections are picked from a vertical list on the left, so every
// section is in view at once instead of behind a scrolling tab strip.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/preferences/ai_tab.dart';
import 'package:mergelio/ui/preferences/network_tab.dart';
import 'package:mergelio/ui/preferences/preferences_dialog.dart';
import 'package:mergelio/ui/preferences/updates_tab.dart';

Future<AppLocalizations> _open(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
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
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showPreferencesDialog(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return AppLocalizations.delegate.load(const Locale('en'));
}

void main() {
  for (final size in const [Size(1100, 800), Size(800, 600)]) {
    testWidgets('every section is listed and in view at $size', (tester) async {
      final l = await _open(tester, size);
      expect(find.byType(TabBar), findsNothing);
      final labels = [
        l.prefsTabGeneral,
        l.prefsTabRepository,
        l.prefsTabNotifications,
        l.prefsTabAppearance,
        l.prefsTabShortcuts,
        l.prefsTabCredentials,
        l.prefsTabNetwork,
        l.prefsTabAi,
        l.prefsTabUpdates,
      ];
      final screen = Offset.zero & size;
      double? lastY;
      for (var i = 0; i < labels.length; i++) {
        final row = find.byKey(ValueKey('prefs-section-$i'));
        expect(
          find.descendant(of: row, matching: find.text(labels[i])),
          findsOneWidget,
          reason: labels[i],
        );
        final rect = tester.getRect(row);
        expect(screen.contains(rect.bottomRight - const Offset(1, 1)), isTrue);
        // Stacked top to bottom, one column.
        if (lastY != null) expect(rect.top, greaterThan(lastY));
        lastY = rect.top;
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('only the chosen section is built', (tester) async {
    final l = await _open(tester, const Size(1100, 800));
    expect(find.byType(NetworkTab), findsNothing);
    expect(find.byType(AiTab), findsNothing);

    await tester.tap(find.text(l.prefsTabAi));
    await tester.pumpAndSettle();
    expect(find.byType(AiTab), findsOneWidget);
    expect(find.byType(UpdatesTab), findsNothing);
  });
}
