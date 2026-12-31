import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/git/git_providers.dart';
import '../domain/git/git_reader.dart';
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
/// the branch no longer diverges from the upstream it was worked out for.
MergeForecast liveForecast(MergeForecast forecast, RepoData? data) {
  final now = _inputOf(data);
  if (now == null ||
      now.into == null ||
      now.into != forecast.into ||
      now.intoTip != forecast.intoTip) {
    return const MergeForecast();
  }
  final tips = {for (final (n, t) in now.branches) n: t};
  return MergeForecast(
    into: forecast.into,
    intoTip: forecast.intoTip,
    branches: {
      for (final MapEntry(:key, :value) in forecast.branches.entries)
        if (tips[key] != null &&
            tips[key] == (forecast.branchTips[key] ?? tips[key]))
          key: value,
    },
    branchTips: forecast.branchTips,
    pull: now.upstreamTip == forecast.upstreamTip ? forecast.pull : null,
    upstreamTip: forecast.upstreamTip,
  );
}

/// [mergeForecastProvider] as far as it is still true of the repository:
/// what the sidebar and the Pull button show.
final liveMergeForecastProvider = Provider.autoDispose
    .family<MergeForecast, String>((ref, path) {
      final forecast = ref.watch(mergeForecastProvider(path)).valueOrNull;
      if (forecast == null) return const MergeForecast();
      return liveForecast(
        forecast,
        ref.watch(repoDataProvider(path)).valueOrNull,
      );
    });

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

String _keyOf(_ForecastInput? i) => i == null
    ? ''
    : [
        i.into ?? '',
        i.intoTip,
        for (final (n, t) in i.branches) '$n=$t',
        'up=${i.upstreamTip ?? ''}',
      ].join('\n');

/// The [MergeForecast] for the repository at [path]: every local branch, and
/// the upstream when pulling would merge, checked against the current branch
/// in one `git merge-tree --stdin`. Run again only when a tip it depends on
/// moves. Empty on a git too old to predict, or a detached HEAD.
final mergeForecastProvider = FutureProvider.autoDispose
    .family<MergeForecast, String>((ref, path) async {
      final key = ref.watch(
        repoDataProvider(path).select((d) => _keyOf(_inputOf(d.valueOrNull))),
      );
      if (key.isEmpty) return const MergeForecast();
      if (!forecastSupported(await ref.watch(gitVersionProvider.future))) {
        return const MergeForecast();
      }
      final input = _inputOf(ref.read(repoDataProvider(path)).valueOrNull);
      if (input == null || input.into == null) return const MergeForecast();
      final merges = ref.watch(
        settingsProvider.select((s) => !pullDefaults(s).rebase),
      );
      final upstream = merges ? input.upstreamTip : null;
      final pairs = [
        for (final (_, tip) in input.branches)
          (ours: input.intoTip, theirs: tip),
        if (upstream != null) (ours: input.intoTip, theirs: upstream),
      ];
      if (pairs.isEmpty) {
        return MergeForecast(into: input.into, intoTip: input.intoTip);
      }
      final results = await GitReader(
        ref.watch(gitServiceProvider),
        path,
      ).predictMerges(pairs);
      return MergeForecast(
        into: input.into,
        intoTip: input.intoTip,
        branchTips: {for (final (n, t) in input.branches) n: t},
        upstreamTip: upstream,
        branches: {
          for (var i = 0; i < input.branches.length; i++)
            input.branches[i].$1: ?results[i],
        },
        pull: upstream == null ? null : results.last,
      );
    });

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
      final results = await GitReader(
        ref.watch(gitServiceProvider),
        key.repo,
      ).predictMerges([(ours: key.target, theirs: key.head)]);
      return results.single;
    });
