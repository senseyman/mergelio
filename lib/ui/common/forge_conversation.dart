import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/forge/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../workspace/forge_presentation.dart';
import 'markdown_view.dart';

/// What was said on a pull request or issue, oldest first: plain comments,
/// submitted reviews with their verdict, and threads anchored to lines of
/// the diff. With [onReply], each thread offers a reply; without it the
/// list only reads.
///
/// Takes only the height it needs, so it sits inside the scroll view of the
/// panel around it.
class ForgeConversationList extends StatelessWidget {
  final Conversation conversation;
  final EdgeInsets padding;

  /// Sends a reply to a thread; true when the forge took it. Null when
  /// replies cannot be written here.
  final Future<bool> Function(ConversationThread thread, String body)? onReply;

  const ForgeConversationList({
    super.key,
    required this.conversation,
    required this.padding,
    this.onReply,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final summary = conversationVerdictSummary(l, conversation.verdicts);
    final shownUntil = conversation.shownUntil;
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (summary.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                summary,
                style: TextStyle(color: t.textMuted, fontSize: 12),
              ),
            ),
          if (conversation.entries.isEmpty)
            Text(
              l.convEmpty,
              style: TextStyle(color: t.textFaint, fontSize: 12.5),
            ),
          for (final entry in conversation.entries)
            Padding(
              // Keyed so a reply being written stays with its thread when a
              // refresh puts entries ahead of it. The key sits here, on the
              // list's own child, because siblings are matched only there.
              key: switch (entry) {
                ConversationThread(:final id) => ValueKey(('thread', id)),
                _ => null,
              },
              padding: const EdgeInsets.only(bottom: 10),
              child: switch (entry) {
                ConversationComment(:final comment) => _Comment(comment),
                ConversationReview() => _Review(entry),
                ConversationThread() => _Thread(entry, onReply: onReply),
              },
            ),
          // A cut is always said, dated when the forge gave a date.
          if (conversation.truncated)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 14, color: t.textFaint),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    shownUntil == null
                        ? l.convTruncatedUndated
                        : l.convTruncated(shownUntil.toLocal()),
                    style: TextStyle(color: t.textFaint, fontSize: 12),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Who stands where on a request, as one line: those approving first, then
/// those asking for changes. Empty when nobody has taken either stance — a
/// reviewer who only commented has decided nothing worth summing up.
String conversationVerdictSummary(
  AppLocalizations l,
  List<ReviewerVerdict> verdicts,
) {
  String names(ReviewVerdict v) => verdicts
      .where((r) => r.verdict == v)
      .map((r) => r.reviewer.shown)
      .join(', ');
  final approved = names(ReviewVerdict.approved);
  final changes = names(ReviewVerdict.changesRequested);
  return [
    if (approved.isNotEmpty) l.convApprovedBy(approved),
    if (changes.isNotEmpty) l.convChangesRequestedBy(changes),
  ].join(' · ');
}

/// The file and lines a thread is anchored to, or null when the forge named
/// no file. A range reads start–end; a single line, or a range that starts
/// where it ends, reads as that line.
String? conversationThreadAnchor(ConversationThread thread) {
  if (thread.path.isEmpty) return null;
  final line = thread.line;
  if (line == null) return thread.path;
  final start = thread.startLine;
  if (start == null || start == line) return '${thread.path}:$line';
  return '${thread.path}:$start–$line';
}

class _Byline extends StatelessWidget {
  final ForgeUser author;
  final DateTime? at;
  final Widget? trailing;

