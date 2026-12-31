import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as pathlib;

import '../../core/concurrency.dart';

import 'blame.dart';
import 'commit_fields.dart';
import 'dashboard.dart';
import 'git_service.dart';
import 'graph_ref_filter.dart';
import 'lane_layout.dart';
import 'line_history.dart';
import 'merge_prediction.dart';
import 'models.dart';
import 'reflog.dart';
import 'repo_config.dart';
import 'review.dart';
import 'signature.dart';
import 'stash.dart';
import 'notes.dart';
import 'tag_info.dart';
import 'worktree.dart';

/// One page of the graph's history walk. [hidden] are the stash snapshots the
/// walk dropped. When the page was asked to be laid out, [layout] is the lane
/// layout continued through [commits] (their lanes are then filled in) and
/// [branchColors] the lane colour of each local branch the page carries
/// ([branchLaneColors]); both are null otherwise.
typedef CommitPage = ({
  List<Commit> commits,
  bool truncated,
  Set<String> hidden,
  LaneLayout? layout,
  Map<String, int>? branchColors,
});

/// Context-line count that makes git emit every unchanged line of a file, so
/// the diff covers the whole file as a single hunk. Larger than any realistic
/// source file; git clamps to the file length.
const kWholeFileContext = 1000000;

/// How a diff treats whitespace. Anything but [show] makes the hunks blind to
/// some of what changed, so they no longer describe the index and must not be
/// turned into patches.
enum DiffWhitespace {
  show,

  /// `--ignore-space-change`: a run of whitespace counts the same as any other
  /// run, but adding whitespace where there was none still shows.
  ignoreChange,

  /// `--ignore-all-space`: whitespace never counts.
  ignoreAll,
}

/// The git flags for [mode].
List<String> whitespaceArgs(DiffWhitespace mode) => switch (mode) {
  DiffWhitespace.show => const [],
  DiffWhitespace.ignoreChange => const ['--ignore-space-change'],
  DiffWhitespace.ignoreAll => const ['--ignore-all-space'],
};

/// Reads a repository's refs, commits and working-tree state through a
/// [GitService] and parses the raw output into domain [models]. Kept separate
/// from [GitService] (a thin process runner) so the parsing is reusable if the
/// engine is swapped for libgit2.
class GitReader {
  final GitService git;
  final String repoPath;
  const GitReader(this.git, this.repoPath);

  static const _fs = '\x1f'; // field separator inside a record
  static const _rs = '\x00'; // record separator (git -z)

  /// Reads must leave the repository untouched: plain `git status` (and
  /// friends) opportunistically rewrite `.git/index` under an optional lock,
  /// which the disk watcher then sees as a change and refreshes again — an
  /// endless reload loop. `GIT_OPTIONAL_LOCKS=0` disables those writes.
  static const _readEnvironment = {'GIT_OPTIONAL_LOCKS': '0'};

  Future<GitResult> _run(
    List<String> args, {
    Duration? timeout,
    GitCancel? cancel,
    String? stdin,
  }) => git.run(
    args,
    repoPath: repoPath,
    timeout: timeout,
    environment: _readEnvironment,
    cancel: cancel,
    stdin: stdin,
  );

  /// `-U<n>` for an explicit context width, or nothing to keep git's default.
  List<String> _contextArgs(int? context) =>
      context == null ? const [] : ['-U$context'];

  /// Budget for the bulk history walk. The service default is sized to catch a
  /// stalled network operation; a topological walk of a large monorepo is
  /// neither stalled nor network-bound, and killing it only turns a slow open
  /// into a failed one.
  static const _historyTimeout = Duration(minutes: 5);

  /// Object names of every ref the history walk in [commits] would start from.
  /// Reads refs, not commits, so it costs the same on a monorepo as on a toy
  /// repository, and it changes exactly when the walk's result could — letting
  /// a caller reuse a history it already walked while the signature holds.
  ///
  /// Stash entries are not included: they reach the walk from `git stash list`,
  /// which the caller already has, and `refs/stash` alone misses a drop of an
  /// older entry.
  Future<String> refSignature() async {
    final r = await _run(['for-each-ref', '--format=%(objectname) %(refname)']);
    if (!r.ok) throw GitException('git for-each-ref failed', r);
    // `--all` walks HEAD too, and a detached HEAD is under no ref.
    final head = await _run(['rev-parse', '--quiet', '--verify', 'HEAD']);
    return '${r.stdout}\nHEAD ${head.ok ? head.out : ''}';
  }

  /// Whether the repository holds only part of its history (a shallow clone).
  Future<bool> isShallow() async {
    final r = await _run(['rev-parse', '--is-shallow-repository']);
    if (!r.ok) throw GitException('git rev-parse failed', r);
    return r.out == 'true';
  }

  /// Remotes fetching a single branch into its own tracking ref, which is
  /// what `clone --single-branch` (and `--depth` on its own) leaves behind.
  /// A refspec of any other shape is the user's choice and does not count.
  Future<List<String>> singleBranchRemotes() async {
    final r = await _run(['config', '--get-regexp', r'^remote\..*\.fetch$']);
    // Exit 1: no remote has a fetch refspec at all.
    if (r.exitCode == 1) return const [];
    if (!r.ok) throw GitException('git config failed', r);
    final specs = <String, List<String>>{};
    for (final line in r.out.split('\n')) {
      final space = line.indexOf(' ');
      if (space < 0) continue;
      final key = line.substring(0, space);
      // Remote names may hold dots, so cut at both ends rather than split.
      final name = key.substring(
        'remote.'.length,
        key.length - '.fetch'.length,
      );
      (specs[name] ??= []).add(line.substring(space + 1));
    }
    return [
      for (final MapEntry(key: name, value: refspecs) in specs.entries)
        if (refspecs.every((s) {
          final m = RegExp(r'^\+?refs/heads/([^*:]+):(.+)$').firstMatch(s);
          return m != null && m[2] == 'refs/remotes/$name/${m[1]}';
        }))
          name,
    ];
  }

  /// Commits across all refs in topological order, newest first. Layout fields
  /// are left at their defaults; run [assignLanes] to populate them. Returns an
  /// empty list for a repository with no commits yet.
  Future<List<Commit>> commits({int? maxCount}) async =>
      (await commitPage(maxCount: maxCount)).commits;

  /// What a history walk needs to show stashes the way the graph does: every
  /// stash commit, to pass as extra revisions, and their internal index and
  /// untracked snapshots, to drop from the result.
  Future<({List<String> stashShas, Set<String> auxShas})> stashWalk() async {
    // Stash commits live outside any ref `--all` walks, so fetch their shas and
    // pass them as extra revisions; `stash@{0}` is already reachable via
    // `--all` but duplicate revs are harmless to `git log`.
    final stashList = await _run(['stash', 'list', '--format=%H']);
    final stashShas = stashList.ok
        ? const LineSplitter()
              .convert(stashList.stdout)
              .where((s) => s.isNotEmpty)
              .toList()
        : const <String>[];

    // A stash commit's 2nd/3rd parents are its internal index/untracked
    // snapshots; walking the stash pulls them in as nodes. Collect them so they
    // are dropped — only the stash commit itself should show. This also clears
    // the pre-existing `stash@{0}` index/untracked leak from `--all`.
    final auxShas = <String>{};
    if (stashShas.isNotEmpty) {
      final rl = await _run([
        'rev-list',
        '--no-walk',
        '--parents',
        ...stashShas,
      ]);
      if (rl.ok) {
        for (final line in const LineSplitter().convert(rl.stdout)) {
          final toks = line.split(' ').where((s) => s.isNotEmpty).toList();
          // <stash> <base> <index> [<untracked>] — keep base, drop the rest.
          if (toks.length > 2) auxShas.addAll(toks.sublist(2));
        }
      }
    }
    return (stashShas: stashShas, auxShas: auxShas);
  }

