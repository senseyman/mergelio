import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/settings_repository.dart';
import 'package:mergelio/domain/ai/ollama.dart';
import 'package:mergelio/state/ollama.dart';
import 'package:mergelio/state/settings.dart';
import 'package:mergelio/state/settings_controller.dart';

ProviderContainer _container(
  AppSettings settings,
  List<Uri> seen, {
  int versionStatus = 200,
}) {
  final c = ProviderContainer(
    overrides: [
      settingsProvider.overrideWith(
        (ref) => SettingsController(InMemorySettingsRepository(), settings),
      ),
      ollamaHttpClientProvider.overrideWithValue(
        MockClient((r) async {
          seen.add(r.url);
          if (r.url.path.endsWith('/api/version')) {
            return http.Response('{"version":"0.5.1"}', versionStatus);
          }
          return http.Response('{"models":[{"name":"llama3.2"}]}', 200);
        }),
      ),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  test('switched off: off status and no request at all', () async {
    final seen = <Uri>[];
    final c = _container(const AppSettings(), seen);
    expect(await c.read(ollamaStatusProvider.future), isA<OllamaOff>());
    expect(await c.read(ollamaModelsProvider.future), isNull);
    expect(seen, isEmpty);
  });

  test('a bad address is reported without a request', () async {
    final seen = <Uri>[];
    final c = _container(
      const AppSettings(ollamaEnabled: true, ollamaUrl: 'ftp://x'),
      seen,
    );
    expect(await c.read(ollamaStatusProvider.future), isA<OllamaBadAddress>());
    expect(seen, isEmpty);
  });

  test('switched on: connected, models listed, default address', () async {
    final seen = <Uri>[];
    final c = _container(const AppSettings(ollamaEnabled: true), seen);
    final s = await c.read(ollamaStatusProvider.future);
    expect((s as OllamaConnected).version, '0.5.1');
    final models = await c.read(ollamaModelsProvider.future);
    expect(models!.single.name, 'llama3.2');
    expect(seen.first.toString(), '$kDefaultOllamaUrl/api/version');
  });

  test('models are not asked for when the server is not Ollama', () async {
    final seen = <Uri>[];
    final c = _container(
      const AppSettings(ollamaEnabled: true),
      seen,
      versionStatus: 404,
    );
    expect(await c.read(ollamaModelsProvider.future), isNull);
    expect(seen.where((u) => u.path.endsWith('/api/tags')), isEmpty);
  });

  test('settings controller stores the three fields', () {
    final ctl = SettingsController(
      InMemorySettingsRepository(),
      const AppSettings(),
    );
    ctl.setOllamaEnabled(true);
    ctl.setOllamaUrl('  http://box:11434  ');
    ctl.setOllamaModel('llama3.2');
    final back = AppSettings.fromJson(ctl.state.toJson());
    expect(back.ollamaEnabled, isTrue);
    expect(back.ollamaUrl, 'http://box:11434');
    expect(back.ollamaModel, 'llama3.2');
  });

  test('loopback addresses never go through the proxy', () {
    expect(ollamaUsesProxy(Uri.parse('http://localhost:11434')), isFalse);
    expect(ollamaUsesProxy(Uri.parse('http://127.0.0.1:11434')), isFalse);
    expect(ollamaUsesProxy(Uri.parse('http://gpu-box:11434')), isTrue);
  });
}
