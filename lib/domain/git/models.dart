import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';

/// Kind of ref pointing at a commit. `head` is the symbolic HEAD; `local` and
/// `remote` are branches; `tag` is a tag.
enum RefKind { head, local, remote, tag }

/// A ref label shown on a commit (branch/tag/HEAD chip).
@freezed
abstract class GitRef with _$GitRef {
  const factory GitRef({required RefKind kind, required String name}) = _GitRef;
}

/// A single change on one side (staged index or working tree) of a file.
/// `none` means unchanged on that side. Mirrors git's porcelain XY codes.
enum GitChange {
  none,
  modified,
  added,
  deleted,
  renamed,
  copied,
  untracked,
  conflicted,
}

/// A commit as read from `git log`. Layout fields ([lane], [ci], [through],
/// [mergeFrom], [branchStart]) are zero/empty until [assignLanes] fills them;
/// the render stage consumes them. [merge] is derived from [parents].
@freezed
abstract class Commit with _$Commit {
  const Commit._();
  const factory Commit({
    required String sha,
    required String message,
    // Commit body (everything after the subject line); empty when the commit
    // has no description. Trailing whitespace is trimmed. Also empty for
    // every commit of the graph's history walk, which reads subjects only:
    // descriptions are most of what a walk would otherwise transfer and parse.
    // Read one with [GitReader.commitBody] where it is shown.
    @Default('') String body,
    required String author,
    required String authorEmail,
    required DateTime date,
    // UTC offset the author's machine was on when the commit was made. [date]
    // is the bare instant; this is what turns it back into the wall clock the
    // author saw. Null when the offset is unknown.
    Duration? dateOffset,
    @Default([]) List<String> parents,
    @Default([]) List<GitRef> refs,
    // Whether [body] names a co-author; false wherever [body] was not read.
    @Default(false) bool coauthor,
    // Deterministic author avatar colour (ARGB), derived from the email.
    @Default(0) int avatarValue,
    // Graph layout — populated by the lane algorithm, not by the reader.
    @Default(0) int lane,
    @Default(0) int ci,
    @Default([]) List<int> through,
    int? mergeFrom,
    @Default(false) bool branchStart,
    // Lane this commit's branch merges down into (set only when branchStart).
    int? branchInto,
    // True when no child commit points here — the head of its strand, so the
    // rail draws nothing above the node.
    @Default(false) bool tip,
  }) = _Commit;

  bool get merge => parents.length > 1;
  String get shortSha => sha.length > 7 ? sha.substring(0, 7) : sha;
}

/// A local branch with tracking info. [ahead]/[behind] are relative to its
/// upstream (0 when there is none). [ci] is its graph colour index.
@freezed
abstract class Branch with _$Branch {
  const factory Branch({
    required String name,
    @Default(false) bool current,
    @Default(0) int ahead,
    @Default(0) int behind,
    @Default(0) int ci,
    // Sha the branch ref points at (its tip commit).
    @Default('') String tip,
    // Short upstream ref name (e.g. `origin/main`), empty when untracked.
    @Default('') String upstream,
  }) = _Branch;
}

/// A remote-tracking branch, e.g. `origin/main`. [hasLocal] is true when a
/// local branch of the same short name already exists.
@freezed
abstract class RemoteBranch with _$RemoteBranch {
  const RemoteBranch._();
  const factory RemoteBranch({
    required String remote,
    required String branch,
    @Default(false) bool hasLocal,
    // Sha the remote-tracking ref points at.
    @Default('') String tip,
  }) = _RemoteBranch;

  String get name => '$remote/$branch';
}

/// A stash entry, e.g. `stash@{0}` with its message.
@freezed
abstract class Stash with _$Stash {
  const factory Stash({
    required String ref,
    required String sha,
    required String message,
  }) = _Stash;
}

/// State of a submodule relative to the commit its superproject records.
enum SubmoduleStatus { notInitialized, upToDate, newCommits, conflict }

