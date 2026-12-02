import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/forge/forge_host.dart';
import '../../domain/forge/forge_error.dart';
import '../../domain/forge/review_comments.dart';
import '../../domain/git/diff.dart';
import '../../domain/git/git_providers.dart';
import '../../domain/git/git_writer.dart';
import '../../domain/git/models.dart';
import '../../domain/git/review.dart';
import '../../domain/text_tabs.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/diff_target.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../../state/graph_selection.dart';
import '../../state/review.dart';
import '../../state/review_comments.dart';
import '../common/dialogs.dart';
import '../diff/line_selection.dart';
import '../diff/syntax_style.dart';
import '../insight/file_insight_dialog.dart';
import '../insight/line_history_dialog.dart';
import '../workspace/forge_presentation.dart';
import 'pull_request_panel.dart';
import 'review_line_comments.dart';
import 'review_picker.dart';

final _codeStyle = AppFonts.mns(size: 12, height: 1.35);

/// A branch review in the centre column: base and head, which way the diff is
/// read, the commits head brings, and every changed file's diff in one scroll,
/// each file collapsible and markable as viewed. Read-only throughout — a file
/// opens in the diff sheet for the split view and whole-file reading.
class ReviewView extends ConsumerStatefulWidget {
  const ReviewView({super.key});

  @override
  ConsumerState<ReviewView> createState() => _ReviewViewState();
}

class _ReviewViewState extends ConsumerState<ReviewView> {
  /// The reader's own expand/collapse per path. Absent means the default
  /// applies — see [reviewFileExpanded].
  final _choice = <String, bool>{};

  /// Files whose card has scrolled near the viewport. A diff is read only
  /// once its file is here, so a wide review costs what the reader looks at.
  final _seen = <String>{};
  bool _commitsOpen = true;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final target = ref.watch(reviewTargetProvider);
    if (target == null) return const SizedBox.shrink();

    // A different pair is a different review; choices made on the old one
    // say nothing about this one.
    ref.listen(reviewTargetProvider, (prev, next) {
      if (prev != next) {
        setState(() {
          _choice.clear();
          _seen.clear();
        });
        // Lines picked in the old review name lines of another diff. A
        // comment being written is not dropped: it is kept per request and
        // shows again when the review reads that diff again.
        ref.read(reviewLineSelectionProvider.notifier).state = null;
      }
    });

