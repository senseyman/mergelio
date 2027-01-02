import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/concurrency.dart';
import '../core/logging.dart';
import '../domain/project_watch.dart';
import 'diff_document.dart';
import 'open_files.dart';
import 'project_files.dart';
import 'repo_actions.dart';
import 'repo_data.dart';
import 'window_focus.dart';
import 'workspace.dart';
import 'worktrees.dart';

/// Watches the active repository's directory and refreshes its data when
/// anything changes on disk — commits, checkouts, staging or file edits made
/// outside the app (another terminal, editor, or CLI). Without this the view
/// only updated after operations the app itself performed.
///
/// The recursive watch covers both `.git` (git-state changes) and the working
/// tree (status changes); events are debounced so a burst (a checkout, a
/// fetch) triggers a single refresh once it settles. Best-effort: platforms or
/// repos where a recursive watch can't be established simply don't auto-refresh
/// (the app still works, and the app's own operations still refresh).
///
/// Only the active repository is watched, so it is also re-read whenever it
/// becomes active again, when the app window regains focus, and on demand
/// ([refresh], [refreshNow]) — the shortcut, the palette and the Changes
/// panel's button.
///
/// Even the active repository stops being watched once nobody can see it for
/// [watchPauseAfterProvider]: the dashboard covers it, or the window is
/// minimised or hidden. Every burst of file events would otherwise cost a
/// refresh nobody looks at. It is watched again, and read once, as soon as it
/// shows. A window merely in the background is still on screen, beside the
/// editor or terminal making the changes, so it keeps updating.
class RepoWatcher {
  final Ref _ref;
  StreamSubscription<FileSystemEvent>? _sub;
  StreamSubscription<FileSystemEvent>? _gitDirSub;
  RefreshCoalescer? _coalescer;
  String? _path;
  String? _trigger;

  /// Runs while the repository is out of sight and drops the watch when it
  /// fires; null while it is in sight or the watch is already dropped.
  Timer? _pauseTimer;

  /// The watch was dropped for being out of sight, so the repository has to
  /// be read when it shows again.
  bool _paused = false;

  /// How much of the repository the events since the last refresh can have
  /// touched ([refreshScopeOf]); null when none have arrived.
  RefreshScope? _scope;

  /// Repo-relative directories touched since the last refresh. Only these are
  /// re-listed, so a save in one folder leaves the rest of an expanded tree
  /// alone.
  final _dirtyDirs = <String>{};

  RepoWatcher(this._ref) {
    // The first call is the one registering makes, for the tab shown at
    // startup. Told apart by being first rather than by a null `previous`:
    // closing the active tab passes through no tab at all before the next
    // one is picked, and that next one needs its refresh.
    var first = true;
    _ref.listen(workspaceProvider.select((w) => w.activeTab?.path), (_, path) {
      _rewatch(path);
      final startup = first;
      first = false;
      // Only the active tab is watched, so a repository coming back from the
      // background has missed everything done to it meanwhile. One shown for
      // the first time — at startup or newly opened — is being read already.
      // Out of sight with the watch dropped, the read waits for the
      // repository to show, as the watch itself does.
      if (!startup &&
          path != null &&
          !_paused &&
          _ref.exists(repoDataProvider(path))) {
        refresh(path);
      }
    }, fireImmediately: true);
    // Back from another app, which may well have been changing the files.
    _ref.listen(windowFocusedProvider, (_, focused) {
      if (focused) refreshNow();
    });
    // After the tab listener: opening a repository under the dashboard both
    // changes the path and lifts the cover, and the new path has to be in
    // place before the cover lifting resumes anything.
    _ref.listen(
      workspaceProvider.select((w) => w.shownTab == null),
      (_, _) => _onSightChanged(),
    );
    _ref.listen(windowHiddenProvider, (_, _) => _onSightChanged());
    _ref.onDispose(() {
      _pauseTimer?.cancel();
      _cancel();
    });
  }

  bool get _outOfSight =>
      _ref.read(workspaceProvider).shownTab == null ||
      _ref.read(windowHiddenProvider);

  /// Whether the disk watch is currently running.
  @visibleForTesting
  bool get watching => _sub != null;

  void _onSightChanged() {
    if (_outOfSight) {
      if (_pauseTimer == null) _armPause();
      return;
    }
    _pauseTimer?.cancel();
    _pauseTimer = null;
    final path = _path;
    if (!_paused || path == null) return;
    appLog.info('watch of $path resumed', scope: 'watch');
    _rewatch(path);
    refresh(path);
  }

