import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/conversation.dart';
import '../../domain/forge/forge_host.dart';
import '../../domain/forge/forge_server.dart';
import '../../domain/forge/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../../state/forge_actions.dart';
import '../../state/review.dart';
import '../common/forge_conversation.dart';
import '../common/markdown_view.dart';
import '../workspace/forge_presentation.dart';
import 'pull_request_actions.dart';
import '../common/forge_writes.dart';
import 'pull_request_composer.dart';
import '../../state/ci.dart';
import '../workspace/commit_checks.dart';
import '../../state/merge_prediction.dart';
import '../common/merge_forecast_text.dart';

/// What a review opened from a pull request shows above its commits: the
/// request itself, the CI jobs the forge reports for the commit on screen
/// (the first page of each source, up to a hundred), and the description as
/// it reads on the forge, then its conversation. The conversation is the only
/// part that writes, and only once the person has allowed forge actions.
///
/// Each part fails on its own: a forge that cannot be read costs this panel
/// its rows, never the diff below, which comes from local git.
class ReviewPullRequestPanel extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewPullRequest pullRequest;

  const ReviewPullRequestPanel({
    super.key,
    required this.target,
    required this.pullRequest,
  });

  /// The installation errors are worded for. The repository's own when it
  /// is known; otherwise the public service of the request's kind, which is
  /// what a request with no resolved host can only have come from.
  ForgeServer _server(ForgeHost? host) =>
      host?.server ??
      switch (pullRequest.kind) {
        ForgeKind.github => kGithubCloud,
        ForgeKind.gitlab => kGitlabCloud,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final pr = pullRequest;
    final repoPath = target.repoPath;
    final sectionsKey = (
      repoPath: repoPath,
      number: pr.number,
      head: target.head,
    );
    final sections = ref.watch(reviewPullRequestSectionsProvider(sectionsKey));
    void setSections(ReviewPullRequestSections next) =>
        ref
                .read(reviewPullRequestSectionsProvider(sectionsKey).notifier)
                .state =
            next;
    final host = ref.watch(forgeHostProvider(repoPath)).valueOrNull;
    final detail = ref.watch(
      pullRequestDetailProvider((
        repoPath: repoPath,
        number: pr.number,
        head: target.head,
      )),
    );
    // The same runs and jobs the commit's own Checks section lists, so a job
    // opens its log from here too.
    final checks = ref.watch(
      commitCiRunsProvider((repo: repoPath, sha: target.head)),
    );
    final server = _server(host);
    // Null data means the repository no longer resolves to a forge at all.
    // Saying there is no description or CI would then be a claim about the
    // request, when nothing about it could be read.
    final offForge = switch (detail) {
      AsyncData(value: null) => true,
      _ => false,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
          child: detail.when(
            loading: () => const _Spinner(),
            error: (e, _) => _Note(forgePanelMessage(e, l, server)),
            data: (d) => d == null
                ? _Note(l.rvPrNoForge)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Heading(
                        detail: d,
                        label: pr.label,
                        reviewedHead: target.head,
                        reviewedTarget: pr.targetBranch,
                        onOpen: host == null
                            ? null
                            : () => _open(context, ref, host),
                      ),
                      _MergeForecastLine(
                        repoPath: repoPath,
                        target: target.base,
                        head: target.head,
                        targetBranch: pr.targetBranch,
                      ),
                      PullRequestActionsRow(
                        detail: d,
                        pullRequestKey: (
                          repoPath: repoPath,
                          number: pr.number,
                          head: target.head,
                        ),
                        server: server,
                        label: pr.label,
                      ),
                    ],
                  ),
          ),
        ),
        if (!offForge) ...[
          _Toggle(
            // A count only once CI has answered: zero before then would
            // claim there are no jobs.
            label: switch (checks.valueOrNull) {
              final runs? => l.rvPrChecks(
                runs.fold(0, (n, r) => n + r.jobs.length),
              ),
              null => l.rvPrChecksTitle,
            },
            open: sections.checks,
            onTap: () => setSections((
              checks: !sections.checks,
              description: sections.description,
              conversation: sections.conversation,
            )),
            // Only where the forge's own CI failed: there is nothing here to
            // restart otherwise, and an outside app's check restarts there.
            trailing:
                checks.valueOrNull?.any(
                      (r) => r.jobs.any(
                        (j) => j.hasLog && j.state == CheckState.failure,
                      ),
                    ) ==
                    true
                ? RerunFailedChecksButton(
                    pullRequestKey: (
                      repoPath: repoPath,
                      number: pr.number,
                      head: target.head,
                    ),
                    server: server,
                  )
                : null,
          ),
          if (sections.checks)
            ...checks.when(
              loading: () => const [_Spinner()],
              error: (e, _) => [_Note(forgePanelMessage(e, l, server))],
              data: (runs) => runs == null || runs.isEmpty
                  ? [_Note(l.rvPrNoChecks)]
                  : [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(28, 0, 14, 6),
                        child: CiRunsList(
                          repoPath: repoPath,
                          sha: target.head,
                          runs: runs,
                        ),
                      ),
                    ],
            ),
          _Toggle(
            label: l.rvPrDescription,
            open: sections.description,
            onTap: () => setSections((
              checks: sections.checks,
              description: !sections.description,
              conversation: sections.conversation,
            )),
          ),
          if (sections.description)
            switch (detail) {
              AsyncData(:final value?) when value.body.trim().isNotEmpty =>
                MarkdownView(
                  text: value.body,
                  // A description is not a file in the repository, so relative
                  // links and images have nothing to resolve against and stay
                  // inert.
                  path: '',
                  scrollable: false,
                  padding: const EdgeInsets.fromLTRB(28, 2, 14, 8),
                ),
              AsyncData(value: _?) => _Note(l.rvPrNoDescription),
              // A failed or pending read already says so in the heading.
              _ => const SizedBox.shrink(),
            },
          ..._conversation(ref, l, sectionsKey, sections, setSections, server),
        ],
        Divider(height: 1, color: t.border),
      ],
    );
  }

  /// The conversation's toggle and, while open, its body. Read only while
  /// the section is open, so a review that never shows it costs no request;
  /// the provider keeps its answer when the section closes, so reopening
  /// shows it again without asking the forge.
  List<Widget> _conversation(
    WidgetRef ref,
    AppLocalizations l,
    PullRequestKey key,
    ReviewPullRequestSections sections,
    void Function(ReviewPullRequestSections) setSections,
    ForgeServer server,
  ) {
    final open = sections.conversation;
    final provider = pullRequestConversationProvider(key);
    final canWrite =
        open && forgeWriteBlockedText(ref, l, key.repoPath, server) == null;
    // Closed, a read already started is still watched, so the count appears
    // when it lands; watching one that was never started would start the
    // request the closed section is avoiding.
    final AsyncValue<Conversation?> conversation = open || ref.exists(provider)
        ? ref.watch(provider)
        : const AsyncLoading();
    return [
      _Toggle(
        // A count only once the forge has answered, as for CI.
        label: switch (conversation.valueOrNull) {
          final c? => l.convTitleCount(conversationCommentCount(c)),
          null => l.convTitle,
        },
        open: open,
        onTap: () => setSections((
          checks: sections.checks,
          description: sections.description,
          conversation: !open,
        )),
        // Offered only while the section shows, so refreshing never asks
        // the forge for something nobody is looking at.
        trailing: open
            ? IconButton(
                iconSize: 15,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 26,
                  height: 26,
                ),
                tooltip: l.convRefresh,
                icon: const Icon(Icons.refresh),
                // Held while a read is under way, which would only be
                // started again.
                onPressed: conversation.isLoading
                    ? null
                    : () {
                        ref.invalidate(provider);
                        // A check that failed — offline for a moment — is
                        // otherwise kept for the session, blocking writes.
                        final access = forgeWriteAccessProvider(key.repoPath);
                        if (ref.read(access).hasError) ref.invalidate(access);
                      },
              )
            : null,
      ),
      if (open)
        conversation.when(
          // A refresh keeps the last answer on screen until the new one
          // lands.
          skipLoadingOnRefresh: true,
          loading: () => const _Spinner(),
          error: (e, _) => _Note(forgePanelMessage(e, l, server)),
          data: (c) => c == null
              ? const SizedBox.shrink()
              : ForgeConversationList(
                  conversation: c,
                  padding: const EdgeInsets.fromLTRB(28, 2, 14, 8),
                  // Offered only where a reply could be sent; when writing
                  // is blocked the composer below says why.
                  onReply: canWrite
                      ? (thread, body) => runForgeWrite(
                          ref,
                          l: l,
                          key: key,
                          server: server,
                          done: (_) => l.fwReplied,
                          write: (a) =>
                              a.replyToThread(key.number, thread.id, body),
                        )
                      : null,
                ),
        ),
      // Outside the conversation's own states, so a refresh that fails
      // does not take a comment being written down with the list. Left out
      // only once the repository is known not to be on a forge.
      if (open && !(conversation is AsyncData && conversation.value == null))
        PullRequestComposer(pullRequestKey: key, server: server),
    ];
  }

  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    ForgeHost host,
  ) async {
    final l = AppLocalizations.of(context);
    final toast = ref.read(toastProvider.notifier);
    // Built from the locally resolved host and the number, never from a URL
    // the forge sent back.
    final opened = await ref.read(forgeLaunchUrlProvider)(
      pullRequestWebUrl(host, pullRequest.number),
    );
    if (!opened) {
      toast.show(
        host.kind == ForgeKind.gitlab
            ? l.forgeCouldNotOpenMr
            : l.forgeCouldNotOpenPr,
        kind: ToastKind.error,
      );
    }
  }
}

