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

({GitlabForge forge, List<http.Request> seen}) _forge(
  http.Response Function(http.Request) route,
) {
  final seen = <http.Request>[];
  final forge = GitlabForge(
    host: _host,
    http: ForgeHttp(
      kind: ForgeKind.gitlab,
      client: MockClient((req) async {
        seen.add(req);
        return route(req);
      }),
      token: const ForgeToken('glpat-x'),
    ),
  );
  return (forge: forge, seen: seen);
}

http.Response _json(Object body, [int status = 200]) =>
    http.Response(jsonEncode(body), status);

void main() {
  group('GitLab merge methods', () {
    Future<Set<MergeMethod>> methods(Object? squashOption) =>
        _forge((_) => _json({'squash_option': squashOption})).forge
            .mergeMethods();

    test(
      'merge and squash unless squashing is ruled out or required',
      () async {
        expect(await methods('default_off'), {
          MergeMethod.merge,
          MergeMethod.squash,
        });
        expect(await methods('default_on'), {
          MergeMethod.merge,
          MergeMethod.squash,
        });
        expect(await methods('never'), {MergeMethod.merge});
        expect(await methods('always'), {MergeMethod.squash});
      },
    );

    test('an instance that does not say offers both', () async {
      expect(await methods(null), {MergeMethod.merge, MergeMethod.squash});
    });

    test('reads the project', () async {
      final r = _forge((_) => _json({}));

      await r.forge.mergeMethods();

      expect(r.seen.single.url.toString(), _project);
    });
  });

  group('GitLab merge', () {
    test('merges with the reviewed head and the squash choice', () async {
      final r = _forge((_) => _json({'state': 'merged'}));

      await r.forge.mergePullRequest(
        7,
        method: MergeMethod.squash,
        headSha: _sha,
      );
      await r.forge.mergePullRequest(
        7,
        method: MergeMethod.merge,
        headSha: _sha,
      );

      expect(r.seen.first.method, 'PUT');
      expect(r.seen.first.url.toString(), '$_project/merge_requests/7/merge');
      expect(jsonDecode(r.seen[0].body), {'sha': _sha, 'squash': true});
      expect(jsonDecode(r.seen[1].body), {'sha': _sha, 'squash': false});
    });

    test('has no rebase to offer, and refuses one', () {
      final r = _forge((_) => _json({}));

      expect(
        () => r.forge.mergePullRequest(
          7,
          method: MergeMethod.rebase,
          headSha: _sha,
        ),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });

    test('a branch that cannot be merged is refused with the reason', () {
      final r = _forge(
        (_) => _json({'message': 'Branch cannot be merged'}, 406),
      );

      expect(
        r.forge.mergePullRequest(7, method: MergeMethod.merge, headSha: _sha),
        throwsA(
          isA<ForgeRejected>().having(
            (e) => e.reason,
            'reason',
            'Branch cannot be merged',
          ),
        ),
      );
    });

    test('a 401 on merge means this user may not merge', () {
      final r = _forge((_) => _json({}, 401));

      expect(
        r.forge.mergePullRequest(7, method: MergeMethod.merge, headSha: _sha),
        throwsA(isA<ForgeForbidden>()),
      );
    });
  });

  group('GitLab close and reopen', () {
    test('uses a state event', () async {
      final r = _forge((_) => _json({}));

      await r.forge.setPullRequestOpen(7, open: false);
      await r.forge.setPullRequestOpen(7, open: true);

      expect(r.seen.first.method, 'PUT');
      expect(r.seen.first.url.toString(), '$_project/merge_requests/7');
      expect(jsonDecode(r.seen[0].body), {'state_event': 'close'});
      expect(jsonDecode(r.seen[1].body), {'state_event': 'reopen'});
    });
  });

  group('GitLab re-run failed checks', () {
    test('retries the newest pipeline per ref when it failed, not one '
        'that was cancelled', () async {
      final r = _forge((req) {
        if (req.method == 'GET') {
          return _json([
            {'id': 30, 'ref': 'feature', 'status': 'failed'},
            {'id': 20, 'ref': 'feature', 'status': 'success'},
            {
              'id': 31,
              'ref': 'refs/merge-requests/7/head',
              'status': 'success',
            },
            {'id': 25, 'ref': 'refs/merge-requests/7/head', 'status': 'failed'},
            {'id': 40, 'ref': 'other', 'status': 'canceled'},
          ]);
        }
        return http.Response('{}', 201);
      });

      expect(
        await r.forge.rerunFailedChecks(_sha),
        const RerunResult(started: 1, refused: 0),
      );

      expect(r.seen.first.url.path, endsWith('/pipelines'));
      expect(r.seen.first.url.queryParameters['sha'], _sha);
      expect(
        [for (final q in r.seen.skip(1)) '${q.method} ${q.url.path}'],
        ['POST /api/v4/projects/group%2Fsub%2Fapp/pipelines/30/retry'],
      );
    });

    test('nothing failed means nothing is sent', () async {
      final r = _forge(
        (_) => _json([
          {'id': 30, 'ref': 'feature', 'status': 'running'},
        ]),
      );

      expect(
        await r.forge.rerunFailedChecks(_sha),
        const RerunResult(started: 0, refused: 0),
      );
      expect(r.seen, hasLength(1));
    });
  });

  test('GitLab: one refused retry does not stop the rest', () async {
    final r = _forge((req) {
      if (req.method == 'GET') {
        return _json([
          {'id': 30, 'ref': 'a', 'status': 'failed'},
          {'id': 40, 'ref': 'b', 'status': 'failed'},
        ]);
      }
      return req.url.path.contains('/30/')
          ? _json({'message': 'Pipeline cannot be retried'}, 422)
          : http.Response('{}', 201);
    });

    expect(
      await r.forge.rerunFailedChecks(_sha),
      const RerunResult(started: 1, refused: 1),
    );
    expect(r.seen, hasLength(3));
  });

  test('GitLab re-run reads every page of pipelines on the head', () async {
    final page2 = '$_project/pipelines?sha=$_sha&per_page=100&page=2';
    final r = _forge((req) {
      if (req.method == 'POST') return http.Response('{}', 201);
      if (req.url.queryParameters['page'] == '2') {
        return _json([
          {'id': 50, 'ref': 'late', 'status': 'failed'},
        ]);
      }
      return http.Response(
        jsonEncode([
          {'id': 30, 'ref': 'a', 'status': 'success'},
        ]),
        200,
        headers: {'link': '<$page2>; rel="next"'},
      );
    });

    expect(
      await r.forge.rerunFailedChecks(_sha),
      const RerunResult(started: 1, refused: 0),
    );
    expect(r.seen.first.url.queryParameters['per_page'], '100');
    expect(r.seen.last.url.path, endsWith('/pipelines/50/retry'));
  });
}