  /// [commits], plus whether the walk stopped because it filled [maxCount]
  /// rather than because it ran out of history, and the stash snapshots that
  /// were left out — still named as parents by their stash, so the lane layout
  /// has to be told to skip them. A pager needs the distinction
  /// and cannot recover it from the list length: the stash bookkeeping nodes
  /// below are dropped after the walk, so a truncated page can come back
  /// shorter than [maxCount].
  ///
  /// Given a [layout] (a fresh one for the top of history), the page comes
  /// back laid out, continuing a copy of it: parsing and lane layout then run
  /// together, off the UI isolate for a large page.
  Future<CommitPage> commitPage({
    int? maxCount,
    GraphRefFilter filter = GraphRefFilter.none,
    LaneLayout? layout,
  }) async {
    final start = filter.walkStart(
      liveSolo: filter.solo.isEmpty
          ? const <String>{}
          : await _existingRefs(filter.solo),
    );
    final (:stashShas, :auxShas) = start.stashes
        ? await stashWalk()
        : (stashShas: const <String>[], auxShas: const <String>{});

    final r = await _run([
      'log',
      // Must come before `--all`, which they narrow. A soloed walk names its
      // refs instead, so has nothing to narrow.
      if (start.stashes) ...notesWalkExcludes,
      ...start.args,
      '--topo-order',
      '--decorate=full',
      '-z',
      if (maxCount != null) '--max-count=$maxCount',
      _pageFormat,
      ...stashShas,
    ], timeout: _historyTimeout);
    if (!r.ok) {
      final e = r.err;
      // A repository with no commits yet (or an unborn HEAD) is not an error.
      if (e.contains('does not have any commits') ||
          e.contains('bad default revision') ||
          e.contains('bad revision')) {
        return (
          commits: const <Commit>[],
          truncated: false,
          hidden: const <String>{},
          layout: layout?.copy(),
          branchColors: layout == null ? null : const <String, int>{},
        );
      }
      throw GitException('git log failed', r);
    }
    return _readPage(r.stdout, auxShas, maxCount, layout);
  }

  // No `%b`: on a history with long descriptions they are most of the bytes
  // a page carries, and the graph shows subjects. The one commit on screen
  // has its description read on its own ([commitBody]).
  static const _pageFormat =
      '--pretty=format:%H$_fs%P$_fs%an$_fs%ae$_fs%aI$_fs%D$_fs%s';

  /// Parses [stdout] into a page, laid out when a [layout] is given, on a
  /// background isolate when the output is large. Static so the work sent
  /// there captures the page's own data and never this reader or its git.
  static Future<CommitPage> _readPage(
    String stdout,
    Set<String> auxShas,
    int? maxCount,
    LaneLayout? layout,
  ) => offThreadIf(
    stdout.length > offThreadLogChars,
    () => _parsePage(stdout, auxShas, maxCount, layout),
  );

  static CommitPage _parsePage(
    String stdout,
    Set<String> auxShas,
    int? maxCount,
    LaneLayout? layout,
  ) {
    final out = <Commit>[];
    // Records git emitted, before the stash nodes are dropped — the only exact
    // measure of whether `--max-count` cut the walk short.
    var records = 0;
    for (final rec in stdout.split(_rs)) {
      final f = rec.split(_fs);
      if (f.length < 7) continue;
      records++;
      if (auxShas.contains(f[0])) continue; // drop stash index/untracked nodes
      out.add(_pageCommit(f));
    }
    // A copy, so the caller's layout — usually one a cache still holds — is
    // never moved by a page it may yet throw away.
    final continued = layout?.copy();
    final commits = continued == null
        ? out
        : continued.add(out, hidden: auxShas);
    return (
      commits: commits,
      truncated: maxCount != null && records >= maxCount,
      hidden: auxShas,
      layout: continued,
      branchColors: continued == null ? null : branchLaneColors(commits),
    );
  }

  /// The page of history that follows commits already shown, without walking
  /// those again. [loaded] is every commit shown so far and [frontier] the
  /// parents their lanes still wait for (the lane layout's frontier).
  ///
  /// What is shown came off a topological walk, so it holds every descendant
  /// of anything it holds: no commit left to show has a shown ancestor. The
  /// rest of history is therefore exactly what the frontier and the start
  /// refs not shown yet reach, and walking from those alone — topologically
  /// again — yields it in an order that may follow the shown commits. A start
  /// ref can lie past the frontier when its history joins nothing shown, such
  /// as an unrelated branch or an old stash.
  ///
  /// [stashShas] are the stash entries and [hidden] the stash snapshots the
  /// shown page was walked with ([stashWalk]); a caller that knows the stashes
  /// have not changed passes them back rather than have them read again.
  ///
  /// The page can come out in another order than one walk over the whole
  /// history would give: git breaks ties between unrelated commits by where a
  /// walk started. It holds each remaining commit once, above its parents.
  ///
  /// Null when the shown page can no longer be continued, and the caller walks
  /// again from the top. Either a ref has moved since it was walked — a commit
  /// made or fetched in between sits on shown history, so continuing would
  /// list that history twice — or history was rewritten under it and a commit
  /// it names is gone.
  ///
  /// Given a [layout] — the one the shown commits were laid out with — the
  /// page comes back laid out, continuing a copy of it, as for [commitPage],
  /// and walks from that layout's frontier. Without one, [frontier] names it.
  /// The two cannot disagree: a walk from one frontier laid out from another
  /// would join lanes to commits they never waited for.
  Future<CommitPage?> commitPageAfter({
    Set<String>? frontier,
    required Set<String> loaded,
    required List<String> stashShas,
    required Set<String> hidden,
    int? maxCount,
    GraphRefFilter filter = GraphRefFilter.none,
    LaneLayout? layout,
  }) async {
    assert(
      (frontier ?? layout) != null,
      'name the frontier, or the layout it comes from',
    );
    assert(
      frontier == null ||
          layout == null ||
          (frontier.length == layout.frontier.length &&
              frontier.containsAll(layout.frontier)),
      'a frontier that is not the layout\'s',
    );
    final from = layout?.frontier ?? frontier!;
    final start = filter.walkStart(
      liveSolo: filter.solo.isEmpty
          ? const <String>{}
          : await _existingRefs(filter.solo),
    );
    // The commits the start refs name, tags peeled: a tag object's own sha is
    // never among the shown commits, and walking it again would revisit them.
    final tips = await _run([
      'rev-list',
      '--no-walk=unsorted',
      if (start.stashes) ...notesWalkExcludes,
      ...start.args,
      if (start.stashes) ...stashShas,
    ], timeout: _historyTimeout);
    if (!tips.ok) return null;
    final roots = <String>{
      ...from,
      for (final t in const LineSplitter().convert(tips.stdout))
        if (t.isNotEmpty && !loaded.contains(t)) t,
    };
    if (roots.isEmpty) {
      return (
        commits: const <Commit>[],
        truncated: false,
        hidden: hidden,
        layout: layout?.copy(),
        branchColors: layout == null ? null : const <String, int>{},
      );
    }

    final r = await _run(
      [
        'log',
        '--topo-order',
        '--decorate=full',
        '-z',
        if (maxCount != null) '--max-count=$maxCount',
        _pageFormat,
        // The roots can run to thousands on a repository with many old tags.
        '--stdin',
      ],
      timeout: _historyTimeout,
      stdin: '${roots.join('\n')}\n',
    );
    if (!r.ok) return null;
    final page = await _readPage(r.stdout, hidden, maxCount, layout);
    // Nothing still to show can descend from a shown commit, so one that
    // names a shown parent means the refs are not the ones the shown page
    // was walked from. No root is shown, so a walk that reaches shown history
    // at all lists such a child before it.
    for (final c in page.commits) {
      if (c.parents.any(loaded.contains)) return null;
    }
    return page;
  }

  /// The refs matching [refs] (full names), in one listing for them all. A
  /// pattern also matches refs beneath it, so this can name refs not asked
  /// for; [GraphRefFilter.walkStart] keeps only the ones it was given.
  Future<Set<String>> _existingRefs(Set<String> refs) async {
    final r = await _run(['for-each-ref', '--format=%(refname)', ...refs]);
    if (!r.ok) throw GitException('git for-each-ref failed', r);
    return const LineSplitter().convert(r.stdout).toSet();
  }

  /// Local branches with tracking info, in git's default (alphabetical) order.
  Future<List<Branch>> branches() async {
    final r = await _run([
      'for-each-ref',
      '--format=%(refname:short)\t%(HEAD)\t%(upstream:track)\t%(objectname)'
          '\t%(upstream:short)',
      'refs/heads',
    ]);
    if (!r.ok) throw GitException('git for-each-ref failed', r);
    final out = <Branch>[];
    var i = 0;
    for (final line in const LineSplitter().convert(r.stdout)) {
      if (line.isEmpty) continue;
      final p = line.split('\t');
      final track = p.length > 2 ? p[2] : '';
      out.add(
        Branch(
          name: p[0],
          current: p.length > 1 && p[1] == '*',
          ahead: _trackNum(track, 'ahead'),
          behind: _trackNum(track, 'behind'),
          ci: i % 8,
          tip: p.length > 3 ? p[3] : '',
          upstream: p.length > 4 ? p[4] : '',
        ),
      );
      i++;
    }
    return out;
  }