/// Maps a `git submodule status` line-prefix char to [SubmoduleStatus]:
/// `-` not initialized, `+` a different commit is checked out, `U` merge
/// conflicts, anything else (a space) up to date.
SubmoduleStatus submoduleStatusFromChar(String c) => switch (c) {
  '-' => SubmoduleStatus.notInitialized,
  '+' => SubmoduleStatus.newCommits,
  'U' => SubmoduleStatus.conflict,
  _ => SubmoduleStatus.upToDate,
};

/// A git submodule: its [name]/[path] and [url] from `.gitmodules`, the [sha]
/// currently checked out, an optional tracked [branch], and its [status].
@freezed
abstract class Submodule with _$Submodule {
  const factory Submodule({
    required String name,
    required String path,
    required String url,
    required String sha,
    String? branch,
    @Default(SubmoduleStatus.upToDate) SubmoduleStatus status,
  }) = _Submodule;
}

/// Which sides of an unmerged path still have content, read from the XY code
/// of a `status --porcelain=v2` `u` record. A side that deleted the path has
/// no content to keep, so the kind decides which resolutions a conflict can
/// offer at all.
enum ConflictKind {
  bothModified(hasOurs: true, hasTheirs: true), // UU
  bothAdded(hasOurs: true, hasTheirs: true), // AA
  bothDeleted(hasOurs: false, hasTheirs: false), // DD
  addedByUs(hasOurs: true, hasTheirs: false), // AU
  addedByThem(hasOurs: false, hasTheirs: true), // UA
  deletedByUs(hasOurs: false, hasTheirs: true), // DU
  deletedByThem(hasOurs: true, hasTheirs: false); // UD

  const ConflictKind({required this.hasOurs, required this.hasTheirs});

  /// Whether our side of the merge still has content for the path.
  final bool hasOurs;

  /// Whether the incoming side still has content for the path.
  final bool hasTheirs;
}

/// Maps the two-letter XY code of an unmerged status entry to [ConflictKind].
/// An unrecognised code is treated as an ordinary two-sided conflict — the
/// widest set of choices, and the only safe guess.
ConflictKind conflictKindFromXy(String xy) => switch (xy) {
  'AA' => ConflictKind.bothAdded,
  'DD' => ConflictKind.bothDeleted,
  'AU' => ConflictKind.addedByUs,
  'UA' => ConflictKind.addedByThem,
  'DU' => ConflictKind.deletedByUs,
  'UD' => ConflictKind.deletedByThem,
  _ => ConflictKind.bothModified,
};

/// A working-tree file with its staged ([index]) and unstaged ([worktree])
/// change state. A file changed on both sides is "partial" and shows in both
/// STAGED and UNSTAGED lists. [origPath] is set for renames/copies.
@freezed
abstract class WorkingFile with _$WorkingFile {
  const WorkingFile._();
  const factory WorkingFile({
    required String path,
    @Default(GitChange.none) GitChange index,
    @Default(GitChange.none) GitChange worktree,
    String? origPath,
    // Set only on unmerged paths: which sides of the conflict still exist.
    ConflictKind? conflict,
    // A gitlink rather than a file: its content lives in another repository.
    @Default(false) bool submodule,
  }) = _WorkingFile;

  bool get isStaged => index != GitChange.none;
  bool get isUnstaged => worktree != GitChange.none;
  bool get isPartial => isStaged && isUnstaged;
  bool get isUntracked => worktree == GitChange.untracked;
  bool get isConflicted =>
      index == GitChange.conflicted || worktree == GitChange.conflicted;
}

/// A file touched by a commit, as shown in the commit details panel.
/// [origPath] is set for renames/copies.
@freezed
abstract class CommitFileChange with _$CommitFileChange {
  const factory CommitFileChange({
    required String path,
    required GitChange change,
    String? origPath,
  }) = _CommitFileChange;
}

/// A squash-merge link: the branch tip [fromSha] was squashed onto the mainline
/// at [toSha]. There is no git parent edge for this — it is inferred from tree
/// equality — so the graph draws it as a dashed connector.
@freezed
abstract class SquashLink with _$SquashLink {
  const factory SquashLink({required String fromSha, required String toSha}) =
      _SquashLink;
}

/// Whether a commit description credits a co-author with a
/// `Co-authored-by:` trailer, in any letter case.
bool mentionsCoauthor(String body) =>
    body.toLowerCase().contains('co-authored-by:');
