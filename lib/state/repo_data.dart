import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/logging.dart';
import '../domain/git/git_providers.dart';
import '../domain/git/git_reader.dart';
import '../domain/git/lane_layout.dart';
import '../domain/git/maintenance.dart';
import '../domain/git/models.dart';
import '../domain/git/notes.dart';
import '../domain/git/signature.dart';
import 'graph_ref_filter.dart';
import 'squash_link_cache.dart';

part 'repo_data.freezed.dart';

/// Everything read from an open repository: refs, commit graph (lanes already
/// assigned) and working-tree state. All UI panels derive from this.
@freezed
abstract class RepoData with _$RepoData {
  const factory RepoData({
    @Default([]) List<Commit> commits,
    @Default([]) List<Branch> branches,
    @Default([]) List<String> remotes,
    @Default([]) List<RemoteBranch> remoteBranches,
    @Default([]) List<String> tags,
    // The commit each tag marks, by tag name. Empty for a tag that marks no
    // commit.
    @Default({}) Map<String, String> tagTips,
    @Default([]) List<Stash> stashes,
    @Default([]) List<WorkingFile> working,
    @Default([]) List<Submodule> submodules,
    // The walk filled the page it asked for, so older commits exist beyond
    // [commits]. Raise [commitLimitProvider] to bring them in.
    @Default(false) bool hasMoreCommits,
    // The notes refs and where they point, so notes are re-listed only when
    // a note changed. Empty when the repository has no notes.
    @Default('') String notesSignature,
    // The branch that keeps shared history when several branches sit on one
    // commit (see [GitReader.defaultBranch]). Null when there is none.
    String? defaultBranch,
  }) = _RepoData;
}

/// Loads [RepoData] for the repository at `path`. The cheap ref, index and
/// working-tree reads run in parallel and decide whether the history walk has
/// to run at all; the commit list gets lane layout applied before it lands in
/// state. `ref.refresh` / `ref.invalidate` re-reads after a mutating op.
/// Files changed by one commit, for the details panel.
final commitFilesProvider = FutureProvider.family
    .autoDispose<List<CommitFileChange>, ({String repo, String sha})>((
      ref,
      key,
    ) async {
      final reader = GitReader(ref.watch(gitServiceProvider), key.repo);
      return reader.commitFiles(key.sha);
    });

/// One commit by sha, for a selection that lies beyond the loaded page — a
/// row picked in the reflog, a review or a signature check. Null when the
/// repository does not have it.
final commitByShaProvider = FutureProvider.family
    .autoDispose<Commit?, ({String repo, String sha})>((ref, key) async {
      return GitReader(ref.watch(gitServiceProvider), key.repo).commit(key.sha);
    });

/// Signature verification for the one commit shown in the details panel.
/// On demand because verifying spawns gpg per signed commit — doing it for
/// the whole graph takes seconds on a repository that enforces signing.
final commitSignatureProvider = FutureProvider.family
    .autoDispose<SignatureVerdict, ({String repo, String sha})>((
      ref,
      key,
    ) async {
      final reader = GitReader(ref.watch(gitServiceProvider), key.repo);
      return reader.signatureVerdict(key.sha);
    });

/// Squash-link inference, remembered per repository and per branch so that a
/// refresh only pays for the branches that actually moved.
final squashLinkCache = SquashLinkCache();

/// Commits loaded on open. The graph extends the limit when the user scrolls
/// to the end, so the cost of opening a monorepo no longer scales with its
/// history.
const commitPageSize = 2000;

/// How much history the graph currently wants for the repository at `path`.
/// Deliberately outside [repoDataProvider] so it survives the invalidations the
/// watcher fires: a refresh keeps whatever the user has paged in.
final commitLimitProvider = StateProvider.family<int, String>(
  (ref, path) => commitPageSize,
);

/// Repositories whose history stays cached. An entry is a whole loaded page of
/// commits, so unlike the squash-link cache this one has to be bounded: a long
/// session that visits many repositories would otherwise pin them all.
const commitCacheLimit = 4;

/// Per-repo cache of the last history walk, keyed by the refs it walked and the
/// page size it walked them with. Commits are stored after [assignLanes] so a
/// hit skips the layout pass as well as the walk. Insertion-ordered, and reads
/// re-insert, which makes eviction of the first key least-recently-used.
final _commitCache =
    <String, ({String sig, List<Commit> commits, bool more})>{};

