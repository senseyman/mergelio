import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/tokens.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../domain/git/models.dart';
import '../../state/feedback.dart';
import '../../state/lfs.dart';
import '../../state/repo_actions.dart';
import '../../state/repo_data.dart';
import '../../state/settings.dart';
import '../../state/settings_controller.dart';
import '../../state/undo_stack.dart';
import '../../state/workspace.dart';
import '../common/confirm.dart';
import '../common/dialogs.dart';
import 'lfs_prune_flow.dart';
import 'lfs_push_guard.dart';
import 'repo_op_dialogs.dart';
import 'shell_widgets.dart';
import '../../state/merge_prediction.dart';
import '../common/merge_forecast_text.dart';

/// Bottom action bar: undo/redo pinned left, git operations centred with a
/// single divider between the network and branch-ops groups. The network
/// buttons open split menus upward and run against the active repo's remote.
class AppBottomBar extends ConsumerWidget {
  const AppBottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final path = ref.watch(workspaceProvider).activeTab?.path;
    final remotes = path == null
        ? const <String>[]
        : (ref.watch(repoDataProvider(path)).valueOrNull?.remotes ??
              const <String>[]);
    final hasRemote = path != null && remotes.isNotEmpty;
    final working = path == null
        ? const <WorkingFile>[]
        : (ref.watch(repoDataProvider(path)).valueOrNull?.working ??
              const <WorkingFile>[]);
    final lfsReady =
        path != null &&
        (ref
                .watch(lfsReadyProvider(workingTreeLfsSource(path, working)))
                .valueOrNull ??
            false);
    final busy = ref.watch(busyProvider) != null;
    // Fetching has its own lane, so only another fetch, or a pull, which fetches
    // too, stands in its way.
    final fetching = ref.watch(fetchBusyProvider) != null;
    final actions = path == null ? null : ref.read(repoActionsProvider(path));
    // Pull strategy and autostash are preferences, not menu entries: the plain
    // Pull obeys them, and the menu still offers the other strategy outright.
    final defaults = ref.watch(settingsProvider.select(pullDefaults));
    final autostash = defaults.autostash;
    final fetchNotes = ref.watch(
      settingsProvider.select((s) => s.fetchNotesWithFetch),
    );
    // Pulling merges here, and merging would conflict: said on the button,
    // before the pull starts, rather than after.
    final pullForecast = path == null
        ? null
        : ref.watch(liveMergeForecastProvider(path).select((f) => f.pull));
    final pullWarning = pullForecast == null || pullForecast.clean
        ? null
        : forecastTooltip(
            l.cpPullConflicts(pullForecast.conflicts.length),
            pullForecast,
            l,
          );
    final undo = path == null
        ? const UndoState()
        : ref.watch(undoProvider(path));

