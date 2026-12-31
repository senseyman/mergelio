import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/ci_log.dart';
import 'package:mergelio/domain/forge/forge_error.dart';
import 'package:mergelio/domain/forge/forge_host.dart';
import 'package:mergelio/domain/forge/models.dart';
import 'package:mergelio/state/ci.dart';
import 'package:mergelio/state/forge.dart';

import 'support/ci_timing.dart';
import 'support/fake_forge.dart';

const _repo = '/r';
const _gitlab = ForgeHost(
  kind: ForgeKind.gitlab,
  host: 'gitlab.com',
  owner: 'g',
  repo: 'r',
);
const _sha = 'abcdef1';

CiRun _run(CheckState state, {List<CiJob>? jobs}) => CiRun(
  id: '1',
  name: 'CI',
  state: state,
  jobs: jobs ?? [CiJob(id: '11', name: 'test', state: state, hasLog: true)],
);

void main() {
  late FakeForge forge;
  late ProviderContainer c;

  setUp(() {
    forge = FakeForge(
      host: const ForgeHost(
        kind: ForgeKind.github,
        host: 'github.com',
        owner: 'o',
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

  group('commitCiRunsProvider', () {
    test('reads the runs only once the commit has stayed selected', () async {
      forge.ciRunsBySha[_sha] = [_run(CheckState.success)];
      final sub = c.listen(
        commitCiRunsProvider((repo: _repo, sha: _sha)),
        (_, _) {},
      );
      addTearDown(sub.close);

      await Future<void>.delayed(fastCiTiming.readDelay ~/ 2);
      expect(forge.ciRunReads, isEmpty, reason: 'still within the delay');
      final runs = await c.read(
        commitCiRunsProvider((repo: _repo, sha: _sha)).future,
      );
      expect(runs!.single.name, 'CI');
      expect(forge.ciRunReads, [_sha]);
    });

    test('a commit only passed over is never read', () async {
      final sub = c.listen(
        commitCiRunsProvider((repo: _repo, sha: _sha)),
        (_, _) {},
      );
      await Future<void>.delayed(fastCiTiming.readDelay ~/ 2);
      sub.close();
      await Future<void>.delayed(fastCiTiming.readDelay * 2);
      expect(forge.ciRunReads, isEmpty);
    });

    test('finished runs are kept once nobody shows them', () async {
      forge.ciRunsBySha[_sha] = [_run(CheckState.success)];
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      await c.read(key.future);
      sub.close();
      await Future<void>.delayed(Duration.zero);

      final again = c.listen(key, (_, _) {});
      addTearDown(again.close);
      await c.read(key.future);
      expect(forge.ciRunReads, [_sha], reason: 'read again');
    });

    test('runs still going are read again while shown', () async {
      forge.ciRunsBySha[_sha] = [_run(CheckState.running)];
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await c.read(key.future);

      forge.ciRunsBySha[_sha] = [_run(CheckState.success)];
      await Future<void>.delayed(
        fastCiTiming.runsPoll + fastCiTiming.readDelay * 2,
      );

      expect(forge.ciRunReads.length, greaterThanOrEqualTo(2));
      expect(c.read(key).valueOrNull!.single.state, CheckState.success);
    }, timeout: const Timeout(Duration(seconds: 60)));

    test(
      'after a restart, finished runs are read again until it shows',
      () async {
        // Right after a re-run the forge can still list the old attempt as
        // finished; keeping that would hide the restart until a manual refresh.
        forge.ciRunsBySha[_sha] = [_run(CheckState.failure)];
        final key = commitCiRunsProvider((repo: _repo, sha: _sha));
        final sub = c.listen(key, (_, _) {});
        addTearDown(sub.close);
        await c.read(key.future);

        noteCiRestart(c, (repo: _repo, sha: _sha));
        c.invalidate(key);
        await c.read(key.future);
        // The forge catches up a moment later.
        forge.ciRunsBySha[_sha] = [_run(CheckState.running)];
        await Future<void>.delayed(
          fastCiTiming.restartPoll + fastCiTiming.readDelay * 2,
        );

        expect(c.read(key).valueOrNull!.single.state, CheckState.running);
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test('a restart long past keeps finished runs as usual', () async {
      forge.ciRunsBySha[_sha] = [_run(CheckState.success)];
      noteCiRestart(c, (
        repo: _repo,
        sha: _sha,
      ), at: DateTime.now().subtract(fastCiTiming.restartGrace * 2));
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      await c.read(key.future);
      sub.close();
      await Future<void>.delayed(Duration.zero);
      expect(c.exists(key), isTrue, reason: 'kept, as finished runs are');
    });

    test('restarting CI reads a kept commit again', () async {
      forge.ciRunsBySha[_sha] = [_run(CheckState.failure)];
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      await c.read(key.future);
      sub.close();
      await Future<void>.delayed(Duration.zero);
      expect(c.exists(key), isTrue);

      forge.ciRunsBySha[_sha] = [_run(CheckState.running)];
      ciRestarted(c, (repo: _repo, sha: _sha));
      final again = c.listen(key, (_, _) {});
      addTearDown(again.close);

      expect((await c.read(key.future))!.single.state, CheckState.running);
      expect(ciRestartedRecently(c, (repo: _repo, sha: _sha)), isTrue);
    });

    test('restarts that age past their grace are forgotten', () async {
      // Noted just inside its grace, then left to age out of it.
      noteCiRestart(
        c,
        (repo: _repo, sha: 'old0000'),
        at: DateTime.now().subtract(
          fastCiTiming.restartGrace - const Duration(milliseconds: 300),
        ),
      );
      expect(ciRestartsNoted(c), 1);
      await Future<void>.delayed(const Duration(milliseconds: 400));

      noteCiRestart(c, (repo: _repo, sha: _sha));

      expect(ciRestartsNoted(c), 1);
      expect(ciRestartedRecently(c, (repo: _repo, sha: _sha)), isTrue);
    });

    test('an empty read just after a restart keeps the jobs shown', () async {
      // Straight after a retry the forge can list no jobs for a moment;
      // showing "no checks" then would read as the CI having vanished.
      forge.ciRunsBySha[_sha] = [_run(CheckState.failure)];
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await c.read(key.future);

      forge.ciRunsBySha[_sha] = const [];
      ciRestarted(c, (repo: _repo, sha: _sha));
      final during = await c.read(key.future);

      expect(during!.single.jobs.single.state, CheckState.failure);
    });

    test('an empty read with no restart is shown as empty', () async {
      forge.ciRunsBySha[_sha] = [_run(CheckState.failure)];
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await c.read(key.future);

      forge.ciRunsBySha[_sha] = const [];
      c.invalidate(key);

      expect(await c.read(key.future), isEmpty);
    });

    test('a commit no CI ran for is not kept: CI may still start', () async {
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = c.listen(key, (_, _) {});
      await c.read(key.future);
      sub.close();
      await Future<void>.delayed(Duration.zero);
      final again = c.listen(key, (_, _) {});
      addTearDown(again.close);
      await c.read(key.future);
      expect(forge.ciRunReads, [_sha, _sha]);
    });

    test('only so many finished commits are kept', () async {
      final shas = [
        for (var i = 0; i <= kCiRunsKept; i++) 'abc${'$i'.padLeft(4, '0')}',
      ];
      final keys = [
        for (final sha in shas) commitCiRunsProvider((repo: _repo, sha: sha)),
      ];
      for (final sha in shas) {
        forge.ciRunsBySha[sha] = [_run(CheckState.success)];
      }
      for (final k in keys) {
        final sub = c.listen(k, (_, _) {});
        await c.read(k.future);
        sub.close();
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(c.exists(keys.first), isFalse, reason: 'the oldest was kept');
      expect(c.exists(keys.last), isTrue);
    }, timeout: const Timeout(Duration(seconds: 120)));

    test('a repository with no forge has no runs, and asks nothing', () async {
      final none = ProviderContainer(
        overrides: [
          ciTimingProvider.overrideWithValue(fastCiTiming),
          forgeProvider.overrideWith((ref, p) async => null),
        ],
      );
      addTearDown(none.dispose);
      final key = commitCiRunsProvider((repo: _repo, sha: _sha));
      final sub = none.listen(key, (_, _) {});
      addTearDown(sub.close);
      expect(await none.read(key.future), isNull);
    });
  });

  group('jobLogProvider', () {
    test('reads and styles the log', () async {
      forge.jobLogs['11'] = const JobLog(text: '\x1b[31mboom\x1b[0m\n');
      final key = jobLogProvider((repo: _repo, jobId: '11', active: false));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);

      final view = await c.read(key.future);

      expect(view!.lines.single.spans.single.text, 'boom');
      expect(view.truncated, isFalse);
    });

    test('a running job is read again while its log is shown', () async {
      // GitLab serves a running job's trace as it grows.
      forge = FakeForge(host: _gitlab);
      c.dispose();
      c = ProviderContainer(
        overrides: [
          ciTimingProvider.overrideWithValue(fastCiTiming),
          forgeProvider.overrideWith((ref, p) async => forge),
        ],
      );
      forge.jobLogs['11'] = const JobLog(text: 'one\n');
      final key = jobLogProvider((repo: _repo, jobId: '11', active: true));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await c.read(key.future);

      forge.jobLogs['11'] = const JobLog(text: 'one\ntwo\n');
      await Future<void>.delayed(
        fastCiTiming.jobLogPoll + const Duration(milliseconds: 300),
      );

      expect(forge.jobLogReads.length, greaterThanOrEqualTo(2));
      expect(c.read(key).valueOrNull!.lines, hasLength(2));
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('a slow log read is not overlapped by the next poll', () async {
      final slow = _SlowForge(host: _gitlab);
      c.dispose();
      c = ProviderContainer(
        overrides: [
          ciTimingProvider.overrideWithValue(fastCiTiming),
          forgeProvider.overrideWith((ref, p) async => slow),
        ],
      );
      final key = jobLogProvider((repo: _repo, jobId: '11', active: true));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(
        fastCiTiming.jobLogPoll + const Duration(seconds: 1),
      );
      expect(slow.reads, 1, reason: 'polled while the first read ran');

      // Released, the read finishes and only then is the next one scheduled:
      // one poll later there has been exactly one more.
      slow.release();
      await Future<void>.delayed(fastCiTiming.jobLogPoll * 1.5);
      expect(slow.reads, 2);
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('a finished job is read once', () async {
      forge.jobLogs['11'] = const JobLog(text: 'done\n');
      final key = jobLogProvider((repo: _repo, jobId: '11', active: false));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await c.read(key.future);
      await Future<void>.delayed(
        fastCiTiming.jobLogPoll + const Duration(milliseconds: 300),
      );
      expect(forge.jobLogReads, ['11']);
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('a running GitHub job is not asked for its log', () async {
      // GitHub's log endpoint is not a live view, and asking every few
      // seconds would spend the hourly budget on nothing.
      forge.jobLogs['11'] = const JobLog(text: 'partial\n');
      final key = jobLogProvider((repo: _repo, jobId: '11', active: true));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);

      final view = await c.read(key.future);
      await Future<void>.delayed(
        fastCiTiming.jobLogPoll + const Duration(milliseconds: 300),
      );

      expect(view!.afterFinish, isTrue);
      expect(forge.jobLogReads, isEmpty);
    }, timeout: const Timeout(Duration(seconds: 30)));

    test('a running job with no log yet is empty, not an error', () async {
      forge = FakeForge(host: _gitlab);
      c.dispose();
      c = ProviderContainer(
        overrides: [
          ciTimingProvider.overrideWithValue(fastCiTiming),
          forgeProvider.overrideWith((ref, p) async => forge),
        ],
      );
      final key = jobLogProvider((repo: _repo, jobId: '11', active: true));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      final view = await c.read(key.future);
      expect(view!.lines, isEmpty);
    });

    test('a finished job whose log is gone is an error', () async {
      final key = jobLogProvider((repo: _repo, jobId: '11', active: false));
      final sub = c.listen(key, (_, _) {});
      addTearDown(sub.close);
      await expectLater(c.read(key.future), throwsA(isA<ForgeNotVisible>()));
    });
  });
}

/// Holds every log read until [release]d, then answers at once.
class _SlowForge extends FakeForge {
  _SlowForge({required super.host});

  var reads = 0;
  final _gate = Completer<void>();

  void release() => _gate.complete();

  @override
  Future<JobLog> jobLog(String jobId, {int maxChars = kJobLogTail}) async {
    reads++;
    await _gate.future;
    return const JobLog(text: 'x\n');
  }
}
