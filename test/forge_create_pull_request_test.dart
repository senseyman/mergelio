import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/github_forge.dart';
import 'package:mergelio/data/forge/gitlab_forge.dart';
import 'package:mergelio/domain/forge/forge_actions.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

const _github = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

const _gitlab = ForgeHost(
  kind: ForgeKind.gitlab,
  host: 'gitlab.com',
  owner: 'group/sub',
  repo: 'app',
);

const _project = 'https://gitlab.com/api/v4/projects/group%2Fsub%2Fapp';

ForgeHttp _http(
  ForgeKind kind,
  List<http.Request> seen,
  http.Response Function(http.Request) route,
) => ForgeHttp(
  kind: kind,
  client: MockClient((req) async {
    seen.add(req);
    return route(req);
  }),
  token: const ForgeToken('tok'),
);

({ForgeActions forge, List<http.Request> seen}) _gh(
  http.Response Function(http.Request) route,
) {
  final seen = <http.Request>[];
  return (
    forge: GitHubForge(
      host: _github,
      http: _http(ForgeKind.github, seen, route),
    ),
    seen: seen,
  );
}

({ForgeActions forge, List<http.Request> seen}) _gl(
  http.Response Function(http.Request) route,
) {
  final seen = <http.Request>[];
  return (
    forge: GitlabForge(
      host: _gitlab,
      http: _http(ForgeKind.gitlab, seen, route),
    ),
    seen: seen,
  );
}

http.Response _json(Object body, [int status = 200]) =>
    http.Response(jsonEncode(body), status);

Map<String, Object?> _body(http.Request r) =>
    (jsonDecode(r.body) as Map).cast<String, Object?>();

void main() {
  group('GitHub create pull request', () {
    test(
      'posts head, base, title, body and draft; returns the number',
      () async {
        final r = _gh((_) => _json({'number': 42}, 201));

        final number = await r.forge.createPullRequest(
          source: 'feat/x',
          target: 'main',
          title: 'Add x',
          body: 'Because',
          draft: true,
        );

        expect(number, 42);
        final req = r.seen.single;
        expect(req.method, 'POST');
        expect(req.url.path, '/repos/o/r/pulls');
        expect(_body(req), {
          'head': 'feat/x',
          'base': 'main',
          'title': 'Add x',
          'body': 'Because',
          'draft': true,
        });
      },
    );

    test('a ready request says so', () async {
      final r = _gh((_) => _json({'number': 1}, 201));
      await r.forge.createPullRequest(source: 'a', target: 'main', title: 'T');
      expect(_body(r.seen.single)['draft'], false);
      expect(_body(r.seen.single)['body'], '');
    });

    test(
      'an existing request is the forge\'s refusal, with its reason',
      () async {
        final r = _gh(
          (_) => _json({
            'message': 'Validation Failed',
            'errors': [
              {'message': 'A pull request already exists for o:a.'},
            ],
          }, 422),
        );
        await expectLater(
          r.forge.createPullRequest(source: 'a', target: 'main', title: 'T'),
          throwsA(
            isA<ForgeRejected>().having(
              (e) => e.reason,
              'reason',
              'A pull request already exists for o:a.',
            ),
          ),
        );
      },
    );

    test('an answer without a usable number is malformed', () async {
      for (final answer in [
        {'id': 1},
        {'number': 0},
        {'number': '3'},
      ]) {
        final r = _gh((_) => _json(answer, 201));
        await expectLater(
          r.forge.createPullRequest(source: 'a', target: 'main', title: 'T'),
          throwsA(isA<ForgeMalformed>()),
          reason: '$answer',
        );
      }
    });

    test('a bad argument is refused before anything is sent', () {
      final r = _gh((_) => _json({'number': 1}, 201));
      expect(
        () => r.forge.createPullRequest(
          source: 'main',
          target: 'main',
          title: 'T',
        ),
        throwsArgumentError,
      );
      expect(
        () => r.forge.createPullRequest(
          source: 'a..b',
          target: 'main',
          title: 'T',
        ),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });
  });

  group('GitLab create merge request', () {
    test('posts branches, title and description; returns the iid', () async {
      final r = _gl((_) => _json({'id': 9000, 'iid': 7}, 201));

      final number = await r.forge.createPullRequest(
        source: 'feat/x',
        target: 'main',
        title: 'Add x',
        body: 'Because',
      );

      expect(number, 7);
      final req = r.seen.single;
      expect(req.method, 'POST');
      expect(req.url.toString(), '$_project/merge_requests');
      expect(_body(req), {
        'source_branch': 'feat/x',
        'target_branch': 'main',
        'title': 'Add x',
        'description': 'Because',
      });
    });

    test('a draft is marked in the title, GitLab\'s way', () async {
      final r = _gl((_) => _json({'iid': 7}, 201));
      await r.forge.createPullRequest(
        source: 'a',
        target: 'main',
        title: 'Add x',
        draft: true,
      );
      expect(_body(r.seen.single)['title'], 'Draft: Add x');
    });

    test('an existing request is the forge\'s refusal', () async {
      final r = _gl(
        (_) => _json({
          'message': [
            'Another open merge request already exists for this source branch: !3',
          ],
        }, 409),
      );
      await expectLater(
        r.forge.createPullRequest(source: 'a', target: 'main', title: 'T'),
        throwsA(isA<ForgeRejected>()),
      );
    });

    test('an answer without an iid is malformed', () async {
      final r = _gl((_) => _json({'id': 1}, 201));
      await expectLater(
        r.forge.createPullRequest(source: 'a', target: 'main', title: 'T'),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('a bad argument is refused before anything is sent', () {
      final r = _gl((_) => _json({'iid': 1}, 201));
      expect(
        () => r.forge.createPullRequest(source: 'a', target: 'main', title: ''),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });
  });
}