  const _Byline({required this.author, required this.at, this.trailing});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final badge = trailing;
    return Row(
      children: [
        Flexible(
          child: Text(
            forgeMetaLine([author.shown, forgeAgo(l, at)]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: t.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (badge != null) ...[const SizedBox(width: 8), badge],
      ],
    );
  }
}

class _Body extends StatelessWidget {
  final String text;
  const _Body(this.text);

  @override
  Widget build(BuildContext context) => MarkdownView(
    text: text,
    // A comment is not a file in the repository, so relative links and
    // images have nothing to resolve against and stay inert.
    path: '',
    scrollable: false,
    padding: const EdgeInsets.only(top: 2),
  );
}

class _Comment extends StatelessWidget {
  final ForgeComment comment;
  const _Comment(this.comment);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Byline(author: comment.author, at: comment.createdAt),
      if (comment.body.trim().isNotEmpty) _Body(comment.body),
    ],
  );
}

class _Pill extends StatelessWidget {
  final String label;
  final Color color;
  const _Pill(this.label, this.color);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
    decoration: BoxDecoration(
      border: Border.all(color: color),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Text(label, style: TextStyle(color: color, fontSize: 11)),
  );
}

class _Review extends StatelessWidget {
  final ConversationReview review;
  const _Review(this.review);

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final (label, color) = switch (review.verdict) {
      ReviewVerdict.approved => (l.convApproved, t.success),
      ReviewVerdict.changesRequested => (l.convChangesRequested, t.danger),
      ReviewVerdict.dismissed => (l.convDismissed, t.textMuted),
      ReviewVerdict.commented ||
      ReviewVerdict.unknown => (l.convCommented, t.textMuted),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Byline(
          author: review.author,
          at: review.submittedAt,
          trailing: _Pill(label, color),
        ),
        if (review.body.trim().isNotEmpty) _Body(review.body),
      ],
    );
  }
}

class _Thread extends StatefulWidget {
  final ConversationThread thread;
  final Future<bool> Function(ConversationThread thread, String body)? onReply;
  const _Thread(this.thread, {this.onReply});

  @override
  State<_Thread> createState() => _ThreadState();
}

class _ThreadState extends State<_Thread> {
  /// Null while no reply is being written.
  TextEditingController? _reply;
  bool _busy = false;

  @override
  void dispose() {
    _reply?.dispose();
    super.dispose();
  }

  void _open() => setState(
    () => _reply = TextEditingController()..addListener(() => setState(() {})),
  );

  void _close() {
    final reply = _reply;
    setState(() => _reply = null);
    // Disposed after the frame that stops showing it, not while the field
    // still holds it.
    WidgetsBinding.instance.addPostFrameCallback((_) => reply?.dispose());
  }

  Future<void> _send() async {
    final reply = _reply;
    final onReply = widget.onReply;
    if (reply == null || onReply == null) return;
    setState(() => _busy = true);
    var ok = false;
    try {
      ok = await onReply(widget.thread, reply.text);
    } finally {
      // Always given back, whatever the reply did.
      if (mounted) setState(() => _busy = false);
    }
    if (ok && mounted) _close();
  }

  @override
  Widget build(BuildContext context) {
    final thread = widget.thread;
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final anchor = conversationThreadAnchor(thread);
    final pills = [
      if (thread.outdated) _Pill(l.convOutdated, t.textMuted),
      if (thread.resolved == true) _Pill(l.convResolved, t.success),
    ];
    return Container(
      padding: const EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: t.border, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (anchor != null || pills.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              // A wrap rather than a row: at the narrowest column a long
              // path and both pills do not fit on one line.
              child: Wrap(
                spacing: 6,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (anchor != null)
                    Text(
                      anchor,
                      style: TextStyle(
                        color: t.textMuted,
                        fontSize: 12,
                        fontFamily: AppFonts.mono,
                        fontFamilyFallback: AppFonts.monoFallback,
                      ),
                    ),
                  ...pills,
                ],
              ),
            ),
          if (thread.excerpt.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                thread.excerpt,
                style: TextStyle(
                  color: t.textMuted,
                  fontSize: 11.5,
                  fontFamily: AppFonts.mono,
                  fontFamilyFallback: AppFonts.monoFallback,
                ),
              ),
            ),
          for (final comment in thread.comments)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _Comment(comment),
            ),
          if (widget.onReply != null) _replyArea(l),
        ],
      ),
    );
  }

  Widget _replyArea(AppLocalizations l) {
    final reply = _reply;
    if (reply == null) {
      return Align(
        alignment: Alignment.centerLeft,
        child: TextButton(onPressed: _open, child: Text(l.fwReply)),
      );
    }
    final t = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          key: ValueKey('fw-reply-field-${widget.thread.id}'),
          controller: reply,
          enabled: !_busy,
          autofocus: true,
          minLines: 1,
          maxLines: 6,
          style: TextStyle(color: t.textPrimary, fontSize: 12.5),
          decoration: InputDecoration(
            isDense: true,
            hintText: l.fwReplyHint,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 4),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 6,
          children: [
            TextButton(onPressed: _busy ? null : _close, child: Text(l.cancel)),
            FilledButton(
              onPressed: _busy || reply.text.trim().isEmpty ? null : _send,
              child: Text(l.fwSend),
            ),
          ],
        ),
      ],
    );
  }
}
