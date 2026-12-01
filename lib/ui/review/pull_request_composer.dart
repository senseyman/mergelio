import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_server.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/feedback.dart';
import '../../state/forge_actions.dart';
import '../../state/review.dart';
import '../../state/settings_controller.dart';
import '../workspace/forge_presentation.dart';

/// What a failed write tells the person, worded for [server].
String forgeWriteMessage(Object error, AppLocalizations l, ForgeServer server) {
  final forge = forgeServerDisplayName(server);
  return switch (error) {
    ForgeForbidden() => l.fwErrForbidden(forge),
    ForgeRejected(:final reason) when reason.isNotEmpty => l.fwErrRejected(
      forge,
      reason,
    ),
    ForgeRejected() => l.fwErrRejectedNoReason(forge),
    _ => forgePanelMessage(error, l, server),
  };
}

/// Why writing is blocked on [repoPath] right now, worded for the person,
/// or null when it may be tried. While the token is still being asked
/// about, says so: nothing may be sent before the answer is in.
String? forgeWriteBlockedText(
  WidgetRef ref,
  AppLocalizations l,
  String repoPath,
  ForgeServer server,
) {
  final enabled = ref.watch(
    settingsProvider.select((s) => s.forgeWritesEnabled),
  );
  final access = ref.watch(forgeWriteAccessProvider(repoPath));
  if (enabled && access.isLoading) return l.fwCheckingAccess;
  if (enabled && access.hasError) {
    return forgePanelMessage(access.error!, l, server);
  }
  final value = access.valueOrNull;
  return switch (writeBlock(enabled: enabled, access: value)) {
    null => null,
    WriteBlock.off => l.fwBlockedOff,
    WriteBlock.noForge => l.fwBlockedNoForge,
    WriteBlock.noToken => l.fwBlockedNoToken(forgeServerDisplayName(server)),
    WriteBlock.readOnly => l.fwBlockedReadOnly((value! as WriteReadOnly).scope),
  };
}

/// Sends one write for the request [key] reviews, and tells the person how
/// it went. True when the forge took it.
///
/// On success the conversation is read again, so what was just written
/// shows. On a refusal of the token the write access is asked about again,
/// so the composer stops offering what the forge will not take.
Future<bool> runForgeWrite(
  WidgetRef ref, {
  required AppLocalizations l,
  required PullRequestKey key,
  required ForgeServer server,
  required String done,
  required Future<void> Function(ForgeActions actions) write,
}) async {
  final toast = ref.read(toastProvider.notifier);
  try {
    final actions = await ref.read(forgeActionsProvider(key.repoPath).future);
    if (actions == null) throw const ForgeNotVisible();
    await write(actions);
  } on ForgeError catch (e) {
    toast.show(
      l.fwFailed(forgeServerDisplayName(server)),
      // With no answer the write may still have landed; sending it again
      // blind would post it twice.
      description: e is ForgeOffline
          ? l.fwMaybeSent
          : forgeWriteMessage(e, l, server),
      kind: ToastKind.error,
    );
    // Shows whether it landed, so the person can tell before resending.
    if (e is ForgeOffline) ref.invalidate(pullRequestConversationProvider(key));
    if (e is ForgeForbidden || e is ForgeUnauthenticated) {
      ref.invalidate(forgeWriteAccessProvider(key.repoPath));
    }
    return false;
  }
  // A write refuses arguments no forge would take before sending anything.
  // Nothing on screen should produce one, but a refused write must still
  // read as failed rather than escape as an unhandled error.
  // ignore: avoid_catching_errors
  on ArgumentError {
    toast.show(
      l.fwFailed(forgeServerDisplayName(server)),
      kind: ToastKind.error,
    );
    return false;
  }
  toast.show(done, kind: ToastKind.success);
  ref.invalidate(pullRequestConversationProvider(key));
  return true;
}

/// Where a comment or review on the request under review is written: one
/// text field and a button per decision the forge records.
///
/// Every button stays visible when writing is blocked, disabled, with the
/// reason above them — so a person who has not turned writes on can see
/// what turning them on would offer.
class PullRequestComposer extends ConsumerStatefulWidget {
  final PullRequestKey pullRequestKey;
  final ForgeServer server;

  const PullRequestComposer({
    super.key,
    required this.pullRequestKey,
    required this.server,
  });

  @override
  ConsumerState<PullRequestComposer> createState() =>
      _PullRequestComposerState();
}

class _PullRequestComposerState extends ConsumerState<PullRequestComposer> {
  final _text = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _text.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send(ReviewDecision? decision) async {
    final l = AppLocalizations.of(context);
    final key = widget.pullRequestKey;
    final body = _text.text;
    setState(() => _busy = true);
    final ok = await runForgeWrite(
      ref,
      l: l,
      key: key,
      server: widget.server,
      done: switch (decision) {
        null || ReviewDecision.comment => l.fwPosted,
        ReviewDecision.approve => l.fwApprovedDone,
        ReviewDecision.requestChanges => l.fwChangesRequestedDone,
      },
      write: (actions) => decision == null
          ? actions.commentOnPullRequest(key.number, body)
          : actions.submitReview(
              key.number,
              decision: decision,
              // The commit on screen, not the request's latest: a verdict is
              // about what was reviewed.
              headSha: key.head,
              body: body,
            ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final repoPath = widget.pullRequestKey.repoPath;
    final blocked = forgeWriteBlockedText(ref, l, repoPath, widget.server);
    final decisions =
        ref
            .watch(forgeActionsProvider(repoPath))
            .valueOrNull
            ?.reviewDecisions ??
        const {ReviewDecision.comment, ReviewDecision.approve};
    final hasText = _text.text.trim().isNotEmpty;
    final canSend = blocked == null && !_busy;
    VoidCallback? onPress(ReviewDecision? d) {
      if (!canSend) return null;
      final needsText = d == null || reviewNeedsBody(d);
      if (needsText && !hasText) return null;
      return () => _send(d);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 4, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (blocked != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                blocked,
                style: TextStyle(color: t.textMuted, fontSize: 12),
              ),
            ),
          TextField(
            key: const ValueKey('fw-composer-field'),
            controller: _text,
            enabled: canSend,
            minLines: 2,
            maxLines: 8,
            style: TextStyle(color: t.textPrimary, fontSize: 12.5),
            decoration: InputDecoration(
              isDense: true,
              hintText: l.fwComposerHint,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 6),
          // A wrap, not a row: three labelled buttons do not fit beside each
          // other in the narrowest column.
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 6,
            runSpacing: 4,
            children: [
              if (decisions.contains(ReviewDecision.requestChanges))
                OutlinedButton(
                  onPressed: onPress(ReviewDecision.requestChanges),
                  child: Text(l.fwRequestChanges),
                ),
              if (decisions.contains(ReviewDecision.approve))
                OutlinedButton(
                  onPressed: onPress(ReviewDecision.approve),
                  child: Text(l.fwApprove),
                ),
              FilledButton(onPressed: onPress(null), child: Text(l.fwComment)),
            ],
          ),
        ],
      ),
    );
  }
}