void _cacheCommits(
  String path,
  ({String sig, List<Commit> commits, bool more}) entry,
) {
  _commitCache.remove(path);
  _commitCache[path] = entry;
  while (_commitCache.length > commitCacheLimit) {
    _commitCache.remove(_commitCache.keys.first);
  }
}

final repoDataProvider = FutureProvider.family<RepoData, String>(
  name: 'repoData',
  (ref, path) => appLog.timed('Load repo', () async {
    final reader = GitReader(ref.watch(gitServiceProvider), path);
    final limit = ref.watch(commitLimitProvider(path));
    final refFilter = await ref.watch(graphRefFilterProvider(path).future);
    final started = DateTime.now();
    // Refs, index and working tree first: all cheap, and the ref signature
    // decides whether the expensive history walk below has to run at all.
    final results = await Future.wait([
      reader.branches(),
      reader.remotes(),
      reader.tagRefs(),
      reader.stashes(),
      reader.status(),
      reader.remoteBranches(),
      reader.submodules(),
      reader.refSignature(),
      reader.originHead(),
    ]);
    final refsDone = DateTime.now();
    final stashes = results[3] as List<Stash>;
    // The walk starts from every ref plus the stash entries, and returns a
    // different list when the page size or the hidden and soloed branches
    // change, so all of them belong in the key.
    final commitSig = [
      results[7] as String,
      for (final s in stashes) s.sha,
      'limit=$limit',
      'refs=${refFilter.signature}',
    ].join('\n');
    final cachedCommits = _commitCache[path];
    final List<Commit> commits;
    final bool hasMore;
    var walked = false;
    if (cachedCommits != null && cachedCommits.sig == commitSig) {
      commits = cachedCommits.commits;
      hasMore = cachedCommits.more;
      _cacheCommits(path, cachedCommits); // freshen: this repo is in use
    } else {
      walked = true;
      final page = await reader.commitPage(maxCount: limit, filter: refFilter);
      commits = assignLanes(page.commits, hidden: page.hidden);
      hasMore = page.truncated;
      _cacheCommits(path, (sig: commitSig, commits: commits, more: hasMore));
    }
    final walkDone = DateTime.now();
    // Phase breakdown so a slow open points at its cause: ref reads or the
    // history walk plus lane layout (both scale with commit count). A refresh
    // that skipped the walk says so.
    int ms(DateTime from, DateTime to) => to.difference(from).inMilliseconds;
    appLog.info(
      'Load repo phases: ${commits.length} commits — '
      'ref reads ${ms(started, refsDone)}ms, '
      'history ${ms(refsDone, walkDone)}ms${walked ? '' : ' (cached)'}',
      scope: path,
    );
    final tagRefs = results[2] as List<({String name, String tip})>;
    return RepoData(
      commits: commits,
      branches: assignBranchColors(results[0] as List<Branch>, commits),
      remotes: results[1] as List<String>,
      tags: [for (final t in tagRefs) t.name],
      tagTips: {for (final t in tagRefs) t.name: t.tip},
      stashes: stashes,
      working: results[4] as List<WorkingFile>,
      remoteBranches: results[5] as List<RemoteBranch>,
      submodules: results[6] as List<Submodule>,
      hasMoreCommits: hasMore,
      notesSignature: notesRefsSignature(results[7] as String),
      // Picked from the branches just read rather than listing them again.
      defaultBranch: pickTrunk(
        branches: {for (final b in results[0] as List<Branch>) b.name},
        originHead: results[8] as String?,
        current: null,
      ),
    );
  }, scope: path),
);

/// Squash-merge connectors for the repository at `path`, inferred from the
/// branches of the latest [repoDataProvider] load.
///
/// Kept out of [repoDataProvider] on purpose: inference runs git once more per
/// unmerged branch, which on a repository with many branches is seconds, and
/// the graph, branch list and working tree must not wait for a decoration. The
/// graph draws without connectors and gains them when this resolves.
final squashLinksProvider = FutureProvider.family<List<SquashLink>, String>(
  name: 'squashLinks',
  (ref, path) async {
    final data = await ref.watch(repoDataProvider(path).future);
    final reader = GitReader(ref.watch(gitServiceProvider), path);
    final started = DateTime.now();
    final links = await squashLinkCache.resolve(
      path: path,
      branches: data.branches,
      compute: (subset, into) => reader.squashLinks(subset, into: into),
    );
    final took = DateTime.now().difference(started).inMilliseconds;
    appLog.info('Squash links: ${links.length} in ${took}ms', scope: path);
    return links;
  },
);
