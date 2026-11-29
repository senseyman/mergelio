import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/github_forge.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';

const _host = ForgeHost(
  kind: ForgeKind.github,
  host: 'github.com',
  owner: 'o',
  repo: 'r',
);

String fixture(String name) =>
    File('test/fixtures/forge/github/$name').readAsStringSync();

GitHubForge forgeWith(MockClient client) => GitHubForge(
  host: _host,
  http: ForgeHttp(kind: ForgeKind.github, client: client),
);

void main() {
  test(
    'a repository with its issue tracker switched off reads as empty',
    () async {
      // GitHub answers 410 Gone for /issues when a repository has issues
      // disabled — a common setting on forks and mirrors. Nothing is broken,
      // so surfacing it as a server fault would blame the forge for a
      // deliberate choice; the honest reading is that there is no tracker and
      // therefore nothing open.
      final forge = forgeWith(MockClient((_) async => http.Response('', 410)));

      expect(await forge.issues(), isEmpty);
    },
  );

  test('a genuine server fault on issues still reaches the caller', () async {
    // The 410 above must stay narrow: a real outage has to keep surfacing.
    final forge = forgeWith(MockClient((_) async => http.Response('', 503)));

    await expectLater(forge.issues(), throwsA(isA<ForgeServerFault>()));
  });

  test('reads the repository default branch', () async {
    late Uri called;
    final forge = forgeWith(
      MockClient((req) async {
        called = req.url;
        return http.Response('{"default_branch": "trunk"}', 200);
      }),
    );

    expect(await forge.defaultBranch(), 'trunk');
    expect(called.path, '/repos/o/r');
  });

  test('a repository that names no default branch reads as null', () async {
    // Nothing here should guess "main": a row uses this only to decide
    // whether naming a target branch tells the reader anything, and
    // guessing wrong hides the one case worth showing.
    final forge = forgeWith(MockClient((_) async => http.Response('{}', 200)));

    expect(await forge.defaultBranch(), isNull);
  });

  test(
    'a repository nobody can see has no default branch, not a throw',
    () async {
      final forge = forgeWith(MockClient((_) async => http.Response('', 404)));

      expect(await forge.defaultBranch(), isNull);
    },
  );

  test('pullRequests calls the repository pulls endpoint', () async {
    late Uri called;
    final forge = forgeWith(
      MockClient((req) async {
        called = req.url;
        return http.Response(fixture('pulls.json'), 200);
      }),
    );

    final prs = await forge.pullRequests();

    expect(called.host, 'api.github.com');
    expect(called.path, '/repos/o/r/pulls');
    // The whole query is asserted, not just one key: a dropped sort or
    // direction still returns rows, so nothing else would notice.
    expect(called.queryParameters, {
      'per_page': '50',
      'state': 'open',
      'sort': 'updated',
      'direction': 'desc',
    });
    expect(prs, hasLength(4));
  });

  test('asks for exactly as many rows as it will keep', () async {
    // The default page size used to be 100 no matter what the caller asked
    // for, so a ten-row sidebar section downloaded ten times what it showed.
    late Uri called;
    final forge = forgeWith(
      MockClient((req) async {
        called = req.url;
        return http.Response('[]', 200);
      }),
    );

    await forge.pullRequests(limit: 10);

    expect(called.queryParameters['per_page'], '10');
  });

  test('never asks for a page larger than the API will serve', () async {
    // GitHub caps per_page at 100 and silently clamps anything higher; asking
    // for more would make the request describe a page it never gets.
    late Uri called;
    final forge = forgeWith(
      MockClient((req) async {
        called = req.url;
        return http.Response('[]', 200);
      }),
    );

    await forge.pullRequests(limit: 500);

    expect(called.queryParameters['per_page'], '100');
  });

  test('stops paging once it holds the rows it was asked for', () async {
    // The first page already answers the question. Following the next link
    // anyway spends a request per page on rows that are thrown away.
    var calls = 0;
    final forge = forgeWith(
      MockClient((req) async {
        calls++;
        return http.Response(
          fixture('pulls.json'),
          200,
          headers: const {
            'link':
                '<https://api.github.com/repos/o/r/pulls?page=2>; rel="next"',
          },
        );
      }),
    );

    final prs = await forge.pullRequests(limit: 4);

    expect(calls, 1);
    expect(prs, hasLength(4));
  });

  test('keeps paging while a page is short of the rows asked for', () async {
    // The early exit must count rows, not pages: a page that came back half
    // empty has not answered the question yet.
    var calls = 0;
    final forge = forgeWith(
      MockClient((req) async {
        calls++;
        final first = req.url.queryParameters['page'] == null;
        return http.Response(
          first
              ? fixture('pulls.json')
              : '[{"number": 99, "title": "page two", "state": "open", '
                    '"head": {"ref": "b", "sha": "s"}, "base": {"ref": "main"}}]',
          200,
          headers: first
              ? const {
                  'link': '<https://api.github.com/repos/o/r/pulls?page=2>; rel="next"',
                }
              : const {},
        );
      }),
    );

    final prs = await forge.pullRequests(limit: 5);

    expect(calls, 2);
    expect(prs, hasLength(5));
  });

  test('counts only rows it can use when deciding it has enough', () async {
    // The issues endpoint answers with pull requests mixed in, and those are
    // dropped. Exiting on the raw count would hand back a short list.
    var calls = 0;
    final forge = forgeWith(
      MockClient((req) async {
        calls++;
        final first = req.url.queryParameters['page'] == null;
        return http.Response(
          first
              ? '[{"number": 1, "title": "a pull request", "state": "open", '
                    '"pull_request": {"url": "x"}}, '
                    '{"number": 2, "title": "a real issue", "state": "open"}]'
              : '[{"number": 3, "title": "another issue", "state": "open"}]',
          200,
          headers: first
              ? const {
                  'link': '<https://api.github.com/repos/o/r/issues?page=2>; rel="next"',
                }
              : const {},
        );
      }),
    );

    final issues = await forge.issues(limit: 2);

    expect(calls, 2);
    expect(issues.map((i) => i.number), [2, 3]);
  });

  test('checksForRef costs two requests per ref', () async {
    // The sidebar's budget arithmetic is written in the preferences copy, and
    // it is only honest while a CI read is exactly these two calls.
    var calls = 0;
    final forge = forgeWith(
      MockClient((_) async {
        calls++;
        return http.Response('{}', 200);
      }),
    );

    await forge.checksForRef('abc123');

    expect(calls, 2);
  });

  test('pullRequestsForBranch asks the API to filter by head', () async {
    late Uri called;
    final forge = forgeWith(
      MockClient((req) async {
        called = req.url;
        return http.Response('[]', 200);
      }),
    );

    await forge.pullRequestsForBranch('fix/thing');

    // The head filter is owner-qualified; without the owner prefix GitHub
    // ignores it and returns every open request.
    expect(called.queryParameters['head'], 'o:fix/thing');
    // Losing state=open here would quietly start returning merged and closed
    // requests for the branch as well.
    expect(called.queryParameters['state'], 'open');
  });

  test('checksForRef merges both CI endpoints', () async {
    final paths = <String>[];
    final forge = forgeWith(
      MockClient((req) async {
        paths.add(req.url.path);
        return http.Response(
          req.url.path.endsWith('/status')
              ? fixture('status_combined.json')
              : fixture('check_runs.json'),
          200,
        );
      }),
    );

    final summary = await forge.checksForRef('abc123');

    expect(paths, contains('/repos/o/r/commits/abc123/status'));
    expect(paths, contains('/repos/o/r/commits/abc123/check-runs'));
    expect(summary.runs, hasLength(7));
    expect(summary.overall, ChecksOverall.failure);
  });

  test('checksForRef refuses a ref that would walk out of the repo', () async {
    // The ref lands in the URL path, and Uri resolves `..` away, so an
    // unchecked ref addresses a different repository under the same token.
    // Git forbids `..` in a ref, so refusing loses nothing real.
    var called = false;
    final forge = forgeWith(
      MockClient((_) async {
        called = true;
        return http.Response('{}', 200);
      }),
    );

    for (final ref in [
      '../../other/repo/commits/x',
      '..',
      'a/../../b',
      '',
      'has space',
      'a?b',
      'a#b',
    ]) {
      await expectLater(
        forge.checksForRef(ref),
        throwsA(isA<ForgeMalformed>()),
        reason: 'ref "$ref" must not reach the network',
      );
    }
    expect(called, isFalse, reason: 'nothing may be requested for a bad ref');
  });

  test('checksForRef keeps a branch name that contains slashes', () async {
    // A branch ref legitimately contains `/`, and GitHub wants those slashes
    // literal in the path. Percent-encoding them would 404 every nested
    // branch, so the guard must reject traversal without escaping slashes.
    final paths = <String>[];
    final forge = forgeWith(
      MockClient((req) async {
        paths.add(req.url.path);
        return http.Response('{}', 200);
      }),
    );

    await forge.checksForRef('feature/nested/thing');

    expect(paths, contains('/repos/o/r/commits/feature/nested/thing/status'));
  });

  test('checksForRef reports none when neither endpoint is visible', () async {
    // A repository with no CI, or a token that cannot see it, is not an error
    // — the badge simply has nothing to show.
    final forge = forgeWith(MockClient((_) async => http.Response('', 404)));

    expect((await forge.checksForRef('abc123')).overall, ChecksOverall.none);
  });

  test('checksForRef still reports an expired token', () async {
    // Only "not visible" means "not configured". Swallowing an auth failure
    // here would show a repository as having no CI when the real answer is
    // that nobody is signed in.
    final forge = forgeWith(MockClient((_) async => http.Response('', 401)));

    await expectLater(
      forge.checksForRef('abc123'),
      throwsA(isA<ForgeUnauthenticated>()),
    );
  });

  test('issues calls the issues endpoint and excludes pull requests', () async {
    late Uri called;
    final forge = forgeWith(
      MockClient((req) async {
        called = req.url;
        return http.Response(fixture('issues.json'), 200);
      }),
    );

    final issues = await forge.issues();

    expect(called.path, '/repos/o/r/issues');
    expect(called.queryParameters, {
      'per_page': '50',
      'state': 'open',
      'sort': 'updated',
      'direction': 'desc',
    });
    expect(issues.map((i) => i.number), [12, 3]);
  });

  test('follows the next link until it runs out', () async {
    var calls = 0;
    final forge = forgeWith(
      MockClient((req) async {
        calls++;
        final first = req.url.queryParameters['page'] == null;
        return http.Response(
          first ? fixture('pulls.json') : '[]',
          200,
          headers: first
              ? {
                  'link': '<https://api.github.com/repos/o/r/pulls?page=2>; rel="next"',
                }
              : const {},
        );
      }),
    );

    await forge.pullRequests();

    expect(calls, 2);
  });

  test('keeps the items from every page it read', () async {
    // Counting the calls proves it paged; only the results prove it kept what
    // paging cost. A later page that overwrote the earlier one would page
    // just as eagerly and still lose the rows.
    final forge = forgeWith(
      MockClient((req) async {
        final first = req.url.queryParameters['page'] == null;
        return http.Response(
          first
              ? fixture('pulls.json')
              : '[{"number": 99, "title": "page two", "state": "open", '
                    '"head": {"ref": "b", "sha": "s"}, "base": {"ref": "main"}}]',
          200,
          headers: first
              ? {
                  'link': '<https://api.github.com/repos/o/r/pulls?page=2>; rel="next"',
                }
              : const {},
        );
      }),
    );

    final prs = await forge.pullRequests();

    expect(prs, hasLength(5));
    expect(prs.map((p) => p.number), containsAll([7, 99]));
  });

  test('stops paging at the cap rather than following forever', () async {
    // A repository with thousands of open items must not spend the whole rate
    // limit filling one sidebar section.
    var calls = 0;
    final forge = GitHubForge(
      host: _host,
      http: ForgeHttp(
        kind: ForgeKind.github,
        client: MockClient((_) async {
          calls++;
          return http.Response(
            '[]',
            200,
            headers: {
              'link': '<https://api.github.com/repos/o/r/pulls?page=99>; rel="next"',
            },
          );
        }),
      ),
      maxPages: 3,
    );

    await forge.pullRequests();

    expect(calls, 3);
  });

  test('caps results at limit even when the API returned more', () async {
    final forge = forgeWith(
      MockClient((_) async => http.Response(fixture('pulls.json'), 200)),
    );

    expect(await forge.pullRequests(limit: 2), hasLength(2));
  });

  test('caps issues at limit too', () async {
    final forge = forgeWith(
      MockClient((_) async => http.Response(fixture('issues.json'), 200)),
    );

    expect(await forge.issues(limit: 1), hasLength(1));
  });

  test('lets an auth failure reach the caller', () async {
    // The state layer decides what an expired token means for the UI; the
    // forge must not swallow it into an empty list.
    final forge = forgeWith(MockClient((_) async => http.Response('', 401)));

    await expectLater(
      forge.pullRequests(),
      throwsA(isA<ForgeUnauthenticated>()),
    );
  });

  test('turns an unreadable body into ForgeMalformed', () async {
    final forge = forgeWith(
      MockClient((_) async => http.Response('not json at all', 200)),
    );

    await expectLater(forge.pullRequests(), throwsA(isA<ForgeMalformed>()));
  });

  test('a body that is not a list reads as no rows', () async {
    // An object where a list belongs is a shape this version does not know.
    // It is not a crash, and it is not data either.
    final forge = forgeWith(
      MockClient((_) async => http.Response('{"message": "nope"}', 200)),
    );

    expect(await forge.pullRequests(), isEmpty);
  });

  test('reuses one cache across calls, so a 304 is served locally', () async {
    var bodies = 0;
    final forge = forgeWith(
      MockClient((req) async {
        if (req.headers['if-none-match'] != null) {
          return http.Response('', 304);
        }
        bodies++;
        return http.Response(
          fixture('issues.json'),
          200,
          headers: {'etag': 'W/"a"'},
        );
      }),
    );

    final first = await forge.issues();
    final second = await forge.issues();

    expect(bodies, 1, reason: 'the second call must revalidate, not refetch');
    expect(second.map((i) => i.number), first.map((i) => i.number));
  });

  test('does not follow a next link that names another host', () async {
    // The Link header is chosen by whatever answered the request. Following
    // it to a host this call never resolved would send the user's GitHub
    // token to that host; paging simply ends instead.
    final hosts = <String>[];
    final forge = forgeWith(
      MockClient((req) async {
        hosts.add(req.url.host);
        return http.Response(
          fixture('pulls.json'),
          200,
          headers: {
            'link':
                '<https://gitlab.com/api/v4/projects/1/merge_requests>; '
                'rel="next"',
          },
        );
      }),
    );

    final prs = await forge.pullRequests(limit: 50);

    expect(hosts, ['api.github.com']);
    // Ending paging is not an error: the rows already in hand are returned.
    expect(prs, isNotEmpty);
  });

  group('conversations', () {
    String comment(int id, String at, [String login = 'ann']) =>
        '{"id":$id,"user":{"login":"$login"},"created_at":"$at","body":"c$id"}';
    String review(int id, String at, String state, String body, String login) =>
        '{"id":$id,"user":{"login":"$login"},"submitted_at":"$at",'
        '"state":"$state","body":"$body"}';

    http.Response json(String body, [Map<String, String> headers = const {}]) =>
        http.Response(body, 200, headers: headers);

    test('pull request conversation reads three endpoints and merges them '
        'oldest first', () async {
      final paths = <String>[];
      final forge = forgeWith(
        MockClient((req) async {
          paths.add(req.url.path);
          if (req.url.path.endsWith('/issues/7/comments')) {
            return json('[${comment(1, '2024-01-01T00:00:03Z')}]');
          }
          if (req.url.path.endsWith('/pulls/7/reviews')) {
            return json(
              '[${review(2, '2024-01-01T00:00:01Z', 'APPROVED', 'ok', 'bob')}]',
            );
          }
          return json('[${comment(3, '2024-01-01T00:00:02Z')}]');
        }),
      );

      final c = await forge.pullRequestConversation(7);

      expect(
        paths,
        unorderedEquals([
          '/repos/o/r/issues/7/comments',
          '/repos/o/r/pulls/7/reviews',
          '/repos/o/r/pulls/7/comments',
        ]),
      );
      expect(c.entries.map((e) => e.runtimeType.toString()), [
        'ConversationReview',
        'ConversationThread',
        'ConversationComment',
      ]);
      expect(c.truncated, isFalse);
    });

    test(
      'verdicts come from every review, including empty commented ones',
      () async {
        final forge = forgeWith(
          MockClient((req) async {
            if (req.url.path.endsWith('/reviews')) {
              return json(
                '[${review(1, '2024-01-01T00:00:01Z', 'APPROVED', '', 'bob')},'
                '${review(2, '2024-01-01T00:00:02Z', 'COMMENTED', '', 'bob')}]',
              );
            }
            return json('[]');
          }),
        );

        final c = await forge.pullRequestConversation(7);

        expect(c.verdicts.single.reviewer.login, 'bob');
        expect(c.verdicts.single.verdict, ReviewVerdict.approved);
        // The empty commented review is only an envelope, so it has no row.
        expect(c.entries.whereType<ConversationReview>().length, 1);
      },
    );

    test('issue conversation reads only the issue comments endpoint', () async {
      final paths = <String>[];
      final forge = forgeWith(
        MockClient((req) async {
          paths.add(req.url.path);
          return json('[${comment(1, '2024-01-01T00:00:01Z')}]');
        }),
      );

      final c = await forge.issueConversation(4);

      expect(paths, ['/repos/o/r/issues/4/comments']);
      expect(c.entries, hasLength(1));
      expect(c.verdicts, isEmpty);
    });

    test('a number below one throws before any request', () {
      var calls = 0;
      final forge = forgeWith(
        MockClient((_) async {
          calls++;
          return json('[]');
        }),
      );

      expect(() => forge.pullRequestConversation(0), throwsArgumentError);
      expect(() => forge.issueConversation(0), throwsArgumentError);
      expect(calls, 0);
    });

    test('a list cut at the page cap trims the timeline to a true prefix', () async {
      final forge = GitHubForge(
        host: _host,
        maxPages: 1,
        http: ForgeHttp(
          kind: ForgeKind.github,
          client: MockClient((req) async {
            if (req.url.path.endsWith('/issues/7/comments')) {
              return json(
                '[${comment(1, '2024-01-01T00:00:01Z')},'
                '${comment(2, '2024-01-01T00:00:02Z')}]',
                {
                  'link':
                      '<https://api.github.com/repos/o/r/issues/7/comments'
                      '?per_page=100&page=2>; rel="next"',
                },
              );
            }
            if (req.url.path.endsWith('/reviews')) {
              return json(
                '[${review(3, '2024-01-01T00:00:01Z', 'APPROVED', 'a', 'bob')},'
                '${review(4, '2024-01-01T00:00:03Z', 'COMMENTED', 'late', 'bob')}]',
              );
            }
            return json('[]');
          }),
        ),
      );

      final c = await forge.pullRequestConversation(7);

      expect(c.truncated, isTrue);
      expect(c.shownUntil, DateTime.utc(2024, 1, 1, 0, 0, 2));
      expect(c.entries, hasLength(3));
      expect(c.entries.every((e) => !e.at!.isAfter(c.shownUntil!)), isTrue);
    });

    test('a cut list with no dated entry is still reported as cut', () async {
      final forge = GitHubForge(
        host: _host,
        maxPages: 1,
        http: ForgeHttp(
          kind: ForgeKind.github,
          client: MockClient((req) async {
            return json('[${comment(1, 'not a date')}]', {
              'link':
                  '<https://api.github.com/repos/o/r/issues/7/comments'
                  '?per_page=100&page=2>; rel="next"',
            });
          }),
        ),
      );

      final c = await forge.issueConversation(7);

      expect(c.truncated, isTrue);
      expect(c.shownUntil, isNull);
      expect(c.entries, hasLength(1));
    });

    test('a pull request whose cut list has no dated entry is still reported '
        'as cut', () async {
      final forge = GitHubForge(
        host: _host,
        maxPages: 1,
        http: ForgeHttp(
          kind: ForgeKind.github,
          client: MockClient((req) async {
            if (req.url.path.endsWith('/issues/7/comments')) {
              return json('[${comment(1, 'not a date')}]', {
                'link':
                    '<https://api.github.com/repos/o/r/issues/7/comments'
                    '?per_page=100&page=2>; rel="next"',
              });
            }
            return json('[]');
          }),
        ),
      );

      final c = await forge.pullRequestConversation(7);

      expect(c.truncated, isTrue);
      expect(c.shownUntil, isNull);
      expect(c.entries, hasLength(1));
    });

    test('a review after the cutoff does not set a verdict', () async {
      final forge = GitHubForge(
        host: _host,
        maxPages: 1,
        http: ForgeHttp(
          kind: ForgeKind.github,
          client: MockClient((req) async {
            if (req.url.path.endsWith('/issues/7/comments')) {
              return json('[${comment(1, '2024-01-01T00:00:02Z')}]', {
                'link':
                    '<https://api.github.com/repos/o/r/issues/7/comments'
                    '?per_page=100&page=2>; rel="next"',
              });
            }
            if (req.url.path.endsWith('/reviews')) {
              return json(
                '[${review(3, '2024-01-01T00:00:01Z', 'COMMENTED', 'hm', 'bob')},'
                '${review(4, '2024-01-01T00:00:09Z', 'APPROVED', '', 'bob')}]',
              );
            }
            return json('[]');
          }),
        ),
      );

      final c = await forge.pullRequestConversation(7);

      expect(c.truncated, isTrue);
      expect(c.verdicts, isEmpty);
    });

    test('with two lists cut, the earlier cutoff wins', () async {
      String next(String path) =>
          '<https://api.github.com/repos/o/r$path?per_page=100&page=2>; '
          'rel="next"';
      final forge = GitHubForge(
        host: _host,
        maxPages: 1,
        http: ForgeHttp(
          kind: ForgeKind.github,
          client: MockClient((req) async {
            if (req.url.path.endsWith('/issues/7/comments')) {
              return json(
                '[${comment(1, '2024-01-01T00:00:01Z')},'
                '${comment(2, '2024-01-01T00:00:02Z')}]',
                {'link': next('/issues/7/comments')},
              );
            }
            if (req.url.path.endsWith('/pulls/7/comments')) {
              return json(
                '[${comment(3, '2024-01-01T00:00:03Z')},'
                '${comment(4, '2024-01-01T00:00:04Z')}]',
                {'link': next('/pulls/7/comments')},
              );
            }
            return json('[]');
          }),
        ),
      );

      final c = await forge.pullRequestConversation(7);

      expect(c.shownUntil, DateTime.utc(2024, 1, 1, 0, 0, 2));
      expect(c.entries, hasLength(2));
      expect(c.entries.every((e) => !e.at!.isAfter(c.shownUntil!)), isTrue);
    });

    test(
      'an untimed review sets no verdict once the conversation is cut',
      () async {
        final forge = GitHubForge(
          host: _host,
          maxPages: 1,
          http: ForgeHttp(
            kind: ForgeKind.github,
            client: MockClient((req) async {
              if (req.url.path.endsWith('/issues/7/comments')) {
                return json('[${comment(1, '2024-01-01T00:00:02Z')}]', {
                  'link':
                      '<https://api.github.com/repos/o/r/issues/7/comments'
                      '?per_page=100&page=2>; rel="next"',
                });
              }
              if (req.url.path.endsWith('/reviews')) {
                return json(
                  '[{"id":5,"user":{"login":"bob"},"state":"APPROVED",'
                  '"body":"ok"}]',
                );
              }
              return json('[]');
            }),
          ),
        );

        final c = await forge.pullRequestConversation(7);

        expect(c.truncated, isTrue);
        expect(c.verdicts, isEmpty);
      },
    );

    test('lists that each fit one page are not truncated', () async {
      final forge = forgeWith(
        MockClient(
          (_) async => json('[${comment(1, '2024-01-01T00:00:01Z')}]'),
        ),
      );

      final c = await forge.pullRequestConversation(7);

      expect(c.truncated, isFalse);
      expect(c.shownUntil, isNull);
    });

    test('a next link to another host is not followed', () async {
      final hosts = <String>[];
      final forge = forgeWith(
        MockClient((req) async {
          hosts.add(req.url.host);
          return json('[${comment(1, '2024-01-01T00:00:01Z')}]', {
            'link': '<https://evil.example/x?page=2>; rel="next"',
          });
        }),
      );

      final c = await forge.issueConversation(4);

      expect(hosts.toSet(), {'api.github.com'});
      // Not followed, but rows were left behind, so the cut is said.
      expect(c.truncated, isTrue);
      expect(c.shownUntil, DateTime.utc(2024, 1, 1, 0, 0, 1));
      expect(c.entries, hasLength(1));
    });

    test('a revalidated first page still leads on to the second', () async {
      // GitHub answers a 304 without the Link header. Paging that read the
      // header alone would stop after the cached first page and report the
      // discussion as complete.
      const page2 =
          'https://api.github.com/repos/o/r/issues/4/comments?per_page=100&page=2';
      var revalidated = 0;
      final forge = forgeWith(
        MockClient((req) async {
          if (req.headers['if-none-match'] != null) {
            revalidated++;
            return http.Response('', 304);
          }
          if (req.url.queryParameters['page'] == '2') {
            return json('[${comment(2, '2024-01-01T00:00:02Z')}]', {
              'etag': 'W/"p2"',
            });
          }
          return json('[${comment(1, '2024-01-01T00:00:01Z')}]', {
            'etag': 'W/"p1"',
            'link': '<$page2>; rel="next"',
          });
        }),
      );

      final first = await forge.issueConversation(4);
      final second = await forge.issueConversation(4);

      expect(first.entries, hasLength(2));
      expect(revalidated, 2, reason: 'both pages are revalidated');
      expect(second.entries, hasLength(2));
      expect(second.truncated, isFalse);
    });

    test('a 404 on review comments fails the conversation', () async {
      final forge = forgeWith(
        MockClient((req) async {
          if (req.url.path.endsWith('/pulls/7/comments')) {
            return http.Response('', 404);
          }
          return json('[]');
        }),
      );

      await expectLater(
        forge.pullRequestConversation(7),
        throwsA(isA<ForgeNotVisible>()),
      );
    });

    test(
      'a 410 on issue comments reaches the caller as a server fault',
      () async {
        final forge = forgeWith(
          MockClient((_) async => http.Response('', 410)),
        );

        await expectLater(
          forge.issueConversation(4),
          throwsA(isA<ForgeServerFault>()),
        );
      },
    );
  });
}