  /// `origin/HEAD` as a short name (`origin/main`), or null when the remote
  /// has none recorded.
  Future<String?> originHead() async {
    final r = await _run([
      'symbolic-ref',
      '--quiet',
      '--short',
      'refs/remotes/origin/HEAD',
    ]);
    return r.ok && r.out.isNotEmpty ? r.out : null;
  }

  Future<List<String>> remotes() async {
    final r = await _run(['remote']);
    if (!r.ok) throw GitException('git remote failed', r);
    return const LineSplitter()
        .convert(r.stdout)
        .where((s) => s.isNotEmpty)
        .toList();
  }

  /// Remote-tracking branches (`refs/remotes/*`), excluding the `*/HEAD`
  /// symrefs. [hasLocal] flags branches that already have a local counterpart.
  ///
  /// [localBranches] are the local branch names when the caller has just read
  /// them ([branches]), which saves listing them again: every git process
  /// started costs the UI isolate a couple of milliseconds.
  Future<List<RemoteBranch>> remoteBranches({
    Set<String>? localBranches,
  }) async {
    final results = await Future.wait([
      _run([
        'for-each-ref',
        '--format=%(refname:short)\t%(objectname)',
        'refs/remotes',
      ]),
      if (localBranches == null)
        _run(['for-each-ref', '--format=%(refname:short)', 'refs/heads']),
    ]);
    if (!results[0].ok) {
      throw GitException('git for-each-ref refs/remotes failed', results[0]);
    }
    final locals =
        localBranches ??
        const LineSplitter().convert(results[1].stdout).toSet();
    final out = <RemoteBranch>[];
    for (final line in const LineSplitter().convert(results[0].stdout)) {
      if (line.isEmpty) continue;
      final tab = line.indexOf('\t');
      final short = tab < 0 ? line : line.substring(0, tab);
      final tip = tab < 0 ? '' : line.substring(tab + 1);
      final slash = short.indexOf('/');
      if (slash < 0) continue;
      final remote = short.substring(0, slash);
      final branch = short.substring(slash + 1);
      if (branch == 'HEAD') continue; // symref
      out.add(
        RemoteBranch(
          remote: remote,
          branch: branch,
          hasLocal: locals.contains(branch),
          tip: tip,
        ),
      );
    }
    return out;
  }

  /// What merging each pair's `theirs` into its `ours` would come to, in the
  /// order given, without touching the working tree or the index; null for a
  /// pair git will not merge (unrelated histories, a revision it cannot
  /// resolve). Needs git 2.40.
  ///
  /// All pairs go through one `git merge-tree --stdin`. A pair git refuses
  /// ends that run, so the run is resumed after it: each refused pair costs
  /// one more process, the rest none.
  ///
  /// Throws [GitException] when git times out, cannot start or is cancelled
  /// through [cancel]: that is no answer, and must not read as one.
  Future<List<MergePrediction?>> predictMerges(
    List<({String ours, String theirs})> pairs, {
    GitCancel? cancel,
  }) async {
    final out = List<MergePrediction?>.filled(pairs.length, null);
    // A revision is one whitespace-free token on a line; anything that is not,
    // or that git could read as an option, is left unknown.
    bool usable(String rev) =>
        rev.isNotEmpty && !rev.startsWith('-') && !rev.contains(RegExp(r'\s'));
    final todo = [
      for (var i = 0; i < pairs.length; i++)
        if (usable(pairs[i].ours) && usable(pairs[i].theirs)) i,
    ];
    var from = 0;
    while (from < todo.length) {
      final batch = todo.sublist(from);
      final r = await _run(
        ['merge-tree', '--stdin', '--name-only', '--no-messages', '-z'],
        // Distant branches in a large repository take seconds each.
        timeout: _forecastTimeout,
        cancel: cancel,
        stdin: [for (final i in batch) '${pairs[i].ours} ${pairs[i].theirs}\n']
            .join(),
      );
      final results = parseMergePredictions(r.stdout);
      for (var k = 0; k < results.length && k < batch.length; k++) {
        out[batch[k]] = results[k];
      }
      if (results.length >= batch.length) break;
      // Only a pair git refused is skipped and the rest run again. Git ends a
      // --stdin run with status 1 or 128 at a line it will not merge —
      // unrelated histories, a revision it cannot resolve — and that is read
      // by status, not message, since a translated git words it otherwise.
      // Any other failure would fail the same way again, once per pair left,
      // so the rest stay unknown.
      final refused = r.exitCode == 1 || r.exitCode == 128;
      if (!refused) break;
      // The pair after the last answered one is the one git refused.
      from += results.length + 1;
    }
    return out;
  }

  static const _forecastTimeout = Duration(minutes: 2);

  /// Whether a plain `git pull` of [branch] rebases, by the repository's
  /// git settings ([pullConfigRebases]).
  Future<bool> pullRebases(String branch) async {
    Future<String?> get(String key) async {
      final r = await _run(['config', '--get', key]);
      // Exit 1 is an unset key; a key with no value prints an empty line.
      return r.exitCode == 0 ? r.stdout.trim() : null;
    }

    return pullConfigRebases(
      branch: await get('branch.$branch.rebase'),
      pull: await get('pull.rebase'),
    );
  }

  /// Paths with unresolved merge conflicts (status filter U).
  Future<List<String>> conflictedFiles() async {
    final r = await _run(['diff', '--name-only', '--diff-filter=U', '-z']);
    if (!r.ok) throw GitException('git diff --diff-filter=U failed', r);
    return r.stdout.split(_rs).where((s) => s.isNotEmpty).toList();
  }

  /// Unmerged paths carrying which sides of each conflict still have content.
  /// Read from `git status`, the only listing that reports the XY code and
  /// gitlink flag [conflictedFiles] throws away.
  Future<List<WorkingFile>> unmergedFiles() async =>
      (await status()).where((f) => f.isConflicted).toList();

  /// The blob or commit sha recorded at each merge stage of an unmerged
  /// [path]: 1 the common base, 2 our side, 3 theirs. A stage the merge has no
  /// content for is absent — a path one side deleted has no entry for it.
  Future<Map<int, String>> conflictStages(String path) async {
    final r = await _run(['ls-files', '-u', '-z', '--', path]);
    if (!r.ok) return const {};
    final out = <int, String>{};
    for (final entry in r.stdout.split(_rs)) {
      // "<mode> <sha> <stage>\t<path>"
      final tab = entry.indexOf('\t');
      if (tab < 0) continue;
      final f = entry.substring(0, tab).split(' ');
      if (f.length < 3) continue;
      final stage = int.tryParse(f[2]);
      if (stage != null) out[stage] = f[1];
    }
    return out;
  }

  /// Fetch URL configured for [remote], or empty if none.
  Future<String> remoteUrl(String remote) async {
    final r = await _run(['remote', 'get-url', remote]);
    return r.ok ? r.out : '';
  }

  /// Full message (subject + body) of HEAD, or empty in an unborn repo. Used
  /// to pre-fill the composer when amending.
  Future<String> lastCommitMessage() async {
    final r = await _run(['log', '-1', '--format=%B']);
    return r.ok ? r.stdout.trimRight() : '';
  }

  /// The repository's message template: `commit.template` (a relative path
  /// is taken from the repository, as git takes it from the working
  /// directory). Failing that, a `.gitmessage` at the repository root — a
  /// convention, not something git reads unless `commit.template` names it,
  /// so here the composer goes further than the git CLI does. Raw —
  /// the comment lines are still in it — along with the comment character
  /// that marks them. Empty when there is none or it cannot be read.
  Future<({String template, String commentChar})> commitTemplate() async {
    final results = await Future.wait([
      _run(['config', '--path', '--get', 'commit.template']),
      _run(['config', '--get', 'core.commentChar']),
    ]);
    final configured = results[0].ok ? results[0].out : '';
    final char = results[1].ok ? results[1].out : '';
    final commentChar = char.length == 1 ? char : '#';
    String? read(String path) {
      try {
        final f = File(
          pathlib.isAbsolute(path) ? path : pathlib.join(repoPath, path),
        );
        return f.existsSync() ? f.readAsStringSync() : null;
      } on FileSystemException {
        return null;
      }
    }

    final template =
        (configured.isEmpty ? null : read(configured)) ??
        read('.gitmessage') ??
        '';
    return (template: template, commentChar: commentChar);
  }

