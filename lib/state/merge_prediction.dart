import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/git/git_providers.dart';
import '../domain/git/git_reader.dart';
import '../domain/git/git_service.dart';
import '../domain/git/git_toolchain.dart';
import '../domain/git/merge_prediction.dart';
import 'repo_data.dart';
import 'settings.dart';
import 'settings_controller.dart';

/// How many local branches are checked for merging into the current one.
const kForecastBranches = 50;

/// Whether a git version answers `merge-tree --stdin`, which conflict
/// prediction runs on.
bool forecastSupported(String gitVersion) =>
    gitVersionAtLeast(gitVersion, 2, 40);

/// What merging would come to in one repository, as of its current refs.
class MergeForecast {
  /// The branch merges go into: the one checked out. Null on a detached HEAD.
  final String? into;

  /// By local branch name, what merging it into [into] would come to. A
  /// branch git would not merge — unrelated history — has no entry.
  final Map<String, MergePrediction> branches;

  /// What pulling would come to: merging the upstream into [into]. Only when
  /// the two have diverged and pulling merges; a pull that rebases replays
  /// commit by commit and can conflict differently, so it is not predicted.
  final MergePrediction? pull;

  /// The tips the forecast was worked out for, so what shows can be checked
  /// against the repository as it is now ([liveForecast]).
  final String intoTip;
  final Map<String, String> branchTips;
  final String? upstreamTip;

  const MergeForecast({
    this.into,
    this.branches = const {},
    this.pull,
    this.intoTip = '',
    this.branchTips = const {},
    this.upstreamTip,
  });
}

/// The part of [forecast] still true of [data].
///
/// A forecast is worked out again whenever a tip it depends on moves, and
/// until the new one answers the old one is all there is. Shown as it is,
/// a checkout or a pull would leave marks describing the state before it
/// for as long as git takes. So answers about tips that have since moved are
/// dropped: everything after a checkout or a commit on the current branch,
/// one branch's answer when only that branch moved, the pull warning once
/// the branch no longer diverges from the upstream it was worked out for or
/// once pulling no longer merges ([merges]).
MergeForecast liveForecast(
  MergeForecast forecast,
  RepoData? data, {
  bool merges = true,
}) {
  final now = _inputOf(data);
  if (now == null ||
      now.into == null ||
      now.into != forecast.into ||
      now.intoTip != forecast.intoTip) {
    return const MergeForecast();
  }
  // Every branch, not only the ones under the cap: a branch that slipped
  // past it is not predicted next time, but its answer is still true.
  final tips = {for (final b in data!.branches) b.name: b.tip};
  return MergeForecast(
    into: forecast.into,
    intoTip: forecast.intoTip,
    branches: {
      for (final MapEntry(:key, :value) in forecast.branches.entries)
        if (tips[key] != null && tips[key] == forecast.branchTips[key])
          key: value,
    },
    branchTips: forecast.branchTips,
    pull: merges && now.upstreamTip == forecast.upstreamTip
        ? forecast.pull
        : null,
    upstreamTip: forecast.upstreamTip,
  );
}

/// What the sidebar and the Pull button show: the branch forecast and the
/// pull forecast, each as far as it is still true of the repository.
final liveMergeForecastProvider = Provider.autoDispose
    .family<MergeForecast, String>((ref, path) {
      final data = ref.watch(repoDataProvider(path)).valueOrNull;
      final merges = ref.watch(
        settingsProvider.select((s) => !pullDefaults(s).rebase),
      );
      final branches = ref.watch(mergeForecastProvider(path)).valueOrNull;
      final pull = ref.watch(pullForecastProvider(path)).valueOrNull;
      final liveBranches = branches == null
          ? const MergeForecast()
          : liveForecast(branches, data);
      final livePull = pull == null
          ? null
          : liveForecast(pull, data, merges: merges).pull;
      return MergeForecast(
        into: liveBranches.into,
        intoTip: liveBranches.intoTip,
        branches: liveBranches.branches,
        branchTips: liveBranches.branchTips,
        pull: livePull,
        upstreamTip: livePull == null ? null : pull?.upstreamTip,
      );
    });

/// How long after a forecast that git could not give — a timeout, a git
/// that would not start — it is tried again. Without this it would wait for
/// the next tip to move, which on a quiet repository may be never.
final forecastRetryProvider = Provider<Duration>(
  (ref) => const Duration(minutes: 1),
);

/// Runs [pairs] for a forecast provider: cancelled when the provider is
/// rebuilt or dropped, so a superseded run does not hold a git slot until
/// its timeout, and tried again after [forecastRetryProvider] when git
/// gave no answer.
Future<List<MergePrediction?>> _predict(
  Ref ref,
  String path,
  List<({String ours, String theirs})> pairs,
) async {
  final cancel = GitCancel();
  ref.onDispose(cancel.cancel);
  try {
    return await GitReader(
      ref.read(gitServiceProvider),
      path,
    ).predictMerges(pairs, cancel: cancel);
  } on GitException {
    if (!cancel.isCancelled) {
      final retry = Timer(ref.read(forecastRetryProvider), ref.invalidateSelf);
      ref.onDispose(retry.cancel);
    }
    rethrow;
  }
}

/// The tips a forecast depends on, as one string so a reload that leaves
/// every branch where it was asks git nothing again.
typedef _ForecastInput = ({
  String? into,
  String intoTip,
  List<(String, String)> branches,
  String? upstreamTip,
});

