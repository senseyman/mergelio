import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/forge/ci_log.dart';
import '../domain/forge/forge_error.dart';
import '../domain/forge/forge_host.dart';
import '../domain/forge/models.dart';
import 'forge.dart';
import 'review.dart';

/// Which commit of which repository a CI read is for.
typedef CiKey = ({String repo, String sha});

/// Whether the commit details panel's Checks section is open. Closed, it
/// reads nothing from the forge — except for a job log dialog still open,
/// which goes on following its job until it is closed. One setting for every commit, so closing it
/// once keeps CI out of the way while moving through history.
final commitChecksOpenProvider = StateProvider<bool>((ref) => true);

/// How long a commit has to stay selected before its CI is read. Moving
/// through the graph with the keyboard passes over commits nobody looks at,
/// and each read costs three forge requests.
const ciReadDelay = Duration(milliseconds: 400);

/// How often runs still going are read again while they are shown.
const ciRunsPoll = Duration(seconds: 15);

/// How often a running job's log is read again while it is open.
const jobLogPoll = Duration(seconds: 5);

/// How many commits' finished runs are kept once nobody shows them. Each is
/// small, but a long session opens many commits.
const kCiRunsKept = 50;

/// The finished runs kept, oldest first, by the link keeping each alive.
final _ciRunsKeptProvider = Provider<Map<CiKey, KeepAliveLink>>((ref) => {});

/// How long after a re-run a commit's runs are read as if still going.
/// Straight after a re-run the forge can still list the old attempt as
/// finished; read as final, that would be kept and the restart never show.
const ciRestartGrace = Duration(seconds: 60);

/// How often a commit's runs are read during [ciRestartGrace].
const ciRestartPoll = Duration(seconds: 5);

/// When each commit's CI was last restarted from here.
final _ciRestartsProvider = Provider<Map<CiKey, DateTime>>((ref) => {});

/// Notes that CI on [key]'s commit was just restarted, [at] now unless given.
/// Restarts past [ciRestartGrace] are dropped on the way, so the notes stay
/// as few as the restarts still in their grace.
void noteCiRestart(ProviderContainer container, CiKey key, {DateTime? at}) {
  final notes = container.read(_ciRestartsProvider)
    ..removeWhere((_, when) => !_recent(when));
  final when = at ?? DateTime.now();
  if (_recent(when)) notes[key] = when;
}

/// How many restarts are noted, for tests.
@visibleForTesting
int ciRestartsNoted(ProviderContainer container) =>
    container.read(_ciRestartsProvider).length;

/// What follows restarting CI on [key]'s commit, from wherever it was
/// restarted: the restart noted, and the commit's runs and its request badge
/// read again so the restarted work shows as running.
void ciRestarted(ProviderContainer container, CiKey key) {
  noteCiRestart(container, key);
  container.invalidate(commitCiRunsProvider(key));
  container.invalidate(
    pullRequestChecksProvider((repoPath: key.repo, sha: key.sha)),
  );
}

/// Whether CI on [key]'s commit was restarted within [ciRestartGrace].
bool ciRestartedRecently(ProviderContainer container, CiKey key) =>
    _recent(container.read(_ciRestartsProvider)[key]);

/// [ciRestartedRecently], read from inside a provider.
bool ciRestartedRecentlyFor(Ref ref, CiKey key) =>
    _recent(ref.read(_ciRestartsProvider)[key]);

bool _recent(DateTime? at) =>
    at != null && DateTime.now().difference(at) < ciRestartGrace;

/// The CI runs for one commit, or null when the repository has no forge.
///
/// Runs that have all finished cannot change, so they are kept after nobody
/// shows them and a commit opened again costs nothing. Runs still going are
/// read again every [ciRunsPoll] while shown. A commit nothing ran for is not
/// kept: CI may simply not have started yet.
final commitCiRunsProvider = FutureProvider.autoDispose
    .family<List<CiRun>?, CiKey>((ref, key) async {
      var shown = true;
      ref.onDispose(() => shown = false);
      final forge = await ref.watch(forgeProvider(key.repo).future);
      if (forge == null) return null;
      await Future<void>.delayed(ciReadDelay);
      // Passed over: the result would go nowhere, so nothing is asked.
      if (!shown) return const [];
      final runs = await forge.ciRuns(key.sha);
      final restarted = _recent(ref.read(_ciRestartsProvider)[key]);
      if (runs.any((r) => r.active)) {
        final poll = Timer(ciRunsPoll, ref.invalidateSelf);
        ref.onDispose(poll.cancel);
      } else if (restarted) {
        // Not kept, and read again soon: the restart may not show yet.
        final poll = Timer(ciRestartPoll, ref.invalidateSelf);
        ref.onDispose(poll.cancel);
      } else if (runs.isNotEmpty) {
        final kept = ref.read(_ciRunsKeptProvider);
        final link = ref.keepAlive();
        kept.remove(key)?.close();
        kept[key] = link;
        ref.onDispose(() {
          if (identical(kept[key], link)) kept.remove(key);
        });
        while (kept.length > kCiRunsKept) {
          kept.remove(kept.keys.first)!.close();
        }
      }
      return runs;
    });

/// Which job's log, and whether the job is still going — a running job's log
/// is read again every [jobLogPoll] where the forge serves it live
/// ([servesLiveJobLogs]), a finished one once.
typedef JobLogKey = ({String repo, String jobId, bool active});

/// A job's log, styled for showing. [afterFinish] means the forge serves the
/// log only once the job is done, and the job is not done yet.
class CiLogView {
  final List<CiLogLine> lines;
  final bool truncated;
  final bool afterFinish;

  const CiLogView(
    this.lines, {
    this.truncated = false,
    this.afterFinish = false,
  });
}

/// Whether [kind] serves a running job's log as it grows. GitLab's trace
/// does, and its own pages poll it. GitHub's log download is not its live
/// view — its pages stream running output another way — so a running job
/// there is not asked: a read every few seconds would spend the hourly budget
/// with nothing to show for it. Its log is read once the runs say it is done.
bool servesLiveJobLogs(ForgeKind kind) => kind == ForgeKind.gitlab;

/// A job's log as styled lines, or null when the repository has no forge.
///
/// A running job may have no log to serve yet; that reads as an empty log and
/// is tried again, where a finished job's missing log is an error to show.
final jobLogProvider = FutureProvider.autoDispose.family<CiLogView?, JobLogKey>(
  (ref, key) async {
    final forge = await ref.watch(forgeProvider(key.repo).future);
    if (forge == null) return null;
    if (key.active && !servesLiveJobLogs(forge.host.kind)) {
      return const CiLogView([], afterFinish: true);
    }
    // The next read is scheduled only once this one is done, so a slow
    // download is never overlapped by the poll after it.
    var alive = true;
    ref.onDispose(() => alive = false);
    void pollAgain() {
      if (!key.active || !alive) return;
      final poll = Timer(jobLogPoll, ref.invalidateSelf);
      ref.onDispose(poll.cancel);
    }

    try {
      final JobLog log;
      try {
        log = await forge.jobLog(key.jobId);
      } on ForgeNotVisible {
        if (key.active) return const CiLogView([]);
        rethrow;
      }
      return CiLogView(
        await parseCiLogOffThread(log.text),
        truncated: log.truncated,
      );
    } finally {
      pollAgain();
    }
  },
);
