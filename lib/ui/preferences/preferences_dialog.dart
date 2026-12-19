import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/ssh_keys.dart';
import '../../domain/theme_io.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../l10n/language_names.dart';
import '../../state/feedback.dart';
import '../../state/settings_controller.dart';
import '../../state/workspace.dart';
import '../common/dialogs.dart';
import '../graph/commit_columns.dart';
import 'ai_tab.dart';
import 'editor_command_row.dart';
import 'forge_account_row.dart';
import 'logs_row.dart';
import 'network_tab.dart';
import 'notifications_tab.dart';
import 'prefs_rows.dart';
import 'repo_config_tab.dart';
import 'ssh_key_error_text.dart';
import 'updates_tab.dart';

/// Preferences, in sections. All edits apply live and
/// persist through the settings controller.
Future<void> showPreferencesDialog(BuildContext context) => showAppModal<void>(
  context: context,
  title: AppLocalizations.of(context).prefsTitle,
  icon: Icons.settings_outlined,
  width: 760,
  body: const SizedBox(height: 460, child: _PrefsBody()),
);

/// Sections listed down the left, the chosen one on the right. Only the
/// chosen section is built, so a section that reads something when it opens
/// does so when it is picked, not when Preferences opens.
class _PrefsBody extends ConsumerStatefulWidget {
  const _PrefsBody();

  @override
  ConsumerState<_PrefsBody> createState() => _PrefsBodyState();
}

class _PrefsBodyState extends ConsumerState<_PrefsBody> {
  int _index = 0;

  void _select(int i) {
    // Fields here save when they lose focus. Let them, before the section
    // holding them is taken down: the focus change lands in a microtask,
    // ahead of the frame that rebuilds.
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    // The repository on screen, not one the dashboard is covering.
    final repo = ref.watch(workspaceProvider.select((w) => w.shownTab?.path));
    final labels = [
      l.prefsTabGeneral,
      l.prefsTabRepository,
      l.prefsTabNotifications,
      l.prefsTabAppearance,
      l.prefsTabShortcuts,
      l.prefsTabCredentials,
      l.prefsTabNetwork,
      l.prefsTabAi,
      l.prefsTabUpdates,
    ];
    final Widget section = switch (_index) {
      0 => const _GeneralTab(),
      1 => RepoConfigTab(repoPath: repo),
      2 => const NotificationsTab(),
      3 => const _AppearanceTab(),
      4 => const _ShortcutsTab(),
      5 => const _CredentialsTab(),
      6 => NetworkTab(repoPath: repo),
      7 => const AiTab(),
      _ => const UpdatesTab(),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 170,
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 4),
            children: [
              for (var i = 0; i < labels.length; i++)
                _SectionRow(
                  key: ValueKey('prefs-section-$i'),
                  label: labels[i],
                  selected: i == _index,
                  onTap: () => _select(i),
                ),
            ],
          ),
        ),
        VerticalDivider(width: 1, thickness: 1, color: t.border),
        Expanded(
          // Keyed so switching sections never hands one section's state to
          // another of the same type.
          child: KeyedSubtree(key: ValueKey(_index), child: section),
        ),
      ],
    );
  }
}

