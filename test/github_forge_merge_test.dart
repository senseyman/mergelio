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

/// Answers each request from [route], recording it.
({GitHubForge forge, List<http.Request> seen}) _forge(
  http.Response Function(http.Request) route,
) {
  final seen = <http.Request>[];
  final forge = GitHubForge(
    host: _host,
    http: ForgeHttp(
      kind: ForgeKind.github,
      client: MockClient((req) async {
        seen.add(req);
        return route(req);
      }),
      token: const ForgeToken('ghp_x'),
    ),
  );
  return (forge: forge, seen: seen);
}

http.Response _json(Object body, [int status = 200]) =>
    http.Response(jsonEncode(body), status);

void main() {
  group('GitHub merge methods', () {
    test('offers what the repository allows', () async {
      final r = _forge(
        (_) => _json({
          'allow_merge_commit': false,
          'allow_squash_merge': true,
          'allow_rebase_merge': true,
        }),
      );

      expect(await r.forge.mergeMethods(), {
        MergeMethod.squash,
        MergeMethod.rebase,
      });
      expect(r.seen.single.url.path, '/repos/o/r');
    });

    test('a setting the token cannot see counts as allowed', () async {
      // GitHub hides these fields from a token without push access; the
      // forge itself refuses a method it does not allow.
      final r = _forge((_) => _json({'allow_squash_merge': false}));

      expect(await r.forge.mergeMethods(), {
        MergeMethod.merge,
        MergeMethod.rebase,
      });
    });
  });

  group('GitHub merge', () {
    test('merges with the method and the reviewed head', () async {
      final r = _forge((_) => _json({'merged': true}));

      await r.forge.mergePullRequest(
        7,
        method: MergeMethod.squash,
        headSha: _sha,
      );

      final req = r.seen.single;
      expect(req.method, 'PUT');
      expect(req.url.path, '/repos/o/r/pulls/7/merge');
      expect(jsonDecode(req.body), {'sha': _sha, 'merge_method': 'squash'});
    });

    test('spells every method the way GitHub does', () async {
      final r = _forge((_) => _json({'merged': true}));

      for (final m in MergeMethod.values) {
        await r.forge.mergePullRequest(7, method: m, headSha: _sha);
      }

      expect(
        [for (final q in r.seen) jsonDecode(q.body)['merge_method']],
        ['merge', 'squash', 'rebase'],
      );
    });

    test('a moved head is refused with the forge reason', () async {
      final r = _forge(
        (_) => _json({'message': 'Head branch was modified.'}, 409),
      );

      await expectLater(
        r.forge.mergePullRequest(7, method: MergeMethod.merge, headSha: _sha),
        throwsA(
          isA<ForgeRejected>().having(
            (e) => e.reason,
            'reason',
            'Head branch was modified.',
          ),
        ),
      );
    });

    test('refuses a head that is not a full commit id, or a bad number', () {
      final r = _forge((_) => _json({}));

      expect(
        () => r.forge.mergePullRequest(
          7,
          method: MergeMethod.merge,
          headSha: 'main',
        ),
        throwsArgumentError,
      );
      expect(
        () => r.forge.mergePullRequest(
          0,
          method: MergeMethod.merge,
          headSha: _sha,
        ),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub close and reopen', () {
    test('closes and reopens by state', () async {
      final r = _forge((_) => _json({}));

      await r.forge.setPullRequestOpen(7, open: false);
      await r.forge.setPullRequestOpen(7, open: true);

      expect(r.seen.map((q) => q.method), ['PATCH', 'PATCH']);
      expect(r.seen.first.url.path, '/repos/o/r/pulls/7');
      expect(jsonDecode(r.seen[0].body), {'state': 'closed'});
      expect(jsonDecode(r.seen[1].body), {'state': 'open'});
    });

    test('refuses a bad number', () {
      final r = _forge((_) => _json({}));

      expect(
        () => r.forge.setPullRequestOpen(-1, open: false),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub re-run failed checks', () {
    Map<String, Object?> run(int id, String status, String? conclusion) => {
      'id': id,
      'status': status,
      'conclusion': conclusion,
    };

    test('re-runs the failed jobs of each failed run on the head', () async {
      final r = _forge((req) {
        if (req.method == 'GET') {
          return _json({
            'workflow_runs': [
              run(11, 'completed', 'failure'),
              run(12, 'completed', 'success'),
              run(13, 'in_progress', null),
              run(14, 'completed', 'timed_out'),
              run(15, 'completed', 'startup_failure'),
              run(16, 'completed', 'skipped'),
              // Already queued again: asking for another re-run is refused,
              // and would stop the ones after it.
              run(17, 'queued', 'failure'),
            ],
          });
        }
        return http.Response('', 201);
      });

      expect(
        await r.forge.rerunFailedChecks(_sha),
        const RerunResult(started: 3, refused: 0),
      );

      final get = r.seen.first;
      expect(get.url.path, '/repos/o/r/actions/runs');
      expect(get.url.queryParameters['head_sha'], _sha);
      expect(
        [for (final q in r.seen.skip(1)) '${q.method} ${q.url.path}'],
        [
          'POST /repos/o/r/actions/runs/11/rerun-failed-jobs',
          'POST /repos/o/r/actions/runs/14/rerun-failed-jobs',
          'POST /repos/o/r/actions/runs/15/rerun-failed-jobs',
        ],
      );
    });

    test('nothing failed means nothing is sent', () async {
      final r = _forge(
        (_) => _json({
          'workflow_runs': [run(12, 'completed', 'success')],
        }),
      );

      expect(
        await r.forge.rerunFailedChecks(_sha),
        const RerunResult(started: 0, refused: 0),
      );
      expect(r.seen, hasLength(1));
    });

    test('a run id that is not a number is skipped', () async {
      final r = _forge((req) {
        if (req.method == 'GET') {
          return _json({
            'workflow_runs': [
              {'id': '1/../x', 'status': 'completed', 'conclusion': 'failure'},
            ],
          });
        }
        return http.Response('', 201);
      });

      expect(
        await r.forge.rerunFailedChecks(_sha),
        const RerunResult(started: 0, refused: 0),
      );
      expect(r.seen, hasLength(1));
    });

    test('refuses a head that is not a full commit id', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.rerunFailedChecks('main'), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub re-run when some runs refuse', () {
    http.Response route(http.Request req, Set<String> refuse) {
      if (req.method == 'GET') {
        return _json({
          'workflow_runs': [
            {'id': 11, 'status': 'completed', 'conclusion': 'failure'},
            {'id': 14, 'status': 'completed', 'conclusion': 'failure'},
          ],
        });
      }
      return refuse.any(req.url.path.contains)
          ? _json({'message': 'Unable to re-run this workflow run'}, 403)
          : http.Response('', 201);
    }

    test(
      'one refused run does not stop the rest, and is not counted',
      () async {
        final r = _forge((req) => route(req, {'/11/'}));

        expect(
          await r.forge.rerunFailedChecks(_sha),
          const RerunResult(started: 1, refused: 1),
        );
        expect(r.seen, hasLength(3));
      },
    );

    test('when every run refuses, the refusal reaches the caller', () {
      final r = _forge((req) => route(req, {'/11/', '/14/'}));

      expect(r.forge.rerunFailedChecks(_sha), throwsA(isA<ForgeForbidden>()));
    });
  });

  test('GitHub re-run reads every page of runs on the head', () async {
    final page2 =
        'https://api.github.com/repos/o/r/actions/runs?head_sha=$_sha&page=2';
    final r = _forge((req) {
      if (req.method == 'POST') return http.Response('', 201);
      if (req.url.queryParameters['page'] == '2') {
        return _json({
          'workflow_runs': [
            {'id': 99, 'status': 'completed', 'conclusion': 'failure'},
          ],
        });
      }
      return http.Response(
        jsonEncode({
          'workflow_runs': [
            {'id': 1, 'status': 'completed', 'conclusion': 'success'},
          ],
        }),
        200,
        headers: {'link': '<$page2>; rel="next"'},
      );
    });

    expect(
      await r.forge.rerunFailedChecks(_sha),
      const RerunResult(started: 1, refused: 0),
    );
    expect(r.seen.first.url.queryParameters['per_page'], '100');
    expect(
      r.seen.last.url.path,
      '/repos/o/r/actions/runs/99/rerun-failed-jobs',
    );
  });

  test('GitHub re-run follows no page on another host', () async {
    final r = _forge((req) {
      if (req.method == 'POST') return http.Response('', 201);
      return http.Response(
        jsonEncode({'workflow_runs': []}),
        200,
        headers: {'link': '<https://evil.example/runs?page=2>; rel="next"'},
      );
    });

    await r.forge.rerunFailedChecks(_sha);

    expect(r.seen, hasLength(1));
  });
}
