/// How a single conflict hunk is resolved.
enum Resolution { ours, theirs, both, custom }

/// How a conflict with nothing to pick line by line is resolved: keep our
/// side, keep the incoming side, or drop the path entirely.
enum FileResolution { ours, theirs, delete }

/// How much of a file decides whether it is binary, matching git's own rule.
const binarySniffBytes = 8000;

/// Bytes git could not merge as text: a NUL byte in the first
/// [binarySniffBytes] means binary.
bool isBinaryContent(List<int> bytes) {
  final end = bytes.length < binarySniffBytes ? bytes.length : binarySniffBytes;
  for (var i = 0; i < end; i++) {
    if (bytes[i] == 0) return true;
  }
  return false;
}

/// A parsed piece of a conflicted file: either unchanged [ContextBlock] lines
/// or a [ConflictHunk] with the two sides.
sealed class ConflictPart {
  const ConflictPart();
}

class ContextBlock extends ConflictPart {
  final List<String> lines;
  ContextBlock(this.lines);
}

class ConflictHunk extends ConflictPart {
  final List<String> ours;
  final List<String> theirs;

  /// The common ancestor's lines, when the markers carry them (diff3 style);
  /// null otherwise.
  final List<String>? base;

  /// 1-based line of the `<<<<<<<` marker in the original file — shown as the
  /// hunk's `@@ line N @@` header.
  final int line;
  ConflictHunk({
    required this.ours,
    required this.theirs,
    this.base,
    this.line = 0,
  });
}

final _start = RegExp(r'^<{7}');
final _base = RegExp(r'^\|{7}'); // diff3 "||||||| base" marker
final _sep = RegExp(r'^={7}');
final _end = RegExp(r'^>{7}');

bool hasConflictMarkers(String content) =>
    content.split('\n').any((l) => _start.hasMatch(l));

/// Splits a conflicted file's [content] into ordered context blocks and
/// conflict hunks. Trailing newline handling: a final empty line from the split
/// is dropped so re-emitting round-trips.
List<ConflictPart> parseConflicts(String content) {
  final lines = content.split('\n');
  if (lines.isNotEmpty && lines.last.isEmpty) lines.removeLast();

  final parts = <ConflictPart>[];
  var context = <String>[];
  void flushContext() {
    if (context.isNotEmpty) {
      parts.add(ContextBlock(context));
      context = [];
    }
  }

  var i = 0;
  while (i < lines.length) {
    if (_start.hasMatch(lines[i])) {
      flushContext();
      final markerLine = i + 1; // 1-based position of <<<<<<<
      final ours = <String>[], theirs = <String>[];
      i++;
      // "ours" ends at ======= (merge style) or ||||||| (diff3 style).
      while (i < lines.length &&
          !_sep.hasMatch(lines[i]) &&
          !_base.hasMatch(lines[i])) {
        ours.add(lines[i++]);
      }
      // The diff3 base section, if present, up to =======.
      List<String>? base;
      if (i < lines.length && _base.hasMatch(lines[i])) {
        base = [];
        i++;
        while (i < lines.length && !_sep.hasMatch(lines[i])) {
          base.add(lines[i++]);
        }
      }
      i++; // skip =======
      while (i < lines.length && !_end.hasMatch(lines[i])) {
        theirs.add(lines[i++]);
      }
      i++; // skip >>>>>>>
      parts.add(
        ConflictHunk(ours: ours, theirs: theirs, base: base, line: markerLine),
      );
    } else {
      context.add(lines[i++]);
    }
  }
  flushContext();
  return parts;
}

/// Renders [parts] to a file body. Each hunk index in [resolutions] is applied;
/// a hunk with no resolution re-emits its conflict markers (still unresolved).
/// [custom] supplies the replacement lines for [Resolution.custom] hunks.
String resolveConflicts(
  List<ConflictPart> parts,
  Map<int, Resolution> resolutions, {
  Map<int, List<String>> custom = const {},
}) {
  final out = <String>[];
  for (var i = 0; i < parts.length; i++) {
    final part = parts[i];
    if (part is ContextBlock) {
      out.addAll(part.lines);
    } else if (part is ConflictHunk) {
      switch (resolutions[i]) {
        case Resolution.ours:
          out.addAll(part.ours);
        case Resolution.theirs:
          out.addAll(part.theirs);
        case Resolution.both:
          out
            ..addAll(part.ours)
            ..addAll(part.theirs);
        case Resolution.custom:
          out.addAll(custom[i] ?? const []);
        case null:
          out
            ..add('<<<<<<< HEAD')
            ..addAll(part.ours)
            ..add('=======')
            ..addAll(part.theirs)
            ..add('>>>>>>> incoming');
      }
    }
  }
  return '${out.join('\n')}\n';
}

/// Which of [count] conflicts a next/previous jump from [current] lands on,
/// wrapping at either end. With none selected yet, next starts at the first
/// conflict and previous at the last. Null when there is nothing to jump to.
int? stepConflict(int count, int? current, {required bool forward}) {
  if (count == 0) return null;
  if (current == null) return forward ? 0 : count - 1;
  return (current + (forward ? 1 : -1)) % count;
}

/// Which conflict, counted in file order, a reader is at when part [part] of
/// the file sits at the top of the view: the last hunk at or before it, so
/// the context below a conflict still counts as that conflict. Null above the
/// first hunk.
int? conflictAtPart(List<int> hunkIndices, int part) {
  int? at;
  for (var n = 0; n < hunkIndices.length && hunkIndices[n] <= part; n++) {
    at = n;
  }
  return at;
}
