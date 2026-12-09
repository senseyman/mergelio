import 'dart:async';
import 'dart:convert';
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

  /// How long a chat may take to start answering. The first request after
  /// Ollama starts loads the model into memory, which takes a while.
  final Duration chatStartTimeout;

  /// How long a chat may go quiet once it has started answering.
  final Duration chatIdleTimeout;

  OllamaClient(
    this._http, {
    this.timeout = const Duration(seconds: 5),
    this.chatStartTimeout = const Duration(seconds: 120),
    this.chatIdleTimeout = const Duration(seconds: 30),
  });

  /// Streams [model]'s reply to [messages], piece by piece. Fails with
  /// [OllamaChatException]; cancelling the subscription drops the connection,
  /// which stops the model too.
  Stream<String> chat(
    Uri base,
    String model,
    List<OllamaChatMessage> messages,
  ) async* {
    final req = http.Request('POST', ollamaEndpoint(base, 'chat'))
      ..headers['content-type'] = 'application/json'
      ..body = jsonEncode({
        'model': model,
        'messages': [for (final m in messages) m.toJson()],
        'stream': true,
        // The server's default context is small enough to cut a diff off
        // without saying so; a low temperature keeps the wording plain.
        'options': {'num_ctx': 8192, 'temperature': 0.2},
      });
    final http.StreamedResponse res;
    try {
      res = await _http.send(req).timeout(chatStartTimeout);
    } on TimeoutException {
      throw const OllamaChatException(
        'Ollama did not answer in time.',
        unreachable: true,
      );
    } on IOException catch (e) {
      throw OllamaChatException(e.toString(), unreachable: true);
    } on http.ClientException catch (e) {
      throw OllamaChatException(e.message, unreachable: true);
    }
    final lines = res.stream
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .timeout(
          chatIdleTimeout,
          onTimeout: (sink) {
            sink.addError(
              const OllamaChatException('Ollama stopped answering.'),
            );
            sink.close();
          },
        );
    if (res.statusCode != 200) {
      final body = await lines.join('\n').catchError((_) => '');
      throw OllamaChatException(
        parseChatChunk(body)?.error ??
            'Ollama answered HTTP ${res.statusCode}.',
      );
    }
    var done = false;
    try {
      await for (final line in lines) {
        if (line.trim().isEmpty) continue;
        final chunk = parseChatChunk(line);
        if (chunk == null) continue;
        if (chunk.error != null) throw OllamaChatException(chunk.error!);
        if (chunk.content.isNotEmpty) yield chunk.content;
        if (chunk.done) {
          done = true;
          break;
        }
      }
    } on IOException catch (e) {
      throw OllamaChatException(e.toString());
    } on http.ClientException catch (e) {
      throw OllamaChatException(e.message);
    }
    // A reply cut off mid-way would otherwise pass for a short message.
    if (!done) throw const OllamaChatException('The reply was cut off.');
  }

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

/// Why a chat failed, in words fit to show.
class OllamaChatException implements Exception {
  final String message;

  /// Nothing answered at the address: not running, wrong port, or gone
  /// quiet. Worth saying in plain words rather than as the socket's error.
  final bool unreachable;
  const OllamaChatException(this.message, {this.unreachable = false});

  @override
  String toString() => message;
}
