import '../git/conflict.dart';
import 'ollama.dart';

/// Everything one conflict is merged from.
class ConflictPromptInput {
  final String path;
  final List<String> ours;
  final List<String> theirs;

  /// The common ancestor's lines; null when they could not be worked out.
  final List<String>? base;

  /// Unconflicted lines just above and below, so the merge fits its place.
  final List<String> before;
  final List<String> after;

  /// What each side is called in the merge tool: a branch, a commit.
  final String oursLabel;
  final String theirsLabel;

  /// The subject of the commit each side comes from; empty when unknown.
  final String oursIntent;
  final String theirsIntent;

  const ConflictPromptInput({
    required this.path,
    required this.ours,
    required this.theirs,
    this.base,
    this.before = const [],
    this.after = const [],
    required this.oursLabel,
    required this.theirsLabel,
    this.oursIntent = '',
    this.theirsIntent = '',
  });
}

const _rules = '''
You resolve git merge conflicts.
You get the common base version, our version and their version of one conflicting region, with the code around it.
Combine both changes so that neither side's intent is lost. When they truly cannot both be kept, prefer the version that keeps the code correct.
Reply with only the merged lines that replace the conflicting region: no explanation, no code fences, no conflict markers, and none of the surrounding lines.
Keep the file's indentation and style exactly.''';

const _shape =
    'Reply with only the merged lines that replace the conflicting region; '
    'do not repeat the code above or below it.';

String _block(List<String>? lines) {
  if (lines == null) return '(not available)';
  if (lines.isEmpty) return '(empty)';
  return lines.join('\n');
}

/// The conversation that asks for one conflict to be merged.
List<OllamaChatMessage> conflictPrompt(ConflictPromptInput input) {
  String side(String label, String intent) =>
      intent.isEmpty ? label : '$label — "$intent"';
  final user = StringBuffer()
    ..writeln('File: ${input.path}')
    ..writeln()
    ..writeln('--- code above the conflict ---')
    ..writeln(_block(input.before))
    ..writeln()
    ..writeln('--- base (common ancestor) ---')
    ..writeln(_block(input.base))
    ..writeln()
    ..writeln('--- ours: ${side(input.oursLabel, input.oursIntent)} ---')
    ..writeln(_block(input.ours))
    ..writeln()
    ..writeln('--- theirs: ${side(input.theirsLabel, input.theirsIntent)} ---')
    ..writeln(_block(input.theirs))
    ..writeln()
    ..writeln('--- code below the conflict ---')
    ..writeln(_block(input.after))
    ..writeln()
    ..write(_shape);
  return [
    const OllamaChatMessage('system', _rules),
    OllamaChatMessage('user', user.toString()),
  ];
}

final _think = RegExp(r'<think>[\s\S]*?</think>', caseSensitive: false);
final _fence = RegExp(r'^\s*```[\w+-]*\s*$');
final _marker = RegExp(r'^(?:<{7}|={7}|>{7}|\|{7})');

/// The merged lines in a model's [raw] answer, indentation kept; null when
/// there are none, or when the answer still holds conflict markers — that is
/// not a merge.
List<String>? cleanMergedLines(String raw) {
  final lines = raw
      .replaceAll(_think, '')
      .split('\n')
      .map((l) => l.trimRight())
      .where((l) => !_fence.hasMatch(l))
      .toList();
  while (lines.isNotEmpty && lines.first.trim().isEmpty) {
    lines.removeAt(0);
  }
  while (lines.isNotEmpty && lines.last.trim().isEmpty) {
    lines.removeLast();
  }
  if (lines.isEmpty) return null;
  if (lines.any(_marker.hasMatch)) return null;
  return lines;
}

/// [merged] without lines the model copied from around the conflict: a
/// leading run equal to the end of [before], a trailing run equal to the
/// start of [after]. Left in would put them in the file twice. A run that
/// one of the sides itself starts or ends with is real, and kept.
List<String> trimEchoedContext(
  List<String> merged, {
  required List<String> before,
  required List<String> after,
  required List<String> ours,
  required List<String> theirs,
}) {
  bool same(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].trimRight() != b[i].trimRight()) return false;
    }
    return true;
  }

  bool sideEnds(List<String> run) => [ours, theirs].any(
    (s) =>
        s.length >= run.length && same(s.sublist(s.length - run.length), run),
  );
  bool sideStarts(List<String> run) => [
    ours,
    theirs,
  ].any((s) => s.length >= run.length && same(s.sublist(0, run.length), run));

  var lines = merged;
  for (var n = after.length; n > 0; n--) {
    if (n >= lines.length) continue;
    final tail = lines.sublist(lines.length - n);
    if (same(tail, after.sublist(0, n)) && !sideEnds(tail)) {
      lines = lines.sublist(0, lines.length - n);
      break;
    }
  }
  for (var n = before.length; n > 0; n--) {
    if (n >= lines.length) continue;
    final head = lines.sublist(0, n);
    if (same(head, before.sublist(before.length - n)) && !sideStarts(head)) {
      lines = lines.sublist(n);
      break;
    }
  }
  return lines;
}

/// The merge of a conflict whose sides each changed different lines of the
/// [base], line for line; null when it is not that simple — no base, a
/// different number of lines anywhere, or a line both sides changed in
/// different ways. git marks such a region as conflicting only because the
/// changes sit next to each other, and the answer needs no guessing.
List<String>? lineByLineMerge({
  required List<String>? base,
  required List<String> ours,
  required List<String> theirs,
}) {
  if (base == null) return null;
  final n = base.length;
  if (ours.length != n || theirs.length != n) return null;
  final out = <String>[];
  for (var i = 0; i < n; i++) {
    final o = ours[i], t = theirs[i], b = base[i];
    if (o == t || t == b) {
      out.add(o);
    } else if (o == b) {
      out.add(t);
    } else {
      return null;
    }
  }
  return out;
}

/// The base of each conflict in [diff3] — the same merge redone with diff3
/// markers — in order. When its conflicts do not match the [expected] count
/// of the file on screen, they cannot be matched up and none is given.
List<List<String>?> diff3Bases(String diff3, int expected) {
  final hunks = parseConflicts(diff3).whereType<ConflictHunk>().toList();
  if (hunks.length != expected) return List.filled(expected, null);
  return [for (final h in hunks) h.base];
}

/// Up to [lines] unconflicted lines right above and right below the part at
/// [index].
({List<String> before, List<String> after}) conflictContext(
  List<ConflictPart> parts,
  int index, {
  int lines = 20,
}) {
  final prev = index > 0 ? parts[index - 1] : null;
  final next = index + 1 < parts.length ? parts[index + 1] : null;
  final above = prev is ContextBlock ? prev.lines : const <String>[];
  final below = next is ContextBlock ? next.lines : const <String>[];
  return (
    before: above.length > lines ? above.sublist(above.length - lines) : above,
    after: below.length > lines ? below.sublist(0, lines) : below,
  );
}
