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
import 'package:mergelio/domain/forge/review_comments.dart';
import 'package:mergelio/domain/git/diff.dart';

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

final _head = 'a' * 40;
final _base = 'b' * 40;
final _start = 'c' * 40;
final _refs = ReviewDiffRefs(baseSha: _base, startSha: _start, headSha: _head);

const _added = DiffAnchor(type: DiffLineType.add, oldPos: 5, newPos: 6);
const _ctx = DiffAnchor(type: DiffLineType.context, oldPos: 6, newPos: 7);

const _one = DraftComment(
  id: 1,
  path: 'lib/a.dart',
  oldPath: null,
  start: _added,
  end: _added,
  body: 'Why?',
);
const _two = DraftComment(
  id: 2,
  path: 'lib/a.dart',
  oldPath: null,
  start: _added,
  end: _ctx,
  body: 'And this',
);

typedef _Seen = List<http.Request>;

(GitHubForge, _Seen) _hub({int status = 200}) {
  final seen = <http.Request>[];
  final forge = GitHubForge(
    host: _github,
    http: ForgeHttp(
      kind: ForgeKind.github,
      client: MockClient((req) async {
        seen.add(req);
        return http.Response('{"id": 1}', status);
      }),
      token: const ForgeToken('ghp_x'),
    ),
  );
  return (forge, seen);
}

/// Answers the merge request read with [diffRefs], each draft with a new
/// id, and every other write with [status] for it.
(GitlabForge, _Seen) _lab({
  Map<String, String>? diffRefs,
  int? Function(http.Request req)? status,
}) {
  final seen = <http.Request>[];
  var nextDraft = 100;
  final refs =
      diffRefs ?? {'base_sha': _base, 'start_sha': _start, 'head_sha': _head};
  final forge = GitlabForge(
    host: _gitlab,
    http: ForgeHttp(
      kind: ForgeKind.gitlab,
      client: MockClient((req) async {
        seen.add(req);
        final code = status?.call(req);
        if (code != null) {
          return http.Response('{"message": "no"}', code);
        }
        if (req.method == 'GET') {
          return http.Response(jsonEncode({'iid': 7, 'diff_refs': refs}), 200);
        }
        if (req.method == 'POST' && req.url.path.endsWith('/draft_notes')) {
          return http.Response(jsonEncode({'id': nextDraft++}), 201);
        }
        return http.Response('{}', req.method == 'DELETE' ? 204 : 201);
      }),
      token: const ForgeToken('glpat-x'),
    ),
  );
  return (forge, seen);
}

String _tail(http.Request q) =>
    '${q.method} ${q.url.toString().replaceFirst('$_project/merge_requests/7', '')}';

