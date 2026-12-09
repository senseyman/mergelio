import 'ollama.dart';

/// The situation a commit message is written for; it decides what the model
/// is told the extra notes are.
enum CommitContextKind {
  /// A new commit of the staged changes.
  commit,

  /// Replacing the last commit: its changes plus anything staged.
  amend,

  /// Concluding a merge; the notes list the commits coming in.
  merge,

  /// `merge --squash`; the notes are git's list of the squashed commits.
  squashMerge,

  /// A commit a rebase folded several commits into; the notes are their
  /// messages as git joined them.
  squashed,

  /// A new message for an existing commit.
  reword,
}

/// Everything a commit message is written from.
class CommitPromptInput {
  final CommitContextKind kind;

  /// The changes, as a unified diff.
  final String diff;

  /// Messages that already exist for these changes: the current message,
  /// git's prepared one, or the commits being merged.
  final String notes;

  /// Whether the repository writes Conventional Commits subjects.
  final bool conventional;

  const CommitPromptInput({
    required this.kind,
    required this.diff,
    this.notes = '',
    this.conventional = false,
  });
}

/// How much diff is sent. A local model's context is small; a diff cut off
/// silently by the server makes for a message about half the change.
const kAiDiffBudget = 16000;

/// [diff] trimmed to [maxChars]: whole files while they fit, then each file
/// left out named with its line counts, so the model still knows it changed.
/// A first file too large on its own is cut rather than lost.
String capDiff(String diff, {int maxChars = kAiDiffBudget}) {
  if (diff.length <= maxChars) return diff;
  final files = _splitFiles(diff);
  final kept = StringBuffer();
  final omitted = <String>[];
  for (final f in files) {
    if (kept.length + f.text.length <= maxChars) {
      kept.write(f.text);
    } else if (kept.isEmpty) {
      // Cut at a line end: half a line, or half a character, reads as noise.
      final room = maxChars * 3 ~/ 4;
      final end = f.text.lastIndexOf('\n', room);
      kept.write(f.text.substring(0, end > 0 ? end + 1 : room));
      omitted.add('${f.path} (+${f.added} -${f.removed}, cut)');
    } else {
      omitted.add('${f.path} (+${f.added} -${f.removed}, omitted)');
    }
  }
  if (omitted.isEmpty) return kept.toString();
  return '$kept\nOther changed files, not shown:\n${omitted.join('\n')}\n';
}

class _FileDiff {
  final String path;
  final String text;
  final int added;
  final int removed;
  const _FileDiff(this.path, this.text, this.added, this.removed);
}

final _fileHeader = RegExp(r'^diff --git a/(.*?) b/', multiLine: true);

List<_FileDiff> _splitFiles(String diff) {
  final starts = _fileHeader.allMatches(diff).toList();
  if (starts.isEmpty) return [_count('changes', diff)];
  final out = <_FileDiff>[];
  if (starts.first.start > 0) {
    out.add(_count('changes', diff.substring(0, starts.first.start)));
  }
  for (var i = 0; i < starts.length; i++) {
    final end = i + 1 < starts.length ? starts[i + 1].start : diff.length;
    out.add(_count(starts[i].group(1)!, diff.substring(starts[i].start, end)));
  }
  return out;
}

_FileDiff _count(String path, String text) {
  var added = 0;
  var removed = 0;
  for (final l in text.split('\n')) {
    if (l.startsWith('+') && !l.startsWith('+++')) added++;
    if (l.startsWith('-') && !l.startsWith('---')) removed++;
  }
  return _FileDiff(path, text, added, removed);
}

const _rules = '''
You write git commit messages.
Reply with the commit message only: no preamble, no explanation, no quotes, no code fences.
First line: a summary in the imperative mood ("Add", "Fix", "Remove"), at most 72 characters, no trailing period.
Always follow it with a blank line and a description: two to five short lines saying what changed and why, wrapped at 72 characters. Use "- " bullets when there are several separate changes.
Describe what the diff actually does. In the diff, lines starting with "+" were added and lines starting with "-" were removed. Do not invent changes, issue numbers or names.''';

const _conventionalRule = '''
Use the Conventional Commits format for the first line: type(scope): summary, where type is one of feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert. Leave out the scope when no single area fits.''';

