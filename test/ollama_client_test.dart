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

  group('chat', () {
    MockClient streaming(
      List<String> lines, {
      int status = 200,
      List<http.BaseRequest>? seen,
      Duration gap = Duration.zero,
      bool hang = false,
    }) => MockClient.streaming((req, body) async {
      seen?.add(req);
      final out = StreamController<List<int>>();
      () async {
        for (final l in lines) {
          if (gap > Duration.zero) await Future<void>.delayed(gap);
          out.add(utf8.encode('$l\n'));
        }
        if (!hang) await out.close();
      }();
      return http.StreamedResponse(out.stream, status);
    });

    const msgs = [OllamaChatMessage('user', 'hi')];

    test('streams content and sends model, messages and options', () async {
      final seen = <http.BaseRequest>[];
      final c = OllamaClient(
        streaming([
          '{"message":{"content":"Add "},"done":false}',
          '{"message":{"content":"x"},"done":false}',
          '{"done":true}',
        ], seen: seen),
      );
      final parts = await c.chat(_base, 'gemma3:4b', msgs).toList();
      expect(parts.join(), 'Add x');
      final req = seen.single as http.Request;
      expect(req.url.toString(), 'http://localhost:11434/api/chat');
      expect(req.method, 'POST');
      final body = jsonDecode(req.body) as Map;
      expect(body['model'], 'gemma3:4b');
      expect(body['stream'], isTrue);
      expect((body['messages'] as List).single, {
        'role': 'user',
        'content': 'hi',
      });
      expect((body['options'] as Map)['num_ctx'], 8192);
    });

    test('a chunk split across reads is put back together', () async {
      final c = OllamaClient(
        MockClient.streaming((req, body) async {
          final line = '{"message":{"content":"Fix"},"done":true}\n';
          return http.StreamedResponse(
            Stream.fromIterable([
              utf8.encode(line.substring(0, 10)),
              utf8.encode(line.substring(10)),
            ]),
            200,
          );
        }),
      );
      expect((await c.chat(_base, 'm', msgs).toList()).join(), 'Fix');
    });

    test('an error line becomes an error with the server text', () async {
      final c = OllamaClient(streaming(['{"error":"model not found"}']));
      await expectLater(
        c.chat(_base, 'm', msgs).toList(),
        throwsA(
          isA<OllamaChatException>().having(
            (e) => e.message,
            'message',
            'model not found',
          ),
        ),
      );
    });

    test('a non-200 reply is an error', () async {
      final c = OllamaClient(
        streaming(['{"error":"no such model"}'], status: 404),
      );
      await expectLater(
        c.chat(_base, 'm', msgs).toList(),
        throwsA(isA<OllamaChatException>()),
      );
    });

    test('a connection failure is an unreachable error', () async {
      for (final error in <Object>[
        const SocketException('x'),
        http.ClientException('Connection refused'),
      ]) {
        final c = OllamaClient(
          MockClient.streaming((_, _) async => throw error),
        );
        await expectLater(
          c.chat(_base, 'm', msgs).toList(),
          throwsA(
            isA<OllamaChatException>().having(
              (e) => e.unreachable,
              'unreachable',
              isTrue,
            ),
          ),
        );
      }
    });

    test('a server error is not called unreachable', () async {
      final c = OllamaClient(streaming(['{"error":"model not found"}']));
      await expectLater(
        c.chat(_base, 'm', msgs).toList(),
        throwsA(
          isA<OllamaChatException>().having(
            (e) => e.unreachable,
            'unreachable',
            isFalse,
          ),
        ),
      );
    });

    test('a stream that goes quiet times out', () async {
      final c = OllamaClient(
        streaming(['{"message":{"content":"A"},"done":false}'], hang: true),
        chatIdleTimeout: const Duration(milliseconds: 50),
      );
      await expectLater(
        c.chat(_base, 'm', msgs).toList(),
        throwsA(isA<OllamaChatException>()),
      );
    });

    test('a server that never starts answering times out', () async {
      final c = OllamaClient(
        MockClient.streaming(
          (_, _) => Completer<http.StreamedResponse>().future,
        ),
        chatStartTimeout: const Duration(milliseconds: 50),
      );
      await expectLater(
        c.chat(_base, 'm', msgs).toList(),
        throwsA(isA<OllamaChatException>()),
      );
    });

    test('ending without done is an error, not a short message', () async {
      final c = OllamaClient(
        streaming(['{"message":{"content":"Ad"},"done":false}']),
      );
      await expectLater(
        c.chat(_base, 'm', msgs).toList(),
        throwsA(isA<OllamaChatException>()),
      );
    });
  });
}
