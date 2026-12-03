import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_host.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../../state/issue_view.dart';
import '../common/dialogs.dart';
import '../common/forge_writes.dart';
import 'forge_presentation.dart';

/// Starts a new issue on [host], the forge of [repoPath].
///
/// Opened in the app when forge actions are on and the token may write;
/// otherwise the forge's own page opens in the browser, with a word on what
/// would bring the form here instead.
Future<void> startIssue(
  BuildContext context, {
  required String repoPath,
  required ForgeHost host,
}) async {
  final l = AppLocalizations.of(context);
  final container = ProviderScope.containerOf(context, listen: false);
  final toasts = container.read(toastProvider.notifier);
  final access = await mayWriteInApp(container, repoPath);
  if (access is InAppYes) {
    if (!context.mounted) return;
    await showAppModal<void>(
      context: context,
      title: l.ixNewTitle,
      icon: Icons.add_circle_outline,
      width: 620,
      body: CreateIssueDialog(repoPath: repoPath, host: host),
    );
    return;
  }
  if (access is InAppUnknown) {
    toasts.show(
      l.ixAccessUnknown(forgeServerDisplayName(host.server)),
      kind: ToastKind.error,
    );
  }
  final opened = await openNewIssueInBrowser(container, l, host);
  // Only when the page did open: a failure to open is the one thing to
  // report then.
  if (opened && access is InAppNo) {
    toasts.show(
      l.cprOpenedInBrowser,
      description: _browserHint(l, host, access),
    );
  }
}

/// What would bring the in-app form instead of the browser, worded for the
/// reason it did not open.
String _browserHint(AppLocalizations l, ForgeHost host, InAppNo why) =>
    switch (why.block) {
      WriteBlock.noToken => l.ixHintNoToken(
        forgeServerDisplayName(host.server),
      ),
      WriteBlock.readOnly => l.ixHintReadOnly(why.scope ?? ''),
      // No writable forge reads, to a person, like actions being off: there
      // is nothing they could change in the token about it.
      WriteBlock.off || WriteBlock.noForge => l.ixHintOff,
    };

/// Opens the forge's new issue page. True when it opened; a failure has
/// already been reported. The URL is built from the locally resolved
/// [host], never from anything a forge sent.
Future<bool> openNewIssueInBrowser(
  ProviderContainer container,
  AppLocalizations l,
  ForgeHost host,
) async {
  final opened = await container.read(forgeLaunchUrlProvider)(
    newIssueWebUrl(host),
  );
  if (!opened) {
    container
        .read(toastProvider.notifier)
        .show(l.forgeCouldNotOpenNewIssue, kind: ToastKind.error);
  }
  return opened;
}

/// The form for a new issue: its title and description.
///
/// Stays open when the forge refuses it, with what was written still in it;
/// closes once the forge has the issue.
class CreateIssueDialog extends ConsumerStatefulWidget {
  final String repoPath;
  final ForgeHost host;

  const CreateIssueDialog({
    super.key,
    required this.repoPath,
    required this.host,
  });

  @override
  ConsumerState<CreateIssueDialog> createState() => _CreateIssueDialogState();
}

class _CreateIssueDialogState extends ConsumerState<CreateIssueDialog> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _title.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  bool get _ready => !_busy && _title.text.trim().isNotEmpty;

  Future<void> _submit() async {
    final l = AppLocalizations.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final navigator = Navigator.of(context);
    final repoPath = widget.repoPath;
    final title = _title.text.trim();
    final body = _body.text;
    final toast = container.read(toastProvider.notifier);
    setState(() => _busy = true);
    final created = await runRepoForgeWrite<int>(
      container,
      l: l,
      repoPath: repoPath,
      server: widget.host.server,
      maybeSentText: l.ixMaybeCreated,
      maybeSent: () => container.invalidate(issuePanelProvider(repoPath)),
      write: (actions) => actions.createIssue(title: title, body: body),
      succeeded: (number) {
        container.invalidate(issuePanelProvider(repoPath));
        toast.show(
          l.ixCreated(number),
          kind: ToastKind.success,
          action: ToastAction(
            l.ixOpenIssue,
            () => container.read(issueTargetProvider.notifier).state = (
              repoPath: repoPath,
              number: number,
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
    openNewIssueInBrowser(container, l, widget.host);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final style = TextStyle(color: t.textPrimary, fontSize: 13);
    // Held open while the create is under way: closed then, the issue could
    // land with nothing on screen saying so.
    return PopScope(
      canPop: !_busy,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            key: const ValueKey('ix-new-title'),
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
            key: const ValueKey('ix-new-body'),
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
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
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
                child: Text(l.cprCreate),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