class _Heading extends StatelessWidget {
  final PullRequestDetail detail;
  final String label;
  final String reviewedHead;

  /// The branch the review's base was fetched from.
  final String reviewedTarget;
  final VoidCallback? onOpen;

  const _Heading({
    required this.detail,
    required this.label,
    required this.reviewedHead,
    required this.reviewedTarget,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final pr = detail.request;
    final (stateLabel, stateColor) = switch (pr.state) {
      PullRequestState.open => (l.rvPrStateOpen, t.success),
      PullRequestState.draft => (l.rvPrStateDraft, t.textMuted),
      PullRequestState.merged => (l.rvPrStateMerged, t.accent),
      PullRequestState.closed => (l.rvPrStateClosed, t.danger),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                border: Border.all(color: stateColor),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                stateLabel,
                style: TextStyle(color: stateColor, fontSize: 11),
              ),
            ),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: t.textMuted, fontSize: 13)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                pr.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: t.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 12,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '${pr.author.shown} · ${pr.sourceBranch} → ${pr.targetBranch}',
              style: TextStyle(color: t.textFaint, fontSize: 11.5),
            ),
            if (onOpen != null)
              Semantics(
                button: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(5),
                  onTap: onOpen,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.open_in_new, size: 13, color: t.accent),
                      const SizedBox(width: 4),
                      Text(
                        l.forgeOpenInBrowser,
                        style: TextStyle(color: t.accent, fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        // The diff, the commits and the CI below all describe the commit
        // fetched when the review opened; a request pushed to since has moved
        // on from it.
        if (pr.headSha != reviewedHead) _Warning(l.rvPrHeadMoved),
        // Retargeted since the sidebar listed it: the diff is read against a
        // branch the request no longer asks to merge into.
        if (pr.targetBranch != reviewedTarget)
          _Warning(l.rvPrRetargeted(pr.targetBranch, reviewedTarget)),
      ],
    );
  }
}

