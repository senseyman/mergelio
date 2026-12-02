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

/// Answers the pull request read with [head] and [baseTip], a comparison
/// with [mergeBase], and the review itself with [status].
(GitHubForge, _Seen) _hub({
  int status = 200,
  String? head,
  String? baseTip,
  String? mergeBase,
}) {
  final seen = <http.Request>[];
  final forge = GitHubForge(
    host: _github,
    http: ForgeHttp(
      kind: ForgeKind.github,
      client: MockClient((req) async {
        seen.add(req);
        if (req.method == 'GET' && req.url.path == '/repos/o/r/pulls/7') {
          return http.Response(
            jsonEncode({
              'number': 7,
              'head': {'sha': head ?? _head},
              'base': {'sha': baseTip ?? _start},
            }),
            200,
          );
        }
        if (req.method == 'GET' && req.url.path.contains('/compare/')) {
          return http.Response(
            jsonEncode({
              'merge_base_commit': {'sha': mergeBase ?? _base},
            }),
            200,
          );
        }
        return http.Response('{"id": 1}', status);
      }),
      token: const ForgeToken('ghp_x'),
    ),
  );
  return (forge, seen);
}

String _hubTail(http.Request q) =>
    '${q.method} ${q.url.path.replaceFirst('/repos/o/r', '')}';

