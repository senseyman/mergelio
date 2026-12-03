import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_host.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/create_pull_request.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../../state/forge_actions.dart';
import '../../state/open_review.dart';
import '../../state/review.dart';
import '../../state/settings_controller.dart';
import '../common/dialogs.dart';
import '../common/forge_writes.dart';
import 'forge_presentation.dart';

/// The branch a new request proposes, and what has to reach origin first.
class NewRequestSource {
  /// The branch's name on origin.
  final String name;
  final PushFirst push;

  /// The local branch to push, or null when the request is opened from a
  /// remote branch, which has nothing to push.
  final String? localBranch;

  /// Commits [localBranch] has that origin's copy lacks.
  final int ahead;

  const NewRequestSource({
    required this.name,
    required this.push,
    this.localBranch,
    this.ahead = 0,
  });

  /// The commit the request will propose, as this repository has it.
  String get rev => localBranch != null
      ? 'refs/heads/$localBranch'
      : 'refs/remotes/origin/$name';
}

/// Starts a pull request (merge request) from [source] — [branchLabel] is
/// how the branch is named on screen.
///
/// Opened in the app when forge actions are on and the token may write;
/// otherwise the forge's own page opens in the browser, as it always has. A
/// null [source] has nothing on origin that could be proposed, and a branch
/// origin lacks cannot be shown on the forge's page, so in both cases the
/// person is told to push it. [targets] are origin's branches, offered as
/// where the request goes.
///
/// Before either, git counts what the local branch has that origin's copy
/// lacks: the request is made from origin's copy, so those commits would
/// otherwise be left out unseen.
Future<void> startPullRequest(
  BuildContext context, {
  required String repoPath,
  required ForgeHost host,
  required String branchLabel,
  required NewRequestSource? source,
  required List<String> targets,
}) async {
  final l = AppLocalizations.of(context);
  final container = ProviderScope.containerOf(context, listen: false);
  final toasts = container.read(toastProvider.notifier);
  void askToPush() => toasts.show(
    host.kind == ForgeKind.gitlab
        ? l.forgePushBeforeMr(branchLabel)
        : l.forgePushBeforePr(branchLabel),
  );
  if (source == null) return askToPush();
  final counted = await _countAhead(container, repoPath, source);
  final access = await _mayCreateInApp(container, repoPath);
  if (access is! _InAppYes) {
    if (access is _InAppUnknown) {
      toasts.show(
        l.cprAccessUnknown(forgeServerDisplayName(host.server)),
        kind: ToastKind.error,
      );
    }
    if (counted.push == PushFirst.publish) return askToPush();
    final opened = await openNewPullRequestInBrowser(
      container,
      l,
      host,
      branchName: branchLabel,
      sourceBranch: counted.name,
    );
    // Says why the browser opened instead of the form, and what would
    // bring the form — only when it did open; a failure to open is the
    // one thing to report then.
    if (opened && access is _InAppNo) {
      toasts.show(
        l.cprOpenedInBrowser,
        description: _browserHint(l, host, access),
      );
    }
    final local = counted.localBranch;
    if (counted.push == PushFirst.ahead && local != null) {
      toasts.show(
        l.cprOriginLacks(counted.ahead, branchLabel),
        kind: ToastKind.warning,
        action: ToastAction(
          l.cprPush,
          () => container.read(pushBranchForRequestProvider)(
            repoPath,
            local,
            remoteName: counted.name,
            setUpstream: false,
          ),
        ),
      );
    }
    return;
  }
  if (!context.mounted) return;
  await showAppModal<void>(
    context: context,
    title: host.kind == ForgeKind.gitlab ? l.cprTitleMr : l.cprTitlePr,
    icon: Icons.call_merge,
    width: 620,
    body: CreatePullRequestDialog(
      repoPath: repoPath,
      host: host,
      branchLabel: branchLabel,
      source: counted,
      targets: targets,
    ),
  );
}

