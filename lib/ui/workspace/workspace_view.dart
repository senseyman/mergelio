import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/git/models.dart';
import '../../state/graph_selection.dart';
import '../../state/repo_data.dart';
import '../../state/settings.dart';
import '../../state/settings_controller.dart';
import '../../state/workspace.dart';
import '../../state/diff_target.dart';
import '../diff/diff_sheet.dart';
import '../files/files_view.dart';
import '../merge/merge_tool.dart';
import '../graph/graph_view.dart';
import '../shell/collapsed_rail.dart';
import '../shell/resize_handle.dart';
import '../../state/compare_target.dart';
import '../../state/issue_view.dart';
import '../../state/review.dart';
import '../issue/issue_view.dart';
import '../review/review_view.dart';
import 'ai_squash_follow_up.dart';
import 'commit_details.dart';
import 'lfs_locks_section.dart';
import 'compare_details.dart';
import 'panel_placeholder.dart';
import 'repo_sidebar.dart';
import 'stash_panel.dart';
import 'working_tree_panel.dart';
import '../../l10n/gen/app_localizations.dart';

/// The 3-panel workspace: left sidebar (refs) · centre (history/graph) · right
/// (changes). Left and right widths are user-resizable and persisted; the left
/// panel can collapse to a rail.
class WorkspaceView extends ConsumerWidget {
  const WorkspaceView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final ctl = ref.read(settingsProvider.notifier);
    final tab = ref.watch(workspaceProvider.select((w) => w.activeTab));
    final Widget view;
    if (tab != null && tab.viewMode == RepoViewMode.files) {
      view = MergeToolGate(child: FilesView(repoPath: tab.path));
    } else {
      view = _panels(s, ctl);
    }
    return tab == null
        ? view
        : LfsLocksUnsupportedNotice(
            repoPath: tab.path,
            child: AiSquashFollowUp(repoPath: tab.path, child: view),
          );
  }

  Widget _panels(AppSettings s, SettingsController ctl) => MergeToolGate(
    child: Row(
      children: [
        if (s.leftCollapsed)
          CollapsedRail(onExpand: ctl.toggleLeftCollapsed)
        else ...[
          SizedBox(
            width: s.leftWidth,
            child: RepoSidebar(onCollapse: ctl.toggleLeftCollapsed),
          ),
          ResizeHandle(onDrag: (dx) => ctl.setLeftWidth(s.leftWidth + dx)),
        ],
        const Expanded(child: _CenterWithDiff()),
        ResizeHandle(onDrag: (dx) => ctl.setRightWidth(s.rightWidth - dx)),
        SizedBox(width: s.rightWidth, child: const RightPanel()),
      ],
    ),
  );
}

/// Centre column: the graph, with the diff sheet sliding up over its lower
/// portion. Clicking the visible graph strip closes an open sheet.
class _CenterWithDiff extends ConsumerWidget {
  const _CenterWithDiff();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final open = diffSheetShown(
      ref.watch(diffTargetProvider),
      ref.watch(workspaceProvider.select((w) => w.activeTab?.path)),
    );
    return LayoutBuilder(
      builder: (context, box) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: open ? () => closeDiffSheet(ref, context) : null,
              child: const _CenterContent(),
            ),
          ),
          DiffSheetSlot(availableHeight: box.maxHeight),
        ],
      ),
    );
  }
}

/// Whether the diff sheet shows over the active repository: only a diff of
/// that repository does.
bool diffSheetShown(DiffTarget? target, String? activePath) =>
    target != null && target.repoPath == activePath;

/// The diff sheet's place along the bottom edge of the centre column.
class DiffSheetSlot extends ConsumerWidget {
  final double availableHeight;
  const DiffSheetSlot({super.key, required this.availableHeight});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final open = diffSheetShown(
      ref.watch(diffTargetProvider),
      ref.watch(workspaceProvider.select((w) => w.activeTab?.path)),
    );
    // The sheet slides up from the bottom edge (~240ms ease-out). Closing
    // takes it down at once: there is no diff left to show on the way out.
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: AnimatedSlide(
        offset: open ? Offset.zero : const Offset(0, 1),
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        child: open
            ? DiffSheet(availableHeight: availableHeight)
            : const SizedBox.shrink(),
      ),
    );
  }
}

