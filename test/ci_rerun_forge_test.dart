import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/data/forge/forge_http.dart';
import 'package:mergelio/data/forge/github_forge.dart';
import 'package:mergelio/data/forge/gitlab_forge.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';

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

void main() {
  late List<http.Request> seen;

  GitHubForge github(int status, {bool token = true}) => GitHubForge(
    host: _gh,
    http: ForgeHttp(
      kind: ForgeKind.github,
      token: token ? const ForgeToken('ghp_x') : null,
      client: MockClient((req) async {
        seen.add(req);
        return http.Response(status == 201 ? '' : '{"message":"no"}', status);
      }),
    ),
  );

  GitlabForge gitlab(int status) => GitlabForge(
    host: _gl,
    http: ForgeHttp(
      kind: ForgeKind.gitlab,
      token: const ForgeToken('glpat-x'),
      client: MockClient((req) async {
        seen.add(req);
        return http.Response(status == 201 ? '{"id":312}' : '{}', status);
      }),
    ),
  );

  setUp(() => seen = []);

  group('GitHub rerunJob', () {
    test('posts to the job\'s rerun endpoint', () async {
      await github(201).rerunJob('11');
      expect(seen.single.method, 'POST');
      expect(seen.single.url.path, '/repos/o/r/actions/jobs/11/rerun');
    });

    test('an id that is not a number is refused before any request', () async {
      await expectLater(github(201).rerunJob('11/../x'), throwsArgumentError);
      expect(seen, isEmpty);
    });

    test('a refusal reaches the caller as one', () async {
      await expectLater(
        github(403).rerunJob('11'),
        throwsA(isA<ForgeForbidden>()),
      );
    });

    test('with no token nothing goes out', () async {
      await expectLater(
        github(201, token: false).rerunJob('11'),
        throwsA(isA<ForgeError>()),
      );
      expect(seen, isEmpty);
    });
  });

  group('GitLab rerunJob', () {
    test('posts to the job\'s retry endpoint', () async {
      await gitlab(201).rerunJob('311');
      expect(seen.single.method, 'POST');
      expect(
        seen.single.url.path,
        '/api/v4/projects/group%2Fsub%2Fapp/jobs/311/retry',
      );
    });

    test('an id that is not a number is refused before any request', () async {
      await expectLater(gitlab(201).rerunJob('-1'), throwsArgumentError);
      expect(seen, isEmpty);
    });

    test('a job GitLab will not retry reaches the caller as refused', () async {
      await expectLater(
        gitlab(403).rerunJob('311'),
        throwsA(isA<ForgeForbidden>()),
      );
    });
  });
}