/// One entry in the section list.
class _SectionRow extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _SectionRow({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      child: Material(
        color: selected ? t.accent.withValues(alpha: 0.16) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected ? t.textPrimary : t.textMuted,
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GeneralTab extends ConsumerWidget {
  const _GeneralTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final s = ref.watch(settingsProvider);
    final c = ref.read(settingsProvider.notifier);
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        _LanguageRow(value: s.localeCode, onChanged: c.setLocaleCode),
        SwitchRow(l.prefsAutoFetch, s.autoFetch, c.setAutoFetch),
        if (s.autoFetch)
          _ChoiceRow(
            l.prefsAutoFetchInterval,
            const ['30', '60', '300', '900', '1800'],
            '${s.autoFetchIntervalSeconds}',
            (v) => c.setAutoFetchInterval(int.parse(v)),
            labelFor: (v) => switch (v) {
              '60' => '1m',
              '300' => '5m',
              '900' => '15m',
              '1800' => '30m',
              _ => '${v}s',
            },
          ),
        SwitchRow(
          l.prefsFetchNotesWithFetch,
          s.fetchNotesWithFetch,
          c.setFetchNotesWithFetch,
        ),
        SwitchRow(
          l.prefsConfirmDestructive,
          s.confirmDestructive,
          c.setConfirmDestructive,
        ),
        SwitchRow(l.prefsRestoreTabs, s.restoreTabs, c.setRestoreTabs),
        _ZoomRow(label: l.prefsZoom, scale: s.uiScale, controller: c),
        _ChoiceRow(
          l.prefsPullStrategy,
          const ['merge', 'rebase'],
          s.pullStrategy,
          c.setPullStrategy,
          labelFor: (v) => v == 'rebase' ? l.strategyRebase : l.strategyMerge,
        ),
        SwitchRow(l.prefsPullAutostash, s.pullAutostash, c.setPullAutostash),
        EditorCommandRow(
          command: s.editorCommand,
          onChanged: c.setEditorCommand,
        ),
        _ChoiceRow(
          l.prefsDateFormat,
          const ['medium', 'iso', 'short'],
          s.dateFormat,
          c.setDateFormat,
          labelFor: (v) => switch (v) {
            'iso' => l.dateIso,
            'short' => l.dateShort,
            _ => l.dateMedium,
          },
        ),
        _ChoiceRow(
          l.prefsClockFormat,
          const ['24h', '12h'],
          s.clockFormat,
          c.setClockFormat,
          labelFor: (v) => v == '12h' ? l.clock12 : l.clock24,
        ),
        const Divider(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            l.prefsGraphColumns,
            style: TextStyle(color: t.textFaint, fontSize: 12),
          ),
        ),
        for (final e in graphColumnLabels(l).entries)
          SwitchRow(
            e.value,
            s.graphCols[e.key] ?? true,
            (_) => c.toggleGraphCol(e.key),
          ),
        SwitchRow(
          l.prefsCompactRows,
          s.graphCompact,
          (_) => c.toggleGraphCompact(),
        ),
        const Divider(height: 20),
        const LogsRow(),
      ],
    );
  }
}

