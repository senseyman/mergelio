import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/github_forge.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

const _sha = '0123456789abcdef0123456789abcdef01234567';

GitHubForge _forge(
  MockClientHandler handler, {
  ForgeToken? token = const ForgeToken('ghp_x'),
}) => GitHubForge(
  host: _host,
  http: ForgeHttp(
    kind: ForgeKind.github,
    client: MockClient(handler),
    token: token,
  ),
);

/// Records every request and answers each with [status].
({GitHubForge forge, List<http.Request> seen}) _recording({
  int status = 201,
  String body = '{"id": 9}',
}) {
  final seen = <http.Request>[];
  final forge = _forge((req) async {
    seen.add(req);
    return http.Response(body, status);
  });
  return (forge: forge, seen: seen);
}

void main() {
  group('GitHub comment', () {
    test('posts to the issue comments of the pull request', () async {
      final r = _recording();

      await r.forge.commentOnPullRequest(7, 'Looks good');

      expect(r.seen, hasLength(1));
      expect(r.seen.single.method, 'POST');
      expect(r.seen.single.url.path, '/repos/o/r/issues/7/comments');
      expect(jsonDecode(r.seen.single.body), {'body': 'Looks good'});
    });

    test('refuses an empty comment before any request', () {
      final r = _recording();

      expect(
        () => r.forge.commentOnPullRequest(7, '  \n '),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });

    test('refuses a number no forge hands out', () {
      final r = _recording();

      expect(() => r.forge.commentOnPullRequest(0, 'x'), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub reply', () {
    test('replies to the root comment of the thread', () async {
      final r = _recording();

      await r.forge.replyToThread(7, '555', 'Done');

      expect(r.seen.single.url.path, '/repos/o/r/pulls/7/comments/555/replies');
      expect(jsonDecode(r.seen.single.body), {'body': 'Done'});
    });

    test('refuses a thread id that is not a GitHub comment id', () {
      // The id is spliced into the URL path; anything but digits could
      // address another endpoint under this token.
      final r = _recording();

      for (final id in ['', '12/../../x', 'abc', '1 2', '-3']) {
        expect(() => r.forge.replyToThread(7, id, 'x'), throwsArgumentError);
      }
      expect(r.seen, isEmpty);
    });

    test('refuses an empty reply', () {
      final r = _recording();

      expect(() => r.forge.replyToThread(7, '5', ''), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub review', () {
    test('offers all three decisions', () {
      expect(_recording().forge.reviewDecisions, {
        ReviewDecision.comment,
        ReviewDecision.approve,
        ReviewDecision.requestChanges,
      });
    });

    test('approves against the commit on screen', () async {
      final r = _recording();

      await r.forge.submitReview(
        7,
        decision: ReviewDecision.approve,
        headSha: _sha,
      );

      expect(r.seen.single.url.path, '/repos/o/r/pulls/7/reviews');
      expect(jsonDecode(r.seen.single.body), {
        'commit_id': _sha,
        'event': 'APPROVE',
        'body': '',
      });
    });

    test('requests changes and comments with their text', () async {
      final r = _recording();

      await r.forge.submitReview(
        7,
        decision: ReviewDecision.requestChanges,
        headSha: _sha,
        body: 'Please fix',
      );
      await r.forge.submitReview(
        7,
        decision: ReviewDecision.comment,
        headSha: _sha,
        body: 'Thoughts',
      );

      expect(jsonDecode(r.seen[0].body)['event'], 'REQUEST_CHANGES');
      expect(jsonDecode(r.seen[0].body)['body'], 'Please fix');
      expect(jsonDecode(r.seen[1].body)['event'], 'COMMENT');
    });

    test('requesting changes or commenting needs text', () {
      final r = _recording();

      for (final d in [ReviewDecision.requestChanges, ReviewDecision.comment]) {
        expect(
          () => r.forge.submitReview(7, decision: d, headSha: _sha, body: ' '),
          throwsArgumentError,
        );
      }
      expect(r.seen, isEmpty);
    });

    test('refuses a head that is not a full commit id', () {
      final r = _recording();

      for (final sha in ['', 'main', '0123abc', '${_sha}0', 'g' * 40]) {
        expect(
          () => r.forge.submitReview(
            7,
            decision: ReviewDecision.approve,
            headSha: sha,
          ),
          throwsArgumentError,
        );
      }
      expect(r.seen, isEmpty);
    });

    test('a forge refusal reaches the caller with its reason', () async {
      final r = _recording(
        status: 422,
        body: '{"errors": ["Can not approve your own pull request"]}',
      );

      await expectLater(
        r.forge.submitReview(
          7,
          decision: ReviewDecision.approve,
          headSha: _sha,
        ),
        throwsA(
          isA<ForgeRejected>().having(
            (e) => e.reason,
            'reason',
            'Can not approve your own pull request',
          ),
        ),
      );
    });
  });

  group('GitHub write access', () {
    Future<ForgeWriteAccess> access(
      Map<String, String> headers, {
      bool private = false,
    }) => _forge(
      (req) async => http.Response(
        jsonEncode({'private': private}),
        200,
        headers: headers,
      ),
    ).writeAccess();

    test('a classic token with repo scope may write', () async {
      expect(
        await access({'x-oauth-scopes': 'read:org, repo'}),
        const WriteAllowed(confirmed: true),
      );
    });

    test('public_repo is enough on a public repository only', () async {
      expect(
        await access({'x-oauth-scopes': 'public_repo'}),
        const WriteAllowed(confirmed: true),
      );
      expect(
        await access({'x-oauth-scopes': 'public_repo'}, private: true),
        const WriteReadOnly('repo'),
      );
    });

    test('a classic token without a write scope is read-only', () async {
      expect(
        await access({'x-oauth-scopes': 'read:org'}),
        const WriteReadOnly('public_repo'),
      );
      expect(
        await access({'x-oauth-scopes': ''}),
        const WriteReadOnly('public_repo'),
      );
    });

    test('a token that reports no scopes cannot be checked ahead', () async {
      // Fine-grained tokens and app tokens send no scope header at all.
      expect(await access(const {}), const WriteAllowed(confirmed: false));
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

    test('reads the repository itself', () async {
      late Uri seen;
      await _forge((req) async {
        seen = req.url;
        return http.Response('{}', 200);
      }).writeAccess();

      expect(seen.path, '/repos/o/r');
    });

    test('a failing read reaches the caller', () {
      final forge = _forge((_) async => http.Response('', 503));

      expect(forge.writeAccess(), throwsA(isA<ForgeServerFault>()));
    });
  });
}
