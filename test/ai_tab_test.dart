import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/core/tokens.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/l10n/gen/app_localizations.dart';
import 'package:mergelio/state/ollama.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';
import 'package:mergelio/ui/preferences/ai_tab.dart';

/// Answers like an Ollama with [models] installed, or fails the way the
/// [mode] says.
MockClient _ollama(
  List<Uri> seen, {
  String mode = 'ok',
  List<String> models = const ['llama3.2:latest', 'qwen2.5-coder:7b'],
}) => MockClient((r) async {
  seen.add(r.url);
  if (mode == 'down') throw const SocketException('Connection refused');
  if (mode == 'web') return http.Response('<html></html>', 200);
  if (mode == 'tags-fail' && r.url.path.endsWith('/api/tags')) {
    return http.Response('boom', 500);
  }
  if (r.url.path.endsWith('/api/version')) {
    return http.Response('{"version":"0.5.1"}', 200);
  }
  final list = models.map((m) => '{"name":"$m"}').join(',');
  return http.Response('{"models":[$list]}', 200);
});

Future<(SettingsController, AppLocalizations)> _pump(
  WidgetTester tester, {
  AppSettings settings = const AppSettings(ollamaEnabled: true),
  required http.Client client,
}) async {
  tester.view.physicalSize = const Size(900, 700);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final controller = SettingsController(InMemorySettingsRepository(), settings);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        settingsProvider.overrideWith((ref) => controller),
        ollamaHttpClientProvider.overrideWithValue(client),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(extensions: [AppTokens.dark()]),
        home: const Scaffold(body: AiTab()),
      ),
    ),
  );
  await tester.pumpAndSettle();
  final l = await AppLocalizations.delegate.load(const Locale('en'));
  return (controller, l);
}

void main() {
  testWidgets('off by default and contacts nothing', (tester) async {
    final seen = <Uri>[];
    final (_, l) = await _pump(
      tester,
      settings: const AppSettings(),
      client: _ollama(seen),
    );
    final sw = tester.widget<SwitchListTile>(find.byType(SwitchListTile));
    expect(sw.value, isFalse);
    expect(find.text(l.aiOllamaModel), findsNothing);
    expect(seen, isEmpty);
  });

  testWidgets('switching on checks the server and lists models', (
    tester,
  ) async {
    final seen = <Uri>[];
    final (ctl, l) = await _pump(
      tester,
      settings: const AppSettings(),
      client: _ollama(seen),
    );
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(ctl.state.ollamaEnabled, isTrue);
    expect(find.text(l.aiOllamaConnected('0.5.1')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('ollama-model')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('qwen2.5-coder:7b').last);
    await tester.pumpAndSettle();
    expect(ctl.state.ollamaModel, 'qwen2.5-coder:7b');
  });

  testWidgets('the address field shows the default address', (tester) async {
    final (ctl, _) = await _pump(
      tester,
      settings: const AppSettings(),
      client: _ollama([]),
    );
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    TextField field() => tester.widget<TextField>(find.byType(TextField));
    expect(field().controller!.text, 'http://localhost:11434');

    // Cleared, it goes back to the default, which is stored as "default".
    await tester.enterText(find.byType(TextField), '');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(field().controller!.text, 'http://localhost:11434');
    expect(ctl.state.ollamaUrl, '');
  });

  testWidgets('opened with Ollama on, the field already shows the default', (
    tester,
  ) async {
    await _pump(tester, client: _ollama([]));
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, 'http://localhost:11434');
  });

  testWidgets('typing the default address stores it as the default', (
    tester,
  ) async {
    final (ctl, _) = await _pump(
      tester,
      settings: const AppSettings(
        ollamaEnabled: true,
        ollamaUrl: 'http://gpu-box:11434',
      ),
      client: _ollama([]),
    );
    await tester.enterText(find.byType(TextField), 'http://localhost:11434');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(ctl.state.ollamaUrl, '');
  });

  testWidgets('picking a model does not leave the dropdown highlighted', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      await _pump(tester, client: _ollama([]));
      await tester.tap(find.byKey(const ValueKey('ollama-model')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('qwen2.5-coder:7b').last);
      await tester.pumpAndSettle();
      final dropdown = find.byKey(const ValueKey('ollama-model'));
      final focused = FocusManager.instance.primaryFocus?.context;
      final inDropdown =
          focused != null &&
          find
              .descendant(
                of: dropdown,
                matching: find.byElementPredicate((e) => e == focused),
              )
              .evaluate()
              .isNotEmpty;
      expect(inDropdown, isFalse);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('a chosen model that was removed is called out', (tester) async {
    final (_, l) = await _pump(
      tester,
      settings: const AppSettings(
        ollamaEnabled: true,
        ollamaModel: 'mistral:7b',
      ),
      client: _ollama([]),
    );
    expect(tester.takeException(), isNull);
    expect(find.text(l.aiOllamaModelMissing('mistral:7b')), findsOneWidget);
  });

  testWidgets('no models installed says how to get one', (tester) async {
    final (_, l) = await _pump(tester, client: _ollama([], models: const []));
    expect(find.text(l.aiOllamaNoModels), findsOneWidget);
  });

  testWidgets('not running is said plainly, and check again retries', (
    tester,
  ) async {
    final seen = <Uri>[];
    final (_, l) = await _pump(tester, client: _ollama(seen, mode: 'down'));
    expect(
      find.text(l.aiOllamaUnreachable('http://localhost:11434')),
      findsOneWidget,
    );
    expect(find.text(l.aiOllamaModel), findsNothing);
    final before = seen.length;
    await tester.tap(find.text(l.aiOllamaRefresh));
    await tester.pumpAndSettle();
    expect(seen.length, greaterThan(before));
  });

  testWidgets('a model list that fails is said, not left blank', (
    tester,
  ) async {
    final (_, l) = await _pump(tester, client: _ollama([], mode: 'tags-fail'));
    expect(find.text(l.aiOllamaConnected('0.5.1')), findsOneWidget);
    expect(find.text(l.aiOllamaModelsFailed), findsOneWidget);
  });

  testWidgets('an address with a password is refused and not saved', (
    tester,
  ) async {
    final (ctl, l) = await _pump(tester, client: _ollama([]));
    await tester.enterText(
      find.byType(TextField),
      'http://me:s3cret@gpu-box:11434',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text(l.aiOllamaAddressInvalid), findsOneWidget);
    expect(ctl.state.ollamaUrl, '');
  });

  testWidgets('an error code from the server is shown with the code', (
    tester,
  ) async {
    final (_, l) = await _pump(
      tester,
      client: MockClient((_) async => http.Response('no', 401)),
    );
    expect(find.text(l.aiOllamaHttpError(401)), findsOneWidget);
  });

  testWidgets('something other than Ollama on the port', (tester) async {
    final (_, l) = await _pump(tester, client: _ollama([], mode: 'web'));
    expect(find.text(l.aiOllamaNotOllama), findsOneWidget);
  });

  testWidgets('a bad address is rejected and not saved', (tester) async {
    final (ctl, l) = await _pump(tester, client: _ollama([]));
    await tester.enterText(find.byType(TextField), 'ftp://box');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text(l.aiOllamaAddressInvalid), findsOneWidget);
    expect(ctl.state.ollamaUrl, '');

    await tester.enterText(find.byType(TextField), 'http://gpu-box:11434');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text(l.aiOllamaAddressInvalid), findsNothing);
    expect(ctl.state.ollamaUrl, 'http://gpu-box:11434');
  });
}
