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
  ForgeServer server, {
  bool watch = true,
}) {
  final enabled = watch
      ? ref.watch(settingsProvider.select((s) => s.forgeWritesEnabled))
      : ref.read(settingsProvider).forgeWritesEnabled;
  final provider = forgeWriteAccessProvider(repoPath);
  final access = watch ? ref.watch(provider) : ref.read(provider);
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
/// On success, and when no answer came so it may have landed, [reread]
/// runs so what changed shows; by default it reads the conversation again.
/// On a refusal of the token the write access is asked about again, so the
/// composer stops offering what the forge will not take. [done] words the
/// success from what the write returned.
Future<bool> runForgeWrite<T>(
  WidgetRef ref, {
  required AppLocalizations l,
  required PullRequestKey key,
  required ForgeServer server,
  required String Function(T result) done,
  required Future<T> Function(ForgeActions actions) write,
  void Function()? reread,
}) async {
  void readAgain() => reread != null
      ? reread()
      : ref.invalidate(pullRequestConversationProvider(key));
  final toast = ref.read(toastProvider.notifier);
  void failed([String? why]) => toast.show(
    l.fwFailed(forgeServerDisplayName(server)),
    description: why,
    kind: ToastKind.error,
  );
  late final T result;
  try {
    // Checked here, where every write passes, not only by what the composer
    // enables: no caller may send while writes are off or the token is
    // known to be read-only.
    final enabled = ref.read(settingsProvider).forgeWritesEnabled;
    final access = enabled
        ? await ref.read(forgeWriteAccessProvider(key.repoPath).future)
        : null;
    if (writeBlock(enabled: enabled, access: access) != null) {
      failed(forgeWriteBlockedText(ref, l, key.repoPath, server, watch: false));
      return false;
    }
    final actions = await ref.read(forgeActionsProvider(key.repoPath).future);
    if (actions == null) throw const ForgeNotVisible();
    result = await write(actions);
  } on ForgeApprovedCommentFailed catch (e) {
    toast.show(
      l.fwApprovedDone,
      description: l.fwApprovedCommentFailed(
        forgeWriteMessage(e.cause, l, server),
      ),
      kind: ToastKind.error,
    );
    // The approval landed and should show; the text stays to send again as
    // a comment.
    ref.invalidate(pullRequestConversationProvider(key));
    return false;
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
    if (e is ForgeOffline) readAgain();
    if (e is ForgeForbidden || e is ForgeUnauthenticated) {
      ref.invalidate(forgeWriteAccessProvider(key.repoPath));
    }
    return false;
  }
  // Anything else — an argument a write refused before sending, or a bug —
  // must still read as a failed write and give the composer back, rather
  // than escape as an unhandled error with the buttons left disabled.
  on Object {
    failed();
    return false;
  }
  toast.show(done(result), kind: ToastKind.success);
  readAgain();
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
    var ok = false;
    try {
      ok = await runForgeWrite(
        ref,
        l: l,
        key: key,
        server: widget.server,
        done: (_) => switch (decision) {
          null => l.fwPosted,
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
    } finally {
      // Always given back, whatever the write did.
      if (mounted) setState(() => _busy = false);
    }
    if (ok && mounted) _text.clear();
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
        const {ReviewDecision.approve};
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