    // A disabled network op explains the actual reason it is unavailable.
    void whyDisabled({bool running = false}) {
      final reason = path == null
          ? l.bbOpenRepoFirst
          : running
          ? l.bbOperationRunning
          : l.bbNoRemote;
      ref.read(toastProvider.notifier).show(reason, kind: ToastKind.warning);
    }

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: t.bgApp,
        border: Border(top: BorderSide(color: t.border)),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 12,
            top: 0,
            bottom: 0,
            child: Row(
              children: [
                BarIconButton(
                  icon: Icons.undo,
                  tooltip: undo.canUndo
                      ? l.bbUndoLabelled(undo.undoLabel!)
                      : l.bbUndo,
                  onPressed: undo.canUndo && actions != null
                      ? actions.undo
                      : null,
                ),
                BarIconButton(
                  icon: Icons.redo,
                  tooltip: undo.canRedo
                      ? l.bbRedoLabelled(undo.redoLabel!)
                      : l.bbRedo,
                  onPressed: undo.canRedo && actions != null
                      ? actions.redo
                      : null,
                ),
              ],
            ),
          ),
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _OpButton(
                          icon: Icons.download_outlined,
                          label: l.opFetch,
                          enabled: hasRemote && !fetching,
                          onDisabledTap: () => whyDisabled(running: fetching),
                          items: () => [
                            _Op(
                              l.bbFetchOrigin,
                              () => actions!.fetch(remote: 'origin'),
                            ),
                            _Op(l.bbFetchAllRemotes, () => actions!.fetch()),
                            for (final r in remotes)
                              _Op(
                                l.actFetchNotes(r),
                                () => actions!.fetchNotes(r),
                              ),
                            _Op(
                              l.prefsFetchNotesWithFetch,
                              () async => ref
                                  .read(settingsProvider.notifier)
                                  .setFetchNotesWithFetch(!fetchNotes),
                              checked: fetchNotes,
                            ),
                            if (lfsReady)
                              _Op(
                                l.lfsOpFetchAll,
                                () => actions!.lfsFetchAll(),
                              ),
                            if (lfsReady)
                              _Op(
                                l.lfsOpPrune,
                                () => showLfsPruneFlow(context, ref, path),
                              ),
                          ],
                        ),
                        _OpButton(
                          icon: Icons.south_west,
                          label: l.opPull,
                          warning: pullWarning,
                          enabled: hasRemote && !busy,
                          onDisabledTap: () => whyDisabled(running: busy),
                          items: () => [
                            _Op(
                              l.opPull,
                              () => actions!.pull(
                                rebase: defaults.rebase,
                                autostash: autostash,
                              ),
                            ),
                            // The strategy the preference did not pick, so
                            // both are always one click away.
                            _Op(
                              defaults.rebase ? l.bbPullMerge : l.opPullRebase,
                              () => actions!.pull(
                                rebase: !defaults.rebase,
                                autostash: autostash,
                              ),
                            ),
                            // Refuses to reconcile a diverged history instead
                            // of writing a merge nobody asked for.
                            _Op(
                              l.bbPullFfOnly,
                              () => actions!.pull(
                                ffOnly: true,
                                autostash: autostash,
                              ),
                            ),
                            // Fetch every remote, then pull the current
                            // branch's upstream.
                            _Op(l.bbPullAllRemotes, () async {
                              await actions!.fetch();
                              await actions.pull(
                                rebase: defaults.rebase,
                                autostash: autostash,
                              );
                            }),
                            if (lfsReady)
                              _Op(l.lfsOpPull, () => actions!.lfsPull()),
                          ],
                        ),
                        _OpButton(
                          icon: Icons.north_east,
                          label: l.opPush,
                          enabled: hasRemote && !busy,
                          onDisabledTap: () => whyDisabled(running: busy),
                          items: () => [
                            _Op(l.opPushOrigin, () async {
                              if (path == null) return;
                              if (await confirmLfsPushReady(
                                context,
                                ref,
                                path,
                              )) {
                                await actions!.push();
                              }
                            }),
                            _Op(l.opForcePush, () async {
                              final ok = await confirmDestructive(
                                ref,
                                context,
                                title: l.bbForcePushTitle,
                                body: l.bbForcePushBody,
                                confirmLabel: l.bbForcePush,
                              );
                              if (!ok || path == null || !context.mounted) {
                                return;
                              }
                              if (await confirmLfsPushReady(
                                context,
                                ref,
                                path,
                              )) {
                                await actions!.push(force: true);
                              }
                            }, danger: true),
                            _Op(l.opPushOptions, () async {
                              if (path != null) {
                                await showPushDialog(context, ref, path);
                              }
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const BarSeparator(),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BarTextButton(
                          icon: Icons.call_split,
                          label: l.bbBranch,
                          onPressed: path == null
                              ? null
                              : () => showBranchDialog(context, ref, path),
                        ),
                        BarTextButton(
                          icon: Icons.merge,
                          label: l.bbMerge,
                          onPressed: path == null
                              ? null
                              : () => showMergeDialog(context, ref, path),
                        ),
                        BarTextButton(
                          icon: Icons.inventory_2_outlined,
                          label: l.bbStash,
                          onPressed: path == null
                              ? null
                              : () => showStashDialog(context, ref, path),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A single entry in a network split menu.
class _Op {
  final String label;
  final Future<void> Function() run;
  final bool danger;

  /// Non-null for an on/off entry, drawn with a tick when on.
  final bool? checked;
  const _Op(this.label, this.run, {this.danger = false, this.checked});
}

/// Bar button that opens its menu upward (there is no room below at the screen
/// bottom, so showMenu flips it up). Disabled buttons still explain themselves.
class _OpButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool enabled;
  final VoidCallback onDisabledTap;
  final List<_Op> Function() items;

  /// A warning about what the button would do, shown as a mark on it with
  /// the warning as its tooltip.
  final String? warning;

  const _OpButton({
    required this.icon,
    required this.label,
    required this.enabled,
    required this.onDisabledTap,
    required this.items,
    this.warning,
  });

  void _open(BuildContext context) {
    final box = context.findRenderObject()! as RenderBox;
    // Anchor at the button's top edge; at the screen bottom the menu flips up.
    final topCentre = box.localToGlobal(Offset(box.size.width / 2, 0));
    final t = context.tokens;
    // Uses the shared themed menu helper for a consistent app look.
    showContextMenu<_Op>(
      context: context,
      position: topCentre,
      items: [
        for (final op in items())
          if (op.checked != null)
            CheckedPopupMenuItem<_Op>(
              value: op,
              height: 38,
              checked: op.checked!,
              child: Text(
                op.label,
                style: TextStyle(fontSize: 13, color: t.textPrimary),
              ),
            )
          else
            PopupMenuItem<_Op>(
              value: op,
              height: 38,
              child: Text(
                op.label,
                style: TextStyle(
                  fontSize: 13,
                  color: op.danger ? t.danger : t.textPrimary,
                ),
              ),
            ),
      ],
    ).then((op) => op?.run());
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final button = Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(t.rButton),
      child: InkWell(
        borderRadius: BorderRadius.circular(t.rButton),
        hoverColor: t.hover,
        onTap: enabled ? () => _open(context) : onDisabledTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: enabled ? t.textMuted : t.textFaint),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: enabled ? t.textPrimary : t.textFaint,
                ),
              ),
              if (warning != null) ...[
                const SizedBox(width: 4),
                Semantics(
                  label: warning,
                  child: Icon(
                    Icons.warning_amber_rounded,
                    size: 14,
                    color: t.warning,
                  ),
                ),
              ],
              Icon(Icons.arrow_drop_up, size: 16, color: t.textFaint),
            ],
          ),
        ),
      ),
    );
    // The whole button explains its warning: the mark alone is too small a
    // target to find the explanation by.
    return warning == null ? button : Tooltip(message: warning, child: button);
  }
}