  /// Files directly inside each of [dirs] in the commit [rev], as paths from
  /// the repository root; `''` names the top level. Not recursive, and a
  /// folder the commit lacks contributes nothing.
  Future<List<String>> filesIn(String rev, List<String> dirs) async {
    _refuseOption(rev);
    final nested = [
      for (final d in dirs)
        if (d.isNotEmpty) '$d/',
    ];
    final runs = await Future.wait([
      if (dirs.contains('')) _run(['ls-tree', '-z', rev]),
      if (nested.isNotEmpty) _run(['ls-tree', '-z', rev, '--', ...nested]),
    ]);
    final files = <String>[];
    for (final r in runs) {
      if (!r.ok) throw GitException('git ls-tree failed', r);
      for (final entry in r.stdout.split(_rs)) {
        // "<mode> <type> <object>\t<path>"; folders and submodules are not
        // files to read.
        final tab = entry.indexOf('\t');
        if (tab < 0) continue;
        final meta = entry.substring(0, tab).split(' ');
        if (meta.length < 2 || meta[1] != 'blob') continue;
        files.add(entry.substring(tab + 1));
      }
    }
    return files;
  }

  /// The content of [path] as the commit [rev] holds it, or null when it is
  /// not there or is larger than [maxBytes] — a cut text would read as whole.
  Future<String?> fileAt(
    String rev,
    String path, {
    int maxBytes = 64 * 1024,
  }) async {
    _refuseOption(rev);
    final object = '$rev:$path';
    final size = await _run(['cat-file', '-s', object]);
    if (!size.ok) return null;
    final bytes = int.tryParse(size.out);
    if (bytes == null || bytes > maxBytes) return null;
    final r = await _run(['cat-file', 'blob', object]);
    return r.ok ? r.stdout : null;
  }

  /// Subjects and bodies of the commits [rev] has and [base] lacks, newest
  /// first, at most [max]. Empty when either side does not resolve.
  Future<List<({String subject, String body})>> commitMessages(
    String base,
    String rev, {
    required int max,
  }) async {
    _refuseOption(base);
    _refuseOption(rev);
    final r = await _run([
      'log',
      '-z',
      '--no-color',
      '--format=%s%x1f%b',
      '-n',
      '$max',
      '$base..$rev',
    ]);
    if (!r.ok) return const [];
    return [
      for (final record in r.stdout.split(_rs))
        if (record.contains('\x1f'))
          (
            subject: record.substring(0, record.indexOf('\x1f')).trim(),
            body: record.substring(record.indexOf('\x1f') + 1).trim(),
          ),
    ];
  }

  /// Refuses a revision git would read as an option.
  void _refuseOption(String rev) {
    if (rev.isEmpty || rev.startsWith('-')) {
      throw ArgumentError.value(rev, 'rev', 'not a revision');
    }
  }

  Future<List<String>> tags() async {
    final r = await _run(['tag', '--sort=-creatordate']);
    if (!r.ok) throw GitException('git tag failed', r);
    return const LineSplitter()
        .convert(r.stdout)
        .where((s) => s.isNotEmpty)
        .toList();
  }

  /// Tags newest first, each with the commit it marks. An annotated tag is
  /// peeled to its target; a tag that marks no commit (a tree or a blob, or a
  /// tag of a tag) gets an empty tip, since there is nothing in the graph to
  /// point at.
  Future<List<({String name, String tip})>> tagRefs() async {
    final r = await _run([
      'for-each-ref',
      '--sort=-creatordate',
      '--format=%(refname:strip=2)\t%(objecttype)\t%(objectname)'
          '\t%(*objecttype)\t%(*objectname)',
      'refs/tags',
    ]);
    if (!r.ok) throw GitException('git for-each-ref refs/tags failed', r);
    final out = <({String name, String tip})>[];
    for (final line in const LineSplitter().convert(r.stdout)) {
      // Ref names cannot hold control characters, so a tab is a safe split.
      final f = line.split('\t');
      if (f.length < 5 || f[0].isEmpty) continue;
      final tip = f[1] == 'commit'
          ? f[2]
          : f[3] == 'commit'
          ? f[4]
          : '';
      out.add((name: f[0], tip: tip));
    }
    return out;
  }

  Future<List<Stash>> stashes() async {
    final r = await _run(['stash', 'list', '--format=%gd\t%H\t%gs']);
    if (!r.ok) throw GitException('git stash list failed', r);
    final out = <Stash>[];
    for (final line in const LineSplitter().convert(r.stdout)) {
      if (line.isEmpty) continue;
      final p = line.split('\t');
      if (p.length < 2) continue;
      out.add(
        Stash(
          ref: p[0],
          sha: p[1],
          message: p.length > 2 ? p.sublist(2).join('\t') : '',
        ),
      );
    }
    return out;
  }

  /// Everything stash [sha] would bring back. A stash commit's first parent is
  /// the commit it was made on, so its tracked changes are the diff against
  /// that; a third parent, present only when untracked files were included,
  /// is a root commit holding exactly those files.
  Future<StashContents> stashContents(String sha) async {
    final base = await _run(['rev-parse', '--verify', '-q', '$sha^1']);
    if (!base.ok) throw GitException('git rev-parse failed', base);
    final third = await _run(['rev-parse', '--verify', '-q', '$sha^3']);
    final untrackedSha = third.ok && third.out.isNotEmpty ? third.out : null;
    var untracked = const <String>[];
    if (untrackedSha != null) {
      final r = await _run([
        'ls-tree',
        '-r',
        '-z',
        '--name-only',
        untrackedSha,
      ]);
      if (!r.ok) throw GitException('git ls-tree failed', r);
      untracked = [
        for (final p in r.stdout.split(_rs))
          if (p.isNotEmpty) p,
      ];
    }
    return StashContents(
      baseSha: base.out,
      untrackedSha: untrackedSha,
      files: await compareFiles(base.out, sha),
      untracked: untracked,
    );
  }

  /// A patch that `git apply` can lay onto the working tree to bring back
  /// one file of stash [sha], read with [contents]. Binary content is included
  /// so an image or archive comes back whole. [untracked] picks the file from
  /// the stash's untracked set; [origPath] names a rename's old side.
  Future<String> stashFilePatch(
    String sha,
    StashContents contents, {
    required String path,
    String? origPath,
    bool untracked = false,
  }) async {
    if (untracked && contents.untrackedSha == null) {
      throw GitException('Stash has no untracked files');
    }
    final r = untracked
        ? await _run([
            'show',
            '--no-color',
            '--binary',
            '--format=',
            contents.untrackedSha!,
            '--',
            path,
          ])
        : await _run([
            'diff',
            '--no-color',
            '--binary',
            '--find-renames',
            contents.baseSha,
            sha,
            '--',
            ..._renamePathspec(path, origPath),
          ]);
    if (!r.ok) throw GitException('git diff failed', r);
    return r.stdout;
  }

  /// Where HEAD has pointed and what moved it there, newest entry first.
  ///
  /// Reads `git log -g` rather than `git reflog` for the pretty format: `%gd`
  /// and `%gs` carry the selector and git's recorded message, which plain
  /// `git reflog` will not hand over field-separated.
  ///
  /// A repository with no commits yet has an unborn HEAD and therefore no
  /// reflog, which git reports as an error — the state of every freshly
  /// initialised repo, so it returns an empty list instead of throwing.
  Future<List<ReflogEntry>> reflog({int maxCount = 200}) async {
    final r = await _run([
      'log',
      '-g',
      '-z',
      '--max-count=$maxCount',
      '--pretty=$reflogPrettyFormat',
    ]);
    if (!r.ok) {
      // The only failure a healthy repository produces. An empty, expired or
      // entirely absent reflog all exit zero with no output, so nothing else
      // needs excusing here.
      if (r.err.contains('does not have any commits')) {
        return const <ReflogEntry>[];
      }
      throw GitException('git log -g failed', r);
    }
    return parseReflog(r.stdout);
  }

