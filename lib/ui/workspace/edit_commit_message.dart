import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/ai/commit_prompt.dart';
import '../../domain/git/git_providers.dart';
import '../../domain/git/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/ai_commit.dart';
import '../../state/commit_composer.dart';
import '../../state/feedback.dart';
import '../../state/repo_actions.dart';
import '../../state/repo_data.dart';
import '../common/ai_message_dialog.dart';
import '../common/confirm.dart';
import '../common/dialogs.dart';
import 'hooks_panel.dart';

/// Prompts for a new message for [commit] and applies it. Shared by the graph's
/// context menu and the commit details panel so both reach the same flow.
///
/// The "already pushed" warning comes after the edit rather than before it:
/// someone who opens the dialog and cancels never rewrites anything, and
/// warning them first would be a prompt about a decision they had not made yet.
Future<void> editCommitMessage(
  BuildContext context,
  WidgetRef ref, {
  required String repoPath,
  required Commit commit,
}) async {
  final l = AppLocalizations.of(context);
  // Read before the dialog: `ref` belongs to a widget the modal outlives, and
  // a background refresh can dispose it while the dialog is open.
  final actions = ref.read(repoActionsProvider(repoPath));
  // Pre-fill with the same trimming the dialog applies on the way out, so
  // "open, change nothing, save" compares equal instead of rewriting history
  // just to strip whitespace.
  final summary = commit.message.trim();
  // The description is read for the commit: one from the graph carries its
  // subject only. Started here, with every other read, and awaited after.
  final bodyRead = commit.body.isNotEmpty
      ? Future<String?>.value(commit.body)
      : ref.read(commitBodyProvider((repo: repoPath, sha: commit.sha)).future);
  // Read now for the same reason: the AI button can be pressed long after.
  final generator = ref.read(aiCommitGeneratorProvider);
  final git = ref.read(gitServiceProvider);
  final conventional = ref.read(composerPrefsProvider(repoPath)).conventional;
  final toasts = ref.read(toastProvider.notifier);
  String? body;
  try {
    body = await bodyRead;
  } on Object {
    body = null;
  }
  // An empty prefill for a description that could not be read would be
  // saved over the real one by anyone who only meant to fix the subject.
  if (body == null) {
    toasts.show(l.commitMessageUnreadable, kind: ToastKind.warning);
    return;
  }
  final description = body.trim();
  if (!context.mounted) return;
  final edited = await showCommitMessageDialog(
    context,
    title: l.rewordTitle,
    initialSummary: summary,
    initialDescription: description,
    onAi: generator == null
        ? null
        : (dialogContext) => showAiMessageDialog(
            dialogContext,
            generator: generator,
            input: () => commitAiInput(
              git,
              repoPath,
              commit.sha,
              CommitContextKind.reword,
              conventional: conventional,
            ),
          ),
  );
  if (edited == null) return;
  if (edited.summary == summary && edited.description == description) {
    return; // unchanged — nothing to rewrite
  }
  final remotes = await actions.remoteBranchesContaining(commit.sha);
  if (remotes.isNotEmpty) {
    if (!context.mounted) return;
    final ok = await confirmDestructive(
      ref,
      context,
      title: l.rewordPushedTitle,
      body: l.rewordPushedBody(remotes.join(', ')),
      confirmLabel: l.rewordPushedConfirm,
    );
    if (!ok) return;
  }
  final rejection = await actions.rewordCommit(
    commit.sha,
    edited.summary,
    description: edited.description,
  );
  if (rejection == null || !context.mounted) return;
  await showHookRejectedDialog(
    context,
    repoPath: repoPath,
    rejection: rejection,
    // The edit dialog has closed; retrying is how the new message survives.
    messageKept: false,
    skipLabel: l.hkRewordSkip,
    onSkip: () async {
      final again = await actions.rewordCommit(
        commit.sha,
        edited.summary,
        description: edited.description,
        noVerify: true,
      );
      // A hook --no-verify does not cover can still refuse; say so rather
      // than let the retry fail without a word.
      if (again == null || !context.mounted) return;
      await showHookRejectedDialog(
        context,
        repoPath: repoPath,
        rejection: again,
        messageKept: false,
      );
    },
  );
}
