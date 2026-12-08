import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/ai/ollama_client.dart';
import 'package:mergelio/domain/ai/ollama.dart';

final _base = Uri.parse('http://localhost:11434');

OllamaClient _client(
  Future<http.Response> Function(http.Request) handler, {
  List<Uri>? seen,
  Duration timeout = const Duration(seconds: 5),
}) => OllamaClient(
  MockClient((r) {
    seen?.add(r.url);
    return handler(r);
  }),
  timeout: timeout,
);

void main() {
  group('status', () {
    test('connected with the reported version', () async {
      final seen = <Uri>[];
      final c = _client(
        (_) async => http.Response('{"version":"0.5.1"}', 200),
        seen: seen,
      );
      final s = await c.status(_base);
      expect(s, isA<OllamaConnected>());
      expect((s as OllamaConnected).version, '0.5.1');
      expect(seen.single.toString(), 'http://localhost:11434/api/version');
    });

    test('a 404 is something other than Ollama', () async {
      final c = _client((_) async => http.Response('nope', 404));
      expect(await c.status(_base), isA<OllamaNotOllama>());
    });

    test('other error codes are reported with the code', () async {
      for (final code in [401, 403, 500, 502]) {
        final c = _client((_) async => http.Response('x', code));
        final s = await c.status(_base);
        expect(s, isA<OllamaHttpError>(), reason: '$code');
        expect((s as OllamaHttpError).statusCode, code);
      }
    });

    test('a web page on the port is something other than Ollama', () async {
      final c = _client((_) async => http.Response('<html></html>', 200));
      expect(await c.status(_base), isA<OllamaNotOllama>());
    });

    test('connection refused is unreachable', () async {
      final c = _client(
        (_) async => throw const SocketException('Connection refused'),
      );
      expect(await c.status(_base), isA<OllamaUnreachable>());
    });

    test('a client error is unreachable', () async {
      final c = _client((_) async => throw http.ClientException('boom'));
      expect(await c.status(_base), isA<OllamaUnreachable>());
    });

    test('a server that never answers times out as unreachable', () async {
      final c = _client(
        (_) => Completer<http.Response>().future,
        timeout: const Duration(milliseconds: 50),
      );
      expect(await c.status(_base), isA<OllamaUnreachable>());
    });
  });

  group('models', () {
    test('lists installed models from /api/tags', () async {
      final seen = <Uri>[];
      final c = _client(
        (_) async => http.Response(
          '{"models":[{"name":"b"},{"name":"a","size":3}]}',
          200,
        ),
        seen: seen,
      );
      final models = await c.models(_base);
      expect(models!.map((m) => m.name), ['a', 'b']);
      expect(seen.single.toString(), 'http://localhost:11434/api/tags');
    });

    test('names are read as utf-8 even without a charset', () async {
      final c = _client(
        (_) async => http.Response.bytes(
          utf8.encode('{"models":[{"name":"модель:1b"}]}'),
          200,
          headers: {'content-type': 'application/json'},
        ),
      );
      expect((await c.models(_base))!.single.name, 'модель:1b');
    });

    test('a TLS failure is unreachable, not an exception', () async {
      final c = _client((_) async => throw const TlsException('bad cert'));
      expect(await c.status(_base), isA<OllamaUnreachable>());
      expect(await c.models(_base), isNull);
    });

    test('null on a failed request', () async {
      expect(
        await _client((_) async => http.Response('x', 500)).models(_base),
        isNull,
      );
      expect(
        await _client((_) async => throw const SocketException('refused'))
            .models(_base),
        isNull,
      );
      expect(
        await _client(
          (_) => Completer<http.Response>().future,
          timeout: const Duration(milliseconds: 50),
        ).models(_base),
        isNull,
      );
    });
  });
}
