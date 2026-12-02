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
    ForgeDiffMoved() => l.fwErrDiffMoved(forge),
    ForgeDraftsPending() => l.fwErrDraftsPending(forge),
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
) => _blockedText(
  l,
  server,
  enabled: ref.watch(settingsProvider.select((s) => s.forgeWritesEnabled)),
  access: ref.watch(forgeWriteAccessProvider(repoPath)),
);

String? _blockedText(
  AppLocalizations l,
  ForgeServer server, {
  required bool enabled,
  required AsyncValue<ForgeWriteAccess?> access,
}) {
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
/// It is handed the container rather than using the caller's ref, which may
/// be gone by then.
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
  void Function(ProviderContainer container)? reread,
}) async {
  // Everything after the first await goes through the container, not [ref]:
  // the widget that started the write may be gone by the time the forge
  // answers — the review closed — and the write still has to be reported.
  final container = ProviderScope.containerOf(ref.context, listen: false);
  void readAgain() => reread != null
      ? reread(container)
      : container.invalidate(pullRequestConversationProvider(key));
  final toast = container.read(toastProvider.notifier);
  return runRepoForgeWrite<T>(
    container,
    l: l,
    repoPath: key.repoPath,
    server: server,
    write: write,
    maybeSent: readAgain,
    handle: (e) {
      if (e is! ForgeApprovedCommentFailed) return false;
      toast.show(
        l.fwApprovedDone,
        description: l.fwApprovedCommentFailed(
          forgeWriteMessage(e.cause, l, server),
        ),
        kind: ToastKind.error,
      );
      // The approval landed and should show; the text stays to send again
      // as a comment.
      container.invalidate(pullRequestConversationProvider(key));
      return true;
    },
    succeeded: (result) {
      toast.show(done(result), kind: ToastKind.success);
      readAgain();
    },
  );
}

/// Sends one write to the forge of [repoPath] through [container], and tells
/// the person when it fails. True when the forge took it; [succeeded] then
/// runs with what the write returned, and says so itself.
///
/// Checks that writes are on and the token may write before anything goes
/// out. When no answer came, so the write may have landed, [maybeSent] runs
/// to show whether it did, and [maybeSentText] says so in place of the
/// usual words about a conversation. [handle] sees a forge failure first and returns
/// true when it has told the person itself. On a refusal of the token the
/// write access is asked about again.
Future<bool> runRepoForgeWrite<T>(
  ProviderContainer container, {
  required AppLocalizations l,
  required String repoPath,
  required ForgeServer server,
  required Future<T> Function(ForgeActions actions) write,
  required void Function(T result) succeeded,
  void Function()? maybeSent,
  String? maybeSentText,
  bool Function(ForgeError error)? handle,
}) async {
  final toast = container.read(toastProvider.notifier);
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
    final enabled = container.read(settingsProvider).forgeWritesEnabled;
    final access = enabled
        ? await container.read(forgeWriteAccessProvider(repoPath).future)
        : null;
    if (writeBlock(enabled: enabled, access: access) != null) {
      failed(
        _blockedText(l, server, enabled: enabled, access: AsyncData(access)),
      );
      return false;
    }
    final actions = await container.read(forgeActionsProvider(repoPath).future);
    if (actions == null) throw const ForgeNotVisible();
    result = await write(actions);
  } on ForgeError catch (e) {
    if (handle?.call(e) ?? false) return false;
    toast.show(
      l.fwFailed(forgeServerDisplayName(server)),
      // With no answer the write may still have landed; sending it again
      // blind would post it twice.
      description: e is ForgeOffline
          ? maybeSentText ?? l.fwMaybeSent
          : forgeWriteMessage(e, l, server),
      kind: ToastKind.error,
    );
    // Shows whether it landed, so the person can tell before resending.
    if (e is ForgeOffline) maybeSent?.call();
    if (e is ForgeForbidden || e is ForgeUnauthenticated) {
      container.invalidate(forgeWriteAccessProvider(repoPath));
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
  succeeded(result);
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
