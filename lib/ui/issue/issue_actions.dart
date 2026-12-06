import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_server.dart';
import '../../domain/forge/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../../state/issue_view.dart';
import '../common/dialogs.dart';
import '../common/forge_writes.dart';
import '../workspace/forge_presentation.dart';

/// Sends one write for the issue [target], and tells the person how it
/// went. True when the forge took it.
///
/// On success, and when no answer came so it may have landed, [reread] runs
/// so what changed shows; by default the comments are read again. It is
/// handed the container rather than using the caller's ref, which may be
/// gone by then.
Future<bool> runIssueWrite<T>(
  WidgetRef ref, {
  required AppLocalizations l,
  required IssueTarget target,
  required ForgeServer server,
  required String done,
  required Future<T> Function(ForgeActions actions) write,
  void Function(ProviderContainer container)? reread,
}) {
  // Everything after the first await goes through the container: the view
  // that started the write may be closed by the time the forge answers.
  final container = ProviderScope.containerOf(ref.context, listen: false);
  void readAgain() =>
      (reread ?? (c) => _rereadIfShown(c, target, conversation: true))(
        container,
      );
  return runRepoForgeWrite<T>(
    container,
    l: l,
    repoPath: target.repoPath,
    server: server,
    write: write,
    maybeSent: readAgain,
    succeeded: (_) {
      container
          .read(toastProvider.notifier)
          .show(done, kind: ToastKind.success);
      readAgain();
    },
  );
}

/// Reads again what an issue write changed, while that issue is still on
/// screen. Once the view has moved on, its reads have nobody to show to, and
/// asking for them would only spend requests.
void _rereadIfShown(
  ProviderContainer container,
  IssueTarget target, {
  bool detail = false,
  bool conversation = false,
}) {
  if (container.read(issueTargetProvider) != target) return;
  if (detail) container.invalidate(issueDetailProvider(target));
  if (conversation) container.invalidate(issueConversationProvider(target));
}

/// Reads again everything a change to the issue itself shows in: its
/// heading here, and the open-issue list in the sidebar, which a close or a
/// reopen adds the issue to or drops it from.
void _rereadIssue(ProviderContainer container, IssueTarget target) {
  _rereadIfShown(container, target, detail: true);
  container.invalidate(issuePanelProvider(target.repoPath));
}

/// What can be done to the issue on screen: close or reopen it, and edit
/// its labels.
///
/// Shown disabled, with the reason as a tooltip, while writing is blocked —
/// so a person who has not turned forge actions on can see they exist.
class IssueActionsRow extends ConsumerStatefulWidget {
  final IssueDetail detail;
  final IssueTarget target;
  final ForgeServer server;

  const IssueActionsRow({
    super.key,
    required this.detail,
    required this.target,
    required this.server,
  });

  @override
  ConsumerState<IssueActionsRow> createState() => _IssueActionsRowState();
}

class _IssueActionsRowState extends ConsumerState<IssueActionsRow> {
  bool _busy = false;

  Future<void> _setOpen(bool open) async {
    final l = AppLocalizations.of(context);
    final target = widget.target;
    setState(() => _busy = true);
    try {
      await runIssueWrite<void>(
        ref,
        l: l,
        target: target,
        server: widget.server,
        done: open ? l.ixReopenedDone : l.ixClosedDone,
        write: (a) => a.setIssueOpen(target.number, open: open),
        reread: (c) => _rereadIssue(c, target),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _editLabels() => showAppModal<void>(
    context: context,
    title: AppLocalizations.of(context).ixLabelsTitle(widget.target.number),
    icon: Icons.label_outline,
    width: 420,
    body: _LabelsDialog(
      target: widget.target,
      server: widget.server,
      current: widget.detail.issue.labels,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final blocked = forgeWriteBlockedText(
      ref,
      l,
      widget.target.repoPath,
      widget.server,
    );
    final free = blocked == null && !_busy;

    Widget button(String label, VoidCallback? onPressed) {
      final b = OutlinedButton(onPressed: onPressed, child: Text(label));
      return blocked == null ? b : Tooltip(message: blocked, child: b);
    }

    final open = widget.detail.issue.state == IssueState.open;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      // A wrap, not a row: at the narrowest column the buttons do not fit
      // beside each other.
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          if (open)
            button(l.ixClose, free ? () => _setOpen(false) : null)
          else
            button(l.ixReopen, free ? () => _setOpen(true) : null),
          button(l.ixLabels, free ? _editLabels : null),
        ],
      ),
    );
  }
}

/// The repository's labels, each ticked when the issue carries it. Saving
/// sends only what was ticked or unticked, so a label someone else put on
/// meanwhile stays on. Stays open when the save fails, with the choice
/// still made.
class _LabelsDialog extends ConsumerStatefulWidget {
  final IssueTarget target;
  final ForgeServer server;
  final List<String> current;