/// What the centre column can show under the diff sheet.
enum CenterPane { graph, review, issue }

/// Which pane the centre column shows for the repository at [path]: an open
/// issue of that repository, else an open review of it, else the graph. One
/// left open by another repository stays with that repository's tab.
CenterPane centerPaneFor({
  required String? path,
  required ReviewTarget? review,
  required IssueTarget? issue,
}) {
  if (issue != null && issue.repoPath == path) return CenterPane.issue;
  if (review != null && review.repoPath == path) return CenterPane.review;
  return CenterPane.graph;
}

/// Keeps one thing open in the centre column at a time: opening an issue puts
/// an open review away, and opening a review puts an open issue away.
///
/// Lives here, around the centre column, rather than in each opener, so every
/// way of opening a review — a pull request click, the picker, the palette, a
/// notification — gets the same rule without knowing issues exist.
class LastOpenedWins extends ConsumerWidget {
  final Widget child;
  const LastOpenedWins({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(issueTargetProvider, (_, next) {
      if (next != null) ref.read(reviewTargetProvider.notifier).state = null;
    });
    ref.listen(reviewTargetProvider, (_, next) {
      if (next != null) ref.read(issueTargetProvider.notifier).state = null;
    });
    return child;
  }
}

class _CenterContent extends ConsumerWidget {
  const _CenterContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pane = centerPaneFor(
      path: ref.watch(workspaceProvider).activeTab?.path,
      review: ref.watch(reviewTargetProvider),
      issue: ref.watch(issueTargetProvider),
    );
    return LastOpenedWins(
      child: switch (pane) {
        CenterPane.issue => const IssueView(),
        CenterPane.review => const ReviewView(),
        CenterPane.graph => const GraphView(),
      },
    );
  }
}

/// Right panel: the comparison being read, else details of the selected
/// commit, else the working tree.
class RightPanel extends ConsumerWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final path = ref.watch(workspaceProvider).activeTab?.path;
    final selected = ref.watch(selectedCommitProvider);

    // Picking a commit anywhere — graph, sidebar, palette — is a request for
    // that commit, so it puts an open comparison away instead of leaving the
    // panel stuck on it.
    ref.listen(selectedCommitProvider, (_, _) {
      ref.read(compareTargetProvider.notifier).state = null;
    });

    // A comparison is the question the user asked last, so until it is closed
    // it outranks the selection. One left over from another repository is not
    // this repository's answer, so it stays hidden.
    final compare = ref.watch(compareTargetProvider);
    if (compare != null && compare.repoPath == path) {
      return const CompareDetails();
    }

    if (path != null && selected != null && selected != wipSelection) {
      final data = ref.watch(repoDataProvider(path)).valueOrNull;
      // A stash is a commit too, but what it is for is getting the work back,
      // so it gets its own panel rather than a commit's details.
      final stash = data?.stashes.where((s) => s.sha == selected).firstOrNull;
      if (stash != null) return StashPanel(repoPath: path, stash: stash);
      Commit? commit;
      if (data != null) {
        for (final c in data.commits) {
          if (c.sha == selected) {
            commit = c;
            break;
          }
        }
      }
      // Not on the loaded page — picked from the reflog, a review or a
      // signature check — so read that one commit on its own. The working
      // tree stays up while it loads, and for a sha the repository lacks.
      if (commit == null && data != null) {
        commit = ref
            .watch(commitByShaProvider((repo: path, sha: selected)))
            .valueOrNull;
      }
      if (commit != null) {
        return CommitDetails(
          repoPath: path,
          commit: commit,
          hasWip: data!.working.isNotEmpty,
        );
      }
    }
    if (path != null) {
      final data = ref.watch(repoDataProvider(path)).valueOrNull;
      if (data != null) {
        return WorkingTreePanel(repoPath: path, data: data);
      }
    }
    return PanelPlaceholder(
      title: l.wvChanges,
      hint: l.wvChangesSub,
      background: t.bgPanel,
    );
  }
}
