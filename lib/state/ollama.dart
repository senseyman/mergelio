import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../data/ai/ollama_client.dart';
import '../data/net/proxied_client.dart';
import '../domain/ai/ollama.dart';
import 'network.dart';
import 'settings_controller.dart';

/// An http client to use instead of the real one. Null in the app; tests set
/// it so nothing reaches the network.
final ollamaHttpClientProvider = Provider<http.Client?>((ref) => null);

/// Whether requests to [base] follow the proxy setting. Ollama on this
/// machine is always reached directly: a proxy elsewhere cannot see it.
bool ollamaUsesProxy(Uri base) => !isLoopbackHost(base.host);

/// The address from settings, or null when Ollama is off or the address is
/// unusable.
final _ollamaBaseProvider = Provider.autoDispose<Uri?>((ref) {
  final (on, url) = ref.watch(
    settingsProvider.select((s) => (s.ollamaEnabled, s.ollamaUrl)),
  );
  return on ? ollamaBaseUri(url) : null;
});

/// A client for the configured server, or null when there is none to talk
/// to. Closed when nothing is listening any more.
final ollamaClientProvider = FutureProvider.autoDispose<OllamaClient?>((
  ref,
) async {
  final base = ref.watch(_ollamaBaseProvider);
  if (base == null) return null;
  final injected = ref.watch(ollamaHttpClientProvider);
  final http.Client inner;
  if (injected != null) {
    inner = injected;
  } else if (ollamaUsesProxy(base)) {
    ref.watch(settingsProvider.select((s) => (s.proxyMode, s.proxyUrl)));
    inner = proxiedHttpClient(await ref.read(proxyPolicyProvider.future));
  } else {
    inner = http.Client();
  }
  final client = OllamaClient(inner);
  // An injected client belongs to whoever injected it.
  if (injected == null) ref.onDispose(client.close);
  return client;
});

/// The connection as Preferences shows it. Invalidate to check again.
final ollamaStatusProvider = FutureProvider.autoDispose<OllamaStatus>((
  ref,
) async {
  final on = ref.watch(settingsProvider.select((s) => s.ollamaEnabled));
  if (!on) return const OllamaOff();
  final base = ref.watch(_ollamaBaseProvider);
  if (base == null) return const OllamaBadAddress();
  final client = await ref.watch(ollamaClientProvider.future);
  if (client == null) return const OllamaBadAddress();
  return client.status(base);
});

/// Models already downloaded on the server; null unless it is connected and
/// listed them.
final ollamaModelsProvider = FutureProvider.autoDispose<List<OllamaModel>?>((
  ref,
) async {
  final status = await ref.watch(ollamaStatusProvider.future);
  if (status is! OllamaConnected) return null;
  final base = ref.watch(_ollamaBaseProvider);
  final client = await ref.watch(ollamaClientProvider.future);
  if (base == null || client == null) return null;
  return client.models(base);
});