/// [source] with what is to be pushed counted by git, where it can be. A
/// branch origin has but cannot be counted against keeps what the branch
/// list said.
Future<NewRequestSource> _countAhead(
  ProviderContainer container,
  String repoPath,
  NewRequestSource source,
) async {
  final local = source.localBranch;
  if (local == null || source.push == PushFirst.publish) return source;
  final key = (repoPath: repoPath, local: local, remoteName: source.name);
  // Held while read: the provider lets go once nobody listens.
  final sub = container.listen(localAheadProvider(key), (_, _) {});
  try {
    final ahead = await container.read(localAheadProvider(key).future);
    if (ahead == null) return source;
    return NewRequestSource(
      name: source.name,
      push: ahead > 0 ? PushFirst.ahead : PushFirst.none,
      localBranch: local,
      ahead: ahead,
    );
  } on Object {
    return source;
  } finally {
    sub.close();
  }
}

/// Whether a request can be created in the app here.
sealed class _InApp {
  const _InApp();
}

class _InAppYes extends _InApp {
  const _InAppYes();
}

/// Writing is blocked, for [block]; [scope] is the one a read-only token
/// lacks.
class _InAppNo extends _InApp {
  final WriteBlock block;
  final String? scope;
  const _InAppNo(this.block, [this.scope]);
}

/// The forge could not be asked.
class _InAppUnknown extends _InApp {
  const _InAppUnknown();
}

/// What would bring the in-app form instead of the browser, worded for the
/// reason it did not open.
String _browserHint(AppLocalizations l, ForgeHost host, _InAppNo why) {
  final gitlab = host.kind == ForgeKind.gitlab;
  final forge = forgeServerDisplayName(host.server);
  return switch (why.block) {
    WriteBlock.noToken =>
      gitlab ? l.cprHintNoTokenMr(forge) : l.cprHintNoTokenPr(forge),
    WriteBlock.readOnly =>
      gitlab
          ? l.cprHintReadOnlyMr(why.scope ?? '')
          : l.cprHintReadOnlyPr(why.scope ?? ''),
    // No writable forge reads, to a person, like actions being off: there
    // is nothing they could change in the token about it.
    WriteBlock.off ||
    WriteBlock.noForge => gitlab ? l.cprHintOffMr : l.cprHintOffPr,
  };
}

/// Whether forge actions are on and the token may write here. Asks the
/// forge only when they are on. An answer that does not come is unknown,
/// not no: the person is told, rather than sent to the browser silently.
Future<_InApp> _mayCreateInApp(
  ProviderContainer container,
  String repoPath,
) async {
  final enabled = container.read(settingsProvider).forgeWritesEnabled;
  if (!enabled) return const _InAppNo(WriteBlock.off);
  try {
    final access = await container.read(
      forgeWriteAccessProvider(repoPath).future,
    );
    final block = writeBlock(enabled: enabled, access: access);
    if (block == null) return const _InAppYes();
    return _InAppNo(block, access is WriteReadOnly ? access.scope : null);
  } on Object {
    // Asked again next time, rather than keeping the failure for the
    // session.
    container.invalidate(forgeWriteAccessProvider(repoPath));
    return const _InAppUnknown();
  }
}

/// Opens the forge's new pull request (merge request) page for
/// [sourceBranch].
///
/// A null [sourceBranch] means the branch has nothing on origin to propose,
/// so the person is told to push it rather than shown a compare page for a
/// branch the forge does not have. The URL is built from the locally
/// resolved [host] and a git branch name, never from anything a forge sent.
/// True when the page opened; anything else has already been reported.
Future<bool> openNewPullRequestInBrowser(
  ProviderContainer container,
  AppLocalizations l,
  ForgeHost host, {
  required String branchName,
  required String? sourceBranch,
}) async {
  final gitlab = host.kind == ForgeKind.gitlab;
  final toasts = container.read(toastProvider.notifier);
  final url = sourceBranch == null
      ? null
      : newPullRequestWebUrl(host, sourceBranch);
  if (url == null) {
    toasts.show(
      gitlab
          ? l.forgePushBeforeMr(branchName)
          : l.forgePushBeforePr(branchName),
    );
    return false;
  }
  final opened = await container.read(forgeLaunchUrlProvider)(url);
  // False means nothing handled the request — no browser configured, for
  // instance — and the click would otherwise look like it did nothing.
  if (!opened) {
    toasts.show(
      gitlab ? l.forgeCouldNotOpenNewMr : l.forgeCouldNotOpenNewPr,
      kind: ToastKind.error,
    );
  }
  return opened;
}