/// Answers the merge request read with [diffRefs], each draft with a new
/// id, and every other write with [status] for it.
(GitlabForge, _Seen) _lab({
  Map<String, Object?>? diffRefs,
  int? Function(http.Request req)? status,
  List<int> existingDrafts = const [],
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
        if (req.method == 'GET' && req.url.path.endsWith('/draft_notes')) {
          return http.Response(
            jsonEncode([
              for (final id in existingDrafts) {'id': id},
            ]),
            200,
          );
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

      expect(seen.map(_hubTail), ['GET /pulls/7', 'POST /pulls/7/reviews']);
      expect(jsonDecode(seen.last.body), {
        'commit_id': _head,
        'event': 'COMMENT',
        // Sent even when empty: GitHub documents it as required for a
        // comment review.
        'body': '',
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

      final sent = jsonDecode(seen.last.body) as Map;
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

      expect((jsonDecode(seen.last.body) as Map)['event'], 'APPROVE');
    });

    test(
      'a head pushed to since is refused before the review is sent',
      () async {
        final (forge, seen) = _hub(head: 'e' * 40);

        await expectLater(
          forge.submitLineReview(7, diff: _refs, comments: const [_one]),
          throwsA(isA<ForgeDiffMoved>()),
        );
        expect(seen.map((q) => q.method), ['GET']);
      },
    );

    test('a target that moved is checked for a new fork point', () async {
      final (forge, seen) = _hub(baseTip: 'd' * 40);

      await forge.submitLineReview(7, diff: _refs, comments: const [_one]);

      expect(seen.map(_hubTail), [
        'GET /pulls/7',
        'GET /compare/${'d' * 40}...$_head',
        'POST /pulls/7/reviews',
      ]);
    });

    test('a new fork point is refused before the review is sent', () async {
      final (forge, seen) = _hub(baseTip: 'd' * 40, mergeBase: 'e' * 40);

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one]),
        throwsA(isA<ForgeDiffMoved>()),
      );
      expect(seen.where((q) => q.method == 'POST'), isEmpty);
    });

    test(
      'a request it cannot read the commits of is not reported as moved',
      () async {
        final seen = <http.Request>[];
        final forge = GitHubForge(
          host: _github,
          http: ForgeHttp(
            kind: ForgeKind.github,
            client: MockClient((req) async {
              seen.add(req);
              return http.Response('{"number": 7}', 200);
            }),
            token: const ForgeToken('ghp_x'),
          ),
        );

        await expectLater(
          forge.submitLineReview(7, diff: _refs, comments: const [_one]),
          throwsA(isA<ForgeMalformed>()),
        );
        expect(seen, hasLength(1));
      },
    );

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
        'GET /draft_notes?per_page=1',
        'POST /draft_notes',
        'POST /draft_notes',
        'POST /draft_notes/bulk_publish',
      ]);
      expect(jsonDecode(seen[2].body), {
        'note': 'Why?',
        'position': gitlabPosition(_one, _refs),
      });
      expect(
        (jsonDecode(seen[3].body) as Map)['position'],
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

      expect(jsonDecode(seen[3].body), {'note': 'Overall fine'});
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
        'GET /draft_notes?per_page=1',
        'POST /approve',
        'POST /draft_notes',
        'POST /draft_notes/bulk_publish',
      ]);
      expect(jsonDecode(seen[2].body), {'sha': _head});
    });

    test('positions use the start the forge reports', () async {
      final other = 'd' * 40;
      final (forge, seen) = _lab(
        diffRefs: {'base_sha': _base, 'start_sha': other, 'head_sha': _head},
      );

      await forge.submitLineReview(7, diff: _refs, comments: const [_one]);

      final position = (jsonDecode(seen[2].body) as Map)['position'] as Map;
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
      expect(seen.where((q) => q.method == 'DELETE').map(_tail), [
        'DELETE /draft_notes/100',
      ]);
    });

    test('a failed publish removes the drafts and reports it', () async {
      final (forge, seen) = _lab(
        status: (q) => q.url.path.endsWith('/bulk_publish') ? 500 : null,
      );

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one, _two]),
        throwsA(isA<ForgeServerFault>()),
      );
      expect(seen.where((q) => q.method == 'DELETE').map(_tail), [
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
      expect(seen.map(_tail), [
        'GET ',
        'GET /draft_notes?per_page=1',
        'POST /approve',
      ]);
    });

    test(
      'drafts already waiting on GitLab are not published with these',
      () async {
        final (forge, seen) = _lab(existingDrafts: [5]);

        await expectLater(
          forge.submitLineReview(7, diff: _refs, comments: const [_one]),
          throwsA(isA<ForgeDraftsPending>()),
        );
        expect(seen.where((q) => q.method != 'GET'), isEmpty);
      },
    );

    test('a request with no diff to read is not reported as moved', () async {
      final (forge, seen) = _lab(diffRefs: {'base_sha': null});

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one]),
        throwsA(isA<ForgeMalformed>()),
      );
      expect(seen, hasLength(1));
    });

    test('a draft made without a usable answer is found and removed', () async {
      var drafts = 0;
      final seen = <http.Request>[];
      var listed = 0;
      final forge = GitlabForge(
        host: _gitlab,
        http: ForgeHttp(
          kind: ForgeKind.gitlab,
          client: MockClient((req) async {
            seen.add(req);
            if (req.method == 'GET' && req.url.path.endsWith('/draft_notes')) {
              // Empty before writing; afterwards, the draft whose id the
              // create answer left out.
              return http.Response(listed++ == 0 ? '[]' : '[{"id": 101}]', 200);
            }
            if (req.method == 'GET') {
              return http.Response(
                jsonEncode({
                  'diff_refs': {
                    'base_sha': _base,
                    'start_sha': _start,
                    'head_sha': _head,
                  },
                }),
                200,
              );
            }
            if (req.url.path.endsWith('/draft_notes')) {
              drafts++;
              return http.Response(drafts == 1 ? '{"id": 100}' : '{}', 201);
            }
            return http.Response('', 204);
          }),
          token: const ForgeToken('glpat-x'),
        ),
      );

      await expectLater(
        forge.submitLineReview(7, diff: _refs, comments: const [_one, _two]),
        throwsA(isA<ForgeMalformed>()),
      );
      expect(seen.where((q) => q.method == 'DELETE').map(_tail).toSet(), {
        'DELETE /draft_notes/100',
        'DELETE /draft_notes/101',
      });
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
