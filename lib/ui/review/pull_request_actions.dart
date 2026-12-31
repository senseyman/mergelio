import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/forge_server.dart';
import '../../domain/forge/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/ci.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../../state/forge_actions.dart';
import '../../state/review.dart';
import '../workspace/forge_presentation.dart';
import '../common/forge_writes.dart';
import 'pull_request_composer.dart';

/// What can be done to the request a review shows, given where it stands:
/// merge or close an open one, close a draft, reopen a closed one, nothing
/// for a merged one.
///
/// Shown disabled, with the reason as a tooltip, while writing is blocked —
/// so a person who has not turned forge actions on can see they exist.
class PullRequestActionsRow extends ConsumerStatefulWidget {
  final PullRequestDetail detail;
  final PullRequestKey pullRequestKey;
  final ForgeServer server;

  /// How the request is named on screen: `#7`, or `!7` on GitLab.
  final String label;

  const PullRequestActionsRow({
    super.key,
    required this.detail,
    required this.pullRequestKey,
    required this.server,
    required this.label,
  });

  @override
  ConsumerState<PullRequestActionsRow> createState() =>
      _PullRequestActionsRowState();
}

class _PullRequestActionsRowState extends ConsumerState<PullRequestActionsRow> {
  bool _busy = false;

  PullRequestKey get _key => widget.pullRequestKey;

  /// Reads again everything a change of the request's state shows in: its
  /// own heading here, and the request list beside the review.
  /// Takes the key now, not when it runs: by then this widget may be gone.
  void Function(ProviderContainer) get _rereadRequest {
    final key = _key;
    return (container) {
      container.invalidate(pullRequestDetailProvider(key));
      container.invalidate(pullRequestPanelProvider(key.repoPath));
    };
  }

