// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get close => 'Schließen';

  @override
  String get apply => 'Anwenden';

  @override
  String get import => 'Importieren';

  @override
  String get export => 'Exportieren';

  @override
  String get tooltipTerminal => 'Terminal (⌘`)';

  @override
  String get tooltipSearch => 'Suchen (⌘F)';

  @override
  String get tooltipPalette => 'Befehlspalette (⌘K)';

  @override
  String get tooltipPreferences => 'Einstellungen (⌘,)';

  @override
  String get tooltipProfiles => 'Profile';

  @override
  String get tooltipProjectFiles => 'Projektdateien';

  @override
  String get tooltipHistory => 'Verlauf';

  @override
  String get opFetch => 'Fetch';

  @override
  String get opPull => 'Pull';

  @override
  String get opPullRebase => 'Pull (Rebase)';

  @override
  String get opPush => 'Push';

  @override
  String get opPushOrigin => 'Push nach origin';

  @override
  String get opForcePush => 'Force-Push (with lease)';

  @override
  String get opPushOptions => 'Push…';

  @override
  String get welcomeOpen => 'Öffnen';

  @override
  String get welcomeRecents => 'Zuletzt verwendete Repositorys';

  @override
  String get welcomeNoRecents => 'Noch keine zuletzt verwendeten Repositorys';

  @override
  String get prefsTitle => 'Einstellungen';

  @override
  String get prefsTabGeneral => 'Allgemein';

  @override
  String get prefsTabAppearance => 'Darstellung';

  @override
  String get prefsTabShortcuts => 'Tastenkürzel';

  @override
  String get prefsTabCredentials => 'Zugangsdaten';

  @override
  String get prefsAutoFetch => 'Automatischer Fetch';

  @override
  String get prefsFetchNotesWithFetch => 'Notizen bei jedem Fetch mitholen';

  @override
  String get prefsAutoFetchInterval => 'Intervall für automatischen Fetch';

  @override
  String get prefsConfirmDestructive => 'Destruktive Aktionen bestätigen';

  @override
  String get prefsRestoreTabs => 'Tabs beim Start wiederherstellen';

  @override
  String get prefsZoom => 'Zoom';

  @override
  String get prefsGroupStyle => 'Gruppenumschalter';

  @override
  String get prefsPullStrategy => 'Pull-Strategie';

  @override
  String get prefsPullAutostash => 'Autostash beim Pull';

  @override
  String get prefsDateFormat => 'Datumsformat';

  @override
  String get prefsGraphColumns => 'Graph-Spalten';

  @override
  String get prefsCompactRows => 'Kompakte Zeilen';

  @override
  String get prefsLanguage => 'Sprache';

  @override
  String get prefsTheme => 'Design';

  @override
  String get prefsAccent => 'Akzentfarbe';

  @override
  String get prefsBranchColours => 'Branch-Farben';

  @override
  String get prefsResetColours => 'Farben zurücksetzen';

  @override
  String get prefsSavedThemes => 'Gespeicherte Designs';

  @override
  String get prefsSaveCurrent => 'Aktuelles speichern…';

  @override
  String get strategyMerge => 'Merge';

  @override
  String get strategyRebase => 'Rebase';

  @override
  String get dateMedium => 'mittel';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'kurz';

  @override
  String get prefsClockFormat => 'Uhrzeit';

  @override
  String get clock24 => '24 Stunden';

  @override
  String get clock12 => '12 Stunden';

  @override
  String get themeDark => 'dunkel';

  @override
  String get themeLight => 'hell';

  @override
  String get themeSystem => 'System';

  @override
  String get languageSystem => 'System';

  @override
  String get graphHistory => 'VERLAUF';

  @override
  String get graphLoadingOlder => 'Ältere Commits werden geladen…';

  @override
  String get graphCompact => 'Kompakt';

  @override
  String get filterHideMerges => 'Merges ausblenden';

  @override
  String get filterHideTags => 'Tags ausblenden';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'In Diffs…';

  @override
  String get searchContentHelp =>
      'Commits, die diesen Text hinzugefügt oder entfernt haben';

  @override
  String get searchContentRegexHelp =>
      'Commits mit einer hinzugefügten oder entfernten Zeile, die zu diesem regulären Ausdruck passt';

  @override
  String get searchRunning => 'Suche läuft…';

  @override
  String get searchNoMatches => 'Keine Treffer';

  @override
  String get searchAuthorHelp =>
      'Name oder E-Mail, im gesamten Verlauf gesucht';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bis zu $count weitere Treffer im älteren Verlauf — mehr laden',
      one: 'Bis zu $count weiterer Treffer im älteren Verlauf — mehr laden',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Datum';

  @override
  String get filterDateHelp => 'Nach dem Erstellungsdatum des Commits filtern';

  @override
  String get filterDateAny => 'Beliebig';

  @override
  String get filterDateWeek => 'Letzte 7 Tage';

  @override
  String get filterDateMonth => 'Letzte 30 Tage';

  @override
  String get filterDateYear => 'Letzte 12 Monate';

  @override
  String get filterDateCustom => 'Eigener Zeitraum…';

  @override
  String filterDateSince(String date) {
    return 'Seit $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'Bis $date';
  }

  @override
  String get menuCheckout => 'Diesen Commit auschecken';

  @override
  String get menuCreateBranch => 'Branch hier erstellen';

  @override
  String get menuCreateTag => 'Tag hier erstellen';

  @override
  String get menuCherryPick => 'Cherry-Pick';

  @override
  String get menuRevert => 'Revert';

  @override
  String get menuRebaseHere => 'Rebase bis hierher…';

  @override
  String get menuCreateFixup => 'Fixup für diesen Commit vorbereiten';

  @override
  String get menuResetMixed => 'Hierher zurücksetzen (--mixed)';

  @override
  String get menuResetHard => 'Hierher zurücksetzen (--hard)';

  @override
  String get menuEditMessage => 'Nachricht bearbeiten…';

  @override
  String get menuSplitCommit => 'Commit aufteilen…';

  @override
  String get menuCopySummary => 'Zusammenfassung kopieren';

  @override
  String get menuCopyDescription => 'Beschreibung kopieren';

  @override
  String get menuCopyMessage => 'Nachricht kopieren';

  @override
  String get menuCopySha => 'SHA kopieren';

  @override
  String get menuMarkCompare => 'Zum Vergleich markieren';

  @override
  String get menuClearCompareMark => 'Vergleichsmarkierung entfernen';

  @override
  String menuCompareWith(String ref) {
    return 'Mit $ref vergleichen';
  }

  @override
  String get rewordTitle => 'Commit-Nachricht bearbeiten';

  @override
  String get commitMessageUnreadable =>
      'Die Nachricht dieses Commits konnte nicht gelesen werden';

  @override
  String get rewordPushedTitle => 'Gepushten Commit umschreiben?';

  @override
  String rewordPushedBody(String branches) {
    return 'Dieser Commit ist bereits auf $branches. Eine Änderung der Nachricht schreibt den Verlauf um: Der Branch braucht dann einen Force-Push, und alle, die ihn gepullt haben, müssen zurücksetzen.';
  }

  @override
  String get rewordPushedConfirm => 'Trotzdem umschreiben';

  @override
  String splitPushedBody(String branches) {
    return 'Dieser Commit ist bereits auf $branches. Das Aufteilen schreibt den Verlauf um: Der Branch braucht dann einen Force-Push, und alle, die ihn gepullt haben, müssen zurücksetzen.';
  }

  @override
  String get mergeResolveConflicts => 'Konflikte lösen';

  @override
  String get mergeRebase => 'Rebase';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-Pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Revert $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Merge $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Merge $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total gelöst';
  }

  @override
  String get mergeNextUnresolved => 'Nächster ungelöster';

  @override
  String get mergeAbort => 'Abbrechen';

  @override
  String get mergeResolve => 'Lösen';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Commit $sha von $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'Änderungen im Arbeitsverzeichnis';

  @override
  String get a11yCommitGraph => 'Graph des Commit-Verlaufs';

  @override
  String get shellAddRepository => 'Repository hinzufügen';

  @override
  String get shellOpenRepoMenu => 'Öffnen…';

  @override
  String get shellCloneRepoMenu => 'Klonen…';

  @override
  String get shellCreateRepoMenu => 'Erstellen…';

  @override
  String get shellOpenRecentMenu => 'Zuletzt verwendet';

  @override
  String get shellRepoGroup => 'Repository-Gruppe';

  @override
  String get shellAllGroups => 'Alle';

  @override
  String get shellNewGroup => 'Neue Gruppe';

  @override
  String get shellNewGroupMenu => 'Neue Gruppe…';

  @override
  String get shellGroupName => 'Gruppenname';

  @override
  String get shellRenameGroup => 'Gruppe umbenennen';

  @override
  String get shellRenameMenu => 'Umbenennen…';

  @override
  String get shellRenameGroupMenu => 'Gruppe umbenennen…';

  @override
  String get shellDeleteGroupTitle => 'Gruppe löschen?';

  @override
  String get shellDeleteGroupMenu => 'Gruppe löschen…';

  @override
  String shellDeleteGroupBody(String name) {
    return '„$name“ wird aus dem Umschalter entfernt. Die Repositorys darin bleiben geöffnet, ohne Gruppe.';
  }

  @override
  String get shellCloseTab => 'Tab schließen';

  @override
  String get shellCloseOthers => 'Andere schließen';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Aus $name entfernen';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Nach $name verschieben';
  }

  @override
  String get tabWorktree => 'Worktree';

  @override
  String tabWorktreeOf(String parent) {
    return 'Worktree von $parent';
  }

  @override
  String get wtAdd => 'Worktree hinzufügen';

  @override
  String get wtLocation => 'Speicherort';

  @override
  String get wtBrowse => 'Durchsuchen…';

  @override
  String get wtNewBranch => 'Neuer Branch';

  @override
  String get wtFrom => 'von';

  @override
  String get wtExistingBranch => 'Vorhandener Branch';

  @override
  String get wtDetachedAt => 'Losgelöst bei';

  @override
  String wtHeldBy(String name) {
    return '— in $name';
  }

  @override
  String get wtBranchExists => 'Dieser Branch existiert bereits';

  @override
  String get wtDirNotEmpty => 'Dieses Verzeichnis ist nicht leer';

  @override
  String get wtSubmodulesNote =>
      'Submodule werden in einem neuen Worktree nicht ausgecheckt; initialisieren Sie sie dort selbst.';

  @override
  String get wtOpenInNewTab => 'In neuem Tab öffnen';

  @override
  String get wtRemoveTitle => 'Worktree entfernen?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Ausgecheckt: $branch';
  }

  @override
  String get wtDirDeleted => 'Das Verzeichnis wird gelöscht.';

  @override
  String get wtRemove => 'Entfernen';

  @override
  String get wtHasChangesTitle => 'Worktree enthält Änderungen';

  @override
  String get wtForcingDiscards => 'Erzwingen verwirft diese Änderungen.';

  @override
  String get wtForceRemove => 'Entfernen erzwingen';

  @override
  String get wtMoveTitle => 'Worktree verschieben';

  @override
  String get wtAlreadyThere => 'Dort befindet er sich bereits';

  @override
  String wtNewLocationFor(String name) {
    return 'Neuer Speicherort für $name';
  }

  @override
  String get wtMove => 'Verschieben';

  @override
  String get wtAlreadyCheckedOut => 'Bereits ausgecheckt';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch ist ausgecheckt im Worktree unter';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Trotzdem auschecken bringt den Branch an zwei Orte gleichzeitig; Commits an einem Ort lassen den anderen zurück.';

  @override
  String get wtCheckoutAnyway => 'Trotzdem auschecken';

  @override
  String get wtOpenWorktree => 'Worktree öffnen';

  @override
  String get wtPruneTitle => 'Veraltete Worktrees bereinigen';

  @override
  String get wtNothingToPrune => 'Nichts zu bereinigen.';

  @override
  String get wtEntriesWillBeRemoved => 'Diese Einträge werden entfernt:';

  @override
  String get wtPrune => 'Bereinigen';

  @override
  String get sbRepository => 'Repository';

  @override
  String get sbCollapse => 'Einklappen';

  @override
  String get sbCouldNotRead => 'Repository konnte nicht gelesen werden';

  @override
  String get sbRetry => 'Erneut versuchen';

  @override
  String get sbBranches => 'Branches';

  @override
  String get sbNoBranches => 'Keine Branches';

  @override
  String get sbRemotes => 'Remotes';

  @override
  String get sbNoRemotes => 'Keine Remotes';

  @override
  String get sbTags => 'Tags';

  @override
  String get sbNoTags => 'Keine Tags';

  @override
  String get sbStashes => 'Stashes';

  @override
  String get sbNoStashes => 'Keine Stashes';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'Keine Reflog-Einträge';

  @override
  String get sbCopySha => 'SHA kopieren';

  @override
  String get sbReflogFailed => 'Reflog konnte nicht gelesen werden';

  @override
  String sbReflogTruncated(int count) {
    return 'Die ersten $count Einträge werden angezeigt';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return '$sha auschecken?';
  }

  @override
  String get sbReflogDetachBody =>
      'HEAD wird bei diesem Commit losgelöst. Kein Branch wird verschoben, Sie können also jederzeit zu Ihrem bisherigen Branch zurückkehren.';

  @override
  String get sbReflogDetach => 'Auschecken';

  @override
  String get sbReflogFilter => 'Einträge filtern';

  @override
  String get sbReflogNoMatches => 'Keine passenden Einträge';

  @override
  String get sbBranchFilter => 'Branches filtern';

  @override
  String get sbBranchNoMatches => 'Keine passenden Branches';

  @override
  String get sbClearFilter => 'Filter löschen';

  @override
  String get grfHide => 'Im Graph ausblenden';

  @override
  String get grfShow => 'Im Graph einblenden';

  @override
  String get grfSolo => 'Im Graph allein zeigen';

  @override
  String get grfUnsolo => 'Alleinanzeige beenden';

  @override
  String get grfHiddenMark => 'Im Graph ausgeblendet';

  @override
  String get grfSoloMark => 'Im Graph allein angezeigt';

  @override
  String grfBarSolo(String names) {
    return 'Graph zeigt nur $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Branches im Graph ausgeblendet',
      one: '$count Branch im Graph ausgeblendet',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Alle zeigen';

  @override
  String get sbSubmodules => 'Submodule';

  @override
  String get sbNoSubmodules => 'Keine Submodule';

  @override
  String get sbAddRemoteRow => 'Remote hinzufügen…';

  @override
  String get sbAddRemoteTitle => 'Remote hinzufügen';

  @override
  String get sbAdd => 'Hinzufügen';

  @override
  String get sbAddSubmoduleRow => 'Submodul hinzufügen…';

  @override
  String get sbPop => 'Pop';

  @override
  String get sbInit => 'Init';

  @override
  String get sbUpdate => 'Aktualisieren';

  @override
  String get sbUpdateToRemote => 'Auf Remote-Stand aktualisieren';

  @override
  String get sbSync => 'Sync';

  @override
  String get sbDeinit => 'Deinit';

  @override
  String get sbReset => 'Zurücksetzen';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return '$branch auf $upstream zurücksetzen?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count nicht gepushte Commits auf $branch werden entfernt. Dies kann rückgängig gemacht werden.',
      one:
          '$count nicht gepushter Commit auf $branch wird entfernt. Dies kann rückgängig gemacht werden.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch wird auf $upstream verschoben. Dies kann rückgängig gemacht werden.';
  }

  @override
  String get sbCheckout => 'Auschecken';

  @override
  String get sbMergeIntoCurrent => 'In aktuellen Branch mergen';

  @override
  String get sbRebaseOntoCurrent => 'Rebase auf aktuellen Branch';

  @override
  String get sbCompareWithCurrent => 'Mit aktuellem Branch vergleichen';

  @override
  String get sbSetUpstreamItem => 'Upstream festlegen…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Upstream für $branch festlegen';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'z. B. origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Auf Remote zurücksetzen…';

  @override
  String get sbRenameItem => 'Umbenennen…';

  @override
  String get sbRenameBranchTitle => 'Branch umbenennen';

  @override
  String get sbDeleteBranch => 'Branch löschen';

  @override
  String sbDeleteBranchTitle(String branch) {
    return '$branch löschen?';
  }

  @override
  String get sbDeleteBranchBody =>
      'Die Branch-Referenz wird entfernt. Dies kann rückgängig gemacht werden.';

  @override
  String get sbDeleteBranchAndRemote => 'Branch und Remote-Branch löschen…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return '$branch und $upstream löschen?';
  }

  @override
  String get sbDeleteBothBody =>
      'Der Branch wird hier und auf dem Remote entfernt. Nur der lokale Teil kann rückgängig gemacht werden.';

  @override
  String get sbDeleteBoth => 'Beide löschen';

  @override
  String sbCheckedOutIn(String name) {
    return 'Ausgecheckt in $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return '»$source« in »$target« mergen';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Rebase von »$source« auf »$target«';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Fast-Forward von »$target« auf »$source«';
  }

  @override
  String bdMoveHere(String source, String target) {
    return '»$source« auf »$target« verschieben';
  }

  @override
  String bdResetSoft(String source, String target) {
    return '»$source« auf »$target« zurücksetzen (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return '»$source« auf »$target« zurücksetzen (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return '»$source« auf »$target« zurücksetzen (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Cherry-Pick von »$target« auf »$source«';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Wechselt zu »$target« und mergt »$source« hinein.';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Wechselt zu »$source« und spielt dessen Commits auf »$target« neu ein.';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Verschiebt »$target« vorwärts auf »$source«. Es wird kein neuer Commit erstellt.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Lässt »$source« auf »$target« zeigen, ohne dorthin zu wechseln. Commits, die nur »$source« hatte, können unerreichbar werden; Rückgängig stellt den Zustand wieder her.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Verschiebt »$source« auf »$target«. Änderungen aus den zurückgelassenen Commits bleiben gestagt.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Verschiebt »$source« auf »$target«. Änderungen aus den zurückgelassenen Commits bleiben nicht gestagt im Arbeitsverzeichnis.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Verschiebt »$source« auf »$target« und verwirft die zurückgelassenen Commits. Nicht committete Arbeit wird vorher in einen Stash gelegt.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Wechselt zu »$source« und wendet Commit »$target« darauf an.';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Klicken zeigt die Spitze · Doppelklicken wechselt zu $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Klicken zeigt die Spitze · Doppelklicken checkt $name aus';
  }

  @override
  String get sbHasLocalBranch => 'Hat einen lokalen Branch';

  @override
  String sbSwitchTo(String branch) {
    return 'Zu $branch wechseln';
  }

  @override
  String sbCheckOutNamed(String name) {
    return '$name auschecken';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return '$name in aktuellen Branch mergen';
  }

  @override
  String sbResetToThis(String branch) {
    return '$branch hierauf zurücksetzen';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return '$name löschen?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'Der Branch wird auf $remote gelöscht. Ein gleichnamiger lokaler Branch bleibt erhalten. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return '$name löschen…';
  }

  @override
  String sbFetchRemote(String remote) {
    return 'Fetch von $remote';
  }

  @override
  String get sbPrune => 'Bereinigen';

  @override
  String get sbCopyUrl => 'URL kopieren';

  @override
  String get sbEditRemoteTitle => 'Remote bearbeiten';

  @override
  String get sbEditRemoteItem => 'Remote bearbeiten…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'Remote $remote entfernen?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Seine Remote-Tracking-Branches werden mit entfernt. Rückgängig stellt das Remote wieder her; ein Fetch holt die Branches zurück.';

  @override
  String get sbRemove => 'Entfernen';

  @override
  String get sbRemoveRemoteItem => 'Remote entfernen…';

  @override
  String get sbPushTag => 'Tag pushen';

  @override
  String get sbDeleteRemoteTag => 'Tag auf Remote löschen…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return 'Tag $tag auf $remote löschen?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'Der Tag wird vom Remote entfernt. Der lokale Tag bleibt erhalten, und dies kann nicht rückgängig gemacht werden.';

  @override
  String get sbCopyName => 'Namen kopieren';

  @override
  String sbCopyNamed(String name) {
    return '»$name« kopieren';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'Tag $tag löschen?';
  }

  @override
  String get sbDeleteTagBody =>
      'Der Tag wird lokal entfernt. Dies kann rückgängig gemacht werden.';

  @override
  String get sbDeleteTag => 'Tag löschen';

  @override
  String get sbRenameTagTitle => 'Tag umbenennen';

  @override
  String get sbCheckoutDetached => 'Auschecken (losgelöster HEAD)';

  @override
  String get sbCreateBranchFromTag => 'Branch aus Tag erstellen…';

  @override
  String sbDropStashTitle(String ref) {
    return '$ref verwerfen?';
  }

  @override
  String get sbDropStashBody =>
      'Der Stash wird gelöscht. Über eine Rückgängig-Meldung können Sie ihn wiederherstellen.';

  @override
  String get sbDrop => 'Verwerfen';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'Das Submodul unter $path wird deinitialisiert und aus .gitmodules entfernt. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get discard => 'Verwerfen';

  @override
  String get create => 'Erstellen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get rename => 'Umbenennen';

  @override
  String get commonUnsavedChanges => 'Nicht gespeicherte Änderungen';

  @override
  String get commonFileChangedOnDisk => 'Datei auf dem Datenträger geändert';

  @override
  String get commonOverwrite => 'Überschreiben';

  @override
  String get diffDiscardEditsTitle => 'Bearbeitungen verwerfen?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'Was Sie hier eingegeben haben, wurde nicht in $path geschrieben.';
  }

  @override
  String get diffSelectAll => 'Alles auswählen';

  @override
  String diffDiscardFileTitle(String path) {
    return '$path verwerfen?';
  }

  @override
  String get diffDiscardFileBody =>
      'Dadurch wird die nicht verfolgte Datei gelöscht. Sie können dies rückgängig machen.';

  @override
  String get filesEditor => 'Editor';

  @override
  String filesClosePath(String path) {
    return '$path schließen';
  }

  @override
  String get filesName => 'Name';

  @override
  String get filesRenameTitle => 'Umbenennen';

  @override
  String get filesNewName => 'Neuer Name';

  @override
  String filesDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return 'Änderungen an $name verwerfen?';
  }

  @override
  String get filesRefresh => 'Aktualisieren';

  @override
  String get filesCollapse => 'Einklappen';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auch $count nicht verfolgte Dateien löschen',
      one: 'Auch $count nicht verfolgte Datei löschen',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'Hunk verwerfen?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen verwerfen?',
      one: '$count Zeile verwerfen?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Dadurch werden die ausgewählten Änderungen aus dem Arbeitsverzeichnis entfernt. Sie können dies rückgängig machen.';

  @override
  String get bbOpenRepoFirst => 'Öffnen Sie zuerst ein Repository';

  @override
  String get bbOperationRunning => 'Es läuft bereits ein Vorgang';

  @override
  String get bbNoRemote => 'Kein Remote konfiguriert';

  @override
  String bbUndoLabelled(String label) {
    return '$label rückgängig machen (⌘Z)';
  }

  @override
  String get bbUndo => 'Rückgängig (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return '$label wiederholen (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Wiederholen (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Fetch von origin';

  @override
  String get bbFetchAllRemotes => 'Fetch von allen Remotes';

  @override
  String get bbPullAllRemotes => 'Pull (alle Remotes)';

  @override
  String get bbPullFfOnly => 'Pull (nur Fast-Forward)';

  @override
  String get bbPullMerge => 'Pull (Merge)';

  @override
  String get bbForcePushTitle => 'Force-Push?';

  @override
  String get bbForcePushBody =>
      'Dadurch wird der Remote-Branch mit Ihrem lokalen Verlauf überschrieben (mit --force-with-lease, das dennoch ablehnt, falls sich das Remote unerwartet geändert hat).';

  @override
  String get bbForcePush => 'Force-Push';

  @override
  String get bbBranch => 'Branch';

  @override
  String get bbMerge => 'Merge';

  @override
  String get bbStash => 'Stash';

  @override
  String get sbarNoProfile => 'Kein Profil';

  @override
  String get sbarNoRepository => 'Kein Repository';

  @override
  String get sbarDark => 'Dunkel';

  @override
  String get sbarLight => 'Hell';

  @override
  String sbarCancelBusy(String label) {
    return '$label abbrechen';
  }

  @override
  String get tbComingLater => 'Folgt in einer späteren Version';

  @override
  String get tbTerminal => 'Terminal';

  @override
  String get tbGlobalSearch => 'Globale Suche';

  @override
  String get tbCommandPalette => 'Befehlspalette';

  @override
  String get railExpand => 'Ausklappen';

  @override
  String gaCheckoutBranch(String name) {
    return 'Auschecken: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'Springen zu: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'gerade eben';

  @override
  String rmcMinutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String rmcHoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String rmcDaysAgo(int days) {
    return 'vor $days T.';
  }

  @override
  String get rmcNotFetched =>
      'Für dieses Repository wurde noch kein Fetch ausgeführt.';

  @override
  String rmcLastFetched(String age) {
    return 'Letzter Fetch $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return 'Von $remote mergen?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source ist ein Remote-Tracking-Branch. Er ist nur so aktuell wie der letzte Fetch von $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Unverändert mergen';

  @override
  String get rmcFetchAndMerge => 'Fetch und Merge';

  @override
  String get ropCreateBranchTitle => 'Branch erstellen';

  @override
  String get ropCurrentBranch => 'aktueller Branch';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'In $branch mergen';
  }

  @override
  String get ropCreateTagTitle => 'Tag erstellen';

  @override
  String get ropTagName => 'Tag-Name';

  @override
  String get ropType => 'Typ';

  @override
  String get ropTagMessage => 'Tag-Nachricht';

  @override
  String get ropTagLightweight => 'leichtgewichtig';

  @override
  String get ropTagAnnotated => 'annotiert';

  @override
  String get ropTagSign => 'Tag signieren';

  @override
  String get ropTagSigningKey => 'Signaturschlüssel';

  @override
  String get ropTagDefaultKey => 'Standardschlüssel';

  @override
  String get ropPushTitle => 'Push';

  @override
  String get ropPushRemote => 'Remote';

  @override
  String get ropPushTags => 'Auch alle Tags pushen';

  @override
  String get ropPushNotes => 'Auch Notizen pushen';

  @override
  String get ropPushForce => 'Erzwingen (with lease)';

  @override
  String get ropPushNoRemotes =>
      'Dieses Repository hat keine Remotes. Fügen Sie vor dem Push eines hinzu.';

  @override
  String get ropStashChangesTitle => 'Änderungen stashen';

  @override
  String get ropBranchName => 'Branch-Name';

  @override
  String get ropStartFrom => 'Ausgangspunkt';

  @override
  String get ropCheckoutAfterCreating => 'Nach dem Erstellen auschecken';

  @override
  String get ropNoOtherBranches => 'Keine anderen Branches zum Mergen.';

  @override
  String get ropBranchToMerge => 'Zu mergender Branch';

  @override
  String get ropMerge => 'Mergen';

  @override
  String get ropSquash => 'Squash (stagen, nicht committen)';

  @override
  String get ropNoCommit => 'Merge stagen, nicht committen';

  @override
  String get ropFavorLabel =>
      'Wenn beide Seiten dieselben Zeilen geändert haben';

  @override
  String get ropFavorAsk => 'Nachfragen';

  @override
  String get ropFavorOurs => 'Eigene';

  @override
  String get ropFavorTheirs => 'Eingehende';

  @override
  String get ropMessageOptional => 'Nachricht (optional)';

  @override
  String get ropOnlyStaged => 'Nur gestagte Änderungen';

  @override
  String get ropStash => 'Stashen';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Revert von Merge $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-Pick von Merge $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Ein Merge hat zwei Verlaufslinien zusammengeführt, daher muss git wissen, welche beibehalten werden soll. Die Änderungen, die vom anderen Parent kamen, werden rückgängig gemacht.';

  @override
  String get ropMainlineCherryPickBody =>
      'Ein Merge hat keine einzelne Menge von Änderungen zum erneuten Anwenden, daher braucht git einen Parent zum Vergleich. Die Änderungen, die vom anderen Parent kamen, werden angewendet.';

  @override
  String ropMainlineParent(int n) {
    return 'Parent $n';
  }

  @override
  String get ropMainlineParentFirst => 'der Branch, in den gemergt wurde';

  @override
  String get ropMainlineParentOther => 'der gemergte Branch';

  @override
  String get shellPrevOpUnfinished =>
      'Ein vorheriger Vorgang wurde möglicherweise nicht abgeschlossen';

  @override
  String get wtpChanges => 'ÄNDERUNGEN';

  @override
  String get wtpDiscardAll => 'Alle Änderungen verwerfen';

  @override
  String get repoRefresh => 'Aktualisieren';

  @override
  String get repoRefreshTooltip => 'Aktualisieren (⌘R)';

  @override
  String get wtpUnstaged => 'NICHT GESTAGT';

  @override
  String get wtpStageAll => 'Alle stagen';

  @override
  String get wtpStaged => 'GESTAGT';

  @override
  String get wtpUnstageAll => 'Alle unstagen';

  @override
  String wtpAbortTitle(String name) {
    return '$name abbrechen?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'Die gestagte Auflösung wird verworfen, und das Repository kehrt zu dem Stand zurück, an dem $name begonnen hat.';
  }

  @override
  String get wtpAbort => 'Abbrechen';

  @override
  String wtpOpPausedBody(String name) {
    return 'Ein $name ist pausiert. Prüfen Sie die gestagten Dateien und setzen Sie dann fort.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Ein Merge ist offen. Prüfen Sie die gestagten Dateien und committen Sie dann.';

  @override
  String get wtpBreakPausedBody =>
      'Der Rebase ist an einem Break pausiert. Sehen Sie sich um, committen oder amenden Sie bei Bedarf, und setzen Sie dann fort.';

  @override
  String get wtpRewordRejectedBody =>
      'Der Rebase ist pausiert: Die neue Nachricht für einen Commit wurde abgelehnt, meist durch einen Commit-Hook. Ändern Sie die Nachricht selbst per Amend, oder setzen Sie fort, um die alte zu behalten.';

  @override
  String get wtpSplitPausedBody =>
      'Der Rebase ist bei einem zu bearbeitenden Commit pausiert. Beim Aufteilen liegen seine Änderungen wieder nicht gestagt im Arbeitsverzeichnis: Stagen und committen Sie sie in beliebig vielen Teilen, und setzen Sie dann fort.';

  @override
  String wtpExecFailedBody(String command) {
    return 'Der exec-Schritt `$command` ist fehlgeschlagen. Beheben Sie das Problem, committen Sie die Korrektur und setzen Sie dann fort — der Befehl wird nicht erneut ausgeführt.';
  }

  @override
  String get wtpShowOutput => 'Ausgabe anzeigen';

  @override
  String get wtpHideOutput => 'Ausgabe ausblenden';

  @override
  String wtpContinueOp(String name) {
    return '$name fortsetzen';
  }

  @override
  String get wtpTreeClean => 'Arbeitsverzeichnis sauber';

  @override
  String get wtpNothingToCommit => 'Nichts zu committen';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Dateiverlauf';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'Diese Version wiederherstellen';

  @override
  String get rfvRestoreParentVersion =>
      'Version vor diesem Commit wiederherstellen';

  @override
  String get wtpDiscardChanges => 'Änderungen verwerfen';

  @override
  String get wtpFinishOpFirst => 'Schließen Sie zuerst den Vorgang ab';

  @override
  String get wtpFinishOpBody =>
      'Setzen Sie ihn oben fort oder brechen Sie ihn ab; ein Commit hier würde den Rest der Abfolge im Stich lassen.';

  @override
  String get wtpMessageEmpty => 'Commit-Nachricht ist leer';

  @override
  String get wtpNothingStaged => 'Nichts gestagt zum Committen';

  @override
  String get wtpCommitted => 'Committet';

  @override
  String get wtpCommitFailed => 'Commit fehlgeschlagen';

  @override
  String get wtpSummary => 'Zusammenfassung';

  @override
  String get wtpDescription => 'Beschreibung';

  @override
  String get wtpCoauthorsHint => 'Co-Autoren: Name <email>, Name2 <email2>';

  @override
  String get wtpAmend => 'Amend';

  @override
  String get wtpSign => 'Signieren';

  @override
  String get wtpTrailers => 'Trailer';

  @override
  String get wtpSignoff => 'Sign-off';

  @override
  String get wtpSignoffTip =>
      'Einen Signed-off-by-Trailer für die committende Identität hinzufügen';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Optionen für die Nachricht';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Betreff-Limit: $limit';
  }

  @override
  String get wtpEditTemplate => 'Nachrichtenvorlage…';

  @override
  String wtpWrapDescription(int width) {
    return 'Beschreibung bei $width Spalten umbrechen';
  }

  @override
  String get wtpRecentMessages => 'Letzte Nachrichten';

  @override
  String get wtpNoRecent => 'Keine letzten Nachrichten';

  @override
  String get wtpScopeHint => 'Scope';

  @override
  String get wtpTypeNone => 'kein Typ';

  @override
  String get wtpBreaking => 'Breaking';

  @override
  String get wtpBreakingTip => 'Markiert den Betreff mit ! als Breaking Change';

  @override
  String get wtpTemplateUntouched => 'Bearbeiten Sie zuerst die Vorlage';

  @override
  String get wtpTemplateUntouchedBody =>
      'Die Nachricht entspricht noch genau der Vorlage.';

  @override
  String get wtpTemplateTitle => 'Nachrichtenvorlage';

  @override
  String wtpTemplateBody(String char) {
    return 'Bildet den Anfang jeder neuen Commit-Nachricht in diesem Repository. Zeilen, die mit $char beginnen, sind Hinweise und werden nicht in den Commit übernommen. Leer lassen, um das commit.template von git oder eine .gitmessage im Stammverzeichnis des Repositorys zu verwenden.';
  }

  @override
  String get wtpTemplateClear => 'Leeren';

  @override
  String get wtpCommit => 'Commit';

  @override
  String get wtpDiscardAllTitle => 'Alle Änderungen verwerfen?';

  @override
  String get wtpDiscardAllBody =>
      'Dadurch wird jede verfolgte Datei auf ihren committeten Stand zurückgesetzt; gestagte und nicht gestagte Änderungen gehen verloren. Sie können dies rückgängig machen.';

  @override
  String wtpDiscardFileTitle(String path) {
    return 'Änderungen an $path verwerfen?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Dadurch wird die Datei auf ihren committeten Stand zurückgesetzt; gestagte und nicht gestagte Änderungen gehen verloren. Sie können dies rückgängig machen.';

  @override
  String get wtsWorktrees => 'Worktrees';

  @override
  String get wtsNoWorktrees => 'Keine Worktrees';

  @override
  String get wtsPruneMenu => 'Veraltete Worktrees bereinigen…';

  @override
  String wtsLockTitle(String name) {
    return '$name sperren';
  }

  @override
  String get wtsReasonOptional => 'Grund (optional)';

  @override
  String get wtsLock => 'Sperren';

  @override
  String get wtsLocked => 'Gesperrt';

  @override
  String get wtsPrunable => 'Bereinigbar';

  @override
  String get wtsOpenInTab => 'In Tab öffnen';

  @override
  String get wtsRevealInFinder => 'Im Finder zeigen';

  @override
  String get wtsMoveMenu => 'Verschieben…';

  @override
  String get wtsUnlock => 'Entsperren';

  @override
  String get wtsLockMenu => 'Sperren…';

  @override
  String get wtsRemoveMenu => 'Entfernen…';

  @override
  String get cdCommit => 'COMMIT';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Autor';

  @override
  String get cdDate => 'Datum';

  @override
  String get cdTagger => 'Tagger';

  @override
  String get cdTagUnreadable => 'Dieser Tag konnte nicht gelesen werden';

  @override
  String get cdParent => 'Parent';

  @override
  String get cdCoauthored => 'Co-Autoren';

  @override
  String get cdChangedFiles => 'GEÄNDERTE DATEIEN';

  @override
  String get cdCouldNotRead => 'Änderungen konnten nicht gelesen werden';

  @override
  String get cdNoChanges => 'Keine Änderungen';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'VERGLEICH';

  @override
  String get cmpSwap => 'Seiten tauschen';

  @override
  String get cmpNoDifferences => 'Keine Unterschiede';

  @override
  String get cmpCouldNotRead => 'Der Vergleich konnte nicht gelesen werden';

  @override
  String get asdTitle => 'Submodul hinzufügen';

  @override
  String get asdRepoUrl => 'Repository-URL';

  @override
  String get asdPath => 'Pfad';

  @override
  String get asdPathHint => 'Ordner in diesem Repository';

  @override
  String get asdBranchOptional => 'Branch (optional)';

  @override
  String get asdBranchHint => 'einen Branch verfolgen';

  @override
  String get rdName => 'Name';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return '$branch auf $target zurücksetzen?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'Dadurch wird der lokale Branch $branch auf $target verschoben; Commits, die nicht auf dem Remote sind, werden verworfen. Nicht committete Änderungen werden in einen Stash gelegt (rückgängig machbar).';
  }

  @override
  String get bsResetAndSwitch => 'Zurücksetzen und wechseln';

  @override
  String get wvChanges => 'Änderungen';

  @override
  String get wvChangesSub => 'Arbeitsverzeichnis · Staging · Commit';

  @override
  String get rdlgCloneTitle => 'Repository klonen';

  @override
  String get rdlgCreateTitle => 'Repository erstellen';

  @override
  String get rdlgFolderName => 'Ordnername';

  @override
  String get rdlgFolderHint => 'aus der URL abgeleitet';

  @override
  String get rdlgDestFolder => 'Zielordner';

  @override
  String get rdlgCloning => 'Wird geklont…';

  @override
  String get rdlgClone => 'Klonen';

  @override
  String get rdlgRepoName => 'Repository-Name';

  @override
  String get rdlgParentFolder => 'Übergeordneter Ordner';

  @override
  String get rdlgDefaultBranch => 'Standard-Branch';

  @override
  String get rdlgInitReadme => 'Mit README.md initialisieren';

  @override
  String get rdlgAddGitignore => 'Leere .gitignore hinzufügen';

  @override
  String get rdlgCreating => 'Wird erstellt…';

  @override
  String get rdlgChooseFolder => 'Ordner auswählen…';

  @override
  String get rdlgBrowse => 'Durchsuchen';

  @override
  String get welTitle => 'Willkommen bei Mergelio';

  @override
  String get welSubtitle => 'Kostenloser visueller Git-Client. Erste Schritte:';

  @override
  String get welCloneSub => 'Von einer URL (HTTPS/SSH) in einen Ordner';

  @override
  String get welCreateSub => 'Neues lokales Repository mit README/.gitignore';

  @override
  String get welOpenTitle => 'Repository öffnen';

  @override
  String get welOpenSub => 'Vorhandenen Ordner mit .git auswählen';

  @override
  String get welUnpin => 'Lösen';

  @override
  String get welPin => 'Anheften';

  @override
  String get welRemoveRecent => 'Aus „Zuletzt verwendet“ entfernen';

  @override
  String get welNotARepo => 'Kein Git-Repository';

  @override
  String get welGitUnavailable => 'Git kann nicht ausgeführt werden';

  @override
  String get gvSearchCommits => 'Commits durchsuchen…';

  @override
  String get gvAuthorFilter => 'Autor…';

  @override
  String get gvPrevMatch => 'Vorheriger (⇧N)';

  @override
  String get gvNextMatch => 'Nächster (N)';

  @override
  String get gvCloseSearch => 'Schließen (Esc)';

  @override
  String get gvColumns => 'Spalten';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nicht committete Änderungen · $count Dateien',
      one: 'Nicht committete Änderungen · $count Datei',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => 'Rebase auf diesen Commit nicht möglich';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'Die Commits über $sha enthalten einen Merge, den ein Rebase einebnen würde.';
  }

  @override
  String get gvNothingToRebaseTitle => 'Nichts für einen Rebase';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha ist bereits Teil dieses Branches, und der Plan ändert nichts.';
  }

  @override
  String gvResetTitle(String sha) {
    return 'Auf $sha zurücksetzen?';
  }

  @override
  String get gvResetBody =>
      'Verschiebt den aktuellen Branch auf diesen Commit und verwirft alle nicht committeten Änderungen. Dies kann auf dem Datenträger nicht rückgängig gemacht werden.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return 'Auf $sha zurücksetzen?';
  }

  @override
  String get gvResetMixedBody =>
      'Verschiebt den aktuellen Branch auf diesen Commit und behält die Änderungen als nicht gestagte Bearbeitungen im Arbeitsverzeichnis. Dies kann rückgängig gemacht werden.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Branch';

  @override
  String get cpTypeCommand => 'Befehl eingeben…';

  @override
  String get termClose => 'Terminal schließen (⌘`)';

  @override
  String get fiHistory => 'Verlauf';

  @override
  String get fiCouldNotLoad => 'Verlauf konnte nicht geladen werden';

  @override
  String get fiCouldNotBlame => 'Blame für diese Datei nicht möglich';

  @override
  String get forgePullRequests => 'Pull-Requests';

  @override
  String get forgeNoPullRequests => 'Keine offenen Pull-Requests';

  @override
  String get forgeMergeRequests => 'Merge-Requests';

  @override
  String get forgeNoMergeRequests => 'Keine offenen Merge-Requests';

  @override
  String get forgeIssues => 'Issues';

  @override
  String get forgeNoIssues => 'Keine offenen Issues';

  @override
  String get forgeRefresh => 'Aktualisieren';

  @override
  String get forgeCouldNotOpenPr =>
      'Der Pull-Request konnte nicht im Browser geöffnet werden';

  @override
  String get forgeCouldNotOpenMr =>
      'Der Merge-Request konnte nicht im Browser geöffnet werden';

  @override
  String get forgeCouldNotOpenIssue =>
      'Das Issue konnte nicht im Browser geöffnet werden';

  @override
  String get forgeOpenInBrowser => 'Im Browser öffnen';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Lokal als $branch auschecken';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return '$branch aktualisieren';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return '$branch ersetzen?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch hat $count Commits, die der Request nicht mehr hat — er wurde per Force-Push überschrieben oder rebased, oder die Commits wurden hier erstellt. Ersetzen verschiebt $branch auf den Head des Requests. Rückgängig stellt ihn wieder her.',
      one:
          '$branch hat 1 Commit, den der Request nicht mehr hat — er wurde per Force-Push überschrieben oder rebased, oder der Commit wurde hier erstellt. Ersetzen verschiebt $branch auf den Head des Requests. Rückgängig stellt ihn wieder her.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Ersetzen';

  @override
  String get forgeCreatePr => 'Pull-Request erstellen…';

  @override
  String get forgeCreateMr => 'Merge-Request erstellen…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'Die Seite für einen neuen Pull-Request konnte nicht im Browser geöffnet werden';

  @override
  String get forgeCouldNotOpenNewMr =>
      'Die Seite für einen neuen Merge-Request konnte nicht im Browser geöffnet werden';

  @override
  String forgePushBeforePr(String branch) {
    return 'Pushen Sie $branch zuerst nach origin, und erstellen Sie dann den Pull-Request.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Pushen Sie $branch zuerst nach origin, und erstellen Sie dann den Merge-Request.';
  }

  @override
  String get forgeConnectHint =>
      'Ohne Token: keine automatische Aktualisierung, 60 Anfragen pro Stunde. Verbinden unter Einstellungen → Zugangsdaten.';

  @override
  String get forgeConnectHintGitlab =>
      'Ohne Token: keine automatische Aktualisierung und ein niedrigeres, geteiltes Anfragelimit. Verbinden unter Einstellungen → Zugangsdaten.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Ohne Token: keine automatische Aktualisierung und nur das, was dieser Server anonymen Aufrufern erlaubt. Verbinden unter Einstellungen → Zugangsdaten.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge hat das gespeicherte Token abgelehnt. Verbinden Sie sich in den Einstellungen neu.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return '$forge-Anfragelimit erreicht. Es wird um $time zurückgesetzt.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return '$forge-Anfragelimit erreicht. Versuchen Sie es gleich erneut.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'Dieses Repository ist für das aktuelle $forge-Token nicht sichtbar.';
  }

  @override
  String forgeErrOffline(String forge) {
    return '$forge ist nicht erreichbar.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge hat mit einem Fehler geantwortet ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge hat eine Antwort gesendet, die diese Version nicht lesen konnte.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return '$forge-Konto';
  }

  @override
  String get forgeAccountConnected => 'Verbunden';

  @override
  String get forgeAccountNotConnected => 'Nicht verbunden';

  @override
  String get forgeTokenLabel => 'Persönliches Zugriffstoken';

  @override
  String get forgeConnect => 'Verbinden';

  @override
  String get forgeDisconnect => 'Trennen';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge hat dieses Token abgelehnt.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Mit $forge verbunden.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge hat das Token akzeptiert, aber nichts auf diesem System hat es gespeichert. Richten Sie einen Git-Credential-Helper ein und versuchen Sie es erneut.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return '$forge-Token entfernt.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'Das $forge-Token konnte nicht entfernt werden. Möglicherweise ist es noch im Credential-Helper von git gespeichert.';
  }

  @override
  String get forgeRateBenefit =>
      'Ohne Token erlaubt GitHub 60 Anfragen pro Stunde, mit Token 5.000. Das Öffnen eines Repositorys kostet etwa 23: eine Anfrage pro Liste, zwei für die Checks jedes Pull-Requests und eine für das Repository selbst.';

  @override
  String get forgeRateBenefitGitlab =>
      'Ohne Token teilen sich Anfragen an GitLab ein niedriges Anfragelimit mit allen anderen anonymen Aufrufern. Durch Verbinden gilt das Limit Ihres eigenen Kontos.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return '$remaining von $limit Anfragen in dieser Stunde übrig.';
  }

  @override
  String get forgeRefreshInterval =>
      'Aktualisierungsintervall für Pull- und Merge-Requests';

  @override
  String get forgeAccountsHeading => 'Forge-Konten';

  @override
  String get forgeAddAccount => 'Konto hinzufügen…';

  @override
  String get forgeNoAccounts =>
      'Noch keine Konten. Ein Token erhöht das Anfragelimit der Forge und aktiviert die automatische Aktualisierung. Ein selbst gehosteter GitHub-Enterprise- oder GitLab-Server muss hier hinzugefügt werden, bevor seine Repositorys erkannt werden.';

  @override
  String get forgeAddAccountTitle => 'Forge-Konto hinzufügen';

  @override
  String forgeTokenForTitle(String server) {
    return 'Token für $server';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'Selbst verwaltetes GitLab';

  @override
  String get forgeServerUrlLabel => 'Server-URL';

  @override
  String get forgeUrlInvalid =>
      'Geben Sie die Adresse des Servers ein, etwa https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'Nur https wird unterstützt: Über http würde das Token unverschlüsselt übertragen.';

  @override
  String get forgeUrlHasPath =>
      'Ein Server unter einem Unterpfad wird noch nicht unterstützt. Geben Sie nur den Host ein, und gegebenenfalls den Port.';

  @override
  String get forgeUrlIsCloud =>
      'Das ist der öffentliche Dienst. Wählen Sie ihn stattdessen oben aus.';

  @override
  String get forgeConnectAccount => 'Verbinden…';

  @override
  String get forgeReplaceToken => 'Token ersetzen…';

  @override
  String get forgeRemoveServer => 'Entfernen';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'Das für $server gespeicherte Token konnte nicht entfernt werden, daher wurde nichts geändert. Versuchen Sie es erneut, oder entfernen Sie zuerst $server.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return '$server trotzdem entfernen?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio konnte sein Token für $server nicht aus Ihrem Git-Credential-Helper entfernen. Wenn Sie den Server jetzt entfernen, bleibt das Token dort möglicherweise erhalten und müsste mit dem Werkzeug des Helpers selbst gelöscht werden.';
  }

  @override
  String get forgeRemoveAnyway => 'Trotzdem entfernen';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server entfernt. Sein Token ist möglicherweise noch in Ihrem Credential-Helper.';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server entfernt.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · Zeile $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · Zeilen $range';
  }

  @override
  String get lhLineHistory => 'Zeilenverlauf';

  @override
  String get lhCouldNotLoad => 'Zeilenverlauf konnte nicht geladen werden';

  @override
  String get lhNoChanges => 'Kein Commit hat diese Zeilen geändert';

  @override
  String get ftvFlatList => 'Als flache Liste anzeigen';

  @override
  String get ftvGroupByFolder => 'Nach Ordner gruppieren';

  @override
  String get confirmAction => 'Bestätigen';

  @override
  String get pfScCommandPalette => 'Befehlspalette';

  @override
  String get pfScSearchCommits => 'Commits durchsuchen';

  @override
  String get pfScNextPrevMatch => 'Nächster / vorheriger Suchtreffer';

  @override
  String get pfScPrevNextConflict =>
      'Vorheriger / nächster Konflikt (Merge-Tool)';

  @override
  String get pfScCommit => 'Commit (im Nachrichteneditor)';

  @override
  String get pfScCreateBranch => 'Branch erstellen';

  @override
  String get pfScRefresh => 'Repository aktualisieren';

  @override
  String get pfScCollapsePanel => 'Linkes Panel einklappen';

  @override
  String get pfScToggleTerminal => 'Terminal ein-/ausblenden';

  @override
  String get pfScZoom => 'Vergrößern / verkleinern';

  @override
  String get pfScResetZoom => 'Zoom zurücksetzen';

  @override
  String get pfScUndo => 'Letzte Aktion rückgängig machen';

  @override
  String get pfScRedo => 'Wiederholen';

  @override
  String get pfScPreferences => 'Einstellungen';

  @override
  String get pfScCloseDialog => 'Dialog schließen / abbrechen';

  @override
  String get pfGenerateSshKey => 'SSH-Schlüssel erzeugen';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Führen Sie ssh-keygen -p -f ~/.ssh/$name aus, um eine hinzuzufügen.';
  }

  @override
  String get pfGenerateFailed => 'Erzeugen fehlgeschlagen';

  @override
  String get pfAuthentication => 'Authentifizierung';

  @override
  String get pfAuthBody =>
      'HTTPS-Remotes verwenden den Git-Credential-Helper Ihres Systems; SSH-Remotes verwenden Ihren SSH-Agent und Ihre Schlüssel. Mergelio speichert oder liest niemals Ihre Passwörter oder privaten Schlüssel — hier werden nur öffentliche Schlüssel aufgelistet.';

  @override
  String get pfSshKeys => 'SSH-SCHLÜSSEL';

  @override
  String get pfGenerateKeyMenu => 'Schlüssel erzeugen…';

  @override
  String get pfNoSshKeys => 'Keine SSH-Schlüssel in ~/.ssh gefunden';

  @override
  String get pfCopyPublicKey => 'Öffentlichen Schlüssel kopieren';

  @override
  String get pfPublicKeyCopied => 'Öffentlicher Schlüssel kopiert';

  @override
  String get pfThemeJsonCopied => 'Design-JSON kopiert';

  @override
  String get pfImportTheme => 'Design importieren';

  @override
  String get pfPasteThemeJson => 'Design-JSON einfügen';

  @override
  String get pfInvalidThemeJson => 'Ungültiges Design-JSON';

  @override
  String pfThemeApplied(String name) {
    return '„$name“ angewendet';
  }

  @override
  String get pfSaveTheme => 'Design speichern';

  @override
  String get pfThemeName => 'Designname';

  @override
  String pfThemeSaved(String name) {
    return '„$name“ gespeichert';
  }

  @override
  String get pfCustomColour => 'Eigene Farbe';

  @override
  String get pfHexHint => 'Hex (z. B. #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'Der Protokollordner konnte nicht geöffnet werden: $error';
  }

  @override
  String get lgDiagnosticLogs => 'Diagnoseprotokolle';

  @override
  String get lgNotActive => 'Protokollierung in Datei ist nicht aktiv';

  @override
  String get lgReveal => 'Anzeigen';

  @override
  String get pdEmpty =>
      'Noch keine Profile. Fügen Sie eines hinzu, um Ihre Commit-Identität festzulegen.';

  @override
  String get pdUse => 'Verwenden';

  @override
  String pdDeleteTitle(String label) {
    return 'Profil $label löschen?';
  }

  @override
  String get pdDeleteBody =>
      'Das Profil wird entfernt. Schlüssel im Schlüsselbund, auf die es verweist, bleiben unberührt.';

  @override
  String get pdAddProfile => 'Profil hinzufügen';

  @override
  String get pfmNew => 'Neues Profil';

  @override
  String get pfmEdit => 'Profil bearbeiten';

  @override
  String get pfmProfileName => 'Profilname';

  @override
  String get pfmProfileNameHint => 'Arbeit, Privat, …';

  @override
  String get pfmDeveloperName => 'Entwicklername';

  @override
  String get pfmDeveloperNameHint => 'Ihr Name in Commits';

  @override
  String get pfmEmail => 'E-Mail';

  @override
  String get fpTitle => 'Erstes Profil erstellen';

  @override
  String get fpBody =>
      'Jede Gruppe und jedes Repository gehört zu einem Profil. Wenn Sie später das Profil wechseln, wird nur die Arbeit dieses Profils angezeigt.';

  @override
  String get fpCreateProfile => 'Profil erstellen';

  @override
  String get mtCurrent => 'Aktuell';

  @override
  String mtCurrentNamed(String into) {
    return 'Aktuell — $into';
  }

  @override
  String get mtIncoming => 'Eingehend';

  @override
  String mtIncomingNamed(String branch) {
    return 'Eingehend — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ Prüfung nötig';

  @override
  String get mtResolved => '✓ gelöst';

  @override
  String get mtBothAccepted => 'Beide übernommen ⚠ Prüfung nötig';

  @override
  String get mtAcceptBoth => 'Beide übernehmen';

  @override
  String get mtResult => 'ERGEBNIS';

  @override
  String get mtUseEdit => 'Bearbeitung verwenden';

  @override
  String get mtAccept => 'Übernehmen';

  @override
  String get mtKeepMine => 'Eigene behalten';

  @override
  String get mtKeepTheirs => 'Eingehende behalten';

  @override
  String get mtDeleteFile => 'Datei löschen';

  @override
  String get mtBinaryConflict =>
      'Binärdatei — git kann ihren Inhalt nicht mergen. Behalten Sie eine Version.';

  @override
  String get mtSubmoduleConflict =>
      'Submodul — die Branches verweisen auf unterschiedliche Commits. Behalten Sie einen.';

  @override
  String get mtDeletedByUs =>
      'Auf diesem Branch gelöscht, vom eingehenden geändert.';

  @override
  String get mtDeletedByThem =>
      'Auf diesem Branch geändert, vom eingehenden gelöscht.';

  @override
  String get mtAddedByUs => 'Nur auf diesem Branch hinzugefügt.';

  @override
  String get mtAddedByThem => 'Nur vom eingehenden Branch hinzugefügt.';

  @override
  String get mtBothDeleted => 'Auf beiden Branches gelöscht.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Konflikte',
      one: '$count Konflikt',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Konflikt $current von $total';
  }

  @override
  String get mtPrevConflict => 'Vorheriger Konflikt (⌥↑)';

  @override
  String get mtNextConflict => 'Nächster Konflikt (⌥↓)';

  @override
  String get rbPick => 'diesen Commit unverändert behalten';

  @override
  String get rbReword => 'diesen Commit behalten, Nachricht ändern';

  @override
  String get rbSquash =>
      'mit dem Commit darüber vereinen, beide Nachrichten behalten';

  @override
  String get rbFixup =>
      'mit dem Commit darüber vereinen, seine Nachricht verwerfen';

  @override
  String get rbDrop => 'diesen Commit vollständig entfernen';

  @override
  String get rbExec =>
      'hier einen Shell-Befehl ausführen; schlägt er fehl, pausiert der Rebase';

  @override
  String get rbBreak =>
      'hier pausieren, um sich umzusehen oder zu amenden, dann fortsetzen';

  @override
  String get rbEdit =>
      'bei diesem Commit anhalten, damit er in mehrere aufgeteilt werden kann';

  @override
  String get rbPresetAsIs => 'Commits unverändert verschieben';

  @override
  String get rbPresetSquashAll => 'Zu einem Commit squashen';

  @override
  String get rbPresetSquashKeepFirst => 'Squashen, erste Nachricht behalten';

  @override
  String rbSummaryAsIs(int count) {
    return 'Alle $count Commits auf der neuen Basis neu einspielen. Der Verlauf behält seine Form.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Alle $count zu einem Commit zusammenfassen; alle Nachrichten bleiben nacheinander erhalten.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Alle $count zu einem Commit zusammenfassen; nur die erste Nachricht bleibt erhalten.';
  }

  @override
  String get rbTitle => 'Interaktiver Rebase';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits',
      one: '$count Commit',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits auf $onto',
      one: '$count Commit auf $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'Rebase starten';

  @override
  String get rbNeedsTwo => 'Mindestens 2 Commits erforderlich.';

  @override
  String get rbCustomize => 'Pro Commit anpassen';

  @override
  String get rbCustomizeHint =>
      'Wählen Sie für jeden Commit eine Aktion, oder ziehen Sie sie zum Umsortieren.';

  @override
  String get rbAutosquash => 'Fixup-Commits in ihre Ziele einfalten';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fixup!/squash!-Commits gefunden — jeder wird unter den genannten Commit verschoben.',
      one:
          '$count fixup!/squash!-Commit gefunden — er wird unter den genannten Commit verschoben.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ in $target';
  }

  @override
  String get rbUpdateRefs => 'Gestapelte Branches mitverschieben';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches zeigen auf diese Commits und folgen ihnen.';
  }

  @override
  String get rbAddExec => 'exec-Schritt hinzufügen';

  @override
  String get rbAddBreak => 'Break hinzufügen';

  @override
  String get rbExecFieldHint => 'Shell-Befehl, z. B. flutter test';

  @override
  String get rbRemoveStep => 'Schritt entfernen';

  @override
  String get rbExecConfirmTitle => 'Diese Befehle ausführen?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Diese $count Befehle werden zwischen den Commits im Repository genau so ausgeführt, wie sie geschrieben sind. Schlägt einer fehl, pausiert der Rebase dort.',
      one:
          '$count Befehl wird zwischen den Commits im Repository genau so ausgeführt, wie er geschrieben ist. Schlägt er fehl, pausiert der Rebase dort.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Rebase ausführen';

  @override
  String get dlgEditCommitMessage => 'Commit-Nachricht bearbeiten';

  @override
  String dlgUnsavedOne(String path) {
    return '$path hat Änderungen, die nicht auf dem Datenträger sind.';
  }

  @override
  String get dlgUnsavedMany =>
      'Diese Dateien haben Änderungen, die nicht auf dem Datenträger sind:';

  @override
  String fteConflictBody(String name) {
    return 'Etwas anderes hat $name geschrieben, während die Datei hier geöffnet war. Speichern ersetzt diese Änderungen durch diesen Text.';
  }

  @override
  String get fteCouldNotOpen => 'Diese Datei konnte nicht geöffnet werden';

  @override
  String get fteNoResults => 'Keine Ergebnisse';

  @override
  String get fteFind => 'Suchen';

  @override
  String get fteReplaceWith => 'Ersetzen durch';

  @override
  String get fteMatchCase => 'Groß-/Kleinschreibung beachten';

  @override
  String get ftePreviousMatch => 'Vorheriger Treffer';

  @override
  String get fteNextMatch => 'Nächster Treffer';

  @override
  String get fteReplaceThis => 'Diesen Treffer ersetzen';

  @override
  String get fteReplaceAll => 'Alle ersetzen';

  @override
  String get diffEditingWorkingTree =>
      'Bearbeitung im Arbeitsverzeichnis — gespeicherte Änderungen bleiben nicht gestagt';

  @override
  String get diffStageSelectedLines => 'Ausgewählte Zeilen stagen';

  @override
  String get diffUnstageSelectedLines => 'Ausgewählte Zeilen unstagen';

  @override
  String get diffDiscardSelectedLines => 'Ausgewählte Zeilen verwerfen';

  @override
  String diffUnsavedBody(String path) {
    return 'Was Sie in $path eingegeben haben, wurde nicht in das Arbeitsverzeichnis geschrieben.';
  }

  @override
  String get diffUncommittedWorkingTree =>
      'Nicht committete Änderungen · Arbeitsverzeichnis';

  @override
  String get diffStageFile => 'Datei stagen';

  @override
  String get diffUnstageFile => 'Datei unstagen';

  @override
  String get diffShowWholeFile => 'Ganze Datei anzeigen';

  @override
  String get diffOptions => 'Diff-Optionen';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen',
      one: '$count Zeile',
    );
    return 'Kontext: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Leerraum anzeigen';

  @override
  String get diffWhitespaceIgnoreChange => 'Leerraumänderungen ignorieren';

  @override
  String get diffWhitespaceIgnoreAll => 'Allen Leerraum ignorieren';

  @override
  String get diffWhitespaceNotice =>
      'Leerraum ist ausgeblendet, daher können Hunks und Zeilen hier nicht gestagt oder verworfen werden. Blenden Sie den Leerraum ein, um sie zu verwenden.';

  @override
  String get diffWhitespaceOnly => 'Nur Leerraum geändert';

  @override
  String get diffMoreActions => 'Weitere Aktionen';

  @override
  String get diffViewInline => 'Inline';

  @override
  String get diffViewSplit => 'Geteilt';

  @override
  String get diffCouldNotLoad => 'Diff konnte nicht geladen werden';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Mit Git LFS gespeichert';

  @override
  String get lfsCardModified => 'LFS-Objekt';

  @override
  String get lfsCardAdded => 'LFS-Objekt hinzugefügt';

  @override
  String get lfsCardDeleted => 'LFS-Objekt gelöscht';

  @override
  String get lfsCardMovedIn => 'In LFS verschoben';

  @override
  String get lfsCardMovedOut => 'Aus LFS verschoben';

  @override
  String get lfsDownloaded => 'Heruntergeladen';

  @override
  String get lfsNotDownloaded => 'Nicht heruntergeladen';

  @override
  String get lfsToolMissing =>
      'git-lfs ist nicht installiert — Dateien werden als Pointer angezeigt';

  @override
  String get lfsMismatch =>
      'Von LFS verfolgt, aber als normaler Blob gespeichert';

  @override
  String get lfsShowTextDiff => 'Text-Diff anzeigen';

  @override
  String get lfsBannerText =>
      'Dieses Repository speichert Dateien mit Git LFS, aber git-lfs ist nicht installiert. Dateien werden als Pointer angezeigt, bis Sie es installieren.';

  @override
  String get lfsBannerDismiss => 'Ausblenden';

  @override
  String get lfsInstallHomebrew =>
      'Installieren Sie es mit `brew install git-lfs` und führen Sie dann `git lfs install` aus.';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows enthält es — installieren Sie es mit ausgewähltem Git LFS neu und führen Sie dann `git lfs install` aus.';

  @override
  String get lfsInstallPackageManager =>
      'Installieren Sie git-lfs mit Ihrem Paketmanager und führen Sie dann `git lfs install` aus.';

  @override
  String get lfsOpPull => 'LFS-Dateien pullen';

  @override
  String get lfsOpFetchAll => 'Alle LFS-Objekte fetchen';

  @override
  String get lfsOpPrune => 'LFS-Objekte bereinigen…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count LFS-Dateien sind nicht heruntergeladen',
      one: '$count LFS-Datei ist nicht heruntergeladen',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Herunterladen';

  @override
  String get lfsNoRemote => 'Kein Remote zum Herunterladen';

  @override
  String get lfsDownloadUnsafePath =>
      'Der Name dieser Datei verhindert ein einzelnes Herunterladen — verwenden Sie „LFS-Dateien pullen“.';

  @override
  String get lfsPruneNothing => 'Nichts zu bereinigen';

  @override
  String get lfsPruneUnreadable => 'Vorschau der Bereinigung nicht möglich';

  @override
  String get lfsPruneTitle => 'LFS-Objekte bereinigen';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heruntergeladene LFS-Objekte entfernen?',
      one: '$count heruntergeladenes LFS-Objekt entfernen?',
    );
    return '$_temp0 Sie werden von neueren Commits nicht benötigt und können erneut heruntergeladen werden.';
  }

  @override
  String get lfsPruneConfirm => 'Bereinigen';

  @override
  String lfsTrackExtension(String pattern) {
    return '$pattern mit LFS verfolgen';
  }

  @override
  String get lfsTrackFile => 'Diese Datei mit LFS verfolgen';

  @override
  String get lfsUntrack => 'Verfolgung mit LFS beenden…';

  @override
  String get lfsUntrackTitle => 'Verfolgung mit LFS beenden';

  @override
  String get lfsUntrackBody =>
      'Wählen Sie das Muster, das aus .gitattributes entfernt werden soll. Bereits in LFS gespeicherte Dateien bleiben dort.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count committete Dateien passen, sind aber nicht in LFS',
      one: '$count committete Datei passt, ist aber nicht in LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Konvertieren…';

  @override
  String get lfsConvertTitle => 'Dateien in LFS konvertieren';

  @override
  String get lfsConvertBody =>
      'Dadurch werden diese Dateien als LFS-Pointer gestagt, zusammen mit der .gitattributes-Änderung, die sie dazu macht, einschließlich aller Bearbeitungen, die Sie darin haben. Es wird nichts committet.';

  @override
  String lfsConvertMore(int count) {
    return 'und $count weitere';
  }

  @override
  String get lfsConvertConfirm => 'Als LFS stagen';

  @override
  String get lfsPushHookTitle => 'LFS-Hooks sind nicht installiert';

  @override
  String get lfsPushHookBody =>
      'Dieses Repository speichert Dateien mit Git LFS, aber ein Push von hier würde nur Pointer hochladen — die LFS-Hooks sind nicht installiert.';

  @override
  String get lfsPushInstallAndPush => 'LFS-Hooks installieren und pushen';

  @override
  String get lfsPushHookNotRunnable =>
      'Der pre-push-Hook existiert, aber git führt ihn nicht aus, weil die Datei nicht ausführbar ist. Es wurde nichts gepusht.';

  @override
  String get lfsLockChipYou => 'Sie';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Gesperrt von $owner · $age';
  }

  @override
  String get lfsLockFile => 'Datei sperren';

  @override
  String get lfsUnlockFile => 'Datei entsperren';

  @override
  String get lfsForceUnlock => 'Entsperren erzwingen…';

  @override
  String get lfsForceUnlockTitle => 'Fremde Sperre aufheben';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Gesperrt von $owner ($age). Das Aufheben der Sperre hindert diese Person nicht daran, ihre Änderungen zu pushen, und sie kann Arbeit verlieren.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Sperre aufheben';

  @override
  String get lfsLocksSection => 'Sperren';

  @override
  String get lfsLocksYours => 'Ihre';

  @override
  String get lfsLocksOthers => 'Andere';

  @override
  String get lfsLocksRefresh => 'Aktualisieren';

  @override
  String get lfsLocksStale =>
      'Sperren konnten nicht aktualisiert werden — letzte bekannte Liste wird angezeigt';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count weitere',
      one: 'und $count weitere',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count+ weitere',
      one: 'und $count+ weitere',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Gesperrt von $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Gesperrt von $owner. Das Aufheben der Sperre hindert diese Person nicht daran, ihre Änderungen zu pushen, und sie kann Arbeit verlieren.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Zuletzt aktualisiert: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'Der Server dieses Repositorys unterstützt keine Dateisperren.';

  @override
  String get lfsPushLockedTitle => 'Von jemand anderem gesperrte Dateien';

  @override
  String get lfsPushLockedBody =>
      'Diese Dateien sind von jemand anderem gesperrt. Ein Push von Änderungen daran kann deren Arbeit überschreiben.';

  @override
  String get lfsPushAnyway => 'Trotzdem pushen';

  @override
  String get lfsPushToolTitle => 'git-lfs ist nicht installiert';

  @override
  String get lfsPushToolBody =>
      'Dieses Repository speichert Dateien mit Git LFS. Ein Push ohne git-lfs lädt Pointer ohne deren Inhalt hoch.';

  @override
  String get diffCouldNotStage => 'Stagen nicht möglich';

  @override
  String get diffCouldNotUnstage => 'Unstagen nicht möglich';

  @override
  String get diffCouldNotDiscard => 'Verwerfen nicht möglich';

  @override
  String get diffStageHunk => 'Hunk stagen';

  @override
  String get diffUnstageHunk => 'Hunk unstagen';

  @override
  String get diffDiscardHunk => 'Hunk verwerfen';

  @override
  String get diffUnstagedLabel => 'Nicht gestagt';

  @override
  String get diffStagedLabel => 'Gestagt';

  @override
  String get fepOpenAFile => 'Öffnen Sie eine Datei, um sie zu bearbeiten';

  @override
  String get fepDeletedOnDisk =>
      'Auf dem Datenträger gelöscht — Speichern ist deaktiviert';

  @override
  String get pnpNewFileMenu => 'Neue Datei…';

  @override
  String get pnpNewFolderMenu => 'Neuer Ordner…';

  @override
  String get pnpRenameMenu => 'Umbenennen…';

  @override
  String get pnpDeleteMenu => 'Löschen…';

  @override
  String get pnpStage => 'Stagen';

  @override
  String get pnpUnstage => 'Unstagen';

  @override
  String get pnpDiscardMenu => 'Änderungen verwerfen…';

  @override
  String get pnpShowHistory => 'Verlauf anzeigen';

  @override
  String get pnpRevealInFinder => 'Im Finder zeigen';

  @override
  String get pnpShowInExplorer => 'Im Explorer anzeigen';

  @override
  String get pnpOpenContainingFolder => 'Übergeordneten Ordner öffnen';

  @override
  String get pnpNewFile => 'Neue Datei';

  @override
  String get pnpNewFolder => 'Neuer Ordner';

  @override
  String get pnpDeleteFolderBody =>
      'Der Ordner und sein gesamter Inhalt werden vom Datenträger entfernt, nicht nur aus git.';

  @override
  String get pnpDeleteFileBody =>
      'Die Datei wird vom Datenträger entfernt, nicht nur aus git.';

  @override
  String get pnpDiscardUntrackedBody =>
      'Die Datei wird nicht verfolgt, daher wird sie beim Verwerfen gelöscht.';

  @override
  String get pnpDiscardTrackedBody =>
      'Die Datei wird auf den Stand des letzten Commits zurückgesetzt.';

  @override
  String get pnpCouldNotOpenFileManager =>
      'Der Dateimanager konnte nicht geöffnet werden';

  @override
  String get pnpOperationFailed => 'Vorgang fehlgeschlagen';

  @override
  String pnpMore(int count) {
    return '…$count weitere';
  }

  @override
  String get pnpProject => 'Projekt';

  @override
  String get pnpShowIgnored => 'Ignorierte Dateien anzeigen';

  @override
  String get pnpHideIgnored => 'Ignorierte Dateien ausblenden';

  @override
  String get prefsTabUpdates => 'Updates';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version ist verfügbar';
  }

  @override
  String get updateBannerDownloading => 'Update wird heruntergeladen…';

  @override
  String get updateBannerReady => 'Update bereit zur Installation';

  @override
  String get updateActionDownload => 'Herunterladen';

  @override
  String get updateActionInstall => 'Installieren und neu starten';

  @override
  String get updateActionNotes => 'Versionshinweise';

  @override
  String get updateActionSkip => 'Diese Version überspringen';

  @override
  String get updateActionLater => 'Später';

  @override
  String get updateBlockedBusy => 'Warten auf Abschluss des aktuellen Vorgangs';

  @override
  String get updateManualNone => 'Mergelio ist auf dem neuesten Stand';

  @override
  String get updateManualFailed => 'Suche nach Updates fehlgeschlagen';

  @override
  String get updateLinuxHint => 'Installieren Sie es über Ihren Paketmanager';

  @override
  String get updateConsentTitle => 'Nach Updates suchen?';

  @override
  String get updateConsentBody =>
      'Mergelio kann einmal täglich auf GitHub nach einer neuen Version suchen. Es werden kein Konto, keine Kennungen und nichts über Ihre Repositorys übertragen.';

  @override
  String get updateConsentYes => 'Nach Updates suchen';

  @override
  String get updateConsentNo => 'Nicht suchen';

  @override
  String updatePrefsCurrent(String version) {
    return 'Aktuelle Version: $version';
  }

  @override
  String get updatePrefsAuto => 'Automatisch nach Updates suchen';

  @override
  String get updatePrefsCheckNow => 'Jetzt suchen';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Zuletzt gesucht: $when';
  }

  @override
  String get updatePrefsNever => 'nie';

  @override
  String get askpassTitle => 'Authentifizierung erforderlich';

  @override
  String get askpassFallback => 'Geben Sie Ihre Zugangsdaten ein';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Ja';

  @override
  String get askpassNo => 'Nein';

  @override
  String get forgeAgoNow => 'jetzt';

  @override
  String forgeAgoMinutes(int n) {
    return '$n Min.';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n Std.';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n T.';
  }

  @override
  String get bisectAwaitingGood =>
      'Bisect läuft. Markieren Sie einen Commit, von dem Sie wissen, dass er gut ist.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Revisionen übrig',
      one: '$count Revision übrig',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etwa $count Schritte',
      one: 'etwa $count Schritt',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return '$sha wird getestet';
  }

  @override
  String get bisectGood => 'Gut';

  @override
  String get bisectBad => 'Schlecht';

  @override
  String get bisectSkip => 'Überspringen';

  @override
  String get bisectReset => 'Bisect zurücksetzen';

  @override
  String get bisectLog => 'Protokoll';

  @override
  String get bisectLogFailed =>
      'Das Bisect-Protokoll konnte nicht gelesen werden.';

  @override
  String get bisectLogEmpty => 'Noch keine Bewertungen erfasst.';

  @override
  String get bisectFirstBadTitle => 'Erster schlechter Commit';

  @override
  String get bisectJumpToCommit => 'Zum Commit springen';

  @override
  String get bisectCopySha => 'SHA kopieren';

  @override
  String get bisectCopyFixup => 'fixup! kopieren';

  @override
  String get bisectRevertCommit => 'Revert dieses Commits';

  @override
  String get bisectRevertNotLoaded =>
      'Dieser Commit liegt außerhalb des geladenen Verlaufs. Scrollen Sie im Graph, um ihn zu laden, und führen Sie den Revert dann über seine Zeile aus.';

  @override
  String get bisectPillGood => 'gut';

  @override
  String get bisectPillBad => 'schlecht';

  @override
  String get bisectPillSkip => 'übersprungen';

  @override
  String get bisectMenuStart => 'Bisect hier starten';

  @override
  String get bisectMenuGood => 'Als gut markieren';

  @override
  String get bisectMenuBad => 'Als schlecht markieren';

  @override
  String get bisectMenuSkip => 'Diesen Commit überspringen';

  @override
  String get bisectQuitTitle => 'Bisect läuft';

  @override
  String get bisectQuitBody =>
      'Beim Beenden oder Schließen dieses Repositorys bleibt es auf einem losgelösten HEAD. Bisect zuerst zurücksetzen?';

  @override
  String get bisectQuitAnyway => 'Trotzdem fortfahren';

  @override
  String get bisectNoMarks =>
      'Bisect läuft. Markieren Sie zum Start einen schlechten Commit.';

  @override
  String get bisectUnreadable => 'Bisect-Status konnte nicht gelesen werden';

  @override
  String get bisectRun => 'Befehl ausführen…';

  @override
  String get bisectRunTitle => 'Befehl für Bisect ausführen';

  @override
  String get bisectRunHint => 'Befehl zum Testen jedes Commits';

  @override
  String get bisectRunWillExecute => 'Wird ausgeführt:';

  @override
  String get bisectRunTreeWarning =>
      'Ein Befehl, der verfolgte Dateien ändert, bricht den Lauf ab.';

  @override
  String get bisectRunStart => 'Ausführen';

  @override
  String bisectRunning(String command) {
    return '$command wird ausgeführt';
  }

  @override
  String get bisectRunExhausted =>
      'Alle verbleibenden Commits wurden übersprungen, daher kann git die Suche nicht weiter eingrenzen.';

  @override
  String get bisectRunUnrunnable =>
      'Ihr Befehl konnte nicht ausgeführt werden. Prüfen Sie, ob er existiert und ausführbar ist.';

  @override
  String get bisectRunTreeDirtied =>
      'Ihr Befehl hat verfolgte Dateien geändert, daher konnte git den nächsten Commit nicht auschecken.';

  @override
  String get bisectRunCancelled =>
      'Lauf abgebrochen. Die bisher erfassten Markierungen bleiben erhalten.';

  @override
  String get mntTitle => 'Repository-Wartung';

  @override
  String get mntPaletteOpen => 'Repository-Wartung…';

  @override
  String get bcTitle => 'Branches aufräumen';

  @override
  String get bcOpen => 'Branches aufräumen…';

  @override
  String get mntStorage => 'Speicher';

  @override
  String mntStorageTotal(String size) {
    return 'Git-Daten: $size';
  }

  @override
  String get mntPacks => 'Packs';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Packs',
      one: '$count Pack',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'Lose Objekte';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Objekte',
      one: '$count Objekt',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'LFS-Objekte';

  @override
  String get mntOther => 'Sonstige Git-Daten';

  @override
  String get mntStorageNote =>
      'Dateien im Arbeitsverzeichnis werden nicht mitgezählt.';

  @override
  String mntReadFailed(String error) {
    return 'Konnte nicht gelesen werden: $error';
  }

  @override
  String get mntBlobs => 'Größte Dateien im Verlauf';

  @override
  String get mntBlobsIntro =>
      'Durchsucht jedes Objekt im Verlauf des Repositorys. Bei einem großen Repository kann dies mehrere Minuten dauern.';

  @override
  String get mntScan => 'Durchsuchen';

  @override
  String get mntRescan => 'Erneut durchsuchen';

  @override
  String get mntScanning => 'Verlauf wird durchsucht…';

  @override
  String mntScannedAt(String when) {
    return 'Durchsucht $when';
  }

  @override
  String get mntScanStale =>
      'Veraltet: Branches oder Tags haben sich seit dieser Suche bewegt';

  @override
  String mntScanFailed(String error) {
    return 'Durchsuchen fehlgeschlagen: $error';
  }

  @override
  String get mntNoBlobs => 'Keine Dateien im Verlauf.';

  @override
  String get mntNoPath => '(kein Pfad)';

  @override
  String get mntNoCommit => 'nicht im Verlauf eines Branches oder Tags';

  @override
  String get mntBranches => 'Branches';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'In $trunk gemergt, seit $days Tagen unberührt, oder ihr Upstream existiert nicht mehr.';
  }

  @override
  String get mntNoBranches => 'Keine gemergten oder veralteten Branches.';

  @override
  String get mntTagMerged => 'gemergt';

  @override
  String get mntTagStale => 'veraltet';

  @override
  String get mntTagGone => 'Upstream fehlt';

  @override
  String mntHeldBy(String path) {
    return 'ausgecheckt in $path';
  }

  @override
  String get mntSelectAll => 'Alle auswählen';

  @override
  String get mntSelectMerged => 'Gemergte auswählen';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Branches löschen',
      one: '$count Branch löschen',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Branches löschen';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Branches löschen?',
      one: '$count Branch löschen?',
    );
    return '$_temp0 Rückgängig stellt sie wieder her.';
  }

  @override
  String get mntDeleteForce =>
      'Diese sind nicht gemergt und werden erzwungen gelöscht. Ihre Commits bleiben nur über das Reflog erreichbar:';

  @override
  String get mntDeleteConfirm => 'Löschen';

  @override
  String get mntWorktrees => 'Worktrees';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Worktrees verweisen auf fehlende Verzeichnisse',
      one: '$count Worktree verweist auf ein fehlendes Verzeichnis',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'Nichts zu bereinigen.';

  @override
  String get mntPrune => 'Bereinigen…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Der nächste gc würde $count Reflog-Einträge ablaufen lassen.',
      one: 'Der nächste gc würde $count Reflog-Eintrag ablaufen lassen.',
      zero: 'Der nächste gc würde keine Reflog-Einträge ablaufen lassen.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Aufräumen';

  @override
  String get mntHousekeepingHint =>
      'Packt Objekte neu und entfernt unerreichbare, die git als abgelaufen betrachtet. Mergelio führt dies nie von selbst aus.';

  @override
  String get mntRunGc => 'gc ausführen';

  @override
  String get mntRunMaintenance => 'Wartung ausführen';

  @override
  String get mntGcTitle => 'git gc ausführen?';

  @override
  String get mntGcBody =>
      'git gc packt das Repository neu und löscht unerreichbare Objekte, die älter als seine Ablaufeinstellungen sind. Das kann eine Weile dauern und lässt sich über die Statusleiste abbrechen.';

  @override
  String get mntMaintenanceTitle => 'git maintenance ausführen?';

  @override
  String get mntMaintenanceBody =>
      'Führt die Wartungsaufgaben aus, die die Konfiguration dieses Repositorys aktiviert (gc, wenn keine festgelegt sind). Das kann eine Weile dauern und lässt sich über die Statusleiste abbrechen.';

  @override
  String get mntRun => 'Ausführen';

  @override
  String mntSizeChange(String before, String after) {
    return 'Git-Daten: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'ausgecheckt in $path, das nicht mehr existiert. Bereinigen Sie zuerst die Worktrees.';
  }

  @override
  String get mntShowCommit => 'Diesen Commit im Graph anzeigen';

  @override
  String get bdSideBySide => 'Nebeneinander';

  @override
  String get bdSwipe => 'Wischen';

  @override
  String get bdOnionSkin => 'Überblenden';

  @override
  String get bdDifference => 'Differenz';

  @override
  String get bdBefore => 'Vorher';

  @override
  String get bdAfter => 'Nachher';

  @override
  String get bdTooLarge => 'Zu groß für eine Vorschau';

  @override
  String get bdUnavailable => 'Vorschau nicht verfügbar';

  @override
  String get bdNothingToShow => 'Auf keiner Seite etwas anzuzeigen';

  @override
  String bdHexPreview(int count) {
    return 'Erste $count Bytes';
  }

  @override
  String get stTitle => 'STASH';

  @override
  String stBase(String sha) {
    return 'Erstellt auf $sha';
  }

  @override
  String get stUntrackedFiles => 'NICHT VERFOLGTE DATEIEN';

  @override
  String get stNoChanges => 'Dieser Stash enthält keine Änderungen';

  @override
  String get stCouldNotRead => 'Der Stash konnte nicht gelesen werden';

  @override
  String get stRename => 'Umbenennen';

  @override
  String get stRenameMenu => 'Umbenennen…';

  @override
  String stRenameTitle(String ref) {
    return '$ref umbenennen';
  }

  @override
  String get stRenameLabel => 'Nachricht';

  @override
  String get stBranch => 'Branch…';

  @override
  String get stBranchMenu => 'Branch aus Stash…';

  @override
  String stBranchTitle(String ref) {
    return 'Branch aus $ref';
  }

  @override
  String get stBranchLabel => 'Name des neuen Branches';

  @override
  String get stBranchConfirm => 'Branch erstellen';

  @override
  String get stApplyFile => 'Auf Arbeitsverzeichnis anwenden';

  @override
  String get stApplyHunk => 'Hunk anwenden';

  @override
  String get ropKeepIndex => 'Gestagte Änderungen beibehalten';

  @override
  String get ropIncludeUntracked => 'Nicht verfolgte Dateien einbeziehen';

  @override
  String get ropStashFiles => 'Zu stashende Dateien';

  @override
  String get ropNothingToStash => 'Nichts zu stashen';

  @override
  String get rvTitle => 'REVIEW';

  @override
  String get rvPickTitle => 'Branches reviewen';

  @override
  String get rvBase => 'Basis';

  @override
  String get rvHead => 'Head';

  @override
  String get rvSideHint => 'Branch, Tag, Remote-Branch oder Commit';

  @override
  String get rvWorktreeNote =>
      'Ein Worktree wird bei seinem letzten Commit gelesen; seine nicht committeten Bearbeitungen sind nicht Teil des Reviews.';

  @override
  String rvNotACommit(String ref) {
    return '„$ref“ ist kein Commit in diesem Repository';
  }

  @override
  String get rvOpen => 'Review öffnen';

  @override
  String get rvSwap => 'Basis und Head tauschen';

  @override
  String get rvModeThreeDot => 'Seit Abzweigung';

  @override
  String get rvModeTwoDot => 'Spitze zu Spitze';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: was $head seit der Abzweigung von $base geändert hat, so wie ein Pull-Request es zeigt.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: jeder Unterschied zwischen den Spitzen von $base und $head, einschließlich Änderungen, die nur auf $base vorgenommen wurden.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head ist $ahead voraus, $behind hinter $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$viewed von $total angesehen';
  }

  @override
  String get rvViewed => 'Angesehen';

  @override
  String rvCommits(int count) {
    return 'COMMITS ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'Die neuesten $count werden angezeigt';
  }

  @override
  String get rvNoCommits => 'Head hat keine Commits, die der Basis fehlen';

  @override
  String get rvFiles => 'DATEIEN';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base und $head haben keinen gemeinsamen Verlauf, daher gibt es keine Abzweigung. „Spitze zu Spitze“ zeigt trotzdem, wie sie sich unterscheiden.';
  }

  @override
  String get rvUseTwoDot => 'Spitze zu Spitze anzeigen';

  @override
  String get rvNoChanges => 'Keine Dateiänderungen';

  @override
  String get rvCouldNotRead => 'Das Review konnte nicht gelesen werden';

  @override
  String get rvCouldNotReadFile =>
      'Der Diff dieser Datei konnte nicht gelesen werden';

  @override
  String get rvCollapseAll => 'Alle einklappen';

  @override
  String get rvExpandAll => 'Alle ausklappen';

  @override
  String rvLargeDiff(int count) {
    return 'Großer Diff ($count Zeilen). Zum Anzeigen ausklappen.';
  }

  @override
  String get rvBinary =>
      'Binär- oder LFS-Datei. Zum Vergleichen im Diff-Viewer öffnen.';

  @override
  String get rvNoContentChange => 'Umbenannt ohne inhaltliche Änderungen';

  @override
  String get rvOpenInDiff => 'Im Diff-Viewer öffnen';

  @override
  String get rvPrDescription => 'BESCHREIBUNG';

  @override
  String get rvPrNoDescription => 'Keine Beschreibung vorhanden.';

  @override
  String get rvPrChecksTitle => 'CHECKS';

  @override
  String get ciRefresh => 'Prüfungen aktualisieren';

  @override
  String get ciShowLog => 'Log anzeigen';

  @override
  String get ciLogLive => 'Live';

  @override
  String get ciLogNoOutput => 'Noch keine Ausgabe';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge zeigt Job-Logs nur einem verbundenen Konto. Verbinden unter Einstellungen → Zugangsdaten.';
  }

  @override
  String get ciLogAfterFinish =>
      'Das Log erscheint hier, sobald der Job fertig ist.';

  @override
  String get ciLogTruncated => 'Das Ende eines langen Logs wird angezeigt.';

  @override
  String get ciOpenFullLog => 'Vollständiges Log öffnen';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Zusammenführen in $into würde Konflikte in Dateien erzeugen: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'Pull würde Konflikte in Dateien erzeugen: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Zusammenführen in $target würde Konflikte in Dateien erzeugen: $count (lokal geprüft)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Lässt sich konfliktfrei in $target zusammenführen (lokal geprüft)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'und $count weitere';
  }

  @override
  String get ciBadgeFailed => 'CI fehlgeschlagen';

  @override
  String get ciBadgePassed => 'CI erfolgreich';

  @override
  String get ciBadgeRunning => 'CI läuft';

  @override
  String get ciBadgeMixed => 'CI mit gemischten Ergebnissen beendet';

  @override
  String get ciStatusesRun => 'Commit-Status';

  @override
  String get ciRerunJob => 'Job erneut ausführen';

  @override
  String ciRerunJobDone(String job) {
    return '$job wird erneut ausgeführt';
  }

  @override
  String get ciCouldNotOpen => 'Seite konnte nicht geöffnet werden';

  @override
  String rvPrChecks(int count) {
    return 'CHECKS ($count)';
  }

  @override
  String get rvPrNoChecks => 'Keine Checks für diesen Commit gemeldet';

  @override
  String get rvPrHeadMoved =>
      'Der Request hat neue Commits, seit dieses Review geöffnet wurde. Öffnen Sie es erneut, um sie zu sehen.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'Der Request zielt jetzt auf $now; dieses Review vergleicht ihn mit $was. Öffnen Sie es erneut, um mit $now zu vergleichen.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio konnte diesen Request nicht lesen: origin liegt nicht mehr auf einer bekannten Forge.';

  @override
  String get issueViewNoForge =>
      'Mergelio konnte dieses Issue nicht lesen: origin liegt nicht mehr auf einer bekannten Forge.';

  @override
  String get rvPrStateOpen => 'Offen';

  @override
  String get rvPrStateDraft => 'Entwurf';

  @override
  String get rvPrStateMerged => 'Gemergt';

  @override
  String get rvPrStateClosed => 'Geschlossen';

  @override
  String get rvCheckQueued => 'In Warteschlange';

  @override
  String get rvCheckRunning => 'Läuft';

  @override
  String get rvCheckSuccess => 'Bestanden';

  @override
  String get rvCheckFailure => 'Fehlgeschlagen';

  @override
  String get rvCheckCancelled => 'Abgebrochen';

  @override
  String get rvCheckSkipped => 'Übersprungen';

  @override
  String get rvCheckUnknown => 'Unbekannter Status';

  @override
  String get rvFileHistoryAtHead => 'Dateiverlauf bei Head';

  @override
  String get rvBlameAtHead => 'Blame bei Head';

  @override
  String get rvExport => 'Patches exportieren';

  @override
  String get rvSavePatches => 'Als Patch-Dateien speichern…';

  @override
  String get rvCopyPatch => 'Als Patch kopieren';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Patches in $dir gespeichert',
      one: '1 Patch in $dir gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Patch kopiert';

  @override
  String get rvExportFailed => 'Patches konnten nicht exportiert werden';

  @override
  String get rvOpenPr => 'Pull-Request öffnen';

  @override
  String get rvOpenMr => 'Merge-Request öffnen';

  @override
  String get rvKindBranch => 'Branch';

  @override
  String get rvKindRemote => 'Remote';

  @override
  String get rvKindTag => 'Tag';

  @override
  String get rvKindWorktree => 'Worktree';

  @override
  String get rvReviewAgainstCurrent => 'Gegen aktuellen Branch reviewen';

  @override
  String get rvPaletteReview => 'Branches reviewen…';

  @override
  String rvNoOpenPr(String branch) {
    return 'Kein eindeutiger offener Pull-Request für $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'Kein eindeutiger offener Merge-Request für $branch';
  }

  @override
  String get rvPrLookupFailed =>
      'Der Pull-Request konnte nicht gefunden werden';

  @override
  String get rvMrLookupFailed =>
      'Der Merge-Request konnte nicht gefunden werden';

  @override
  String get sigGood => 'Verifizierte Signatur';

  @override
  String get sigUntrusted => 'Gültig, nicht vertrauenswürdiger Schlüssel';

  @override
  String get sigExpired => 'Abgelaufene Signatur';

  @override
  String get sigExpiredKey => 'Abgelaufener Schlüssel';

  @override
  String get sigRevoked => 'Widerrufener Schlüssel';

  @override
  String get sigBad => 'Ungültige Signatur';

  @override
  String get sigUnverifiable => 'Signatur kann nicht verifiziert werden';

  @override
  String get sigNone => 'Nicht signiert';

  @override
  String get sigShowDetails => 'Signaturdetails anzeigen';

  @override
  String get sigHideDetails => 'Signaturdetails ausblenden';

  @override
  String get sigSigner => 'Signierer';

  @override
  String get sigKey => 'Schlüssel';

  @override
  String get sigFingerprint => 'Fingerabdruck';

  @override
  String get sigPrimaryKey => 'Hauptschlüssel';

  @override
  String get sigTrust => 'Vertrauen';

  @override
  String get sigFormat => 'Format';

  @override
  String get sigUnknownSigner => 'Unbekannter Signierer';

  @override
  String get sigHintNoAllowedSigners =>
      'Die Signatur passt zum Schlüssel, aber git nennt einen SSH-Signierer nur, wenn gpg.ssh.allowedSignersFile gesetzt ist.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Dieser SSH-Schlüssel ist nicht in der Datei der erlaubten Signierer ($path) aufgeführt.';
  }

  @override
  String get sigHintMissingKey =>
      'Der öffentliche Schlüssel des Signierers ist auf diesem Rechner nicht verfügbar, daher konnte die Signatur nicht geprüft werden.';

  @override
  String sigTag(String name) {
    return 'Tag $name';
  }

  @override
  String get sigPaletteAudit => 'Signaturen prüfen…';

  @override
  String get sigAuditTitle => 'Signaturprüfung';

  @override
  String get sigAuditBase => 'Seit';

  @override
  String get sigAuditBaseHint => 'Branch, Tag oder Commit';

  @override
  String get sigAuditRun => 'Prüfen';

  @override
  String sigAuditRange(String range) {
    return 'Prüft $range: Commits, die von HEAD, aber nicht von der Basis erreichbar sind.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Commits haben eine verifizierte Signatur',
      one: '$count Commit hat eine verifizierte Signatur',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified von $count Commits haben keine verifizierte Signatur',
      one: '$unverified von $count Commits hat keine verifizierte Signatur',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'Keine Commits in diesem Bereich';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nur die neuesten $count Commits wurden geprüft.',
      one: 'Nur $count Commit, der neueste, wurde geprüft.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'Signaturen konnten nicht geprüft werden';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'Die Datei der erlaubten Signierer ($path) konnte nicht geöffnet werden, daher kann git den Signierer nicht nennen.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git konnte $program nicht starten, daher wurde nichts geprüft. Installieren Sie es oder verweisen Sie git darauf (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Tags verifizieren',
      one: '$count weiteren Tag verifizieren',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git verifiziert SSH-Signaturen nur, wenn gpg.ssh.allowedSignersFile auf eine Datei der erlaubten Signierer verweist. Legen Sie sie fest, um SSH-signierte Commits zu prüfen.';

  @override
  String get hkTitle => 'Git-Hooks';

  @override
  String get hkPaletteOpen => 'Git-Hooks…';

  @override
  String get hkDir => 'Hooks-Verzeichnis';

  @override
  String hkCustomPath(String path) {
    return 'Festgelegt durch core.hooksPath: $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Verwaltet von $tool — hier vorgenommene Änderungen können überschrieben werden, wenn es seine Hooks neu installiert.';
  }

  @override
  String get hkEmpty => 'Keine Hooks in diesem Repository.';

  @override
  String get hkStateActive => 'Aktiv';

  @override
  String get hkStateDisabled => 'Deaktiviert';

  @override
  String get hkStateSample => 'Beispiel';

  @override
  String get hkEdit => 'Bearbeiten';

  @override
  String get hkUseSample => 'Beispiel verwenden';

  @override
  String get hkEnable => 'Aktivieren — git führt diesen Hook aus';

  @override
  String get hkDisable => 'Deaktivieren — git überspringt diesen Hook';

  @override
  String hkEditorTitle(String hook) {
    return 'Hook $hook bearbeiten';
  }

  @override
  String get hkSkipHooks => 'Hooks überspringen';

  @override
  String get hkSkipArmed => 'Nächster Commit überspringt Hooks (--no-verify)';

  @override
  String get hkSkipDisarm => 'Hooks wieder ausführen';

  @override
  String hkRejectedTitle(String hook) {
    return 'Der Hook $hook hat den Commit abgelehnt';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Ausgabe von $hook';
  }

  @override
  String get hkNoOutput => 'Der Hook hat nichts ausgegeben.';

  @override
  String get hkMessageKept => 'Ihre Nachricht wurde beibehalten.';

  @override
  String get hkManage => 'Hooks verwalten…';

  @override
  String get hkSkipNext => 'Hooks beim nächsten Commit überspringen';

  @override
  String get hkLinkedNoToggle =>
      'Mit einer Datei an anderer Stelle verknüpft — ändern Sie den Modus dort, damit die Änderung nicht hinter Ihrem Rücken passiert.';

  @override
  String hkChangeFailed(String hook) {
    return 'Der Hook $hook konnte nicht geändert werden';
  }

  @override
  String get hkFailNotFound => 'Die Hook-Datei ist nicht mehr vorhanden.';

  @override
  String get hkFailExists => 'Ein Hook mit diesem Namen existiert bereits.';

  @override
  String get hkFailOutside =>
      'Der Hook verweist auf eine Datei außerhalb des Repositorys und wird daher von hier aus nicht geändert.';

  @override
  String get hkFailLinked =>
      'Der Hook verweist auf eine Datei an anderer Stelle; ändern Sie stattdessen den Modus dieser Datei.';

  @override
  String get hkRewordSkip => 'Ohne Hooks umformulieren';

  @override
  String get dashTitle => 'Dashboard';

  @override
  String get dashToolbarTooltip =>
      'Alle Repositorys dieser Gruppe auf einen Blick (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Repositorys',
      one: '1 Repository',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Fetch für alle';

  @override
  String get dashFetchAllTooltip =>
      'Fetch für jedes Repository dieser Gruppe, jeweils einige gleichzeitig';

  @override
  String get dashPullAll => 'Fast-Forward-fähige pullen';

  @override
  String get dashPullAllTooltip =>
      'Jeden sauberen Branch, der seinem Upstream nur hinterherhinkt, per Fast-Forward aktualisieren. Es wird nichts gemergt oder committet; die übrigen werden mit Grund aufgelistet.';

  @override
  String get dashRefresh => 'Aktualisieren';

  @override
  String get dashEmpty => 'Keine Repositorys in dieser Gruppe.';

  @override
  String get dashDetached => 'losgelöster HEAD';

  @override
  String get dashUnborn => 'noch keine Commits';

  @override
  String get dashNoUpstream => 'kein Upstream';

  @override
  String get dashUpstreamGone => 'Upstream fehlt';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream existiert auf dem Remote nicht mehr';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$ahead voraus, $behind hinter $upstream';
  }

  @override
  String dashChanged(int count) {
    return '$count geändert';
  }

  @override
  String dashConflicted(int count) {
    return '$count mit Konflikt';
  }

  @override
  String dashUntracked(int count) {
    return '$count nicht verfolgt';
  }

  @override
  String dashStashes(int count) {
    return '$count im Stash';
  }

  @override
  String get dashClean => 'sauber';

  @override
  String dashFetchedAgo(String age) {
    return 'Fetch $age';
  }

  @override
  String get dashNeverFetched => 'nie gefetcht';

  @override
  String get dashUnreadable => 'Dieses Repository konnte nicht gelesen werden';

  @override
  String get dashOpMerge => 'Merge läuft';

  @override
  String get dashOpRebase => 'Rebase läuft';

  @override
  String get dashOpAm => 'Patches werden angewendet';

  @override
  String get dashOpCherryPick => 'Cherry-Pick läuft';

  @override
  String get dashOpRevert => 'Revert läuft';

  @override
  String get dashOpBisect => 'Bisect läuft';

  @override
  String get dashRunQueued => 'in Warteschlange';

  @override
  String get dashRunFetched => 'gefetcht';

  @override
  String get dashRunPulled => 'gepullt';

  @override
  String get dashRunFailed => 'fehlgeschlagen';

  @override
  String get dashRunCancelled => 'abgebrochen';

  @override
  String get dashSkipNoRemote => 'übersprungen: kein Remote';

  @override
  String get dashSkipUnreadable => 'übersprungen: nicht lesbar';

  @override
  String get dashSkipOperation => 'übersprungen: Vorgang läuft';

  @override
  String get dashSkipDetached => 'übersprungen: losgelöster HEAD';

  @override
  String get dashSkipNoUpstream => 'übersprungen: kein Upstream';

  @override
  String get dashSkipUpstreamGone => 'übersprungen: Upstream fehlt';

  @override
  String get dashSkipDirty => 'übersprungen: nicht committete Änderungen';

  @override
  String get dashSkipDiverged =>
      'übersprungen: divergiert, Merge oder Rebase nötig';

  @override
  String get dashSkipUpToDate => 'übersprungen: aktuell';

  @override
  String get dashFetchBusy => 'Fetch für alle Repositorys läuft';

  @override
  String get dashPullBusy => 'Fast-Forward-fähige Repositorys werden gepullt';

  @override
  String get dashFetchDone => 'Fetch für alle abgeschlossen';

  @override
  String get dashPullDone => 'Pull abgeschlossen';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done erledigt, $failed fehlgeschlagen, $skipped übersprungen, $cancelled abgebrochen';
  }

  @override
  String get dashPaletteOpen => 'Dashboard öffnen';

  @override
  String dashPaletteGoTo(String name) {
    return 'Zu $name wechseln';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get wtpStage => 'Stagen';

  @override
  String get wtpUnstage => 'Unstagen';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien stagen',
      one: '$count Datei stagen',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien unstagen',
      one: '$count Datei unstagen',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien verwerfen…',
      one: '$count Datei verwerfen…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien stashen…',
      one: '$count Datei stashen…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Auswahl aufheben';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Änderungen an $count Dateien verwerfen?',
      one: 'Änderungen an $count Datei verwerfen?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'Verfolgte Dateien werden auf ihren committeten Stand zurückgesetzt, gestagte und nicht gestagte Änderungen gehen verloren; nicht verfolgte Dateien werden gelöscht. Sie können dies rückgängig machen.';

  @override
  String get wtpStageFolder => 'Ordner stagen';

  @override
  String get wtpUnstageFolder => 'Ordner unstagen';

  @override
  String get wtpIgnore => 'Ignorieren…';

  @override
  String get ignTitle => 'Ignorierregel hinzufügen';

  @override
  String get ignWhat => 'Was ignoriert werden soll';

  @override
  String get ignScopeFile => 'Diese Datei';

  @override
  String ignScopeExtension(String ext) {
    return 'Jede $ext-Datei';
  }

  @override
  String get ignScopeFolder => 'Den ganzen Ordner';

  @override
  String get ignWhere => 'Regel schreiben in';

  @override
  String get ignTargetRoot => '.gitignore im Stammverzeichnis des Repositorys';

  @override
  String ignTargetNearest(String path) {
    return 'Nächstgelegene .gitignore ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'Nur dieser Klon; wird nie committet';

  @override
  String get ignAdd => 'Regel hinzufügen';

  @override
  String get apcPaletteOpen => 'Patch anwenden…';

  @override
  String get apcTitle => 'Patch anwenden';

  @override
  String get apcPickPatch => 'Patch oder Mailbox';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten',
      one: '$count Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'Commit-Nachrichten und Autoren in dieser Datei werden nicht übernommen. Die Änderungen bleiben zur Prüfung und zum Committen für Sie liegen.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '$count Datei',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Art der Anwendung';

  @override
  String get apcModeWorktree => 'Auf Arbeitsverzeichnis anwenden';

  @override
  String get apcModeWorktreeHint => 'Nichts wird gestagt';

  @override
  String get apcModeStage => 'Anwenden und stagen';

  @override
  String get apcModeStageHint => 'Änderungen landen auch im Index';

  @override
  String get apcModeThreeWay => '3-Wege-Merge';

  @override
  String get apcModeThreeWayClean =>
      'Der Patch passt nicht mehr direkt; ein 3-Wege-Merge wendet ihn sauber an';

  @override
  String get apcModeThreeWayConflicts =>
      'Der Patch passt nicht mehr; ein 3-Wege-Merge hinterlässt zu lösende Konflikte';

  @override
  String get apcCannotApply =>
      'Dieser Patch lässt sich nicht auf das Arbeitsverzeichnis anwenden.';

  @override
  String get apcApply => 'Anwenden';

  @override
  String get apcTooLarge => 'Patch-Datei ist zu groß';

  @override
  String get apcReadFailed => 'Die Patch-Datei konnte nicht gelesen werden';

  @override
  String get apcAllFiles => 'Alle Dateien';

  @override
  String get apcNotAPatch => 'Keine Patch-Datei';

  @override
  String get apcApplied => 'Patch angewendet';

  @override
  String get apcAppliedStaged => 'Patch angewendet und gestagt';

  @override
  String get apcConflicts => 'Patch mit Konflikten angewendet';

  @override
  String get apcConflictsHint =>
      'Lösen Sie die Konflikte in den Dateien, und committen Sie dann.';

  @override
  String get apcApplyFailed => 'Der Patch konnte nicht angewendet werden';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits ausgewählt',
      one: '$count Commit ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-Pick';

  @override
  String get pickNoCommit => 'Cherry-Pick ohne Commit';

  @override
  String get pickClear => 'Leeren';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-Pick von $count Commits',
      one: 'Cherry-Pick von $count Commit',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-Pick von $count Commits ohne Commit',
      one: 'Cherry-Pick von $count Commit ohne Commit',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle =>
      'Merge-Commits können nicht zusammen gepickt werden';

  @override
  String pickMergeBody(String sha) {
    return '$sha ist ein Merge. Führen Sie den Cherry-Pick einzeln aus, um den Parent zu wählen, gegen den er angewendet wird.';
  }

  @override
  String get boOptions => 'Blame-Optionen';

  @override
  String get boIgnoreWhitespace => 'Leerraum ignorieren';

  @override
  String get boMovesOff => 'Verschobenen Zeilen nicht folgen';

  @override
  String get boMovesWithinFile =>
      'Innerhalb der Datei verschobenen Zeilen folgen';

  @override
  String get boMovesAcrossFiles =>
      'Aus anderen Dateien verschobenen Zeilen folgen';

  @override
  String boSkipRevs(String file) {
    return 'In $file aufgeführte Revisionen überspringen';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return '$file nicht verwendbar: ungültige Zeile »$line«';
  }

  @override
  String boRevsUnreadable(String file) {
    return '$file kann nicht gelesen werden';
  }

  @override
  String get cloOptions => 'Klon-Optionen';

  @override
  String get cloShallow => 'Shallow Clone';

  @override
  String get cloDepth => 'Tiefe';

  @override
  String get cloBlobless => 'Blobless: Dateiinhalte bei Bedarf holen';

  @override
  String get cloBranch => 'Branch';

  @override
  String get cloBranchHint => 'Remote-Standard';

  @override
  String get cloSingleBranch => 'Nur dieser Branch';

  @override
  String get cloSubmodules => 'Submodule einbeziehen';

  @override
  String get cloBadDepth => 'Die Tiefe muss eine positive Zahl sein';

  @override
  String get cloBadBranch => 'Kein gültiger Branch-Name';

  @override
  String get cloShallowBadge => 'Shallow';

  @override
  String get cloShallowTooltip =>
      'Shallow Clone: Nur der jüngste Verlauf ist vorhanden. Klicken, um den vollständigen Verlauf zu holen.';

  @override
  String get rnTabTitle => 'Neuigkeiten';

  @override
  String get rnCloseTab => 'Versionshinweise schließen';

  @override
  String get rnEmpty => 'Keine Versionshinweise für diese Version.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Es läuft bereits ein Vorgang';

  @override
  String actComplete(String label) {
    return '$label abgeschlossen';
  }

  @override
  String actCancelled(String label) {
    return '$label abgebrochen';
  }

  @override
  String actFailed(String label) {
    return '$label fehlgeschlagen';
  }

  @override
  String get actUnexpectedError => 'Unerwarteter Fehler';

  @override
  String actHookStopped(String hook, String label) {
    return 'Der Hook $hook hat $label gestoppt';
  }

  @override
  String get actFetch => 'Fetch';

  @override
  String get actFetchFullHistory => 'Vollständigen Verlauf fetchen';

  @override
  String actPruneRemote(String remote) {
    return '$remote bereinigen';
  }

  @override
  String get actPull => 'Pull';

  @override
  String get actPush => 'Push';

  @override
  String get actForcePush => 'Force-Push';

  @override
  String actAddRemote(String name) {
    return 'Remote $name hinzufügen';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Remote $name entfernen';
  }

  @override
  String actEditRemote(String name) {
    return 'Remote $name bearbeiten';
  }

  @override
  String get actLfsNoRemote =>
      'Dieses Repository hat kein Remote, von dem LFS-Dateien heruntergeladen werden können.';

  @override
  String get actLfsPull => 'LFS-Dateien pullen';

  @override
  String get actLfsFetchAll => 'Alle LFS-Objekte fetchen';

  @override
  String actLfsDownload(String file) {
    return '$file herunterladen';
  }

  @override
  String get actLfsPrunePreview => 'Vorschau der LFS-Bereinigung';

  @override
  String get actLfsPrune => 'LFS-Objekte bereinigen';

  @override
  String actLfsTrack(String pattern) {
    return '$pattern verfolgen';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Verfolgung von $pattern beenden';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source liegt außerhalb des Repositorys';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return '$pattern konnte nicht aus $source entfernt werden';
  }

  @override
  String get actLfsConvert => 'Dateien in LFS konvertieren';

  @override
  String get actLfsInstallHooks => 'LFS-Hooks installieren';

  @override
  String actLfsLock(String path) {
    return '$path sperren';
  }

  @override
  String actLfsUnlock(String path) {
    return '$path entsperren';
  }

  @override
  String actLfsForceUnlock(String path) {
    return 'Entsperren von $path erzwingen';
  }

  @override
  String get actSubmoduleUpdateAll => 'Submodule aktualisieren';

  @override
  String actSubmoduleUpdate(String path) {
    return '$path aktualisieren';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return '$path auf Remote-Stand aktualisieren';
  }

  @override
  String get actSubmoduleAdd => 'Submodul hinzufügen';

  @override
  String get actSubmoduleSync => 'Submodule synchronisieren';

  @override
  String actSubmoduleDeinit(String path) {
    return '$path deinitialisieren';
  }

  @override
  String actSubmoduleRemove(String path) {
    return '$path entfernen';
  }

  @override
  String get actBisectRunning => 'Ein Bisect-Lauf ist im Gange';

  @override
  String get actApplyPatch => 'Patch anwenden';

  @override
  String get actApplyStagePatch => 'Patch anwenden und stagen';

  @override
  String get actApplyPatch3Way => 'Patch anwenden (3-Wege)';

  @override
  String actDiscardFile(String path) {
    return '$path verwerfen';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return '$path aus $sha wiederherstellen';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path ist keine Datei in $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path existiert nicht in $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path entspricht bereits $sha';
  }

  @override
  String get actDiscardAll => 'Alle Änderungen verwerfen';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien verwerfen',
      one: '$count Datei verwerfen',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Hunk verwerfen';

  @override
  String actEditFile(String path) {
    return '$path bearbeiten';
  }

  @override
  String actCouldNotSave(String path) {
    return '$path konnte nicht gespeichert werden';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule ist bereits in $file';
  }

  @override
  String actIgnore(String rule) {
    return '$rule ignorieren';
  }

  @override
  String actCouldNotWrite(String file) {
    return '$file konnte nicht geschrieben werden';
  }

  @override
  String get actAmendCommit => 'Commit amenden';

  @override
  String get actMergeCommit => 'Merge-Commit';

  @override
  String get actCommit => 'Commit';

  @override
  String get actUndoDirty =>
      'Nicht committete Änderungen — committen oder stashen Sie vor dem Rückgängigmachen';

  @override
  String get actRedoDirty =>
      'Nicht committete Änderungen — committen oder stashen Sie vor dem Wiederholen';

  @override
  String get actUndo => 'Rückgängig';

  @override
  String get actRedo => 'Wiederholen';

  @override
  String get actUndoFailed => 'Rückgängigmachen fehlgeschlagen';

  @override
  String get actRedoFailed => 'Wiederholen fehlgeschlagen';

  @override
  String get actUndoButton => 'Rückgängig';

  @override
  String actCheckout(String ref) {
    return '$ref auschecken';
  }

  @override
  String get actCheckoutLabel => 'Auschecken';

  @override
  String actResetBranchTo(String branch, String target) {
    return '$branch auf $target zurücksetzen';
  }

  @override
  String actCreateBranch(String name) {
    return 'Branch $name erstellen';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Branch $name löschen';
  }

  @override
  String get actDeleteBranchesLabel => 'Branches löschen';

  @override
  String actBranchGone(String name) {
    return '$name: existiert nicht mehr';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: nicht mehr in $target gemergt';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Branches löschen',
      one: '$count Branch löschen',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'Einige Branches wurden nicht gelöscht';

  @override
  String get actRunGc => 'gc ausführen';

  @override
  String get actRunMaintenance => 'Wartung ausführen';

  @override
  String actDeleteRef(String name) {
    return '$name löschen';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name hier gelöscht — $upstream ist noch auf dem Remote';
  }

  @override
  String actRenameBranch(String from, String to) {
    return '$from → $to umbenennen';
  }

  @override
  String get actSetUpstream => 'Upstream festlegen';

  @override
  String actCreateTag(String name) {
    return 'Tag $name erstellen';
  }

  @override
  String actDeleteTag(String name) {
    return 'Tag $name löschen';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Tag $from → $to umbenennen';
  }

  @override
  String actInvalidTagName(String name) {
    return '„$name“ ist kein gültiger Tag-Name';
  }

  @override
  String actPushTag(String name) {
    return 'Tag $name pushen';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Tag $name auf $remote löschen';
  }

  @override
  String actCherryPick(String sha) {
    return 'Cherry-Pick $sha';
  }

  @override
  String actCherryPickN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-Pick von $count Commits',
      one: 'Cherry-Pick von $count Commit',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether =>
      'Merge-Commits können nicht zusammen gepickt werden';

  @override
  String actMergePickAlone(String sha) {
    return '$sha ist ein Merge. Führen Sie den Cherry-Pick einzeln aus, um den Parent zu wählen, gegen den er angewendet wird.';
  }

  @override
  String get actUncommittedChanges => 'Nicht committete Änderungen';

  @override
  String get actPickNoCommitDirty =>
      'Committen oder stashen Sie Ihre Änderungen, bevor Sie ohne Commit picken.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-Pick $sha ohne Commit';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-Pick von $count Commits ohne Commit',
      one: 'Cherry-Pick von $count Commit ohne Commit',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '$sha gepickt';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits gepickt',
      one: '$count Commit gepickt',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'Die Änderungen sind gestagt — prüfen und committen Sie sie.';

  @override
  String get actNothingPicked => 'Konflikte — es wurde nichts gepickt';

  @override
  String get actPickOneByOne =>
      'Picken Sie mit Commits, um die Konflikte einzeln zu lösen, und squashen Sie sie dann.';

  @override
  String actRevert(String sha) {
    return 'Revert $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Ein Cherry-Pick oder Revert ist nicht abgeschlossen';

  @override
  String get actSequencerFinishFirst =>
      'Setzen Sie ihn fort oder brechen Sie ihn ab, bevor Sie erneut picken.';

  @override
  String get actUnresolvedConflicts => 'Ungelöste Konflikte';

  @override
  String get actFinishResolution =>
      'Schließen Sie zuerst die Konfliktlösung ab oder brechen Sie sie ab.';

  @override
  String get actResolveButton => 'Lösen';

  @override
  String get actResolveConflicts => 'Konflikte lösen';

  @override
  String actResetTo(String target) {
    return 'Auf $target zurücksetzen';
  }

  @override
  String actResetToMixed(String target) {
    return 'Auf $target zurücksetzen (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Auf $target zurücksetzen (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'Zurücksetzen bei ungelösten Konflikten nicht möglich';

  @override
  String get actFinishOpFirst =>
      'Schließen Sie zuerst den laufenden Vorgang ab oder brechen Sie ihn ab';

  @override
  String get actCannotMoveCurrent =>
      'Der aktuelle Branch kann nicht verschoben werden';

  @override
  String get actResetInstead => 'Setzen Sie ihn stattdessen zurück';

  @override
  String actMoveBranch(String name, String target) {
    return '$name auf $target verschieben';
  }

  @override
  String actCannotFastForward(String target) {
    return 'Fast-Forward von $target nicht möglich';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target hat Commits, die $to nicht hat';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Fast-Forward von $target auf $to';
  }

  @override
  String get actStash => 'Stash';

  @override
  String get actBranchFromStash => 'Branch aus Stash';

  @override
  String get actRenameStash => 'Stash umbenennen';

  @override
  String actApplyFromStash(String path) {
    return '$path aus Stash anwenden';
  }

  @override
  String get actApplyHunkFromStash => 'Hunk aus Stash anwenden';

  @override
  String get actStashApply => 'Stash anwenden';

  @override
  String get actStashPop => 'Stash pop';

  @override
  String get actStashedChanges => 'Änderungen gestasht';

  @override
  String get actDroppedStash => 'Stash verworfen';

  @override
  String get actRestoreStash => 'Stash wiederherstellen';

  @override
  String get actStashDrop => 'Stash verwerfen';

  @override
  String actMerge(String branch) {
    return 'Merge $branch';
  }

  @override
  String get actMergeLabel => 'Merge';

  @override
  String actMergedStaged(String branch) {
    return '$branch gemergt — gestagt, nicht committet';
  }

  @override
  String actMerged(String branch) {
    return '$branch gemergt';
  }

  @override
  String get actSwitchFinished => 'Der Wechsel war bereits abgeschlossen.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'Wechsel zu $branch nicht möglich';
  }

  @override
  String get actRebase => 'Rebase';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Merge-Commits wurden in einen linearen Verlauf eingeebnet. Rückgängig stellt sie wieder her.',
      one: 'Ein Merge-Commit wurde in einen linearen Verlauf eingeebnet. Rückgängig stellt ihn wieder her.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Fixup-Nachricht bereit';

  @override
  String get actFixupHint =>
      'Stagen und committen Sie die Korrektur; ein Autosquash-Rebase faltet sie ein.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Angehalten bei `$command`. Alles, was er gestartet hat, läuft möglicherweise noch. Fahren Sie ohne ihn fort oder brechen Sie ab.';
  }

  @override
  String get actExecFailed => 'exec-Schritt fehlgeschlagen';

  @override
  String get actRewordRejected => 'Neue Commit-Nachricht wurde abgelehnt';

  @override
  String get actRebaseBreak => 'Rebase an einem Break pausiert';

  @override
  String actExecFailedHint(String command) {
    return '`$command` ist fehlgeschlagen. Beheben Sie den Fehler, committen Sie und setzen Sie dann im Bereich „Änderungen“ fort.';
  }

  @override
  String get actRewordRejectedHint =>
      'git hat sie abgelehnt — meist durch einen Commit-Hook. Ändern Sie die Nachricht selbst per Amend, oder setzen Sie fort, um die alte zu behalten.';

  @override
  String get actBreakHint =>
      'Sehen Sie sich um oder amenden Sie, und setzen Sie dann im Bereich „Änderungen“ fort.';

  @override
  String get actSplitReady => 'Commit bereit zum Aufteilen';

  @override
  String get actSplitHint =>
      'Stagen und committen Sie seine Änderungen in Teilen, und setzen Sie dann im Bereich „Änderungen“ fort.';

  @override
  String get actCommitMessageEmpty => 'Commit-Nachricht ist leer';

  @override
  String get actReword => 'Commit umformulieren';

  @override
  String get actNotOnBranch => 'Commit ist nicht auf dem aktuellen Branch';

  @override
  String get actCannotEditMessage =>
      'Diese Nachricht kann nicht bearbeitet werden';

  @override
  String get actRewordWouldFlatten =>
      'Das Umschreiben würde einen Merge-Commit neu einspielen und den Verlauf darüber einebnen.';

  @override
  String get actCannotSplit => 'Dieser Commit kann nicht aufgeteilt werden';

  @override
  String get actSplitRootCommit =>
      'Der erste Commit des Verlaufs hat keinen Parent, gegen den er aufgeteilt werden kann.';

  @override
  String get actSplitMergeCommit =>
      'Ein Merge-Commit kann nicht aufgeteilt werden.';

  @override
  String get actSplitUnfinished => 'Änderungen übrig';

  @override
  String get actSplitUnfinishedHint =>
      'Committen Sie die verbleibenden Änderungen als weiteren Teil oder verwerfen Sie sie, und setzen Sie dann fort.';

  @override
  String get actRebaseInProgress => 'Ein Rebase ist bereits im Gange';

  @override
  String get actRebaseFinishFirst =>
      'Schließen Sie ihn ab oder brechen Sie ihn ab, bevor Sie einen neuen starten.';

  @override
  String get actAbortRebase => 'Rebase abbrechen';

  @override
  String get actRebaseRestored =>
      'Der Branch ist wieder so wie vor dem Rebase.';

  @override
  String get actRebasePaused => 'Rebase pausiert';

  @override
  String get actRebaseNothingToResolve =>
      'Nichts zu lösen — setzen Sie im Bereich „Änderungen“ fort, oder brechen Sie ab, um zurückzukehren.';

  @override
  String get actConflictsResolved => 'Konflikte gelöst';

  @override
  String get actReviewThenCommit =>
      'Prüfen Sie das gestagte Ergebnis und committen Sie es dann.';

  @override
  String get actReviewThenContinue =>
      'Prüfen Sie das gestagte Ergebnis und setzen Sie dann fort.';

  @override
  String get actContinueRebase => 'Rebase fortsetzen';

  @override
  String actContinueCherryPick(String sha) {
    return 'Cherry-Pick $sha fortsetzen';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Revert $sha fortsetzen';
  }

  @override
  String get actAbort => 'Abbrechen';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Bisect-Lauf';

  @override
  String get actBisectStartStep => 'Bisect: Start';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: $term markieren';
  }

  @override
  String get actBisectResetStep => 'Bisect: zurücksetzen';

  @override
  String get actBisectRunStep => 'Bisect: Lauf';

  @override
  String get actBisectLogStep => 'Bisect: Protokoll';

  @override
  String get actBisectDirty =>
      'Committen oder stashen Sie Ihre Änderungen, bevor Sie einen Bisect starten.';

  @override
  String get actBisectNeedsBad =>
      'Markieren Sie einen schlechten Commit, um einen Bisect zu starten.';

  @override
  String get actBisectRunDirty =>
      'Committen oder stashen Sie Ihre Änderungen, bevor Sie die Suche an einen Befehl übergeben: Er würde Ihre nicht committeten Bearbeitungen testen und das Ergebnis dem Commit zuordnen, den git ausgecheckt hat.';

  @override
  String get actAddWorktree => 'Worktree hinzufügen';

  @override
  String get actRemoveWorktree => 'Worktree entfernen';

  @override
  String get actMoveWorktree => 'Worktree verschieben';

  @override
  String get actLockWorktree => 'Worktree sperren';

  @override
  String get actUnlockWorktree => 'Worktree entsperren';

  @override
  String get actPruneWorktrees => 'Worktrees bereinigen';

  @override
  String get bootClone => 'Klonen';

  @override
  String get bootCreate => 'Erstellen';

  @override
  String get bootUrlDestRequired => 'URL und Ziel sind erforderlich';

  @override
  String get bootBadDepth => 'Die Tiefe muss eine positive Zahl sein';

  @override
  String get bootBadBranch => 'Ungültiger Branch-Name';

  @override
  String get bootBadFolder => 'Ungültiger Ordnername';

  @override
  String get bootOutsideParent =>
      'Das Ziel liegt außerhalb des übergeordneten Verzeichnisses';

  @override
  String bootDestExists(String path) {
    return 'Ziel existiert bereits: $path';
  }

  @override
  String get bootNameFolderRequired => 'Name und Ordner sind erforderlich';

  @override
  String bootFolderExists(String path) {
    return 'Ordner existiert bereits: $path';
  }

  @override
  String get bootInitialCommitFailed => 'Initialer Commit fehlgeschlagen';

  @override
  String get pfSshKeyFileName =>
      'Name der Schlüsseldatei (z. B. id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Schlüssel ohne Passphrase erzeugt';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Ungültiger Schlüsselname: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Ein Schlüssel namens $name existiert bereits';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen fehlgeschlagen: $detail';
  }

  @override
  String get prefsTabRepository => 'Repository';

  @override
  String get rcfgNoRepo =>
      'Öffnen Sie ein Repository, um seine Git-Einstellungen zu sehen.';

  @override
  String get rcfgWriteTo => 'Schreiben in';

  @override
  String get rcfgScopeLocal => 'Dieses Repository';

  @override
  String get rcfgScopeGlobal => 'Global';

  @override
  String get rcfgScopeSystem => 'System';

  @override
  String get rcfgScopeWorktree => 'Worktree';

  @override
  String get rcfgScopeCommand => 'Befehlszeile';

  @override
  String get rcfgScopeOther => 'Sonstige';

  @override
  String get rcfgInherit => 'Erben';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'Wirksam: $value — $scope';
  }

  @override
  String get rcfgNotSet => 'Wirksam: nicht gesetzt — git-Standard';

  @override
  String get rcfgUserName => 'Name';

  @override
  String get rcfgUserEmail => 'E-Mail';

  @override
  String get rcfgPullRebase => 'Pull mit Rebase';

  @override
  String get rcfgAutoSetupRemote => 'Upstream beim ersten Push festlegen';

  @override
  String get rcfgFetchPrune => 'Beim Fetch bereinigen';

  @override
  String get rcfgAutocrlf => 'Zeilenenden';

  @override
  String get rcfgGpgSign => 'Commits signieren';

  @override
  String get rcfgRerere => 'Aufgezeichnete Konfliktlösungen wiederverwenden';

  @override
  String get rcfgSave => 'Speichern';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Commits in Mergelio verwenden das Profil »$label«: $name <$email>. Diese Werte gelten für git außerhalb von Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Die Pull-Strategie von Mergelio ist Rebase, daher pullt Mergelio unabhängig von dieser Einstellung mit --rebase.';

  @override
  String get rcfgPullMergeApp =>
      'Die Pull-Strategie von Mergelio ist Merge, was die Entscheidung git überlässt: Diese Einstellung entscheidet.';

  @override
  String get rcfgPruneNote =>
      'Mergelio bereinigt bei jedem Fetch; dies gilt für git außerhalb von Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio legt den Upstream beim ersten Push eines Branches selbst fest; dies gilt für git außerhalb von Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return '$key konnte nicht geändert werden';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'Git-Konfiguration konnte nicht gelesen werden: $error';
  }

  @override
  String get extOpenInEditor => 'Im Editor öffnen';

  @override
  String get extOpenInDiffTool => 'Im Diff-Tool öffnen';

  @override
  String get extOpenInMergeTool => 'Im Merge-Tool öffnen';

  @override
  String extOpenInMergeToolNamed(String path) {
    return '$path im Merge-Tool öffnen';
  }

  @override
  String get extMergeTool => 'Merge-Tool';

  @override
  String extFileMissing(String path) {
    return '$path ist nicht im Arbeitsverzeichnis';
  }

  @override
  String get extBadCommand => 'Der Editor-Befehl kann nicht gelesen werden';

  @override
  String get extBadCommandHint =>
      'Prüfen Sie die Anführungszeichen unter Einstellungen → Allgemein → Dateien öffnen mit.';

  @override
  String extLaunchFailed(String program) {
    return '$program konnte nicht geöffnet werden';
  }

  @override
  String get extNoDiffTool => 'Kein Diff-Tool festgelegt';

  @override
  String get extNoDiffToolHint =>
      'Legen Sie eines fest mit: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'Kein Merge-Tool festgelegt';

  @override
  String get extNoMergeToolHint =>
      'Legen Sie eines fest mit: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool läuft in einem Terminal';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio kann kein Terminal-Tool anzeigen. Legen Sie ein grafisches in diff.guitool oder merge.guitool fest.';

  @override
  String extToolFailed(String tool) {
    return '$tool hat einen Fehler gemeldet';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path in $tool gelöst';
  }

  @override
  String extStillConflicted(String path) {
    return '$path hat noch Konflikte';
  }

  @override
  String get extStillConflictedHint =>
      'Das Merge-Tool hat keinen Erfolg gemeldet, daher hat git die Datei ungelöst gelassen.';

  @override
  String get prefsOpenFilesWith => 'Dateien öffnen mit';

  @override
  String get extEditorSystem => 'Systemstandard';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Benutzerdefiniert';

  @override
  String get extEditorCommandLabel => 'Editor-Befehl';

  @override
  String get extEditorPlaceholders => 'Ausgefüllt:';

  @override
  String get extOpenIn => 'Öffnen in…';

  @override
  String extTooManyDiffTools(int count) {
    return 'Es sind bereits $count Diff-Tools geöffnet';
  }

  @override
  String get extTooManyDiffToolsHint =>
      'Schließen Sie eines, um ein weiteres zu öffnen.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path wurde auf einer Seite gelöscht';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Ein Merge-Tool kann das nicht klären. Behalten Sie hier eine Seite oder löschen Sie die Datei.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool ist möglicherweise noch geöffnet';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio wartet nicht mehr darauf. Die Datei bleibt im Konflikt, und was das Tool jetzt speichert, wird nicht gestagt.';

  @override
  String get menuAddNote => 'Notiz hinzufügen…';

  @override
  String get menuEditNote => 'Notiz bearbeiten…';

  @override
  String get menuRemoveNote => 'Notiz entfernen';

  @override
  String get cdNote => 'Notiz';

  @override
  String get cdNoteUnreadable => 'Die Notiz konnte nicht gelesen werden';

  @override
  String get cdCopyNote => 'Notiz kopieren';

  @override
  String get noteAddTitle => 'Notiz hinzufügen';

  @override
  String get noteEditTitle => 'Notiz bearbeiten';

  @override
  String get noteHint =>
      'Eine Notiz wird an den Commit angehängt, ohne ihn zu ändern. Leer speichern, um sie zu entfernen. Notizen bleiben auf diesem Rechner, bis Sie sie über das Menü eines Remotes pushen.';

  @override
  String get sbPushNotes => 'Notizen pushen';

  @override
  String get sbFetchNotes => 'Notizen fetchen';

  @override
  String actSetNote(String sha) {
    return 'Notiz zu $sha speichern';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Notiz zu $sha entfernen';
  }

  @override
  String actPushNotes(String remote) {
    return 'Notizen nach $remote pushen';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Notizen von $remote fetchen';
  }

  @override
  String actFetchPr(int number) {
    return 'Pull-Request #$number fetchen';
  }

  @override
  String actFetchMr(int number) {
    return 'Merge-Request !$number fetchen';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin hat ihn nicht. Er wurde möglicherweise gelöscht, oder origin ist nicht das Repository, in dem er eröffnet wurde.';

  @override
  String get actPrMovedWhileOpening =>
      'Der Request hat sich beim Öffnen geändert. Versuchen Sie es erneut.';

  @override
  String get actPrTargetUnusable =>
      'Der Request zielt auf einen Branch-Namen, den git nicht fetchen kann.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin hat keinen Branch $branch, auf den der Request zielt.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch ist bereits aktuell';
  }

  @override
  String get actNoNotesToPush => 'Keine Notizen zum Pushen';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote hat keine Notizen';
  }

  @override
  String get mdViewSource => 'Quelltext';

  @override
  String get mdViewRendered => 'Vorschau';

  @override
  String get mdRemoteImageBlocked => 'Externe Bilder werden nicht geladen';

  @override
  String get mdSideAbsent => 'Die Datei existiert auf dieser Seite nicht';

  @override
  String get mdCouldNotOpenLink =>
      'Der Link konnte nicht im Browser geöffnet werden';

  @override
  String ntfOpFinished(String op) {
    return '$op abgeschlossen';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op fehlgeschlagen: $error';
  }

  @override
  String get ntfCloneFinished => 'Klonen abgeschlossen';

  @override
  String ntfCloneFailed(String error) {
    return 'Klonen fehlgeschlagen: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref eröffnet: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref eröffnet: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref gemergt';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref gemergt';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref geschlossen';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref geschlossen';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref nicht mehr offen';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref nicht mehr offen';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI auf $branch erfolgreich';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI auf $branch fehlgeschlagen';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI auf $branch erfolgreich ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI auf $branch fehlgeschlagen ($ref)';
  }

  @override
  String ntfBatch(String summary) {
    return '$summary';
  }

  @override
  String ntfBatchOpened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PRs eröffnet',
      one: '$n PR eröffnet',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MRs eröffnet',
      one: '$n MR eröffnet',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PRs geschlossen',
      one: '$n PR geschlossen',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MRs geschlossen',
      one: '$n MR geschlossen',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI bei $n Commits fehlgeschlagen',
      one: 'CI bei $n Commit fehlgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI bei $n Commits erfolgreich',
      one: 'CI bei $n Commit erfolgreich',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Mitteilungen';

  @override
  String get ntfMaster => 'Desktop-Mitteilungen';

  @override
  String get ntfEventLongOps => 'Abschluss lang laufender Vorgänge';

  @override
  String get ntfEventCi => 'CI-Ergebnisse';

  @override
  String get ntfEventPullRequests => 'Änderungen an Pull-Requests';

  @override
  String get ntfLongOpThreshold => 'Benachrichtigen bei Vorgängen länger als';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n s';
  }

  @override
  String get ntfForgeHelp =>
      'CI- und Pull-Request-Mitteilungen umfassen alle offenen Pull-Requests im Repository sowie den aktuellen Branch. Sie fragen GitHub/GitLab im Hintergrund ab, während Mergelio nicht im Fokus ist, und nur für geöffnete Repositorys, in denen sie aktiviert sind.';

  @override
  String get ntfRepoSection => 'Mitteilungen für dieses Repository';

  @override
  String get ntfRepoMasterOff =>
      'Desktop-Mitteilungen sind in den globalen Einstellungen deaktiviert, daher wird nichts angezeigt, bis sie aktiviert werden.';

  @override
  String ntfUseGlobal(String state) {
    return 'Global verwenden ($state)';
  }

  @override
  String get ntfOn => 'Ein';

  @override
  String get ntfOff => 'Aus';

  @override
  String get ntfNoForge =>
      'Kein Forge-Konto für dieses Repository — CI- und Pull-Request-Mitteilungen sind nicht möglich.';

  @override
  String get prefsTabNetwork => 'Netzwerk';

  @override
  String get proxyTitle => 'Proxy für Pull-Requests und Update-Suche';

  @override
  String get proxyModeAuto => 'Wie git';

  @override
  String get proxyModeManual => 'Manuell';

  @override
  String get proxyModeOff => 'Kein Proxy';

  @override
  String get proxyUrlLabel => 'Proxy-URL';

  @override
  String get proxyStatusDirect => 'Aktuell: direkte Verbindung';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Aktuell: direkte Verbindung, festgelegt durch $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Aktuell: über $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Aktuell: über $address, aus $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting nennt einen SOCKS- oder https://-Proxy, den die eigenen Anfragen von Mergelio nicht nutzen können, daher gehen sie direkt.';
  }

  @override
  String get proxyAutoNote =>
      'Verwendet http.proxy aus der globalen oder System-Konfiguration von git, dann die Umgebungsvariablen HTTPS_PROXY, http_proxy und ALL_PROXY, wobei in NO_PROXY aufgeführte Hosts ausgenommen werden. Ein in der Konfiguration eines Repositorys festgelegter Proxy gilt nur für git-Befehle in diesem Repository.';

  @override
  String get proxyGuiEnvNote =>
      'Apps, die aus dem Finder oder Dock geöffnet werden, sehen keine Variablen, die in einem Shell-Profil exportiert sind. Legen Sie http.proxy von git fest, um jeden Start abzudecken.';

  @override
  String get proxyGitNote =>
      'Die eigenen Befehle von Git — fetch, pull, push, clone — folgen immer der Konfiguration von git.';

  @override
  String get proxyManualNote =>
      'Jede Anfrage läuft über diesen Proxy, auch für in NO_PROXY aufgeführte Hosts.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'Benutzername und Passwort in $setting können nicht gesendet werden: Mergelio benötigt beides, ohne \';\' in einem davon und ohne \':\' im Benutzernamen. Ein Proxy, der sie verlangt, wird diese Anfragen ablehnen.';
  }

  @override
  String get proxyForGit => 'Diese Einstellung auch für git-Befehle verwenden';

  @override
  String get proxyForGitNote =>
      'Fetch, Pull, Push und Clone über https verwenden diese Einstellung statt der eigenen Proxy-Konfiguration von git. Ein Proxy, den git für eine bestimmte URL konfiguriert hat, hat weiterhin Vorrang, und ssh-Remotes sind nicht betroffen.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version unterstützt diese Einstellung nicht; git 2.31 oder neuer ist erforderlich, daher behalten git-Befehle ihre eigene Proxy-Konfiguration.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'verbinden sich',
      one: 'verbindet sich',
    );
    return 'In $repo $_temp0 $remotes über ssh, was diese Einstellung nicht abdeckt: git sendet ssh-Verkehr direkt an den Server.';
  }

  @override
  String get convTitle => 'UNTERHALTUNG';

  @override
  String convTitleCount(int count) {
    return 'UNTERHALTUNG ($count)';
  }

  @override
  String get convCommentsTitle => 'KOMMENTARE';

  @override
  String convCommentsTitleCount(int count) {
    return 'KOMMENTARE ($count)';
  }

  @override
  String get convEmpty => 'Noch keine Kommentare.';

  @override
  String get convApproved => 'Genehmigt';

  @override
  String get convChangesRequested => 'Änderungen angefordert';

  @override
  String get convCommented => 'Kommentiert';

  @override
  String get convDismissed => 'Verworfen';

  @override
  String convApprovedBy(String names) {
    return 'Genehmigt: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Änderungen angefordert: $names';
  }

  @override
  String get convOutdated => 'Veraltet';

  @override
  String get convResolved => 'Gelöst';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Diskussion bis $dateString angezeigt. Den Rest im Browser öffnen.';
  }

  @override
  String get convTruncatedUndated =>
      'Nur ein Teil der Diskussion wird angezeigt. Den Rest im Browser öffnen.';

  @override
  String get convRefresh => 'Unterhaltung aktualisieren';

  @override
  String get fwComposerHint => 'Kommentar schreiben';

  @override
  String get fwComment => 'Kommentieren';

  @override
  String get fwApprove => 'Genehmigen';

  @override
  String get fwRequestChanges => 'Änderungen anfordern';

  @override
  String get fwReply => 'Antworten';

  @override
  String get fwReplyHint => 'Antwort schreiben';

  @override
  String get fwSend => 'Senden';

  @override
  String get fwPosted => 'Kommentar veröffentlicht';

  @override
  String get fwReplied => 'Antwort veröffentlicht';

  @override
  String get fwApprovedDone => 'Genehmigt';

  @override
  String get fwChangesRequestedDone => 'Änderungen angefordert';

  @override
  String fwFailed(String forge) {
    return 'Veröffentlichen auf $forge fehlgeschlagen';
  }

  @override
  String get fwBlockedOff =>
      'Aktionen auf der Forge sind deaktiviert. Aktivieren Sie sie unter Einstellungen → Zugangsdaten, um hier zu kommentieren und zu reviewen.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Fügen Sie unter Einstellungen → Zugangsdaten ein $forge-Token hinzu, um hier zu kommentieren und zu reviewen.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Dieses Token kann nur lesen. Kommentieren und Reviewen erfordern den Scope „$scope“.';
  }

  @override
  String get fwBlockedNoForge =>
      'Dieses Repository liegt nicht auf einer Forge, auf die Mergelio schreiben kann.';

  @override
  String get fwCheckingAccess => 'Berechtigungen dieses Tokens werden geprüft…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge hat abgelehnt: Dieses Token oder Konto darf das hier nicht.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge hat abgelehnt: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge hat die Änderung abgelehnt.';
  }

  @override
  String get pfForgeWrites => 'Aktionen auf der Forge erlauben';

  @override
  String get pfForgeWritesBody =>
      'Erlaubt Mergelio, mit Ihrem Token Pull- und Merge-Requests zu erstellen, zu kommentieren, zu beantworten, Reviews abzugeben, sie zu mergen, zu schließen oder wieder zu öffnen, fehlgeschlagene CI erneut auszuführen sowie Issues zu erstellen, zu kommentieren, zu schließen, wieder zu öffnen und mit Labels zu versehen — jeweils nur, wenn Sie darauf klicken. Aus: Mergelio liest nur von Forges.';

  @override
  String get fwMaybeSent =>
      'Keine rechtzeitige Antwort — möglicherweise wurde trotzdem veröffentlicht. Prüfen Sie die Unterhaltung, bevor Sie erneut senden.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'Der Kommentar wurde nicht veröffentlicht: $reason';
  }

  @override
  String get fwMerge => 'Mergen…';

  @override
  String fwMergeTitle(String label, String target) {
    return '$label in $target mergen?';
  }

  @override
  String get fwMergeMethodMerge => 'Merge-Commit erstellen';

  @override
  String get fwMergeMethodSquash => 'Squash und Merge';

  @override
  String get fwMergeMethodRebase => 'Rebase und Merge';

  @override
  String get fwMergeConfirm => 'Mergen';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge führt den Merge auf seiner Seite aus — Mergelio committet lokal nichts. Führen Sie danach einen Fetch aus, um ihn hier zu sehen. Dies kann in Mergelio nicht rückgängig gemacht werden.';
  }

  @override
  String get fwMergedDone => 'Gemergt';

  @override
  String get fwMergeHeadMoved =>
      'Seit dem Öffnen dieses Reviews wurden neue Commits gepusht. Öffnen Sie das Review erneut, um das zu mergen, was Sie gesehen haben.';

  @override
  String get fwMergeNoMethod =>
      'Dieses Repository erlaubt keine Merge-Methode, die Mergelio verwenden kann.';

  @override
  String get fwClose => 'Schließen';

  @override
  String get fwReopen => 'Wieder öffnen';

  @override
  String get fwClosedDone => 'Geschlossen';

  @override
  String get fwReopenedDone => 'Wieder geöffnet';

  @override
  String get fwRerun => 'Fehlgeschlagene erneut ausführen';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fehlgeschlagene Läufe werden erneut ausgeführt',
      one: '1 fehlgeschlagener Lauf wird erneut ausgeführt',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Hier gibt es keinen fehlgeschlagenen Lauf, den $forge erneut ausführen kann';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count konnten nicht erneut ausgeführt werden',
      one: '1 konnte nicht erneut ausgeführt werden',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge zeigt jetzt einen anderen Diff für diesen Request. Öffnen Sie das Review erneut, um den aktuellen Stand zu kommentieren.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Zeile $line kommentieren';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Zeilen $start–$end kommentieren';
  }

  @override
  String get rcCommentThisLine => 'Diese Zeile kommentieren';

  @override
  String get rcCommentHint => 'Diese Zeilen kommentieren';

  @override
  String get rcAddToReview => 'Zum Review hinzufügen';

  @override
  String get rcSave => 'Speichern';

  @override
  String get rcEdit => 'Bearbeiten';

  @override
  String get rcDelete => 'Löschen';

  @override
  String get rcPending => 'Ausstehend';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kommentare ausstehend',
      one: '1 Kommentar ausstehend',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Review abschicken…';

  @override
  String get rcDiscard => 'Verwerfen';

  @override
  String get rcDiscardTitle => 'Ausstehende Kommentare verwerfen?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Die $count Kommentare, die Sie geschrieben haben, gehen verloren.',
      one: 'Der Kommentar, den Sie geschrieben haben, geht verloren.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Auf einer anderen Version dieses Requests geschrieben, daher können sie nicht mehr gesendet werden. Kopieren Sie, was Sie brauchen, und verwerfen Sie sie dann.';

  @override
  String rcSubmitTitle(String label) {
    return 'Review von $label';
  }

  @override
  String get rcSummaryHint => 'Zusammenfassung (optional)';

  @override
  String get rcSummaryNeeded =>
      'Das Anfordern von Änderungen erfordert eine Zusammenfassung.';

  @override
  String get rcSubmit => 'Abschicken';

  @override
  String get rcSubmitted => 'Review abgeschickt';

  @override
  String get rcDropTitle =>
      'Den Kommentar verwerfen, den Sie gerade schreiben?';

  @override
  String get rcDropBody => 'Was Sie darin geschrieben haben, geht verloren.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'Sie haben unveröffentlichte Kommentarentwürfe zu diesem Request auf $forge. Veröffentlichen oder löschen Sie sie zuerst dort — das Abschicken dieses Reviews würde sie ebenfalls veröffentlichen.';
  }

  @override
  String get rcSubmitDropTitle =>
      'Ohne den Kommentar abschicken, den Sie gerade schreiben?';

  @override
  String get rcSubmitDropBody =>
      'Er ist noch nicht Teil des Reviews und geht verloren. Fügen Sie ihn zuerst hinzu oder speichern Sie ihn, um ihn mit den anderen zu senden.';

  @override
  String get rcSubmitDropConfirm => 'Ohne ihn abschicken';

  @override
  String rcWhyTwoDot(String mode) {
    return 'Zeilenkommentare werden in der Ansicht „$mode“ geschrieben — derjenigen, die den eigenen Diff des Requests zeigt.';
  }

  @override
  String get cprTitlePr => 'Pull-Request erstellen';

  @override
  String get cprTitleMr => 'Merge-Request erstellen';

  @override
  String get cprTitleLabel => 'Titel';

  @override
  String get cprDescriptionLabel => 'Beschreibung';

  @override
  String get cprTargetHint => 'Ziel-Branch';

  @override
  String get cprDraft => 'Als Entwurf erstellen';

  @override
  String cprPublishNote(String branch) {
    return '$branch ist noch nicht auf origin. Der Branch wird zuerst dorthin gepusht und so eingerichtet, dass er ihn verfolgt.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zuerst $count neue Commits pushen',
      one: 'Zuerst 1 neuen Commit pushen',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Erstellen';

  @override
  String get cprPushAndCreate => 'Pushen und erstellen';

  @override
  String get cprOpenInBrowser => 'Im Browser öffnen';

  @override
  String cprCreatedPr(int number) {
    return 'Pull-Request #$number erstellt';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Merge-Request !$number erstellt';
  }

  @override
  String get cprOpenReview => 'Review';

  @override
  String get cprMaybeCreatedPr =>
      'Keine rechtzeitige Antwort — er wurde möglicherweise trotzdem erstellt. Prüfen Sie die Pull-Requests, bevor Sie ihn erneut erstellen.';

  @override
  String get cprMaybeCreatedMr =>
      'Keine rechtzeitige Antwort — er wurde möglicherweise trotzdem erstellt. Prüfen Sie die Merge-Requests, bevor Sie ihn erneut erstellen.';

  @override
  String actPushBranch(String branch) {
    return '$branch pushen';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'origin hat $count Commits von $branch noch nicht — die Request-Seite zeigt nur, was origin hat',
      one:
          'origin hat 1 Commit von $branch noch nicht — die Request-Seite zeigt nur, was origin hat',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Pushen';

  @override
  String cprAccessUnknown(String forge) {
    return 'Die Berechtigungen des $forge-Tokens konnten nicht geprüft werden, daher wurde stattdessen die Request-Seite geöffnet';
  }

  @override
  String get cprOpenedInBrowser => 'Im Browser geöffnet';

  @override
  String get cprHintOffPr =>
      'Um Pull-Requests in Mergelio zu erstellen, aktivieren Sie „Aktionen auf der Forge erlauben“ unter Einstellungen → Zugangsdaten.';

  @override
  String get cprHintOffMr =>
      'Um Merge-Requests in Mergelio zu erstellen, aktivieren Sie „Aktionen auf der Forge erlauben“ unter Einstellungen → Zugangsdaten.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Um Pull-Requests in Mergelio zu erstellen, fügen Sie unter Einstellungen → Zugangsdaten ein $forge-Token hinzu.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Um Merge-Requests in Mergelio zu erstellen, fügen Sie unter Einstellungen → Zugangsdaten ein $forge-Token hinzu.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Dieses Token kann nur lesen. Das Erstellen von Pull-Requests in Mergelio erfordert den Scope „$scope“.';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Dieses Token kann nur lesen. Das Erstellen von Merge-Requests in Mergelio erfordert den Scope „$scope“.';
  }

  @override
  String get ixClose => 'Issue schließen';

  @override
  String get ixReopen => 'Issue wieder öffnen';

  @override
  String get ixClosedDone => 'Issue geschlossen';

  @override
  String get ixReopenedDone => 'Issue wieder geöffnet';

  @override
  String get ixLabels => 'Labels…';

  @override
  String ixLabelsTitle(int number) {
    return 'Labels an #$number';
  }

  @override
  String get ixLabelsNone =>
      'Dieses Repository hat noch keine Labels. Labels werden auf der Forge erstellt.';

  @override
  String get ixLabelsSave => 'Speichern';

  @override
  String get ixLabelsDone => 'Labels aktualisiert';

  @override
  String get ixNew => 'Neues Issue';

  @override
  String ixCreated(int number) {
    return 'Issue #$number erstellt';
  }

  @override
  String get ixOpenIssue => 'Öffnen';

  @override
  String get ixMaybeCreated =>
      'Keine rechtzeitige Antwort — es wurde möglicherweise trotzdem erstellt. Prüfen Sie die Issues, bevor Sie es erneut erstellen.';

  @override
  String ixAccessUnknown(String forge) {
    return 'Die Berechtigungen des $forge-Tokens konnten nicht geprüft werden, daher wurde stattdessen die Seite für ein neues Issue geöffnet';
  }

  @override
  String get ixHintOff =>
      'Um Issues in Mergelio zu erstellen, aktivieren Sie „Aktionen auf der Forge erlauben“ unter Einstellungen → Zugangsdaten.';

  @override
  String ixHintNoToken(String forge) {
    return 'Um Issues in Mergelio zu erstellen, fügen Sie unter Einstellungen → Zugangsdaten ein $forge-Token hinzu.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Dieses Token kann nur lesen. Das Erstellen von Issues in Mergelio erfordert den Scope „$scope“.';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'Die Seite für ein neues Issue konnte nicht im Browser geöffnet werden';

  @override
  String get prefsTabAi => 'KI';

  @override
  String get aiOllamaTitle => 'Lokale Modelle (Ollama)';

  @override
  String get aiOllamaEnable => 'Lokale Ollama-Modelle verwenden';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio kommuniziert nur mit dem Ollama-Server unter der unten angegebenen Adresse. Solange dies deaktiviert ist, wird nichts kontaktiert.';

  @override
  String get aiOllamaAddress => 'Serveradresse';

  @override
  String get aiOllamaAddressInvalid =>
      'Geben Sie eine http://- oder https://-Adresse ohne Benutzername oder Passwort ein, etwa http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Wird geprüft…';

  @override
  String aiOllamaConnected(String version) {
    return 'Verbunden — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama läuft nicht unter $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'Unter dieser Adresse hat etwas geantwortet, aber es ist nicht Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'Der Server hat mit HTTP $code geantwortet. Wenn Ollama hinter einem Proxy läuft, prüfen Sie, ob dieser Anfragen durchlässt.';
  }

  @override
  String get aiOllamaRefresh => 'Erneut prüfen';

  @override
  String get aiOllamaModel => 'Modell';

  @override
  String get aiOllamaNoModels =>
      'Noch keine Modelle heruntergeladen. Führen Sie „ollama pull <model>“ in einem Terminal aus und prüfen Sie dann erneut.';

  @override
  String get aiOllamaModelsFailed =>
      'Die heruntergeladenen Modelle konnten nicht aufgelistet werden';

  @override
  String get aiOllamaModelNone => 'Modell auswählen';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model ist auf diesem Server nicht mehr heruntergeladen';
  }

  @override
  String get aiGenButton => 'Nachricht mit KI schreiben';

  @override
  String get aiGenTitle => 'Commit-Nachricht wird geschrieben';

  @override
  String aiGenWorking(String model) {
    return '$model schreibt die Nachricht…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Ihre Änderungen werden dafür an $host gesendet.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'Es wurde keine Nachricht geschrieben: $reason';
  }

  @override
  String get aiGenNothing => 'die Antwort des Modells enthielt keine Nachricht';

  @override
  String get aiGenOwnTitle => 'Nachricht selbst schreiben';

  @override
  String get aiGenOwnHint =>
      'Dies ist die Nachricht, die git durch Zusammenfügen der gesquashten Commits erstellt hat. Ändern Sie sie oder behalten Sie sie unverändert.';

  @override
  String get aiGenKeep => 'Nachricht von git behalten';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Gesquashter Commit $index von $count: $subject';
  }

  @override
  String get rbAiSquash => 'Nachrichten gesquashter Commits mit KI schreiben';

  @override
  String rbAiSquashHint(String model) {
    return 'Nach Abschluss des Rebase schreibt $model eine neue Nachricht für jeden per Squash entstandenen Commit. Sie können abbrechen und Ihre eigene schreiben.';
  }

  @override
  String get aiMergeButton => 'Merge mit KI vorschlagen';

  @override
  String get aiMergeAll => 'Alle mit KI vorschlagen';

  @override
  String get aiMergeTitle => 'Konflikt wird gemergt';

  @override
  String aiMergeWorking(String model) {
    return '$model mergt den Konflikt…';
  }

  @override
  String get aiMergeSuggestion =>
      'KI-Vorschlag — prüfen Sie ihn und verwenden oder ändern Sie ihn dann. Nichts ist gelöst, bis Sie das tun.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Konflikt $index von $count in $path';
  }

  @override
  String get mergeLineByLine =>
      'Jede Zeile wurde nur auf einer Seite geändert, daher wird dies Zeile für Zeile ausgehend von der Basis gemergt. Prüfen Sie es und verwenden Sie es dann.';

  @override
  String get aiMergeReplaceTitle => 'Ihre Bearbeitung ersetzen?';

  @override
  String get aiMergeReplaceBody =>
      'Das Ergebnis für diesen Konflikt enthält Ihre Änderungen. Ein neuer Vorschlag ersetzt sie.';

  @override
  String get aiMergeReplace => 'Ersetzen';

  @override
  String get insTitle => 'Repository-Statistik';

  @override
  String get insPaletteOpen => 'Repository-Statistik…';

  @override
  String get insPeriodAll => 'Gesamte Historie';

  @override
  String get insPeriodYear => 'Letzte 12 Monate';

  @override
  String get insPeriodQuarter => 'Letzte 90 Tage';

  @override
  String get insPeriodMonth => 'Letzte 30 Tage';

  @override
  String get insStatCommits => 'Commits';

  @override
  String get insStatContributors => 'Mitwirkende';

  @override
  String get insStatLines => 'Geänderte Zeilen';

  @override
  String get insStatFiles => 'Geänderte Dateien';

  @override
  String get insActivity => 'Commit-Aktivität';

  @override
  String get insPerWeek => 'pro Woche';

  @override
  String get insPerMonth => 'pro Monat';

  @override
  String get insPerYear => 'pro Jahr';

  @override
  String get insLoadFailed => 'Die Historie konnte nicht gelesen werden.';

  @override
  String get insRetry => 'Erneut versuchen';

  @override
  String insWeekOf(String date) {
    return 'Woche ab $date';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits',
      one: '$count Commit',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'Mitwirkende';

  @override
  String get insFiles => 'Am häufigsten geänderte Dateien';

  @override
  String insShowAll(int count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String get insShowFewer => 'Weniger anzeigen';

  @override
  String get insOnlyAuthor => 'Nur die Arbeit dieser Person anzeigen';

  @override
  String get insShowEveryone => 'Alle anzeigen';

  @override
  String get insEmpty => 'Keine Commits in diesem Zeitraum.';

  @override
  String get insFootnote =>
      'Merge-Commits werden nicht gezählt. Datum ist, wann eine Änderung geschrieben wurde (Autordatum). Namen folgen der .mailmap des Repositorys.';

  @override
  String insTruncated(String count) {
    return 'Nur die letzten $count Commits werden gezählt.';
  }
}