  void _armPause() {
    _pauseTimer?.cancel();
    _pauseTimer = null;
    if (_path == null || _paused || !_outOfSight) return;
    _pauseTimer = Timer(_ref.read(watchPauseAfterProvider), _pause);
  }

  void _pause() {
    _pauseTimer = null;
    if (_path == null) return;
    appLog.info('watch of $_path paused while out of sight', scope: 'watch');
    // A refresh still pending is dropped with the watch: showing the
    // repository again reads it in full anyway.
    _cancel();
    _paused = true;
  }

  void _rewatch(String? path) {
    _cancel();
    _path = path;
    // Closing the active tab passes through no tab before the next is
    // picked; the pause state and its clock carry over to that next one.
    if (path == null) return;
    // Another tab picked while nobody can see: a dropped watch stays dropped
    // until the repository shows, and one still counting down keeps its
    // clock, so switching tabs cannot keep the pause from ever landing.
    if (_outOfSight) {
      if (_paused) return;
      if (_pauseTimer == null) _armPause();
    } else {
      _paused = false;
      _armPause();
    }
    final dir = Directory(path);
    if (!dir.existsSync()) return;
    try {
      _sub = dir
          .watch(recursive: true)
          .listen(
            (e) => _handleEvent(path, e),
            // Watch limits / transient FS errors must not crash the app.
            onError: (Object e) =>
                appLog.warn('repo watch error: $e', scope: 'watch'),
          );
    } on Object catch (e) {
      // No recursive watch on this platform / resource limit hit.
      appLog.warn('repo watch unavailable: $e', scope: 'watch');
    }

    // A linked worktree's refs live in the main repository, outside the tree
    // watched above; without this a CLI branch switch never reaches the UI.
    final gitDir = resolveGitDir(path);
    if (gitDir != null && !gitDir.startsWith('$path/')) {
      try {
        _gitDirSub = Directory(gitDir)
            .watch(recursive: true)
            .listen(
              (e) => _handleEvent(path, e),
              // Tagged apart from the working-tree watch above: this one alone
              // can fail (a gitdir on a network mount, a platform that refuses
              // a second recursive watch) while the primary watch is healthy,
              // and the symptom — a linked worktree that misses CLI branch
              // switches but sees file edits — is otherwise hard to place.
              onError: (Object e) =>
                  appLog.warn('gitdir watch error: $e', scope: 'watch'),
            );
      } on Object catch (e) {
        appLog.warn('gitdir watch unavailable: $e', scope: 'watch');
      }
    }
  }

  void _handleEvent(String path, FileSystemEvent e) {
    if (isNoise(e.path)) return;
    _followOpenEditors(path, e);
    _schedule(path, e.path);
  }

  // High-churn paths that never affect what the UI shows — a refresh here would
  // just re-read the whole repo for nothing. Lock files under `.git` and
  // FETCH_HEAD are transients of every git command (including this app's own
  // reads and the auto-fetch): any real state change also touches the file the
  // lock protects, so ignoring them loses nothing and breaks the loop where
  // our own refresh re-triggers the watcher.
  static final _noise = RegExp(
    r'(^|/)(\.git/objects|\.git/lfs|node_modules|build|\.dart_tool|\.gradle|target|dist|\.next)(/|$)'
    r'|(^|/)\.git/(.+\.lock|FETCH_HEAD)$',
  );

  @visibleForTesting
  static bool isNoise(String path) => _noise.hasMatch(path);

  /// 500ms trailing: coalesces editor save-storms and long git operations into
  /// a single refresh once things settle. A refresh is also held back while the
  /// previous read is still running, so a repository that takes longer to read
  /// than the burst takes to arrive cannot accumulate overlapping reads.
  RefreshCoalescer _coalescerFor(String path) => RefreshCoalescer(
    settle: const Duration(milliseconds: 500),
    busy: () => _ref.read(repoDataProvider(path)).isLoading,
    onRefresh: () {
      if (_path != path) return;
      // Names the file that caused the refresh: a repository that reloads in a
      // loop is diagnosed from these lines.
      final scope = _scope ?? RefreshScope.full;
      _scope = null;
      appLog.info(
        'refresh of $path (${scope.name}) triggered by $_trigger',
        scope: 'watch',
      );
      reloadRepoData(_ref.invalidate, path, scope);
      reloadOpenWorkingTreeDiff(_ref, path);
      // The family, not this path's entry: a worktree added or removed from a
      // terminal changes the list every open tab shows, and a sibling tab that
      // kept its cached copy would go on showing an entry that is gone. Files
      // in the working tree cannot change it.
      if (scope == RefreshScope.full) _ref.invalidate(worktreesProvider);
      _refreshDirtyDirs(path);
    },
  );

