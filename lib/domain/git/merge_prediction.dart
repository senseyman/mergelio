/// What merging one commit into another would come to, worked out by
/// `git merge-tree` without touching the working tree or the index.
class MergePrediction {
  /// The paths the merge would leave conflicted; empty for a clean merge.
  final List<String> conflicts;

  const MergePrediction({required this.conflicts});

  bool get clean => conflicts.isEmpty;

  @override
  bool operator ==(Object other) =>
      other is MergePrediction &&
      other.conflicts.length == conflicts.length &&
      Iterable.generate(conflicts.length)
          .every((i) => other.conflicts[i] == conflicts[i]);

  @override
  int get hashCode => Object.hashAll(conflicts);

  @override
  String toString() => 'MergePrediction($conflicts)';
}

/// The results of `git merge-tree --stdin --name-only --no-messages -z`, one
/// per input line, in order.
///
/// Each result is `<clean>\0<tree>\0` — clean is 1 for a clean merge, 0 for
/// one with conflicts — then each conflicted path NUL-terminated, then an
/// empty field. A result the output stops partway through is left out, so a
/// run cut short by a failing line yields exactly the lines before it.
List<MergePrediction> parseMergePredictions(String out) {
  final fields = out.split('\x00');
  final results = <MergePrediction>[];
  var i = 0;
  while (i + 1 < fields.length) {
    if (fields[i] != '0' && fields[i] != '1') break;
    var j = i + 2;
    while (j < fields.length && fields[j].isNotEmpty) {
      j++;
    }
    // Output ends in a NUL, so the last field is always empty: an empty
    // field only ends a result when something follows it.
    if (j >= fields.length - 1) break;
    results.add(
      MergePrediction(conflicts: List.unmodifiable(fields.sublist(i + 2, j))),
    );
    i = j + 1;
  }
  return results;
}

/// Whether a plain `git pull` of a branch rebases rather than merges, from
/// `branch.<name>.rebase` ([branch]) and `pull.rebase` ([pull]) as
/// `git config --get` prints them; null for one that is unset. The branch's
/// own setting wins. Every value but git's false spellings rebases —
/// `true`, `merges`, `interactive` and their short forms — and so does a key
/// with no value, which git reads as true.
bool pullConfigRebases({String? branch, String? pull}) {
  final v = (branch ?? pull)?.trim().toLowerCase();
  if (v == null) return false;
  return !const {'false', 'no', 'off', '0'}.contains(v);
}
