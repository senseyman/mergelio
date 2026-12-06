import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/gitlab_forge.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

const _host = ForgeHost(
  kind: ForgeKind.gitlab,
  host: 'gitlab.com',
  owner: 'group/sub',
  repo: 'app',
);

const _project = 'https://gitlab.com/api/v4/projects/group%2Fsub%2Fapp';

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

http.Response _json(Object body, [int status = 200, Map<String, String>? h]) =>
    http.Response(jsonEncode(body), status, headers: h ?? const {});

void main() {
  group('GitLab create issue', () {
    test('posts title and description and returns the iid', () async {
      final r = _forge((_) => _json({'id': 9001, 'iid': 42}, 201));

      final n = await r.forge.createIssue(title: 'Crash', body: 'Steps');

      expect(n, 42);
      expect(r.seen.single.method, 'POST');
      expect(r.seen.single.url.toString(), '$_project/issues');
      expect(jsonDecode(r.seen.single.body), {
        'title': 'Crash',
        'description': 'Steps',
      });
    });

    test('a reply without an iid is malformed', () async {
      final r = _forge((_) => _json({'id': 9001}, 201));

      await expectLater(
        r.forge.createIssue(title: 'Crash'),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('refuses a blank title before sending', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.createIssue(title: ''), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitLab issue comment', () {
    test('posts a note on the issue', () async {
      final r = _forge((_) => _json({}, 201));

      await r.forge.commentOnIssue(3, 'Same here');

      expect(r.seen.single.method, 'POST');
      expect(r.seen.single.url.toString(), '$_project/issues/3/notes');
      expect(jsonDecode(r.seen.single.body), {'body': 'Same here'});
    });

    test('refuses a bad number or empty text before sending', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.commentOnIssue(0, 'x'), throwsArgumentError);
      expect(() => r.forge.commentOnIssue(3, ''), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitLab close and reopen issue', () {
    test('sends the state event', () async {
      final r = _forge((_) => _json({}));

      await r.forge.setIssueOpen(3, open: false);
      await r.forge.setIssueOpen(3, open: true);

      expect(r.seen.map((q) => q.method), ['PUT', 'PUT']);
      expect(r.seen.first.url.toString(), '$_project/issues/3');
      expect(jsonDecode(r.seen[0].body), {'state_event': 'close'});
      expect(jsonDecode(r.seen[1].body), {'state_event': 'reopen'});
    });

    test('refuses a bad number', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.setIssueOpen(0, open: true), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitLab project labels', () {
    test('lists label names', () async {
      final r = _forge(
        (_) => _json([
          {'id': 1, 'name': 'bug'},
          {'id': 2, 'name': 'docs'},
          'junk',
        ]),
      );

      expect(await r.forge.issueLabels(), ['bug', 'docs']);
      expect(
        r.seen.single.url.path,
        '/api/v4/projects/group%2Fsub%2Fapp/labels',
      );
    });

    test('follows the next page on this host only', () async {
      const page2 = '$_project/labels?page=2';
      final r = _forge((req) {
        if (req.url.queryParameters['page'] == '2') {
          return _json([
            {'name': 'docs'},
          ]);
        }
        return _json(
          [
            {'name': 'bug'},
          ],
          200,
          {'link': '<$page2>; rel="next"'},
        );
      });

      expect(await r.forge.issueLabels(), ['bug', 'docs']);

      final evil = _forge(
        (_) => _json(
          [
            {'name': 'bug'},
          ],
          200,
          {'link': '<https://evil.example/labels?page=2>; rel="next"'},
        ),
      );
      expect(await evil.forge.issueLabels(), ['bug']);
      expect(evil.seen, hasLength(1));
    });
  });

  group('GitLab edit issue labels', () {
    test('adds and removes in one request, leaving the rest alone', () async {
      final r = _forge((_) => _json({}));

      await r.forge.editIssueLabels(3, add: {'docs', 'ui'}, remove: {'old'});

      expect(r.seen.single.method, 'PUT');
      expect(r.seen.single.url.toString(), '$_project/issues/3');
      final sent = jsonDecode(r.seen.single.body) as Map;
      expect((sent['add_labels'] as String).split(',').toSet(), {'docs', 'ui'});
      expect(sent['remove_labels'], 'old');
      expect(sent.containsKey('labels'), isFalse);
    });

    test('only names the side that changes', () async {
      final r = _forge((_) => _json({}));

      await r.forge.editIssueLabels(3, add: {}, remove: {'old'});

      expect(jsonDecode(r.seen.single.body), {'remove_labels': 'old'});
    });

    test('refuses a name with a comma, which GitLab would split', () {
      final r = _forge((_) => _json({}));

      expect(
        () => r.forge.editIssueLabels(3, add: {'a,b'}, remove: {}),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });

    test('refuses an empty or contradictory change before sending', () {
      final r = _forge((_) => _json({}));

      expect(
        () => r.forge.editIssueLabels(3, add: {}, remove: {}),
        throwsArgumentError,
      );
      expect(
        () => r.forge.editIssueLabels(3, add: {'a'}, remove: {'a'}),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });
  });
}
