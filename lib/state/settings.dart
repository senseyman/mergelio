import 'package:flutter/material.dart' show ThemeMode;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings.freezed.dart';
part 'settings.g.dart';

/// Auto-fetch poll interval floor, in seconds. A tick is a full
/// `git fetch --all --prune` — a connection handshake per remote, per repo —
/// so a shorter period looks like abuse to a host and keeps the git
/// subprocess pool busy on work nobody asked for.
const kMinAutoFetchIntervalSeconds = 30;

/// Default auto-fetch poll interval, in seconds (5 minutes).
const kDefaultAutoFetchIntervalSeconds = 300;

/// Pull-request panel refresh floor, in seconds. A tick costs about 21
/// GitHub requests (see `kForgeRequestsPerOpen`), so a shorter period spends
/// a token's 5,000-an-hour budget for no benefit: CI rarely finishes and a
/// review rarely lands inside two minutes of the last tick.
const kMinForgeRefreshIntervalSeconds = 120;

/// Default pull-request panel refresh interval, in seconds (ten minutes).
const kDefaultForgeRefreshIntervalSeconds = 600;

/// Offered thresholds, in seconds, for a long-running operation notification.
const kNotifyLongOpChoices = [5, 10, 30, 60];

/// Brings a stored settings blob forward to the current rules. Earlier builds
/// offered 5s and 15s poll intervals; those values are raised to the floor
/// rather than left to poll at a rate the app no longer allows.
AppSettings migrateSettings(AppSettings s) {
  var next = s;
  if (next.autoFetchIntervalSeconds < kMinAutoFetchIntervalSeconds) {
    next = next.copyWith(
      autoFetchIntervalSeconds: kMinAutoFetchIntervalSeconds,
    );
  }
  if (next.forgeRefreshIntervalSeconds < kMinForgeRefreshIntervalSeconds) {
    next = next.copyWith(
      forgeRefreshIntervalSeconds: kMinForgeRefreshIntervalSeconds,
    );
  }
  return next;
}

/// The flags a pull carries when the user asked for a pull and nothing more:
/// the strategy preference decides rebase vs merge, and autostash decides
/// whether a dirty working tree stops the pull or is shelved for it.
({bool rebase, bool autostash}) pullDefaults(AppSettings s) =>
    (rebase: s.pullStrategy == 'rebase', autostash: s.pullAutostash);

