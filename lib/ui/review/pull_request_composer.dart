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
import '../common/forge_writes.dart';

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
