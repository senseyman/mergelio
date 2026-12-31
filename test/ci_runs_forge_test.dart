import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/github_forge.dart';
import 'package:mergelio/data/forge/github_parse.dart';
import 'package:mergelio/data/forge/gitlab_forge.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';

const _gh = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);
const _gl = ForgeHost(
  kind: ForgeKind.gitlab,
  host: 'gitlab.com',
  owner: 'group/sub',
  repo: 'app',
);
const _sha = '0123456789abcdef0123456789abcdef01234567';

GitHubForge github(MockClient c) => GitHubForge(
  host: _gh,
  http: ForgeHttp(kind: ForgeKind.github, client: c),
);
GitlabForge gitlab(MockClient c) => GitlabForge(
  host: _gl,
  http: ForgeHttp(kind: ForgeKind.gitlab, client: c),
);

final _checkRuns = jsonEncode({
  'total_count': 4,
  'check_runs': [
    {
      'id': 11,
      'name': 'test (ubuntu)',
      'status': 'completed',
      'conclusion': 'failure',
      'started_at': '2026-12-30T10:00:00Z',
      'completed_at': '2026-12-30T10:03:30Z',
      'output': {'title': '3 tests failed'},
      'html_url': 'https://github.com/o/r/actions/runs/500/job/11',
      'app': {'slug': 'github-actions', 'name': 'GitHub Actions'},
      'check_suite': {'id': 900},
    },
    {
      'id': 12,
      'name': 'lint',
      'status': 'in_progress',
      'conclusion': null,
      'started_at': '2026-12-30T10:00:00Z',
      'html_url': 'https://github.com/o/r/actions/runs/500/job/12',
      'app': {'slug': 'github-actions', 'name': 'GitHub Actions'},
      'check_suite': {'id': 900},
    },
    {
      'id': 13,
      'name': 'build',
      'status': 'completed',
      'conclusion': 'success',
      'html_url': 'https://github.com/o/r/actions/runs/501/job/13',
      'app': {'slug': 'github-actions', 'name': 'GitHub Actions'},
      'check_suite': {'id': 901},
    },
    {
      'id': 14,
      'name': 'coverage',
      'status': 'completed',
      'conclusion': 'success',
      'details_url': 'https://codecov.io/x',
      'app': {'slug': 'codecov', 'name': 'Codecov'},
      'check_suite': {'id': 902},
    },
  ],
});

final _workflowRuns = jsonEncode({
  'workflow_runs': [
    {
      'id': 500,
      'name': 'CI',
      'check_suite_id': 900,
      'html_url': 'https://github.com/o/r/actions/runs/500',
    },
    {
      'id': 501,
      'name': 'Release',
      'check_suite_id': 901,
      'html_url': 'https://github.com/o/r/actions/runs/501',
    },
  ],
});

final _statuses = jsonEncode({
  'statuses': [
    {
      'id': 77,
      'context': 'ci/jenkins',
      'state': 'success',
      'target_url': 'https://jenkins.example/1',
    },
  ],
});

