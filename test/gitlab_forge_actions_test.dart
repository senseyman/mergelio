import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/gitlab_forge.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

const _host = ForgeHost(
  kind: ForgeKind.gitlab,
  host: 'gitlab.com',
  owner: 'group/sub',
  repo: 'app',
);

const _project = 'https://gitlab.com/api/v4/projects/group%2Fsub%2Fapp';
const _sha = '0123456789abcdef0123456789abcdef01234567';

GitlabForge _forge(
  MockClientHandler handler, {
  ForgeToken? token = const ForgeToken('glpat-x'),
}) => GitlabForge(
  host: _host,
  http: ForgeHttp(
    kind: ForgeKind.gitlab,
    client: MockClient(handler),
    token: token,
  ),
);

({GitlabForge forge, List<http.Request> seen}) _recording({
  int Function(http.Request)? status,
  String body = '{"id": 9}',
}) {
  final seen = <http.Request>[];
  final forge = _forge((req) async {
    seen.add(req);
    return http.Response(body, status?.call(req) ?? 201);
  });
  return (forge: forge, seen: seen);
}

void main() {
  group('GitLab comment', () {
    test('posts a note on the merge request', () async {
      final r = _recording();

      await r.forge.commentOnPullRequest(7, 'Looks good');

      expect(r.seen.single.method, 'POST');
      expect(r.seen.single.url.toString(), '$_project/merge_requests/7/notes');
      expect(jsonDecode(r.seen.single.body), {'body': 'Looks good'});
    });

    test('refuses an empty note before any request', () {
      final r = _recording();

      expect(() => r.forge.commentOnPullRequest(7, ' '), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitLab reply', () {
    test('adds a note to the discussion', () async {
      final r = _recording();

      await r.forge.replyToThread(
        7,
        '6a9c1750b37d513a43987b574953fceb50b03ce7',
        'Done',
      );

      expect(
        r.seen.single.url.toString(),
        '$_project/merge_requests/7/discussions/'
        '6a9c1750b37d513a43987b574953fceb50b03ce7/notes',
      );
      expect(jsonDecode(r.seen.single.body), {'body': 'Done'});
    });

    test('refuses a discussion id that could change the URL', () {
      final r = _recording();

      for (final id in ['', '../x', 'a/b', 'a b', 'a?b', 'a#b', 'a%2F']) {
        expect(() => r.forge.replyToThread(7, id, 'x'), throwsArgumentError);
      }
      expect(r.seen, isEmpty);
    });
  });

  group('GitLab review', () {
    test('offers approve only, not request changes', () {
      // GitLab's REST API has no "request changes" verdict to submit.
      expect(_recording().forge.reviewDecisions, {ReviewDecision.approve});
    });

    test('refuses a decision it does not offer', () {
      final r = _recording();

      expect(
        () => r.forge.submitReview(
          7,
          decision: ReviewDecision.requestChanges,
          headSha: _sha,
          body: 'x',
        ),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });

    test('approves guarded by the commit on screen', () async {
      final r = _recording();

      await r.forge.submitReview(
        7,
        decision: ReviewDecision.approve,
        headSha: _sha,
      );

      expect(
        r.seen.single.url.toString(),
        '$_project/merge_requests/7/approve',
      );
      expect(jsonDecode(r.seen.single.body), {'sha': _sha});
    });

    test('an approval with text approves first, then posts the note', () async {
      final r = _recording();

      await r.forge.submitReview(
        7,
        decision: ReviewDecision.approve,
        headSha: _sha,
        body: 'Nice',
      );

      expect(r.seen.map((q) => q.url.path.split('/').last), [
        'approve',
        'notes',
      ]);
      expect(jsonDecode(r.seen[1].body), {'body': 'Nice'});
    });

    test('a note refused after the approval stood says the approval '
        'went through', () async {
      final r = _recording(
        status: (q) => q.url.path.endsWith('/notes') ? 422 : 201,
        body: '{"message": {"note": ["is too long"]}}',
      );

      await expectLater(
        r.forge.submitReview(
          7,
          decision: ReviewDecision.approve,
          headSha: _sha,
          body: 'Nice',
        ),
        throwsA(
          isA<ForgeApprovedCommentFailed>().having(
            (e) => e.cause,
            'cause',
            isA<ForgeRejected>(),
          ),
        ),
      );
      expect(r.seen, hasLength(2));
    });

    test('a refused approval posts no note', () async {
      final r = _recording(
        status: (q) => q.url.path.endsWith('/approve') ? 409 : 201,
        body: '{"message": "SHA does not match HEAD of source branch"}',
      );

      await expectLater(
        r.forge.submitReview(
          7,
          decision: ReviewDecision.approve,
          headSha: _sha,
          body: 'Nice',
        ),
        throwsA(isA<ForgeRejected>()),
      );
      expect(r.seen, hasLength(1));
    });

    test('a 401 on approve means this user may not approve', () {
      // GitLab answers 401, not 403, when the user is not an eligible
      // approver; the token itself was fine a moment ago.
      final r = _recording(status: (_) => 401);

      expect(
        r.forge.submitReview(
          7,
          decision: ReviewDecision.approve,
          headSha: _sha,
        ),
        throwsA(isA<ForgeForbidden>()),
      );
    });
  });

  group('GitLab write access', () {
    Future<ForgeWriteAccess> access(int status, Object body) =>
        _forge((req) async => http.Response(jsonEncode(body), status))
            .writeAccess();

    test('reads the scopes of the token in use', () async {
      late Uri seen;
      await _forge((req) async {
        seen = req.url;
        return http.Response('{"scopes": ["api"]}', 200);
      }).writeAccess();

      expect(
        seen.toString(),
        'https://gitlab.com/api/v4/personal_access_tokens/self',
      );
    });

    test('the api scope may write', () async {
      expect(
        await access(200, {
          'scopes': ['read_api', 'api'],
        }),
        const WriteAllowed(confirmed: true),
      );
    });

    test('read_api alone is read-only', () async {
      expect(
        await access(200, {
          'scopes': ['read_api', 'read_repository'],
        }),
        const WriteReadOnly('api'),
      );
    });

    test('an instance that will not say leaves writes enabled', () async {
      for (final status in [401, 403, 404]) {
        expect(await access(status, {}), const WriteAllowed(confirmed: false));
      }
    });

    test('no token means no writes, with no request', () async {
      var calls = 0;
      final forge = _forge((_) async {
        calls++;
        return http.Response('{}', 200);
      }, token: null);

      expect(await forge.writeAccess(), const WriteNoToken());
      expect(calls, 0);
    });

    test('an outage reaches the caller', () {
      final forge = _forge((_) async => http.Response('', 503));

      expect(forge.writeAccess(), throwsA(isA<ForgeServerFault>()));
    });
  });
}