/// The last thing the model reads. A small model follows the end of a long
/// request far more closely than rules at the top: given only those, it
/// stops after the summary, and a reminder that leaves out the Conventional
/// Commits type makes it drop the type.
String aiShapeReminder({bool conventional = false}) => conventional
    ? 'Reply with the summary line in the form "type(scope): summary", '
          'then a blank line, then the description.'
    : 'Reply with the summary line, then a blank line, then the description.';

/// The conversation that asks for a commit message.
List<OllamaChatMessage> commitMessagePrompt(CommitPromptInput input) {
  final system = input.conventional ? '$_rules\n$_conventionalRule' : _rules;
  final what = switch (input.kind) {
    CommitContextKind.commit =>
      'Write the message for a commit of these staged changes.',
    CommitContextKind.amend => 'Write a new message for a commit being amended. Its current message is below, then its changes.',
    CommitContextKind.merge => 'Write the message for a merge commit. The commits being merged are listed below, then the changes the merge brings in.',
    CommitContextKind.squashMerge => 'Write one message for a squash merge. git\'s list of the squashed commits is below, then the combined changes.',
    CommitContextKind.squashed => 'Several commits were combined (a squash) into one. Their messages are below, then the combined changes. Write one message for the combined commit.',
    CommitContextKind.reword => 'Write a better message for an existing commit. Its current message is below, then its changes.',
  };
  final notes = input.notes.trim();
  final diff = input.diff.trim().isEmpty ? '(no changes)' : capDiff(input.diff);
  final user = StringBuffer(what);
  if (input.kind != CommitContextKind.commit && notes.isNotEmpty) {
    user
      ..write('\n\n--- messages ---\n')
      ..write(notes);
  }
  user
    ..write('\n\n--- diff ---\n')
    ..write(diff);
  // Said again after the diff, with an example: a small model reads the end
  // of a long request far more closely than the rules before it.
  if (input.conventional) {
    user.write(
      '\n\nThe first line must start with a Conventional Commits type, '
      'for example "feat(api): add divide function" or "fix: handle empty input".',
    );
  }
  user.write('\n\n${aiShapeReminder(conventional: input.conventional)}');
  return [
    OllamaChatMessage('system', system),
    OllamaChatMessage('user', user.toString()),
  ];
}

final _think = RegExp(r'<think>[\s\S]*?</think>', caseSensitive: false);
final _preamble = RegExp(
  r"^(?:here(?:'s| is) (?:the |a |your )?(?:suggested )?commit message:?|commit message:)\s*",
  caseSensitive: false,
);
final _separator = RegExp(r'^\s*-{3,}(?:\s+\w[\w ]*?\s+-{3,})?\s*$');
final _label = RegExp(
  r'^\s*(?:\*\*)?(?:summary|description)\s*:\s*(?:\*\*)?\s*',
  caseSensitive: false,
);
final _fence = RegExp(r'^```[\w-]*\s*$', multiLine: true);

/// The message in a model's [raw] answer, without the wrapping small models
/// add around it; null when nothing is left.
String? cleanGeneratedMessage(String raw) {
  var s = raw.replaceAll(_think, '').trim();
  s = s.replaceFirst(_preamble, '').trim();
  s = s.replaceAll(_fence, '').trim();
  if (s.length >= 2 &&
      ((s.startsWith('"') && s.endsWith('"')) ||
          (s.startsWith("'") && s.endsWith("'")))) {
    s = s.substring(1, s.length - 1).trim();
  }
  // Trailing spaces are noise, and a line of dashes is the request's own
  // section markers echoed back.
  final lines = s
      .split('\n')
      .map((l) => l.trimRight())
      .where((l) => !_separator.hasMatch(l))
      // Asked for "a summary line and a description", a model may label
      // them; the labels are not part of the message, and a line that held
      // only a label goes with it.
      .expand((l) {
        final bare = l.replaceFirst(_label, '');
        return bare.isEmpty && l.isNotEmpty ? const <String>[] : [bare];
      })
      .toList();
  while (lines.isNotEmpty && lines.first.isEmpty) {
    lines.removeAt(0);
  }
  // git reads everything before the first blank line as the subject.
  if (lines.length > 1 && lines[1].isNotEmpty) lines.insert(1, '');
  s = lines.join('\n').trim();
  return s.isEmpty ? null : s;
}
