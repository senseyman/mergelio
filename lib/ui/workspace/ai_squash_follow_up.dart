import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/ai/commit_prompt.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/repo_actions.dart';
import '../common/ai_message_dialog.dart';

/// Takes up a finished rebase's request for squashed commits' messages: the
/// local model writes each in turn, the user may cancel any one and write it
/// themselves or keep git's, and every changed message is applied in one go.
class AiSquashFollowUp extends ConsumerStatefulWidget {
  final String repoPath;
  final Widget child;
  const AiSquashFollowUp({
    super.key,
    required this.repoPath,
    required this.child,
  });

  @override
  ConsumerState<AiSquashFollowUp> createState() => _AiSquashFollowUpState();
}

class _AiSquashFollowUpState extends ConsumerState<AiSquashFollowUp> {
  ProviderSubscription<List<String>?>? _sub;
  var _running = false;

  @override
  void initState() {
    super.initState();
    _listen();
  }

  @override
  void didUpdateWidget(AiSquashFollowUp old) {
    super.didUpdateWidget(old);
    if (old.repoPath != widget.repoPath) _listen();
  }

  /// Fires at once too: a rebase may have finished while another repository
  /// was on screen.
  void _listen() {
    _sub?.close();
    _sub = ref.listenManual(
      aiSquashRequestProvider(widget.repoPath),
      (_, next) => _schedule(next),
      fireImmediately: true,
    );
  }

  void _schedule(List<String>? shas) {
    if (shas == null || _running) return;
    // A dialog cannot open while the tree is being built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _run(widget.repoPath, shas);
    });
  }

  Future<void> _run(String path, List<String> shas) async {
    if (_running) return;
    _running = true;
    ref.read(aiSquashRequestProvider(path).notifier).state = null;
    final actions = ref.read(repoActionsProvider(path));
    final changed = <String, String>{};
    try {
      for (var i = 0; i < shas.length; i++) {
        final current = (await actions.commitMessage(shas[i])).trim();
        if (!mounted) return;
        final message = await aiMessageForCommit(
          context,
          ref,
          path,
          shas[i],
          CommitContextKind.squashed,
          fallback: current,
          subtitle: AppLocalizations.of(context)
              .aiGenProgress(i + 1, shas.length, current.split('\n').first),
        );
        if (message != null && message.trim() != current) {
          changed[shas[i]] = message;
        }
      }
    } finally {
      _running = false;
    }
    if (changed.isNotEmpty) await actions.rewordCommits(changed);
  }

  @override
  void dispose() {
    _sub?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
