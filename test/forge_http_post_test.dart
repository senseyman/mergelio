import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

final _url = Uri.parse('https://api.github.com/repos/o/r/issues/1/comments');

ForgeHttp _http(
  MockClientHandler handler, {
  ForgeKind kind = ForgeKind.github,
  ForgeToken? token = const ForgeToken('ghp_secretvalue'),
}) => ForgeHttp(kind: kind, client: MockClient(handler), token: token);

void main() {
  group('ForgeHttp.post', () {
    test('sends a JSON body with the token and the forge headers', () async {
      late http.Request seen;
      final forge = _http((req) async {
        seen = req;
        return http.Response('{"id": 1}', 201);
      });

      final response = await forge.post(_url, {'body': 'hi'});

      expect(seen.method, 'POST');
      expect(seen.headers['authorization'], 'Bearer ghp_secretvalue');
      expect(seen.headers['accept'], 'application/vnd.github+json');
      expect(seen.headers['content-type'], startsWith('application/json'));
      expect(jsonDecode(seen.body), {'body': 'hi'});
      expect(response.status, 201);
    });

    test('uses the GitLab token header for GitLab', () async {
      late http.Request seen;
      final forge = _http(
        (req) async {
          seen = req;
          return http.Response('{}', 201);
        },
        kind: ForgeKind.gitlab,
        token: const ForgeToken('glpat-x'),
      );

      await forge.post(Uri.parse('https://gitlab.com/api/v4/x'), const {});

      expect(seen.headers['private-token'], 'glpat-x');
      expect(seen.headers.containsKey('authorization'), isFalse);
    });

    test('never follows a redirect', () async {
      late http.Request seen;
      final forge = _http((req) async {
        seen = req;
        return http.Response('', 201);
      });

      await forge.post(_url, const {});

      expect(seen.followRedirects, isFalse);
    });

    test('treats a redirect answer as an error, not a success', () async {
      final forge = _http((_) async => http.Response('', 307));

      await expectLater(
        forge.post(_url, const {}),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('refuses a non-https URL without calling the client', () async {
      var calls = 0;
      final forge = _http((_) async {
        calls++;
        return http.Response('', 201);
      });

      await expectLater(
        forge.post(Uri.parse('http://api.github.com/x'), const {}),
        throwsA(isA<ForgeMalformed>()),
      );
      expect(calls, 0);
    });

    test('refuses to write without a token, before any request', () async {
      var calls = 0;
      final forge = _http((_) async {
        calls++;
        return http.Response('', 201);
      }, token: null);

      await expectLater(
        forge.post(_url, const {}),
        throwsA(isA<ForgeUnauthenticated>()),
      );
      expect(calls, 0);
    });

    test('a 403 that is not a spent limit means the token may not write', () {
      final forge = _http((_) async => http.Response('{}', 403));

      expect(forge.post(_url, const {}), throwsA(isA<ForgeForbidden>()));
    });

    test('a 403 with the limit spent is still a rate limit', () {
      final forge = _http(
        (_) async => http.Response(
          '{}',
          403,
          headers: {'x-ratelimit-remaining': '0', 'x-ratelimit-reset': '1'},
        ),
      );

      expect(forge.post(_url, const {}), throwsA(isA<ForgeRateLimited>()));
    });

    test('a 401 is an unaccepted token', () {
      final forge = _http((_) async => http.Response('{}', 401));

      expect(forge.post(_url, const {}), throwsA(isA<ForgeUnauthenticated>()));
    });

    for (final status in [405, 406, 409, 422]) {
      test('a $status is a refusal carrying the forge reason', () async {
        final forge = _http(
          (_) async => http.Response('{"message": "Nope"}', status),
        );

        final error = await forge
            .post(_url, const {})
            .then<Object?>((_) => null, onError: (Object e) => e);

        expect(error, isA<ForgeRejected>());
        final rejected = error! as ForgeRejected;
        expect(rejected.status, status);
        expect(rejected.reason, 'Nope');
      });
    }

    test('a 5xx is a server fault', () {
      final forge = _http((_) async => http.Response('', 502));

      expect(forge.post(_url, const {}), throwsA(isA<ForgeServerFault>()));
    });

    test('never puts the token in an error it throws', () async {
      final forge = _http((_) async => throw const SocketException('down'));

      final error = await forge
          .post(_url, const {})
          .then<Object?>((_) => null, onError: (Object e) => e);

      expect(error, isA<ForgeOffline>());
      expect(error.toString(), isNot(contains('ghp_secretvalue')));
    });
  });

  group('forgeRejectionReason', () {
    test('prefers GitHub error details over the generic message', () {
      expect(
        forgeRejectionReason(
          '{"message": "Unprocessable Entity", '
          '"errors": ["Can not request changes on your own pull request"]}',
        ),
        'Can not request changes on your own pull request',
      );
    });

    test('reads a GitHub error detail given as an object', () {
      expect(
        forgeRejectionReason(
          '{"message": "Validation Failed", '
          '"errors": [{"resource": "Issue", "message": "body is too long"}]}',
        ),
        'body is too long',
      );
    });

    test('reads GitLab message forms', () {
      expect(
        forgeRejectionReason('{"message": "SHA does not match"}'),
        'SHA does not match',
      );
      expect(forgeRejectionReason('{"message": ["first", "second"]}'), 'first');
      expect(
        forgeRejectionReason('{"message": {"note": ["can\'t be blank"]}}'),
        "note can't be blank",
      );
      expect(
        forgeRejectionReason('{"error": "insufficient_scope"}'),
        'insufficient_scope',
      );
    });

    test('is empty for a body it cannot read', () {
      expect(forgeRejectionReason(''), '');
      expect(forgeRejectionReason('<html>'), '');
      expect(forgeRejectionReason('[]'), '');
    });

    test('keeps one short line', () {
      final reason = forgeRejectionReason(
        jsonEncode({'message': 'a\nb ${'x' * 500}'}),
      );
      expect(reason, isNot(contains('\n')));
      expect(reason.length, lessThanOrEqualTo(200));
    });
  });

  group('ForgeHttp.put and patch', () {
    for (final (name, send) in [
      ('PUT', (ForgeHttp h, Uri u) => h.put(u, {'a': 1})),
      ('PATCH', (ForgeHttp h, Uri u) => h.patch(u, {'a': 1})),
    ]) {
      test('$name sends its method and JSON body without redirects', () async {
        late http.Request seen;
        final forge = _http((req) async {
          seen = req;
          return http.Response('{}', 200);
        });

        await send(forge, _url);

        expect(seen.method, name);
        expect(seen.followRedirects, isFalse);
        expect(seen.headers['authorization'], 'Bearer ghp_secretvalue');
        expect(jsonDecode(seen.body), {'a': 1});
      });

      test('$name refuses without a token or over http', () async {
        var calls = 0;
        final noToken = _http((_) async {
          calls++;
          return http.Response('{}', 200);
        }, token: null);
        final any = _http((_) async {
          calls++;
          return http.Response('{}', 200);
        });

        await expectLater(
          send(noToken, _url),
          throwsA(isA<ForgeUnauthenticated>()),
        );
        await expectLater(
          send(any, Uri.parse('http://api.github.com/x')),
          throwsA(isA<ForgeMalformed>()),
        );
        expect(calls, 0);
      });

      test('$name maps failures the way a write means them', () {
        final forge = _http(
          (_) async => http.Response('{"message": "Head moved"}', 409),
        );

        expect(
          send(forge, _url),
          throwsA(
            isA<ForgeRejected>().having((e) => e.reason, 'r', 'Head moved'),
          ),
        );
      });
    }
  });
}
