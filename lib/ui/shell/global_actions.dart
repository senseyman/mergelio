import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pub_semver/pub_semver.dart';

import '../../domain/search.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/graph_selection.dart';
import '../../state/lfs.dart';
import '../../state/release_notes.dart';
import '../../state/repo_actions.dart';
import '../../state/repo_data.dart';
import '../../state/repo_watcher.dart';
import '../../state/review.dart';
import '../../state/settings.dart';
import '../../state/settings_controller.dart';
import '../../state/search.dart';
import '../../state/workspace.dart';
import '../palette/command_palette.dart';
import '../review/review_picker.dart';
import '../workspace/apply_patch_dialog.dart';
import '../workspace/branch_switch.dart';
import '../insight/repo_insights_panel.dart';
import '../workspace/hooks_panel.dart';
import '../workspace/branch_cleanup.dart';
import '../workspace/maintenance_panel.dart';
import '../workspace/remote_dialog.dart';
import '../workspace/signature_audit_panel.dart';
import 'lfs_prune_flow.dart';
import 'lfs_push_guard.dart';
import 'repo_op_dialogs.dart';

/// App-wide actions shared by the keyboard dispatcher and toolbar buttons, so
/// clicking the toolbar and pressing the shortcut do exactly the same thing.

/// Opens the commit search bar over the graph. No-op without an open repo.
void openGlobalSearch(WidgetRef ref) {
  if (ref.read(workspaceProvider).shownTab == null) return;
  ref.read(searchQueryProvider.notifier).state = const CommitQuery(text: '');
}

/// Opens the release notes tab on the running version. An open tab keeps what
/// it already shows.
Future<void> openCurrentReleaseNotes(WidgetRef ref) async {
  final Version current;
  try {
    current = await ref.read(currentReleaseProvider.future);
  } catch (_) {
    return;
  }
  ref.read(workspaceProvider.notifier).openReleaseNotes([current]);
}

