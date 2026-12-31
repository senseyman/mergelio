import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

void main() {
  group('getHandingOff', () {
    final api = Uri.parse(
      'https://api.github.com/repos/o/r/actions/jobs/7/logs',
    );
    final blob = Uri.parse('https://blob.example.net/logs/7?sig=abc');

    ForgeHttp transport(MockClient client) => ForgeHttp(
      kind: ForgeKind.github,
      client: client,
      token: const ForgeToken('ghp_secret'),
    );

    test('follows one redirect, without the token', () async {
      final seen = <http.BaseRequest>[];
      final forge = transport(
        MockClient((req) async {
          seen.add(req);
          if (req.url == api) {
            return http.Response('', 302, headers: {'location': '$blob'});
          }
          return http.Response('the log', 200);
        }),
      );

      expect(await forge.getHandingOff(api), 'the log');
      expect(seen.map((r) => r.url), [api, blob]);
      expect(seen.first.headers['Authorization'], 'Bearer ghp_secret');
      expect(
        seen.last.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
    });

    test('a log stored without a charset is read as UTF-8', () async {
      final forge = transport(
        MockClient((req) async {
          if (req.url == api) {
            return http.Response('', 302, headers: {'location': '$blob'});
          }
          return http.Response.bytes(
            utf8.encode('\uFEFFerror: café ✓\n'),
            200,
            headers: {'content-type': 'text/plain'},
          );
        }),
      );
      expect(await forge.getHandingOff(api), 'error: café ✓\n');
    });

    test('an answer without a redirect is read as it is', () async {
      final forge = transport(MockClient((_) async => http.Response('x', 200)));
      expect(await forge.getHandingOff(api), 'x');
    });

    test('a redirect to plain http is refused', () async {
      final forge = transport(
        MockClient(
          (req) async => req.url == api
              ? http.Response('', 302, headers: {'location': 'http://e.net/x'})
              : http.Response('leaked', 200),
        ),
      );
      await expectLater(
        forge.getHandingOff(api),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('a redirect without a location is refused', () async {
      final forge = transport(MockClient((_) async => http.Response('', 302)));
      await expectLater(
        forge.getHandingOff(api),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('a second redirect is not followed', () async {
      final forge = transport(
        MockClient(
          (req) async => http.Response(
            '',
            302,
            headers: {
              'location': req.url == api ? '$blob' : 'https://third.net/x',
            },
          ),
        ),
      );
      await expectLater(
        forge.getHandingOff(api),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('a log that is gone reads as not visible', () async {
      final forge = transport(MockClient((_) async => http.Response('', 410)));
      await expectLater(forge.getHandingOff(api), throwsA(isA<ForgeError>()));
    });
  });
}
