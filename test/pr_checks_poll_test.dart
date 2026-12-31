import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/forge.dart';
import 'package:mergelio/state/review.dart';

import 'support/ci_timing.dart';
import 'support/fake_forge.dart';

const _repo = '/r';
final _sha = 'a' * 40;

ChecksSummary _summary(List<CheckState> states) => ChecksSummary.from([
  for (var i = 0; i < states.length; i++)
    CheckRun(name: 'job $i', state: states[i]),
]);

void main() {
  late FakeForge forge;
  late ProviderContainer c;

  setUp(() {
    forge = FakeForge(
      host: const ForgeHost(
        kind: ForgeKind.gitlab,
        host: 'gitlab.com',
        owner: 'g',
        repo: 'r',
      ),
    );
    c = ProviderContainer(
      overrides: [
        ciTimingProvider.overrideWithValue(fastCiTiming),
        forgeProvider.overrideWith((ref, p) async => forge),
      ],
    );
  });
  tearDown(() => c.dispose());

  final key = pullRequestChecksProvider((repoPath: _repo, sha: _sha));

  test(
    'a restart whose jobs are not listed yet shows them once they are',
    () async {
      forge.checksBySha[_sha] = _summary([
        CheckState.success,
        CheckState.failure,
      ]);
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await c.read(key.future);

      // Straight after a retry the forge can list no jobs at all for a moment.
      forge.checksBySha[_sha] = const ChecksSummary(
        overall: ChecksOverall.none,
      );
      ciRestarted(c, (repo: _repo, sha: _sha));
      expect((await c.read(key.future))!.runs, isEmpty);

      forge.checksBySha[_sha] = _summary([
        CheckState.success,
        CheckState.queued,
      ]);
      await Future<void>.delayed(
        fastCiTiming.restartPoll + const Duration(milliseconds: 300),
      );

      expect(c.read(key).valueOrNull!.runs, hasLength(2));
    },
    timeout: const Timeout(Duration(seconds: 30)),
  );

  test('jobs still going are read again while shown', () async {
    forge.checksBySha[_sha] = _summary([CheckState.running]);
    final sub = c.listen(key, (_, _) {});
    addTearDown(sub.close);
    await c.read(key.future);

    forge.checksBySha[_sha] = _summary([CheckState.success]);
    await Future<void>.delayed(
      fastCiTiming.runsPoll + const Duration(milliseconds: 300),
    );

    expect(c.read(key).valueOrNull!.overall, ChecksOverall.success);
  }, timeout: const Timeout(Duration(seconds: 30)));

  test('finished jobs with no restart are read once', () async {
    forge.checksBySha[_sha] = _summary([CheckState.failure]);
    final sub = c.listen(key, (_, _) {});
    addTearDown(sub.close);
    await c.read(key.future);
    final reads = forge.checksCalls;

    await Future<void>.delayed(
      fastCiTiming.restartPoll + const Duration(milliseconds: 300),
    );

    expect(forge.checksCalls, reads);
  }, timeout: const Timeout(Duration(seconds: 30)));
}