  /// Submodules of this repo: their recorded commit + status from
  /// `git submodule status`, enriched with url/branch/name from `.gitmodules`.
  /// Empty when the repo has no submodules — without asking git when it plainly
  /// has none, which is most repositories on every refresh: no `.gitmodules`
  /// and no `.git/modules`. A submodule whose `.gitmodules` entry was deleted
  /// still has the second, and git still lists it. A `.git` that is a file (a
  /// linked worktree, or this repository being a submodule itself) is asked.
  Future<List<Submodule>> submodules() async {
    final gitDir = Directory(pathlib.join(repoPath, '.git'));
    if (!File(pathlib.join(repoPath, '.gitmodules')).existsSync() &&
        gitDir.existsSync() &&
        !Directory(pathlib.join(gitDir.path, 'modules')).existsSync()) {
      return const [];
    }
    final status = await _run(['submodule', 'status']);
    if (!status.ok || status.stdout.trim().isEmpty) return const [];

    // Metadata (name/url/branch) keyed by path, parsed from .gitmodules.
    final meta = <String, ({String name, String url, String? branch})>{};
    final cfg = await _run(['config', '-f', '.gitmodules', '-l', '-z']);
    if (cfg.ok) {
      final byName = <String, Map<String, String>>{};
      for (final rec in cfg.stdout.split(_rs)) {
        if (rec.isEmpty) continue;
        final nl = rec.indexOf('\n');
        if (nl < 0 || !rec.startsWith('submodule.')) continue;
        final key = rec.substring('submodule.'.length, nl);
        final dot = key.lastIndexOf('.');
        if (dot < 0) continue;
        (byName[key.substring(0, dot)] ??= {})[key.substring(dot + 1)] = rec
            .substring(nl + 1);
      }
      byName.forEach((name, m) {
        final p = m['path'];
        if (p != null) {
          meta[p] = (name: name, url: m['url'] ?? '', branch: m['branch']);
        }
      });
    }

    final out = <Submodule>[];
    for (final line in const LineSplitter().convert(status.stdout)) {
      if (line.isEmpty) continue;
      // '<char><sha> <path>[ (describe)]'
      final rest = line.substring(1);
      final sp = rest.indexOf(' ');
      if (sp < 0) continue;
      final sha = rest.substring(0, sp);
      final tail = rest.substring(sp + 1);
      final paren = tail.indexOf(' (');
      final path = (paren >= 0 ? tail.substring(0, paren) : tail).trim();
      final m = meta[path];
      out.add(
        Submodule(
          name: m?.name ?? path,
          path: path,
          url: m?.url ?? '',
          branch: m?.branch,
          sha: sha,
          status: submoduleStatusFromChar(line[0]),
        ),
      );
    }
    return out;
  }

  /// Every worktree of this repository, main checkout first. `git worktree
  /// list` reports the same set whichever worktree it runs in, so this is
  /// correct from a linked worktree too.
  ///
  /// A repository too old to know the subcommand, or one being read mid-clone,
  /// simply has no worktrees to report — an empty list, not an error.
  Future<List<Worktree>> worktrees() async {
    final r = await _run(['worktree', 'list', '--porcelain']);
    if (!r.ok) return const [];
    return parseWorktreeList(r.stdout);
  }

  /// Working-tree changes via `status --porcelain=v2 -z`. Entries carry both
  /// staged ([WorkingFile.index]) and unstaged ([WorkingFile.worktree]) sides;
  /// renames also carry [WorkingFile.origPath]. `--untracked-files=all` lists
  /// each file inside a wholly-untracked directory instead of collapsing it to
  /// a single `dir/` entry, so the file tree can show and stage them.
  Future<List<WorkingFile>> status() async {
    final r = await _run([
      'status',
      '--porcelain=v2',
      '-z',
      '--untracked-files=all',
    ]);
    if (!r.ok) throw GitException('git status failed', r);
    final out = <WorkingFile>[];
    final toks = r.stdout.split(_rs);
    var i = 0;
    while (i < toks.length) {
      final e = toks[i];
      if (e.isEmpty) {
        i++;
        continue;
      }
      switch (e[0]) {
        // Field-count guards: a truncated entry (interrupted git, torn read)
        // is skipped rather than crashing the whole listing.
        case '1':
          final p = e.split(' ');
          if (p.length > 8 && p[1].length >= 2) {
            out.add(
              WorkingFile(
                path: p.sublist(8).join(' '),
                index: _code(p[1][0]),
                worktree: _code(p[1][1]),
              ),
            );
          }
          i++;
        case '2':
          final p = e.split(' ');
          if (p.length > 9 && p[1].length >= 2) {
            out.add(
              WorkingFile(
                path: p.sublist(9).join(' '),
                index: _code(p[1][0]),
                worktree: _code(p[1][1]),
                origPath: i + 1 < toks.length ? toks[i + 1] : null,
              ),
            );
            i += 2; // rename/copy: the next token is the original path
          } else {
            i++;
          }
        case 'u':
          final p = e.split(' ');
          if (p.length > 10 && p[1].length >= 2) {
            out.add(
              WorkingFile(
                path: p.sublist(10).join(' '),
                index: GitChange.conflicted,
                worktree: GitChange.conflicted,
                // The XY code says which sides still have content; a
                // delete/modify conflict cannot be resolved to the side that
                // deleted the path. The next field is `N...` for a file and
                // `S<c><m><u>` for a submodule, which has no text to merge.
                conflict: conflictKindFromXy(p[1]),
                submodule: p[2].startsWith('S'),
              ),
            );
          }
          i++;
        case '?':
          if (e.length > 2) {
            out.add(
              WorkingFile(path: e.substring(2), worktree: GitChange.untracked),
            );
          }
          i++;
        default: // '!' ignored, or anything unexpected
          i++;
      }
    }
    return out;
  }

  /// The dashboard's view of the repository: branch and upstream state,
  /// change counts, stash count, any operation in progress and the last fetch
  /// time. Two git processes — status and one `rev-parse --git-path` for every
  /// state file — then plain stats, so a group of thirty repositories stays
  /// cheap. `--git-path` keeps it right inside a linked worktree, whose state
  /// lives under `.git/worktrees/<name>/` while its stash is shared.
  Future<RepoSnapshot> snapshot() async {
    final st = await _run([
      'status',
      '--porcelain=v2',
      '--branch',
      '-z',
      '--untracked-files=normal',
    ]);
    if (!st.ok) throw GitException('git status failed', st);
    const names = ['FETCH_HEAD', 'logs/refs/stash', ...dashboardStateFiles];
    final rp = await _run([
      'rev-parse',
      for (final n in names) ...['--git-path', n],
    ]);
    if (!rp.ok) throw GitException('git rev-parse failed', rp);
    final paths = rp.stdout.split('\n').map((l) => l.trim()).toList();
    String? at(int i) {
      if (i >= paths.length || paths[i].isEmpty) return null;
      final p = paths[i];
      return pathlib.isAbsolute(p) ? p : pathlib.join(repoPath, p);
    }

    Future<FileStat?> stat(int i) async {
      final p = at(i);
      if (p == null) return null;
      final s = await FileStat.stat(p);
      return s.type == FileSystemEntityType.notFound ? null : s;
    }

    Future<int> stashCount() async {
      final p = at(1);
      if (p == null) return 0;
      try {
        return countReflogEntries(await File(p).readAsString());
      } on FileSystemException {
        // No stash yet: git has not created the reflog.
        return 0;
      }
    }

    // Async, and all at once: the dashboard reads a whole group of
    // repositories, and blocking stats would stall the UI for each of them.
    final (stats, stashes) = await (
      Future.wait([
        for (var i = 0; i < dashboardStateFiles.length + 2; i++) stat(i),
      ]),
      stashCount(),
    ).wait;
    final present = <String>{
      for (var i = 0; i < dashboardStateFiles.length; i++)
        if (stats[i + 2] != null) dashboardStateFiles[i],
    };

    return RepoSnapshot(
      summary: parseStatusSummary(st.stdout),
      stashCount: stashes,
      op: opFromStateFiles(present),
      lastFetch: stats[0]?.modified,
    );
  }

  /// Unified diff of the unstaged changes to [path] (working tree vs index).
  ///
  /// [context] sets the number of surrounding context lines; null leaves git's
  /// default of 3. Pass [kWholeFileContext] to render the entire file.
  /// [whitespace] picks how whitespace-only edits are treated.
  Future<String> workingDiff(
    String path, {
    int? context,
    DiffWhitespace whitespace = DiffWhitespace.show,
  }) async {
    final r = await _run([
      'diff',
      '--no-color',
      ..._contextArgs(context),
      ...whitespaceArgs(whitespace),
      '--',
      path,
    ]);
    if (!r.ok) throw GitException('git diff failed', r);
    return r.stdout;
  }

