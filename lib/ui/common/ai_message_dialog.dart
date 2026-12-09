import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../data/ai/ollama_client.dart';
import '../../domain/ai/commit_prompt.dart';
import '../../domain/ai/conflict_prompt.dart';
import '../../domain/git/git_providers.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/ai_commit.dart';
import '../../state/commit_composer.dart';

/// Has [generator] write a commit message from [input], showing only that it
/// is at work and a Cancel. Returns the message, or null when there is none
/// to use.
///
/// With a [fallback] — git's own message for the commit — cancelling or a
/// failure turns the dialog into an editor holding it: what the user applies
/// is returned, and keeping git's text unchanged returns null.
Future<String?> showAiMessageDialog(
  BuildContext context, {
  required AiCommitGenerator generator,
  required Future<CommitPromptInput> Function() input,
  String? fallback,
  String? subtitle,
}) => showDialog<String>(
  context: context,
  // Clicking past it must not leave a model running for nothing.
  barrierDismissible: false,
  builder: (_) => _AiMessageDialog(
    generator: generator,
    answer: () async => generator.generate(await input()),
    clean: cleanGeneratedMessage,
    fallback: fallback,
    subtitle: subtitle,
  ),
);

/// Has [generator] merge one conflict from [input], showing only that it is
/// at work and a Cancel. Returns the merged lines, or null when there are
/// none to use.
Future<List<String>?> showAiConflictDialog(
  BuildContext context, {
  required AiCommitGenerator generator,
  required Future<ConflictPromptInput> Function() input,
  String? subtitle,
}) async {
  ConflictPromptInput? asked;
  final merged = await showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => _AiMessageDialog(
      generator: generator,
      answer: () async {
        final prompt = await input();
        asked = prompt;
        return generator.chat(conflictPrompt(prompt));
      },
      clean: (raw) {
        final lines = cleanMergedLines(raw);
        final p = asked;
        if (lines == null || p == null) return lines?.join('\n');
        final kept = trimEchoedContext(
          lines,
          before: p.before,
          after: p.after,
          ours: p.ours,
          theirs: p.theirs,
        );
        return kept.isEmpty ? null : kept.join('\n');
      },
      subtitle: subtitle,
      title: AppLocalizations.of(ctx).aiMergeTitle,
      working: AppLocalizations.of(ctx).aiMergeWorking(generator.model),
    ),
  );
  return merged?.split('\n');
}

/// A new message for the existing commit [sha] in the repository at [path],
/// written by the local model from the commit's message and changes. Null
/// when AI is not ready or nothing is to change; see [showAiMessageDialog]
/// for [fallback].
Future<String?> aiMessageForCommit(
  BuildContext context,
  WidgetRef ref,
  String path,
  String sha,
  CommitContextKind kind, {
  String? fallback,
  String? subtitle,
}) async {
  final generator = ref.read(aiCommitGeneratorProvider);
  if (generator == null) return null;
  final git = ref.read(gitServiceProvider);
  final conventional = ref.read(composerPrefsProvider(path)).conventional;
  return showAiMessageDialog(
    context,
    generator: generator,
    input: () =>
        commitAiInput(git, path, sha, kind, conventional: conventional),
    fallback: fallback,
    subtitle: subtitle,
  );
}

class _AiMessageDialog extends StatefulWidget {
  final AiCommitGenerator generator;

  /// Gathers what the model needs and starts it.
  final Future<Stream<String>> Function() answer;

  /// The usable result in the model's raw answer, or null when there is
  /// none.
  final String? Function(String raw) clean;
  final String? fallback;
  final String? subtitle;

  /// Wording for something other than a commit message; the commit-message
  /// wording when null.
  final String? title;
  final String? working;
  const _AiMessageDialog({
    required this.generator,
    required this.answer,
    required this.clean,
    this.fallback,
    this.subtitle,
    this.title,
    this.working,
  });

  @override
  State<_AiMessageDialog> createState() => _AiMessageDialogState();
}

class _AiMessageDialogState extends State<_AiMessageDialog> {
  StreamSubscription<String>? _sub;
  final _answer = StringBuffer();

  /// Why no message was written; null while writing or when cancelled.
  String? _error;

