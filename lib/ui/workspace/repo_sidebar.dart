import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../domain/forge/forge_host.dart';
import '../../domain/git/graph_ref_filter.dart';
import '../../domain/git/models.dart';
import '../../domain/path_key.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/compare_target.dart';
import '../../state/forge.dart';
import '../../state/review.dart';
import '../../state/graph_selection.dart';
import '../../state/branch_filter.dart';
import '../../state/graph_ref_filter.dart';
import '../../state/repo_actions.dart';
import '../../state/repo_data.dart';
import '../../state/settings.dart';
import '../../state/settings_controller.dart';
import '../../state/workspace.dart';
import '../../state/worktrees.dart';
import '../common/branch_drag_chip.dart';
import '../common/confirm.dart';
import '../common/dialogs.dart';
import '../shell/branch_drop.dart';
import '../shell/lfs_push_guard.dart';
import '../shell/remote_merge_confirm.dart';
import 'add_submodule_dialog.dart';
import 'branch_filter_field.dart';
import 'branch_switch.dart';
import 'branch_tree.dart';
import 'forge_issue_section.dart';
import 'create_pull_request.dart';
import 'forge_presentation.dart';
import 'forge_section.dart';
import 'graph_ref_menu.dart';
import 'branch_cleanup.dart';
import 'reflog_section.dart';
import 'remote_dialog.dart';
import 'shallow_badge.dart';
import 'sidebar_section.dart';
import 'stash_panel.dart';
import 'worktrees_section.dart';
import '../../state/merge_prediction.dart';
import '../common/merge_forecast_text.dart';

/// Left panel for the active repo: Branches (folder-grouped) · Remotes · Tags ·
/// Stashes. Read-only rows; sections collapse and their state persists.
class RepoSidebar extends ConsumerWidget {
  final VoidCallback onCollapse;
  const RepoSidebar({super.key, required this.onCollapse});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final path = ref.watch(workspaceProvider).activeTab?.path;

    return Container(
      color: t.bgPanel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PanelHeader(
            title: l.sbRepository,
            path: path,
            onCollapse: onCollapse,
          ),
          Expanded(
            child: path == null
                ? const SizedBox.shrink()
                : ref
                      .watch(repoDataProvider(path))
                      .when(
                        loading: () => const Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        error: (e, _) => _LoadError(
                          onRetry: () => reloadRepoData(ref.invalidate, path),
                        ),
                        data: (d) => _Sections(data: d),
                      ),
          ),
        ],
      ),
    );
  }
}

class _PanelHeader extends StatelessWidget {
  final String title;
  final String? path;
  final VoidCallback onCollapse;
  const _PanelHeader({
    required this.title,
    required this.path,
    required this.onCollapse,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    return Container(
      height: 34,
      padding: const EdgeInsets.only(left: 14, right: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.border)),
      ),
      child: Row(
        children: [
          // Both give way at the narrowest sidebar rather than overflow.
          Flexible(
            child: Text(
              title.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: t.textFaint,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
          if (path != null) Flexible(child: ShallowBadge(path: path!)),
          const Spacer(),
          IconButton(
            iconSize: 15,
            visualDensity: VisualDensity.compact,
            tooltip: l.sbCollapse,
            icon: const Icon(Icons.chevron_left),
            onPressed: onCollapse,
          ),
        ],
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  final VoidCallback onRetry;
  const _LoadError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: t.danger, size: 22),
          const SizedBox(height: 8),
          Text(
            l.sbCouldNotRead,
            style: TextStyle(color: t.textMuted, fontSize: 12),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: onRetry, child: Text(l.sbRetry)),
        ],
      ),
    );
  }
}

class _Sections extends ConsumerWidget {
  final RepoData data;
  const _Sections({required this.data});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final ctl = ref.read(settingsProvider.notifier);
    final collapsed = ref.watch(
      settingsProvider.select((s) => s.collapsedSections),
    );
    bool isOpen(String id) => sectionOpenIn(collapsed, id);
    final path = ref.watch(workspaceProvider).activeTab?.path;
    final actions = path == null ? null : ref.read(repoActionsProvider(path));
    final searching = path != null && ref.watch(branchFilterOpenProvider(path));
    final query = path == null ? '' : ref.watch(branchFilterProvider(path));
    final filtering = query.trim().isNotEmpty;
    final shownBranches = filterBranches(data.branches, query);
    // Narrowed to tagged commits so picking any other commit in the graph
    // does not rebuild the whole sidebar.
    final selectedSha = ref.watch(
      selectedCommitProvider.select(
        (s) => s != null && data.tagTips.containsValue(s) ? s : null,
      ),
    );

