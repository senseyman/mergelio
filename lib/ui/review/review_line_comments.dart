import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_host.dart';
import '../../domain/forge/forge_server.dart';
import '../../domain/forge/review_comments.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/forge.dart';
import '../../state/forge_actions.dart';
import '../../state/review.dart';
import '../../state/review_comments.dart';
import '../common/dialogs.dart';
import '../diff/line_selection.dart';
import '../common/forge_writes.dart';
import 'pull_request_composer.dart';

/// Lines picked out in the review's diff for a comment. Apart from the diff
/// sheet's, so a selection in one never offers actions in the other.
final reviewLineSelectionProvider = StateProvider<DiffLineSelection?>(
  (_) => null,
);

/// True while a run of lines is being dragged out in the review.
final reviewLineDraggingProvider = StateProvider<bool>((_) => false);

/// The one comment editor open on a request: on lines not yet commented
/// ([lines], indices into one hunk of one file of the diff [diff] names),
/// or on the pending comment [draftId]. [text] is what has been typed so
/// far. It is kept here rather than in the field, so it outlives the row
/// showing it — a row scrolled out of the list's cache, rebuilt when rows
/// appear above it, or gone with the review while it is closed or read in
/// two dots.
class CommentEditing {
  final ReviewDiffRefs diff;
  final DiffLineSelection? lines;
  final int? draftId;

  /// The text the editor opened with: empty for a new comment, the pending
  /// comment's own text for an edit.
  final String initial;
  final String text;

  const CommentEditing.lines(this.diff, DiffLineSelection this.lines)
    : draftId = null,
      initial = '',
      text = '';

  const CommentEditing.draft(this.diff, int this.draftId, String body)
    : lines = null,
      initial = body,
      text = body;

  const CommentEditing._(
    this.diff,
    this.lines,
    this.draftId,
    this.initial,
    this.text,
  );

  CommentEditing withText(String text) =>
      CommentEditing._(diff, lines, draftId, initial, text);

  /// Whether closing the editor would lose something written in it. Exact:
  /// a blank line added to a comment is a change too.
  bool get dirty => text != initial;

  /// Whether [other] edits the same lines or the same pending comment.
  bool sameTarget(CommentEditing other) =>
      other.diff == diff && other.lines == lines && other.draftId == draftId;
}

/// The comment editor open on each request, or null when none is. Kept for
/// the session, like the pending comments themselves.
final reviewCommentEditorProvider =
    StateProvider.family<CommentEditing?, PendingReviewKey>((_, _) => null);

/// Opens the editor on [next] for request [key], in place of any other, and
/// says whether it did. Text written in the one open is not dropped without
/// asking; opening the same one again keeps what it holds. One written on
/// another diff of the request cannot be shown any more, and gives way.
Future<bool> openCommentEditor(
  BuildContext context,
  PendingReviewKey key,
  CommentEditing next,
) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final l = AppLocalizations.of(context);
  final current = container.read(reviewCommentEditorProvider(key));
  if (current != null && current.sameTarget(next)) return true;
  if (current != null && current.diff == next.diff && current.dirty) {
    final ok = await showConfirmDialog(
      context,
      title: l.rcDropTitle,
      body: l.rcDropBody,
      confirmLabel: l.rcDiscard,
    );
    if (!ok) return false;
  }
  container.read(reviewCommentEditorProvider(key).notifier).state = next;
  return true;
}

/// Closes request [key]'s editor when it is editing a pending comment, for
/// when the pending comments go away together.
void closeDraftEditor(ProviderContainer container, PendingReviewKey key) {
  final notifier = container.read(reviewCommentEditorProvider(key).notifier);
  if (notifier.state?.draftId != null) notifier.state = null;
}

/// What a review needs to take line comments: which request they go to and
/// the diff they are about. Absent when the review cannot take them.
class ReviewCommenting {
  final PendingReviewKey key;
  final ReviewDiffRefs diff;
  const ReviewCommenting({required this.key, required this.diff});
}