  /// The user is writing the message: cancelled, or the model failed, with a
  /// fallback to start from.
  bool _editing = false;
  // The cursor starts at the top: a long joined message would otherwise open
  // scrolled to its end, hiding the first commit's subject.
  late final _field = TextEditingController(text: widget.fallback ?? '')
    ..selection = const TextSelection.collapsed(offset: 0);
  var _closed = false;

  /// Set by Cancel. Reading the changes can still be under way then, and
  /// must not go on to start the model.
  var _cancelled = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final Stream<String> answer;
    try {
      answer = await widget.answer();
    } on Object catch (e) {
      // Cancelled meanwhile: the user has moved on, the failure is moot.
      if (!_cancelled) _fail(e.toString());
      return;
    }
    if (!mounted || _closed || _cancelled) return;
    _sub = answer.listen(
      _answer.write,
      onError: _onError,
      onDone: _done,
      cancelOnError: true,
    );
  }

  void _onError(Object e) {
    if (!mounted) return;
    _fail(
      e is OllamaChatException && e.unreachable
          ? AppLocalizations.of(context)
                .aiOllamaUnreachable(widget.generator.base.toString())
          : _reason(e),
    );
  }

  String _reason(Object e) {
    final s = e.toString();
    return s.startsWith('Exception: ') ? s.substring(11) : s;
  }

  void _done() {
    final message = widget.clean(_answer.toString());
    if (message == null) {
      _fail(AppLocalizations.of(context).aiGenNothing);
      return;
    }
    _pop(message);
  }

  void _fail(String reason) {
    if (!mounted || _closed) return;
    setState(() {
      _error = reason;
      _editing = widget.fallback != null;
    });
  }

  void _cancel() {
    _cancelled = true;
    _sub?.cancel();
    _sub = null;
    if (widget.fallback == null) {
      _pop(null);
    } else {
      setState(() => _editing = true);
    }
  }

  void _apply() {
    final text = _field.text.trim();
    _pop(text.isEmpty || text == widget.fallback!.trim() ? null : text);
  }

  void _pop(String? result) {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.of(context).pop(result);
  }

  @override
  void dispose() {
    _sub?.cancel();
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final muted = TextStyle(color: t.textMuted, fontSize: 12.5);
    final error = _error;
    final remote = widget.generator.remoteHost;

    final List<Widget> body;
    final List<Widget> actions;
    if (_editing) {
      body = [
        if (error != null) ...[
          Text(
            l.aiGenFailed(error),
            style: TextStyle(color: t.danger, fontSize: 12.5),
          ),
          const SizedBox(height: 8),
        ],
        Text(l.aiGenOwnHint, style: muted),
        const SizedBox(height: 8),
        TextField(
          controller: _field,
          autofocus: true,
          minLines: 4,
          maxLines: 10,
          style: AppFonts.mns(size: 12.5, color: t.textPrimary),
          decoration: const InputDecoration(
            isDense: true,
            border: OutlineInputBorder(),
          ),
        ),
      ];
      actions = [
        TextButton(onPressed: () => _pop(null), child: Text(l.aiGenKeep)),
        FilledButton(onPressed: _apply, child: Text(l.apply)),
      ];
    } else if (error != null) {
      body = [
        Text(
          l.aiGenFailed(error),
          style: TextStyle(color: t.danger, fontSize: 12.5),
        ),
      ];
      actions = [TextButton(onPressed: () => _pop(null), child: Text(l.close))];
    } else {
      body = [
        Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                widget.working ?? l.aiGenWorking(widget.generator.model),
                style: TextStyle(color: t.textPrimary, fontSize: 13),
              ),
            ),
          ],
        ),
        if (remote != null) ...[
          const SizedBox(height: 8),
          Text(l.aiGenRemote(remote), style: muted),
        ],
      ];
      actions = [TextButton(onPressed: _cancel, child: Text(l.cancel))];
    }

    return AlertDialog(
      title: Text(_editing ? l.aiGenOwnTitle : (widget.title ?? l.aiGenTitle)),
      content: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 360, maxWidth: 520),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.subtitle != null) ...[
                Text(
                  widget.subtitle!,
                  overflow: TextOverflow.ellipsis,
                  style: muted,
                ),
                const SizedBox(height: 10),
              ],
              ...body,
            ],
          ),
        ),
      ),
      actions: actions,
    );
  }
}