  /// Unified diff of the staged changes to [path] (index vs HEAD). Pass
  /// [origPath] for a staged rename. See [workingDiff] for [context] and
  /// [whitespace].
  Future<String> stagedDiff(
    String path, {
    int? context,
    String? origPath,
    DiffWhitespace whitespace = DiffWhitespace.show,
  }) async {
    final r = await _run([
      'diff',
      '--no-color',
      '--cached',
      ..._contextArgs(context),
      ...whitespaceArgs(whitespace),
      '--',
      ..._renamePathspec(path, origPath),
    ]);
    if (!r.ok) throw GitException('git diff --cached failed', r);
    return r.stdout;
  }

  /// Full content of an untracked [path] rendered as an all-added diff, via
  /// `git diff --no-index` against /dev/null. That command exits 1 when there
  /// is a difference, which is expected here — not an error.
  Future<String> untrackedDiff(
    String path, {
    int? context,
    DiffWhitespace whitespace = DiffWhitespace.show,
  }) async {
    final r = await _run([
      'diff',
      '--no-color',
      '--no-index',
      ..._contextArgs(context),
      ...whitespaceArgs(whitespace),
      '--',
      '/dev/null',
      path,
    ]);
    return r.stdout;
  }

  /// Unified diff introduced by [sha] for [path], against its first parent.
  /// Pass [origPath] for a renamed file. See [workingDiff] for [context] and
  /// [whitespace].
  Future<String> commitDiff(
    String sha,
    String path, {
    int? context,
    String? origPath,
    DiffWhitespace whitespace = DiffWhitespace.show,
  }) async {
    final r = await _run([
      'show',
      '--no-color',
      '--format=',
      '--first-parent',
      ..._contextArgs(context),
      ...whitespaceArgs(whitespace),
      sha,
      '--',
      ..._renamePathspec(path, origPath),
    ]);
    if (!r.ok) throw GitException('git show failed', r);
    return r.stdout;
  }

  /// Pathspec for one file of a diff. Rename detection runs after the pathspec
  /// has filtered the diff, so a pathspec holding only the new name leaves git
  /// nothing to pair it with: it reports a file that came from nowhere and
  /// renders the whole thing as added, hiding the edit that rode along with the
  /// rename. Naming both sides keeps the pair together.
  List<String> _renamePathspec(String path, String? origPath) =>
      origPath == null || origPath == path ? [path] : [origPath, path];

  /// Commit history for [path], following renames (`git log --follow`).
  /// Walks back from [rev] when given, else from HEAD.
  Future<List<Commit>> fileHistory(String path, {String? rev}) async {
    final r = await _run([
      'log',
      '--follow',
      '--decorate=full',
      '-z',
      '--pretty=format:%H$_fs%P$_fs%an$_fs%ae$_fs%aI$_fs%D$_fs%s$_fs%b',
      ?rev,
      '--',
      path,
    ]);
    if (!r.ok) throw GitException('git log --follow failed', r);
    return _parseSimpleLog(r.stdout);
  }

  /// The full sha of the commit [rev] names. An annotated tag is peeled to
  /// the commit it tags; anything that is not a commit throws.
  Future<String> resolveCommit(String rev) async {
    final r = await _run(['rev-parse', '--verify', '-q', '$rev^{commit}']);
    if (!r.ok || r.out.isEmpty) {
      throw GitException('Not a commit: $rev', r);
    }
    return r.out;
  }

  /// The commit both [a] and [b] grew from, or null when their histories
  /// share no commit at all. A revision git cannot resolve still throws.
  Future<String?> mergeBase(String a, String b) async {
    final r = await _run(['merge-base', a, b]);
    // Exit 1 with nothing printed is git's "no common ancestor"; a bad
    // revision also exits non-zero, but says why on stderr.
    if (!r.ok && r.exitCode == 1 && r.out.isEmpty && r.err.isEmpty) {
      return null;
    }
    if (!r.ok) throw GitException('git merge-base failed', r);
    return r.out.isEmpty ? null : r.out;
  }

  /// How many commits only [base] has and how many only [head] has.
  Future<AheadBehind> aheadBehind(String base, String head) async {
    final r = await _run([
      'rev-list',
      '--left-right',
      '--count',
      '$base...$head',
    ]);
    if (!r.ok) throw GitException('git rev-list --count failed', r);
    return parseLeftRightCount(r.stdout);
  }

  /// Commits [head] has that [base] does not (`base..head`), newest first,
  /// stopping at [maxCount]. [truncated] says the cap cut the list short.
  Future<({List<Commit> commits, bool truncated})> rangeCommits(
    String base,
    String head, {
    int maxCount = 500,
  }) async {
    // One past the cap tells a full page from a cut one without a second
    // count query.
    final r = await _run([
      'log',
      '--topo-order',
      '-z',
      '--max-count=${maxCount + 1}',
      '--pretty=format:%H$_fs%P$_fs%an$_fs%ae$_fs%aI$_fs%D$_fs%s$_fs%b',
      '$base..$head',
    ], timeout: _historyTimeout);
    if (!r.ok) throw GitException('git log failed', r);
    final all = _parseSimpleLog(r.stdout);
    return all.length > maxCount
        ? (commits: all.sublist(0, maxCount), truncated: true)
        : (commits: all, truncated: false);
  }

  /// One `%H %P %an %ae %aI %D %s %b` record (split on [_fs]) with its refs
  /// and body.
  Commit _fullCommit(List<String> f) => Commit(
    sha: f[0],
    parents: f[1].split(' ').where((s) => s.isNotEmpty).toList(),
    author: f[2],
    authorEmail: f[3],
    date: DateTime.parse(f[4]),
    dateOffset: isoOffset(f[4]),
    refs: _parseRefs(f[5]),
    message: f[6],
    body: f[7].trimRight(),
    avatarValue: avatarFor(f[3]),
  );

  /// One `%H %P %an %ae %aI %D %s` record of the history walk: a commit with
  /// its refs and no description.
  static Commit _pageCommit(List<String> f) => Commit(
    sha: f[0],
    parents: f[1].split(' ').where((s) => s.isNotEmpty).toList(),
    author: f[2],
    authorEmail: f[3],
    date: DateTime.parse(f[4]),
    dateOffset: isoOffset(f[4]),
    refs: _parseRefs(f[5]),
    message: f[6],
    avatarValue: avatarFor(f[3]),
  );

  /// The description of commit [sha], everything below its subject line,
  /// trailing whitespace trimmed; empty when it has none. Null when git does
  /// not know [sha].
  Future<String?> commitBody(String sha) async {
    final r = await _run(['log', '-1', '--format=%b', '--end-of-options', sha]);
    if (!r.ok) return null;
    return r.stdout.trimRight();
  }

  /// One commit with its description, for a commit that may lie beyond the
  /// loaded page. Null when git does not know [sha].
  Future<Commit?> commit(String sha) async {
    final r = await _run([
      'log',
      '-1',
      '--decorate=full',
      '-z',
      '--pretty=format:%H$_fs%P$_fs%an$_fs%ae$_fs%aI$_fs%D$_fs%s$_fs%b',
      '--end-of-options',
      sha,
    ]);
    if (!r.ok) return null;
    for (final rec in r.stdout.split(_rs)) {
      final f = rec.split(_fs);
      if (f.length >= 8) return _fullCommit(f);
    }
    return null;
  }

  /// Commits from a `%H %P %an %ae %aI %D %s %b` log, without lane layout or
  /// ref decoration.
  List<Commit> _parseSimpleLog(String stdout) {
    final out = <Commit>[];
    for (final rec in stdout.split(_rs)) {
      final f = rec.split(_fs);
      if (f.length < 8) continue;
      out.add(
        Commit(
          sha: f[0],
          parents: f[1].split(' ').where((s) => s.isNotEmpty).toList(),
          author: f[2],
          authorEmail: f[3],
          date: DateTime.parse(f[4]),
          dateOffset: isoOffset(f[4]),
          message: f[6],
          avatarValue: avatarFor(f[3]),
        ),
      );
    }
    return out;
  }