    final summary = ref.watch(reviewSummaryProvider(target));
    return Container(
      color: t.bgPanel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(target: target),
          _ModeBar(target: target, summary: summary.valueOrNull),
          PendingReviewBar(target: target, summary: summary.valueOrNull),
          Expanded(
            child: summary.when(
              skipLoadingOnReload: true,
              loading: () => const Center(
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              error: (e, _) => _Message(l.rvCouldNotRead),
              data: (s) => _body(target, s),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(ReviewTarget target, ReviewSummary s) {
    final l = AppLocalizations.of(context);
    final from = s.fromRev;
    final marks = ref.watch(reviewViewedProvider(target));
    var commenting = reviewCommenting(ref, l, target, s);
    final whyNot = commenting == null
        ? commentingUnavailableText(ref, l, target, s)
        : null;
    if (commenting != null) {
      final pending = ref.watch(pendingReviewProvider(commenting.key));
      // Comments pending on another diff are sent or dropped first: one
      // review is about one diff.
      if (pending != null &&
          (pending.moved || pending.diff != commenting.diff)) {
        commenting = null;
      }
    }
    // Choices for files no longer in the review — head moved past them — say
    // nothing now.
    final paths = {for (final f in s.files) f.change.path};
    _choice.removeWhere((p, _) => !paths.contains(p));
    _seen.removeWhere((p) => !paths.contains(p));
    var adds = 0, dels = 0, viewedCount = 0;
    for (final f in s.files) {
      adds += f.adds;
      dels += f.dels;
      if (isViewed(marks, f.change.path, f.fingerprint)) viewedCount++;
    }

    // A drag that picks lines ends wherever the pointer is let go, on a line
    // or not.
    void endDrag(PointerEvent _) {
      if (ref.read(reviewLineDraggingProvider)) {
        ref.read(reviewLineDraggingProvider.notifier).state = false;
      }
    }

    return Listener(
      onPointerUp: endDrag,
      onPointerCancel: endDrag,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _Summary(
              target: target,
              summary: s,
              adds: adds,
              dels: dels,
              viewed: viewedCount,
              onCollapseAll: () => setState(() {
                for (final p in paths) {
                  _choice[p] = false;
                }
              }),
              onExpandAll: () => setState(() {
                for (final p in paths) {
                  _choice[p] = true;
                }
              }),
            ),
          ),
          if (target.pullRequest case final pr?)
            SliverToBoxAdapter(
              child: ReviewPullRequestPanel(target: target, pullRequest: pr),
            ),
          if (from == null)
            SliverToBoxAdapter(child: _NoMergeBase(target: target)),
          // The commits are the half of the answer that needs no merge base.
          SliverToBoxAdapter(
            child: _Commits(
              summary: s,
              open: _commitsOpen,
              onToggle: () => setState(() => _commitsOpen = !_commitsOpen),
            ),
          ),
          if (from != null) ...[
            SliverToBoxAdapter(child: _SectionLabel(l.rvFiles)),
            if (whyNot != null)
              SliverToBoxAdapter(child: CommentingUnavailableNote(whyNot)),
            if (s.files.isEmpty)
              SliverToBoxAdapter(child: _Message(l.rvNoChanges))
            else
              for (final f in s.files)
                _FileSliver(
                  key: ValueKey(f.change.path),
                  target: target,
                  file: f,
                  fromRev: from,
                  headRev: s.headSha,
                  commenting: commenting,
                  seen: _seen.contains(f.change.path),
                  onSeen: () {
                    if (mounted && _seen.add(f.change.path)) setState(() {});
                  },
                  viewed: isViewed(marks, f.change.path, f.fingerprint),
                  choice: _choice[f.change.path],
                  onToggle: (expanded) =>
                      setState(() => _choice[f.change.path] = !expanded),
                  onViewed: () {
                    ref
                        .read(reviewViewedProvider(target).notifier)
                        .toggle(f.change.path, f.fingerprint);
                    // Ticking puts the file away; unticking brings it back.
                    // Either way the default now decides, not an older click.
                    setState(() => _choice.remove(f.change.path));
                  },
                ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

/// Title bar: the two sides, swap, change, close.
class _Header extends ConsumerWidget {
  final ReviewTarget target;
  const _Header({required this.target});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    void set(ReviewTarget? next) =>
        ref.read(reviewTargetProvider.notifier).state = next;

    Widget pill(String label, String tooltip) => Flexible(
      child: Tooltip(
        message: tooltip,
        child: InkWell(
          borderRadius: BorderRadius.circular(5),
          onTap: () async {
            final next = await showReviewPicker(
              context,
              ref,
              repoPath: target.repoPath,
              initial: target,
            );
            if (next != null) set(next);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: t.bgElevated,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: t.border),
            ),
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: t.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );

    return Container(
      height: 38,
      padding: const EdgeInsets.only(left: 14, right: 4),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.border)),
      ),
      child: Row(
        children: [
          Text(
            l.rvTitle,
            style: TextStyle(
              color: t.textFaint,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(width: 12),
          pill(target.baseLabel, l.rvBase),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.arrow_back, size: 13, color: t.textFaint),
          ),
          pill(target.headLabel, l.rvHead),
          const Spacer(),
          IconButton(
            iconSize: 15,
            tooltip: l.rvSwap,
            icon: const Icon(Icons.swap_horiz),
            onPressed: () => set(target.swapped),
          ),
          IconButton(
            iconSize: 15,
            tooltip: l.close,
            icon: const Icon(Icons.close),
            onPressed: () => set(null),
          ),
        ],
      ),
    );
  }
}

/// Which diff is on screen, spelled out, plus the export and pull request
/// actions.
class _ModeBar extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewSummary? summary;
  const _ModeBar({required this.target, required this.summary});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final pr = ref.watch(reviewPrQueryProvider(target)).valueOrNull;
    final caption = target.threeDot
        ? l.rvThreeDotCaption(target.range, target.headLabel, target.baseLabel)
        : l.rvTwoDotCaption(target.range, target.baseLabel, target.headLabel);

    // Each half gives way to the other on a narrow column rather than pushing
    // the toggle past the edge.
    Widget seg(String label, bool on, bool threeDot) => Flexible(
      child: InkWell(
        onTap: on
            ? null
            : () => ref.read(reviewTargetProvider.notifier).state = target
                  .withThreeDot(threeDot),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          color: on ? t.active : null,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: on ? t.textPrimary : t.textFaint,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: t.border),
                  borderRadius: BorderRadius.circular(6),
                ),
                clipBehavior: Clip.antiAlias,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    seg(l.rvModeThreeDot, target.threeDot, true),
                    seg(l.rvModeTwoDot, !target.threeDot, false),
                  ],
                ),
              ),
              _ExportButton(target: target, summary: summary),
              if (pr != null) _PrButton(repoPath: target.repoPath, query: pr),
            ],
          ),
          const SizedBox(height: 6),
          Text(caption, style: TextStyle(color: t.textMuted, fontSize: 11.5)),
        ],
      ),
    );
  }
}

