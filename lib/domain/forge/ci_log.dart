import '../../core/concurrency.dart';
import 'models.dart';

/// How much of a job's log is held: its last 2 MB of text. Longer logs show
/// their end, which is where a failure is, and link to the full log.
const kJobLogTail = 2 * 1024 * 1024;

/// The state a run shows for its jobs taken together.
///
/// A failure outranks work still going, because it is already actionable;
/// work going outranks work waiting. Done jobs are green only when every one
/// passed or was skipped, and a cancelled job without a failure reads as
/// cancelled. Anything this version does not know leaves it unknown rather
/// than green.
CheckState ciStateOf(Iterable<CheckState> states) {
  final s = states.toSet();
  if (s.isEmpty || s.contains(CheckState.unknown)) {
    return s.contains(CheckState.failure)
        ? CheckState.failure
        : CheckState.unknown;
  }
  if (s.contains(CheckState.failure)) return CheckState.failure;
  if (s.contains(CheckState.running)) return CheckState.running;
  if (s.contains(CheckState.queued)) return CheckState.queued;
  if (s.contains(CheckState.cancelled)) return CheckState.cancelled;
  if (s.contains(CheckState.success)) return CheckState.success;
  return CheckState.skipped;
}

/// [text] cut to at most its last [maxChars] characters, starting at a line
/// where one begins inside that window.
///
/// Colours and weights set in the part cut away and never reset would be lost
/// with it, so the style in force at the cut is written back at the start.
JobLog tailOfLog(String text, {int maxChars = kJobLogTail}) {
  if (text.length <= maxChars) return JobLog(text: text);
  final cut = text.length - maxChars;
  final nl = text.indexOf('\n', cut);
  final start = nl >= 0 && nl + 1 < text.length ? nl + 1 : cut;
  final style = _Style();
  for (final m in _sgr.allMatches(text.substring(0, start))) {
    style.apply(m.group(1) ?? '');
  }
  return JobLog(
    text: style.asEscape() + text.substring(start),
    truncated: true,
  );
}

final _sgr = RegExp(r'\x1b\[([0-9;]*)m');

/// A colour a log asked for: one of the 256 indexed terminal colours (the
/// first 16 follow the theme), or an exact one.
class CiLogColor {
  final int? index;
  final int? r, g, b;

  const CiLogColor.indexed(int this.index) : r = null, g = null, b = null;
  const CiLogColor.rgb(int this.r, int this.g, int this.b) : index = null;

  @override
  bool operator ==(Object other) =>
      other is CiLogColor &&
      other.index == index &&
      other.r == r &&
      other.g == g &&
      other.b == b;

  @override
  int get hashCode => Object.hash(index, r, g, b);

  @override
  String toString() =>
      index != null ? 'CiLogColor($index)' : 'CiLogColor($r,$g,$b)';
}

/// A run of log text in one style.
class CiLogSpan {
  final String text;
  final CiLogColor? fg;
  final CiLogColor? bg;
  final bool bold;
  final bool dim;

  const CiLogSpan(
    this.text, {
    this.fg,
    this.bg,
    this.bold = false,
    this.dim = false,
  });
}

/// What a line of a log is, beyond its text: GitHub marks group headings,
/// errors and warnings with workflow commands.
enum CiLogLineKind { plain, group, error, warning }

class CiLogLine {
  final List<CiLogSpan> spans;
  final CiLogLineKind kind;

  const CiLogLine(this.spans, [this.kind = CiLogLineKind.plain]);
}

final _githubStamp = RegExp(r'^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(\.\d+)?Z ');
final _gitlabSection = RegExp(r'section_(start|end):\d+:[^\r\n]*?\r');
final _workflowCommand = RegExp(r'^##\[(group|endgroup|error|warning)\]');
// `::error file=…,line=…::message`, and the other annotation commands.
final _annotation = RegExp(r'^::(error|warning|notice|debug)( [^:]*)?::');
// CSI (`ESC [ … final byte`), one cut off at the end of the line, OSC
// (`ESC ] … BEL` or `ESC ] … ESC \`), and any other two-byte escape.
final _escape = RegExp(
  r'\x1b\[([0-9;?]*)([@-~])|\x1b\[[0-9;?]*$|\x1b\][^\x07\x1b]*(\x07|\x1b\\|$)|\x1b[^\[\]]?',
);