  /// Commits that changed lines [start]..[end] of [path], newest first, each
  /// carrying the range's diff (`git log -L`).
  ///
  /// The range is resolved against [rev] — the revision the line numbers were
  /// read from. Numbers taken off a working-tree or staged diff count lines
  /// that [rev] does not have, so uncommitted edits above the range shift it.
  ///
  /// `-L` walks the range through renames by itself and rejects `--follow`, so
  /// this cannot reuse [fileHistory]'s arguments. Commits that left the range
  /// untouched — a pure rename, say — are dropped by git, not by this method.
  Future<List<LineHistoryEntry>> lineHistory(
    String path,
    int start,
    int end, {
    String rev = 'HEAD',
  }) async {
    final r = await _run([
      'log',
      '--no-color',
      '-L$start,$end:$path',
      '--pretty=format:$kLineHistoryFormat',
      rev,
    ], timeout: _historyTimeout);
    if (!r.ok) {
      // Asking for lines the file does not have ("file X has only N lines") is
      // a normal outcome of a selection made against a different revision, not
      // a failure. A path missing from [rev] entirely still throws: both
      // callers read the range off [rev], so that would be a real mismatch.
      if (r.err.contains('has only')) return const [];
      throw GitException('git log -L failed', r);
    }
    return parseLineHistoryOffThread(r.stdout);
  }

  /// Signature verification for one commit, on demand. Bulk history reads
  /// skip verification because git spawns gpg per signed commit — thousands
  /// of subprocesses on a repository that enforces signing.
  Future<SignatureVerdict> signatureVerdict(String sha) async {
    final r = await _run([
      'log',
      '-1',
      '--format=$kSignatureDetailFormat',
      '--end-of-options',
      sha,
    ]);
    if (!r.ok) throw GitException('git log -1 signature read failed', r);
    return withVerifierErrors(parseSignatureVerdict(r.out), r.err);
  }

  /// `gpg.ssh.allowedSignersFile`, or null when unset. Without it git can
  /// check an SSH signature's maths but never name its signer.
  Future<String?> allowedSignersFile() async {
    final r = await _run(['config', '--get', 'gpg.ssh.allowedSignersFile']);
    return r.ok && r.out.isNotEmpty ? r.out : null;
  }

  /// Every value the Repository preferences show, in every scope, with the
  /// file each came from. git exits 1 when none of the keys is set; anything
  /// else non-zero is a config it cannot read.
  Future<RepoConfig> repoConfig() async {
    final r = await _run([
      'config',
      '--show-scope',
      '--show-origin',
      '-z',
      '--get-regexp',
      kRepoConfigPattern,
    ]);
    if (r.exitCode == 1) return RepoConfig.empty;
    if (!r.ok) throw GitException('git config failed', r);
    return parseScopedConfig(r.stdout);
  }

  /// Verifies the tag [name]. git exits non-zero for anything short of a
  /// good signature, so the verdict comes from stderr, not the exit code.
  Future<SignatureVerdict> verifyTag(String name) async {
    final r = await _run(['verify-tag', '--raw', 'refs/tags/$name']);
    return parseTagVerification(r.err);
  }

  /// Every tag on commit [sha], annotated ones with their tagger and message.
  /// One process however many tags there are; `--points-at` also matches an
  /// annotated tag whose object peels to [sha].
  Future<List<TagInfo>> tagInfos(String sha) async {
    final r = await _run([
      'for-each-ref',
      '--format=$kTagInfoFormat',
      '--points-at',
      sha,
      'refs/tags',
    ]);
    if (!r.ok) throw GitException('git for-each-ref failed', r);
    return parseTagInfos(r.stdout);
  }

  /// The signing key and default the create-tag dialog starts from.
  /// One process for all three keys. git exits 1 when none of them is set;
  /// anything else non-zero is a config git cannot read, reported as such
  /// rather than passed off as "nothing set".
  Future<TagSigning> tagSigning() async {
    final r = await _run(['config', '--get-regexp', '-z', kTagSigningKeys]);
    if (r.exitCode == 1) return const TagSigning();
    if (!r.ok) throw GitException('git config failed', r);
    return parseTagSigning(r.stdout);
  }

  /// Every commit with a note, mapped to the note's blob. One process for the
  /// whole repository; no notes ref yet is no notes, not a failure.
  Future<Map<String, String>> noteIndex() async {
    final r = await _run(['notes', 'list']);
    if (!r.ok) throw GitException('git notes list failed', r);
    return parseNoteIndex(r.stdout);
  }

  /// The note on [sha], or null when it has none (git exits 1 for that).
  Future<String?> note(String sha) async {
    final r = await _run(['notes', 'show', sha]);
    if (r.exitCode == 1) return null;
    if (!r.ok) throw GitException('git notes show failed', r);
    // Only git's closing newline goes: a note may start indented.
    return r.stdout.endsWith('\n')
        ? r.stdout.substring(0, r.stdout.length - 1)
        : r.stdout;
  }

  /// The notes ref git reads and writes here: `refs/notes/commits` unless
  /// `core.notesRef` says otherwise.
  Future<String> notesRef() async {
    final r = await _run(['notes', 'get-ref']);
    if (!r.ok) throw GitException('git notes get-ref failed', r);
    return r.out;
  }

  /// Budget for [signatureAudit]: every signed commit in the range costs a
  /// gpg or ssh-keygen process.
  static const _auditTimeout = Duration(minutes: 5);

  /// Verifies every commit in `base..HEAD`, up to [limit] of them.
  ///
  /// [cancel] stops git but not a verifier it has already started (see
  /// [GitCancel.cancel]). git verifies one commit at a time — measured: never
  /// more than one ssh-keygen alive during a run — so a cancelled check leaves
  /// at most one verifier finishing its single signature.
  Future<SignatureAudit> signatureAudit(
    String base, {
    int limit = 500,
    GitCancel? cancel,
  }) async {
    final r = await _run(
      [
        'log',
        '-z',
        '--max-count=${limit + 1}',
        '--format=$kSignatureAuditFormat',
        '--end-of-options',
        '$base..HEAD',
      ],
      timeout: _auditTimeout,
      cancel: cancel,
    );
    if (!r.ok) throw GitException('git log signature audit failed', r);
    // When verification never ran git still prints a letter per commit —
    // SSH-signed ones as unsigned — and every one is wrong; better no list
    // than that list.
    if (verifierFailed(r.err)) {
      throw GitException('signatures could not be verified', r);
    }
    return parseSignatureAudit(r.stdout, limit: limit);
  }

  /// Raw `git blame --line-porcelain` output for [path] (parse with
  /// [parseBlame]). Annotates the file as of [rev] when given, else the
  /// working-tree copy. [ignoreWhitespace] credits a line to the commit that
  /// last changed more than its whitespace; [moves] follows moved lines back
  /// to where they were written.
  ///
  /// [ignoreRevsFile] lists commits to see past, such as a mass reformat.
  /// git's own `blame.ignoreRevsFile` is always switched off first: the caller
  /// resolves that setting through [blameIgnoreRevsFile], and a configured
  /// file that does not exist would otherwise fail every blame.
  /// Blame's ceiling. Following moves from other files (`-C`) compares every
  /// line against the other files of each commit, which on a long history can
  /// run well past the ordinary default.
  static const _blameTimeout = Duration(minutes: 5);

  Future<String> blame(
    String path, {
    String? rev,
    bool ignoreWhitespace = false,
    BlameMoves moves = BlameMoves.off,
    String? ignoreRevsFile,
  }) async {
    final r = await _run([
      'blame',
      '--line-porcelain',
      if (ignoreWhitespace) '-w',
      ...switch (moves) {
        BlameMoves.off => const <String>[],
        BlameMoves.withinFile => const ['-M'],
        BlameMoves.acrossFiles => const ['-C'],
      },
      '--no-ignore-revs-file',
      if (ignoreRevsFile != null) ...['--ignore-revs-file', ignoreRevsFile],
      ?rev,
      '--',
      path,
    ], timeout: _blameTimeout);
    if (!r.ok) throw GitException('git blame failed', r);
    return r.stdout;
  }

  /// The file of commits blame should see past: `blame.ignoreRevsFile` when
  /// it names a file that exists (a relative path is taken from the
  /// repository, as git takes it from the working directory), else the
  /// `.git-blame-ignore-revs` many projects keep at their root by convention.
  /// Null when there is neither.
  ///
  /// [BlameRevsFile.invalid] is the first line git would refuse, which would
  /// fail every blame — so a file that has one must not be passed on.
  Future<BlameRevsFile?> blameIgnoreRevsFile() async {
    final results = await Future.wait([
      _run(['config', '--path', '--get', 'blame.ignoreRevsFile']),
      _run(['rev-parse', '--show-object-format']),
    ]);
    final r = results[0];
    final hexLength = results[1].out.trim() == 'sha256' ? 64 : 40;
    final configured = r.ok ? r.out : '';
    String? existing(String path) {
      final abs = pathlib.isAbsolute(path)
          ? path
          : pathlib.join(repoPath, path);
      return FileSystemEntity.isFileSync(abs) ? abs : null;
    }

    final path =
        (configured.isEmpty ? null : existing(configured)) ??
        existing('.git-blame-ignore-revs');
    if (path == null) return null;
    String content;
    try {
      content = File(path).readAsStringSync();
    } on FileSystemException {
      return (path: path, invalid: '');
    }
    return (
      path: path,
      invalid: firstInvalidIgnoreRev(content, hexLength: hexLength),
    );
  }