/// Opens the command palette with network ops, checkouts and fly-to commits.
void openGlobalPalette(BuildContext context, WidgetRef ref) {
  final l = AppLocalizations.of(context);
  final ws = ref.read(workspaceProvider);
  if (ws.dashboard) {
    // Nothing on the dashboard belongs to one repository, so the palette
    // offers the way into each rather than commands for the one hidden
    // underneath.
    final ctl = ref.read(workspaceProvider.notifier);
    showCommandPalette(
      context,
      commands: [
        for (final tab in ws.visibleTabs)
          PaletteCommand(
            l.dashPaletteGoTo(tab.name),
            Icons.folder_outlined,
            () async => ctl.setActive(tab.id),
          ),
        PaletteCommand(
          l.rnTabTitle,
          Icons.auto_awesome_outlined,
          () => openCurrentReleaseNotes(ref),
        ),
      ],
    );
    return;
  }
  final path = ws.shownTab?.path;
  if (path == null) return;
  final actions = ref.read(repoActionsProvider(path));
  final data = ref.read(repoDataProvider(path)).valueOrNull;
  final lfsReady =
      ref
          .read(
            lfsReadyProvider(
              workingTreeLfsSource(path, data?.working ?? const []),
            ),
          )
          .valueOrNull ??
      false;
  final cmds = <PaletteCommand>[
    PaletteCommand(
      l.repoRefresh,
      Icons.refresh,
      () async => ref.read(repoWatcherProvider).refresh(path),
    ),
    PaletteCommand('Fetch', Icons.download_outlined, () => actions.fetch()),
    PaletteCommand('Pull', Icons.south_west, () {
      final pull = pullDefaults(ref.read(settingsProvider));
      return actions.pull(rebase: pull.rebase, autostash: pull.autostash);
    }),
    // Downloads need a remote to come from; pruning is local.
    if (lfsReady && (data?.remotes.isNotEmpty ?? false)) ...[
      PaletteCommand(l.lfsOpPull, Icons.south_west, () => actions.lfsPull()),
      PaletteCommand(
        l.lfsOpFetchAll,
        Icons.download_outlined,
        () => actions.lfsFetchAll(),
      ),
    ],
    if (lfsReady) ...[
      PaletteCommand(
        l.lfsOpPrune,
        Icons.cleaning_services_outlined,
        () => showLfsPruneFlow(context, ref, path),
      ),
    ],
    PaletteCommand('Push', Icons.north_east, () async {
      if (context.mounted && await confirmLfsPushReady(context, ref, path)) {
        await actions.push();
      }
    }),
    PaletteCommand(l.opPushOptions, Icons.north_east, () async {
      if (!context.mounted) return;
      await showPushDialog(context, ref, path);
    }),
    // No default refspec carries notes, so each remote gets its own pair.
    for (final r in data?.remotes ?? const <String>[]) ...[
      PaletteCommand(
        l.actPushNotes(r),
        Icons.sticky_note_2_outlined,
        () => actions.pushNotes(r),
      ),
      PaletteCommand(
        l.actFetchNotes(r),
        Icons.sticky_note_2_outlined,
        () => actions.fetchNotes(r),
      ),
    ],
    PaletteCommand(l.apcPaletteOpen, Icons.healing_outlined, () async {
      if (!context.mounted) return;
      await showApplyPatchFlow(context, ref, path);
    }),
    PaletteCommand(
      l.mntPaletteOpen,
      Icons.cleaning_services_outlined,
      () => showMaintenancePanel(context, path),
    ),
    PaletteCommand(
      l.bcOpen,
      Icons.cleaning_services_outlined,
      () => showBranchCleanup(context, path),
    ),
    PaletteCommand(
      l.hkPaletteOpen,
      Icons.webhook_outlined,
      () => showHooksPanel(context, path),
    ),
    PaletteCommand(
      l.insPaletteOpen,
      Icons.insights_outlined,
      () => showRepoInsights(context, path),
    ),
    PaletteCommand(
      l.sigPaletteAudit,
      Icons.verified_user_outlined,
      () => showSignatureAudit(context, ref, path),
    ),
    PaletteCommand(
      l.tbGlobalSearch,
      Icons.search,
      () async => openGlobalSearch(ref),
    ),
    PaletteCommand(l.rvPaletteReview, Icons.rate_review_outlined, () async {
      if (!context.mounted) return;
      final next = await showReviewPicker(context, ref, repoPath: path);
      if (next != null) ref.read(reviewTargetProvider.notifier).state = next;
    }),
    PaletteCommand('Add remote…', Icons.dns_outlined, () async {
      if (!context.mounted) return;
      final edit = await showRemoteDialog(
        context,
        title: l.sbAddRemoteTitle,
        confirmLabel: l.sbAdd,
        existing: data?.remotes ?? const [],
      );
      if (edit != null) await actions.addRemote(edit.name, edit.url);
    }),
    PaletteCommand(
      l.dashPaletteOpen,
      Icons.space_dashboard_outlined,
      () async => ref.read(workspaceProvider.notifier).showDashboard(),
    ),
    for (final b in data?.branches ?? const [])
      PaletteCommand(
        l.gaCheckoutBranch(b.name),
        Icons.call_split,
        // Routed through activateBranch, not actions.checkout directly, so
        // this consults the same worktree-collision guard as every other
        // checkout entry point. Safe to reuse `context` here: the palette
        // dialog pops itself before running the command (see _Palette._run),
        // so by the time this runs `context` is the long-lived shell context
        // this function was called with, not the palette's own route.
        () => activateBranch(ref, context, path, localBranch: b.name),
      ),
    for (final c in (data?.commits ?? const []).take(200))
      PaletteCommand(
        l.gaFlyToCommit(c.shortSha, c.message),
        Icons.my_location,
        () async => ref.read(selectedCommitProvider.notifier).state = c.sha,
      ),
    PaletteCommand(
      l.rnTabTitle,
      Icons.auto_awesome_outlined,
      () => openCurrentReleaseNotes(ref),
    ),
  ];
  showCommandPalette(context, commands: cmds);
}