/// The form for a new request: where it goes, its title and description,
/// whether it is a draft, and whether the branch is pushed first.
///
/// Starts from what the forge's own form would suggest, filled in once it
/// has been read. Stays open when anything fails, with what was written
/// still in it; closes once the forge has the request.
class CreatePullRequestDialog extends ConsumerStatefulWidget {
  final String repoPath;
  final ForgeHost host;
  final String branchLabel;
  final NewRequestSource source;
  final List<String> targets;

  const CreatePullRequestDialog({
    super.key,
    required this.repoPath,
    required this.host,
    required this.branchLabel,
    required this.source,
    required this.targets,
  });

  @override
  ConsumerState<CreatePullRequestDialog> createState() =>
      _CreatePullRequestDialogState();
}

class _CreatePullRequestDialogState
    extends ConsumerState<CreatePullRequestDialog> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  String? _target;

  /// A target the forge named that origin's list here lacks — not fetched
  /// yet — is still where the forge would send the request.
  String? _forgeTarget;
  bool _draft = false;
  bool _pushFirst = true;
  bool _pushed = false;
  bool _busy = false;
  bool _filled = false;

  NewRequestSource get _source => widget.source;
  bool get _gitlab => widget.host.kind == ForgeKind.gitlab;

  ProposalKey get _key =>
      (repoPath: widget.repoPath, rev: _source.rev, branch: _source.name);

  @override
  void initState() {
    super.initState();
    _title.addListener(() => setState(() {}));
    ref.listenManual<AsyncValue<PullRequestProposal>>(
      pullRequestProposalProvider(_key),
      (_, next) => next.whenData(_fill),
      fireImmediately: true,
    );
  }

  /// Fills the form once from the proposal, leaving alone anything the
  /// person already typed while it was being read.
  void _fill(PullRequestProposal proposal) {
    if (_filled) return;
    _filled = true;
    if (_title.text.isEmpty) _title.text = proposal.title;
    if (_body.text.isEmpty) _body.text = proposal.body;
    final target = proposal.target;
    if (_target == null && target != null && target != _source.name) {
      _target = target;
      if (!widget.targets.contains(target)) _forgeTarget = target;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  List<String> get _choices => [
    ?_forgeTarget,
    for (final t in widget.targets)
      if (t != _source.name && t != 'HEAD') t,
  ];

  bool get _publish => _source.push == PushFirst.publish && !_pushed;

  bool get _needsPush =>
      _source.localBranch != null &&
      !_pushed &&
      (_source.push == PushFirst.publish ||
          (_source.push == PushFirst.ahead && _pushFirst));

  bool get _ready => !_busy && _target != null && _title.text.trim().isNotEmpty;

  Future<void> _submit() async {
    final l = AppLocalizations.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final navigator = Navigator.of(context);
    setState(() => _busy = true);
    if (_needsPush) {
      final pushed = await container.read(pushBranchForRequestProvider)(
        widget.repoPath,
        _source.localBranch!,
        remoteName: _source.name,
        setUpstream: _source.push == PushFirst.publish,
      );
      if (!mounted) return;
      // The push reported its own failure.
      if (!pushed) return setState(() => _busy = false);
      setState(() => _pushed = true);
    }
    final repoPath = widget.repoPath;
    final host = widget.host;
    final target = _target!;
    final title = _title.text.trim();
    final body = _body.text;
    final draft = _draft;
    final source = _source.name;
    final toast = container.read(toastProvider.notifier);
    final created = await runRepoForgeWrite<int>(
      container,
      l: l,
      repoPath: repoPath,
      server: host.server,
      maybeSentText: _gitlab ? l.cprMaybeCreatedMr : l.cprMaybeCreatedPr,
      maybeSent: () => container.invalidate(pullRequestPanelProvider(repoPath)),
      write: (actions) => actions.createPullRequest(
        source: source,
        target: target,
        title: title,
        body: body,
        draft: draft,
      ),
      succeeded: (number) {
        container.invalidate(pullRequestPanelProvider(repoPath));
        toast.show(
          host.kind == ForgeKind.gitlab
              ? l.cprCreatedMr(number)
              : l.cprCreatedPr(number),
          kind: ToastKind.success,
          action: ToastAction(
            l.cprOpenReview,
            () => openPullRequestReviewWith(
              review: container.read(reviewTargetProvider.notifier),
              fetch: container.read(forgeFetchPullRequestForReviewProvider),
              repoPath: repoPath,
              kind: host.kind,
              number: number,
              targetBranch: target,
            ),
          ),
        );
      },
    );
    if (!mounted) return;
    if (created) {
      navigator.pop();
    } else {
      setState(() => _busy = false);
    }
  }

  void _openInBrowser() {
    final l = AppLocalizations.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    Navigator.of(context).pop();
    openNewPullRequestInBrowser(
      container,
      l,
      widget.host,
      branchName: widget.branchLabel,
      sourceBranch: _source.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final style = TextStyle(color: t.textPrimary, fontSize: 13);
    final muted = TextStyle(color: t.textMuted, fontSize: 12.5);
    final loading = ref.watch(pullRequestProposalProvider(_key)).isLoading;
    final choices = _choices;
    // Held open while a push or the create is under way: closed mid-push,
    // the branch would be pushed and the request it was pushed for never
    // sent, with nothing on screen saying so.
    return PopScope(
      canPop: !_busy,
      child: _form(l, t, style, muted, loading, choices),
    );
  }

  Widget _form(
    AppLocalizations l,
    AppTokens t,
    TextStyle style,
    TextStyle muted,
    bool loading,
    List<String> choices,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Text(
              _source.name,
              style: style.copyWith(fontWeight: FontWeight.w600),
            ),
            Icon(Icons.arrow_forward, size: 16, color: t.textMuted),
            // Origin's branch list can be empty — not fetched yet — and the
            // forge may not have named its default; a typed name keeps the
            // form usable then, and the forge refuses one it lacks.
            if (choices.isEmpty)
              SizedBox(
                width: 200,
                child: TextField(
                  key: const ValueKey('cpr-target-text'),
                  enabled: !_busy,
                  style: style,
                  onChanged: (v) => setState(() {
                    _target = v.trim().isEmpty ? null : v.trim();
                  }),
                  decoration: InputDecoration(
                    hintText: l.cprTargetHint,
                    isDense: true,
                    border: const OutlineInputBorder(),
                  ),
                ),
              )
            else
              DropdownButton<String>(
                key: const ValueKey('cpr-target'),
                value: choices.contains(_target) ? _target : null,
                hint: Text(l.cprTargetHint, style: muted),
                isDense: true,
                style: style,
                items: [
                  for (final c in choices)
                    DropdownMenuItem(value: c, child: Text(c)),
                ],
                onChanged: _busy ? null : (v) => setState(() => _target = v),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (loading) ...[
          const LinearProgressIndicator(minHeight: 2),
          const SizedBox(height: 10),
        ],
        TextField(
          key: const ValueKey('cpr-title'),
          controller: _title,
          autofocus: true,
          enabled: !_busy,
          style: style,
          decoration: InputDecoration(
            labelText: l.cprTitleLabel,
            isDense: true,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          key: const ValueKey('cpr-body'),
          controller: _body,
          enabled: !_busy,
          minLines: 6,
          maxLines: 14,
          keyboardType: TextInputType.multiline,
          style: style,
          decoration: InputDecoration(
            labelText: l.cprDescriptionLabel,
            alignLabelWithHint: true,
            isDense: true,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 6),
        CheckboxListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _draft,
          onChanged: _busy ? null : (v) => setState(() => _draft = v ?? false),
          title: Text(l.cprDraft, style: style),
        ),
        if (_source.push == PushFirst.ahead &&
            _source.localBranch != null &&
            !_pushed)
          CheckboxListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _pushFirst,
            onChanged: _busy
                ? null
                : (v) => setState(() => _pushFirst = v ?? false),
            title: Text(l.cprPushAhead(_source.ahead), style: style),
          ),
        if (_publish) ...[
          const SizedBox(height: 4),
          Text(l.cprPublishNote(_source.name), style: muted),
        ],
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          runSpacing: 8,
          children: [
            // The forge's page cannot show a branch it does not have yet.
            if (!_publish)
              TextButton(
                onPressed: _busy ? null : _openInBrowser,
                child: Text(l.cprOpenInBrowser),
              ),
            TextButton(
              onPressed: _busy ? null : () => Navigator.of(context).pop(),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: _ready ? _submit : null,
              child: Text(_publish ? l.cprPushAndCreate : l.cprCreate),
            ),
          ],
        ),
      ],
    );
  }
}