_ForecastInput? _inputOf(RepoData? data) {
  if (data == null) return null;
  final current = data.branches.where((b) => b.current).firstOrNull;
  if (current == null || current.tip.isEmpty) {
    return (into: null, intoTip: '', branches: const [], upstreamTip: null);
  }
  final others = [
    for (final b in data.branches)
      if (!b.current && b.tip.isNotEmpty && b.tip != current.tip)
        (b.name, b.tip),
  ].take(kForecastBranches).toList();
  final upstream =
      current.upstream.isEmpty || current.ahead == 0 || current.behind == 0
      ? null
      : data.remoteBranches
            .where((r) => r.name == current.upstream)
            .firstOrNull
            ?.tip;
  return (
    into: current.name,
    intoTip: current.tip,
    branches: others,
    upstreamTip: upstream,
  );
}

/// The branch forecast for the repository at [path]: every local branch (up
/// to [kForecastBranches]) checked against the current one in one
/// `git merge-tree --stdin`. Run again only when one of those tips moves.
/// Empty on a git too old to predict, or a detached HEAD; an error, retried
/// later, when git gave no answer.
final mergeForecastProvider = FutureProvider.autoDispose
    .family<MergeForecast, String>((ref, path) async {
      final key = ref.watch(
        repoDataProvider(path).select((d) {
          final i = _inputOf(d.valueOrNull);
          return i == null
              ? ''
              : [
                  i.into ?? '',
                  i.intoTip,
                  for (final (n, t) in i.branches) '$n=$t',
                ].join('\n');
        }),
      );
      if (key.isEmpty) return const MergeForecast();
      if (!forecastSupported(await ref.watch(gitVersionProvider.future))) {
        return const MergeForecast();
      }
      final input = _inputOf(ref.read(repoDataProvider(path)).valueOrNull);
      if (input == null || input.into == null) return const MergeForecast();
      if (input.branches.isEmpty) {
        return MergeForecast(into: input.into, intoTip: input.intoTip);
      }
      final results = await _predict(ref, path, [
        for (final (_, tip) in input.branches)
          (ours: input.intoTip, theirs: tip),
      ]);
      return MergeForecast(
        into: input.into,
        intoTip: input.intoTip,
        branchTips: {for (final (n, t) in input.branches) n: t},
        branches: {
          for (var i = 0; i < input.branches.length; i++)
            input.branches[i].$1: ?results[i],
        },
      );
    });

/// The pull forecast for the repository at [path]: what merging the upstream
/// into the current branch would come to, only when the two have diverged
/// and pulling merges. Its own single-pair run, so it never waits on the
/// branch forecast's.
///
/// Pulling merges when Mergelio's pull strategy is Merge and git's own
/// settings leave it at that: Merge passes no strategy, so `pull.rebase` or
/// `branch.<name>.rebase` decide. A pull that rebases replays commit by
/// commit and can conflict differently, so it is not predicted.
///
/// git's rebase setting can change while no tip moves — in the config editor
/// or a terminal — so it is read again on every full reload while the branch
/// has diverged. The merge itself runs again only when a tip moves: the last
/// answer is kept per repository in [_pullMemoProvider].
final pullForecastProvider = FutureProvider.autoDispose
    .family<MergeForecast, String>((ref, path) async {
      final key = ref.watch(
        repoDataProvider(path).select((d) {
          final data = d.valueOrNull;
          final i = _inputOf(data);
          return i?.upstreamTip == null
              ? ''
              : '${i!.into}\n${i.intoTip}\n${i.upstreamTip}\n'
                    '${data!.refsVersion}';
        }),
      );
      if (key.isEmpty) return const MergeForecast();
      final merges = ref.watch(
        settingsProvider.select((s) => !pullDefaults(s).rebase),
      );
      if (!merges) return const MergeForecast();
      if (!forecastSupported(await ref.watch(gitVersionProvider.future))) {
        return const MergeForecast();
      }
      final input = _inputOf(ref.read(repoDataProvider(path)).valueOrNull);
      final upstream = input?.upstreamTip;
      if (input == null || input.into == null || upstream == null) {
        return const MergeForecast();
      }
      final reader = GitReader(ref.read(gitServiceProvider), path);
      if (await reader.pullRebases(input.into!)) return const MergeForecast();
      final memo = ref.read(_pullMemoProvider);
      final known = memo[path];
      final MergePrediction? pull;
      if (known != null &&
          known.ours == input.intoTip &&
          known.theirs == upstream) {
        pull = known.result;
      } else {
        final results = await _predict(ref, path, [
          (ours: input.intoTip, theirs: upstream),
        ]);
        pull = results.single;
        memo[path] = (ours: input.intoTip, theirs: upstream, result: pull);
      }
      return MergeForecast(
        into: input.into,
        intoTip: input.intoTip,
        pull: pull,
        upstreamTip: upstream,
      );
    });

/// The last pull merge worked out per repository, with the tips it was
/// worked out for, so reading git's rebase setting again does not merge
/// again. Only answers git gave are kept; a run that failed leaves nothing.
final _pullMemoProvider =
    Provider<
      Map<String, ({String ours, String theirs, MergePrediction? result})>
    >((ref) => {});

/// Which merge a request review predicts: its head into its target.
typedef ReviewForecastKey = ({String repo, String target, String head});

/// What merging a reviewed request's head into its target would come to,
/// checked locally; null on a git too old to predict, or when git will not
/// merge the two.
final reviewMergeForecastProvider = FutureProvider.autoDispose
    .family<MergePrediction?, ReviewForecastKey>((ref, key) async {
      if (!forecastSupported(await ref.watch(gitVersionProvider.future))) {
        return null;
      }
      final results = await _predict(ref, key.repo, [
        (ours: key.target, theirs: key.head),
      ]);
      return results.single;
    });
