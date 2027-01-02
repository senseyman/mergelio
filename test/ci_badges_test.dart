import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/data/forge/forge_credentials.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/domain/git/models.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/ci_badges.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/repo_data.dart';

import 'support/fake_forge.dart';

const _repo = '/r';
String _sha(int i) => '$i'.padLeft(40, '0');

RemoteBranch _remote(String branch, int tip, {String remote = 'origin'}) =>
    RemoteBranch(remote: remote, branch: branch, tip: _sha(tip));

ChecksSummary _checks(CheckState s) =>
    ChecksSummary.from([CheckRun(name: 'j', state: s)]);

void main() {
  group('badgeTips', () {
    test('puts the current upstream and the trunk first', () {
      final data = RepoData(
        branches: const [
          Branch(name: 'feature', current: true, upstream: 'origin/feature'),
        ],
        remoteBranches: [
          _remote('aaa', 1),
          _remote('main', 2),
          _remote('feature', 3),
        ],
        defaultBranch: 'main',
      );
      expect(badgeTips(data), [_sha(3), _sha(2), _sha(1)]);
    });

    test('branches with a local counterpart come before the rest', () {
      final data = RepoData(
        remoteBranches: [
          _remote('zzz', 1),
          const RemoteBranch(
            remote: 'origin',
            branch: 'mine',
            hasLocal: true,
          ).copyWith(tip: _sha(2)),
        ],
      );
      expect(badgeTips(data), [_sha(2), _sha(1)]);
    });

    test('branches of one kind keep the order git lists them in', () {
      // A sort that is not stable reshuffles long lists; the rest must stay
      // in git's order so the same tips are picked every refresh.
      final data = RepoData(
        remoteBranches: [for (var i = 0; i < 40; i++) _remote('b$i', 100 + i)],
      );
      expect(badgeTips(data), [for (var i = 0; i < 20; i++) _sha(100 + i)]);
    });

    test('only origin, each commit once, at most the cap', () {
      final data = RepoData(
        remoteBranches: [
          _remote('x', 1, remote: 'fork'),
          _remote('a', 2),
          _remote('b', 2),
          for (var i = 0; i < 30; i++) _remote('n$i', 100 + i),
        ],
      );
      final tips = badgeTips(data);
      expect(tips, isNot(contains(_sha(1))));
      expect(tips.where((t) => t == _sha(2)), hasLength(1));
      expect(tips, hasLength(kBadgeTips));
    });
  });

  group('graphCiBadgesProvider', () {
    late FakeForge forge;
    late ForgeToken? token;
    late ForgePanel panel;
    late RepoData data;

    ProviderContainer container() {
      final c = ProviderContainer(
        overrides: [
          forgeProvider.overrideWith((ref, p) async => forge),
          forgeTokenProvider.overrideWith((ref, p) async => token),
          pullRequestPanelProvider.overrideWith((ref, p) async => panel),
          repoDataProvider.overrideWith((ref, p) async {
            ref.keepAlive();
            return data;
          }),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    setUp(() {
      forge = FakeForge(
        host: const ForgeHost(
          kind: ForgeKind.github,
          host: 'github.com',
          owner: 'o',
          repo: 'r',
        ),
      );
      token = const ForgeToken('ghp_x');
      panel = const ForgePanel();
      data = RepoData(remoteBranches: [_remote('main', 1), _remote('b', 2)]);
    });

    test('reads the origin tips the request list has not', () async {
      panel = ForgePanel(checksBySha: {_sha(1): _checks(CheckState.success)});
      forge.checksBySha[_sha(2)] = _checks(CheckState.failure);
      final c = container();

      final badges = await _badges(c);

      expect(badges[_sha(1)], ChecksOverall.success);
      expect(badges[_sha(2)], ChecksOverall.failure);
      expect(forge.checkedRefs, [_sha(2)], reason: 'read a tip twice');
    });

    test('a tip whose CI finished is not read again', () async {
      forge.checksBySha[_sha(1)] = _checks(CheckState.success);
      forge.checksBySha[_sha(2)] = _checks(CheckState.running);
      final c = container();
      await _badges(c);
      expect(forge.checkedRefs, [_sha(1), _sha(2)]);

      // The request list refreshes on the forge poll.
      c.invalidate(pullRequestPanelProvider(_repo));
      final badges = await _badges(c);

      expect(forge.checkedRefs, [_sha(1), _sha(2), _sha(2)]);
      expect(badges[_sha(1)], ChecksOverall.success);
    });

    test('a reload that leaves the tips as they were reads nothing', () async {
      forge.checksBySha[_sha(1)] = _checks(CheckState.running);
      final repo = StateController<RepoData>(data);
      final c = ProviderContainer(
        overrides: [
          forgeProvider.overrideWith((ref, p) async => forge),
          forgeTokenProvider.overrideWith((ref, p) async => token),
          pullRequestPanelProvider.overrideWith((ref, p) async => panel),
          repoDataProvider.overrideWith((ref, p) async {
            ref.keepAlive();
            return repo.state;
          }),
        ],
      );
      addTearDown(c.dispose);
      await _badges(c);
      final reads = forge.checkedRefs.length;

      // A save in the working tree: a new RepoData, the same tips.
      repo.state = data.copyWith(working: const []);
      c.invalidate(repoDataProvider(_repo));
      await c.read(repoDataProvider(_repo).future);
      await Future<void>.delayed(Duration.zero);
      await c.read(graphCiBadgesProvider(_repo).future);

      expect(forge.checkedRefs, hasLength(reads));
    });

    test('a re-run lets a finished tip be read again', () async {
      forge.checksBySha[_sha(1)] = _checks(CheckState.failure);
      final c = container();
      await _badges(c);

      forge.checksBySha[_sha(1)] = _checks(CheckState.running);
      ciRestarted(c, (repo: _repo, sha: _sha(1)));
      c.invalidate(pullRequestPanelProvider(_repo));
      final badges = await _badges(c);

      expect(badges[_sha(1)], ChecksOverall.running);
    });

    test('with no token only what is already known is shown', () async {
      token = null;
      panel = ForgePanel(checksBySha: {_sha(1): _checks(CheckState.success)});
      final c = container();

      final badges = await _badges(c);

      expect(badges.keys, [_sha(1)]);
      expect(forge.checkedRefs, isEmpty);
    });

    test(
      'a commit opened later shows its badge without another read',
      () async {
        final c = container();
        final sub = c.listen(graphBadgesProvider(_repo), (_, _) {});
        addTearDown(sub.close);
        await c.read(graphCiBadgesProvider(_repo).future);
        final reads = forge.checkedRefs.length;

        noteCiSeen(
          c,
          (repo: _repo, sha: _sha(9)),
          [
            const CiRun(
              id: '1',
              name: 'CI',
              state: CheckState.failure,
              jobs: [CiJob(id: '2', name: 'j', state: CheckState.failure)],
            ),
          ],
        );
        await Future<void>.delayed(Duration.zero);

        expect(
          c.read(graphBadgesProvider(_repo))[_sha(9)],
          ChecksOverall.failure,
        );
        expect(forge.checkedRefs, hasLength(reads));
      },
    );

    test('commits whose checks were opened show what they said', () async {
      final c = container();
      noteCiSeen(
        c,
        (repo: _repo, sha: _sha(9)),
        [
          const CiRun(
            id: '1',
            name: 'CI',
            state: CheckState.running,
            jobs: [CiJob(id: '2', name: 'j', state: CheckState.running)],
          ),
        ],
      );

      final sub = c.listen(graphBadgesProvider(_repo), (_, _) {});
      addTearDown(sub.close);
      final badges = c.read(graphBadgesProvider(_repo));

      expect(badges[_sha(9)], ChecksOverall.running);
    });

    test('a tip that cannot be read costs only its badge', () async {
      forge.checksErrorsBySha[_sha(2)] = const ForgeServerFault(500);
      forge.checksBySha[_sha(1)] = _checks(CheckState.success);
      final c = container();

      final badges = await _badges(c);

      expect(badges.keys, [_sha(1)]);
    });

    test('no forge, no badges, nothing read', () async {
      final c = ProviderContainer(
        overrides: [
          forgeProvider.overrideWith((ref, p) async => null),
          repoDataProvider.overrideWith((ref, p) async {
            ref.keepAlive();
            return data;
          }),
        ],
      );
      addTearDown(c.dispose);
      expect(await _badges(c), isEmpty);
    });

    test('a commit with no CI shows no badge', () async {
      forge.checksBySha[_sha(1)] = const ChecksSummary(
        overall: ChecksOverall.none,
      );
      final c = container();
      final badges = await _badges(c);
      expect(badges.containsKey(_sha(1)), isFalse);
    });
  });

  test('a badge from opened checks agrees with one from a CI read', () {
    for (final states in [
      [CheckState.success, CheckState.skipped],
      [CheckState.success],
      [CheckState.failure, CheckState.success],
      [CheckState.running, CheckState.success],
      [CheckState.cancelled, CheckState.success],
      [CheckState.unknown],
    ]) {
      final summary = ChecksSummary.from([
        for (final st in states) CheckRun(name: 'j', state: st),
      ]);
      final runs = [
        CiRun(
          id: '1',
          name: 'CI',
          state: CheckState.unknown,
          jobs: [for (final st in states) CiJob(id: '1', name: 'j', state: st)],
        ),
      ];
      expect(overallOfRuns(runs), summary.overall, reason: '$states');
    }
  });

  test('opening a commit\'s checks records them for its badge', () async {
    final forge = FakeForge(
      host: const ForgeHost(
        kind: ForgeKind.github,
        host: 'github.com',
        owner: 'o',
        repo: 'r',
      ),
    );
    forge.ciRunsBySha['abcdef1'] = const [
      CiRun(
        id: '1',
        name: 'CI',
        state: CheckState.failure,
        jobs: [CiJob(id: '2', name: 'j', state: CheckState.failure)],
      ),
    ];
    final c = ProviderContainer(
      overrides: [forgeProvider.overrideWith((ref, p) async => forge)],
    );
    addTearDown(c.dispose);
    final key = commitCiRunsProvider((repo: _repo, sha: 'abcdef1'));
    final sub = c.listen(key, (_, _) {});
    addTearDown(sub.close);
    await c.read(key.future);

    expect(ciSeenFor(c, _repo)['abcdef1'], ChecksOverall.failure);
  });
}

/// The badges, read the way the graph reads them: while listened to.
Future<Map<String, ChecksOverall>> _badges(ProviderContainer c) async {
  final sub = c.listen(graphCiBadgesProvider(_repo), (_, _) {});
  addTearDown(sub.close);
  return c.read(graphCiBadgesProvider(_repo).future);
}