  Future<void> _run(Future<void> Function() body) async {
    setState(() => _busy = true);
    try {
      await body();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setOpen(bool open) => _run(() async {
    final l = AppLocalizations.of(context);
    await runForgeWrite<void>(
      ref,
      l: l,
      key: _key,
      server: widget.server,
      done: (_) => open ? l.fwReopenedDone : l.fwClosedDone,
      write: (a) => a.setPullRequestOpen(_key.number, open: open),
      reread: _rereadRequest,
    );
  });

  Future<void> _merge() => _run(() async {
    final l = AppLocalizations.of(context);
    final toast = ref.read(toastProvider.notifier);
    final Set<MergeMethod> methods;
    final failed = l.fwFailed(forgeServerDisplayName(widget.server));
    try {
      final actions = await ref.read(
        forgeActionsProvider(_key.repoPath).future,
      );
      if (actions == null) throw const ForgeNotVisible();
      methods = await actions.mergeMethods();
    } on ForgeError catch (e) {
      toast.show(
        failed,
        description: forgePanelMessage(e, l, widget.server),
        kind: ToastKind.error,
      );
      return;
    }
    // Like a write: whatever else goes wrong reads as a failure, not as an
    // unhandled error with nothing on screen.
    on Object {
      toast.show(failed, kind: ToastKind.error);
      return;
    }
    if (!mounted) return;
    if (methods.isEmpty) {
      toast.show(l.fwMergeNoMethod, kind: ToastKind.error);
      return;
    }
    // Asked every time, whatever the confirmation setting says: a merge
    // cannot be undone from here.
    final method = await showDialog<MergeMethod>(
      context: context,
      builder: (_) => _MergeDialog(
        title: l.fwMergeTitle(widget.label, widget.detail.request.targetBranch),
        methods: methods,
        forge: forgeServerDisplayName(widget.server),
      ),
    );
    if (method == null || !mounted) return;
    await runForgeWrite<void>(
      ref,
      l: l,
      key: _key,
      server: widget.server,
      done: (_) => l.fwMergedDone,
      write: (a) => a.mergePullRequest(
        _key.number,
        method: method,
        // What was reviewed, not the request's latest: the forge refuses
        // the merge if the two differ.
        headSha: _key.head,
      ),
      reread: _rereadRequest,
    );
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final request = widget.detail.request;
    final blocked = forgeWriteBlockedText(ref, l, _key.repoPath, widget.server);
    final free = blocked == null && !_busy;
    // The request moved on since the review opened: merging from here
    // would merge commits nobody on this screen has seen.
    final moved = request.headSha != _key.head;

    Widget button(String label, VoidCallback? onPressed, String? why) {
      final b = OutlinedButton(onPressed: onPressed, child: Text(label));
      return why == null ? b : Tooltip(message: why, child: b);
    }

    final buttons = <Widget>[
      if (request.state == PullRequestState.open)
        button(
          l.fwMerge,
          free && !moved ? _merge : null,
          blocked ?? (moved ? l.fwMergeHeadMoved : null),
        ),
      if (request.state == PullRequestState.open ||
          request.state == PullRequestState.draft)
        button(l.fwClose, free ? () => _setOpen(false) : null, blocked),
      if (request.state == PullRequestState.closed)
        button(l.fwReopen, free ? () => _setOpen(true) : null, blocked),
    ];
    if (buttons.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      // A wrap, not a row: at the narrowest column the buttons do not fit
      // beside each other.
      child: Wrap(spacing: 6, runSpacing: 4, children: buttons),
    );
  }
}

class _MergeDialog extends StatefulWidget {
  final String title;
  final Set<MergeMethod> methods;
  final String forge;

  const _MergeDialog({
    required this.title,
    required this.methods,
    required this.forge,
  });

  @override
  State<_MergeDialog> createState() => _MergeDialogState();
}

class _MergeDialogState extends State<_MergeDialog> {
  /// In a fixed order, so the first offered is the plainest the repository
  /// allows.
  late final List<MergeMethod> _offered = [
    for (final m in MergeMethod.values)
      if (widget.methods.contains(m)) m,
  ];
  late MergeMethod _method = _offered.first;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RadioGroup<MergeMethod>(
              groupValue: _method,
              onChanged: (m) => setState(() => _method = m ?? _method),
              child: Column(
                children: [
                  for (final m in _offered)
                    RadioListTile<MergeMethod>(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      value: m,
                      title: Text(switch (m) {
                        MergeMethod.merge => l.fwMergeMethodMerge,
                        MergeMethod.squash => l.fwMergeMethodSquash,
                        MergeMethod.rebase => l.fwMergeMethodRebase,
                      }),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.fwMergeForgeCommits(widget.forge),
              style: TextStyle(color: t.textMuted, fontSize: 12.5),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_method),
          child: Text(l.fwMergeConfirm),
        ),
      ],
    );
  }
}

/// Restarts the failed CI on the commit a review shows. Offered on the
/// CI section's header only when something failed.
class RerunFailedChecksButton extends ConsumerStatefulWidget {
  final PullRequestKey pullRequestKey;
  final ForgeServer server;

  const RerunFailedChecksButton({
    super.key,
    required this.pullRequestKey,
    required this.server,
  });

  @override
  ConsumerState<RerunFailedChecksButton> createState() =>
      _RerunFailedChecksButtonState();
}

class _RerunFailedChecksButtonState
    extends ConsumerState<RerunFailedChecksButton> {
  bool _busy = false;

  Future<void> _rerun() async {
    final l = AppLocalizations.of(context);
    final key = widget.pullRequestKey;
    final forge = forgeServerDisplayName(widget.server);
    setState(() => _busy = true);
    try {
      await runForgeWrite<RerunResult>(
        ref,
        l: l,
        key: key,
        server: widget.server,
        done: (r) => [
          r.started == 0 ? l.fwRerunNothing(forge) : l.fwRerunDone(r.started),
          if (r.refused > 0) l.fwRerunRefused(r.refused),
        ].join(' · '),
        write: (a) => a.rerunFailedChecks(key.head),
        // The commit's own checks follow too, kept as they may be from an
        // earlier look.
        reread: (c) => ciRestarted(c, (repo: key.repoPath, sha: key.head)),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final blocked = forgeWriteBlockedText(
      ref,
      l,
      widget.pullRequestKey.repoPath,
      widget.server,
    );
    return IconButton(
      iconSize: 15,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 26, height: 26),
      // The reason it is off when it is, otherwise what it does.
      tooltip: blocked ?? l.fwRerun,
      icon: const Icon(Icons.replay),
      onPressed: blocked == null && !_busy ? _rerun : null,
    );
  }
}