/// The installation a review's request lives on, for wording errors: the
/// repository's own when known, otherwise the public service of its kind.
ForgeServer reviewForgeServer(WidgetRef ref, ReviewTarget target) =>
    ref.watch(forgeHostProvider(target.repoPath)).valueOrNull?.server ??
    switch (target.pullRequest?.kind) {
      ForgeKind.gitlab => kGitlabCloud,
      _ => kGithubCloud,
    };

/// Whether line comments may be written on [target] read as [summary], and
/// where they would go. Null when the lines are not the request's diff or
/// writing is blocked.
ReviewCommenting? reviewCommenting(
  WidgetRef ref,
  AppLocalizations l,
  ReviewTarget target,
  ReviewSummary summary,
) {
  final pr = target.pullRequest;
  final diff = commentableDiff(target, summary);
  if (pr == null || diff == null) return null;
  final server = reviewForgeServer(ref, target);
  if (forgeWriteBlockedText(ref, l, target.repoPath, server) != null) {
    return null;
  }
  return ReviewCommenting(
    key: (repoPath: target.repoPath, number: pr.number),
    diff: diff,
  );
}

/// Why lines of the request reviewed in [target] cannot be commented on,
/// worded for the person, or null when they can — or when the review says
/// so elsewhere: a plain branch review has no request, a review with no
/// fork point says it has no diff, and comments pending on another version
/// are explained in their bar.
String? commentingUnavailableText(
  WidgetRef ref,
  AppLocalizations l,
  ReviewTarget target,
  ReviewSummary summary,
) {
  if (target.pullRequest == null || summary.mergeBase == null) return null;
  if (!target.threeDot) return l.rcWhyTwoDot(l.rvModeThreeDot);
  return forgeWriteBlockedText(
    ref,
    l,
    target.repoPath,
    reviewForgeServer(ref, target),
  );
}