    return ListView(
      padding: const EdgeInsets.only(bottom: 12),
      children: [
        SidebarSection(
          id: 'branches',
          icon: Icons.call_split,
          label: l.sbBranches,
          count: shownBranches.length,
          emptyLabel: l.sbNoBranches,
          open: isOpen('branches'),
          onToggle: () => ctl.toggleSection('branches'),
          search: searching ? BranchFilterField(repoPath: path) : null,
          trailing: path == null
              ? null
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!searching && data.branches.isNotEmpty)
                      IconButton(
                        tooltip: l.sbBranchFilter,
                        icon: Icon(
                          Icons.search,
                          size: 14,
                          color: context.tokens.textFaint,
                        ),
                        style: IconButton.styleFrom(
                          fixedSize: const Size(20, 16),
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () {
                          // A filter over a closed section would show nothing.
                          if (!isOpen('branches')) {
                            ctl.toggleSection('branches');
                          }
                          ref
                                  .read(branchFilterOpenProvider(path).notifier)
                                  .state =
                              true;
                        },
                      ),
                    PopupMenuButton<void>(
                      key: const ValueKey('sb-branches-menu'),
                      icon: Icon(
                        Icons.more_horiz,
                        size: 14,
                        color: context.tokens.textFaint,
                      ),
                      padding: EdgeInsets.zero,
                      // An icon button's default 40–48px would double the header
                      // next to the other sections'.
                      // Sized through style: the button's own constraints field
                      // sizes the menu, not the button.
                      style: IconButton.styleFrom(
                        fixedSize: const Size(20, 16),
                        minimumSize: Size.zero,
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          height: 34,
                          onTap: () => showBranchCleanup(context, path),
                          child: Text(l.bcOpen),
                        ),
                      ],
                    ),
                  ],
                ),
          children: [
            // Distinct from the section's empty state: that would claim the
            // repo has no branches when only the query matches none.
            if (filtering && shownBranches.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(34, 2, 12, 4),
                child: Text(
                  l.sbBranchNoMatches,
                  style: TextStyle(
                    color: context.tokens.textFaint,
                    fontSize: 12,
                  ),
                ),
              ),
            for (final row in buildBranchTree(
              shownBranches,
              collapsed,
              forceOpen: filtering,
            ))
              if (row is BranchFolderRow)
                _FolderRow(
                  label: row.name,
                  depth: row.depth,
                  open: row.open,
                  onToggle: () => ctl.toggleSection(row.id),
                )
              else if (row is BranchLeafRow)
                _BranchRow(
                  branch: row.branch,
                  depth: row.depth,
                  repoPath: path,
                ),
          ],
        ),
        SidebarSection(
          id: 'remotes',
          icon: Icons.cloud_outlined,
          label: l.sbRemotes,
          count: data.remoteBranches.length,
          emptyLabel: l.sbNoRemotes,
          open: isOpen('remotes'),
          onToggle: () => ctl.toggleSection('remotes'),
          children: [
            for (final r in data.remotes) ...[
              _LeafRow(
                icon: Icons.dns_outlined,
                label: r,
                onMenu: actions == null
                    ? null
                    : (at) => _remoteMenu(
                        context,
                        ref,
                        actions,
                        r,
                        at,
                        existing: data.remotes,
                      ),
              ),
              for (final rb in data.remoteBranches.where((b) => b.remote == r))
                _RemoteBranchRow(
                  rb: rb,
                  atHead: remoteMatchesHead(rb, data.branches),
                  onCheckout: actions == null
                      ? null
                      : () => activateBranch(ref, context, path!, remote: rb),
                  onMenu: actions == null
                      ? null
                      : (at) => _remoteBranchMenu(
                          context,
                          ref,
                          actions,
                          rb,
                          at,
                          currentLocal: data.branches
                              .where((b) => b.current && b.name == rb.branch)
                              .firstOrNull,
                        ),
                ),
            ],
            if (actions != null)
              _LeafRow(
                icon: Icons.add,
                label: l.sbAddRemoteRow,
                onTap: () async {
                  final edit = await showRemoteDialog(
                    context,
                    title: l.sbAddRemoteTitle,
                    confirmLabel: l.sbAdd,
                    existing: data.remotes,
                  );
                  if (edit != null) {
                    await actions.addRemote(edit.name, edit.url);
                  }
                },
              ),
          ],
        ),
        if (path != null) ForgePullRequestSection(repoPath: path),
        if (path != null) ForgeIssueSection(repoPath: path),
        SidebarSection(
          id: 'tags',
          icon: Icons.sell_outlined,
          label: l.sbTags,
          count: data.tags.length,
          emptyLabel: l.sbNoTags,
          open: isOpen('tags'),
          onToggle: () => ctl.toggleSection('tags'),
          children: [
            for (final tag in data.tags)
              _LeafRow(
                icon: Icons.local_offer_outlined,
                label: tag,
                // Same as a branch: a click flies the graph to the tagged
                // commit, and the row stays lit while that commit is selected.
                selected: _tagSelected(data.tagTips[tag], selectedSha),
                onTap: (data.tagTips[tag] ?? '').isEmpty
                    ? null
                    : () => ref.read(selectedCommitProvider.notifier).state =
                          data.tagTips[tag],
                // Double-click checks the tag out, as the menu's first item.
                // A tag on a tree or a blob has nothing to check out.
                onDoubleTap:
                    actions == null || (data.tagTips[tag] ?? '').isEmpty
                    ? null
                    : () => actions.checkoutTag(tag),
                onMenu: actions == null
                    ? null
                    : (at) => _tagMenu(
                        context,
                        ref,
                        actions,
                        tag,
                        at,
                        remotes: data.remotes,
                      ),
              ),
          ],
        ),
        SidebarSection(
          id: 'stashes',
          icon: Icons.inventory_2_outlined,
          label: l.sbStashes,
          count: data.stashes.length,
          emptyLabel: l.sbNoStashes,
          open: isOpen('stashes'),
          onToggle: () => ctl.toggleSection('stashes'),
          children: [
            for (final s in data.stashes)
              _LeafRow(
                icon: Icons.archive_outlined,
                label: s.message.isEmpty ? s.ref : s.message,
                // Focus the graph on this stash's commit — the graph view
                // already scrolls to whatever selectedCommitProvider holds.
                onTap: () =>
                    ref.read(selectedCommitProvider.notifier).state = s.sha,
                trailing: actions == null
                    ? const []
                    : [
                        _MiniButton(
                          l.sbPop,
                          accent: true,
                          onTap: () => actions.stashPop(s.ref),
                        ),
                        _MiniButton(
                          l.apply,
                          onTap: () => actions.stashApply(s.ref),
                        ),
                      ],
                onMenu: actions == null
                    ? null
                    : (at) => _stashMenu(context, ref, actions, s, at),
              ),
          ],
        ),
        SidebarSection(
          id: 'submodules',
          icon: Icons.account_tree_outlined,
          label: l.sbSubmodules,
          count: data.submodules.length,
          emptyLabel: l.sbNoSubmodules,
          open: isOpen('submodules'),
          onToggle: () => ctl.toggleSection('submodules'),
          children: [
            for (final sm in data.submodules)
              _LeafRow(
                icon: sm.status == SubmoduleStatus.notInitialized
                    ? Icons.folder_off_outlined
                    : Icons.folder_special_outlined,
                label: sm.name,
                trailing:
                    actions == null || sm.status == SubmoduleStatus.upToDate
                    ? const []
                    : [
                        _MiniButton(
                          sm.status == SubmoduleStatus.notInitialized
                              ? l.sbInit
                              : l.sbUpdate,
                          accent: true,
                          onTap: () => actions.submoduleUpdate(sm.path),
                        ),
                      ],
                onMenu: actions == null
                    ? null
                    : (at) => _submoduleMenu(context, ref, actions, sm, at),
              ),
            if (actions != null)
              _AddRow(
                l.sbAddSubmoduleRow,
                onTap: () async {
                  final r = await showAddSubmoduleDialog(context);
                  if (r != null) {
                    await actions.submoduleAdd(r.url, r.path, branch: r.branch);
                  }
                },
              ),
          ],
        ),
        if (path != null) WorktreesSection(repoPath: path),
        if (path != null) ReflogSection(repoPath: path),
      ],
    );
  }
}

