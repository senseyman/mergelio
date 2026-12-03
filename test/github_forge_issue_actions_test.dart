import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/github_forge.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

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

http.Response _json(Object body, [int status = 200, Map<String, String>? h]) =>
    http.Response(jsonEncode(body), status, headers: h ?? const {});

Map<String, Object?> _issue(int number, List<String> labels) => {
  'number': number,
  'title': 'Crash',
  'state': 'open',
  'user': {'login': 'ann'},
  'labels': [
    for (final l in labels) {'name': l},
  ],
};

void main() {
  group('GitHub create issue', () {
    test('posts title and body and returns the number', () async {
      final r = _forge((_) => _json({'number': 42}, 201));

      final n = await r.forge.createIssue(title: 'Crash', body: 'Steps');

      expect(n, 42);
      expect(r.seen.single.method, 'POST');
      expect(r.seen.single.url.path, '/repos/o/r/issues');
      expect(jsonDecode(r.seen.single.body), {
        'title': 'Crash',
        'body': 'Steps',
      });
    });

    test('a reply without a number is malformed', () async {
      final r = _forge((_) => _json({}, 201));

      await expectLater(
        r.forge.createIssue(title: 'Crash'),
        throwsA(isA<ForgeMalformed>()),
      );
    });

    test('refuses a blank title before sending', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.createIssue(title: '  '), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub issue comment', () {
    test('posts to the issue comments', () async {
      final r = _forge((_) => _json({}, 201));

      await r.forge.commentOnIssue(3, 'Same here');

      expect(r.seen.single.method, 'POST');
      expect(r.seen.single.url.path, '/repos/o/r/issues/3/comments');
      expect(jsonDecode(r.seen.single.body), {'body': 'Same here'});
    });

    test('refuses a bad number or empty text before sending', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.commentOnIssue(0, 'x'), throwsArgumentError);
      expect(() => r.forge.commentOnIssue(3, ' \n'), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub close and reopen issue', () {
    test('patches the issue state', () async {
      final r = _forge((_) => _json({}));

      await r.forge.setIssueOpen(3, open: false);
      await r.forge.setIssueOpen(3, open: true);

      expect(r.seen.map((q) => q.method), ['PATCH', 'PATCH']);
      expect(r.seen.first.url.path, '/repos/o/r/issues/3');
      expect(jsonDecode(r.seen[0].body), {'state': 'closed'});
      expect(jsonDecode(r.seen[1].body), {'state': 'open'});
    });

    test('refuses a bad number', () {
      final r = _forge((_) => _json({}));

      expect(() => r.forge.setIssueOpen(-1, open: false), throwsArgumentError);
      expect(r.seen, isEmpty);
    });
  });

  group('GitHub repository labels', () {
    test('lists label names', () async {
      final r = _forge(
        (_) => _json([
          {'name': 'bug'},
          {'name': 'docs'},
          {'nope': 1},
        ]),
      );

      expect(await r.forge.issueLabels(), ['bug', 'docs']);
      expect(r.seen.single.url.path, '/repos/o/r/labels');
    });

    test('follows the next page on this host only', () async {
      const page2 = 'https://api.github.com/repos/o/r/labels?page=2';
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

  group('GitHub edit issue labels', () {
    test('applies the change to the labels the issue has now', () async {
      final r = _forge((req) {
        if (req.method == 'GET') {
          // Put on by someone else since the issue was read here.
          return _json(_issue(3, ['bug', 'triage', 'old']));
        }
        return _json([]);
      });

      await r.forge.editIssueLabels(3, add: {'docs'}, remove: {'old'});

      expect(r.seen.map((q) => q.method), ['GET', 'PUT']);
      expect(r.seen.first.url.path, '/repos/o/r/issues/3');
      expect(r.seen.last.url.path, '/repos/o/r/issues/3/labels');
      final sent = (jsonDecode(r.seen.last.body) as Map)['labels'] as List;
      expect(sent.toSet(), {'bug', 'triage', 'docs'});
    });

    test('reads the issue fresh, past the cache', () async {
      var reads = 0;
      final r = _forge((req) {
        if (req.method == 'GET') {
          reads++;
          return _json(_issue(3, ['bug']), 200, {'etag': '"e1"'});
        }
        return _json([]);
      });

      await r.forge.issue(3);
      await r.forge.editIssueLabels(3, add: {'docs'}, remove: {});

      expect(reads, 2);
      expect(r.seen[1].headers['if-none-match'], isNull);
    });

    test('a number that names a pull request is not edited', () async {
      final r = _forge(
        (_) => _json({
          ..._issue(3, []),
          'pull_request': {'url': 'x'},
        }),
      );

      await expectLater(
        r.forge.editIssueLabels(3, add: {'docs'}, remove: {}),
        throwsA(isA<ForgeMalformed>()),
      );
      expect(r.seen.map((q) => q.method), ['GET']);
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
      expect(
        () => r.forge.editIssueLabels(3, add: {' '}, remove: {}),
        throwsArgumentError,
      );
      expect(
        () => r.forge.editIssueLabels(0, add: {'a'}, remove: {}),
        throwsArgumentError,
      );
      expect(r.seen, isEmpty);
    });
  });
}
