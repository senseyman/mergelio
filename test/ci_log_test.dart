import 'package:flutter_test/flutter_test.dart';
import 'package:mergelio/domain/forge/ci_log.dart';
import 'package:mergelio/domain/forge/models.dart';

String plain(CiLogLine l) => l.spans.map((s) => s.text).join();

void main() {
  group('parseCiLog', () {
    test('splits lines and keeps plain text', () {
      final lines = parseCiLog('one\ntwo\r\nthree');
      expect(lines.map(plain), ['one', 'two', 'three']);
    });

    test('a trailing newline adds no empty last line', () {
      expect(parseCiLog('one\n').map(plain), ['one']);
    });

    test('colours text from SGR codes and resets them', () {
      final line = parseCiLog('a\x1b[31mred\x1b[0mb').single;
      expect(line.spans.map((s) => s.text), ['a', 'red', 'b']);
      expect(line.spans[0].fg, isNull);
      expect(line.spans[1].fg, const CiLogColor.indexed(1));
      expect(line.spans[2].fg, isNull);
    });

    test('bright, background, bold and dim are kept', () {
      final s = parseCiLog('\x1b[1;92;44mx\x1b[22;2my').single.spans;
      expect(s[0].fg, const CiLogColor.indexed(10));
      expect(s[0].bg, const CiLogColor.indexed(4));
      expect(s[0].bold, isTrue);
      expect(s[1].bold, isFalse);
      expect(s[1].dim, isTrue);
      expect(s[1].fg, const CiLogColor.indexed(10), reason: '22 keeps colour');
    });

    test('256-colour and true-colour codes are read', () {
      final s = parseCiLog('\x1b[38;5;208ma\x1b[38;2;1;2;3mb').single.spans;
      expect(s[0].fg, const CiLogColor.indexed(208));
      expect(s[1].fg, const CiLogColor.rgb(1, 2, 3));
    });

    test('39 and 49 return to the default colours', () {
      final s = parseCiLog('\x1b[31;42ma\x1b[39mb\x1b[49mc').single.spans;
      expect(s[1].fg, isNull);
      expect(s[1].bg, const CiLogColor.indexed(2));
      expect(s[2].bg, isNull);
    });

    test('colour carries over to the next line until reset', () {
      final lines = parseCiLog('\x1b[33mone\ntwo\x1b[0m\nthree');
      expect(lines[1].spans.single.fg, const CiLogColor.indexed(3));
      expect(lines[2].spans.single.fg, isNull);
    });

    test('other escape sequences are dropped, not printed', () {
      expect(
        plain(parseCiLog('a\x1b[0Kb\x1b[2Jc\x1b]0;title\x07d').single),
        'abcd',
      );
    });

    test('a carriage return overwrites the line, as a terminal does', () {
      expect(plain(parseCiLog('10%\r50%\r100%').single), '100%');
    });

    test('a malformed escape does not throw', () {
      expect(plain(parseCiLog('a\x1b[38;5mb\x1b[').single), 'ab');
    });

    test("GitHub's timestamps are taken off each line", () {
      final lines = parseCiLog(
        '2026-12-30T12:46:31.3345870Z Current runner\n'
        '2026-12-30T12:46:31.3399741Z ##[group]Runner Image\n'
        '2026-12-30T12:46:31.3400684Z inside\n'
        '2026-12-30T12:46:31.3406348Z ##[endgroup]\n'
        '2026-12-30T12:46:31.3406348Z ##[error]Process failed\n'
        '2026-12-30T12:46:31.3406348Z ##[warning]Old node',
      );
      expect(lines.map(plain), [
        'Current runner',
        'Runner Image',
        'inside',
        'Process failed',
        'Old node',
      ]);
      expect(lines[1].kind, CiLogLineKind.group);
      expect(lines[3].kind, CiLogLineKind.error);
      expect(lines[4].kind, CiLogLineKind.warning);
      expect(lines[2].kind, CiLogLineKind.plain);
    });

    test("GitHub's :: annotations read as errors and warnings", () {
      final lines = parseCiLog(
        '::error file=a.dart,line=3::Expected 2\n'
        '::warning::Old node\n'
        '::notice::fyi',
      );
      expect(lines.map(plain), ['Expected 2', 'Old node', 'fyi']);
      expect(lines.map((l) => l.kind), [
        CiLogLineKind.error,
        CiLogLineKind.warning,
        CiLogLineKind.plain,
      ]);
    });

    test('an unterminated OSC sequence leaves no text behind', () {
      expect(plain(parseCiLog('a\x1b]0;title').single), 'a');
    });

    test("GitLab's section markers are taken out", () {
      final lines = parseCiLog(
        '\x1b[0Ksection_start:1700000000:prepare_script\r\x1b[0K'
        '\x1b[0K\x1b[36;1mPreparing\x1b[0;m\n'
        'work\n'
        '\x1b[0Ksection_end:1700000001:prepare_script\r\x1b[0K\n'
        'after',
      );
      expect(lines.map(plain), ['Preparing', 'work', 'after']);
      expect(lines.first.spans.single.fg, const CiLogColor.indexed(6));
    });
  });

  group('tailOfLog', () {
    test('a short log is kept whole', () {
      final log = tailOfLog('a\nb', maxChars: 10);
      expect(log, const JobLog(text: 'a\nb', truncated: false));
    });

    test('a long log keeps its last lines, starting at a line', () {
      final log = tailOfLog('line one\nline two\nline three', maxChars: 14);
      expect(log.truncated, isTrue);
      expect(log.text, 'line three');
    });

    test('the style set before the cut still applies after it', () {
      final log = tailOfLog(
        '\x1b[1;31mstart of a red block\nmore red\nstill red',
        maxChars: 18,
      );
      final lines = parseCiLog(log.text);
      expect(lines.map(plain), ['still red']);
      expect(lines.single.spans.single.fg, const CiLogColor.indexed(1));
      expect(lines.single.spans.single.bold, isTrue);
    });

    test('a style reset before the cut carries nothing', () {
      final log = tailOfLog(
        '\x1b[31mred\x1b[0m\nplain one\nplain two',
        maxChars: 12,
      );
      expect(parseCiLog(log.text).single.spans.single.fg, isNull);
    });

    test('one line longer than the limit keeps its end', () {
      final log = tailOfLog('abcdefghij', maxChars: 4);
      expect(log, const JobLog(text: 'ghij', truncated: true));
    });
  });

  group('ciStateOf', () {
    CheckState of(List<CheckState> s) => ciStateOf(s);

    test('failure outranks everything', () {
      expect(
        of([CheckState.success, CheckState.failure, CheckState.running]),
        CheckState.failure,
      );
    });

    test('running outranks queued, and both outrank done', () {
      expect(of([CheckState.success, CheckState.queued]), CheckState.queued);
      expect(of([CheckState.queued, CheckState.running]), CheckState.running);
    });

    test('success with skips is success; only skips is skipped', () {
      expect(of([CheckState.success, CheckState.skipped]), CheckState.success);
      expect(of([CheckState.skipped]), CheckState.skipped);
    });

    test('a cancelled job without a failure reads cancelled', () {
      expect(
        of([CheckState.success, CheckState.cancelled]),
        CheckState.cancelled,
      );
    });

    test('nothing at all, or something unknown, is unknown', () {
      expect(of([]), CheckState.unknown);
      expect(of([CheckState.success, CheckState.unknown]), CheckState.unknown);
    });
  });
}