void main() {
  group('GitHub ciRuns', () {
    MockClient answering(List<Uri> seen) => MockClient((req) async {
      seen.add(req.url);
      final p = req.url.path;
      if (p.endsWith('/check-runs')) return http.Response(_checkRuns, 200);
      if (p.endsWith('/actions/runs')) return http.Response(_workflowRuns, 200);
      if (p.endsWith('/status')) return http.Response(_statuses, 200);
      return http.Response('', 404);
    });

    test(
      'groups check runs by workflow run, then app, then statuses',
      () async {
        final runs = await github(answering([])).ciRuns(_sha);

        expect(runs.map((r) => r.name), ['CI', 'Release', 'Codecov', '']);
        expect(runs.last.id, kStatusesRunId);
        final ci = runs.first;
        expect(ci.id, '500');
        expect(ci.webUrl, Uri.parse('https://github.com/o/r/actions/runs/500'));
        expect(ci.state, CheckState.failure);
        expect(ci.jobs.map((j) => j.name), ['lint', 'test (ubuntu)']);
        final job = ci.jobs[1];
        expect(job.id, '11');
        expect(job.hint, '3 tests failed');
        expect(job.state, CheckState.failure);
        expect(job.hasLog, isTrue);
        expect(job.finishedAt!.difference(job.startedAt!).inSeconds, 210);
        expect(ci.jobs.first.state, CheckState.running);
        expect(runs[2].jobs.single.hasLog, isFalse, reason: 'third-party app');
        expect(runs[2].jobs.single.webUrl, Uri.parse('https://codecov.io/x'));
        expect(runs[3].jobs.single.name, 'ci/jenkins');
        expect(runs[3].jobs.single.hasLog, isFalse);
      },
    );

    test('check runs past the first page are read too', () async {
      String page(int from) => jsonEncode({
        'check_runs': [
          for (var i = from; i < from + 2; i++)
            {
              'id': i,
              'name': 'job $i',
              'status': 'completed',
              'conclusion': 'success',
              'app': {'slug': 'github-actions', 'name': 'GitHub Actions'},
              'check_suite': {'id': 900},
            },
        ],
      });
      final forge = github(
        MockClient((req) async {
          final p = req.url.path;
          if (p.endsWith('/check-runs')) {
            final n = int.parse(req.url.queryParameters['page'] ?? '1');
            final next = req.url.replace(
              queryParameters: {...req.url.queryParameters, 'page': '${n + 1}'},
            );
            return http.Response(
              page(n * 10),
              200,
              headers: n < 3 ? {'link': '<$next>; rel="next"'} : {},
            );
          }
          return http.Response('{}', 200);
        }),
      );

      final runs = await forge.ciRuns(_sha);

      expect(runs.single.jobs.map((j) => j.name), [
        'job 10',
        'job 11',
        'job 20',
        'job 21',
        'job 30',
        'job 31',
      ]);
    });

    test('costs three requests, all for this commit', () async {
      final seen = <Uri>[];
      await github(answering(seen)).ciRuns(_sha);

      expect(seen, hasLength(3));
      expect(
        seen.map((u) => u.path),
        containsAll([
          '/repos/o/r/commits/$_sha/check-runs',
          '/repos/o/r/commits/$_sha/status',
          '/repos/o/r/actions/runs',
        ]),
      );
      final actions = seen.firstWhere((u) => u.path.endsWith('/actions/runs'));
      expect(actions.queryParameters['head_sha'], _sha);
    });

    test('a commit with no CI has no runs', () async {
      final forge = github(MockClient((_) async => http.Response('{}', 200)));
      expect(await forge.ciRuns(_sha), isEmpty);
    });

    test('actions switched off still lists the check runs', () async {
      final forge = github(
        MockClient((req) async {
          if (req.url.path.endsWith('/actions/runs')) {
            return http.Response('', 404);
          }
          if (req.url.path.endsWith('/check-runs')) {
            return http.Response(_checkRuns, 200);
          }
          return http.Response('{}', 200);
        }),
      );
      final runs = await forge.ciRuns(_sha);
      // Without the workflow names the suites stand under their app.
      expect(runs.map((r) => r.name), contains('GitHub Actions'));
    });

    test('a workflow whose check runs cannot be read lists its jobs', () async {
      // A token allowed Actions but not Checks, or a commit past the check
      // runs' page: the workflow runs still say what ran.
      final seen = <String>[];
      final forge = github(
        MockClient((req) async {
          seen.add(req.url.path);
          final p = req.url.path;
          if (p.endsWith('/check-runs')) return http.Response('', 403);
          if (p.endsWith('/actions/runs')) {
            return http.Response(_workflowRuns, 200);
          }
          if (p.endsWith('/actions/runs/500/jobs')) {
            return http.Response(
              jsonEncode({
                'jobs': [
                  {
                    'id': 11,
                    'name': 'test',
                    'status': 'completed',
                    'conclusion': 'failure',
                    'started_at': '2026-12-30T10:00:00Z',
                    'completed_at': '2026-12-30T10:01:00Z',
                    'html_url':
                        'https://github.com/o/r/actions/runs/500/job/11',
                  },
                ],
              }),
              200,
            );
          }
          if (p.endsWith('/actions/runs/501/jobs')) {
            return http.Response(jsonEncode({'jobs': []}), 200);
          }
          return http.Response('{}', 200);
        }),
      );

      final runs = await forge.ciRuns(_sha);

      expect(runs.map((r) => r.name), ['CI', 'Release']);
      expect(runs.first.jobs.single.name, 'test');
      expect(runs.first.jobs.single.hasLog, isTrue);
      expect(runs.first.state, CheckState.failure);
      final jobsRead = seen.where((p) => p.endsWith('/jobs')).toList()..sort();
      expect(jobsRead, [
        '/repos/o/r/actions/runs/500/jobs',
        '/repos/o/r/actions/runs/501/jobs',
      ]);
    });

    test(
      'workflows already covered by check runs cost no more reads',
      () async {
        final seen = <String>[];
        final forge = github(
          MockClient((req) async {
            seen.add(req.url.path);
            final p = req.url.path;
            if (p.endsWith('/check-runs')) {
              return http.Response(_checkRuns, 200);
            }
            if (p.endsWith('/actions/runs')) {
              return http.Response(_workflowRuns, 200);
            }
            return http.Response('{}', 200);
          }),
        );
        await forge.ciRuns(_sha);
        expect(seen, hasLength(3));
      },
    );

    test(
      'a revision that is not a sha is refused before any request',
      () async {
        var calls = 0;
        final forge = github(
          MockClient((_) async {
            calls++;
            return http.Response('{}', 200);
          }),
        );
        await expectLater(forge.ciRuns('../x'), throwsA(isA<ForgeMalformed>()));
        expect(calls, 0);
      },
    );
  });

  group('GitHub jobLog', () {
    test('reads the job log through its hand-off', () async {
      final seen = <Uri>[];
      final forge = github(
        MockClient((req) async {
          seen.add(req.url);
          if (req.url.host == 'api.github.com') {
            return http.Response(
              '',
              302,
              headers: {'location': 'https://logs.example/7'},
            );
          }
          return http.Response('line\n', 200);
        }),
      );

      final log = await forge.jobLog('7');

      expect(log, const JobLog(text: 'line\n'));
      expect(seen.first.path, '/repos/o/r/actions/jobs/7/logs');
    });

    test('a long log keeps its end', () async {
      final forge = github(
        MockClient(
          (req) async => req.url.host == 'api.github.com'
              ? http.Response(
                  '',
                  302,
                  headers: {'location': 'https://logs.example/7'},
                )
              : http.Response('${'x' * 50}\nend', 200),
        ),
      );
      final log = await forge.jobLog('7', maxChars: 10);
      expect(log, const JobLog(text: 'end', truncated: true));
    });

    test('an id that is not a number is refused', () async {
      final forge = github(MockClient((_) async => http.Response('', 200)));
      await expectLater(forge.jobLog('7/../x'), throwsA(isA<ArgumentError>()));
    });
  });

  group('GitLab ciRuns', () {
    final pipelines = jsonEncode([
      {
        'id': 30,
        'ref': 'main',
        'status': 'failed',
        'web_url': 'https://gitlab.com/group/sub/app/-/pipelines/30',
      },
      {
        'id': 20,
        'ref': 'main',
        'status': 'success',
        'web_url': 'https://gitlab.com/group/sub/app/-/pipelines/20',
      },
      {
        'id': 31,
        'ref': 'refs/merge-requests/4/head',
        'status': 'running',
        'web_url': 'https://gitlab.com/group/sub/app/-/pipelines/31',
      },
    ]);
    String jobs(int pipeline) => jsonEncode([
      {
        'id': pipeline * 10 + 1,
        'name': 'test',
        'stage': 'test',
        'status': pipeline == 30 ? 'failed' : 'running',
        'started_at': '2026-12-30T10:00:00Z',
        'finished_at': pipeline == 30 ? '2026-12-30T10:01:00Z' : null,
        'web_url':
            'https://gitlab.com/group/sub/app/-/jobs/${pipeline * 10 + 1}',
      },
      {
        'id': pipeline * 10 + 2,
        'name': 'deploy',
        'stage': 'deploy',
        'status': 'manual',
      },
    ]);

    test('lists the newest pipeline per ref with its jobs', () async {
      final seen = <Uri>[];
      final forge = gitlab(
        MockClient((req) async {
          seen.add(req.url);
          final m = RegExp(r'/pipelines/(\d+)/jobs$').firstMatch(req.url.path);
          if (m != null) return http.Response(jobs(int.parse(m[1]!)), 200);
          return http.Response(pipelines, 200);
        }),
      );

      final runs = await forge.ciRuns(_sha);

      expect(runs.map((r) => r.id), ['31', '30']);
      expect(runs.map((r) => r.name), ['refs/merge-requests/4/head', 'main']);
      final main = runs[1];
      expect(main.state, CheckState.failure);
      expect(main.jobs.map((j) => j.name), ['test', 'deploy']);
      expect(main.jobs.first.hasLog, isTrue);
      expect(main.jobs.first.finishedAt, isNotNull);
      expect(main.jobs[1].state, CheckState.skipped, reason: 'manual');
      expect(seen.first.queryParameters['sha'], _sha);
      expect(seen.where((u) => u.path.endsWith('/pipelines/20/jobs')), isEmpty);
    });

    test('shows at most a few pipelines, newest first', () async {
      final many = jsonEncode([
        for (var i = 1; i <= 12; i++)
          {'id': i, 'ref': 'refs/merge-requests/$i/head', 'status': 'success'},
      ]);
      final seen = <Uri>[];
      final forge = gitlab(
        MockClient((req) async {
          seen.add(req.url);
          if (req.url.path.endsWith('/jobs')) return http.Response('[]', 200);
          return http.Response(many, 200);
        }),
      );

      final runs = await forge.ciRuns(_sha);

      expect(runs.map((r) => r.id), ['12', '11', '10', '9', '8']);
      expect(seen.where((u) => u.path.endsWith('/jobs')), hasLength(5));
    });

    test(
      'a poll that finds nothing changed is answered from the cache',
      () async {
        final sent = <String?>[];
        final forge = gitlab(
          MockClient((req) async {
            sent.add(req.headers['If-None-Match']);
            if (req.headers['If-None-Match'] != null) {
              return http.Response('', 304);
            }
            final body = req.url.path.endsWith('/jobs') ? jobs(30) : pipelines;
            return http.Response(body, 200, headers: {'etag': 'W/"x"'});
          }),
        );

        final first = await forge.ciRuns(_sha);
        final second = await forge.ciRuns(_sha);

        expect(second, first);
        expect(sent.skip(sent.length ~/ 2), everyElement('W/"x"'));
      },
    );

    test('a commit with no pipeline has no runs', () async {
      final forge = gitlab(MockClient((_) async => http.Response('[]', 200)));
      expect(await forge.ciRuns(_sha), isEmpty);
    });
  });

  group('GitLab jobLog', () {
    test('a trace served without a charset is read as UTF-8', () async {
      final forge = gitlab(
        MockClient(
          (req) async => http.Response.bytes(
            utf8.encode('café ✓\n'),
            200,
            headers: {'content-type': 'text/plain'},
          ),
        ),
      );
      expect((await forge.jobLog('311')).text, 'café ✓\n');
    });

    test('reads the job trace', () async {
      late Uri called;
      final forge = gitlab(
        MockClient((req) async {
          called = req.url;
          return http.Response('\x1b[32mok\x1b[0m\n', 200);
        }),
      );
      final log = await forge.jobLog('311');
      expect(log.text, '\x1b[32mok\x1b[0m\n');
      expect(called.path, '/api/v4/projects/group%2Fsub%2Fapp/jobs/311/trace');
    });

    test('an id that is not a number is refused', () async {
      final forge = gitlab(MockClient((_) async => http.Response('', 200)));
      await expectLater(forge.jobLog('a/b'), throwsA(isA<ArgumentError>()));
    });
  });

  test('a workflow\'s jobs are listed by name, numbers in numeric order', () {
    Map<String, Object?> run(int id, String name) => {
      'id': id,
      'name': name,
      'status': 'completed',
      'conclusion': 'success',
      'app': {'slug': 'github-actions', 'name': 'GitHub Actions'},
      'check_suite': {'id': 900},
    };
    final runs = parseCiRuns(
      checkRuns: {
        'check_runs': [
          run(1, 'Tests'),
          run(2, 'Tests (4/4)'),
          run(3, 'Lint (format + analyze)'),
          run(4, 'Tests (10/12)'),
          run(5, 'Tests (1/4)'),
          run(6, 'tests (2/4)'),
        ],
      },
    );
    expect(runs.single.jobs.map((j) => j.name), [
      'Lint (format + analyze)',
      'Tests',
      'Tests (1/4)',
      'tests (2/4)',
      'Tests (4/4)',
      'Tests (10/12)',
    ]);
  });

  test('jobs read for a workflow the check runs already cover are ignored', () {
    final runs = parseCiRuns(
      checkRuns: jsonDecode(_checkRuns),
      workflowRuns: jsonDecode(_workflowRuns),
      workflowJobs: {
        500: {
          'jobs': [
            {
              'id': 99,
              'name': 'dup',
              'status': 'completed',
              'conclusion': 'success',
            },
          ],
        },
      },
    );
    expect(runs.where((r) => r.id == '500'), hasLength(1));
    expect(
      runs.firstWhere((r) => r.id == '500').jobs.map((j) => j.name),
      isNot(contains('dup')),
    );
  });
}
