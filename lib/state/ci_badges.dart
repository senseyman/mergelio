import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/forge/forge_error.dart';
import '../domain/forge/models.dart';
import '../domain/git/models.dart';
import 'ci.dart';
import 'forge.dart';
import 'repo_data.dart';

/// How many branch tips on origin the graph asks the forge about. Each costs
/// a CI read on every request-list refresh, so only the likeliest-looked-at.
const kBadgeTips = 20;

/// The commits on origin worth a CI badge in [data], at most [kBadgeTips],
/// each once: the current branch's upstream, then the trunk, then branches
/// that have a local counterpart, then the rest in the order git lists them.
List<String> badgeTips(RepoData data) {
  final origin = [
    for (final r in data.remoteBranches)
      if (r.remote == 'origin' && r.tip.isNotEmpty) r,
  ];
  final upstream = data.branches
      .where((b) => b.current)
      .map((b) => b.upstream)
      .firstOrNull;
  int rank(RemoteBranch r) {
    if (r.name == upstream) return 0;
    if (r.branch == data.defaultBranch) return 1;
    if (r.hasLocal) return 2;
    return 3;
  }

  // Bucketed rather than sorted: a sort need not keep equal ranks in order,
  // and git's order within a kind decides which tips make the cut.
  final ordered = [
    for (var r = 0; r <= 3; r++) ...origin.where((b) => rank(b) == r),
  ];
  final tips = <String>[];
  for (final r in ordered) {
    if (tips.length == kBadgeTips) break;
    if (!tips.contains(r.tip)) tips.add(r.tip);
  }
  return tips;
}

/// What each origin tip's CI came to once it finished, by repository and
/// sha. A finished commit's CI does not change, so a tip whose CI is known to
/// have finished is not asked about again on every refresh.
final _finishedTipsProvider = Provider<Map<String, Map<String, ChecksOverall>>>(
  (ref) => {},
);

/// The badges the graph draws for [path]: [graphCiBadgesProvider]'s, with the
/// commits whose checks were opened on top, so opening one badges it at once
/// without asking the forge about every tip again.
final graphBadgesProvider = Provider.autoDispose
    .family<Map<String, ChecksOverall>, String>((ref, path) {
      final fromForge =
          ref.watch(graphCiBadgesProvider(path)).valueOrNull ?? const {};
      final seen = ref.watch(ciSeenProvider(path));
      if (seen.isEmpty) return fromForge;
      return {...fromForge, ...seen};
    });

/// The CI badge each commit of the repository at [path] carries in the graph,
/// by sha; a commit with no CI known has no entry.
///
/// Gathered from what costs nothing first — the request list's own CI reads
/// and tips already known to have finished — and only then from the forge,
/// for the origin tips ([badgeTips]) neither covered. Read again whenever the
/// request list is, so it follows the forge poll. Without a token nothing
/// more is asked: unauthenticated reads have a small hourly budget that the
/// request list needs.
final graphCiBadgesProvider = FutureProvider.autoDispose
    .family<Map<String, ChecksOverall>, String>((ref, path) async {
      final forge = await ref.watch(forgeProvider(path).future);
      if (forge == null) return const {};
      final tips = ref.watch(
        repoDataProvider(path).select((d) {
          final data = d.valueOrNull;
          return data == null ? const <String>[] : badgeTips(data);
        }),
      );
      Map<String, ChecksSummary> listed;
      try {
        listed = (await ref.watch(pullRequestPanelProvider(path).future))
            .checksBySha;
      } on ForgeError {
        listed = const {};
      }
      final finished = ref.read(_finishedTipsProvider)[path] ??= {};
      final badges = <String, ChecksOverall>{
        for (final t in tips) t: ?finished[t],
        for (final MapEntry(:key, :value) in listed.entries)
          if (value.overall != ChecksOverall.none) key: value.overall,
      };
      final token = await ref.watch(forgeTokenProvider(path).future);
      if (token == null) return badges;
      final missing = [
        for (final t in tips)
          if (!listed.containsKey(t) && !finished.containsKey(t)) t,
      ];
      final read = await fetchWithLimit<String, ChecksSummary>(
        missing,
        kChecksConcurrency,
        (sha) async {
          try {
            return await forge.checksForRef(sha);
          } on ForgeError {
            return null;
          }
        },
      );
      for (final MapEntry(:key, :value) in read.entries) {
        if (value.overall != ChecksOverall.none) badges[key] = value.overall;
        if (value.overall == ChecksOverall.success ||
            value.overall == ChecksOverall.failure ||
            value.overall == ChecksOverall.mixed) {
          finished[key] = value.overall;
        }
      }
      // Bounded: only the tips still listed are worth remembering.
      finished.removeWhere((sha, _) => !tips.contains(sha));
      return badges;
    });