  /// Drops the cached listing, ignore state and tracked set for what changed.
  /// Files mode reads these lazily, so an unopened directory pays nothing.
  void _refreshDirtyDirs(String path) {
    if (_dirtyDirs.isEmpty) return;
    for (final dir in _dirtyDirs) {
      final key = DirKey(path, dir);
      _ref.invalidate(dirListingProvider(key));
      _ref.invalidate(ignoredInDirProvider(key));
    }
    _dirtyDirs.clear();
    // A new or removed file changes what git tracks, and that set is per
    // repository rather than per directory.
    _ref.invalidate(trackedPathsProvider(path));
  }

  /// Keeps open editors pointing at the right file when something moves or
  /// removes it from underneath them. Paths nothing has open are ignored by
  /// the notifier, so this costs a lookup and nothing more.
  void _followOpenEditors(String repoPath, FileSystemEvent e) {
    final rel = relPathOf(repoPath, e.path);
    if (rel == null) return;
    final files = _ref.read(openFilesProvider(repoPath).notifier);
    if (e is FileSystemMoveEvent) {
      final to = e.destination == null
          ? null
          : relPathOf(repoPath, e.destination!);
      // A move out of the repository is a disappearance as far as the tab is
      // concerned.
      to == null ? files.markGone(rel) : files.rename(rel, to);
      return;
    }
    e.type == FileSystemEvent.delete
        ? files.markGone(rel)
        : files.markPresent(rel);
  }

  void _schedule(String path, String trigger) {
    _trigger = trigger;
    // Where the watch cannot see inside `.git`, a working-tree event may be
    // all that reaches us of a commit or a checkout, so it reads everything.
    final scope = _ref.read(watchSeesGitDirProvider)
        ? refreshScopeOf(path, trigger)
        : RefreshScope.full;
    _scope = _scope?.widen(scope) ?? scope;
    final dir = changedDirOf(path, trigger);
    if (dir != null) _dirtyDirs.add(dir);
    _coalescer ??= _coalescerFor(path);
    _coalescer!.schedule();
  }

  void _cancel() {
    _sub?.cancel();
    _sub = null;
    _gitDirSub?.cancel();
    _gitDirSub = null;
    _coalescer?.cancel();
    _coalescer = null;
    _scope = null;
    // Directories belong to the repository being left behind.
    _dirtyDirs.clear();
  }

  /// Re-reads the active repository.
  void refreshNow() {
    final path = _path;
    if (path != null) refresh(path);
  }

  /// Re-reads [path] — on returning to it, or when asked to. Goes through the
  /// repository's own coalesced reload rather than straight to the provider,
  /// so it waits for an operation that is still running git and folds into a
  /// reload already on its way.
  void refresh(String path) {
    _ref.read(repoActionsProvider(path)).refresh();
    _ref.invalidate(worktreesProvider);
  }
}

/// Whether the recursive watch reports changes inside `.git` and the working
/// tree's subdirectories, which a refresh scoped to the working tree relies on
/// to notice a ref moving.
///
/// Not on Linux: there `Directory.watch(recursive: true)` delivers events for
/// the watched directory's own entries only. A commit made in a terminal then
/// reaches the app as nothing but a file it added, if that, so every event
/// there refreshes in full, as before scoping.
final watchSeesGitDirProvider = Provider<bool>((ref) => !Platform.isLinux);

/// How long the active repository may stay out of sight before its disk watch
/// is dropped. Long enough that a look at the dashboard, or a window
/// minimised for a moment, does not tear the watch down and rebuild it.
final watchPauseAfterProvider = Provider<Duration>(
  (ref) => const Duration(minutes: 2),
);

/// Kept alive by the app shell for the app's lifetime.
final repoWatcherProvider = Provider<RepoWatcher>(RepoWatcher.new);