/// Persisted app settings. Immutable (freezed), JSON-serialisable for storage.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(ThemeMode.dark) ThemeMode themeMode,
    @Default(0xFF6E7BFF) int accentValue,
    @Default(264.0) double leftWidth,
    @Default(360.0) double rightWidth,
    @Default(0.64) double diffHeight,
    @Default(false) bool leftCollapsed,
    // Per-section collapse state in the left panel, keyed by section id.
    @Default({}) Map<String, bool> collapsedSections,
    // Graph meta columns; a column absent from the map is shown.
    @Default({}) Map<String, bool> graphCols,
    @Default(false) bool graphCompact,
    // Graph column widths (px). Branch gutter is a hard width; the rail is a
    // hard width too, clipping the graph when set narrower than it needs. 0
    // means auto-size the rail to the graph.
    @Default(116.0) double graphBranchWidth,
    @Default(0.0) double graphRailWidth,
    // Diff sheet: split vs inline view.
    @Default(false) bool diffSplit,
    // Diff sheet: 'show' | 'ignoreChange' | 'ignoreAll' whitespace handling,
    // and lines of context around each change.
    @Default('show') String diffWhitespace,
    @Default(3) int diffContextLines,
    // General preferences.
    @Default(false) bool autoFetch,
    // Auto-fetch poll interval in seconds (only used while autoFetch is on).
    @Default(kDefaultAutoFetchIntervalSeconds) int autoFetchIntervalSeconds,
    // Every fetch, auto-fetch included, also merges each remote's git notes.
    // Off by default: merging notes writes a notes commit, which is not
    // something a fetch does unasked.
    @Default(false) bool fetchNotesWithFetch,
    // Pull-request panel refresh interval in seconds. Only ever consulted
    // while a token is connected — see kMinForgeRefreshIntervalSeconds for
    // why the floor sits above auto-fetch's.
    @Default(kDefaultForgeRefreshIntervalSeconds)
    int forgeRefreshIntervalSeconds,
    @Default(true) bool confirmDestructive,
    @Default(true) bool restoreTabs,
    // 'merge' | 'rebase' — default strategy for Pull.
    @Default('merge') String pullStrategy,
    // Shelve and restore uncommitted work around a pull, so a dirty tree does
    // not turn every pull into an error.
    @Default(true) bool pullAutostash,
    // Command that opens a file for editing, with {file} and {line} filled
    // in. '' opens it with the platform's default app.
    @Default('') String editorCommand,
    // 'medium' (Jul 2, 2026) | 'iso' (2026-07-02) | 'short' (07/02/26).
    @Default('medium') String dateFormat,
    // '24h' (14:33) | '12h' (2:33 PM) — used wherever a clock is shown.
    @Default('24h') String clockFormat,
    // Per-index branch-palette colour overrides (ARGB); missing = default.
    @Default({}) Map<String, int> branchColorOverrides,
    // Saved themes by name → JSON blob.
    @Default({}) Map<String, String> savedThemes,
    // Self-hosted forge installations: 'host' or 'host:port' → forge kind
    // name ('github' / 'gitlab'). github.com and gitlab.com are never stored;
    // they are always known. No secrets here — tokens live in the git
    // credential helper.
    @Default({}) Map<String, String> forgeServers,
    // UI language: '' follows the system locale, else a language code.
    @Default('') String localeCode,
    // Update checks. '' means the question has not been put to the user yet;
    // 'on' and 'off' are their answer. Checking is a network call out of a Git
    // client, so it never starts on its own.
    @Default('') String updateConsent,
    // How forge and update requests reach the network: 'auto' does what git
    // would, 'manual' uses proxyUrl, 'off' goes direct. Git's own commands
    // always follow git's configuration.
    @Default('auto') String proxyMode,
    @Default('') String proxyUrl,
    // Whether manual and off also apply to git's fetch, pull, push and clone,
    // overriding git's own proxy configuration for those commands.
    @Default(false) bool proxyForGit,
    // Local Ollama server. Off until switched on, and nothing is contacted
    // while it is. '' address means Ollama's default local one; '' model
    // means none chosen yet.
    @Default(false) bool ollamaEnabled,
    @Default('') String ollamaUrl,
    @Default('') String ollamaModel,
    // A release the user dismissed, as "1.5.0+16". Cleared by the next one.
    @Default('') String updateSkippedVersion,
    // Epoch ms of the last completed check; 0 means never.
    @Default(0) int updateLastCheckMs,
    // UI zoom (text/icon scale), 1.0–2.0 per the 100–200% accessibility NFR.
    @Default(1.0) double uiScale,
    // Repo-group switcher style: 'dropdown' | 'pills' | 'rail'.
    @Default('dropdown') String groupStyle,
    // Terminal dock: open state + height, both restored across sessions.
    @Default(false) bool terminalOpen,
    @Default(240.0) double terminalHeight,
    // Window size, restored on launch.
    @Default(1440.0) double windowWidth,
    @Default(900.0) double windowHeight,
    // Window position, restored on launch. Null until the window is first
    // moved, and re-validated against the connected displays on every launch.
    double? windowX,
    double? windowY,
    // Show changed-file lists grouped into a directory tree vs a flat list.
    @Default(true) bool filesAsTree,
    // Files mode: navigator width, and whether gitignored entries are hidden.
    @Default(300.0) double filesNavWidth,
    @Default(false) bool filesHideIgnored,
    @Default(false) bool filesNavCollapsed,
    // Desktop notifications. The master switch silences everything when off;
    // each event kind then has its own global default that a repo can
    // override. Off by default: a Git client should not speak up unasked.
    @Default(false) bool notificationsEnabled,
    @Default(false) bool notifyLongOps,
    @Default(false) bool notifyCi,
    @Default(false) bool notifyPullRequests,
    // How long an operation must run before finishing it is worth a
    // notification, in seconds.
    @Default(10) int notifyLongOpSeconds,
    // Whether Mergelio may write to a forge on the person's behalf —
    // comment, reply, review. Off by default: the app only ever read from
    // forges before, and turning that into writing is the person's call.
    @Default(false) bool forgeWritesEnabled,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}

/// Whether the sidebar section [id] is showing, given the sections someone
/// has collapsed.
///
/// The map records only the exceptions, so a section nobody has touched is
/// open. [defaultOpen] flips that for sections that start life collapsed —
/// the reflog does, being a recovery tool rather than something read daily —
/// which means its stored entry reads the opposite way round from every
/// other section's. Getting that backwards silently reopens it for everyone,
/// so the rule lives here once instead of at each call site.
///
/// Takes the map rather than the settings because the sidebar already holds
/// one: branch folders remember their own collapse in the same store.
bool sectionOpenIn(
  Map<String, bool> collapsed,
  String id, {
  bool defaultOpen = true,
}) => !(collapsed[id] ?? !defaultOpen);

extension SectionVisibility on AppSettings {
  /// Whether the section [id] is showing. See [sectionOpenIn] for the rule.
  bool sectionOpen(String id, {bool defaultOpen = true}) =>
      sectionOpenIn(collapsedSections, id, defaultOpen: defaultOpen);
}
