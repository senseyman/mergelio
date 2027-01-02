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
import '../domain/project_watch.dart';
import 'graph_ref_filter.dart';
import 'retention.dart';
import 'squash_link_cache.dart';

export '../domain/project_watch.dart' show RefreshScope, refreshScopeOf;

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
    // Changes on every load that read the refs and git's state files again,
    // and on no other: what a reader of `.git` state follows (with `select`)
    // so a status-only refresh does not re-run it.
    @Default(0) int refsVersion,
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

/// The description of one commit, which the graph's history walk leaves out.
/// Read where a description is shown or copied: the details panel, the
/// graph's copy items and the reword dialog. Null when the repository does not
/// have the commit.
final commitBodyProvider = FutureProvider.family
    .autoDispose<String?, ({String repo, String sha})>((ref, key) async {
      return GitReader(
        ref.watch(gitServiceProvider),
        key.repo,
      ).commitBody(key.sha);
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

/// Per-repo cache of the history loaded so far, keyed by the refs it walked.
/// Commits are stored after lane layout, and the layout itself is kept, so a
/// refresh with no ref movement skips both the walk and the layout pass, and
/// paging further walks and lays out only the new page. Insertion-ordered, and
/// reads re-insert, which makes eviction of the first key least-recently-used.
typedef _History = ({
  String sig,
  List<Commit> commits,
  // The walk stopped at the limit rather than at the end of history.
  bool more,
  // The limit the commits were walked for. A truncated page can hold fewer
  // commits than this, since stash snapshots are dropped after the walk.
  int walked,
  LaneLayout layout,
  Set<String> hidden,
  // Lane colour of every local branch on the loaded commits, gathered page by
  // page as each is laid out, so colouring the branches on a refresh scans
  // the branches rather than every commit loaded.
  Map<String, int> branchColors,
});

final _commitCache = <String, _History>{};

void _cacheCommits(String path, _History entry) {
  _commitCache.remove(path);
  _commitCache[path] = entry;
  while (_commitCache.length > commitCacheLimit) {
    _commitCache.remove(_commitCache.keys.first);
  }
}

/// Everything a load reads besides `git status`, as of the last full read of
/// each repository. A working-tree refresh reuses it, and reads only status.
/// Bounded and least-recently-used like [_commitCache].
typedef _Refs = ({
  List<Branch> branches,
  List<String> remotes,
  List<({String name, String tip})> tagRefs,
  List<Stash> stashes,
  List<RemoteBranch> remoteBranches,
  List<Submodule> submodules,
  String refSignature,
  String? originHead,
  // The load that read these, unique per repository: [RepoData.refsVersion].
  int readBy,
});

final _refsCache = <String, _Refs>{};

void _cacheRefs(String path, _Refs refs) {
  _refsCache.remove(path);
  _refsCache[path] = refs;
  while (_refsCache.length > commitCacheLimit) {
    _refsCache.remove(_refsCache.keys.first);
  }
}

/// The latest load started for each repository. A load overtaken by a newer
/// one runs on to the end, but Riverpod drops its result, and its refs — read
/// before the newer load's — must not replace what that one caches.
final _loadGeneration = <String, int>{};

/// Scopes asked for since each repository's last load, widened as more come
/// in. Taken by the next load; a load nobody asked for a scope reads in full.
final _pendingScopes = <String, RefreshScope>{};

/// Drops the history, refs and squash links cached for [path], once its tab
/// has closed: the caches are bounded, but an entry for a repository nobody
/// has open only waits to be evicted.
void forgetRepoCaches(String path) {
  _commitCache.remove(path);
  _refsCache.remove(path);
  // A load still running finds its generation gone and caches nothing.
  _loadGeneration.remove(path);
  _pendingScopes.remove(path);
  squashLinkCache.forget(path);
}

/// Whether any cache still holds something for [path].
@visibleForTesting
bool repoCachesHold(String path) =>
    _commitCache.containsKey(path) ||
    _refsCache.containsKey(path) ||
    squashLinkCache.holds(path);

/// Reloads [repoDataProvider] for [path] after a change of [scope] — every
/// reload goes through here. [invalidate] is the caller's own
/// (`ref.invalidate`).
///
/// Several requests before the load runs fold into one as wide as the widest,
/// so a working-tree save landing next to a commit still re-reads the refs.
/// A load that runs without any request — the first one, a retry, a page
/// limit raised — reads everything, which is always safe.
void reloadRepoData(
  void Function(ProviderOrFamily) invalidate,
  String path, [
  RefreshScope scope = RefreshScope.full,
]) {
  _pendingScopes[path] = _pendingScopes[path]?.widen(scope) ?? scope;
  invalidate(repoDataProvider(path));
}

final repoDataProvider = FutureProvider.autoDispose.family<RepoData, String>(
  name: 'repoData',
  (ref, path) => appLog.timed('Load repo', () async {
    // Runs before the first await below, as holding has to: the timed
    // wrapper calls this straight away.
    ref.read(repoRetentionProvider).hold(ref, path);
    // Taken before anything is awaited: a request arriving while this load
    // runs restarts it, and that next run must find its own scope.
    final scope = _pendingScopes.remove(path) ?? RefreshScope.full;
    final generation = _loadGeneration[path] = (_loadGeneration[path] ?? 0) + 1;
    final reader = GitReader(ref.watch(gitServiceProvider), path);
    final limit = ref.watch(commitLimitProvider(path));
    final refFilter = await ref.watch(graphRefFilterProvider(path).future);
    final started = DateTime.now();
    // Refs, index and working tree first: all cheap, and the ref signature
    // decides whether the expensive history walk below has to run at all.
    // After a change only to the working tree, status is all there is to
    // read: one git process instead of a dozen.
    final known = scope == RefreshScope.workingTree ? _refsCache[path] : null;
    final _Refs refs;
    final List<WorkingFile> working;
    if (known != null) {
      // `git submodule status` compares against the index, which a working
      // tree change can move (`git add sub`): re-read it, but only for a
      // repository that has submodules at all.
      if (known.submodules.isEmpty) {
        refs = known;
        working = await reader.status();
      } else {
        final both = await Future.wait([reader.status(), reader.submodules()]);
        working = both[0] as List<WorkingFile>;
        final subs = both[1] as List<Submodule>;
        refs = (
          branches: known.branches,
          remotes: known.remotes,
          tagRefs: known.tagRefs,
          stashes: known.stashes,
          remoteBranches: known.remoteBranches,
          submodules: subs,
          refSignature: known.refSignature,
          originHead: known.originHead,
          readBy: known.readBy,
        );
      }
    } else {
      // The remote branches need the local names, so they follow the local
      // branches rather than list them a second time.
      final branchesRead = reader.branches();
      final results = await Future.wait([
        branchesRead,
        reader.remotes(),
        reader.tagRefs(),
        reader.stashes(),
        reader.status(),
        branchesRead.then(
          (b) =>
              reader.remoteBranches(localBranches: {for (final x in b) x.name}),
        ),
        reader.submodules(),
        reader.refSignature(),
        reader.originHead(),
      ]);
      refs = (
        branches: results[0] as List<Branch>,
        remotes: results[1] as List<String>,
        tagRefs: results[2] as List<({String name, String tip})>,
        stashes: results[3] as List<Stash>,
        remoteBranches: results[5] as List<RemoteBranch>,
        submodules: results[6] as List<Submodule>,
        refSignature: results[7] as String,
        originHead: results[8] as String?,
        readBy: generation,
      );
      working = results[4] as List<WorkingFile>;
    }
    // Only while this load is still the latest: an overtaken load's refs are
    // older than whatever the load that overtook it reads.
    if (_loadGeneration[path] == generation) {
      _cacheRefs(path, refs);
    }
    final refsDone = DateTime.now();
    final stashes = refs.stashes;
    // The walk starts from every ref plus the stash entries, and returns a
    // different list when the hidden and soloed branches change, so all of
    // them belong in the key. The page size does not: a raised limit extends
    // the cached history rather than replacing it.
    String signature(String refs, List<Stash> stashes) => [
      refs,
      for (final s in stashes) s.sha,
      'refs=${refFilter.signature}',
    ].join('\n');
    var commitSig = signature(refs.refSignature, stashes);
    final cached = _commitCache[path];
    _History? history;
    var walk = 'cached';
    if (cached != null &&
        cached.sig == commitSig &&
        (cached.walked >= limit || !cached.more)) {
      history = cached;
    } else if (cached != null && cached.sig == commitSig) {
      // The stashes are part of the key, so they are the ones the cached page
      // was walked with, and so are its stash snapshots. The reader lays the
      // page out from the cached layout — off the UI isolate when it is large
      // — and leaves the cached one as it was.
      final page = await reader.commitPageAfter(
        loaded: {for (final c in cached.commits) c.sha},
        stashShas: [for (final s in stashes) s.sha],
        hidden: cached.hidden,
        maxCount: limit - cached.walked,
        filter: refFilter,
        layout: cached.layout,
      );
      if (page != null) {
        walk = 'continued';
        history = (
          sig: commitSig,
          commits: [...cached.commits, ...page.commits],
          more: page.truncated,
          walked: limit,
          layout: page.layout!,
          hidden: cached.hidden,
          branchColors: {...cached.branchColors, ...page.branchColors!},
        );
      } else {
        // The refs read above are already stale: a ref moved, or history was
        // rewritten, while this load ran. The full walk below sees the new
        // refs, so key it by them too, or the refresh that the change itself
        // triggers would find a different key and walk the same history again.
        final fresh = await Future.wait([
          reader.refSignature(),
          reader.stashes(),
        ]);
        commitSig = signature(fresh[0] as String, fresh[1] as List<Stash>);
      }
    }
    if (history == null) {
      walk = 'full';
      final page = await reader.commitPage(
        maxCount: limit,
        filter: refFilter,
        layout: LaneLayout(),
      );
      history = (
        sig: commitSig,
        commits: page.commits,
        more: page.truncated,
        walked: limit,
        layout: page.layout!,
        hidden: page.hidden,
        branchColors: page.branchColors!,
      );
    }
    // Freshen: this repo is in use. Not once its tab has closed meanwhile,
    // which forgot the generation, or the history would be cached again for
    // a repository nobody has open.
    if (_loadGeneration.containsKey(path)) _cacheCommits(path, history);
    final commits = history.commits;
    final hasMore = history.more;
    final walkDone = DateTime.now();
    // Phase breakdown so a slow open points at its cause: ref reads or the
    // history walk plus lane layout (both scale with commit count). Whether
    // the walk ran in full, continued from the last page, or was skipped is
    // named too.
    int ms(DateTime from, DateTime to) => to.difference(from).inMilliseconds;
    appLog.info(
      'Load repo phases: ${commits.length} commits — '
      'ref reads ${ms(started, refsDone)}ms'
      '${known != null ? ' (status only)' : ''}, '
      'history ${ms(refsDone, walkDone)}ms ($walk)',
      scope: path,
    );
    final tagRefs = refs.tagRefs;
    return RepoData(
      commits: commits,
      branches: colourBranches(refs.branches, history.branchColors),
      remotes: refs.remotes,
      tags: [for (final t in tagRefs) t.name],
      tagTips: {for (final t in tagRefs) t.name: t.tip},
      stashes: stashes,
      working: working,
      remoteBranches: refs.remoteBranches,
      submodules: refs.submodules,
      hasMoreCommits: hasMore,
      notesSignature: notesRefsSignature(refs.refSignature),
      refsVersion: refs.readBy,
      // Picked from the branches just read rather than listing them again.
      defaultBranch: pickTrunk(
        branches: {for (final b in refs.branches) b.name},
        originHead: refs.originHead,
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
final squashLinksProvider = FutureProvider.autoDispose
    .family<List<SquashLink>, String>(name: 'squashLinks', (ref, path) async {
      ref.read(repoRetentionProvider).hold(ref, path);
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
    });