class _Toggle extends StatelessWidget {
  final String label;
  final bool open;
  final VoidCallback onTap;

  /// Shown at the end of the row, outside the toggle itself so its own tap
  /// and its own semantics stay separate from the section's.
  final Widget? trailing;
  const _Toggle({
    required this.label,
    required this.open,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    // Merged rather than replaced, so the ink well's own focus and tap stay
    // on the one node the label and state are announced from.
    final toggle = MergeSemantics(
      child: Semantics(
        button: true,
        toggled: open,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 14, 4),
            child: Row(
              children: [
                Icon(
                  open ? Icons.expand_more : Icons.chevron_right,
                  size: 16,
                  color: t.textFaint,
                ),
                const SizedBox(width: 2),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: t.textFaint,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final trailing = this.trailing;
    if (trailing == null) return toggle;
    return Row(
      children: [
        Expanded(child: toggle),
        Padding(padding: const EdgeInsets.only(right: 8), child: trailing),
      ],
    );
  }
}

class _Warning extends StatelessWidget {
  final String text;
  const _Warning(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Text(
      text,
      style: TextStyle(color: context.tokens.warning, fontSize: 12),
    ),
  );
}

class _Note extends StatelessWidget {
  final String text;
  const _Note(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
    child: Text(
      text,
      style: TextStyle(color: context.tokens.textMuted, fontSize: 12),
    ),
  );
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(8),
    child: Center(
      child: SizedBox(
        width: 14,
        height: 14,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );
}

/// Whether the reviewed head merges cleanly into the target, worked out with
/// the two commits the review already has. Absent until it answers, on a git
/// too old to predict, and when git will not merge the two.
class _MergeForecastLine extends ConsumerWidget {
  final String repoPath;
  final String target;
  final String head;
  final String targetBranch;

  const _MergeForecastLine({
    required this.repoPath,
    required this.target,
    required this.head,
    required this.targetBranch,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prediction = ref
        .watch(
          reviewMergeForecastProvider((
            repo: repoPath,
            target: target,
            head: head,
          )),
        )
        .valueOrNull;
    if (prediction == null) return const SizedBox.shrink();
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final clean = prediction.clean;
    final text = clean
        ? l.cpReviewClean(targetBranch)
        : l.cpReviewConflicts(targetBranch, prediction.conflicts.length);
    final line = Row(
      children: [
        Icon(
          clean ? Icons.check_circle_outline : Icons.call_merge,
          size: 13,
          color: clean ? t.success : t.warning,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: t.textMuted, fontSize: 12),
          ),
        ),
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: clean
          ? line
          : Tooltip(
              message: [
                ...prediction.conflicts.take(kForecastFilesShown),
                if (prediction.conflicts.length > kForecastFilesShown)
                  l.cpMoreFiles(
                    prediction.conflicts.length - kForecastFilesShown,
                  ),
              ].join('\n'),
              child: line,
            ),
    );
  }
}