/// One line above a request's files saying why its lines take no comments.
class CommentingUnavailableNote extends StatelessWidget {
  final String text;
  const CommentingUnavailableNote(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      key: const ValueKey('rc-why-not'),
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              Icons.comments_disabled_outlined,
              size: 14,
              color: t.textFaint,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: t.textMuted, fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// The number a person reads beside [a]: its new line, or for a removed
/// line its old one.
int anchorLabel(DiffAnchor a) => a.newLine ?? a.oldLine!;

/// "Comment on line 12" or "Comment on lines 12–14".
String commentLinesLabel(AppLocalizations l, DiffAnchor start, DiffAnchor end) {
  final a = anchorLabel(start);
  final b = anchorLabel(end);
  return start == end ? l.rcCommentOnLine(a) : l.rcCommentOnLines(a, b);
}

/// Sits under the last of the picked lines and opens a comment on them.
class CommentSelectionBar extends ConsumerWidget {
  final ReviewCommenting commenting;
  final DiffLineSelection selection;
  final String label;
  const CommentSelectionBar({
    super.key,
    required this.commenting,
    required this.selection,
    required this.label,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    return Container(
      color: t.accent.withValues(alpha: 0.06),
      padding: const EdgeInsets.fromLTRB(92, 2, 8, 2),
      alignment: Alignment.centerLeft,
      child: TextButton.icon(
        key: const ValueKey('rc-comment-selection'),
        style: TextButton.styleFrom(
          visualDensity: VisualDensity.compact,
          textStyle: const TextStyle(fontSize: 12),
        ),
        icon: const Icon(Icons.add_comment_outlined, size: 14),
        label: Text(label),
        onPressed: () => openCommentEditor(
          context,
          commenting.key,
          CommentEditing.lines(commenting.diff, selection),
        ),
      ),
    );
  }
}

/// A text field under the lines being commented on, or in place of the
/// pending comment being edited. Shows and keeps the text of [editing], the
/// editor open in the review; [onSave] gets the text.
class LineCommentEditor extends ConsumerStatefulWidget {
  final PendingReviewKey reviewKey;
  final CommentEditing editing;
  final String title;
  final String saveLabel;
  final void Function(String body) onSave;

  const LineCommentEditor({
    super.key,
    required this.reviewKey,
    required this.editing,
    required this.title,
    required this.saveLabel,
    required this.onSave,
  });

  @override
  ConsumerState<LineCommentEditor> createState() => _LineCommentEditorState();
}

class _LineCommentEditorState extends ConsumerState<LineCommentEditor> {
  late final _text = TextEditingController(text: widget.editing.text);

  @override
  void initState() {
    super.initState();
    _text.addListener(_typed);
  }

  void _typed() {
    final notifier = ref.read(
      reviewCommentEditorProvider(widget.reviewKey).notifier,
    );
    final open = notifier.state;
    if (open != null && open.sameTarget(widget.editing)) {
      if (open.text != _text.text) notifier.state = open.withText(_text.text);
    }
    setState(() {});
  }

  @override
  void dispose() {
    // The text stays in the provider: this row going away is not the
    // editor closing.
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final canSave = _text.text.trim().isNotEmpty;
    return _CommentFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: TextStyle(color: t.textMuted, fontSize: 11.5),
          ),
          const SizedBox(height: 4),
          TextField(
            key: const ValueKey('rc-editor-field'),
            controller: _text,
            autofocus: true,
            minLines: 2,
            maxLines: 8,
            style: TextStyle(color: t.textPrimary, fontSize: 12.5),
            decoration: InputDecoration(
              isDense: true,
              hintText: l.rcCommentHint,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 6,
            runSpacing: 4,
            children: [
              TextButton(
                onPressed: () =>
                    ref
                            .read(
                              reviewCommentEditorProvider(widget.reviewKey)
                                  .notifier,
                            )
                            .state =
                        null,
                child: Text(l.cancel),
              ),
              FilledButton(
                key: const ValueKey('rc-editor-save'),
                onPressed: canSave
                    ? () {
                        widget.onSave(_text.text);
                        ref
                                .read(
                                  reviewCommentEditorProvider(widget.reviewKey)
                                      .notifier,
                                )
                                .state =
                            null;
                      }
                    : null,
                child: Text(widget.saveLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A pending comment shown under its last line, editable and removable
/// until the review is sent.
class PendingCommentCard extends ConsumerWidget {
  final PendingReviewKey reviewKey;
  final ReviewDiffRefs diff;
  final DraftComment draft;

  const PendingCommentCard({
    super.key,
    required this.reviewKey,
    required this.diff,
    required this.draft,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final d = draft;
    final pending = ref.read(pendingReviewProvider(reviewKey).notifier);
    final title = commentLinesLabel(l, d.start, d.end);
    final editing = ref.watch(
      reviewCommentEditorProvider(reviewKey)
          .select((e) => e != null && e.draftId == d.id ? e : null),
    );
    if (editing != null) {
      return LineCommentEditor(
        reviewKey: reviewKey,
        editing: editing,
        title: title,
        saveLabel: l.rcSave,
        onSave: (body) => pending.edit(d.id, body),
      );
    }
    return _CommentFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: t.warning.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  l.rcPending,
                  style: TextStyle(
                    color: t.warning,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: t.textMuted, fontSize: 11.5),
                ),
              ),
              IconButton(
                tooltip: l.rcEdit,
                visualDensity: VisualDensity.compact,
                iconSize: 15,
                onPressed: () => openCommentEditor(
                  context,
                  reviewKey,
                  CommentEditing.draft(diff, d.id, d.body),
                ),
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: l.rcDelete,
                visualDensity: VisualDensity.compact,
                iconSize: 15,
                // Not shown while this comment is being edited, so there
                // is no edit of it to close.
                onPressed: () => pending.remove(d.id),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          // Plain text, as everything shown here is: the forge renders the
          // Markdown once it is sent.
          SelectableText(
            d.body,
            style: TextStyle(color: t.textPrimary, fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}

class _CommentFrame extends StatelessWidget {
  final Widget child;
  const _CommentFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.fromLTRB(92, 4, 12, 6),
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 6, 6, 8),
        decoration: BoxDecoration(
          color: t.bgElevated,
          border: Border.all(color: t.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: child,
      ),
    );
  }
}

/// Above the review while comments are pending on its request: how many,
/// and the way to send or drop them. When they were written on another diff
/// than the one on screen they can only be dropped.
class PendingReviewBar extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewSummary? summary;
  const PendingReviewBar({
    super.key,
    required this.target,
    required this.summary,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pr = target.pullRequest;
    final s = summary;
    if (pr == null || s == null) return const SizedBox.shrink();
    final key = (repoPath: target.repoPath, number: pr.number);
    final pending = ref.watch(pendingReviewProvider(key));
    if (pending == null) return const SizedBox.shrink();
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    // Measured against the request's own diff, whichever way the review is
    // read right now: switching to two dots does not make comments stale.
    final stale =
        pending.moved ||
        commentableDiff(target.withThreeDot(true), s) != pending.diff;
    final server = reviewForgeServer(ref, target);
    final blocked = forgeWriteBlockedText(ref, l, target.repoPath, server);
    final count = pending.comments.length;

    Future<void> discard() async {
      final ok = await showConfirmDialog(
        context,
        title: l.rcDiscardTitle,
        body: l.rcDiscardBody(count),
        confirmLabel: l.rcDiscard,
      );
      if (!ok || !context.mounted) return;
      closeDraftEditor(ProviderScope.containerOf(context, listen: false), key);
      ref.read(pendingReviewProvider(key).notifier).discard();
    }

    // An edit of a pending comment not yet saved would not be sent, and
    // sending ends it; so would a comment still being written.
    Future<void> submit() async {
      final editing = ref.read(reviewCommentEditorProvider(key));
      if (editing != null && editing.diff == pending.diff && editing.dirty) {
        final ok = await showConfirmDialog(
          context,
          title: l.rcSubmitDropTitle,
          body: l.rcSubmitDropBody,
          confirmLabel: l.rcSubmitDropConfirm,
          danger: false,
        );
        if (!ok || !context.mounted) return;
        ref.read(reviewCommentEditorProvider(key).notifier).state = null;
      }
      if (!context.mounted) return;
      await showDialog<void>(
        context: context,
        builder: (_) =>
            SubmitReviewDialog(target: target, reviewKey: key, server: server),
      );
    }

    return Container(
      key: const ValueKey('rc-pending-bar'),
      padding: const EdgeInsets.fromLTRB(14, 6, 8, 6),
      decoration: BoxDecoration(
        color: t.warning.withValues(alpha: 0.08),
        border: Border(bottom: BorderSide(color: t.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l.rcPendingCount(count),
                style: TextStyle(
                  color: t.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                key: const ValueKey('rc-discard'),
                onPressed: discard,
                child: Text(l.rcDiscard),
              ),
              FilledButton(
                key: const ValueKey('rc-submit'),
                onPressed: stale || blocked != null ? null : submit,
                child: Text(l.rcSubmitReview),
              ),
            ],
          ),
          if (stale || blocked != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                stale ? l.rcStale : blocked!,
                style: TextStyle(color: t.textMuted, fontSize: 11.5),
              ),
            ),
        ],
      ),
    );
  }
}

/// Sends the pending comments as one review: an optional summary and the
/// decision, from those the forge records. Stays open, text kept, when the
/// forge does not take it.
class SubmitReviewDialog extends ConsumerStatefulWidget {
  final ReviewTarget target;
  final PendingReviewKey reviewKey;
  final ForgeServer server;

  const SubmitReviewDialog({
    super.key,
    required this.target,
    required this.reviewKey,
    required this.server,
  });

  @override
  ConsumerState<SubmitReviewDialog> createState() => _SubmitReviewDialogState();
}

class _SubmitReviewDialogState extends ConsumerState<SubmitReviewDialog> {
  final _text = TextEditingController();
  ReviewDecision? _decision;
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

  Future<void> _submit(PendingReview pending) async {
    final l = AppLocalizations.of(context);
    final target = widget.target;
    final number = widget.reviewKey.number;
    final decision = _decision;
    final body = _text.text;
    setState(() => _busy = true);
    var ok = false;
    // Set when the forge recorded the approval but not the comments: sent
    // again as an approval it would be refused before the comments go out.
    var approvalStood = false;
    // Set when the forge no longer shows the diff these comments are on;
    // every retry would be refused the same way.
    var moved = false;
    try {
      ok = await runForgeWrite<void>(
        ref,
        l: l,
        key: (repoPath: target.repoPath, number: number, head: target.head),
        server: widget.server,
        done: (_) => l.rcSubmitted,
        write: (actions) async {
          try {
            await actions.submitLineReview(
              number,
              diff: pending.diff,
              comments: pending.comments,
              decision: decision,
              body: body,
            );
          } on ForgeApprovedCommentFailed {
            approvalStood = true;
            rethrow;
          } on ForgeDiffMoved {
            moved = true;
            rethrow;
          }
        },
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    if (moved) {
      ref.read(pendingReviewProvider(widget.reviewKey).notifier).markMoved();
      Navigator.of(context).pop();
      return;
    }
    if (!ok) {
      if (approvalStood) setState(() => _decision = null);
      return;
    }
    closeDraftEditor(
      ProviderScope.containerOf(context, listen: false),
      widget.reviewKey,
    );
    ref.read(pendingReviewProvider(widget.reviewKey).notifier).discard();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final pending = ref.watch(pendingReviewProvider(widget.reviewKey));
    final decisions =
        ref
            .watch(forgeActionsProvider(widget.target.repoPath))
            .valueOrNull
            ?.reviewDecisions ??
        const {ReviewDecision.approve};
    final needsText =
        _decision != null &&
        reviewNeedsBody(_decision!) &&
        _text.text.trim().isEmpty;
    // Writing switched off, or the token found read-only, while the dialog
    // was open: the bar's own reason does not reach in here.
    final blocked = forgeWriteBlockedText(
      ref,
      l,
      widget.target.repoPath,
      widget.server,
    );
    final canSend =
        pending != null &&
        !pending.moved &&
        blocked == null &&
        !_busy &&
        !needsText;

    Widget choice(_Verdict v, String label) => RadioListTile<_Verdict>(
      key: ValueKey('rc-decision-${v.name}'),
      dense: true,
      contentPadding: EdgeInsets.zero,
      value: v,
      enabled: !_busy,
      title: Text(label, style: const TextStyle(fontSize: 13)),
    );

    return AlertDialog(
      backgroundColor: t.bgElevated,
      title: Text(
        l.rcSubmitTitle(widget.target.pullRequest?.label ?? ''),
        style: TextStyle(color: t.textPrimary, fontSize: 15),
      ),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.rcPendingCount(pending?.comments.length ?? 0),
              style: TextStyle(color: t.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 8),
            TextField(
              key: const ValueKey('rc-summary-field'),
              controller: _text,
              enabled: !_busy,
              minLines: 3,
              maxLines: 8,
              style: TextStyle(color: t.textPrimary, fontSize: 12.5),
              decoration: InputDecoration(
                isDense: true,
                hintText: l.rcSummaryHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 6),
            RadioGroup<_Verdict>(
              groupValue: _Verdict.of(_decision),
              onChanged: (v) => setState(() => _decision = v?.decision),
              child: Column(
                children: [
                  choice(_Verdict.comment, l.fwComment),
                  if (decisions.contains(ReviewDecision.approve))
                    choice(_Verdict.approve, l.fwApprove),
                  if (decisions.contains(ReviewDecision.requestChanges))
                    choice(_Verdict.requestChanges, l.fwRequestChanges),
                ],
              ),
            ),
            if (needsText)
              Text(
                l.rcSummaryNeeded,
                style: TextStyle(color: t.textMuted, fontSize: 11.5),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        FilledButton(
          key: const ValueKey('rc-submit-confirm'),
          onPressed: canSend ? () => _submit(pending) : null,
          child: Text(l.rcSubmit),
        ),
      ],
    );
  }
}

/// The choices in the submit dialog: a review that only comments, or one of
/// the decisions.
enum _Verdict {
  comment(null),
  approve(ReviewDecision.approve),
  requestChanges(ReviewDecision.requestChanges);

  final ReviewDecision? decision;
  const _Verdict(this.decision);

  static _Verdict of(ReviewDecision? d) =>
      values.firstWhere((v) => v.decision == d);
}