class _ExportButton extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewSummary? summary;
  const _ExportButton({required this.target, required this.summary});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final s = summary;
    // Patches are head's commits over base; with none there is nothing to
    // write.
    final enabled = s != null && s.counts.ahead > 0;
    return PopupMenuButton<void>(
      enabled: enabled,
      tooltip: l.rvExport,
      itemBuilder: (_) => [
        PopupMenuItem(
          height: 34,
          onTap: () => _save(context, ref, s!),
          child: Text(l.rvSavePatches, style: const TextStyle(fontSize: 13)),
        ),
        PopupMenuItem(
          height: 34,
          onTap: () => _copy(ref, l, s!),
          child: Text(l.rvCopyPatch, style: const TextStyle(fontSize: 13)),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.ios_share,
              size: 13,
              color: enabled ? t.textMuted : t.textFaint,
            ),
            const SizedBox(width: 4),
            Text(
              l.rvExport,
              style: TextStyle(
                color: enabled ? t.textMuted : t.textFaint,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  GitWriter _writer(WidgetRef ref) =>
      GitWriter(ref.read(gitServiceProvider), target.repoPath);

  Future<void> _save(
    BuildContext context,
    WidgetRef ref,
    ReviewSummary s,
  ) async {
    final l = AppLocalizations.of(context);
    final toast = ref.read(toastProvider.notifier);
    final dir = await getDirectoryPath();
    if (dir == null) return;
    try {
      final files = await _writer(ref)
          .formatPatchToDir(s.baseSha, s.headSha, dir);
      toast.show(l.rvPatchesSaved(files.length, dir), kind: ToastKind.success);
    } catch (e) {
      toast.show(l.rvExportFailed, description: '$e', kind: ToastKind.error);
    }
  }

  Future<void> _copy(WidgetRef ref, AppLocalizations l, ReviewSummary s) async {
    final toast = ref.read(toastProvider.notifier);
    try {
      final text = await _writer(ref).formatPatch(s.baseSha, s.headSha);
      await Clipboard.setData(ClipboardData(text: text));
      toast.show(l.rvPatchCopied, kind: ToastKind.success);
    } catch (e) {
      toast.show(l.rvExportFailed, description: '$e', kind: ToastKind.error);
    }
  }
}

/// Opens the pull request for this review. The forge is asked only on a
/// press, so opening a review sends nothing anywhere.
class _PrButton extends ConsumerStatefulWidget {
  final String repoPath;
  final ReviewPrQuery query;
  const _PrButton({required this.repoPath, required this.query});

  @override
  ConsumerState<_PrButton> createState() => _PrButtonState();
}

class _PrButtonState extends ConsumerState<_PrButton> {
  bool _busy = false;

  Future<void> _open() async {
    final l = AppLocalizations.of(context);
    final toast = ref.read(toastProvider.notifier);
    final q = widget.query;
    final gitlab = q.host.kind == ForgeKind.gitlab;
    setState(() => _busy = true);
    try {
      final forge = await ref.read(forgeProvider(widget.repoPath).future);
      final pr = forge == null ? null : await lookUpReviewPullRequest(forge, q);
      if (pr == null) {
        toast.show(gitlab ? l.rvNoOpenMr(q.head) : l.rvNoOpenPr(q.head));
        return;
      }
      // Built from the locally resolved host and a plain number, never from
      // a URL the forge sent back.
      final opened = await ref.read(forgeLaunchUrlProvider)(
        pullRequestWebUrl(q.host, pr.number),
      );
      if (!opened) {
        toast.show(
          gitlab ? l.forgeCouldNotOpenMr : l.forgeCouldNotOpenPr,
          kind: ToastKind.error,
        );
      }
    } on ForgeError catch (e) {
      toast.show(
        gitlab ? l.rvMrLookupFailed : l.rvPrLookupFailed,
        description: forgePanelMessage(e, l, q.host.server),
        kind: ToastKind.error,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final gitlab = widget.query.host.kind == ForgeKind.gitlab;
    return InkWell(
      borderRadius: BorderRadius.circular(5),
      onTap: _busy ? null : _open,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.open_in_new, size: 13, color: t.accent),
            const SizedBox(width: 4),
            Text(
              gitlab ? l.rvOpenMr : l.rvOpenPr,
              style: TextStyle(color: t.accent, fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ahead/behind, size of the change, and progress through it.
class _Summary extends StatelessWidget {
  final ReviewTarget target;
  final ReviewSummary summary;
  final int adds;
  final int dels;
  final int viewed;
  final VoidCallback onCollapseAll;
  final VoidCallback onExpandAll;
  const _Summary({
    required this.target,
    required this.summary,
    required this.adds,
    required this.dels,
    required this.viewed,
    required this.onCollapseAll,
    required this.onExpandAll,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final muted = TextStyle(color: t.textMuted, fontSize: 12);
    Widget link(String label, VoidCallback onTap) => InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Text(label, style: TextStyle(color: t.accent, fontSize: 12)),
      ),
    );
    final files = summary.files.length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 10, 4),
      child: Wrap(
        spacing: 12,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            l.rvAheadBehind(
              target.headLabel,
              summary.counts.ahead,
              summary.counts.behind,
              target.baseLabel,
            ),
            style: TextStyle(
              color: t.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (summary.fromRev != null) ...[
            Text(l.rvFileCount(files), style: muted),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '+$adds',
                    style: TextStyle(color: t.success),
                  ),
                  const TextSpan(text: '  '),
                  TextSpan(
                    text: '−$dels',
                    style: TextStyle(color: t.danger),
                  ),
                ],
              ),
              style: const TextStyle(fontSize: 12),
            ),
            if (files > 0) ...[
              Text(l.rvViewedCount(viewed, files), style: muted),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  link(l.rvCollapseAll, onCollapseAll),
                  link(l.rvExpandAll, onExpandAll),
                ],
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _NoMergeBase extends ConsumerWidget {
  final ReviewTarget target;
  const _NoMergeBase({required this.target});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.rvNoMergeBase(target.baseLabel, target.headLabel),
            style: TextStyle(color: t.textMuted, fontSize: 12.5),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => ref.read(reviewTargetProvider.notifier).state =
                target.withThreeDot(false),
            child: Text(l.rvUseTwoDot),
          ),
        ],
      ),
    );
  }
}

class _Commits extends ConsumerWidget {
  final ReviewSummary summary;
  final bool open;
  final VoidCallback onToggle;
  const _Commits({
    required this.summary,
    required this.open,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final commits = summary.commits;
    final selected = ref.watch(selectedCommitProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: onToggle,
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
                Text(
                  l.rvCommits(commits.length),
                  style: TextStyle(
                    color: t.textFaint,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (open) ...[
          if (commits.isEmpty) _Message(l.rvNoCommits),
          for (final c in commits)
            InkWell(
              onTap: () =>
                  ref.read(selectedCommitProvider.notifier).state = c.sha,
              child: Container(
                color: selected == c.sha ? t.active : null,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 3,
                ),
                child: Row(
                  children: [
                    Text(
                      c.sha.substring(0, 7),
                      style: _codeStyle.copyWith(
                        color: t.textFaint,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        c.message,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: t.textPrimary, fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      flex: 0,
                      child: Text(
                        c.author,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: t.textFaint, fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (summary.commitsTruncated)
            _Message(l.rvCommitsTruncated(commits.length)),
        ],
      ],
    );
  }
}

/// One file of the review: its header, and when expanded its diff. The diff
/// is read only once the card has come near the viewport and is open, and its
/// lines are built only as they scroll into view.
/// Each hunk's line anchors, worked out once per diff read.
final _anchorCache = Expando<List<List<DiffAnchor>>>();

List<List<DiffAnchor>> _anchorsOf(FileDiff d) =>
    _anchorCache[d] ??= [for (final h in d.hunks) hunkAnchors(h)];

class _FileSliver extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewFile file;
  final String fromRev;
  final String headRev;

  /// Where line comments on this file go, or null when it takes none.
  final ReviewCommenting? commenting;
  final bool seen;
  final VoidCallback onSeen;
  final bool viewed;
  final bool? choice;
  final void Function(bool expanded) onToggle;
  final VoidCallback onViewed;

  const _FileSliver({
    super.key,
    required this.target,
    required this.file,
    required this.fromRev,
    required this.headRev,
    required this.commenting,
    required this.seen,
    required this.onSeen,
    required this.viewed,
    required this.choice,
    required this.onToggle,
    required this.onViewed,
  });

  CommitFileChange get _change => file.change;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final expanded = reviewFileExpanded(
      choice: choice,
      viewed: viewed,
      lineCount: file.lines,
    );
    final large = !expanded && choice == null && !viewed && file.lines > 0;
    final AsyncValue<FileDiff?>? diff = expanded && seen
        ? ref.watch(
            reviewFileDiffProvider((
              repoPath: target.repoPath,
              from: fromRev,
              to: headRev,
              path: _change.path,
              origPath: _change.origPath,
            )),
          )
        : null;

    Widget? body;
    if (expanded && !seen) {
      body = SliverToBoxAdapter(child: _SeenMarker(onSeen: onSeen));
    } else if (diff != null) {
      body = diff.when(
        loading: () => const SliverToBoxAdapter(child: _Spinner()),
        error: (_, _) => SliverToBoxAdapter(
          child: _CouldNotRead(target, file, fromRev, headRev),
        ),
        data: (d) {
          if (d == null) {
            return SliverToBoxAdapter(
              child: _CouldNotRead(target, file, fromRev, headRev),
            );
          }
          // Binary, LFS, or a pure rename / mode change.
          if (d.hunks.isEmpty) {
            return SliverToBoxAdapter(
              child: _Message(
                d.binary || d.lfs != null ? l.rvBinary : l.rvNoContentChange,
              ),
            );
          }
          final c = commenting;
          if (c != null) return _commentableRows(context, ref, d, c);
          // Row i is a hunk header or one of its lines; [starts] is where each
          // hunk's header sits, so no row objects are made up front.
          final starts = <int>[];
          var n = 0;
          for (final h in d.hunks) {
            starts.add(n);
            n += 1 + h.lines.length;
          }
          return SliverList.builder(
            itemCount: n,
            itemBuilder: (context, i) {
              var h = starts.length - 1;
              while (starts[h] > i) {
                h--;
              }
              final hunk = d.hunks[h];
              final at = i - starts[h];
              if (at == 0) return _HunkHeader(hunk.header);
              final line = hunk.lines[at - 1];
              return _LineView(
                line: line,
                onMenu: (pos) => _lineMenu(context, ref, pos, line),
              );
            },
          );
        },
      );
    }

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: _FileHeader(
            target: target,
            file: file,
            fromRev: fromRev,
            headRev: headRev,
            expanded: expanded,
            viewed: viewed,
            onToggle: () => onToggle(expanded),
            onViewed: onViewed,
          ),
        ),
        if (large)
          SliverToBoxAdapter(child: _Message(l.rvLargeDiff(file.lines))),
        ?body,
      ],
    );
  }

  /// The diff with the rows line comments add: under a line, the pending
  /// comments ending there, the comment being written there, or the button
  /// that starts one on the lines picked out.
  ///
  /// Built row by row as the list asks, as the plain diff is: only the few
  /// added rows are made up front.
  Widget _commentableRows(
    BuildContext context,
    WidgetRef ref,
    FileDiff d,
    ReviewCommenting c,
  ) {
    final l = AppLocalizations.of(context);
    final path = _change.path;
    final pending = ref.watch(pendingReviewProvider(c.key));
    // Only which lines the editor is on, and only on this diff: its text
    // changes on every key and is the editor's own business.
    final editingLines = ref.watch(
      reviewCommentEditorProvider(c.key)
          .select((e) => e != null && e.diff == c.diff ? e.lines : null),
    );
    // Not read mid-drag: the button would chase the pointer, and every
    // line crossed would rebuild the whole file.
    final picked = ref.watch(reviewLineDraggingProvider)
        ? null
        : ref.watch(reviewLineSelectionProvider);
    final anchors = _anchorsOf(d);

    // Row r of the plain diff is a hunk header or one of its lines; [starts]
    // is where each hunk's header sits.
    final starts = <int>[];
    var n = 0;
    for (final h in d.hunks) {
      starts.add(n);
      n += 1 + h.lines.length;
    }
    (int, int) locate(int r) {
      var h = starts.length - 1;
      while (starts[h] > r) {
        h--;
      }
      return (h, r - starts[h]);
    }

    bool inDiff(DiffLineSelection s) =>
        s.path == path &&
        s.hunkIndex < d.hunks.length &&
        s.end < d.hunks[s.hunkIndex].lines.length;

    // Rows added after a line of the plain diff, in the order they show.
    final added = <(int, Key, Widget Function(BuildContext))>[];
    void after(int h, int i, Key key, Widget Function(BuildContext) build) =>
        added.add((starts[h] + 1 + i, key, build));
    for (final draft in pending?.comments ?? const <DraftComment>[]) {
      if (draft.path != path) continue;
      for (var h = 0; h < anchors.length; h++) {
        final i = anchors[h].indexOf(draft.end);
        if (i < 0) continue;
        after(
          h,
          i,
          ValueKey(('rc-draft', draft.id)),
          (_) =>
              PendingCommentCard(reviewKey: c.key, diff: c.diff, draft: draft),
        );
        break;
      }
    }
    if (editingLines != null && inDiff(editingLines)) {
      final sel = editingLines;
      final h = sel.hunkIndex;
      final start = anchors[h][sel.start];
      final end = anchors[h][sel.end];
      after(
        h,
        sel.end,
        const ValueKey('rc-editor'),
        (context) => Consumer(
          builder: (context, ref, _) {
            // Read, not watched: the editor keeps its own text once built,
            // and is rebuilt only when it moves to other lines.
            final editing = ref.read(reviewCommentEditorProvider(c.key));
            if (editing == null) return const SizedBox.shrink();
            return LineCommentEditor(
              key: ValueKey(('rc-editor', h, sel.start, sel.end)),
              reviewKey: c.key,
              editing: editing,
              title: commentLinesLabel(l, start, end),
              saveLabel: l.rcAddToReview,
              onSave: (body) {
                ref
                    .read(pendingReviewProvider(c.key).notifier)
                    .add(
                      c.diff,
                      path: path,
                      oldPath: _change.origPath,
                      start: start,
                      end: end,
                      body: body,
                    );
                ref.read(reviewLineSelectionProvider.notifier).state = null;
              },
            );
          },
        ),
      );
    }
    // The button for lines picked elsewhere; on the editor's own lines the
    // editor is already there.
    if (picked != null &&
        inDiff(picked) &&
        !(editingLines != null &&
            editingLines.hunkIndex == picked.hunkIndex &&
            editingLines.end == picked.end)) {
      final sel = picked;
      final h = sel.hunkIndex;
      after(
        h,
        sel.end,
        const ValueKey('rc-pick'),
        (_) => CommentSelectionBar(
          commenting: c,
          selection: sel,
          label: commentLinesLabel(
            l,
            anchors[h][sel.start],
            anchors[h][sel.end],
          ),
        ),
      );
    }
    // Stable: rows added after the same line keep the order given.
    final order = [for (var k = 0; k < added.length; k++) k]
      ..sort((a, b) {
        final c = added[a].$1.compareTo(added[b].$1);
        return c != 0 ? c : a.compareTo(b);
      });
    final extra = [for (final k in order) added[k]];
    // The k-th added row sits right after its line and the k rows added
    // before it.
    int addedAt(int k) => extra[k].$1 + k + 1;
    int rowAt(int r) {
      var before = 0;
      while (before < extra.length && extra[before].$1 < r) {
        before++;
      }
      return r + before;
    }

    Key rowKey(int r) {
      final (h, at) = locate(r);
      return at == 0
          ? ValueKey(('rc-hunk', h))
          : ValueKey(('rc-line', h, at - 1));
    }

    Widget row(BuildContext context, int r) {
      final (h, at) = locate(r);
      if (at == 0) return _HunkHeader(d.hunks[h].header);
      final li = at - 1;
      final line = d.hunks[h].lines[li];
      return Consumer(
        builder: (context, ref, _) => _LineView(
          line: line,
          selected: ref.watch(
            reviewLineSelectionProvider.select(
              (s) => s?.covers(path, h, li) ?? false,
            ),
          ),
          gutter: (child) => LineSelectHandle(
            path: path,
            hunkIndex: h,
            lineIndex: li,
            selection: reviewLineSelectionProvider,
            dragging: reviewLineDraggingProvider,
            child: child,
          ),
          onMenu: (pos) => _lineMenu(context, ref, pos, line, comment: (h, li)),
        ),
      );
    }

    // Every row is keyed, and found by key when rows before it come or go,
    // so the editor and its focus stay with their row rather than with an
    // index.
    return SliverList.builder(
      itemCount: n + extra.length,
      findChildIndexCallback: (key) {
        for (var k = 0; k < extra.length; k++) {
          if (extra[k].$2 == key) return addedAt(k);
        }
        if (key case ValueKey(value: ('rc-hunk', final int h))
            when h < starts.length) {
          return rowAt(starts[h]);
        }
        if (key case ValueKey(value: ('rc-line', final int h, final int i))
            when h < d.hunks.length && i < d.hunks[h].lines.length) {
          return rowAt(starts[h] + 1 + i);
        }
        return null;
      },
      itemBuilder: (context, i) {
        var k = 0;
        var r = i;
        for (; k < extra.length; k++) {
          final at = addedAt(k);
          if (at == i) {
            return KeyedSubtree(key: extra[k].$2, child: extra[k].$3(context));
          }
          if (at > i) break;
          r--;
        }
        return KeyedSubtree(key: rowKey(r), child: row(context, r));
      },
    );
  }

  void _lineMenu(
    BuildContext context,
    WidgetRef ref,
    Offset at,
    DiffLine line, {
    (int, int)? comment,
  }) {
    final l = AppLocalizations.of(context);
    final path = _change.path;
    final anchor = lineHistoryAnchor(
      line,
      path: _change.path,
      oldPath: _change.origPath,
      headRev: headRev,
      fromRev: fromRev,
    );
    if (anchor == null && comment == null) return;
    showContextMenu<void>(
      context: context,
      position: at,
      items: [
        if (comment case (final h, final i))
          PopupMenuItem(
            height: 34,
            onTap: () async {
              final c = commenting;
              if (c == null) return;
              final container = ProviderScope.containerOf(
                context,
                listen: false,
              );
              final sel = DiffLineSelection(
                path: path,
                hunkIndex: h,
                anchor: i,
                focus: i,
              );
              // Picked too, as the gutter would: the line shows as the one
              // commented on, and no other run keeps its button.
              if (await openCommentEditor(
                context,
                c.key,
                CommentEditing.lines(c.diff, sel),
              )) {
                container.read(reviewLineSelectionProvider.notifier).state =
                    sel;
              }
            },
            child: Text(
              l.rcCommentThisLine,
              style: const TextStyle(fontSize: 13),
            ),
          ),
        if (anchor != null)
          PopupMenuItem(
            height: 34,
            onTap: () => showLineHistory(
              context,
              repoPath: target.repoPath,
              path: anchor.path,
              start: anchor.line,
              end: anchor.line,
              rev: anchor.rev,
            ),
            child: Text(l.lhLineHistory, style: const TextStyle(fontSize: 13)),
          ),
      ],
    );
  }
}

/// Reports, once, that the card it sits in has come within a screen of the
/// viewport. Measured against the scroll position rather than inferred from
/// being built: every card's header and this marker are laid out whether on
/// screen or not.
class _SeenMarker extends StatefulWidget {
  final VoidCallback onSeen;
  const _SeenMarker({required this.onSeen});

  @override
  State<_SeenMarker> createState() => _SeenMarkerState();
}

class _SeenMarkerState extends State<_SeenMarker> {
  ScrollPosition? _position;
  bool _done = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = Scrollable.maybeOf(context)?.position;
    if (next != _position) {
      _position?.removeListener(_check);
      _position = next?..addListener(_check);
    }
    // After layout, when there is a box to measure.
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (_done || !mounted) return;
    final box = context.findRenderObject();
    final position = _position;
    if (box is! RenderBox || !box.hasSize || position == null) return;
    final viewport = RenderAbstractViewport.maybeOf(box);
    if (viewport == null) return;
    // The scroll offset that would put this marker at the top of the view.
    final at = viewport.getOffsetToReveal(box, 0).offset;
    final view = position.viewportDimension;
    final near =
        at < position.pixels + 2 * view &&
        at + box.size.height > position.pixels - view;
    if (!near) return;
    _done = true;
    _position?.removeListener(_check);
    widget.onSeen();
  }

  // Off screen by definition until it reports; a spinner here would animate
  // for nothing.
  @override
  Widget build(BuildContext context) => const SizedBox(height: 34);
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(10),
    child: Center(
      child: SizedBox(
        width: 14,
        height: 14,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );
}

/// A file listed as changed whose diff could not be read here. The diff sheet
/// reads it its own way and renders binary content, so it is offered instead
/// of an empty card.
class _CouldNotRead extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewFile file;
  final String fromRev;
  final String headRev;
  const _CouldNotRead(this.target, this.file, this.fromRev, this.headRev);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
      child: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            l.rvCouldNotReadFile,
            style: TextStyle(color: t.textMuted, fontSize: 12),
          ),
          TextButton(
            onPressed: () => ref.read(diffTargetProvider.notifier).state =
                reviewDiffTarget(target, file.change, fromRev, headRev),
            child: Text(l.rvOpenInDiff),
          ),
        ],
      ),
    );
  }
}