/// A job's raw log as styled lines, the way a terminal would have shown it:
/// SGR colours and weights kept (carrying across lines until reset), other
/// escape sequences dropped, a carriage return overwriting its line, and each
/// forge's own markup — GitHub's timestamps and workflow commands, GitLab's
/// section markers — taken out of the text.
List<CiLogLine> parseCiLog(String raw) {
  final text = raw.replaceAll(_gitlabSection, '');
  final rows = text.split('\n');
  if (rows.isNotEmpty && rows.last.isEmpty) rows.removeLast();

  final style = _Style();
  final out = <CiLogLine>[];
  for (var row in rows) {
    if (row.endsWith('\r')) row = row.substring(0, row.length - 1);
    // A bare carriage return sends the cursor back: what follows the last one
    // is what the line ended up showing. Escape codes before it still count,
    // so they are applied first.
    final cr = row.lastIndexOf('\r');
    if (cr >= 0) {
      _spans(row.substring(0, cr), style);
      row = row.substring(cr + 1);
    }
    row = row.replaceFirst(_githubStamp, '');
    var kind = CiLogLineKind.plain;
    final command = _workflowCommand.firstMatch(row);
    if (command != null) {
      switch (command.group(1)) {
        case 'endgroup':
          continue;
        case 'group':
          kind = CiLogLineKind.group;
        case 'error':
          kind = CiLogLineKind.error;
        case 'warning':
          kind = CiLogLineKind.warning;
      }
      row = row.substring(command.end);
    } else {
      final note = _annotation.firstMatch(row);
      if (note != null) {
        kind = switch (note.group(1)) {
          'error' => CiLogLineKind.error,
          'warning' => CiLogLineKind.warning,
          _ => CiLogLineKind.plain,
        };
        row = row.substring(note.end);
      }
    }
    final spans = _spans(row, style);
    // A line that was only markup — a section marker, a reset — is not a
    // line of output.
    if (spans.isEmpty && row.contains('\x1b')) continue;
    out.add(CiLogLine(spans, kind));
  }
  return out;
}

class _Style {
  CiLogColor? fg;
  CiLogColor? bg;
  bool bold = false;
  bool dim = false;

  void apply(String params) {
    final codes = params.isEmpty
        ? const [0]
        : [for (final p in params.split(';')) int.tryParse(p) ?? 0];
    for (var i = 0; i < codes.length; i++) {
      final c = codes[i];
      if (c == 0) {
        fg = bg = null;
        bold = dim = false;
      } else if (c == 1) {
        bold = true;
      } else if (c == 2) {
        dim = true;
      } else if (c == 22) {
        bold = dim = false;
      } else if (c >= 30 && c <= 37) {
        fg = CiLogColor.indexed(c - 30);
      } else if (c >= 90 && c <= 97) {
        fg = CiLogColor.indexed(c - 90 + 8);
      } else if (c == 39) {
        fg = null;
      } else if (c >= 40 && c <= 47) {
        bg = CiLogColor.indexed(c - 40);
      } else if (c >= 100 && c <= 107) {
        bg = CiLogColor.indexed(c - 100 + 8);
      } else if (c == 49) {
        bg = null;
      } else if (c == 38 || c == 48) {
        final (color, used) = _extended(codes, i + 1);
        if (color != null) {
          if (c == 38) {
            fg = color;
          } else {
            bg = color;
          }
        }
        i += used;
      }
    }
  }

  /// This style as one SGR sequence, or nothing for the default style.
  String asEscape() {
    String colour(int base, CiLogColor c) => c.index != null
        ? '${base + 8};5;${c.index}'
        : '${base + 8};2;${c.r};${c.g};${c.b}';
    final codes = [
      if (bold) '1',
      if (dim) '2',
      if (fg != null) colour(30, fg!),
      if (bg != null) colour(40, bg!),
    ];
    return codes.isEmpty ? '' : '\x1b[${codes.join(';')}m';
  }

  /// A `5;n` or `2;r;g;b` colour starting at [from], and how many codes it
  /// took. A truncated one takes what is there and sets nothing.
  static (CiLogColor?, int) _extended(List<int> codes, int from) {
    if (from >= codes.length) return (null, 0);
    if (codes[from] == 5) {
      if (from + 1 >= codes.length) return (null, 1);
      return (CiLogColor.indexed(codes[from + 1].clamp(0, 255)), 2);
    }
    if (codes[from] == 2) {
      if (from + 3 >= codes.length) return (null, codes.length - from);
      int c(int k) => codes[from + k].clamp(0, 255);
      return (CiLogColor.rgb(c(1), c(2), c(3)), 4);
    }
    return (null, 1);
  }
}

List<CiLogSpan> _spans(String row, _Style style) {
  final spans = <CiLogSpan>[];
  var at = 0;
  void emit(int end) {
    if (end <= at) return;
    spans.add(
      CiLogSpan(
        row.substring(at, end),
        fg: style.fg,
        bg: style.bg,
        bold: style.bold,
        dim: style.dim,
      ),
    );
  }

  for (final m in _escape.allMatches(row)) {
    emit(m.start);
    at = m.end;
    if (m.group(2) == 'm') style.apply(m.group(1) ?? '');
  }
  emit(row.length);
  return spans;
}

/// [parseCiLog], on a background isolate when [raw] is long enough for
/// parsing it to drop frames — a CI log easily runs to megabytes.
Future<List<CiLogLine>> parseCiLogOffThread(String raw) =>
    offThreadIf(raw.length > offThreadDiffChars, () => parseCiLog(raw));

/// [tailOfLog], on a background isolate when [text] is long: cutting it means
/// scanning everything before the cut for the style in force there.
Future<JobLog> tailOfLogOffThread(String text, {int maxChars = kJobLogTail}) =>
    offThreadIf(
      text.length > offThreadDiffChars,
      () => tailOfLog(text, maxChars: maxChars),
    );
