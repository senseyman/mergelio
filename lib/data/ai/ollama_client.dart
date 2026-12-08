import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/ai/ollama.dart';

/// Read-only calls to an Ollama server: is it there, and which models does it
/// already have. Every failure becomes a status or a null rather than an
/// exception, because "not running" is an ordinary answer here.
class OllamaClient {
  final http.Client _http;

  /// A local server answers in milliseconds; one that has not answered by
  /// now is treated as absent so Preferences does not sit on a spinner.
  final Duration timeout;

  OllamaClient(this._http, {this.timeout = const Duration(seconds: 5)});

  Future<OllamaStatus> status(Uri base) async {
    final r = await _get(ollamaEndpoint(base, 'version'));
    if (r == null) return const OllamaUnreachable();
    // Every Ollama has this endpoint, so a missing one means something else.
    if (r.statusCode == 404) return const OllamaNotOllama();
    if (r.statusCode != 200) return OllamaHttpError(r.statusCode);
    final version = parseOllamaVersion(r.body);
    return version == null ? const OllamaNotOllama() : OllamaConnected(version);
  }

  /// Installed models, or null when they could not be listed.
  Future<List<OllamaModel>?> models(Uri base) async {
    final r = await _get(ollamaEndpoint(base, 'tags'));
    if (r == null || r.statusCode != 200) return null;
    return parseOllamaTags(r.body);
  }

  Future<http.Response?> _get(Uri url) async {
    try {
      return await _http.get(url).timeout(timeout);
    } on IOException {
      // Refused connections, TLS failures and the like.
      return null;
    } on TimeoutException {
      return null;
    } on http.ClientException {
      return null;
    }
  }

  void close() => _http.close();
}