  const _LabelsDialog({
    required this.target,
    required this.server,
    required this.current,
  });

  @override
  ConsumerState<_LabelsDialog> createState() => _LabelsDialogState();
}

class _LabelsDialogState extends ConsumerState<_LabelsDialog> {
  late final Set<String> _chosen = widget.current.toSet();
  bool _busy = false;

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final target = widget.target;
    final change = labelChanges(widget.current, _chosen);
    setState(() => _busy = true);
    final saved = await runIssueWrite<void>(
      ref,
      l: l,
      target: target,
      server: widget.server,
      done: l.ixLabelsDone,
      write: (a) => a.editIssueLabels(
        target.number,
        add: change.add,
        remove: change.remove,
      ),
      reread: (c) => _rereadIssue(c, target),
    );
    if (!mounted) return;
    if (saved) {
      navigator.pop();
    } else {
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final style = TextStyle(color: t.textPrimary, fontSize: 13);
    final muted = TextStyle(color: t.textMuted, fontSize: 12.5);
    final choices = ref.watch(
      issueLabelChoicesProvider(widget.target.repoPath),
    );
    final change = labelChanges(widget.current, _chosen);
    final changed = change.add.isNotEmpty || change.remove.isNotEmpty;
    final names = choices.valueOrNull == null
        ? const <String>[]
        : <String>[
            ...choices.valueOrNull!,
            // One the issue carries that the list leaves out — on a later
            // page, or from a group above — can still be taken off.
            for (final c in widget.current)
              if (!choices.valueOrNull!.contains(c)) c,
          ];
    return PopScope(
      canPop: !_busy,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          switch (choices) {
            AsyncError(:final error) => Text(
              forgePanelMessage(error, l, widget.server),
              style: muted,
            ),
            AsyncData() when names.isEmpty => Text(
              l.ixLabelsNone,
              style: muted,
            ),
            AsyncData() => ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final name in names)
                    CheckboxListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: _chosen.contains(name),
                      onChanged: _busy
                          ? null
                          : (v) => setState(() {
                              if (v ?? false) {
                                _chosen.add(name);
                              } else {
                                _chosen.remove(name);
                              }
                            }),
                      title: Text(name, style: style),
                    ),
                ],
              ),
            ),
            _ => const LinearProgressIndicator(minHeight: 2),
          },
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
              TextButton(
                onPressed: _busy ? null : () => Navigator.of(context).pop(),
                child: Text(l.cancel),
              ),
              FilledButton(
                onPressed: !_busy && changed && choices.hasValue ? _save : null,
                child: Text(l.ixLabelsSave),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Where a comment on the issue on screen is written.
///
/// Shown when writing is blocked too, disabled, with the reason above it.
class IssueComposer extends ConsumerStatefulWidget {
  final IssueTarget target;
  final ForgeServer server;

  const IssueComposer({super.key, required this.target, required this.server});

  @override
  ConsumerState<IssueComposer> createState() => _IssueComposerState();
}

class _IssueComposerState extends ConsumerState<IssueComposer>
    with AutomaticKeepAliveClientMixin {
  final _text = TextEditingController();
  bool _busy = false;

  // The composer sits at the end of a lazily built list. Scrolled out of
  // view it would be thrown away, and a draft with it; a focused field keeps
  // itself alive, an unfocused one does not.
  @override
  bool get wantKeepAlive => _busy || _text.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _text.addListener(() {
      setState(() {});
      updateKeepAlive();
    });
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = AppLocalizations.of(context);
    final target = widget.target;
    final body = _text.text;
    setState(() => _busy = true);
    updateKeepAlive();
    var ok = false;
    try {
      ok = await runIssueWrite<void>(
        ref,
        l: l,
        target: target,
        server: widget.server,
        done: l.fwPosted,
        write: (a) => a.commentOnIssue(target.number, body),
      );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        updateKeepAlive();
      }
    }
    if (ok && mounted) _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final blocked = forgeWriteBlockedText(
      ref,
      l,
      widget.target.repoPath,
      widget.server,
    );
    final canSend = blocked == null && !_busy;
    return Padding(
      padding: const EdgeInsets.only(top: 10),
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
            key: const ValueKey('ix-composer-field'),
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
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: canSend && _text.text.trim().isNotEmpty ? _send : null,
              child: Text(l.fwComment),
            ),
          ),
        ],
      ),
    );
  }
}