/// [change] of a review opened in the diff sheet, between the same commits.
DiffTarget reviewDiffTarget(
  ReviewTarget target,
  CommitFileChange change,
  String fromRev,
  String headRev,
) => DiffTarget(
  repoPath: target.repoPath,
  path: change.path,
  baseRev: fromRev,
  commitSha: headRev,
  origPath: change.origPath,
);

class _FileHeader extends ConsumerWidget {
  final ReviewTarget target;
  final ReviewFile entry;
  final String fromRev;
  final String headRev;
  final bool expanded;
  final bool viewed;
  final VoidCallback onToggle;
  final VoidCallback onViewed;

  const _FileHeader({
    required this.target,
    required ReviewFile file,
    required this.fromRev,
    required this.headRev,
    required this.expanded,
    required this.viewed,
    required this.onToggle,
    required this.onViewed,
  }) : entry = file;

  CommitFileChange get file => entry.change;

  DiffTarget get _diffTarget =>
      reviewDiffTarget(target, file, fromRev, headRev);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final (color, letter) = switch (file.change) {
      GitChange.added => (t.success, 'A'),
      GitChange.deleted => (t.danger, 'D'),
      GitChange.renamed => (t.accent, 'R'),
      GitChange.copied => (t.accent, 'C'),
      _ => (t.warning, 'M'),
    };
    final adds = entry.adds, dels = entry.dels;
    final label = file.origPath == null
        ? file.path
        : '${file.origPath} → ${file.path}';
    // Deleted on head, so there is nothing at head to blame or walk back from.
    final atHead = file.change != GitChange.deleted;