void main() {
  group('GitHub line review', () {
    test('sends every comment in one review against the head', () async {
      final (forge, seen) = _hub();

      await forge.submitLineReview(
        7,
        diff: _refs,
        comments: const [_one, _two],
      );

      expect(seen, hasLength(1));
      expect(seen.single.method, 'POST');
      expect(seen.single.url.path, '/repos/o/r/pulls/7/reviews');
      expect(jsonDecode(seen.single.body), {
        'commit_id': _head,
        'event': 'COMMENT',
        'comments': [githubReviewComment(_one), githubReviewComment(_two)],
      });
    });

    test('carries the decision and its text', () async {
      final (forge, seen) = _hub();

      await forge.submitLineReview(
        7,
        diff: _refs,
        comments: const [_one],
        decision: ReviewDecision.requestChanges,
        body: 'Please fix',
      );

      final sent = jsonDecode(seen.single.body) as Map;
      expect(sent['event'], 'REQUEST_CHANGES');
      expect(sent['body'], 'Please fix');
    });

    test('approve maps to APPROVE', () async {
      final (forge, seen) = _hub();

      await forge.submitLineReview(
        7,
        diff: _refs,
        comments: const [_one],
        decision: ReviewDecision.approve,
      );

      expect((jsonDecode(seen.single.body) as Map)['event'], 'APPROVE');
    });

    test('refuses an empty review before any request', () {
      final (forge, seen) = _hub();

      expect(
        () => forge.submitLineReview(7, diff: _refs, comments: const []),
        throwsArgumentError,
      );
      expect(seen, isEmpty);
    });

    test('a comment off the diff comes back as the forge declining', () {
      final (forge, _) = _hub(status: 422);

      expect(
        forge.submitLineReview(7, diff: _refs, comments: const [_one]),
        throwsA(isA<ForgeRejected>()),
      );
    });
  });

  group('GitLab line review', () {
    test('checks the diff, drafts each comment, then publishes', () async {
      final (forge, seen) = _lab();

      await forge.submitLineReview(
        7,
        diff: _refs,
        comments: const [_one, _two],
      );

      expect(seen.map(_tail), [
        'GET ',
        'POST /draft_notes',
        'POST /draft_notes',
        'POST /draft_notes/bulk_publish',
      ]);
      expect(jsonDecode(seen[1].body), {
        'note': 'Why?',
        'position': gitlabPosition(_one, _refs),
      });
      expect(
        (jsonDecode(seen[2].body) as Map)['position'],
        gitlabPosition(_two, _refs),
      );
    });

    test('the summary goes out as a draft with no position', () async {
      final (forge, seen) = _lab();

      await forge.submitLineReview(
        7,
        diff: _refs,
        comments: const [_one],
        body: 'Overall fine',
      );

      expect(jsonDecode(seen[2].body), {'note': 'Overall fine'});
      expect(_tail(seen.last), 'POST /draft_notes/bulk_publish');
    });

    test('approving goes first, guarded by the head', () async {
      final (forge, seen) = _lab();

      await forge.submitLineReview(
        7,
        diff: _refs,
        comments: const [_one],
        decision: ReviewDecision.approve,
      );

      expect(seen.map(_tail), [
        'GET ',
        'POST /approve',
        'POST /draft_notes',
        'POST /draft_notes/bulk_publish',
      ]);
      expect(jsonDecode(seen[1].body), {'sha': _head});
    });

    test('positions use the start the forge reports', () async {
      final other = 'd' * 40;
      final (forge, seen) = _lab(
        diffRefs: {'base_sha': _base, 'start_sha': other, 'head_sha': _head},
      );

      await forge.submitLineReview(7, diff: _refs, comments: const [_one]);

      final position = (jsonDecode(seen[1].body) as Map)['position'] as Map;
      expect(position['start_sha'], other);
    });

    test('a head that moved is refused before anything is written', () async {
      final (forge, seen) = _lab(
        diffRefs: {
          'base_sha': _base,
          'start_sha': _start,
          'head_sha': 'e' * 40,
        },
      );

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one]),
        throwsA(isA<ForgeDiffMoved>()),
      );
      expect(seen.map((q) => q.method), ['GET']);
    });

    test('a different merge base is refused too', () async {
      final (forge, seen) = _lab(
        diffRefs: {
          'base_sha': 'e' * 40,
          'start_sha': _start,
          'head_sha': _head,
        },
      );

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one]),
        throwsA(isA<ForgeDiffMoved>()),
      );
      expect(seen, hasLength(1));
    });

    test('a refused draft removes the drafts already made', () async {
      var drafts = 0;
      final (forge, seen) = _lab(
        status: (q) {
          if (q.method == 'POST' && q.url.path.endsWith('/draft_notes')) {
            drafts++;
            if (drafts == 2) return 400;
          }
          return null;
        },
      );

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one, _two]),
        throwsA(isA<ForgeError>()),
      );
      expect(seen.map(_tail).skip(3), ['DELETE /draft_notes/100']);
    });

    test('a failed publish removes the drafts and reports it', () async {
      final (forge, seen) = _lab(
        status: (q) => q.url.path.endsWith('/bulk_publish') ? 500 : null,
      );

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one, _two]),
        throwsA(isA<ForgeServerFault>()),
      );
      expect(seen.map(_tail).skip(4), [
        'DELETE /draft_notes/100',
        'DELETE /draft_notes/101',
      ]);
    });

    test('a failure after approving says the approval stood', () async {
      final (forge, _) = _lab(
        status: (q) => q.url.path.endsWith('/bulk_publish') ? 500 : null,
      );

      await expectLater(
        forge.submitLineReview(
          7,
          diff: _refs,
          comments: const [_one],
          decision: ReviewDecision.approve,
        ),
        throwsA(
          isA<ForgeApprovedCommentFailed>().having(
            (e) => e.cause,
            'cause',
            isA<ForgeServerFault>(),
          ),
        ),
      );
    });

    test('a refused approval writes no drafts', () async {
      final (forge, seen) = _lab(
        status: (q) => q.url.path.endsWith('/approve') ? 401 : null,
      );

      await expectLater(
        forge.submitLineReview(
          7,
          diff: _refs,
          comments: const [_one],
          decision: ReviewDecision.approve,
        ),
        throwsA(isA<ForgeForbidden>()),
      );
      expect(seen.map(_tail), ['GET ', 'POST /approve']);
    });

    test('request changes is not offered', () {
      final (forge, seen) = _lab();

      expect(
        () => forge.submitLineReview(
          7,
          diff: _refs,
          comments: const [_one],
          decision: ReviewDecision.requestChanges,
          body: 'x',
        ),
        throwsArgumentError,
      );
      expect(seen, isEmpty);
    });
  });
}
