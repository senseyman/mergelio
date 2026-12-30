/// The repo-relative path a filesystem event touched, or null when the event
/// says nothing about the project tree — a path outside the repository, the
/// repository directory itself, or git's own machinery under `.git`.
///
/// Pure so the navigator's refresh scope can be reasoned about without a
/// filesystem.
String? relPathOf(String repoPath, String eventPath) {
  final repo = _normalize(repoPath);
  final event = _normalize(eventPath);
  // A sibling repository can share the whole prefix (`/r` and `/r2`), so the
  // separator has to be part of the test.
  if (!event.startsWith('$repo/')) return null;
  final rel = event.substring(repo.length + 1);
  if (rel.isEmpty) return null;
  if (rel == '.git' || rel.startsWith('.git/')) return null;
  return rel;
}

/// The repo-relative directory holding what an event touched: given an event
/// path, exactly one directory needs re-listing.
String? changedDirOf(String repoPath, String eventPath) {
  final rel = relPathOf(repoPath, eventPath);
  if (rel == null) return null;
  final cut = rel.lastIndexOf('/');
  return cut < 0 ? '' : rel.substring(0, cut);
}

/// Both separators, no trailing one — Windows reports the paths it was given,
/// which may mix the two.
String _normalize(String path) {
  final unix = path.replaceAll(r'\', '/');
  return unix.endsWith('/') ? unix.substring(0, unix.length - 1) : unix;
}

/// How much of a repository a change on disk can have touched, and so how
/// much of it a refresh has to read again.
enum RefreshScope {
  /// Files in the working tree or the index: only `git status` can differ.
  workingTree,

  /// Refs, HEAD, config, an operation in progress — anything else.
  full;

  /// The scope covering both this change and [other], for a burst of them.
  RefreshScope widen(RefreshScope other) =>
      this == full || other == full ? full : workingTree;
}

/// The [RefreshScope] of a filesystem event at [eventPath] in the repository
/// at [repoPath].
///
/// Only what plainly cannot move a ref counts as the working tree: a file in
/// it, or `.git/index`. Everything under `.git` besides the index, the `.git`
/// file of a linked worktree, `.gitmodules` (it decides the submodule list),
/// a nested repository's own `.git`, and anything outside the working tree —
/// a linked worktree's git dir — widens to [RefreshScope.full]. Erring wide
/// costs a slower refresh; erring narrow would leave a stale branch list, so
/// the git names are matched in any letter case, as Windows and macOS file
/// systems match them.
RefreshScope refreshScopeOf(String repoPath, String eventPath) {
  final repo = _normalize(repoPath);
  final event = _normalize(eventPath);
  if (!event.startsWith('$repo/')) return RefreshScope.full;
  final rel = event.substring(repo.length + 1).toLowerCase();
  if (rel == '.git/index') return RefreshScope.workingTree;
  if (rel.isEmpty ||
      rel == '.git' ||
      rel.startsWith('.git/') ||
      rel == '.gitmodules' ||
      // A nested repository's own git dir or pointer file: a submodule cloned
      // in place records its commits there, which moves the submodule list.
      rel.endsWith('/.git') ||
      rel.contains('/.git/')) {
    return RefreshScope.full;
  }
  return RefreshScope.workingTree;
}