double _indent(int depth) => 30 + depth * 14;

/// Whether the tag row marking [tip] is lit for the graph's [selected]
/// commit. A tag that marks no commit never is.
bool _tagSelected(String? tip, String? selected) =>
    tip != null && tip.isNotEmpty && tip == selected;

class _FolderRow extends StatelessWidget {
  final String label;
  final int depth;
  final bool open;
  final VoidCallback onToggle;
  const _FolderRow({
    required this.label,
    required this.depth,
    required this.open,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return InkWell(
      onTap: onToggle,
      hoverColor: t.hover,
      child: Padding(
        padding: EdgeInsets.fromLTRB(_indent(depth), 5, 12, 5),
        child: Row(
          children: [
            Icon(
              open ? Icons.expand_more : Icons.chevron_right,
              size: 15,
              color: t.textFaint,
            ),
            const SizedBox(width: 4),
            Icon(Icons.folder_outlined, size: 14, color: t.textMuted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: t.textMuted, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Whether [branch] can be reset to its remote: it must be the checked-out
/// branch and have an upstream to reset onto.
bool canResetToRemote(Branch branch) =>
    branch.current && branch.upstream.isNotEmpty;

/// Whether [rb] is the remote counterpart of the checked-out branch and sits on
/// the same commit, so it can carry the same HEAD mark. The counterpart is the
/// branch's upstream; an untracked branch falls back to a same-named remote
/// branch.
bool remoteMatchesHead(RemoteBranch rb, List<Branch> branches) {
  if (rb.tip.isEmpty) return false;
  final head = branches.where((b) => b.current).firstOrNull;
  if (head == null || head.tip != rb.tip) return false;
  return head.upstream.isNotEmpty
      ? head.upstream == rb.name
      : head.name == rb.branch;
}

/// Confirms, then hard-resets the current branch to [upstream], warning that
/// [ahead] unpushed commits will be dropped (recoverable via Undo).
Future<void> _confirmResetToRemote(
  WidgetRef ref,
  BuildContext context,
  RepoActions actions, {
  required String branchName,
  required String upstream,
  required int ahead,
}) async {
  final l = AppLocalizations.of(context);
  final ok = await confirmDestructive(
    ref,
    context,
    title: l.sbResetToUpstreamTitle(branchName, upstream),
    body: ahead > 0
        ? l.sbResetUnpushedBody(ahead, branchName)
        : l.sbResetMovedBody(branchName, upstream),
    confirmLabel: l.sbReset,
  );
  if (ok) await actions.resetToRemote(upstream);
}

class _BranchRow extends ConsumerWidget {
  final Branch branch;
  final int depth;
  final String? repoPath;
  const _BranchRow({required this.branch, required this.depth, this.repoPath});

  Future<void> _menu(BuildContext context, WidgetRef ref, Offset at) async {
    final l = AppLocalizations.of(context);
    final path = ref.read(workspaceProvider).activeTab?.path;
    if (path == null) return;
    final actions = ref.read(repoActionsProvider(path));
    final t = context.tokens;

    PopupMenuItem<void> item(
      String label,
      VoidCallback onTap, {
      bool enabled = true,
      bool danger = false,
    }) => PopupMenuItem(
      height: 34,
      enabled: enabled,
      onTap: enabled ? onTap : null,
      child: Text(
        label,
        style: TextStyle(fontSize: 13, color: danger ? t.danger : null),
      ),
    );

    // Comparing and reviewing need a branch to read against; on a detached
    // HEAD, or before the repository has loaded, those items are off rather
    // than silently doing nothing.
    final currentBranch = ref
        .read(repoDataProvider(path))
        .valueOrNull
        ?.branches
        .where((b) => b.current)
        .firstOrNull;

    await showContextMenu<void>(
      context: context,
      position: at,
      items: [
        item(
          l.sbCheckout,
          // Routed through activateBranch, not actions.checkout directly, so
          // this consults the same worktree-collision guard as every other
          // checkout entry point.
          () => activateBranch(ref, context, path, localBranch: branch.name),
          enabled: !branch.current,
        ),
        item(l.sbMergeIntoCurrent, () async {
          if (await confirmRemoteSource(
            context,
            ref,
            repoPath: path,
            source: branch.name,
          )) {
            await actions.merge(branch.name);
          }
        }),
        item(l.sbRebaseOntoCurrent, () {
          final current = ref
              .read(repoDataProvider(path))
              .valueOrNull
              ?.branches
              .where((b) => b.current)
              .firstOrNull;
          if (current != null) actions.rebaseOnto(branch.name, current.name);
        }),
        item(l.sbCompareWithCurrent, () {
          // Current branch on the left: the comparison reads as what this
          // branch would bring in.
          ref.read(compareTargetProvider.notifier).state = CompareTarget(
            repoPath: path,
            from: currentBranch!.name,
            to: branch.name,
          );
        }, enabled: !branch.current && currentBranch != null),
        item(l.rvReviewAgainstCurrent, () {
          // Read as a pull request of this branch into the current one.
          ref.read(reviewTargetProvider.notifier).state = ReviewTarget(
            repoPath: path,
            base: currentBranch!.name,
            head: branch.name,
          );
        }, enabled: !branch.current && currentBranch != null),
        if (ref.read(forgeHostProvider(path)).valueOrNull case final host?)
          item(_createRequestLabel(l, host.kind), () {
            final remoteBranches =
                ref.read(repoDataProvider(path)).valueOrNull?.remoteBranches ??
                const <RemoteBranch>[];
            final source = proposalSource(branch, remoteBranches);
            startPullRequest(
              context,
              repoPath: path,
              host: host,
              branchLabel: branch.name,
              source: source == null
                  ? null
                  : NewRequestSource(
                      name: source.name,
                      push: source.push,
                      localBranch: branch.name,
                      ahead: branch.ahead,
                    ),
              targets: _originBranchNames(remoteBranches),
            );
          }),
        ...graphRefMenuItems(
          context: context,
          ref: ref,
          repoPath: path,
          refName: 'refs/heads/${branch.name}',
          current: branch.current,
        ),
        const PopupMenuDivider(),
        item(l.sbSetUpstreamItem, () async {
          final up = await showInputDialog(
            context,
            title: l.sbSetUpstreamTitle(branch.name),
            label: l.sbSetUpstreamHint(branch.name),
          );
          if (up != null) await actions.setUpstream(branch.name, up);
        }),
        if (canResetToRemote(branch))
          item(
            l.sbResetToRemote,
            () => _confirmResetToRemote(
              ref,
              context,
              actions,
              branchName: branch.name,
              upstream: branch.upstream,
              ahead: branch.ahead,
            ),
          ),
        item(
          l.sbCopyName,
          () => Clipboard.setData(ClipboardData(text: branch.name)),
        ),
        item(l.sbRenameItem, () async {
          final name = await showInputDialog(
            context,
            title: l.sbRenameBranchTitle,
            initial: branch.name,
          );
          if (name != null && name != branch.name) {
            await actions.renameBranch(branch.name, name);
          }
        }),
        const PopupMenuDivider(),
        item(
          l.sbDeleteBranch,
          () async {
            final ok = await confirmDestructive(
              ref,
              context,
              title: l.sbDeleteBranchTitle(branch.name),
              body: l.sbDeleteBranchBody,
              confirmLabel: l.delete,
            );
            if (ok) await actions.deleteBranch(branch.name);
          },
          enabled: !branch.current,
          danger: true,
        ),
        if (branch.upstream.isNotEmpty)
          item(
            l.sbDeleteBranchAndRemote,
            () async {
              final ok = await confirmDestructive(
                ref,
                context,
                title: l.sbDeleteBothTitle(branch.name, branch.upstream),
                body: l.sbDeleteBothBody,
                confirmLabel: l.sbDeleteBoth,
              );
              if (ok) {
                await actions.deleteBranchAndRemote(
                  branch.name,
                  branch.upstream,
                );
              }
            },
            enabled: !branch.current,
            danger: true,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final leaf = branch.name.split('/').last;
    // Row is selected when its tip is the commit currently highlighted in the
    // graph — a single click on the branch selects (and flies to) that tip.
    final selected =
        branch.tip.isNotEmpty &&
        ref.watch(selectedCommitProvider) == branch.tip;
    // A branch git already refuses a second checkout for — surfaced here so
    // the user sees it before trying, rather than after. The current repo's
    // own worktree holding its own branch is not a collision.
    final path = repoPath;
    final heldBy = path == null
        ? null
        : ref.watch(worktreeByBranchProvider(path))[branch.name];
    final heldElsewhere = heldBy != null && !samePath(heldBy.path, path!);
    final hiddenInGraph =
        path != null &&
        ref
                .watch(graphRefFilterProvider(path))
                .valueOrNull
                ?.rowMark(
                  'refs/heads/${branch.name}',
                  current: branch.current,
                ) ==
            GraphRowMark.hidden;
    final row = GestureDetector(
      // Double-click a branch to go to its state: check it out, or — for the
      // current branch that tracks a remote — reset it to that remote (with a
      // confirm, since unpushed commits are dropped).
      onDoubleTap: branch.current
          ? (canResetToRemote(branch)
                ? () {
                    final path = ref.read(workspaceProvider).activeTab?.path;
                    if (path == null) return;
                    _confirmResetToRemote(
                      ref,
                      context,
                      ref.read(repoActionsProvider(path)),
                      branchName: branch.name,
                      upstream: branch.upstream,
                      ahead: branch.ahead,
                    );
                  }
                : null)
          : () {
              final path = ref.read(workspaceProvider).activeTab?.path;
              if (path != null) {
                // Routed through activateBranch so a double-tap consults the
                // same worktree-collision guard as the context menu.
                activateBranch(ref, context, path, localBranch: branch.name);
              }
            },
      onSecondaryTapUp: (d) => _menu(context, ref, d.globalPosition),
      child: InkWell(
        hoverColor: t.hover,
        onTap: branch.tip.isEmpty
            ? null
            : () =>
                  ref.read(selectedCommitProvider.notifier).state = branch.tip,
        child: Container(
          color: selected ? t.active : null,
          padding: EdgeInsets.fromLTRB(_indent(depth), 5, 10, 5),
          child: Row(
            children: [
              SizedBox(
                width: 14,
                child: Center(
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: t.branchColor(branch.ci),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        leaf,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: hiddenInGraph
                              ? t.textFaint
                              : branch.current
                              ? t.textPrimary
                              : t.textMuted,
                          fontSize: 13,
                          fontWeight: branch.current
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                    if (branch.current) const _HeadBadge(),
                    if (heldElsewhere) ...[
                      const SizedBox(width: 6),
                      Tooltip(
                        message: l.sbCheckedOutIn(heldBy.name),
                        child: Icon(
                          Icons.dashboard_outlined,
                          size: 12,
                          color: t.textFaint,
                        ),
                      ),
                    ],
                    if (path != null)
                      GraphRefMark(
                        repoPath: path,
                        refName: 'refs/heads/${branch.name}',
                        current: branch.current,
                      ),
                  ],
                ),
              ),
              if (path != null)
                _ConflictMark(repoPath: path, branch: branch.name),
              if (branch.ahead > 0) _TrackBadge(icon: '↑', n: branch.ahead),
              if (branch.behind > 0) _TrackBadge(icon: '↓', n: branch.behind),
            ],
          ),
        ),
      ),
    );

    // Drag this branch onto another to open the branch drop menu; highlight
    // while a compatible branch hovers over this row.
    return DragTarget<String>(
      onWillAcceptWithDetails: (d) => d.data != branch.name,
      onAcceptWithDetails: (d) => _openDropMenu(
        context,
        ref,
        d.data,
        BranchDropTarget.branch(branch.name),
        d.offset,
      ),
      builder: (ctx, candidate, rejected) => Draggable<String>(
        data: branch.name,
        dragAnchorStrategy: pointerDragAnchorStrategy,
        feedback: BranchDragChip(label: leaf),
        childWhenDragging: Opacity(opacity: 0.4, child: row),
        child: Container(
          color: candidate.isNotEmpty ? t.accent.withValues(alpha: 0.14) : null,
          child: row,
        ),
      ),
    );
  }
}

class _HeadBadge extends StatelessWidget {
  const _HeadBadge();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: t.accent.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'HEAD',
        style: TextStyle(
          color: t.accent,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _TrackBadge extends StatelessWidget {
  final String icon;
  final int n;
  const _TrackBadge({required this.icon, required this.n});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        '$icon$n',
        style: TextStyle(
          color: t.textFaint,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// One remote-tracking branch row, indented under its remote. Double-click or
/// the context menu checks it out (switching to the local branch or creating a
/// tracking one). A subtle dot marks branches that already have a local copy.
class _RemoteBranchRow extends ConsumerWidget {
  final RemoteBranch rb;
  // The checked-out branch's remote counterpart, at the same commit.
  final bool atHead;
  final VoidCallback? onCheckout;
  final void Function(Offset at)? onMenu;
  const _RemoteBranchRow({
    required this.rb,
    this.atHead = false,
    required this.onCheckout,
    required this.onMenu,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final selected =
        rb.tip.isNotEmpty && ref.watch(selectedCommitProvider) == rb.tip;
    final repoPath = ref.watch(workspaceProvider).activeTab?.path;
    final hiddenInGraph =
        repoPath != null &&
        ref
                .watch(graphRefFilterProvider(repoPath))
                .valueOrNull
                ?.rowMark('refs/remotes/${rb.remote}/${rb.branch}') ==
            GraphRowMark.hidden;
    final row = GestureDetector(
      onSecondaryTapUp: onMenu == null
          ? null
          : (d) => onMenu!(d.globalPosition),
      onDoubleTap: onCheckout,
      child: Tooltip(
        message: rb.hasLocal
            ? l.sbTipSwitchHint(rb.branch)
            : l.sbTipCheckoutHint(rb.name),
        waitDuration: const Duration(milliseconds: 600),
        child: InkWell(
          hoverColor: t.hover,
          onTap: rb.tip.isEmpty
              ? null
              : () => ref.read(selectedCommitProvider.notifier).state = rb.tip,
          child: Container(
            color: selected ? t.active : null,
            padding: EdgeInsets.fromLTRB(_indent(1), 5, 10, 5),
            child: Row(
              children: [
                Icon(Icons.cloud_outlined, size: 13, color: t.textFaint),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          rb.branch,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: hiddenInGraph
                                ? t.textFaint
                                : atHead
                                ? t.textPrimary
                                : t.textMuted,
                            fontSize: 12.5,
                            fontWeight: atHead
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                      if (atHead) const _HeadBadge(),
                    ],
                  ),
                ),
                if (repoPath != null)
                  GraphRefMark(
                    repoPath: repoPath,
                    refName: 'refs/remotes/${rb.remote}/${rb.branch}',
                  ),
                if (rb.hasLocal)
                  Tooltip(
                    message: l.sbHasLocalBranch,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: t.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    // Draggable both ways: a remote branch is a merge source like any other,
    // and dropping onto one lands on the local branch behind it.
    return DragTarget<String>(
      onWillAcceptWithDetails: (d) => d.data != rb.name,
      onAcceptWithDetails: (d) => _openDropMenu(
        context,
        ref,
        d.data,
        BranchDropTarget.remote(rb),
        d.offset,
      ),
      builder: (ctx, candidate, rejected) => Draggable<String>(
        data: rb.name,
        dragAnchorStrategy: pointerDragAnchorStrategy,
        feedback: BranchDragChip(label: rb.name),
        childWhenDragging: Opacity(opacity: 0.4, child: row),
        child: Container(
          color: candidate.isNotEmpty ? t.accent.withValues(alpha: 0.14) : null,
          child: row,
        ),
      ),
    );
  }
}

/// The menu label for proposing a branch, in the forge's own vocabulary.
String _createRequestLabel(AppLocalizations l, ForgeKind kind) =>
    kind == ForgeKind.gitlab ? l.forgeCreateMr : l.forgeCreatePr;

/// Origin's branches by name, as targets a new request can go to.
List<String> _originBranchNames(List<RemoteBranch> remoteBranches) => [
  for (final rb in remoteBranches)
    if (rb.remote == 'origin' && rb.branch != 'HEAD') rb.branch,
];

Future<void> _remoteBranchMenu(
  BuildContext context,
  WidgetRef ref,
  RepoActions actions,
  RemoteBranch rb,
  Offset at, {
  Branch? currentLocal,
}) async {
  final l = AppLocalizations.of(context);
  await showContextMenu<void>(
    context: context,
    position: at,
    items: [
      PopupMenuItem(
        height: 34,
        // Routed through activateBranch, like the row's own double-click, so
        // switching to a local branch another worktree holds asks first
        // instead of failing in git.
        onTap: () {
          final path = ref.read(workspaceProvider).activeTab?.path;
          if (path == null) return;
          activateBranch(ref, context, path, remote: rb);
        },
        child: Text(
          rb.hasLocal ? l.sbSwitchTo(rb.branch) : l.sbCheckOutNamed(rb.name),
          style: const TextStyle(fontSize: 13),
        ),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final path = ref.read(workspaceProvider).activeTab?.path;
          if (path == null) return;
          if (await confirmRemoteSource(
            context,
            ref,
            repoPath: path,
            source: rb.name,
          )) {
            await actions.merge(rb.name);
          }
        },
        child: Text(
          l.sbMergeNamedIntoCurrent(rb.name),
          style: const TextStyle(fontSize: 13),
        ),
      ),
      // Only when this remote branch's local counterpart is checked out —
      // resetting always acts on HEAD.
      if (currentLocal != null)
        PopupMenuItem(
          height: 34,
          onTap: () => _confirmResetToRemote(
            ref,
            context,
            actions,
            branchName: rb.branch,
            upstream: rb.name,
            ahead: currentLocal.ahead,
          ),
          child: Text(
            l.sbResetToThis(rb.branch),
            style: const TextStyle(fontSize: 13),
          ),
        ),
      // Only origin's branches: the forge is resolved from origin, so a
      // branch on any other remote may not exist where the page would open.
      if (rb.remote == 'origin')
        if (ref.read(workspaceProvider).activeTab?.path case final path?)
          if (ref.read(forgeHostProvider(path)).valueOrNull case final host?)
            PopupMenuItem(
              height: 34,
              onTap: () => startPullRequest(
                context,
                repoPath: path,
                host: host,
                branchLabel: rb.name,
                source: NewRequestSource(name: rb.branch, push: PushFirst.none),
                targets: _originBranchNames(
                  ref
                          .read(repoDataProvider(path))
                          .valueOrNull
                          ?.remoteBranches ??
                      const [],
                ),
              ),
              child: Text(
                _createRequestLabel(l, host.kind),
                style: const TextStyle(fontSize: 13),
              ),
            ),
      PopupMenuItem(
        height: 34,
        onTap: () => Clipboard.setData(ClipboardData(text: rb.name)),
        child: Text(l.sbCopyName, style: const TextStyle(fontSize: 13)),
      ),
      const PopupMenuDivider(),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final ok = await confirmDestructive(
            ref,
            context,
            title: l.sbDeleteRemoteBranchTitle(rb.name),
            body: l.sbDeleteRemoteBranchBody(rb.remote),
            confirmLabel: l.delete,
          );
          if (ok) await actions.deleteRemoteBranch(rb);
        },
        child: Text(
          l.sbDeleteNamedItem(rb.name),
          style: TextStyle(fontSize: 13, color: context.tokens.danger),
        ),
      ),
      if (ref.read(workspaceProvider).activeTab?.path case final path?)
        ...graphRefMenuItems(
          context: context,
          ref: ref,
          repoPath: path,
          refName: 'refs/remotes/${rb.remote}/${rb.branch}',
        ),
    ],
  );
}

Future<void> _remoteMenu(
  BuildContext context,
  WidgetRef ref,
  RepoActions actions,
  String remote,
  Offset at, {
  required List<String> existing,
}) async {
  final l = AppLocalizations.of(context);
  final t = context.tokens;
  await showContextMenu<void>(
    context: context,
    position: at,
    items: [
      PopupMenuItem(
        height: 34,
        onTap: () => actions.fetch(remote: remote),
        child: Text(
          l.sbFetchRemote(remote),
          style: const TextStyle(fontSize: 13),
        ),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => actions.pruneRemote(remote),
        child: Text(l.sbPrune, style: const TextStyle(fontSize: 13)),
      ),
      // No default refspec carries notes, so sharing them is its own step.
      PopupMenuItem(
        height: 34,
        onTap: () => actions.fetchNotes(remote),
        child: Text(l.sbFetchNotes, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => actions.pushNotes(remote),
        child: Text(l.sbPushNotes, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final url = await actions.remoteUrl(remote);
          if (url.isNotEmpty) {
            await Clipboard.setData(ClipboardData(text: url));
          }
        },
        child: Text(l.sbCopyUrl, style: const TextStyle(fontSize: 13)),
      ),
      const PopupMenuDivider(),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final url = await actions.remoteUrl(remote);
          if (!context.mounted) return;
          final edit = await showRemoteDialog(
            context,
            title: l.sbEditRemoteTitle,
            initialName: remote,
            initialUrl: url,
            existing: existing,
            current: remote,
          );
          if (edit != null) {
            await actions.updateRemote(remote, name: edit.name, url: edit.url);
          }
        },
        child: Text(l.sbEditRemoteItem, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final ok = await confirmDestructive(
            ref,
            context,
            title: l.sbRemoveRemoteTitle(remote),
            body: l.sbRemoveRemoteBody,
            confirmLabel: l.sbRemove,
          );
          if (ok) await actions.removeRemote(remote);
        },
        child: Text(
          l.sbRemoveRemoteItem,
          style: TextStyle(fontSize: 13, color: t.danger),
        ),
      ),
    ],
  );
}

Future<void> _tagMenu(
  BuildContext context,
  WidgetRef ref,
  RepoActions actions,
  String tag,
  Offset at, {
  required List<String> remotes,
}) async {
  final l = AppLocalizations.of(context);
  final t = context.tokens;
  await showContextMenu<void>(
    context: context,
    position: at,
    items: [
      PopupMenuItem(
        height: 34,
        onTap: () => actions.checkoutTag(tag),
        child: Text(l.sbCheckoutDetached, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final name = await showInputDialog(
            context,
            title: l.ropCreateBranchTitle,
            label: l.ropBranchName,
          );
          if (name != null) await actions.createBranchFromTag(name, tag);
        },
        child: Text(
          l.sbCreateBranchFromTag,
          style: const TextStyle(fontSize: 13),
        ),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          if (await confirmLfsPushReady(context, ref, actions.path, tag: tag)) {
            await actions.pushTag(tag);
          }
        },
        child: Text(l.sbPushTag, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => Clipboard.setData(ClipboardData(text: tag)),
        child: Text(l.sbCopyName, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final name = await showInputDialog(
            context,
            title: l.sbRenameTagTitle,
            initial: tag,
          );
          if (name != null && name != tag) await actions.renameTag(tag, name);
        },
        child: Text(l.sbRenameItem, style: const TextStyle(fontSize: 13)),
      ),
      const PopupMenuDivider(),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final ok = await confirmDestructive(
            ref,
            context,
            title: l.sbDeleteTagTitle(tag),
            body: l.sbDeleteTagBody,
            confirmLabel: l.delete,
          );
          if (ok) await actions.deleteTag(tag);
        },
        child: Text(
          l.sbDeleteTag,
          style: TextStyle(fontSize: 13, color: t.danger),
        ),
      ),
      if (remotes.isNotEmpty)
        PopupMenuItem(
          height: 34,
          onTap: () async {
            // With a single remote there is nothing to choose; past that, the
            // remote has to be named before anything is deleted on it.
            final remote = remotes.length == 1
                ? remotes.first
                : await showContextMenu<String>(
                    context: context,
                    position: at,
                    items: [
                      for (final r in remotes)
                        PopupMenuItem(
                          height: 34,
                          value: r,
                          child: Text(r, style: const TextStyle(fontSize: 13)),
                        ),
                    ],
                  );
            if (remote == null || !context.mounted) return;
            final ok = await confirmDestructive(
              ref,
              context,
              title: l.sbDeleteRemoteTagTitle(tag, remote),
              body: l.sbDeleteRemoteTagBody,
              confirmLabel: l.delete,
            );
            if (ok) await actions.deleteRemoteTag(tag, remote: remote);
          },
          child: Text(
            l.sbDeleteRemoteTag,
            style: TextStyle(fontSize: 13, color: t.danger),
          ),
        ),
    ],
  );
}

Future<void> _stashMenu(
  BuildContext context,
  WidgetRef ref,
  RepoActions actions,
  Stash stash,
  Offset at,
) async {
  final l = AppLocalizations.of(context);
  final t = context.tokens;
  await showContextMenu<void>(
    context: context,
    position: at,
    items: [
      PopupMenuItem(
        height: 34,
        onTap: () => actions.stashPop(stash.ref),
        child: Text(l.sbPop, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => actions.stashApply(stash.ref),
        child: Text(l.apply, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => promptStashBranch(context, actions, stash),
        child: Text(l.stBranchMenu, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => promptStashRename(context, actions, stash),
        child: Text(l.stRenameMenu, style: const TextStyle(fontSize: 13)),
      ),
      const PopupMenuDivider(),
      PopupMenuItem(
        height: 34,
        onTap: () => confirmStashDrop(context, ref, actions, stash),
        child: Text(l.sbDrop, style: TextStyle(fontSize: 13, color: t.danger)),
      ),
    ],
  );
}

Future<void> _submoduleMenu(
  BuildContext context,
  WidgetRef ref,
  RepoActions actions,
  Submodule sm,
  Offset at,
) async {
  final l = AppLocalizations.of(context);
  final t = context.tokens;
  await showContextMenu<void>(
    context: context,
    position: at,
    items: [
      PopupMenuItem(
        height: 34,
        onTap: () => actions.submoduleUpdate(sm.path),
        child: Text(l.sbUpdate, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => actions.submoduleUpdateRemote(sm.path),
        child: Text(l.sbUpdateToRemote, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => actions.submoduleSync(sm.path),
        child: Text(l.sbSync, style: const TextStyle(fontSize: 13)),
      ),
      PopupMenuItem(
        height: 34,
        onTap: () => actions.submoduleDeinit(sm.path),
        child: Text(l.sbDeinit, style: const TextStyle(fontSize: 13)),
      ),
      const PopupMenuDivider(),
      PopupMenuItem(
        height: 34,
        onTap: () async {
          final ok = await confirmDestructive(
            ref,
            context,
            title: l.sbRemoveSubmoduleTitle(sm.name),
            body: l.sbRemoveSubmoduleBody(sm.path),
            confirmLabel: l.sbRemove,
          );
          if (ok) await actions.submoduleRemove(sm.path);
        },
        child: Text(
          l.sbRemove,
          style: TextStyle(fontSize: 13, color: t.danger),
        ),
      ),
    ],
  );
}

/// A muted "+ Add …" affordance rendered as the last row of a section.
class _AddRow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _AddRow(this.label, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return InkWell(
      hoverColor: t.hover,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(_indent(0), 5, 10, 5),
        child: Row(
          children: [
            Icon(Icons.add, size: 14, color: t.textFaint),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: t.textFaint, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

class _MiniButton extends StatelessWidget {
  final String label;
  final bool accent;
  final VoidCallback onTap;
  const _MiniButton(this.label, {required this.onTap, this.accent = false});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: accent ? t.accent.withValues(alpha: 0.16) : null,
            border: Border.all(color: accent ? Colors.transparent : t.border),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: accent ? t.accent : t.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _LeafRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final void Function(Offset at)? onMenu;
  final List<Widget> trailing;
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final bool selected;
  const _LeafRow({
    required this.icon,
    required this.label,
    this.onMenu,
    this.trailing = const [],
    this.onTap,
    this.onDoubleTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return GestureDetector(
      onSecondaryTapUp: onMenu == null
          ? null
          : (d) => onMenu!(d.globalPosition),
      onDoubleTap: onDoubleTap,
      child: InkWell(
        hoverColor: t.hover,
        onTap: onTap ?? () {},
        child: Container(
          color: selected ? t.active : null,
          padding: EdgeInsets.fromLTRB(_indent(0), 5, 10, 5),
          child: Row(
            children: [
              Icon(icon, size: 14, color: t.textFaint),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: t.textMuted, fontSize: 13),
                ),
              ),
              ...trailing,
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the branch drop menu for [source] dropped on a sidebar row.
void _openDropMenu(
  BuildContext context,
  WidgetRef ref,
  String source,
  BranchDropTarget target,
  Offset at,
) {
  final path = ref.read(workspaceProvider).activeTab?.path;
  if (path == null) return;
  showBranchDropMenu(
    context,
    ref,
    repoPath: path,
    source: source,
    target: target,
    at: at,
  );
}

/// A small mark on a branch that would conflict if merged into the one
/// checked out, its tooltip naming the files. Nothing on a branch that merges
/// cleanly, or before the prediction has answered.
class _ConflictMark extends ConsumerWidget {
  final String repoPath;
  final String branch;

  const _ConflictMark({required this.repoPath, required this.branch});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Selected: a reload that leaves this branch's answer as it was
    // rebuilds no row.
    final (into, prediction) = ref.watch(
      liveMergeForecastProvider(repoPath)
          .select((f) => (f.into, f.branches[branch])),
    );
    if (prediction == null || prediction.clean || into == null) {
      return const SizedBox.shrink();
    }
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final summary = l.cpBranchConflicts(into, prediction.conflicts.length);
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Tooltip(
        message: forecastTooltip(summary, prediction, l),
        child: Semantics(
          label: summary,
          child: Icon(Icons.call_merge, size: 13, color: t.warning),
        ),
      ),
    );
  }
}