    return Container(
      margin: const EdgeInsets.only(top: 6),
      decoration: BoxDecoration(
        color: t.bgElevated,
        border: Border.symmetric(horizontal: BorderSide(color: t.border)),
      ),
      padding: const EdgeInsets.only(left: 6, right: 4),
      height: 32,
      child: Row(
        children: [
          InkWell(
            key: ValueKey('rv-toggle-${file.path}'),
            onTap: onToggle,
            child: Icon(
              expanded ? Icons.expand_more : Icons.chevron_right,
              size: 16,
              color: t.textFaint,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            letter,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: InkWell(
              onTap: onToggle,
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: _codeStyle.copyWith(
                  color: viewed ? t.textFaint : t.textPrimary,
                ),
              ),
            ),
          ),
          if (adds > 0 || dels > 0) ...[
            const SizedBox(width: 8),
            Text('+$adds', style: TextStyle(color: t.success, fontSize: 11)),
            const SizedBox(width: 4),
            Text('−$dels', style: TextStyle(color: t.danger, fontSize: 11)),
          ],
          const SizedBox(width: 8),
          InkWell(
            key: ValueKey('rv-viewed-${file.path}'),
            onTap: onViewed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    viewed ? Icons.check_box : Icons.check_box_outline_blank,
                    size: 15,
                    color: viewed ? t.accent : t.textFaint,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    l.rvViewed,
                    style: TextStyle(color: t.textMuted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
          PopupMenuButton<void>(
            iconSize: 15,
            icon: Icon(Icons.more_horiz, color: t.textFaint),
            padding: EdgeInsets.zero,
            itemBuilder: (_) => [
              PopupMenuItem(
                height: 34,
                onTap: () =>
                    ref.read(diffTargetProvider.notifier).state = _diffTarget,
                child: Text(
                  l.rvOpenInDiff,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              if (atHead) ...[
                PopupMenuItem(
                  height: 34,
                  onTap: () => showFileInsight(
                    context,
                    repoPath: target.repoPath,
                    path: file.path,
                    rev: headRev,
                  ),
                  child: Text(
                    l.rvFileHistoryAtHead,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                PopupMenuItem(
                  height: 34,
                  onTap: () => showFileInsight(
                    context,
                    repoPath: target.repoPath,
                    path: file.path,
                    initialTab: 1,
                    rev: headRev,
                  ),
                  child: Text(
                    l.rvBlameAtHead,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _HunkHeader extends StatelessWidget {
  final String header;
  const _HunkHeader(this.header);

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      color: t.accent.withValues(alpha: 0.08),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Text(
        header,
        softWrap: false,
        overflow: TextOverflow.clip,
        style: _codeStyle.copyWith(color: t.textFaint, fontSize: 11),
      ),
    );
  }
}

class _LineView extends StatefulWidget {
  final DiffLine line;
  final void Function(Offset at) onMenu;

  /// Picked out for a comment.
  final bool selected;

  /// Wraps the line numbers, where pressing picks the line out; null when
  /// lines cannot be picked.
  final Widget Function(Widget gutter)? gutter;

  const _LineView({
    required this.line,
    required this.onMenu,
    this.selected = false,
    this.gutter,
  });

  @override
  State<_LineView> createState() => _LineViewState();
}

class _LineViewState extends State<_LineView> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final line = widget.line;
    final (bg, sign) = switch (line.type) {
      DiffLineType.add => (t.addBg, '+'),
      DiffLineType.del => (t.delBg, '-'),
      DiffLineType.context => (Colors.transparent, ' '),
    };
    Widget num(int? n) => SizedBox(
      width: 40,
      child: Text(
        n?.toString() ?? '',
        textAlign: TextAlign.right,
        style: _codeStyle.copyWith(color: t.textFaint, fontSize: 11),
      ),
    );
    final gutter = widget.gutter;
    Widget numbers = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [num(line.oldNo), num(line.newNo)],
    );
    if (gutter != null) {
      // Where the line can be picked for a comment, hovering it shows so.
      numbers = Stack(
        children: [
          numbers,
          if (_hover)
            Positioned(
              left: 2,
              top: 0,
              bottom: 0,
              child: Icon(
                Icons.add_box,
                key: const ValueKey('rc-hover-add'),
                size: 14,
                color: t.accent,
              ),
            ),
        ],
      );
    }
    final row = GestureDetector(
      onSecondaryTapUp: (d) => widget.onMenu(d.globalPosition),
      child: Container(
        color: widget.selected ? t.accent.withValues(alpha: 0.18) : bg,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gutter?.call(numbers) ?? numbers,
            const SizedBox(width: 6),
            Text(sign, style: _codeStyle.copyWith(color: t.textFaint)),
            const SizedBox(width: 4),
            Expanded(
              child: Text.rich(
                _spans(t, line.text),
                softWrap: false,
                overflow: TextOverflow.clip,
              ),
            ),
          ],
        ),
      ),
    );
    if (gutter == null) return row;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: row,
    );
  }

  TextSpan _spans(AppTokens t, String text) {
    // Tabs advance to the next stop from wherever they sit, so the column has
    // to carry across token boundaries.
    var column = 0;
    return TextSpan(
      children: [
        for (final tok in highlightLine(text))
          TextSpan(
            text: () {
              final r = expandTabsFrom(tok.text, column);
              column = r.column;
              return r.text;
            }(),
            style: _codeStyle.copyWith(color: syntaxColor(t, tok.kind)),
          ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 2),
      child: Text(
        text,
        style: TextStyle(
          color: t.textFaint,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String text;
  const _Message(this.text);

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
      child: Text(text, style: TextStyle(color: t.textMuted, fontSize: 12)),
    );
  }
}