/// UI-zoom control: −/percent/+ stepping the 100–200% scale.
class _ZoomRow extends StatelessWidget {
  final String label;
  final double scale;
  final SettingsController controller;
  const _ZoomRow({
    required this.label,
    required this.scale,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: t.textPrimary, fontSize: 13),
            ),
          ),
          IconButton(
            iconSize: 18,
            visualDensity: VisualDensity.compact,
            tooltip: '⌘−',
            onPressed: scale > 1.0 ? controller.zoomOut : null,
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '${(scale * 100).round()}%',
              textAlign: TextAlign.center,
              style: TextStyle(color: t.textMuted, fontSize: 12),
            ),
          ),
          IconButton(
            iconSize: 18,
            visualDensity: VisualDensity.compact,
            tooltip: '⌘+',
            onPressed: scale < 2.0 ? controller.zoomIn : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

/// Read-only reference of the app's keyboard shortcuts.
class _ShortcutsTab extends StatelessWidget {
  const _ShortcutsTab();

  static List<(String, String)> _shortcutRows(AppLocalizations l) => [
    ('⌘K / ⌘⇧P', l.pfScCommandPalette),
    ('⌘F', l.pfScSearchCommits),
    ('N / ⇧N', l.pfScNextPrevMatch),
    ('⌥↑ / ⌥↓', l.pfScPrevNextConflict),
    ('⌘⏎', l.pfScCommit),
    ('⌘B', l.pfScCreateBranch),
    ('⌘R', l.pfScRefresh),
    ('⌘\\', l.pfScCollapsePanel),
    ('⌘`', l.pfScToggleTerminal),
    ('⌘ + / −', l.pfScZoom),
    ('⌘0', l.pfScResetZoom),
    ('⌘Z', l.pfScUndo),
    ('⌘⇧Z', l.pfScRedo),
    ('⌘,', l.pfScPreferences),
    ('Esc', l.pfScCloseDialog),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        for (final (keys, desc) in _shortcutRows(l))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: t.bgPanel,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: t.border),
                  ),
                  child: Text(
                    keys,
                    style: AppFonts.mns(size: 12, color: t.textPrimary),
                  ),
                ),
                const SizedBox(width: 12),
                // Wraps rather than overflowing when a translation runs long.
                Expanded(
                  child: Text(
                    desc,
                    style: TextStyle(color: t.textMuted, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Shows how Mergelio authenticates with remotes. Editing credentials is
/// delegated to the system (git credential helper / SSH agent) — the app never
/// stores secrets itself.
class _CredentialsTab extends ConsumerStatefulWidget {
  const _CredentialsTab();

  @override
  ConsumerState<_CredentialsTab> createState() => _CredentialsTabState();
}

class _CredentialsTabState extends ConsumerState<_CredentialsTab> {
  final _ssh = SshKeys();
  late Future<List<SshKey>> _keys = _ssh.list();

  void _reload() => setState(() => _keys = _ssh.list());

  Future<void> _generate() async {
    final l = AppLocalizations.of(context);
    final name = await showInputDialog(
      context,
      title: l.pfGenerateSshKey,
      label: l.pfSshKeyFileName,
    );
    if (name == null || name.trim().isEmpty) return;
    try {
      await _ssh.generate(name.trim(), comment: 'mergelio');
      if (!mounted) return;
      ref
          .read(toastProvider.notifier)
          .show(
            l.pfSshKeyGenerated,
            description: l.pfAddPassphraseHint(name.trim()),
            kind: ToastKind.success,
          );
      _reload();
    } on Object catch (e) {
      if (!mounted) return;
      ref
          .read(toastProvider.notifier)
          .show(
            l.pfGenerateFailed,
            description: sshKeyErrorText(l, e),
            kind: ToastKind.error,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Text(
          l.pfAuthentication,
          style: TextStyle(
            color: t.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l.pfAuthBody,
          style: TextStyle(color: t.textMuted, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 20),
        const ForgeAccountsSection(),
        const SizedBox(height: 12),
        // Beside the accounts whose tokens it writes with. Off by default:
        // the app only read from forges before this existed.
        SwitchRow(
          l.pfForgeWrites,
          ref.watch(settingsProvider.select((s) => s.forgeWritesEnabled)),
          ref.read(settingsProvider.notifier).setForgeWritesEnabled,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            l.pfForgeWritesBody,
            style: TextStyle(color: t.textMuted, fontSize: 12, height: 1.5),
          ),
        ),
        const SizedBox(height: 20),
        const Divider(height: 1),
        const SizedBox(height: 20),
        Row(
          children: [
            Text(
              l.pfSshKeys,
              style: TextStyle(
                color: t.textFaint,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: _generate,
              child: Text(l.pfGenerateKeyMenu, style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
        FutureBuilder(
          future: _keys,
          builder: (context, snap) {
            final keys = snap.data ?? const <SshKey>[];
            if (snap.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(12),
                child: Center(
                  child: SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              );
            }
            if (keys.isEmpty) {
              return Text(
                l.pfNoSshKeys,
                style: TextStyle(color: t.textFaint, fontSize: 12),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final k in keys)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Icon(Icons.key_outlined, size: 14, color: t.textFaint),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                k.name,
                                style: TextStyle(
                                  color: t.textPrimary,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                k.publicKey.split(' ').take(2).join(' '),
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.mns(
                                  size: 11,
                                  color: t.textFaint,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Tooltip(
                          message: l.pfCopyPublicKey,
                          child: IconButton(
                            iconSize: 15,
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.copy_outlined),
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: k.publicKey),
                              );
                              ref
                                  .read(toastProvider.notifier)
                                  .show(
                                    l.pfPublicKeyCopied,
                                    kind: ToastKind.success,
                                  );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _AppearanceTab extends ConsumerWidget {
  const _AppearanceTab();

  static const _presets = [
    0xFF6E7BFF,
    0xFF4C5BF5,
    0xFF0E9F6E,
    0xFFB54708,
    0xFFD92D20,
    0xFF7A5AF8,
    0xFF0BA5EC,
    0xFFDD2590,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final s = ref.watch(settingsProvider);
    final c = ref.read(settingsProvider.notifier);
    final base = AppTokens.defaultBranchPalette;
    final themeLabels = {
      'dark': l.themeDark,
      'light': l.themeLight,
      'system': l.themeSystem,
    };

    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        _ChoiceRow(
          l.prefsTheme,
          const ['dark', 'light', 'system'],
          switch (s.themeMode) {
            ThemeMode.light => 'light',
            ThemeMode.system => 'system',
            ThemeMode.dark => 'dark',
          },
          (v) => c.setThemeMode(switch (v) {
            'light' => ThemeMode.light,
            'system' => ThemeMode.system,
            _ => ThemeMode.dark,
          }),
          labelFor: (v) => themeLabels[v] ?? v,
        ),
        _ChoiceRow(
          l.prefsGroupStyle,
          const ['dropdown', 'pills', 'rail'],
          s.groupStyle,
          c.setGroupStyle,
        ),
        const SizedBox(height: 8),
        Text(l.prefsAccent, style: TextStyle(color: t.textFaint, fontSize: 12)),
        _ColorRow(
          selected: s.accentValue,
          onPick: (argb) => c.setAccent(Color(argb)),
        ),
        const SizedBox(height: 12),
        Text(
          l.prefsBranchColours,
          style: TextStyle(color: t.textFaint, fontSize: 12),
        ),
        for (var i = 0; i < base.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(color: t.textFaint, fontSize: 11),
                  ),
                ),
                Expanded(
                  child: _ColorRow(
                    selected:
                        s.branchColorOverrides['$i'] ?? base[i].toARGB32(),
                    onPick: (argb) => c.setBranchColor(i, Color(argb)),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Row(
          children: [
            TextButton(
              onPressed: c.resetBranchColors,
              child: Text(l.prefsResetColours),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                final spec = c.currentTheme('mergelio-custom', [
                  for (final b in base) b.toARGB32(),
                ]);
                Clipboard.setData(ClipboardData(text: spec.encode()));
                ref
                    .read(toastProvider.notifier)
                    .show(l.pfThemeJsonCopied, kind: ToastKind.success);
              },
              child: Text(l.export),
            ),
            TextButton(
              onPressed: () async {
                final raw = await showInputDialog(
                  context,
                  title: l.pfImportTheme,
                  label: l.pfPasteThemeJson,
                );
                if (raw == null) return;
                try {
                  c.applyTheme(ThemeSpec.decode(raw));
                } on Object {
                  ref
                      .read(toastProvider.notifier)
                      .show(l.pfInvalidThemeJson, kind: ToastKind.error);
                }
              },
              child: Text(l.import),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          l.prefsSavedThemes,
          style: TextStyle(color: t.textFaint, fontSize: 12),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final name in s.savedThemes.keys)
              InputChip(
                label: Text(name, style: const TextStyle(fontSize: 12)),
                onPressed: () {
                  c.applySavedTheme(name);
                  ref
                      .read(toastProvider.notifier)
                      .show(l.pfThemeApplied(name), kind: ToastKind.success);
                },
                onDeleted: () => c.deleteSavedTheme(name),
              ),
            ActionChip(
              avatar: const Icon(Icons.add, size: 15),
              label: Text(
                l.prefsSaveCurrent,
                style: const TextStyle(fontSize: 12),
              ),
              onPressed: () async {
                final name = await showInputDialog(
                  context,
                  title: l.pfSaveTheme,
                  label: l.pfThemeName,
                );
                if (name == null || name.trim().isEmpty) return;
                c.saveTheme(name.trim(), [for (final b in base) b.toARGB32()]);
                ref
                    .read(toastProvider.notifier)
                    .show(l.pfThemeSaved(name), kind: ToastKind.success);
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _ChoiceRow extends StatelessWidget {
  final String label;
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;
  // Maps an option code to its display label; identity by default.
  final String Function(String)? labelFor;
  const _ChoiceRow(
    this.label,
    this.options,
    this.value,
    this.onChanged, {
    this.labelFor,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: t.textPrimary, fontSize: 13),
            ),
          ),
          for (final o in options)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: ChoiceChip(
                label: Text(
                  labelFor?.call(o) ?? o,
                  style: const TextStyle(fontSize: 12),
                ),
                selected: value == o,
                onSelected: (_) => onChanged(o),
              ),
            ),
        ],
      ),
    );
  }
}

/// The UI language. A dropdown rather than chips: there are too many
/// languages for one row, and each is listed under its own name.
class _LanguageRow extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _LanguageRow({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final choices = languageChoices();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l.prefsLanguage,
              style: TextStyle(color: t.textPrimary, fontSize: 13),
            ),
          ),
          const SizedBox(width: 8),
          DropdownButton<String>(
            key: const ValueKey('pref-language'),
            // A stored code for a language no longer shipped reads as
            // "System", which is also what the app falls back to.
            value: choices.contains(value) ? value : '',
            isDense: true,
            dropdownColor: t.bgElevated,
            style: TextStyle(color: t.textPrimary, fontSize: 13),
            items: [
              for (final code in choices)
                DropdownMenuItem(
                  value: code,
                  child: Text(
                    code.isEmpty ? l.languageSystem : languageEndonym(code),
                  ),
                ),
            ],
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ],
      ),
    );
  }
}

class _ColorRow extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onPick;
  const _ColorRow({required this.selected, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final isPreset = _AppearanceTab._presets.contains(selected);
    return Wrap(
      spacing: 6,
      children: [
        for (final c in _AppearanceTab._presets)
          InkWell(
            onTap: () => onPick(c),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: Color(c),
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected == c ? t.textPrimary : t.border,
                  width: selected == c ? 2 : 1,
                ),
              ),
            ),
          ),
        // Free-form colour: shows the current custom colour (highlighted when
        // the selection is not one of the presets) and prompts for a hex value.
        InkWell(
          onTap: () async {
            final raw = await showInputDialog(
              context,
              title: l.pfCustomColour,
              label: l.pfHexHint,
            );
            if (raw == null) return;
            final argb = parseHexColor(raw);
            if (argb != null) onPick(argb);
          },
          child: Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isPreset ? null : Color(selected),
              shape: BoxShape.circle,
              border: Border.all(
                color: isPreset ? t.border : t.textPrimary,
                width: isPreset ? 1 : 2,
              ),
            ),
            child: isPreset
                ? Icon(Icons.colorize, size: 12, color: t.textFaint)
                : null,
          ),
        ),
      ],
    );
  }
}

/// Parses a #RRGGBB or #AARRGGBB hex string to an opaque ARGB int, or null when
/// the input is not a valid 6/8-digit hex colour.
int? parseHexColor(String s) {
  final clean = s.replaceAll('#', '').trim();
  final hex = clean.length == 8 ? clean.substring(2) : clean;
  if (hex.length != 6) return null;
  final v = int.tryParse(hex, radix: 16);
  return v == null ? null : 0xFF000000 | v;
}
