// The language choice lists every language the app ships, each under its own
// name, and picking one stores its code.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/l10n/language_names.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/preferences/preferences_dialog.dart';

void main() {
  test('endonyms are written in the language itself', () {
    expect(languageEndonym('de'), 'Deutsch');
    expect(languageEndonym('uk'), 'Українська');
    expect(languageEndonym('ja'), '日本語');
  });

  test('a stored code the app does not ship counts as System', () {
    expect(effectiveLocaleCode('de'), 'de');
    expect(effectiveLocaleCode(''), '');
    expect(effectiveLocaleCode('xx'), '');
  });

  test('language choices start with System, then every shipped language', () {
    final choices = languageChoices();
    expect(choices.first, '');
    expect(
      choices.skip(1).toSet(),
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
    );
    expect(choices.length, AppLocalizations.supportedLocales.length + 1);
  });

  testWidgets('Preferences lists every language and stores the pick', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = SettingsController(
      InMemorySettingsRepository(),
      const AppSettings(),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [settingsProvider.overrideWith((ref) => controller)],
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

    await tester.tap(find.byKey(const ValueKey('pref-language')));
    await tester.pumpAndSettle();

    for (final l in AppLocalizations.supportedLocales) {
      expect(
        find.text(languageEndonym(l.languageCode)),
        findsWidgets,
        reason: '${l.languageCode} missing from the language list',
      );
    }

    await tester.tap(find.text('Deutsch').last);
    await tester.pumpAndSettle();
    expect(controller.state.localeCode, 'de');
  });
}