  /// Files changed by [sha]. Merges are diffed against their first parent, so
  /// the list shows what the merged branch brought in.
  Future<List<CommitFileChange>> commitFiles(String sha) async {
    // `git show --first-parent` reports exactly the merge's own first-parent
    // changes; `diff-tree -m` instead unions the diff against every parent,
    // which for a merge pulls in files that only changed on the mainline. This
    // uses the same base as [commitDiff], so the list and per-file diff agree.
    final r = await _run([
      'show',
      '--no-color',
      '--format=',
      '--first-parent',
      '--name-status',
      '-z',
      sha,
    ]);
    if (!r.ok) throw GitException('git show failed', r);
    return _parseNameStatus(r.stdout);
  }

  /// Files that differ between [from] and [to], read in that direction: a file
  /// only [to] has counts as added, one only [from] has as deleted. Both sides
  /// may be any revision git resolves — a sha, a branch, a tag.
  ///
  /// This is `git diff from to` (two-dot), the state-to-state comparison, not
  /// `from...to` — what the two trees differ by, regardless of which commits
  /// got them there.
  Future<List<CommitFileChange>> compareFiles(String from, String to) async {
    final r = await _run([
      'diff',
      '--no-color',
      '--name-status',
      '--find-renames',
      '-z',
      from,
      to,
    ]);
    if (!r.ok) throw GitException('git diff --name-status failed', r);
    return _parseNameStatus(r.stdout);
  }

  /// Unified diff of [path] between [from] and [to], matching what
  /// [compareFiles] listed. Pass [origPath] for a renamed file. See
  /// [workingDiff] for [context] and [whitespace].
  Future<String> compareDiff(
    String from,
    String to,
    String path, {
    int? context,
    String? origPath,
    DiffWhitespace whitespace = DiffWhitespace.show,
  }) async {
    final r = await _run([
      'diff',
      '--no-color',
      '--find-renames',
      ..._contextArgs(context),
      ...whitespaceArgs(whitespace),
      from,
      to,
      '--',
      ..._renamePathspec(path, origPath),
    ]);
    if (!r.ok) throw GitException('git diff failed', r);
    return r.stdout;
  }

  /// Files that differ between [from] and [to] with their blob ids and line
  /// counts, read without the diff text itself — what a review lists before
  /// any file is opened. Same direction and rename detection as
  /// [compareFiles].
  Future<List<ReviewFile>> reviewFiles(String from, String to) async {
    final [raw, numstat] = await Future.wait([
      _run(['diff', '--raw', '--no-abbrev', '-z', '--find-renames', from, to]),
      _run(['diff', '--numstat', '-z', '--find-renames', from, to]),
    ]);
    if (!raw.ok) throw GitException('git diff --raw failed', raw);
    if (!numstat.ok) throw GitException('git diff --numstat failed', numstat);
    return parseReviewFiles(raw: raw.stdout, numstat: numstat.stdout);
  }

  /// `--name-status -z` records: a status token followed by one path, or by
  /// two (original, then new) for a rename or copy.
  List<CommitFileChange> _parseNameStatus(String stdout) {
    final out = <CommitFileChange>[];
    final toks = stdout.split(_rs);
    var i = 0;
    while (i + 1 < toks.length && toks[i].isNotEmpty) {
      final status = toks[i];
      final change = _code(status[0]);
      // Renames/copies (R100 etc.) carry two paths: original, then new.
      if (status[0] == 'R' || status[0] == 'C') {
        if (i + 2 >= toks.length) break;
        out.add(
          CommitFileChange(
            path: toks[i + 2],
            change: change,
            origPath: toks[i + 1],
          ),
        );
        i += 3;
      } else {
        out.add(CommitFileChange(path: toks[i + 1], change: change));
        i += 2;
      }
    }
    return out;
  }

  /// Squash-merge links from each branch (other than [into]) to the mainline
  /// commit that carries its squashed changes. A branch is considered squashed
  /// onto commit C when C is the first commit after their merge-base on the
  /// path to [into] and C has the same tree as the branch tip — i.e. C
  /// introduces exactly the branch's net change. Tree equality keeps this
  /// conservative: open branches and unrelated history are not linked.
  Future<List<SquashLink>> squashLinks(
    List<Branch> branches, {
    required String into,
  }) async {
    // A branch already on `into`'s history has no squash link, and most
    // branches in a long-lived repository are exactly that. One listing
    // settles all of them; each probe below costs three subprocesses.
    final merged = await _run([
      'for-each-ref',
      '--merged=$into',
      '--format=%(refname:short)',
      'refs/heads',
    ]);
    final settled = merged.ok
        ? const LineSplitter().convert(merged.stdout).toSet()
        : const <String>{};
    final results = await Future.wait([
      for (final b in branches)
        if (b.name != into && !settled.contains(b.name))
          _squashLinkFor(b.name, into),
    ]);
    return results.whereType<SquashLink>().toList();
  }

  Future<SquashLink?> _squashLinkFor(String branch, String into) async {
    final tipTree = await _run(['rev-parse', branch, '$branch^{tree}']);
    final tipLines = const LineSplitter().convert(tipTree.stdout);
    if (!tipTree.ok || tipLines.length != 2) return null;
    final [tip, tree] = tipLines;

    final baseRes = await _run(['merge-base', into, branch]);
    if (!baseRes.ok || baseRes.out.isEmpty) return null;
    final base = baseRes.out;
    if (base == tip) return null; // already an ancestor of `into`

    // The landing commit's tree comes back with it, which saves resolving it
    // separately.
    final pathRes = await _run([
      'log',
      '--reverse',
      '--ancestry-path',
      '--format=%H %T',
      '$base..$into',
    ]);
    if (!pathRes.ok) return null;
    final landing = const LineSplitter()
        .convert(pathRes.stdout)
        .firstWhere((l) => l.isNotEmpty, orElse: () => '')
        .split(' ');
    if (landing.length != 2 || landing[1] != tree) return null;

    return SquashLink(fromSha: tip, toSha: landing[0]);
  }

  static int _trackNum(String track, String key) {
    final m = RegExp('$key (\\d+)').firstMatch(track);
    return m == null ? 0 : int.parse(m.group(1)!);
  }

  static List<GitRef> _parseRefs(String d) {
    final out = <GitRef>[];
    if (d.trim().isEmpty) return out;
    for (var tok in d.split(',')) {
      tok = tok.trim();
      if (tok.isEmpty) continue;
      if (tok.startsWith('tag: ')) {
        out.add(
          GitRef(kind: RefKind.tag, name: _strip(tok.substring(5).trim())),
        );
        continue;
      }
      if (tok == 'HEAD') {
        out.add(const GitRef(kind: RefKind.head, name: 'HEAD'));
        continue;
      }
      if (tok.startsWith('HEAD -> ')) {
        out.add(const GitRef(kind: RefKind.head, name: 'HEAD'));
        tok = tok.substring(8).trim();
      }
      if (tok.startsWith('refs/heads/')) {
        out.add(GitRef(kind: RefKind.local, name: tok.substring(11)));
      } else if (tok.startsWith('refs/remotes/')) {
        final name = tok.substring(13);
        // Skip the `origin/HEAD` symref — it's noise, not a real branch.
        if (!name.endsWith('/HEAD')) {
          out.add(GitRef(kind: RefKind.remote, name: name));
        }
      } else if (tok.startsWith('refs/tags/')) {
        out.add(GitRef(kind: RefKind.tag, name: tok.substring(10)));
      } else {
        out.add(GitRef(kind: RefKind.local, name: tok));
      }
    }
    return out;
  }

  static String _strip(String ref) =>
      ref.startsWith('refs/tags/') ? ref.substring(10) : ref;

  static GitChange _code(String c) => switch (c) {
    '.' || ' ' => GitChange.none,
    'M' || 'T' => GitChange.modified,
    'A' => GitChange.added,
    'D' => GitChange.deleted,
    'R' => GitChange.renamed,
    'C' => GitChange.copied,
    'U' => GitChange.conflicted,
    '?' => GitChange.untracked,
    _ => GitChange.modified,
  };
}
