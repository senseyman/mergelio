// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get delete => 'Usuń';

  @override
  String get close => 'Zamknij';

  @override
  String get apply => 'Zastosuj';

  @override
  String get import => 'Importuj';

  @override
  String get export => 'Eksportuj';

  @override
  String get tooltipTerminal => 'Terminal (⌘`)';

  @override
  String get tooltipSearch => 'Szukaj (⌘F)';

  @override
  String get tooltipPalette => 'Paleta poleceń (⌘K)';

  @override
  String get tooltipPreferences => 'Preferencje (⌘,)';

  @override
  String get tooltipProfiles => 'Profile';

  @override
  String get tooltipProjectFiles => 'Pliki projektu';

  @override
  String get tooltipHistory => 'Historia';

  @override
  String get opFetch => 'Pobierz';

  @override
  String get opPull => 'Ściągnij';

  @override
  String get opPullRebase => 'Ściągnij (rebase)';

  @override
  String get opPush => 'Wypchnij';

  @override
  String get opPushOrigin => 'Wypchnij do origin';

  @override
  String get opForcePush => 'Wymuś wypchnięcie (with lease)';

  @override
  String get opPushOptions => 'Wypchnij…';

  @override
  String get welcomeOpen => 'Otwórz';

  @override
  String get welcomeRecents => 'Ostatnie repozytoria';

  @override
  String get welcomeNoRecents => 'Brak ostatnich repozytoriów';

  @override
  String get prefsTitle => 'Preferencje';

  @override
  String get prefsTabGeneral => 'Ogólne';

  @override
  String get prefsTabAppearance => 'Wygląd';

  @override
  String get prefsTabShortcuts => 'Skróty';

  @override
  String get prefsTabCredentials => 'Poświadczenia';

  @override
  String get prefsAutoFetch => 'Automatyczne pobieranie';

  @override
  String get prefsFetchNotesWithFetch =>
      'Pobieraj notatki przy każdym pobraniu';

  @override
  String get prefsAutoFetchInterval => 'Interwał automatycznego pobierania';

  @override
  String get prefsConfirmDestructive => 'Potwierdzaj nieodwracalne operacje';

  @override
  String get prefsRestoreTabs => 'Przywracaj karty przy uruchomieniu';

  @override
  String get prefsZoom => 'Powiększenie';

  @override
  String get prefsGroupStyle => 'Przełącznik grup';

  @override
  String get prefsPullStrategy => 'Strategia ściągania';

  @override
  String get prefsPullAutostash => 'Autostash przy ściąganiu';

  @override
  String get prefsDateFormat => 'Format daty';

  @override
  String get prefsGraphColumns => 'Kolumny grafu';

  @override
  String get prefsCompactRows => 'Kompaktowe wiersze';

  @override
  String get prefsLanguage => 'Język';

  @override
  String get prefsTheme => 'Motyw';

  @override
  String get prefsAccent => 'Akcent';

  @override
  String get prefsBranchColours => 'Kolory gałęzi';

  @override
  String get prefsResetColours => 'Resetuj kolory';

  @override
  String get prefsSavedThemes => 'Zapisane motywy';

  @override
  String get prefsSaveCurrent => 'Zapisz bieżący…';

  @override
  String get strategyMerge => 'scalanie';

  @override
  String get strategyRebase => 'rebase';

  @override
  String get dateMedium => 'średni';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'krótki';

  @override
  String get prefsClockFormat => 'Zegar';

  @override
  String get clock24 => '24-godzinny';

  @override
  String get clock12 => '12-godzinny';

  @override
  String get themeDark => 'ciemny';

  @override
  String get themeLight => 'jasny';

  @override
  String get themeSystem => 'systemowy';

  @override
  String get languageSystem => 'Systemowy';

  @override
  String get graphHistory => 'HISTORIA';

  @override
  String get graphLoadingOlder => 'Wczytywanie starszych commitów…';

  @override
  String get graphCompact => 'Kompaktowy';

  @override
  String get filterHideMerges => 'Ukryj scalenia';

  @override
  String get filterHideTags => 'Ukryj tagi';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'W różnicach…';

  @override
  String get searchContentHelp => 'Commity, które dodały lub usunęły ten tekst';

  @override
  String get searchContentRegexHelp =>
      'Commity z dodanym lub usuniętym wierszem pasującym do tego wyrażenia regularnego';

  @override
  String get searchRunning => 'Wyszukiwanie…';

  @override
  String get searchNoMatches => 'Brak wyników';

  @override
  String get searchAuthorHelp =>
      'Nazwa lub e-mail, wyszukiwane w całej historii';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze do $count wyników w starszej historii — wczytaj więcej',
      many: 'Jeszcze do $count wyników w starszej historii — wczytaj więcej',
      few: 'Jeszcze do $count wyników w starszej historii — wczytaj więcej',
      one: 'Jeszcze do $count wyniku w starszej historii — wczytaj więcej',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Data';

  @override
  String get filterDateHelp => 'Filtruj według daty utworzenia commita';

  @override
  String get filterDateAny => 'Dowolny czas';

  @override
  String get filterDateWeek => 'Ostatnie 7 dni';

  @override
  String get filterDateMonth => 'Ostatnie 30 dni';

  @override
  String get filterDateYear => 'Ostatnie 12 miesięcy';

  @override
  String get filterDateCustom => 'Własny zakres…';

  @override
  String filterDateSince(String date) {
    return 'Od $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'Do $date';
  }

  @override
  String get menuCheckout => 'Przełącz na ten commit';

  @override
  String get menuCreateBranch => 'Utwórz tu gałąź';

  @override
  String get menuCreateTag => 'Utwórz tu tag';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'Odwróć';

  @override
  String get menuRebaseHere => 'Rebase do tego miejsca…';

  @override
  String get menuCreateFixup => 'Przygotuj fixup dla tego commita';

  @override
  String get menuResetMixed => 'Resetuj tutaj (--mixed)';

  @override
  String get menuResetHard => 'Resetuj tutaj (--hard)';

  @override
  String get menuEditMessage => 'Edytuj komunikat…';

  @override
  String get menuSplitCommit => 'Podziel commit…';

  @override
  String get menuCopySummary => 'Kopiuj podsumowanie';

  @override
  String get menuCopyDescription => 'Kopiuj opis';

  @override
  String get menuCopyMessage => 'Kopiuj komunikat';

  @override
  String get menuCopySha => 'Kopiuj SHA';

  @override
  String get menuMarkCompare => 'Zaznacz do porównania';

  @override
  String get menuClearCompareMark => 'Usuń znacznik porównania';

  @override
  String menuCompareWith(String ref) {
    return 'Porównaj z $ref';
  }

  @override
  String get rewordTitle => 'Edytuj komunikat commita';

  @override
  String get commitMessageUnreadable =>
      'Nie udało się odczytać komunikatu tego commita';

  @override
  String get rewordPushedTitle => 'Przepisać wypchnięty commit?';

  @override
  String rewordPushedBody(String branches) {
    return 'Ten commit jest już na $branches. Zmiana jego komunikatu przepisuje historię, więc gałąź będzie wymagała wymuszonego wypchnięcia, a każdy, kto ją ściągnął, będzie musiał wykonać reset.';
  }

  @override
  String get rewordPushedConfirm => 'Przepisz mimo to';

  @override
  String splitPushedBody(String branches) {
    return 'Ten commit jest już na $branches. Podzielenie go przepisuje historię, więc gałąź będzie wymagała wymuszonego wypchnięcia, a każdy, kto ją ściągnął, będzie musiał wykonać reset.';
  }

  @override
  String get mergeResolveConflicts => 'Rozwiąż konflikty';

  @override
  String get mergeRebase => 'Rebase';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Odwróć $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Scal $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Scal $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return 'Rozwiązano $resolved / $total';
  }

  @override
  String get mergeNextUnresolved => 'Następny nierozwiązany';

  @override
  String get mergeAbort => 'Przerwij';

  @override
  String get mergeResolve => 'Rozwiąż';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Commit $sha autorstwa $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'Zmiany w drzewie roboczym';

  @override
  String get a11yCommitGraph => 'Graf historii commitów';

  @override
  String get shellAddRepository => 'Dodaj repozytorium';

  @override
  String get shellOpenRepoMenu => 'Otwórz…';

  @override
  String get shellCloneRepoMenu => 'Klonuj…';

  @override
  String get shellCreateRepoMenu => 'Utwórz…';

  @override
  String get shellOpenRecentMenu => 'Otwórz ostatnie';

  @override
  String get shellRepoGroup => 'Grupa repozytoriów';

  @override
  String get shellAllGroups => 'Wszystkie';

  @override
  String get shellNewGroup => 'Nowa grupa';

  @override
  String get shellNewGroupMenu => 'Nowa grupa…';

  @override
  String get shellGroupName => 'Nazwa grupy';

  @override
  String get shellRenameGroup => 'Zmień nazwę grupy';

  @override
  String get shellRenameMenu => 'Zmień nazwę…';

  @override
  String get shellRenameGroupMenu => 'Zmień nazwę grupy…';

  @override
  String get shellDeleteGroupTitle => 'Usunąć grupę?';

  @override
  String get shellDeleteGroupMenu => 'Usuń grupę…';

  @override
  String shellDeleteGroupBody(String name) {
    return 'Grupa „$name” zostanie usunięta z przełącznika. Należące do niej repozytoria pozostaną otwarte, bez grupy.';
  }

  @override
  String get shellCloseTab => 'Zamknij kartę';

  @override
  String get shellCloseOthers => 'Zamknij pozostałe';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Usuń z $name';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Przenieś do $name';
  }

  @override
  String get tabWorktree => 'Worktree';

  @override
  String tabWorktreeOf(String parent) {
    return 'Worktree repozytorium $parent';
  }

  @override
  String get wtAdd => 'Dodaj worktree';

  @override
  String get wtLocation => 'Lokalizacja';

  @override
  String get wtBrowse => 'Przeglądaj…';

  @override
  String get wtNewBranch => 'Nowa gałąź';

  @override
  String get wtFrom => 'z';

  @override
  String get wtExistingBranch => 'Istniejąca gałąź';

  @override
  String get wtDetachedAt => 'Odłączony na';

  @override
  String wtHeldBy(String name) {
    return '— w $name';
  }

  @override
  String get wtBranchExists => 'Ta gałąź już istnieje';

  @override
  String get wtDirNotEmpty => 'Ten katalog nie jest pusty';

  @override
  String get wtSubmodulesNote =>
      'Submoduły nie są pobierane w nowym worktree; zainicjuj je tam samodzielnie.';

  @override
  String get wtOpenInNewTab => 'Otwórz w nowej karcie';

  @override
  String get wtRemoveTitle => 'Usunąć worktree?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Przełączona gałąź: $branch';
  }

  @override
  String get wtDirDeleted => 'Katalog zostanie usunięty.';

  @override
  String get wtRemove => 'Usuń';

  @override
  String get wtHasChangesTitle => 'Worktree zawiera zmiany';

  @override
  String get wtForcingDiscards => 'Wymuszenie odrzuci te zmiany.';

  @override
  String get wtForceRemove => 'Wymuś usunięcie';

  @override
  String get wtMoveTitle => 'Przenieś worktree';

  @override
  String get wtAlreadyThere => 'Worktree już się tam znajduje';

  @override
  String wtNewLocationFor(String name) {
    return 'Nowa lokalizacja dla $name';
  }

  @override
  String get wtMove => 'Przenieś';

  @override
  String get wtAlreadyCheckedOut => 'Już przełączona';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return 'Gałąź $branch jest przełączona w worktree w lokalizacji';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Przełączenie mimo to umieści gałąź w dwóch miejscach naraz; commity utworzone w jednym nie trafią do drugiego.';

  @override
  String get wtCheckoutAnyway => 'Przełącz mimo to';

  @override
  String get wtOpenWorktree => 'Otwórz worktree';

  @override
  String get wtPruneTitle => 'Przytnij nieaktualne worktree';

  @override
  String get wtNothingToPrune => 'Nie ma nic do przycięcia.';

  @override
  String get wtEntriesWillBeRemoved => 'Te wpisy zostaną usunięte:';

  @override
  String get wtPrune => 'Przytnij';

  @override
  String get sbRepository => 'Repozytorium';

  @override
  String get sbCollapse => 'Zwiń';

  @override
  String get sbCouldNotRead => 'Nie można odczytać repozytorium';

  @override
  String get sbRetry => 'Ponów';

  @override
  String get sbBranches => 'Gałęzie';

  @override
  String get sbNoBranches => 'Brak gałęzi';

  @override
  String get sbRemotes => 'Zdalne';

  @override
  String get sbNoRemotes => 'Brak repozytoriów zdalnych';

  @override
  String get sbTags => 'Tagi';

  @override
  String get sbNoTags => 'Brak tagów';

  @override
  String get sbStashes => 'Stashe';

  @override
  String get sbNoStashes => 'Brak stashy';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'Brak wpisów reflogu';

  @override
  String get sbCopySha => 'Kopiuj SHA';

  @override
  String get sbReflogFailed => 'Nie można odczytać reflogu';

  @override
  String sbReflogTruncated(int count) {
    return 'Wyświetlane są pierwsze wpisy ($count)';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return 'Przełączyć na $sha?';
  }

  @override
  String get sbReflogDetachBody =>
      'HEAD zostanie odłączony na tym commicie. Żadna gałąź się nie przesunie, więc w każdej chwili można wrócić do poprzedniej gałęzi.';

  @override
  String get sbReflogDetach => 'Przełącz';

  @override
  String get sbReflogFilter => 'Filtruj wpisy';

  @override
  String get sbReflogNoMatches => 'Brak pasujących wpisów';

  @override
  String get sbBranchFilter => 'Filtruj gałęzie';

  @override
  String get sbBranchNoMatches => 'Brak pasujących gałęzi';

  @override
  String get sbClearFilter => 'Wyczyść filtr';

  @override
  String get grfHide => 'Ukryj w grafie';

  @override
  String get grfShow => 'Pokaż w grafie';

  @override
  String get grfSolo => 'Pokaż tylko w grafie';

  @override
  String get grfUnsolo => 'Pokaż wszystkie';

  @override
  String get grfHiddenMark => 'Ukryta w grafie';

  @override
  String get grfSoloMark => 'Wyłącznie w grafie';

  @override
  String grfBarSolo(String names) {
    return 'Graf pokazuje tylko $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gałęzi ukrytych w grafie',
      many: '$count gałęzi ukrytych w grafie',
      few: '$count gałęzie ukryte w grafie',
      one: '$count gałąź ukryta w grafie',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Pokaż wszystko';

  @override
  String get sbSubmodules => 'Submoduły';

  @override
  String get sbNoSubmodules => 'Brak submodułów';

  @override
  String get sbAddRemoteRow => 'Dodaj zdalne…';

  @override
  String get sbAddRemoteTitle => 'Dodaj repozytorium zdalne';

  @override
  String get sbAdd => 'Dodaj';

  @override
  String get sbAddSubmoduleRow => 'Dodaj submoduł…';

  @override
  String get sbPop => 'Zdejmij';

  @override
  String get sbInit => 'Inicjuj';

  @override
  String get sbUpdate => 'Aktualizuj';

  @override
  String get sbUpdateToRemote => 'Aktualizuj do zdalnego';

  @override
  String get sbSync => 'Synchronizuj';

  @override
  String get sbDeinit => 'Deinicjuj';

  @override
  String get sbReset => 'Resetuj';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return 'Zresetować $branch do $upstream?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count niewypchniętych commitów na $branch zostanie usuniętych. Można to cofnąć.',
      many:
          '$count niewypchniętych commitów na $branch zostanie usuniętych. Można to cofnąć.',
      few:
          '$count niewypchnięte commity na $branch zostaną usunięte. Można to cofnąć.',
      one:
          '$count niewypchnięty commit na $branch zostanie usunięty. Można to cofnąć.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return 'Gałąź $branch zostanie przesunięta do $upstream. Można to cofnąć.';
  }

  @override
  String get sbCheckout => 'Przełącz';

  @override
  String get sbMergeIntoCurrent => 'Scal z bieżącą';

  @override
  String get sbRebaseOntoCurrent => 'Rebase na bieżącą';

  @override
  String get sbCompareWithCurrent => 'Porównaj z bieżącą';

  @override
  String get sbSetUpstreamItem => 'Ustaw upstream…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Ustaw upstream dla $branch';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'np. origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Resetuj do zdalnej…';

  @override
  String get sbRenameItem => 'Zmień nazwę…';

  @override
  String get sbRenameBranchTitle => 'Zmień nazwę gałęzi';

  @override
  String get sbDeleteBranch => 'Usuń gałąź';

  @override
  String sbDeleteBranchTitle(String branch) {
    return 'Usunąć $branch?';
  }

  @override
  String get sbDeleteBranchBody =>
      'Referencja gałęzi zostanie usunięta. Można to cofnąć.';

  @override
  String get sbDeleteBranchAndRemote => 'Usuń gałąź i zdalną…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return 'Usunąć $branch i $upstream?';
  }

  @override
  String get sbDeleteBothBody =>
      'Gałąź zostanie usunięta tutaj i w repozytorium zdalnym. Cofnąć można tylko usunięcie lokalne.';

  @override
  String get sbDeleteBoth => 'Usuń obie';

  @override
  String sbCheckedOutIn(String name) {
    return 'Przełączona w $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return 'Scal «$source» z «$target»';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Rebase «$source» na «$target»';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Fast-forward «$target» do «$source»';
  }

  @override
  String bdMoveHere(String source, String target) {
    return 'Przesuń «$source» do «$target»';
  }

  @override
  String bdResetSoft(String source, String target) {
    return 'Resetuj «$source» do «$target» (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return 'Resetuj «$source» do «$target» (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return 'Resetuj «$source» do «$target» (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Cherry-pick «$target» na «$source»';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Przełącza na «$target» i scala do niej «$source».';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Przełącza na «$source» i odtwarza jej commity na «$target».';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Przesuwa «$target» do przodu do «$source». Nie powstaje nowy commit.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Ustawia «$source» na «$target» bez przełączania. Commity, które miała tylko «$source», mogą stać się nieosiągalne; cofnięcie przywraca stan poprzedni.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Przesuwa «$source» do «$target». Zmiany z pozostawionych commitów pozostają przygotowane.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Przesuwa «$source» do «$target». Zmiany z pozostawionych commitów pozostają w drzewie roboczym jako nieprzygotowane.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Przesuwa «$source» do «$target» i odrzuca pozostawione commity. Niezatwierdzona praca jest najpierw zapisywana w stashu.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Przełącza na «$source» i nakłada na nią commit «$target».';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Kliknij, aby pokazać jej wierzchołek · kliknij dwukrotnie, aby przełączyć na $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Kliknij, aby pokazać jej wierzchołek · kliknij dwukrotnie, aby przełączyć na $name';
  }

  @override
  String get sbHasLocalBranch => 'Ma gałąź lokalną';

  @override
  String sbSwitchTo(String branch) {
    return 'Przełącz na $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return 'Przełącz na $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return 'Scal $name z bieżącą';
  }

  @override
  String sbResetToThis(String branch) {
    return 'Resetuj $branch do tego miejsca';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'Gałąź zostanie usunięta w $remote. Lokalna gałąź o tej samej nazwie pozostanie. Tej operacji nie można cofnąć.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return 'Usuń $name…';
  }

  @override
  String sbFetchRemote(String remote) {
    return 'Pobierz $remote';
  }

  @override
  String get sbPrune => 'Przytnij';

  @override
  String get sbCopyUrl => 'Kopiuj URL';

  @override
  String get sbEditRemoteTitle => 'Edytuj repozytorium zdalne';

  @override
  String get sbEditRemoteItem => 'Edytuj zdalne…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'Usunąć repozytorium zdalne $remote?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Razem z nim znikną jego gałęzie śledzące. Cofnięcie przywraca repozytorium zdalne; pobierz, aby odzyskać gałęzie.';

  @override
  String get sbRemove => 'Usuń';

  @override
  String get sbRemoveRemoteItem => 'Usuń zdalne…';

  @override
  String get sbPushTag => 'Wypchnij tag';

  @override
  String get sbDeleteRemoteTag => 'Usuń tag w zdalnym…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return 'Usunąć tag $tag w $remote?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'Tag zostanie usunięty z repozytorium zdalnego. Tag lokalny zostanie zachowany. Tej operacji nie można cofnąć.';

  @override
  String get sbCopyName => 'Kopiuj nazwę';

  @override
  String sbCopyNamed(String name) {
    return 'Kopiuj «$name»';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'Usunąć tag $tag?';
  }

  @override
  String get sbDeleteTagBody =>
      'Tag zostanie usunięty lokalnie. Można to cofnąć.';

  @override
  String get sbDeleteTag => 'Usuń tag';

  @override
  String get sbRenameTagTitle => 'Zmień nazwę tagu';

  @override
  String get sbCheckoutDetached => 'Przełącz (odłączony HEAD)';

  @override
  String get sbCreateBranchFromTag => 'Utwórz gałąź z tagu…';

  @override
  String sbDropStashTitle(String ref) {
    return 'Usunąć $ref?';
  }

  @override
  String get sbDropStashBody =>
      'Stash zostanie usunięty. Powiadomienie z przyciskiem Cofnij pozwoli go przywrócić.';

  @override
  String get sbDrop => 'Usuń';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'Submoduł w $path zostanie deinicjowany i usunięty z .gitmodules. Tej operacji nie można cofnąć.';
  }

  @override
  String get discard => 'Odrzuć';

  @override
  String get create => 'Utwórz';

  @override
  String get edit => 'Edytuj';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get commonUnsavedChanges => 'Niezapisane zmiany';

  @override
  String get commonFileChangedOnDisk => 'Plik zmienił się na dysku';

  @override
  String get commonOverwrite => 'Zastąp';

  @override
  String get diffDiscardEditsTitle => 'Odrzucić edycje?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'To, co tu wpisano, nie zostało zapisane w $path.';
  }

  @override
  String get diffSelectAll => 'Zaznacz wszystko';

  @override
  String diffDiscardFileTitle(String path) {
    return 'Odrzucić $path?';
  }

  @override
  String get diffDiscardFileBody =>
      'Spowoduje to usunięcie nieśledzonego pliku. Można to cofnąć.';

  @override
  String get filesEditor => 'Edytor';

  @override
  String filesClosePath(String path) {
    return 'Zamknij $path';
  }

  @override
  String get filesName => 'Nazwa';

  @override
  String get filesRenameTitle => 'Zmień nazwę';

  @override
  String get filesNewName => 'Nowa nazwa';

  @override
  String filesDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return 'Odrzucić zmiany w $name?';
  }

  @override
  String get filesRefresh => 'Odśwież';

  @override
  String get filesCollapse => 'Zwiń';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuń też $count nieśledzonych plików',
      many: 'Usuń też $count nieśledzonych plików',
      few: 'Usuń też $count nieśledzone pliki',
      one: 'Usuń też $count nieśledzony plik',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'Odrzucić fragment?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odrzucić $count wierszy?',
      many: 'Odrzucić $count wierszy?',
      few: 'Odrzucić $count wiersze?',
      one: 'Odrzucić $count wiersz?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Spowoduje to usunięcie zaznaczonych zmian z drzewa roboczego. Można to cofnąć.';

  @override
  String get bbOpenRepoFirst => 'Najpierw otwórz repozytorium';

  @override
  String get bbOperationRunning => 'Trwa już inna operacja';

  @override
  String get bbNoRemote => 'Nie skonfigurowano repozytorium zdalnego';

  @override
  String bbUndoLabelled(String label) {
    return 'Cofnij: $label (⌘Z)';
  }

  @override
  String get bbUndo => 'Cofnij (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return 'Ponów: $label (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Ponów (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Pobierz z origin';

  @override
  String get bbFetchAllRemotes => 'Pobierz ze wszystkich zdalnych';

  @override
  String get bbPullAllRemotes => 'Ściągnij (wszystkie zdalne)';

  @override
  String get bbPullFfOnly => 'Ściągnij (tylko fast-forward)';

  @override
  String get bbPullMerge => 'Ściągnij (scalanie)';

  @override
  String get bbForcePushTitle => 'Wymusić wypchnięcie?';

  @override
  String get bbForcePushBody =>
      'Spowoduje to nadpisanie zdalnej gałęzi lokalną historią (z użyciem --force-with-lease, które nadal odmówi, jeśli zdalna gałąź nieoczekiwanie się przesunęła).';

  @override
  String get bbForcePush => 'Wymuś wypchnięcie';

  @override
  String get bbBranch => 'Gałąź';

  @override
  String get bbMerge => 'Scal';

  @override
  String get bbStash => 'Schowaj';

  @override
  String get sbarNoProfile => 'Brak profilu';

  @override
  String get sbarNoRepository => 'Brak repozytorium';

  @override
  String get sbarDark => 'Ciemny';

  @override
  String get sbarLight => 'Jasny';

  @override
  String sbarCancelBusy(String label) {
    return 'Anuluj: $label';
  }

  @override
  String get tbComingLater => 'Dostępne w późniejszym etapie';

  @override
  String get tbTerminal => 'Terminal';

  @override
  String get tbGlobalSearch => 'Wyszukiwanie globalne';

  @override
  String get tbCommandPalette => 'Paleta poleceń';

  @override
  String get railExpand => 'Rozwiń';

  @override
  String gaCheckoutBranch(String name) {
    return 'Przełącz: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'Przejdź do: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'przed chwilą';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes min temu';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours godz. temu';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days dn. temu';
  }

  @override
  String get rmcNotFetched => 'To repozytorium nie zostało jeszcze pobrane.';

  @override
  String rmcLastFetched(String age) {
    return 'Ostatnie pobranie: $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return 'Scalić z $remote?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source to gałąź śledząca zdalną. Jest aktualna tylko na moment ostatniego pobrania z $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Scal bez zmian';

  @override
  String get rmcFetchAndMerge => 'Pobierz i scal';

  @override
  String get ropCreateBranchTitle => 'Utwórz gałąź';

  @override
  String get ropCurrentBranch => 'bieżąca gałąź';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'Scal z $branch';
  }

  @override
  String get ropCreateTagTitle => 'Utwórz tag';

  @override
  String get ropTagName => 'Nazwa tagu';

  @override
  String get ropType => 'Typ';

  @override
  String get ropTagMessage => 'Komunikat tagu';

  @override
  String get ropTagLightweight => 'lekki';

  @override
  String get ropTagAnnotated => 'z adnotacją';

  @override
  String get ropTagSign => 'Podpisz tag';

  @override
  String get ropTagSigningKey => 'Klucz podpisu';

  @override
  String get ropTagDefaultKey => 'Klucz domyślny';

  @override
  String get ropPushTitle => 'Wypchnij';

  @override
  String get ropPushRemote => 'Repozytorium zdalne';

  @override
  String get ropPushTags => 'Wypchnij też wszystkie tagi';

  @override
  String get ropPushNotes => 'Wypchnij też notatki';

  @override
  String get ropPushForce => 'Wymuś (with lease)';

  @override
  String get ropPushNoRemotes =>
      'To repozytorium nie ma repozytoriów zdalnych. Dodaj jedno przed wypchnięciem.';

  @override
  String get ropStashChangesTitle => 'Schowaj zmiany';

  @override
  String get ropBranchName => 'Nazwa gałęzi';

  @override
  String get ropStartFrom => 'Zacznij od';

  @override
  String get ropCheckoutAfterCreating => 'Przełącz po utworzeniu';

  @override
  String get ropNoOtherBranches => 'Brak innych gałęzi do scalenia.';

  @override
  String get ropBranchToMerge => 'Gałąź do scalenia';

  @override
  String get ropMerge => 'Scal';

  @override
  String get ropSquash => 'Squash (przygotuj, nie zatwierdzaj)';

  @override
  String get ropNoCommit => 'Przygotuj scalenie, nie zatwierdzaj';

  @override
  String get ropFavorLabel => 'Jeśli obie strony zmieniły te same wiersze';

  @override
  String get ropFavorAsk => 'Pytaj';

  @override
  String get ropFavorOurs => 'Nasze';

  @override
  String get ropFavorTheirs => 'Ich';

  @override
  String get ropMessageOptional => 'Komunikat (opcjonalnie)';

  @override
  String get ropOnlyStaged => 'Tylko przygotowane zmiany';

  @override
  String get ropStash => 'Schowaj';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Odwróć scalenie $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-pick scalenia $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Scalenie połączyło dwie linie historii, więc git musi wiedzieć, którą z nich zachować. Zmiany wprowadzone z drugiego rodzica zostaną wycofane.';

  @override
  String get ropMainlineCherryPickBody =>
      'Scalenie nie ma jednego zestawu zmian do odtworzenia, więc git potrzebuje rodzica, z którym je porówna. Zmiany wprowadzone z drugiego rodzica zostaną nałożone.';

  @override
  String ropMainlineParent(int n) {
    return 'Rodzic $n';
  }

  @override
  String get ropMainlineParentFirst => 'gałąź, do której scalono';

  @override
  String get ropMainlineParentOther => 'scalona gałąź';

  @override
  String get shellPrevOpUnfinished =>
      'Poprzednia operacja mogła się nie zakończyć';

  @override
  String get wtpChanges => 'ZMIANY';

  @override
  String get wtpDiscardAll => 'Odrzuć wszystkie zmiany';

  @override
  String get repoRefresh => 'Odśwież';

  @override
  String get repoRefreshTooltip => 'Odśwież (⌘R)';

  @override
  String get wtpUnstaged => 'NIEPRZYGOTOWANE';

  @override
  String get wtpStageAll => 'Przygotuj wszystko';

  @override
  String get wtpStaged => 'PRZYGOTOWANE';

  @override
  String get wtpUnstageAll => 'Wycofaj wszystko';

  @override
  String wtpAbortTitle(String name) {
    return 'Przerwać $name?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'Przygotowane rozwiązanie zostanie odrzucone, a repozytorium wróci do stanu sprzed rozpoczęcia operacji $name.';
  }

  @override
  String get wtpAbort => 'Przerwij';

  @override
  String wtpOpPausedBody(String name) {
    return 'Operacja $name jest wstrzymana. Przejrzyj przygotowane pliki, a następnie ją kontynuuj.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Scalanie jest otwarte. Przejrzyj przygotowane pliki, a następnie je zatwierdź.';

  @override
  String get wtpBreakPausedBody =>
      'Rebase jest wstrzymany na punkcie przerwania. Rozejrzyj się, w razie potrzeby zatwierdź lub popraw commit, a następnie kontynuuj.';

  @override
  String get wtpRewordRejectedBody =>
      'Rebase jest wstrzymany: nowy komunikat commita został odrzucony, zwykle przez hook commita. Popraw komunikat samodzielnie lub kontynuuj, aby zachować stary.';

  @override
  String get wtpSplitPausedBody =>
      'Rebase jest wstrzymany na commicie do edycji. Przy dzieleniu jego zmiany wracają do drzewa roboczego jako nieprzygotowane: przygotuj je i zatwierdź w dowolnej liczbie części, a następnie kontynuuj.';

  @override
  String wtpExecFailedBody(String command) {
    return 'Krok exec `$command` zakończył się niepowodzeniem. Napraw problem i zatwierdź poprawkę, a następnie kontynuuj — polecenie nie zostanie uruchomione ponownie.';
  }

  @override
  String get wtpShowOutput => 'Pokaż wynik';

  @override
  String get wtpHideOutput => 'Ukryj wynik';

  @override
  String wtpContinueOp(String name) {
    return 'Kontynuuj $name';
  }

  @override
  String get wtpTreeClean => 'Drzewo robocze czyste';

  @override
  String get wtpNothingToCommit => 'Brak zmian do zatwierdzenia';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Historia pliku';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'Przywróć tę wersję';

  @override
  String get rfvRestoreParentVersion => 'Przywróć wersję sprzed tego commita';

  @override
  String get wtpDiscardChanges => 'Odrzuć zmiany';

  @override
  String get wtpFinishOpFirst => 'Najpierw zakończ operację';

  @override
  String get wtpFinishOpBody =>
      'Kontynuuj lub przerwij ją powyżej; zatwierdzenie tutaj porzuciłoby resztę sekwencji.';

  @override
  String get wtpMessageEmpty => 'Komunikat commita jest pusty';

  @override
  String get wtpNothingStaged => 'Brak przygotowanych zmian do zatwierdzenia';

  @override
  String get wtpCommitted => 'Zatwierdzono';

  @override
  String get wtpCommitFailed => 'Zatwierdzanie nie powiodło się';

  @override
  String get wtpSummary => 'Podsumowanie';

  @override
  String get wtpDescription => 'Opis';

  @override
  String get wtpCoauthorsHint => 'Współautorzy: Imię <email>, Imię2 <email2>';

  @override
  String get wtpAmend => 'Popraw';

  @override
  String get wtpSign => 'Podpisz';

  @override
  String get wtpTrailers => 'Trailery';

  @override
  String get wtpSignoff => 'Sign-off';

  @override
  String get wtpSignoffTip =>
      'Dodaj trailer Signed-off-by dla tożsamości zatwierdzającego';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Opcje edytora komunikatu';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Limit tematu: $limit';
  }

  @override
  String get wtpEditTemplate => 'Szablon komunikatu…';

  @override
  String wtpWrapDescription(int width) {
    return 'Zawijaj opis do $width kolumn';
  }

  @override
  String get wtpRecentMessages => 'Ostatnie komunikaty';

  @override
  String get wtpNoRecent => 'Brak ostatnich komunikatów';

  @override
  String get wtpScopeHint => 'zakres';

  @override
  String get wtpTypeNone => 'bez typu';

  @override
  String get wtpBreaking => 'Breaking';

  @override
  String get wtpBreakingTip =>
      'Oznacza temat znakiem ! jako zmianę niekompatybilną (breaking change)';

  @override
  String get wtpTemplateUntouched => 'Najpierw edytuj szablon';

  @override
  String get wtpTemplateUntouchedBody =>
      'Komunikat jest nadal identyczny z szablonem.';

  @override
  String get wtpTemplateTitle => 'Szablon komunikatu';

  @override
  String wtpTemplateBody(String char) {
    return 'Rozpoczyna każdy nowy komunikat commita w tym repozytorium. Wiersze zaczynające się od $char są wskazówkami i nie trafiają do commita. Pozostaw puste, aby użyć commit.template gita lub pliku .gitmessage w katalogu głównym repozytorium.';
  }

  @override
  String get wtpTemplateClear => 'Wyczyść';

  @override
  String get wtpCommit => 'Zatwierdź';

  @override
  String get wtpDiscardAllTitle => 'Odrzucić wszystkie zmiany?';

  @override
  String get wtpDiscardAllBody =>
      'Spowoduje to przywrócenie każdego śledzonego pliku do stanu z commita z odrzuceniem zmian przygotowanych i nieprzygotowanych. Można to cofnąć.';

  @override
  String wtpDiscardFileTitle(String path) {
    return 'Odrzucić zmiany w $path?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Spowoduje to przywrócenie pliku do stanu z commita z odrzuceniem zmian przygotowanych i nieprzygotowanych. Można to cofnąć.';

  @override
  String get wtsWorktrees => 'Worktree';

  @override
  String get wtsNoWorktrees => 'Brak worktree';

  @override
  String get wtsPruneMenu => 'Przytnij nieaktualne worktree…';

  @override
  String wtsLockTitle(String name) {
    return 'Zablokuj $name';
  }

  @override
  String get wtsReasonOptional => 'Powód (opcjonalnie)';

  @override
  String get wtsLock => 'Zablokuj';

  @override
  String get wtsLocked => 'Zablokowane';

  @override
  String get wtsPrunable => 'Do przycięcia';

  @override
  String get wtsOpenInTab => 'Otwórz w karcie';

  @override
  String get wtsRevealInFinder => 'Pokaż w Finderze';

  @override
  String get wtsMoveMenu => 'Przenieś…';

  @override
  String get wtsUnlock => 'Odblokuj';

  @override
  String get wtsLockMenu => 'Zablokuj…';

  @override
  String get wtsRemoveMenu => 'Usuń…';

  @override
  String get cdCommit => 'COMMIT';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Autor';

  @override
  String get cdDate => 'Data';

  @override
  String get cdTagger => 'Autor tagu';

  @override
  String get cdTagUnreadable => 'Nie można odczytać tego tagu';

  @override
  String get cdParent => 'Rodzic';

  @override
  String get cdCoauthored => 'Współautorzy';

  @override
  String get cdChangedFiles => 'ZMIENIONE PLIKI';

  @override
  String get cdCouldNotRead => 'Nie można odczytać zmian';

  @override
  String get cdNoChanges => 'Brak zmian';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'PORÓWNANIE';

  @override
  String get cmpSwap => 'Zamień strony';

  @override
  String get cmpNoDifferences => 'Brak różnic';

  @override
  String get cmpCouldNotRead => 'Nie można odczytać porównania';

  @override
  String get asdTitle => 'Dodaj submoduł';

  @override
  String get asdRepoUrl => 'URL repozytorium';

  @override
  String get asdPath => 'Ścieżka';

  @override
  String get asdPathHint => 'folder w tym repozytorium';

  @override
  String get asdBranchOptional => 'Gałąź (opcjonalnie)';

  @override
  String get asdBranchHint => 'śledź gałąź';

  @override
  String get rdName => 'Nazwa';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return 'Zresetować $branch do $target?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'Spowoduje to przesunięcie lokalnej gałęzi $branch do $target z odrzuceniem wszystkich commitów, których nie ma w repozytorium zdalnym. Niezatwierdzone zmiany zostaną schowane w stashu (można to cofnąć).';
  }

  @override
  String get bsResetAndSwitch => 'Resetuj i przełącz';

  @override
  String get wvChanges => 'Zmiany';

  @override
  String get wvChangesSub => 'Drzewo robocze · przygotowanie · commit';

  @override
  String get rdlgCloneTitle => 'Klonuj repozytorium';

  @override
  String get rdlgCreateTitle => 'Utwórz repozytorium';

  @override
  String get rdlgFolderName => 'Nazwa folderu';

  @override
  String get rdlgFolderHint => 'na podstawie URL';

  @override
  String get rdlgDestFolder => 'Folder docelowy';

  @override
  String get rdlgCloning => 'Klonowanie…';

  @override
  String get rdlgClone => 'Klonuj';

  @override
  String get rdlgRepoName => 'Nazwa repozytorium';

  @override
  String get rdlgParentFolder => 'Folder nadrzędny';

  @override
  String get rdlgDefaultBranch => 'Gałąź domyślna';

  @override
  String get rdlgInitReadme => 'Zainicjuj z README.md';

  @override
  String get rdlgAddGitignore => 'Dodaj pusty .gitignore';

  @override
  String get rdlgCreating => 'Tworzenie…';

  @override
  String get rdlgChooseFolder => 'Wybierz folder…';

  @override
  String get rdlgBrowse => 'Przeglądaj';

  @override
  String get welTitle => 'Witamy w Mergelio';

  @override
  String get welSubtitle => 'Darmowy wizualny klient Git. Zacznij:';

  @override
  String get welCloneSub => 'Z adresu URL (HTTPS/SSH) do folderu';

  @override
  String get welCreateSub => 'Nowe lokalne repozytorium z README/.gitignore';

  @override
  String get welOpenTitle => 'Otwórz repozytorium';

  @override
  String get welOpenSub => 'Wybierz istniejący folder z .git';

  @override
  String get welUnpin => 'Odepnij';

  @override
  String get welPin => 'Przypnij';

  @override
  String get welRemoveRecent => 'Usuń z ostatnich';

  @override
  String get welNotARepo => 'To nie jest repozytorium git';

  @override
  String get welGitUnavailable => 'Nie można uruchomić Git';

  @override
  String get gvSearchCommits => 'Szukaj commitów…';

  @override
  String get gvAuthorFilter => 'Autor…';

  @override
  String get gvPrevMatch => 'Poprzedni (⇧N)';

  @override
  String get gvNextMatch => 'Następny (N)';

  @override
  String get gvCloseSearch => 'Zamknij (Esc)';

  @override
  String get gvColumns => 'Kolumny';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Niezatwierdzone zmiany · $count plików',
      many: 'Niezatwierdzone zmiany · $count plików',
      few: 'Niezatwierdzone zmiany · $count pliki',
      one: 'Niezatwierdzone zmiany · $count plik',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => 'Nie można wykonać rebase na ten commit';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'Commity powyżej $sha zawierają scalenie, które rebase by spłaszczył.';
  }

  @override
  String get gvNothingToRebaseTitle => 'Nie ma nic do rebase';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha jest już częścią tej gałęzi, a plan niczego nie zmienia.';
  }

  @override
  String gvResetTitle(String sha) {
    return 'Zresetować do $sha?';
  }

  @override
  String get gvResetBody =>
      'Przesuwa bieżącą gałąź do tego commita i odrzuca wszystkie niezatwierdzone zmiany. Tego nie można cofnąć na dysku.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return 'Zresetować do $sha?';
  }

  @override
  String get gvResetMixedBody =>
      'Przesuwa bieżącą gałąź do tego commita i zachowuje zmiany jako nieprzygotowane edycje w drzewie roboczym. Można to cofnąć.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Gałąź';

  @override
  String get cpTypeCommand => 'Wpisz polecenie…';

  @override
  String get termClose => 'Zamknij terminal (⌘`)';

  @override
  String get fiHistory => 'Historia';

  @override
  String get fiCouldNotLoad => 'Nie można wczytać historii';

  @override
  String get fiCouldNotBlame => 'Nie można wykonać blame dla tego pliku';

  @override
  String get forgePullRequests => 'Pull requesty';

  @override
  String get forgeNoPullRequests => 'Brak otwartych pull requestów';

  @override
  String get forgeMergeRequests => 'Merge requesty';

  @override
  String get forgeNoMergeRequests => 'Brak otwartych merge requestów';

  @override
  String get forgeIssues => 'Zgłoszenia';

  @override
  String get forgeNoIssues => 'Brak otwartych zgłoszeń';

  @override
  String get forgeRefresh => 'Odśwież';

  @override
  String get forgeCouldNotOpenPr =>
      'Nie można otworzyć pull requesta w przeglądarce';

  @override
  String get forgeCouldNotOpenMr =>
      'Nie można otworzyć merge requesta w przeglądarce';

  @override
  String get forgeCouldNotOpenIssue =>
      'Nie można otworzyć zgłoszenia w przeglądarce';

  @override
  String get forgeOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Przełącz lokalnie jako $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return 'Aktualizuj $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return 'Zastąpić $branch?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Gałąź $branch ma $count commitów, których request już nie zawiera — wykonano wymuszone wypchnięcie lub rebase albo commity utworzono tutaj. Zastąpienie przesunie $branch do wierzchołka requesta. Cofnięcie przywróci poprzedni stan.',
      many:
          'Gałąź $branch ma $count commitów, których request już nie zawiera — wykonano wymuszone wypchnięcie lub rebase albo commity utworzono tutaj. Zastąpienie przesunie $branch do wierzchołka requesta. Cofnięcie przywróci poprzedni stan.',
      few:
          'Gałąź $branch ma $count commity, których request już nie zawiera — wykonano wymuszone wypchnięcie lub rebase albo commity utworzono tutaj. Zastąpienie przesunie $branch do wierzchołka requesta. Cofnięcie przywróci poprzedni stan.',
      one:
          'Gałąź $branch ma $count commit, którego request już nie zawiera — wykonano wymuszone wypchnięcie lub rebase albo commit utworzono tutaj. Zastąpienie przesunie $branch do wierzchołka requesta. Cofnięcie przywróci poprzedni stan.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Zastąp';

  @override
  String get forgeCreatePr => 'Utwórz pull request…';

  @override
  String get forgeCreateMr => 'Utwórz merge request…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'Nie można otworzyć strony nowego pull requesta w przeglądarce';

  @override
  String get forgeCouldNotOpenNewMr =>
      'Nie można otworzyć strony nowego merge requesta w przeglądarce';

  @override
  String forgePushBeforePr(String branch) {
    return 'Najpierw wypchnij $branch do origin, a potem utwórz pull request.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Najpierw wypchnij $branch do origin, a potem utwórz merge request.';
  }

  @override
  String get forgeConnectHint =>
      'Bez tokena: brak automatycznego odświeżania, 60 żądań na godzinę. Połącz w Preferencje → Poświadczenia.';

  @override
  String get forgeConnectHintGitlab =>
      'Bez tokena: brak automatycznego odświeżania i niższy, współdzielony limit żądań. Połącz w Preferencje → Poświadczenia.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Bez tokena: brak automatycznego odświeżania i tylko to, na co serwer pozwala anonimowym użytkownikom. Połącz w Preferencje → Poświadczenia.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge odrzucił zapisany token. Połącz ponownie w Preferencjach.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return 'Osiągnięto limit żądań $forge. Zostanie zresetowany o $time.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return 'Osiągnięto limit żądań $forge. Spróbuj ponownie za chwilę.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'To repozytorium nie jest widoczne dla bieżącego tokena $forge.';
  }

  @override
  String forgeErrOffline(String forge) {
    return 'Nie można połączyć się z $forge.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge odpowiedział błędem ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge wysłał odpowiedź, której ta wersja nie potrafi odczytać.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return 'Konto $forge';
  }

  @override
  String get forgeAccountConnected => 'Połączono';

  @override
  String get forgeAccountNotConnected => 'Nie połączono';

  @override
  String get forgeTokenLabel => 'Osobisty token dostępu';

  @override
  String get forgeConnect => 'Połącz';

  @override
  String get forgeDisconnect => 'Rozłącz';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge odrzucił ten token.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Połączono z $forge.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge zaakceptował token, ale nic w tym systemie go nie zachowało. Skonfiguruj git credential helper i spróbuj ponownie.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return 'Usunięto token $forge.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'Nie można usunąć tokena $forge. Może on nadal być przechowywany przez credential helper gita.';
  }

  @override
  String get forgeRateBenefit =>
      'Bez tokena GitHub pozwala na 60 żądań na godzinę, z tokenem — na 5000. Otwarcie repozytorium kosztuje około 23: jedno żądanie na każdą listę, dwa na sprawdzenia każdego pull requesta i jedno na samo repozytorium.';

  @override
  String get forgeRateBenefitGitlab =>
      'Bez tokena żądania do GitLab dzielą niski limit ze wszystkimi innymi anonimowymi użytkownikami. Połączenie podnosi limit do limitu Twojego konta.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return 'Pozostało $remaining z $limit żądań w tej godzinie.';
  }

  @override
  String get forgeRefreshInterval =>
      'Interwał odświeżania pull i merge requestów';

  @override
  String get forgeAccountsHeading => 'Konta forge';

  @override
  String get forgeAddAccount => 'Dodaj konto…';

  @override
  String get forgeNoAccounts =>
      'Brak kont. Token podnosi limit żądań forge i włącza automatyczne odświeżanie. Samodzielnie hostowany serwer GitHub Enterprise lub GitLab trzeba dodać tutaj, zanim jego repozytoria zostaną rozpoznane.';

  @override
  String get forgeAddAccountTitle => 'Dodaj konto forge';

  @override
  String forgeTokenForTitle(String server) {
    return 'Token dla $server';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'GitLab hostowany samodzielnie';

  @override
  String get forgeServerUrlLabel => 'URL serwera';

  @override
  String get forgeUrlInvalid =>
      'Wpisz adres serwera, np. https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'Obsługiwany jest tylko https: przez http token byłby przesyłany bez szyfrowania.';

  @override
  String get forgeUrlHasPath =>
      'Serwer pod ścieżką podrzędną nie jest jeszcze obsługiwany. Wpisz tylko hosta i port, jeśli go ma.';

  @override
  String get forgeUrlIsCloud => 'To jest usługa publiczna. Wybierz ją powyżej.';

  @override
  String get forgeConnectAccount => 'Połącz…';

  @override
  String get forgeReplaceToken => 'Zastąp token…';

  @override
  String get forgeRemoveServer => 'Usuń';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'Nie można usunąć tokena zapisanego dla $server, więc niczego nie zmieniono. Spróbuj ponownie lub najpierw usuń $server.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return 'Usunąć $server mimo to?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio nie może usunąć swojego tokena dla $server z credential helpera gita. Jeśli usuniesz teraz serwer, token może tam pozostać i trzeba będzie go usunąć narzędziem samego helpera.';
  }

  @override
  String get forgeRemoveAnyway => 'Usuń mimo to';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return 'Usunięto $server. Jego token może nadal znajdować się w credential helperze.';
  }

  @override
  String forgeServerRemoved(String server) {
    return 'Usunięto $server.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · wiersz $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · wiersze $range';
  }

  @override
  String get lhLineHistory => 'Historia wierszy';

  @override
  String get lhCouldNotLoad => 'Nie można wczytać historii wierszy';

  @override
  String get lhNoChanges => 'Żaden commit nie zmienił tych wierszy';

  @override
  String get ftvFlatList => 'Pokaż jako płaską listę';

  @override
  String get ftvGroupByFolder => 'Grupuj według folderów';

  @override
  String get confirmAction => 'Potwierdź';

  @override
  String get pfScCommandPalette => 'Paleta poleceń';

  @override
  String get pfScSearchCommits => 'Szukaj commitów';

  @override
  String get pfScNextPrevMatch => 'Następny / poprzedni wynik wyszukiwania';

  @override
  String get pfScPrevNextConflict =>
      'Poprzedni / następny konflikt (narzędzie scalania)';

  @override
  String get pfScCommit => 'Zatwierdź (w edytorze komunikatu)';

  @override
  String get pfScCreateBranch => 'Utwórz gałąź';

  @override
  String get pfScRefresh => 'Odśwież repozytorium';

  @override
  String get pfScCollapsePanel => 'Zwiń lewy panel';

  @override
  String get pfScToggleTerminal => 'Pokaż/ukryj terminal';

  @override
  String get pfScZoom => 'Powiększ / pomniejsz';

  @override
  String get pfScResetZoom => 'Resetuj powiększenie';

  @override
  String get pfScUndo => 'Cofnij ostatnią czynność';

  @override
  String get pfScRedo => 'Ponów';

  @override
  String get pfScPreferences => 'Preferencje';

  @override
  String get pfScCloseDialog => 'Zamknij okno / anuluj';

  @override
  String get pfGenerateSshKey => 'Wygeneruj klucz SSH';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Uruchom ssh-keygen -p -f ~/.ssh/$name, aby dodać hasło.';
  }

  @override
  String get pfGenerateFailed => 'Generowanie nie powiodło się';

  @override
  String get pfAuthentication => 'Uwierzytelnianie';

  @override
  String get pfAuthBody =>
      'Zdalne repozytoria HTTPS używają systemowego credential helpera gita; zdalne repozytoria SSH używają agenta SSH i kluczy. Mergelio nigdy nie przechowuje ani nie odczytuje haseł ani kluczy prywatnych — wyświetlane są tu tylko klucze publiczne.';

  @override
  String get pfSshKeys => 'KLUCZE SSH';

  @override
  String get pfGenerateKeyMenu => 'Wygeneruj klucz…';

  @override
  String get pfNoSshKeys => 'Nie znaleziono kluczy SSH w ~/.ssh';

  @override
  String get pfCopyPublicKey => 'Kopiuj klucz publiczny';

  @override
  String get pfPublicKeyCopied => 'Skopiowano klucz publiczny';

  @override
  String get pfThemeJsonCopied => 'Skopiowano JSON motywu';

  @override
  String get pfImportTheme => 'Importuj motyw';

  @override
  String get pfPasteThemeJson => 'Wklej JSON motywu';

  @override
  String get pfInvalidThemeJson => 'Nieprawidłowy JSON motywu';

  @override
  String pfThemeApplied(String name) {
    return 'Zastosowano „$name”';
  }

  @override
  String get pfSaveTheme => 'Zapisz motyw';

  @override
  String get pfThemeName => 'Nazwa motywu';

  @override
  String pfThemeSaved(String name) {
    return 'Zapisano „$name”';
  }

  @override
  String get pfCustomColour => 'Własny kolor';

  @override
  String get pfHexHint => 'Hex (np. #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'Nie można otworzyć folderu dzienników: $error';
  }

  @override
  String get lgDiagnosticLogs => 'Dzienniki diagnostyczne';

  @override
  String get lgNotActive => 'Zapisywanie dziennika do pliku jest nieaktywne';

  @override
  String get lgReveal => 'Pokaż';

  @override
  String get pdEmpty =>
      'Brak profili. Dodaj profil, aby ustawić tożsamość dla commitów.';

  @override
  String get pdUse => 'Użyj';

  @override
  String pdDeleteTitle(String label) {
    return 'Usunąć profil $label?';
  }

  @override
  String get pdDeleteBody =>
      'Profil zostanie usunięty. Klucze, do których się odwołuje w pęku kluczy, pozostaną nietknięte.';

  @override
  String get pdAddProfile => 'Dodaj profil';

  @override
  String get pfmNew => 'Nowy profil';

  @override
  String get pfmEdit => 'Edytuj profil';

  @override
  String get pfmProfileName => 'Nazwa profilu';

  @override
  String get pfmProfileNameHint => 'Praca, Prywatny, …';

  @override
  String get pfmDeveloperName => 'Imię i nazwisko';

  @override
  String get pfmDeveloperNameHint => 'Twoje imię i nazwisko w commitach';

  @override
  String get pfmEmail => 'Email';

  @override
  String get fpTitle => 'Utwórz pierwszy profil';

  @override
  String get fpBody =>
      'Każda grupa i każde repozytorium należą do profilu. Przełączenie profilu pokaże później tylko pracę z tego profilu.';

  @override
  String get fpCreateProfile => 'Utwórz profil';

  @override
  String get mtCurrent => 'Bieżące';

  @override
  String mtCurrentNamed(String into) {
    return 'Bieżące — $into';
  }

  @override
  String get mtIncoming => 'Przychodzące';

  @override
  String mtIncomingNamed(String branch) {
    return 'Przychodzące — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ wymaga przeglądu';

  @override
  String get mtResolved => '✓ rozwiązano';

  @override
  String get mtBothAccepted => 'Zaakceptowano obie ⚠ wymaga przeglądu';

  @override
  String get mtAcceptBoth => 'Zaakceptuj obie';

  @override
  String get mtResult => 'WYNIK';

  @override
  String get mtUseEdit => 'Użyj edycji';

  @override
  String get mtAccept => 'Zaakceptuj';

  @override
  String get mtKeepMine => 'Zachowaj moje';

  @override
  String get mtKeepTheirs => 'Zachowaj ich';

  @override
  String get mtDeleteFile => 'Usuń plik';

  @override
  String get mtBinaryConflict =>
      'Plik binarny — git nie potrafi scalić jego zawartości. Zachowaj jedną wersję.';

  @override
  String get mtSubmoduleConflict =>
      'Submoduł — gałęzie wskazują w nim różne commity. Zachowaj jeden.';

  @override
  String get mtDeletedByUs =>
      'Usunięty w tej gałęzi, zmieniony w przychodzącej.';

  @override
  String get mtDeletedByThem =>
      'Zmieniony w tej gałęzi, usunięty w przychodzącej.';

  @override
  String get mtAddedByUs => 'Dodany tylko w tej gałęzi.';

  @override
  String get mtAddedByThem => 'Dodany tylko w gałęzi przychodzącej.';

  @override
  String get mtBothDeleted => 'Usunięty w obu gałęziach.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count konfliktu',
      many: '$count konfliktów',
      few: '$count konflikty',
      one: '$count konflikt',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Konflikt $current z $total';
  }

  @override
  String get mtPrevConflict => 'Poprzedni konflikt (⌥↑)';

  @override
  String get mtNextConflict => 'Następny konflikt (⌥↓)';

  @override
  String get rbPick => 'zachowaj ten commit bez zmian';

  @override
  String get rbReword => 'zachowaj ten commit, zmień jego komunikat';

  @override
  String get rbSquash => 'połącz z commitem powyżej, zachowaj oba komunikaty';

  @override
  String get rbFixup => 'połącz z commitem powyżej, odrzuć jego komunikat';

  @override
  String get rbDrop => 'usuń ten commit całkowicie';

  @override
  String get rbExec =>
      'uruchom tu polecenie powłoki; jeśli się nie powiedzie, rebase zostanie wstrzymany';

  @override
  String get rbBreak =>
      'zatrzymaj się tutaj, aby się rozejrzeć lub poprawić, a potem kontynuuj';

  @override
  String get rbEdit =>
      'zatrzymaj się na tym commicie, aby podzielić go na kilka';

  @override
  String get rbPresetAsIs => 'Przenieś commity bez zmian';

  @override
  String get rbPresetSquashAll => 'Połącz w jeden commit';

  @override
  String get rbPresetSquashKeepFirst => 'Połącz, zachowaj pierwszy komunikat';

  @override
  String rbSummaryAsIs(int count) {
    return 'Odtwórz wszystkie commity ($count) na nowej bazie. Historia zachowa swój kształt.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Połącz wszystkie ($count) w jeden commit; wszystkie komunikaty zostaną zachowane, jeden po drugim.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Połącz wszystkie ($count) w jeden commit; zachowany zostanie tylko pierwszy komunikat.';
  }

  @override
  String get rbTitle => 'Interaktywny rebase';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commita',
      many: '$count commitów',
      few: '$count commity',
      one: '$count commit',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commita na $onto',
      many: '$count commitów na $onto',
      few: '$count commity na $onto',
      one: '$count commit na $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'Rozpocznij rebase';

  @override
  String get rbNeedsTwo => 'Wymaga co najmniej 2 commitów.';

  @override
  String get rbCustomize => 'Dostosuj dla każdego commita';

  @override
  String get rbCustomizeHint =>
      'Wybierz akcję dla każdego commita lub przeciągnij, aby zmienić ich kolejność.';

  @override
  String get rbAutosquash => 'Wchłoń commity fixup do ich celów';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Znaleziono $count commita fixup!/squash! — każdy zostanie przeniesiony pod wskazany commit.',
      many:
          'Znaleziono $count commitów fixup!/squash! — każdy zostanie przeniesiony pod wskazany commit.',
      few:
          'Znaleziono $count commity fixup!/squash! — każdy zostanie przeniesiony pod wskazany commit.',
      one:
          'Znaleziono $count commit fixup!/squash! — zostanie przeniesiony pod wskazany commit.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ do $target';
  }

  @override
  String get rbUpdateRefs => 'Przenieś też gałęzie ze stosu';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches wskazują na te commity i podążą za nimi.';
  }

  @override
  String get rbAddExec => 'Dodaj krok exec';

  @override
  String get rbAddBreak => 'Dodaj przerwę';

  @override
  String get rbExecFieldHint => 'Polecenie powłoki, np. flutter test';

  @override
  String get rbRemoveStep => 'Usuń krok';

  @override
  String get rbExecConfirmTitle => 'Uruchomić te polecenia?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Te polecenia ($count) zostaną uruchomione w repozytorium między commitami, dokładnie tak, jak je zapisano. Jeśli któreś się nie powiedzie, rebase zostanie tam wstrzymany.',
      many:
          'Te polecenia ($count) zostaną uruchomione w repozytorium między commitami, dokładnie tak, jak je zapisano. Jeśli któreś się nie powiedzie, rebase zostanie tam wstrzymany.',
      few:
          'Te polecenia ($count) zostaną uruchomione w repozytorium między commitami, dokładnie tak, jak je zapisano. Jeśli któreś się nie powiedzie, rebase zostanie tam wstrzymany.',
      one:
          'To polecenie ($count) zostanie uruchomione w repozytorium między commitami, dokładnie tak, jak je zapisano. Jeśli się nie powiedzie, rebase zostanie tam wstrzymany.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Uruchom rebase';

  @override
  String get dlgEditCommitMessage => 'Edytuj komunikat commita';

  @override
  String dlgUnsavedOne(String path) {
    return '$path ma zmiany, których nie ma na dysku.';
  }

  @override
  String get dlgUnsavedMany => 'Te pliki mają zmiany, których nie ma na dysku:';

  @override
  String fteConflictBody(String name) {
    return 'Coś innego zapisało $name, gdy plik był tu otwarty. Zapisanie zastąpi tamte zmiany tym tekstem.';
  }

  @override
  String get fteCouldNotOpen => 'Nie można otworzyć tego pliku';

  @override
  String get fteNoResults => 'Brak wyników';

  @override
  String get fteFind => 'Znajdź';

  @override
  String get fteReplaceWith => 'Zastąp przez';

  @override
  String get fteMatchCase => 'Uwzględniaj wielkość liter';

  @override
  String get ftePreviousMatch => 'Poprzednie wystąpienie';

  @override
  String get fteNextMatch => 'Następne wystąpienie';

  @override
  String get fteReplaceThis => 'Zastąp to wystąpienie';

  @override
  String get fteReplaceAll => 'Zastąp wszystko';

  @override
  String get diffEditingWorkingTree =>
      'Edycja drzewa roboczego — zapisane zmiany pozostają nieprzygotowane';

  @override
  String get diffStageSelectedLines => 'Przygotuj zaznaczone wiersze';

  @override
  String get diffUnstageSelectedLines => 'Wycofaj zaznaczone wiersze';

  @override
  String get diffDiscardSelectedLines => 'Odrzuć zaznaczone wiersze';

  @override
  String diffUnsavedBody(String path) {
    return 'To, co wpisano w $path, nie zostało zapisane w drzewie roboczym.';
  }

  @override
  String get diffUncommittedWorkingTree =>
      'Niezatwierdzone zmiany · drzewo robocze';

  @override
  String get diffStageFile => 'Przygotuj plik';

  @override
  String get diffUnstageFile => 'Wycofaj plik';

  @override
  String get diffShowWholeFile => 'Pokaż cały plik';

  @override
  String get diffOptions => 'Opcje różnic';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiersza',
      many: '$count wierszy',
      few: '$count wiersze',
      one: '$count wiersz',
    );
    return 'Kontekst: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Pokaż białe znaki';

  @override
  String get diffWhitespaceIgnoreChange => 'Ignoruj zmiany białych znaków';

  @override
  String get diffWhitespaceIgnoreAll => 'Ignoruj wszystkie białe znaki';

  @override
  String get diffWhitespaceNotice =>
      'Białe znaki są ukryte, więc fragmentów i wierszy nie można tu przygotować ani odrzucić. Pokaż białe znaki, aby z nich skorzystać.';

  @override
  String get diffWhitespaceOnly => 'Zmieniły się tylko białe znaki';

  @override
  String get diffMoreActions => 'Więcej akcji';

  @override
  String get diffViewInline => 'W wierszu';

  @override
  String get diffViewSplit => 'Podzielony';

  @override
  String get diffCouldNotLoad => 'Nie można wczytać różnic';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Przechowywany w Git LFS';

  @override
  String get lfsCardModified => 'Obiekt LFS';

  @override
  String get lfsCardAdded => 'Dodany obiekt LFS';

  @override
  String get lfsCardDeleted => 'Usunięty obiekt LFS';

  @override
  String get lfsCardMovedIn => 'Przeniesiony do LFS';

  @override
  String get lfsCardMovedOut => 'Przeniesiony poza LFS';

  @override
  String get lfsDownloaded => 'Pobrany';

  @override
  String get lfsNotDownloaded => 'Niepobrany';

  @override
  String get lfsToolMissing =>
      'git-lfs nie jest zainstalowany — pliki są wyświetlane jako wskaźniki';

  @override
  String get lfsMismatch =>
      'Śledzony przez LFS, ale przechowywany jako zwykły blob';

  @override
  String get lfsShowTextDiff => 'Pokaż różnice tekstowe';

  @override
  String get lfsBannerText =>
      'To repozytorium przechowuje pliki w Git LFS, ale git-lfs nie jest zainstalowany. Do czasu jego instalacji pliki są wyświetlane jako wskaźniki.';

  @override
  String get lfsBannerDismiss => 'Odrzuć';

  @override
  String get lfsInstallHomebrew =>
      'Zainstaluj go poleceniem `brew install git-lfs`, a następnie uruchom `git lfs install`.';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows go zawiera — zainstaluj ponownie z zaznaczonym Git LFS, a następnie uruchom `git lfs install`.';

  @override
  String get lfsInstallPackageManager =>
      'Zainstaluj git-lfs menedżerem pakietów, a następnie uruchom `git lfs install`.';

  @override
  String get lfsOpPull => 'Ściągnij pliki LFS';

  @override
  String get lfsOpFetchAll => 'Pobierz wszystkie obiekty LFS';

  @override
  String get lfsOpPrune => 'Przytnij obiekty LFS…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku LFS nie jest pobrane',
      many: '$count plików LFS nie jest pobranych',
      few: '$count pliki LFS nie są pobrane',
      one: '$count plik LFS nie jest pobrany',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Pobierz';

  @override
  String get lfsNoRemote => 'Brak repozytorium zdalnego do pobrania';

  @override
  String get lfsDownloadUnsafePath =>
      'Pliku o tej nazwie nie można pobrać osobno — użyj opcji Ściągnij pliki LFS.';

  @override
  String get lfsPruneNothing => 'Nie ma nic do przycięcia';

  @override
  String get lfsPruneUnreadable => 'Nie można wyświetlić podglądu przycinania';

  @override
  String get lfsPruneTitle => 'Przytnij obiekty LFS';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count pobranego obiektu LFS?',
      many: 'Usunąć $count pobranych obiektów LFS?',
      few: 'Usunąć $count pobrane obiekty LFS?',
      one: 'Usunąć $count pobrany obiekt LFS?',
    );
    return '$_temp0 Nie są potrzebne ostatnim commitom i można je pobrać ponownie.';
  }

  @override
  String get lfsPruneConfirm => 'Przytnij';

  @override
  String lfsTrackExtension(String pattern) {
    return 'Śledź $pattern przez LFS';
  }

  @override
  String get lfsTrackFile => 'Śledź ten plik przez LFS';

  @override
  String get lfsUntrack => 'Przestań śledzić przez LFS…';

  @override
  String get lfsUntrackTitle => 'Przestań śledzić przez LFS';

  @override
  String get lfsUntrackBody =>
      'Wybierz wzorzec do usunięcia z .gitattributes. Pliki już przechowywane w LFS pozostaną tam.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zatwierdzonego pliku pasuje, ale nie jest w LFS',
      many: '$count zatwierdzonych plików pasuje, ale nie jest w LFS',
      few: '$count zatwierdzone pliki pasują, ale nie są w LFS',
      one: '$count zatwierdzony plik pasuje, ale nie jest w LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Konwertuj…';

  @override
  String get lfsConvertTitle => 'Konwertuj pliki do LFS';

  @override
  String get lfsConvertBody =>
      'Spowoduje to przygotowanie tych plików jako wskaźników LFS wraz ze zmianą w .gitattributes, która to umożliwia, łącznie z edycjami, jakie w nich masz. Nic nie zostanie zatwierdzone.';

  @override
  String lfsConvertMore(int count) {
    return 'i $count więcej';
  }

  @override
  String get lfsConvertConfirm => 'Przygotuj jako LFS';

  @override
  String get lfsPushHookTitle => 'Hooki LFS nie są zainstalowane';

  @override
  String get lfsPushHookBody =>
      'To repozytorium przechowuje pliki w Git LFS, ale wypchnięcie stąd wyśle tylko wskaźniki — hooki LFS nie są zainstalowane.';

  @override
  String get lfsPushInstallAndPush => 'Zainstaluj hooki LFS i wypchnij';

  @override
  String get lfsPushHookNotRunnable =>
      'Hook pre-push istnieje, ale git go nie uruchomi, ponieważ plik nie jest wykonywalny. Niczego nie wypchnięto.';

  @override
  String get lfsLockChipYou => 'Ty';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Zablokowany przez $owner · $age';
  }

  @override
  String get lfsLockFile => 'Zablokuj plik';

  @override
  String get lfsUnlockFile => 'Odblokuj plik';

  @override
  String get lfsForceUnlock => 'Wymuś odblokowanie…';

  @override
  String get lfsForceUnlockTitle => 'Złam blokadę innej osoby';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Zablokowany przez $owner ($age). Złamanie blokady nie powstrzyma tej osoby przed wypchnięciem swoich zmian, a może ona stracić swoją pracę.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Złam blokadę';

  @override
  String get lfsLocksSection => 'Blokady';

  @override
  String get lfsLocksYours => 'Twoje';

  @override
  String get lfsLocksOthers => 'Innych';

  @override
  String get lfsLocksRefresh => 'Odśwież';

  @override
  String get lfsLocksStale =>
      'Nie można odświeżyć blokad — wyświetlana jest ostatnia znana lista';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i $count więcej',
      many: 'i $count więcej',
      few: 'i $count więcej',
      one: 'i $count więcej',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i $count+ więcej',
      many: 'i $count+ więcej',
      few: 'i $count+ więcej',
      one: 'i $count+ więcej',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Zablokowany przez $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Zablokowany przez $owner. Złamanie blokady nie powstrzyma tej osoby przed wypchnięciem swoich zmian, a może ona stracić swoją pracę.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Ostatnie odświeżenie: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'Serwer tego repozytorium nie obsługuje blokad plików.';

  @override
  String get lfsPushLockedTitle => 'Pliki zablokowane przez inną osobę';

  @override
  String get lfsPushLockedBody =>
      'Te pliki są zablokowane przez inną osobę. Wypchnięcie zmian w nich może nadpisać jej pracę.';

  @override
  String get lfsPushAnyway => 'Wypchnij mimo to';

  @override
  String get lfsPushToolTitle => 'git-lfs nie jest zainstalowany';

  @override
  String get lfsPushToolBody =>
      'To repozytorium przechowuje pliki w Git LFS. Wypchnięcie bez git-lfs wyśle wskaźniki bez ich zawartości.';

  @override
  String get diffCouldNotStage => 'Nie można przygotować';

  @override
  String get diffCouldNotUnstage => 'Nie można wycofać';

  @override
  String get diffCouldNotDiscard => 'Nie można odrzucić';

  @override
  String get diffStageHunk => 'Przygotuj fragment';

  @override
  String get diffUnstageHunk => 'Wycofaj fragment';

  @override
  String get diffDiscardHunk => 'Odrzuć fragment';

  @override
  String get diffUnstagedLabel => 'Nieprzygotowane';

  @override
  String get diffStagedLabel => 'Przygotowane';

  @override
  String get fepOpenAFile => 'Otwórz plik, aby go edytować';

  @override
  String get fepDeletedOnDisk =>
      'Usunięty z dysku — zapisywanie jest wyłączone';

  @override
  String get pnpNewFileMenu => 'Nowy plik…';

  @override
  String get pnpNewFolderMenu => 'Nowy folder…';

  @override
  String get pnpRenameMenu => 'Zmień nazwę…';

  @override
  String get pnpDeleteMenu => 'Usuń…';

  @override
  String get pnpStage => 'Przygotuj';

  @override
  String get pnpUnstage => 'Wycofaj';

  @override
  String get pnpDiscardMenu => 'Odrzuć zmiany…';

  @override
  String get pnpShowHistory => 'Pokaż historię';

  @override
  String get pnpRevealInFinder => 'Pokaż w Finderze';

  @override
  String get pnpShowInExplorer => 'Pokaż w Eksploratorze';

  @override
  String get pnpOpenContainingFolder => 'Otwórz folder nadrzędny';

  @override
  String get pnpNewFile => 'Nowy plik';

  @override
  String get pnpNewFolder => 'Nowy folder';

  @override
  String get pnpDeleteFolderBody =>
      'Folder wraz z całą zawartością zostanie usunięty z dysku, a nie tylko z gita.';

  @override
  String get pnpDeleteFileBody =>
      'Plik zostanie usunięty z dysku, a nie tylko z gita.';

  @override
  String get pnpDiscardUntrackedBody =>
      'Plik jest nieśledzony, więc odrzucenie go usunie.';

  @override
  String get pnpDiscardTrackedBody =>
      'Plik wróci do stanu z ostatniego commita.';

  @override
  String get pnpCouldNotOpenFileManager =>
      'Nie można otworzyć menedżera plików';

  @override
  String get pnpOperationFailed => 'Operacja nie powiodła się';

  @override
  String pnpMore(int count) {
    return '…i $count więcej';
  }

  @override
  String get pnpProject => 'Projekt';

  @override
  String get pnpShowIgnored => 'Pokaż ignorowane pliki';

  @override
  String get pnpHideIgnored => 'Ukryj ignorowane pliki';

  @override
  String get prefsTabUpdates => 'Aktualizacje';

  @override
  String updateBannerAvailable(String version) {
    return 'Dostępna jest wersja Mergelio $version';
  }

  @override
  String get updateBannerDownloading => 'Pobieranie aktualizacji…';

  @override
  String get updateBannerReady => 'Aktualizacja gotowa do instalacji';

  @override
  String get updateActionDownload => 'Pobierz';

  @override
  String get updateActionInstall => 'Zainstaluj i uruchom ponownie';

  @override
  String get updateActionNotes => 'Informacje o wydaniu';

  @override
  String get updateActionSkip => 'Pomiń tę wersję';

  @override
  String get updateActionLater => 'Później';

  @override
  String get updateBlockedBusy =>
      'Oczekiwanie na zakończenie bieżącej operacji';

  @override
  String get updateManualNone => 'Mergelio jest aktualne';

  @override
  String get updateManualFailed => 'Nie można sprawdzić aktualizacji';

  @override
  String get updateLinuxHint => 'Zainstaluj ją przez menedżer pakietów';

  @override
  String get updateConsentTitle => 'Sprawdzać aktualizacje?';

  @override
  String get updateConsentBody =>
      'Mergelio może raz dziennie sprawdzać w GitHub, czy jest nowe wydanie. Nie są wysyłane żadne konta, identyfikatory ani informacje o repozytoriach.';

  @override
  String get updateConsentYes => 'Sprawdzaj aktualizacje';

  @override
  String get updateConsentNo => 'Nie sprawdzaj';

  @override
  String updatePrefsCurrent(String version) {
    return 'Bieżąca wersja: $version';
  }

  @override
  String get updatePrefsAuto => 'Automatycznie sprawdzaj aktualizacje';

  @override
  String get updatePrefsCheckNow => 'Sprawdź teraz';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Ostatnie sprawdzenie: $when';
  }

  @override
  String get updatePrefsNever => 'nigdy';

  @override
  String get askpassTitle => 'Wymagane uwierzytelnienie';

  @override
  String get askpassFallback => 'Wprowadź poświadczenia';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Tak';

  @override
  String get askpassNo => 'Nie';

  @override
  String get forgeAgoNow => 'teraz';

  @override
  String forgeAgoMinutes(int n) {
    return '$n min';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n godz.';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n dn.';
  }

  @override
  String get bisectAwaitingGood =>
      'Trwa bisect. Oznacz commit, o którym wiadomo, że jest dobry.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozostało $count rewizji',
      many: 'Pozostało $count rewizji',
      few: 'Pozostały $count rewizje',
      one: 'Pozostała $count rewizja',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'około $count kroku',
      many: 'około $count kroków',
      few: 'około $count kroków',
      one: 'około $count kroku',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return 'Testowanie $sha';
  }

  @override
  String get bisectGood => 'Dobry';

  @override
  String get bisectBad => 'Zły';

  @override
  String get bisectSkip => 'Pomiń';

  @override
  String get bisectReset => 'Zresetuj bisect';

  @override
  String get bisectLog => 'Dziennik';

  @override
  String get bisectLogFailed => 'Nie można odczytać dziennika bisect.';

  @override
  String get bisectLogEmpty => 'Nie zapisano jeszcze żadnych ocen.';

  @override
  String get bisectFirstBadTitle => 'Pierwszy zły commit';

  @override
  String get bisectJumpToCommit => 'Przejdź do commita';

  @override
  String get bisectCopySha => 'Kopiuj SHA';

  @override
  String get bisectCopyFixup => 'Kopiuj fixup!';

  @override
  String get bisectRevertCommit => 'Odwróć ten commit';

  @override
  String get bisectRevertNotLoaded =>
      'Ten commit jest poza wczytaną historią. Przewiń graf, aby go wczytać, a następnie odwróć go z jego wiersza.';

  @override
  String get bisectPillGood => 'dobry';

  @override
  String get bisectPillBad => 'zły';

  @override
  String get bisectPillSkip => 'pominięty';

  @override
  String get bisectMenuStart => 'Rozpocznij bisect od tego miejsca';

  @override
  String get bisectMenuGood => 'Oznacz jako dobry';

  @override
  String get bisectMenuBad => 'Oznacz jako zły';

  @override
  String get bisectMenuSkip => 'Pomiń ten commit';

  @override
  String get bisectQuitTitle => 'Trwa bisect';

  @override
  String get bisectQuitBody =>
      'Zakończenie pracy lub zamknięcie tego repozytorium pozostawi je na odłączonym HEAD. Najpierw zresetować bisect?';

  @override
  String get bisectQuitAnyway => 'Kontynuuj mimo to';

  @override
  String get bisectNoMarks => 'Trwa bisect. Oznacz zły commit, aby rozpocząć.';

  @override
  String get bisectUnreadable => 'Nie można odczytać stanu bisect';

  @override
  String get bisectRun => 'Uruchom polecenie…';

  @override
  String get bisectRunTitle => 'Uruchom polecenie dla bisect';

  @override
  String get bisectRunHint => 'Polecenie testujące każdy commit';

  @override
  String get bisectRunWillExecute => 'Zostanie uruchomione:';

  @override
  String get bisectRunTreeWarning =>
      'Polecenie modyfikujące śledzone pliki przerwie przebieg.';

  @override
  String get bisectRunStart => 'Uruchom';

  @override
  String bisectRunning(String command) {
    return 'Uruchamianie $command';
  }

  @override
  String get bisectRunExhausted =>
      'Wszystkie pozostałe commity zostały pominięte, więc git nie może dalej zawęzić wyszukiwania.';

  @override
  String get bisectRunUnrunnable =>
      'Nie można uruchomić polecenia. Sprawdź, czy istnieje i jest wykonywalne.';

  @override
  String get bisectRunTreeDirtied =>
      'Polecenie zmodyfikowało śledzone pliki, więc git nie mógł przełączyć na następny commit.';

  @override
  String get bisectRunCancelled =>
      'Przebieg anulowany. Dotychczas zapisane oceny zostały zachowane.';

  @override
  String get mntTitle => 'Konserwacja repozytorium';

  @override
  String get mntPaletteOpen => 'Konserwacja repozytorium…';

  @override
  String get bcTitle => 'Porządkowanie gałęzi';

  @override
  String get bcOpen => 'Uporządkuj gałęzie…';

  @override
  String get mntStorage => 'Miejsce na dysku';

  @override
  String mntStorageTotal(String size) {
    return 'Dane Git: $size';
  }

  @override
  String get mntPacks => 'Paczki';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paczki',
      many: '$count paczek',
      few: '$count paczki',
      one: '$count paczka',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'Luźne obiekty';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obiektu',
      many: '$count obiektów',
      few: '$count obiekty',
      one: '$count obiekt',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'Obiekty LFS';

  @override
  String get mntOther => 'Inne dane Git';

  @override
  String get mntStorageNote => 'Pliki w drzewie roboczym nie są liczone.';

  @override
  String mntReadFailed(String error) {
    return 'Nie można tego odczytać: $error';
  }

  @override
  String get mntBlobs => 'Największe pliki w historii';

  @override
  String get mntBlobsIntro =>
      'Skanuje każdy obiekt w historii repozytorium. W dużym repozytorium może to potrwać kilka minut.';

  @override
  String get mntScan => 'Skanuj';

  @override
  String get mntRescan => 'Skanuj ponownie';

  @override
  String get mntScanning => 'Skanowanie historii…';

  @override
  String mntScannedAt(String when) {
    return 'Zeskanowano $when';
  }

  @override
  String get mntScanStale =>
      'Nieaktualne: gałęzie lub tagi przesunęły się od tego skanowania';

  @override
  String mntScanFailed(String error) {
    return 'Skanowanie nie powiodło się: $error';
  }

  @override
  String get mntNoBlobs => 'Brak plików w historii.';

  @override
  String get mntNoPath => '(brak ścieżki)';

  @override
  String get mntNoCommit => 'nie występuje w historii żadnej gałęzi ani tagu';

  @override
  String get mntBranches => 'Gałęzie';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'Scalone z $trunk, nieruszane od $days dni lub ich upstream już nie istnieje.';
  }

  @override
  String get mntNoBranches => 'Brak scalonych lub nieaktualnych gałęzi.';

  @override
  String get mntTagMerged => 'scalona';

  @override
  String get mntTagStale => 'nieaktualna';

  @override
  String get mntTagGone => 'brak upstreamu';

  @override
  String mntHeldBy(String path) {
    return 'przełączona w $path';
  }

  @override
  String get mntSelectAll => 'Zaznacz wszystkie';

  @override
  String get mntSelectMerged => 'Zaznacz scalone';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usuń $count gałęzi',
      many: 'Usuń $count gałęzi',
      few: 'Usuń $count gałęzie',
      one: 'Usuń $count gałąź',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Usuń gałęzie';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count gałęzi?',
      many: 'Usunąć $count gałęzi?',
      few: 'Usunąć $count gałęzie?',
      one: 'Usunąć $count gałąź?',
    );
    return '$_temp0 Cofnięcie je przywróci.';
  }

  @override
  String get mntDeleteForce =>
      'Te gałęzie nie są scalone i zostaną usunięte z wymuszeniem. Ich commity pozostaną osiągalne tylko przez reflog:';

  @override
  String get mntDeleteConfirm => 'Usuń';

  @override
  String get mntWorktrees => 'Worktree';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worktree wskazuje na brakujące katalogi',
      many: '$count worktree wskazuje na brakujące katalogi',
      few: '$count worktree wskazują na brakujące katalogi',
      one: '$count worktree wskazuje na brakujący katalog',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'Nie ma nic do przycięcia.';

  @override
  String get mntPrune => 'Przytnij…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Następny gc wygasi $count wpisu reflogu.',
      many: 'Następny gc wygasi $count wpisów reflogu.',
      few: 'Następny gc wygasi $count wpisy reflogu.',
      one: 'Następny gc wygasi $count wpis reflogu.',
      zero: 'Następny gc nie wygasi żadnych wpisów reflogu.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Porządki';

  @override
  String get mntHousekeepingHint =>
      'Przepakowuje obiekty i usuwa nieosiągalne, które git uznaje za wygasłe. Mergelio nigdy nie uruchamia tego samodzielnie.';

  @override
  String get mntRunGc => 'Uruchom gc';

  @override
  String get mntRunMaintenance => 'Uruchom maintenance';

  @override
  String get mntGcTitle => 'Uruchomić git gc?';

  @override
  String get mntGcBody =>
      'git gc przepakowuje repozytorium i usuwa nieosiągalne obiekty starsze niż ustawienia wygasania. Może to chwilę potrwać; można to anulować z paska stanu.';

  @override
  String get mntMaintenanceTitle => 'Uruchomić git maintenance?';

  @override
  String get mntMaintenanceBody =>
      'Uruchamia zadania konserwacji włączone w konfiguracji tego repozytorium (gc, jeśli żadne nie są ustawione). Może to chwilę potrwać; można to anulować z paska stanu.';

  @override
  String get mntRun => 'Uruchom';

  @override
  String mntSizeChange(String before, String after) {
    return 'Dane Git: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'przełączona w $path, który już nie istnieje. Najpierw przytnij worktree.';
  }

  @override
  String get mntShowCommit => 'Pokaż ten commit w grafie';

  @override
  String get bdSideBySide => 'Obok siebie';

  @override
  String get bdSwipe => 'Przesuwanie';

  @override
  String get bdOnionSkin => 'Nakładanie';

  @override
  String get bdDifference => 'Różnica';

  @override
  String get bdBefore => 'Przed';

  @override
  String get bdAfter => 'Po';

  @override
  String get bdTooLarge => 'Za duży do podglądu';

  @override
  String get bdUnavailable => 'Podgląd niedostępny';

  @override
  String get bdNothingToShow => 'Brak treści po żadnej ze stron';

  @override
  String bdHexPreview(int count) {
    return 'Pierwsze bajty: $count';
  }

  @override
  String get stTitle => 'STASH';

  @override
  String stBase(String sha) {
    return 'Utworzony na $sha';
  }

  @override
  String get stUntrackedFiles => 'NIEŚLEDZONE PLIKI';

  @override
  String get stNoChanges => 'Ten stash nie zawiera zmian';

  @override
  String get stCouldNotRead => 'Nie można odczytać stasha';

  @override
  String get stRename => 'Zmień nazwę';

  @override
  String get stRenameMenu => 'Zmień nazwę…';

  @override
  String stRenameTitle(String ref) {
    return 'Zmień nazwę $ref';
  }

  @override
  String get stRenameLabel => 'Komunikat';

  @override
  String get stBranch => 'Gałąź…';

  @override
  String get stBranchMenu => 'Gałąź ze stasha…';

  @override
  String stBranchTitle(String ref) {
    return 'Gałąź z $ref';
  }

  @override
  String get stBranchLabel => 'Nazwa nowej gałęzi';

  @override
  String get stBranchConfirm => 'Utwórz gałąź';

  @override
  String get stApplyFile => 'Zastosuj w drzewie roboczym';

  @override
  String get stApplyHunk => 'Zastosuj fragment';

  @override
  String get ropKeepIndex => 'Pozostaw przygotowane zmiany na miejscu';

  @override
  String get ropIncludeUntracked => 'Uwzględnij nieśledzone pliki';

  @override
  String get ropStashFiles => 'Pliki do schowania';

  @override
  String get ropNothingToStash => 'Nie ma nic do schowania';

  @override
  String get rvTitle => 'PRZEGLĄD';

  @override
  String get rvPickTitle => 'Przegląd gałęzi';

  @override
  String get rvBase => 'Baza';

  @override
  String get rvHead => 'Head';

  @override
  String get rvSideHint => 'Gałąź, tag, gałąź zdalna lub commit';

  @override
  String get rvWorktreeNote =>
      'Worktree jest odczytywany na ostatnim commicie; jego niezatwierdzone edycje nie są częścią przeglądu.';

  @override
  String rvNotACommit(String ref) {
    return '„$ref” nie jest commitem w tym repozytorium';
  }

  @override
  String get rvOpen => 'Otwórz przegląd';

  @override
  String get rvSwap => 'Zamień bazę i head';

  @override
  String get rvModeThreeDot => 'Od punktu rozgałęzienia';

  @override
  String get rvModeTwoDot => 'Wierzchołek do wierzchołka';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: co $head zmienił od odgałęzienia od $base, tak jak pokazuje to pull request.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: wszystkie różnice między wierzchołkami $base i $head, w tym zmiany wprowadzone tylko w $base.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head: $ahead do przodu, $behind do tyłu względem $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return 'Przejrzano $viewed z $total';
  }

  @override
  String get rvViewed => 'Przejrzany';

  @override
  String rvCommits(int count) {
    return 'COMMITY ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'Wyświetlane są najnowsze ($count)';
  }

  @override
  String get rvNoCommits => 'Head nie ma commitów, których brakuje w bazie';

  @override
  String get rvFiles => 'PLIKI';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base i $head nie mają wspólnej historii, więc nie ma punktu rozgałęzienia. Tryb wierzchołek do wierzchołka nadal pokazuje różnice.';
  }

  @override
  String get rvUseTwoDot => 'Pokaż wierzchołek do wierzchołka';

  @override
  String get rvNoChanges => 'Brak zmian w plikach';

  @override
  String get rvCouldNotRead => 'Nie można odczytać przeglądu';

  @override
  String get rvCouldNotReadFile => 'Nie można odczytać różnic tego pliku';

  @override
  String get rvCollapseAll => 'Zwiń wszystko';

  @override
  String get rvExpandAll => 'Rozwiń wszystko';

  @override
  String rvLargeDiff(int count) {
    return 'Duże różnice (wiersze: $count). Rozwiń, aby je pokazać.';
  }

  @override
  String get rvBinary =>
      'Plik binarny lub LFS. Otwórz go w przeglądarce różnic, aby porównać.';

  @override
  String get rvNoContentChange => 'Zmieniono nazwę bez zmian zawartości';

  @override
  String get rvOpenInDiff => 'Otwórz w przeglądarce różnic';

  @override
  String get rvPrDescription => 'OPIS';

  @override
  String get rvPrNoDescription => 'Nie podano opisu.';

  @override
  String get rvPrChecksTitle => 'SPRAWDZENIA';

  @override
  String get ciRefresh => 'Odśwież testy';

  @override
  String get ciShowLog => 'Pokaż log';

  @override
  String get ciLogLive => 'Na żywo';

  @override
  String get ciLogNoOutput => 'Brak wyjścia';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge pokazuje logi zadań tylko połączonemu kontu. Połącz w Preferencje → Poświadczenia.';
  }

  @override
  String get ciLogAfterFinish => 'Log pojawi się tutaj po zakończeniu zadania.';

  @override
  String get ciLogTruncated => 'Pokazano koniec długiego logu.';

  @override
  String get ciOpenFullLog => 'Otwórz pełny log';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Scalenie do $into da konflikty w plikach: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'Pull da konflikty w plikach: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Scalenie do $target da konflikty w plikach: $count (sprawdzono lokalnie)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Scala się bez konfliktów do $target (sprawdzono lokalnie)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'i $count więcej';
  }

  @override
  String get ciBadgeFailed => 'CI nie przeszło';

  @override
  String get ciBadgePassed => 'CI przeszło';

  @override
  String get ciBadgeRunning => 'CI w toku';

  @override
  String get ciBadgeMixed => 'CI zakończone z mieszanymi wynikami';

  @override
  String get ciStatusesRun => 'Statusy commita';

  @override
  String get ciRerunJob => 'Uruchom zadanie ponownie';

  @override
  String ciRerunJobDone(String job) {
    return 'Ponowne uruchamianie $job';
  }

  @override
  String get ciCouldNotOpen => 'Nie udało się otworzyć strony';

  @override
  String rvPrChecks(int count) {
    return 'SPRAWDZENIA ($count)';
  }

  @override
  String get rvPrNoChecks => 'Brak sprawdzeń zgłoszonych dla tego commita';

  @override
  String get rvPrHeadMoved =>
      'Od otwarcia tego przeglądu w requeście pojawiły się nowe commity. Otwórz go ponownie, aby je zobaczyć.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'Request jest teraz skierowany do $now; ten przegląd porównuje go z $was. Otwórz go ponownie, aby porównać z $now.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio nie może odczytać tego requesta: origin nie jest już w rozpoznawanym serwisie forge.';

  @override
  String get issueViewNoForge =>
      'Mergelio nie może odczytać tego zgłoszenia: origin nie jest już w rozpoznawanym serwisie forge.';

  @override
  String get rvPrStateOpen => 'Otwarty';

  @override
  String get rvPrStateDraft => 'Szkic';

  @override
  String get rvPrStateMerged => 'Scalony';

  @override
  String get rvPrStateClosed => 'Zamknięty';

  @override
  String get rvCheckQueued => 'W kolejce';

  @override
  String get rvCheckRunning => 'W toku';

  @override
  String get rvCheckSuccess => 'Zaliczony';

  @override
  String get rvCheckFailure => 'Niezaliczony';

  @override
  String get rvCheckCancelled => 'Anulowany';

  @override
  String get rvCheckSkipped => 'Pominięty';

  @override
  String get rvCheckUnknown => 'Nieznany stan';

  @override
  String get rvFileHistoryAtHead => 'Historia pliku w head';

  @override
  String get rvBlameAtHead => 'Blame w head';

  @override
  String get rvExport => 'Eksportuj łatki';

  @override
  String get rvSavePatches => 'Zapisz jako pliki łatek…';

  @override
  String get rvCopyPatch => 'Kopiuj jako łatkę';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zapisano $count łatki w $dir',
      many: 'Zapisano $count łatek w $dir',
      few: 'Zapisano $count łatki w $dir',
      one: 'Zapisano $count łatkę w $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Skopiowano łatkę';

  @override
  String get rvExportFailed => 'Nie można wyeksportować łatek';

  @override
  String get rvOpenPr => 'Otwórz pull request';

  @override
  String get rvOpenMr => 'Otwórz merge request';

  @override
  String get rvKindBranch => 'gałąź';

  @override
  String get rvKindRemote => 'zdalna';

  @override
  String get rvKindTag => 'tag';

  @override
  String get rvKindWorktree => 'worktree';

  @override
  String get rvReviewAgainstCurrent => 'Przegląd względem bieżącej';

  @override
  String get rvPaletteReview => 'Przegląd gałęzi…';

  @override
  String rvNoOpenPr(String branch) {
    return 'Brak pojedynczego otwartego pull requesta dla $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'Brak pojedynczego otwartego merge requesta dla $branch';
  }

  @override
  String get rvPrLookupFailed => 'Nie można wyszukać pull requesta';

  @override
  String get rvMrLookupFailed => 'Nie można wyszukać merge requesta';

  @override
  String get sigGood => 'Zweryfikowany podpis';

  @override
  String get sigUntrusted => 'Prawidłowy, niezaufany klucz';

  @override
  String get sigExpired => 'Wygasły podpis';

  @override
  String get sigExpiredKey => 'Wygasły klucz';

  @override
  String get sigRevoked => 'Unieważniony klucz';

  @override
  String get sigBad => 'Nieprawidłowy podpis';

  @override
  String get sigUnverifiable => 'Nie można zweryfikować podpisu';

  @override
  String get sigNone => 'Niepodpisany';

  @override
  String get sigShowDetails => 'Pokaż szczegóły podpisu';

  @override
  String get sigHideDetails => 'Ukryj szczegóły podpisu';

  @override
  String get sigSigner => 'Podpisujący';

  @override
  String get sigKey => 'Klucz';

  @override
  String get sigFingerprint => 'Odcisk';

  @override
  String get sigPrimaryKey => 'Klucz główny';

  @override
  String get sigTrust => 'Zaufanie';

  @override
  String get sigFormat => 'Format';

  @override
  String get sigUnknownSigner => 'Nieznany podpisujący';

  @override
  String get sigHintNoAllowedSigners =>
      'Podpis pasuje do klucza, ale git podaje podpisującego SSH tylko wtedy, gdy ustawiono gpg.ssh.allowedSignersFile.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Ten klucz SSH nie figuruje w pliku dozwolonych podpisujących ($path).';
  }

  @override
  String get sigHintMissingKey =>
      'Klucz publiczny podpisującego jest niedostępny na tym komputerze, więc nie można sprawdzić podpisu.';

  @override
  String sigTag(String name) {
    return 'Tag $name';
  }

  @override
  String get sigPaletteAudit => 'Sprawdź podpisy…';

  @override
  String get sigAuditTitle => 'Sprawdzanie podpisów';

  @override
  String get sigAuditBase => 'Od';

  @override
  String get sigAuditBaseHint => 'gałąź, tag lub commit';

  @override
  String get sigAuditRun => 'Sprawdź';

  @override
  String sigAuditRange(String range) {
    return 'Sprawdza $range: commity osiągalne z HEAD, ale nie z bazy.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystkie $count commita mają zweryfikowany podpis',
      many: 'Wszystkie $count commitów ma zweryfikowany podpis',
      few: 'Wszystkie $count commity mają zweryfikowany podpis',
      one: '$count commit ma zweryfikowany podpis',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified commita z $count nie ma zweryfikowanego podpisu',
      many: '$unverified commitów z $count nie ma zweryfikowanego podpisu',
      few: '$unverified commity z $count nie mają zweryfikowanego podpisu',
      one: '$unverified commit z $count nie ma zweryfikowanego podpisu',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'Brak commitów w tym zakresie';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sprawdzono tylko $count najnowszego commita.',
      many: 'Sprawdzono tylko $count najnowszych commitów.',
      few: 'Sprawdzono tylko $count najnowsze commity.',
      one: 'Sprawdzono tylko $count najnowszy commit.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'Nie można sprawdzić podpisów';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'Nie można otworzyć pliku dozwolonych podpisujących ($path), więc git nie może podać podpisującego.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git nie mógł uruchomić $program, więc niczego nie sprawdzono. Zainstaluj go lub wskaż gitowi jego lokalizację (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zweryfikuj $count kolejnego tagu',
      many: 'Zweryfikuj $count kolejnych tagów',
      few: 'Zweryfikuj $count kolejne tagi',
      one: 'Zweryfikuj $count kolejny tag',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git weryfikuje podpisy SSH tylko wtedy, gdy gpg.ssh.allowedSignersFile wskazuje plik dozwolonych podpisujących. Ustaw go, aby sprawdzać commity podpisane kluczem SSH.';

  @override
  String get hkTitle => 'Hooki Git';

  @override
  String get hkPaletteOpen => 'Hooki Git…';

  @override
  String get hkDir => 'Katalog hooków';

  @override
  String hkCustomPath(String path) {
    return 'Ustawiony przez core.hooksPath: $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Zarządzane przez $tool — może on nadpisać zmiany wprowadzone tutaj przy ponownej instalacji swoich hooków.';
  }

  @override
  String get hkEmpty => 'Brak hooków w tym repozytorium.';

  @override
  String get hkStateActive => 'Aktywny';

  @override
  String get hkStateDisabled => 'Wyłączony';

  @override
  String get hkStateSample => 'Przykład';

  @override
  String get hkEdit => 'Edytuj';

  @override
  String get hkUseSample => 'Użyj przykładu';

  @override
  String get hkEnable => 'Włącz — git uruchamia ten hook';

  @override
  String get hkDisable => 'Wyłącz — git pomija ten hook';

  @override
  String hkEditorTitle(String hook) {
    return 'Edytuj hook $hook';
  }

  @override
  String get hkSkipHooks => 'Pomiń hooki';

  @override
  String get hkSkipArmed => 'Następny commit pominie hooki (--no-verify)';

  @override
  String get hkSkipDisarm => 'Ponownie uruchamiaj hooki';

  @override
  String hkRejectedTitle(String hook) {
    return 'Hook $hook odrzucił commit';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Wynik z $hook';
  }

  @override
  String get hkNoOutput => 'Hook niczego nie wypisał.';

  @override
  String get hkMessageKept => 'Komunikat został zachowany.';

  @override
  String get hkManage => 'Zarządzaj hookami…';

  @override
  String get hkSkipNext => 'Pomiń hooki przy następnym commicie';

  @override
  String get hkLinkedNoToggle =>
      'Powiązany z plikiem w innym miejscu — zmień tryb tam, aby zmiana nie została wprowadzona bez Twojej wiedzy.';

  @override
  String hkChangeFailed(String hook) {
    return 'Nie można zmienić hooka $hook';
  }

  @override
  String get hkFailNotFound => 'Pliku hooka już nie ma.';

  @override
  String get hkFailExists => 'Hook o tej nazwie już istnieje.';

  @override
  String get hkFailOutside =>
      'Hook wskazuje na plik poza repozytorium, więc nie jest zmieniany stąd.';

  @override
  String get hkFailLinked =>
      'Hook wskazuje na plik w innym miejscu; zamiast tego zmień tryb tamtego pliku.';

  @override
  String get hkRewordSkip => 'Zmień komunikat bez hooków';

  @override
  String get dashTitle => 'Pulpit';

  @override
  String get dashToolbarTooltip =>
      'Wszystkie repozytoria tej grupy w jednym widoku (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repozytorium',
      many: '$count repozytoriów',
      few: '$count repozytoria',
      one: '$count repozytorium',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Pobierz wszystko';

  @override
  String get dashFetchAllTooltip =>
      'Pobierz każde repozytorium w tej grupie, po kilka naraz';

  @override
  String get dashPullAll => 'Ściągnij z fast-forward';

  @override
  String get dashPullAllTooltip =>
      'Przesuń fast-forward każdą czystą gałąź, która jest tylko za swoim upstreamem. Nic nie jest scalane ani zatwierdzane; pozostałe są wymienione wraz z powodem.';

  @override
  String get dashRefresh => 'Odśwież';

  @override
  String get dashEmpty => 'Brak repozytoriów w tej grupie.';

  @override
  String get dashDetached => 'odłączony HEAD';

  @override
  String get dashUnborn => 'brak commitów';

  @override
  String get dashNoUpstream => 'brak upstreamu';

  @override
  String get dashUpstreamGone => 'upstream nie istnieje';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream już nie istnieje w repozytorium zdalnym';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$ahead do przodu, $behind do tyłu względem $upstream';
  }

  @override
  String dashChanged(int count) {
    return 'zmienione: $count';
  }

  @override
  String dashConflicted(int count) {
    return 'konflikty: $count';
  }

  @override
  String dashUntracked(int count) {
    return 'nieśledzone: $count';
  }

  @override
  String dashStashes(int count) {
    return 'w stashu: $count';
  }

  @override
  String get dashClean => 'czyste';

  @override
  String dashFetchedAgo(String age) {
    return 'pobrano $age';
  }

  @override
  String get dashNeverFetched => 'nigdy nie pobrano';

  @override
  String get dashUnreadable => 'Nie można odczytać tego repozytorium';

  @override
  String get dashOpMerge => 'scalanie';

  @override
  String get dashOpRebase => 'rebase';

  @override
  String get dashOpAm => 'nakładanie łatek';

  @override
  String get dashOpCherryPick => 'cherry-pick';

  @override
  String get dashOpRevert => 'odwracanie';

  @override
  String get dashOpBisect => 'bisect';

  @override
  String get dashRunQueued => 'w kolejce';

  @override
  String get dashRunFetched => 'pobrano';

  @override
  String get dashRunPulled => 'ściągnięto';

  @override
  String get dashRunFailed => 'niepowodzenie';

  @override
  String get dashRunCancelled => 'anulowano';

  @override
  String get dashSkipNoRemote => 'pominięto: brak zdalnego';

  @override
  String get dashSkipUnreadable => 'pominięto: nie można odczytać';

  @override
  String get dashSkipOperation => 'pominięto: trwa operacja';

  @override
  String get dashSkipDetached => 'pominięto: odłączony HEAD';

  @override
  String get dashSkipNoUpstream => 'pominięto: brak upstreamu';

  @override
  String get dashSkipUpstreamGone => 'pominięto: upstream nie istnieje';

  @override
  String get dashSkipDirty => 'pominięto: niezatwierdzone zmiany';

  @override
  String get dashSkipDiverged =>
      'pominięto: rozbieżność, wymaga scalenia lub rebase';

  @override
  String get dashSkipUpToDate => 'pominięto: aktualne';

  @override
  String get dashFetchBusy => 'Pobieranie wszystkich repozytoriów';

  @override
  String get dashPullBusy => 'Ściąganie repozytoriów z fast-forward';

  @override
  String get dashFetchDone => 'Pobieranie wszystkiego zakończone';

  @override
  String get dashPullDone => 'Ściąganie zakończone';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return 'Gotowe: $done, błędy: $failed, pominięte: $skipped, anulowane: $cancelled';
  }

  @override
  String get dashPaletteOpen => 'Otwórz pulpit';

  @override
  String dashPaletteGoTo(String name) {
    return 'Przejdź do $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return 'Zaznaczono: $count';
  }

  @override
  String get wtpStage => 'Przygotuj';

  @override
  String get wtpUnstage => 'Wycofaj';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przygotuj $count pliku',
      many: 'Przygotuj $count plików',
      few: 'Przygotuj $count pliki',
      one: 'Przygotuj $count plik',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wycofaj $count pliku',
      many: 'Wycofaj $count plików',
      few: 'Wycofaj $count pliki',
      one: 'Wycofaj $count plik',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odrzuć $count pliku…',
      many: 'Odrzuć $count plików…',
      few: 'Odrzuć $count pliki…',
      one: 'Odrzuć $count plik…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Schowaj $count pliku…',
      many: 'Schowaj $count plików…',
      few: 'Schowaj $count pliki…',
      one: 'Schowaj $count plik…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Wyczyść zaznaczenie';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odrzucić zmiany w $count pliku?',
      many: 'Odrzucić zmiany w $count plikach?',
      few: 'Odrzucić zmiany w $count plikach?',
      one: 'Odrzucić zmiany w $count pliku?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'Śledzone pliki wrócą do stanu z commita z odrzuceniem zmian przygotowanych i nieprzygotowanych; nieśledzone pliki zostaną usunięte. Można to cofnąć.';

  @override
  String get wtpStageFolder => 'Przygotuj folder';

  @override
  String get wtpUnstageFolder => 'Wycofaj folder';

  @override
  String get wtpIgnore => 'Ignoruj…';

  @override
  String get ignTitle => 'Dodaj regułę ignorowania';

  @override
  String get ignWhat => 'Co ignorować';

  @override
  String get ignScopeFile => 'Ten plik';

  @override
  String ignScopeExtension(String ext) {
    return 'Każdy plik $ext';
  }

  @override
  String get ignScopeFolder => 'Cały folder';

  @override
  String get ignWhere => 'Zapisz regułę w';

  @override
  String get ignTargetRoot => '.gitignore w katalogu głównym repozytorium';

  @override
  String ignTargetNearest(String path) {
    return 'Najbliższy .gitignore ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint =>
      'Tylko ten klon; nigdy nie jest zatwierdzany';

  @override
  String get ignAdd => 'Dodaj regułę';

  @override
  String get apcPaletteOpen => 'Zastosuj łatkę…';

  @override
  String get apcTitle => 'Zastosuj łatkę';

  @override
  String get apcPickPatch => 'Łatka lub mailbox';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiadomości',
      many: '$count wiadomości',
      few: '$count wiadomości',
      one: '$count wiadomość',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'Komunikaty commitów i autorzy z tego pliku nie są stosowani. Zmiany pozostają do przejrzenia i zatwierdzenia.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Sposób zastosowania';

  @override
  String get apcModeWorktree => 'Zastosuj w drzewie roboczym';

  @override
  String get apcModeWorktreeHint => 'Nic nie zostanie przygotowane';

  @override
  String get apcModeStage => 'Zastosuj i przygotuj';

  @override
  String get apcModeStageHint => 'Zmiany trafią też do indeksu';

  @override
  String get apcModeThreeWay => 'Scalanie trójstronne';

  @override
  String get apcModeThreeWayClean =>
      'Łatka nie pasuje już bezpośrednio; scalanie trójstronne zastosuje ją bez konfliktów';

  @override
  String get apcModeThreeWayConflicts =>
      'Łatka już nie pasuje; scalanie trójstronne pozostawi konflikty do rozwiązania';

  @override
  String get apcCannotApply =>
      'Tej łatki nie można zastosować w drzewie roboczym.';

  @override
  String get apcApply => 'Zastosuj';

  @override
  String get apcTooLarge => 'Plik łatki jest za duży';

  @override
  String get apcReadFailed => 'Nie można odczytać pliku łatki';

  @override
  String get apcAllFiles => 'Wszystkie pliki';

  @override
  String get apcNotAPatch => 'To nie jest plik łatki';

  @override
  String get apcApplied => 'Zastosowano łatkę';

  @override
  String get apcAppliedStaged => 'Zastosowano i przygotowano łatkę';

  @override
  String get apcConflicts => 'Zastosowano łatkę z konfliktami';

  @override
  String get apcConflictsHint =>
      'Rozwiąż konflikty w plikach, a następnie zatwierdź.';

  @override
  String get apcApplyFailed => 'Nie można zastosować łatki';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono $count commita',
      many: 'Zaznaczono $count commitów',
      few: 'Zaznaczono $count commity',
      one: 'Zaznaczono $count commit',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'Cherry-pick bez zatwierdzania';

  @override
  String get pickClear => 'Wyczyść';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count commita',
      many: 'Cherry-pick $count commitów',
      few: 'Cherry-pick $count commitów',
      one: 'Cherry-pick $count commita',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count commita bez zatwierdzania',
      many: 'Cherry-pick $count commitów bez zatwierdzania',
      few: 'Cherry-pick $count commitów bez zatwierdzania',
      one: 'Cherry-pick $count commita bez zatwierdzania',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle =>
      'Commitów scalających nie można wybrać razem z innymi';

  @override
  String pickMergeBody(String sha) {
    return '$sha to scalenie. Wykonaj dla niego cherry-pick osobno, aby wybrać rodzica, względem którego zostanie odtworzone.';
  }

  @override
  String get boOptions => 'Opcje blame';

  @override
  String get boIgnoreWhitespace => 'Ignoruj białe znaki';

  @override
  String get boMovesOff => 'Nie śledź przeniesionych wierszy';

  @override
  String get boMovesWithinFile => 'Śledź wiersze przeniesione w obrębie pliku';

  @override
  String get boMovesAcrossFiles => 'Śledź wiersze przeniesione z innych plików';

  @override
  String boSkipRevs(String file) {
    return 'Pomiń rewizje wymienione w $file';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return 'Nie można użyć $file: błędny wiersz «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return 'Nie można odczytać $file';
  }

  @override
  String get cloOptions => 'Opcje klonowania';

  @override
  String get cloShallow => 'Płytki klon';

  @override
  String get cloDepth => 'Głębokość';

  @override
  String get cloBlobless => 'Bez blobów: pobieraj zawartość plików na żądanie';

  @override
  String get cloBranch => 'Gałąź';

  @override
  String get cloBranchHint => 'domyślna zdalna';

  @override
  String get cloSingleBranch => 'Tylko ta gałąź';

  @override
  String get cloSubmodules => 'Uwzględnij submoduły';

  @override
  String get cloBadDepth => 'Głębokość musi być liczbą dodatnią';

  @override
  String get cloBadBranch => 'Nieprawidłowa nazwa gałęzi';

  @override
  String get cloShallowBadge => 'Płytki';

  @override
  String get cloShallowTooltip =>
      'Płytki klon: dostępna jest tylko najnowsza historia. Kliknij, aby pobrać pełną historię.';

  @override
  String get rnTabTitle => 'Co nowego';

  @override
  String get rnCloseTab => 'Zamknij informacje o wydaniu';

  @override
  String get rnEmpty => 'Brak informacji o wydaniu dla tej wersji.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Trwa już inna operacja';

  @override
  String actComplete(String label) {
    return '$label: zakończono';
  }

  @override
  String actCancelled(String label) {
    return '$label: anulowano';
  }

  @override
  String actFailed(String label) {
    return '$label: niepowodzenie';
  }

  @override
  String get actUnexpectedError => 'Nieoczekiwany błąd';

  @override
  String actHookStopped(String hook, String label) {
    return 'Hook $hook zatrzymał operację: $label';
  }

  @override
  String get actFetch => 'Pobieranie';

  @override
  String get actFetchFullHistory => 'Pobieranie pełnej historii';

  @override
  String actPruneRemote(String remote) {
    return 'Przycinanie $remote';
  }

  @override
  String get actPull => 'Ściąganie';

  @override
  String get actPush => 'Wypychanie';

  @override
  String get actForcePush => 'Wymuszone wypychanie';

  @override
  String actAddRemote(String name) {
    return 'Dodawanie zdalnego $name';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Usuwanie zdalnego $name';
  }

  @override
  String actEditRemote(String name) {
    return 'Edycja zdalnego $name';
  }

  @override
  String get actLfsNoRemote =>
      'To repozytorium nie ma repozytorium zdalnego, z którego można pobrać pliki LFS.';

  @override
  String get actLfsPull => 'Ściąganie plików LFS';

  @override
  String get actLfsFetchAll => 'Pobieranie wszystkich obiektów LFS';

  @override
  String actLfsDownload(String file) {
    return 'Pobieranie $file';
  }

  @override
  String get actLfsPrunePreview => 'Podgląd przycinania LFS';

  @override
  String get actLfsPrune => 'Przycinanie obiektów LFS';

  @override
  String actLfsTrack(String pattern) {
    return 'Śledzenie $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Zakończenie śledzenia $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source jest poza repozytorium';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return 'Nie można usunąć $pattern z $source';
  }

  @override
  String get actLfsConvert => 'Konwersja plików do LFS';

  @override
  String get actLfsInstallHooks => 'Instalacja hooków LFS';

  @override
  String actLfsLock(String path) {
    return 'Blokowanie $path';
  }

  @override
  String actLfsUnlock(String path) {
    return 'Odblokowanie $path';
  }

  @override
  String actLfsForceUnlock(String path) {
    return 'Wymuszone odblokowanie $path';
  }

  @override
  String get actSubmoduleUpdateAll => 'Aktualizacja submodułów';

  @override
  String actSubmoduleUpdate(String path) {
    return 'Aktualizacja $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return 'Aktualizacja $path do zdalnego';
  }

  @override
  String get actSubmoduleAdd => 'Dodawanie submodułu';

  @override
  String get actSubmoduleSync => 'Synchronizacja submodułów';

  @override
  String actSubmoduleDeinit(String path) {
    return 'Deinicjalizacja $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return 'Usuwanie $path';
  }

  @override
  String get actBisectRunning => 'Trwa automatyczny bisect';

  @override
  String get actApplyPatch => 'Zastosowanie łatki';

  @override
  String get actApplyStagePatch => 'Zastosowanie i przygotowanie łatki';

  @override
  String get actApplyPatch3Way => 'Zastosowanie łatki (trójstronne)';

  @override
  String actDiscardFile(String path) {
    return 'Odrzucenie $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return 'Przywrócenie $path z $sha';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path nie jest plikiem w $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path nie istnieje w $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path jest już zgodny z $sha';
  }

  @override
  String get actDiscardAll => 'Odrzucenie wszystkich zmian';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odrzucenie $count pliku',
      many: 'Odrzucenie $count plików',
      few: 'Odrzucenie $count plików',
      one: 'Odrzucenie $count pliku',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Odrzucenie fragmentu';

  @override
  String actEditFile(String path) {
    return 'Edycja $path';
  }

  @override
  String actCouldNotSave(String path) {
    return 'Nie można zapisać $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule jest już w $file';
  }

  @override
  String actIgnore(String rule) {
    return 'Ignorowanie $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return 'Nie można zapisać $file';
  }

  @override
  String get actAmendCommit => 'Poprawienie commita';

  @override
  String get actMergeCommit => 'Commit scalenia';

  @override
  String get actCommit => 'Zatwierdzenie';

  @override
  String get actUndoDirty =>
      'Niezatwierdzone zmiany — zatwierdź je lub schowaj przed cofnięciem';

  @override
  String get actRedoDirty =>
      'Niezatwierdzone zmiany — zatwierdź je lub schowaj przed ponowieniem';

  @override
  String get actUndo => 'Cofnięcie';

  @override
  String get actRedo => 'Ponowienie';

  @override
  String get actUndoFailed => 'Cofnięcie nie powiodło się';

  @override
  String get actRedoFailed => 'Ponowienie nie powiodło się';

  @override
  String get actUndoButton => 'Cofnij';

  @override
  String actCheckout(String ref) {
    return 'Przełączenie na $ref';
  }

  @override
  String get actCheckoutLabel => 'Przełączenie';

  @override
  String actResetBranchTo(String branch, String target) {
    return 'Reset $branch do $target';
  }

  @override
  String actCreateBranch(String name) {
    return 'Utworzenie gałęzi $name';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Usunięcie gałęzi $name';
  }

  @override
  String get actDeleteBranchesLabel => 'Usunięcie gałęzi';

  @override
  String actBranchGone(String name) {
    return '$name: już nie istnieje';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: nie jest już scalona z $target';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięcie $count gałęzi',
      many: 'Usunięcie $count gałęzi',
      few: 'Usunięcie $count gałęzi',
      one: 'Usunięcie $count gałęzi',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'Niektóre gałęzie nie zostały usunięte';

  @override
  String get actRunGc => 'Uruchomienie gc';

  @override
  String get actRunMaintenance => 'Uruchomienie maintenance';

  @override
  String actDeleteRef(String name) {
    return 'Usunięcie $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return 'Usunięto $name tutaj — $upstream nadal jest w repozytorium zdalnym';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'Zmiana nazwy $from → $to';
  }

  @override
  String get actSetUpstream => 'Ustawienie upstreamu';

  @override
  String actCreateTag(String name) {
    return 'Utworzenie tagu $name';
  }

  @override
  String actDeleteTag(String name) {
    return 'Usunięcie tagu $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Zmiana nazwy tagu $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '„$name” nie jest prawidłową nazwą tagu';
  }

  @override
  String actPushTag(String name) {
    return 'Wypchnięcie tagu $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Usunięcie tagu $name w $remote';
  }

  @override
  String actCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String actCherryPickN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count commita',
      many: 'Cherry-pick $count commitów',
      few: 'Cherry-pick $count commitów',
      one: 'Cherry-pick $count commita',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether =>
      'Commitów scalających nie można wybrać razem z innymi';

  @override
  String actMergePickAlone(String sha) {
    return '$sha to scalenie. Wykonaj dla niego cherry-pick osobno, aby wybrać rodzica, względem którego zostanie odtworzone.';
  }

  @override
  String get actUncommittedChanges => 'Niezatwierdzone zmiany';

  @override
  String get actPickNoCommitDirty =>
      'Zatwierdź lub schowaj zmiany przed cherry-pick bez zatwierdzania.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-pick $sha bez zatwierdzania';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count commita bez zatwierdzania',
      many: 'Cherry-pick $count commitów bez zatwierdzania',
      few: 'Cherry-pick $count commitów bez zatwierdzania',
      one: 'Cherry-pick $count commita bez zatwierdzania',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return 'Wykonano cherry-pick $sha';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wykonano cherry-pick $count commita',
      many: 'Wykonano cherry-pick $count commitów',
      few: 'Wykonano cherry-pick $count commitów',
      one: 'Wykonano cherry-pick $count commita',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'Zmiany są przygotowane — przejrzyj je i zatwierdź.';

  @override
  String get actNothingPicked => 'Konflikty — niczego nie przeniesiono';

  @override
  String get actPickOneByOne =>
      'Wykonaj cherry-pick z zatwierdzaniem, aby rozwiązywać konflikty po kolei, a potem połącz commity (squash).';

  @override
  String actRevert(String sha) {
    return 'Odwrócenie $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Cherry-pick lub odwrócenie nie zostało ukończone';

  @override
  String get actSequencerFinishFirst =>
      'Kontynuuj lub przerwij je przed kolejnym cherry-pick.';

  @override
  String get actUnresolvedConflicts => 'Nierozwiązane konflikty';

  @override
  String get actFinishResolution =>
      'Najpierw zakończ lub przerwij rozwiązywanie konfliktów.';

  @override
  String get actResolveButton => 'Rozwiąż';

  @override
  String get actResolveConflicts => 'Rozwiąż konflikty';

  @override
  String actResetTo(String target) {
    return 'Reset do $target';
  }

  @override
  String actResetToMixed(String target) {
    return 'Reset do $target (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Reset do $target (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'Nie można wykonać resetu przy nierozwiązanych konfliktach';

  @override
  String get actFinishOpFirst =>
      'Najpierw zakończ lub przerwij trwającą operację';

  @override
  String get actCannotMoveCurrent => 'Nie można przesunąć bieżącej gałęzi';

  @override
  String get actResetInstead => 'Zamiast tego wykonaj reset';

  @override
  String actMoveBranch(String name, String target) {
    return 'Przesunięcie $name do $target';
  }

  @override
  String actCannotFastForward(String target) {
    return 'Nie można wykonać fast-forward $target';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target ma commity, których nie ma $to';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Fast-forward $target do $to';
  }

  @override
  String get actStash => 'Stash';

  @override
  String get actBranchFromStash => 'Gałąź ze stasha';

  @override
  String get actRenameStash => 'Zmiana nazwy stasha';

  @override
  String actApplyFromStash(String path) {
    return 'Zastosowanie $path ze stasha';
  }

  @override
  String get actApplyHunkFromStash => 'Zastosowanie fragmentu ze stasha';

  @override
  String get actStashApply => 'Zastosowanie stasha';

  @override
  String get actStashPop => 'Zdjęcie stasha';

  @override
  String get actStashedChanges => 'Schowano zmiany';

  @override
  String get actDroppedStash => 'Usunięto stash';

  @override
  String get actRestoreStash => 'Przywróć stash';

  @override
  String get actStashDrop => 'Usunięcie stasha';

  @override
  String actMerge(String branch) {
    return 'Scalanie $branch';
  }

  @override
  String get actMergeLabel => 'Scalanie';

  @override
  String actMergedStaged(String branch) {
    return 'Scalono $branch — przygotowano, nie zatwierdzono';
  }

  @override
  String actMerged(String branch) {
    return 'Scalono $branch';
  }

  @override
  String get actSwitchFinished => 'Przełączenie zostało już zakończone.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'Nie można przełączyć na $branch';
  }

  @override
  String get actRebase => 'Rebase';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commita scalającego zostało spłaszczone do liniowej historii. Cofnięcie je przywróci.',
      many:
          '$count commitów scalających zostało spłaszczonych do liniowej historii. Cofnięcie je przywróci.',
      few:
          '$count commity scalające zostały spłaszczone do liniowej historii. Cofnięcie je przywróci.',
      one:
          '$count commit scalający został spłaszczony do liniowej historii. Cofnięcie go przywróci.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Komunikat fixup gotowy';

  @override
  String get actFixupHint =>
      'Przygotuj poprawkę i zatwierdź ją; rebase z autosquash ją wchłonie.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Zatrzymano na `$command`. Wszystko, co uruchomiło, może nadal działać. Kontynuuj bez tego lub przerwij.';
  }

  @override
  String get actExecFailed => 'Krok exec nie powiódł się';

  @override
  String get actRewordRejected => 'Nowy komunikat commita został odrzucony';

  @override
  String get actRebaseBreak => 'Rebase wstrzymany na punkcie przerwania';

  @override
  String actExecFailedHint(String command) {
    return '`$command` nie powiodło się. Napraw problem, zatwierdź, a następnie kontynuuj z panelu Zmiany.';
  }

  @override
  String get actRewordRejectedHint =>
      'git go odrzucił — zwykle przez hook commita. Popraw komunikat samodzielnie lub kontynuuj, aby zachować stary.';

  @override
  String get actBreakHint =>
      'Rozejrzyj się lub popraw commit, a następnie kontynuuj z panelu Zmiany.';

  @override
  String get actSplitReady => 'Commit gotowy do podziału';

  @override
  String get actSplitHint =>
      'Przygotuj i zatwierdź jego zmiany w częściach, a następnie kontynuuj z panelu Zmiany.';

  @override
  String get actCommitMessageEmpty => 'Komunikat commita jest pusty';

  @override
  String get actReword => 'Zmiana komunikatu commita';

  @override
  String get actNotOnBranch => 'Commit nie należy do bieżącej gałęzi';

  @override
  String get actCannotEditMessage => 'Nie można edytować tego komunikatu';

  @override
  String get actRewordWouldFlatten =>
      'Przepisanie go odtworzyłoby commit scalający, co spłaszczyłoby historię powyżej.';

  @override
  String get actCannotSplit => 'Nie można podzielić tego commita';

  @override
  String get actSplitRootCommit =>
      'Pierwszy commit historii nie ma rodzica, względem którego można go podzielić.';

  @override
  String get actSplitMergeCommit => 'Commita scalającego nie można podzielić.';

  @override
  String get actSplitUnfinished => 'Pozostały zmiany';

  @override
  String get actSplitUnfinishedHint =>
      'Zatwierdź pozostałe zmiany jako kolejną część lub je odrzuć, a następnie kontynuuj.';

  @override
  String get actRebaseInProgress => 'Rebase już trwa';

  @override
  String get actRebaseFinishFirst =>
      'Zakończ go lub przerwij przed rozpoczęciem kolejnego.';

  @override
  String get actAbortRebase => 'Przerwij rebase';

  @override
  String get actRebaseRestored => 'Gałąź jest w stanie sprzed rebase.';

  @override
  String get actRebasePaused => 'Rebase wstrzymany';

  @override
  String get actRebaseNothingToResolve =>
      'Nie ma nic do rozwiązania — kontynuuj z panelu Zmiany lub przerwij, aby wrócić.';

  @override
  String get actConflictsResolved => 'Konflikty rozwiązane';

  @override
  String get actReviewThenCommit =>
      'Przejrzyj przygotowany wynik, a następnie go zatwierdź.';

  @override
  String get actReviewThenContinue =>
      'Przejrzyj przygotowany wynik, a następnie kontynuuj.';

  @override
  String get actContinueRebase => 'Kontynuuj rebase';

  @override
  String actContinueCherryPick(String sha) {
    return 'Kontynuuj cherry-pick $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Kontynuuj odwracanie $sha';
  }

  @override
  String get actAbort => 'Przerwij';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Automatyczny bisect';

  @override
  String get actBisectStartStep => 'Bisect: start';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: oznaczenie $term';
  }

  @override
  String get actBisectResetStep => 'Bisect: reset';

  @override
  String get actBisectRunStep => 'Bisect: run';

  @override
  String get actBisectLogStep => 'Bisect: dziennik';

  @override
  String get actBisectDirty =>
      'Zatwierdź lub schowaj zmiany przed rozpoczęciem bisect.';

  @override
  String get actBisectNeedsBad => 'Oznacz zły commit, aby rozpocząć bisect.';

  @override
  String get actBisectRunDirty =>
      'Zatwierdź lub schowaj zmiany, zanim przekażesz wyszukiwanie poleceniu: testowałoby ono niezatwierdzone edycje i zapisywało ocenę dla commita, na który git przełączył.';

  @override
  String get actAddWorktree => 'Dodanie worktree';

  @override
  String get actRemoveWorktree => 'Usunięcie worktree';

  @override
  String get actMoveWorktree => 'Przeniesienie worktree';

  @override
  String get actLockWorktree => 'Zablokowanie worktree';

  @override
  String get actUnlockWorktree => 'Odblokowanie worktree';

  @override
  String get actPruneWorktrees => 'Przycięcie worktree';

  @override
  String get bootClone => 'Klonowanie';

  @override
  String get bootCreate => 'Tworzenie';

  @override
  String get bootUrlDestRequired => 'URL i folder docelowy są wymagane';

  @override
  String get bootBadDepth => 'Głębokość musi być liczbą dodatnią';

  @override
  String get bootBadBranch => 'Nieprawidłowa nazwa gałęzi';

  @override
  String get bootBadFolder => 'Nieprawidłowa nazwa folderu';

  @override
  String get bootOutsideParent =>
      'Folder docelowy jest poza katalogiem nadrzędnym';

  @override
  String bootDestExists(String path) {
    return 'Folder docelowy już istnieje: $path';
  }

  @override
  String get bootNameFolderRequired => 'Nazwa i folder są wymagane';

  @override
  String bootFolderExists(String path) {
    return 'Folder już istnieje: $path';
  }

  @override
  String get bootInitialCommitFailed => 'Początkowy commit nie powiódł się';

  @override
  String get pfSshKeyFileName => 'Nazwa pliku klucza (np. id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Wygenerowano klucz bez hasła';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Nieprawidłowa nazwa klucza: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Klucz o nazwie $name już istnieje';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen nie powiódł się: $detail';
  }

  @override
  String get prefsTabRepository => 'Repozytorium';

  @override
  String get rcfgNoRepo =>
      'Otwórz repozytorium, aby zobaczyć jego ustawienia git.';

  @override
  String get rcfgWriteTo => 'Zapisz w';

  @override
  String get rcfgScopeLocal => 'To repozytorium';

  @override
  String get rcfgScopeGlobal => 'Globalne';

  @override
  String get rcfgScopeSystem => 'Systemowe';

  @override
  String get rcfgScopeWorktree => 'Worktree';

  @override
  String get rcfgScopeCommand => 'Wiersz poleceń';

  @override
  String get rcfgScopeOther => 'Inne';

  @override
  String get rcfgInherit => 'Dziedzicz';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'Obowiązuje: $value — $scope';
  }

  @override
  String get rcfgNotSet => 'Obowiązuje: nie ustawiono — wartość domyślna gita';

  @override
  String get rcfgUserName => 'Nazwa';

  @override
  String get rcfgUserEmail => 'Email';

  @override
  String get rcfgPullRebase => 'Ściąganie z rebase';

  @override
  String get rcfgAutoSetupRemote => 'Ustaw upstream przy pierwszym wypchnięciu';

  @override
  String get rcfgFetchPrune => 'Przycinaj przy pobieraniu';

  @override
  String get rcfgAutocrlf => 'Końce wierszy';

  @override
  String get rcfgGpgSign => 'Podpisuj commity';

  @override
  String get rcfgRerere => 'Używaj ponownie zapisanych rozwiązań';

  @override
  String get rcfgSave => 'Zapisz';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Commity tworzone w Mergelio używają profilu «$label»: $name <$email>. Te wartości dotyczą gita poza Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Strategia ściągania w Mergelio to Rebase, więc Mergelio ściąga z --rebase niezależnie od tego ustawienia.';

  @override
  String get rcfgPullMergeApp =>
      'Strategia ściągania w Mergelio to Scalanie, które pozostawia decyzję gitowi: rozstrzyga to ustawienie.';

  @override
  String get rcfgPruneNote =>
      'Mergelio zawsze przycina przy pobieraniu; to ustawienie dotyczy gita poza Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio samo ustawia upstream przy pierwszym wypchnięciu gałęzi; to ustawienie dotyczy gita poza Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return 'Nie można zmienić $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'Nie można odczytać konfiguracji git: $error';
  }

  @override
  String get extOpenInEditor => 'Otwórz w edytorze';

  @override
  String get extOpenInDiffTool => 'Otwórz w narzędziu różnic';

  @override
  String get extOpenInMergeTool => 'Otwórz w narzędziu scalania';

  @override
  String extOpenInMergeToolNamed(String path) {
    return 'Otwórz $path w narzędziu scalania';
  }

  @override
  String get extMergeTool => 'Narzędzie scalania';

  @override
  String extFileMissing(String path) {
    return '$path nie ma w drzewie roboczym';
  }

  @override
  String get extBadCommand => 'Nie można odczytać polecenia edytora';

  @override
  String get extBadCommandHint =>
      'Sprawdź cudzysłowy w Preferencje → Ogólne → Otwieraj pliki w.';

  @override
  String extLaunchFailed(String program) {
    return 'Nie można otworzyć $program';
  }

  @override
  String get extNoDiffTool => 'Nie ustawiono narzędzia różnic';

  @override
  String get extNoDiffToolHint =>
      'Ustaw je poleceniem: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'Nie ustawiono narzędzia scalania';

  @override
  String get extNoMergeToolHint =>
      'Ustaw je poleceniem: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool działa w terminalu';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio nie może wyświetlić narzędzia terminalowego. Ustaw narzędzie graficzne w diff.guitool lub merge.guitool.';

  @override
  String extToolFailed(String tool) {
    return '$tool zgłosił błąd';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return 'Rozwiązano $path w $tool';
  }

  @override
  String extStillConflicted(String path) {
    return '$path nadal ma konflikty';
  }

  @override
  String get extStillConflictedHint =>
      'Narzędzie scalania nie zgłosiło powodzenia, więc git pozostawił plik nierozwiązany.';

  @override
  String get prefsOpenFilesWith => 'Otwieraj pliki w';

  @override
  String get extEditorSystem => 'Domyślna aplikacja systemowa';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Własne';

  @override
  String get extEditorCommandLabel => 'Polecenie edytora';

  @override
  String get extEditorPlaceholders => 'Wstawiane:';

  @override
  String get extOpenIn => 'Otwórz w…';

  @override
  String extTooManyDiffTools(int count) {
    return 'Otwarte narzędzia różnic: $count';
  }

  @override
  String get extTooManyDiffToolsHint => 'Zamknij jedno, aby otworzyć kolejne.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path został usunięty po jednej stronie';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Narzędzie scalania tego nie rozstrzygnie. Zachowaj jedną stronę lub usuń plik tutaj.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool może być nadal otwarty';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio przestało na niego czekać. Plik pozostaje w konflikcie, a to, co narzędzie teraz zapisze, nie zostanie przygotowane.';

  @override
  String get menuAddNote => 'Dodaj notatkę…';

  @override
  String get menuEditNote => 'Edytuj notatkę…';

  @override
  String get menuRemoveNote => 'Usuń notatkę';

  @override
  String get cdNote => 'Notatka';

  @override
  String get cdNoteUnreadable => 'Nie można odczytać notatki';

  @override
  String get cdCopyNote => 'Kopiuj notatkę';

  @override
  String get noteAddTitle => 'Dodaj notatkę';

  @override
  String get noteEditTitle => 'Edytuj notatkę';

  @override
  String get noteHint =>
      'Notatka jest dołączana do commita bez jego zmieniania. Zapisz pustą, aby ją usunąć. Notatki pozostają na tym komputerze, dopóki nie wypchniesz ich z menu repozytorium zdalnego.';

  @override
  String get sbPushNotes => 'Wypchnij notatki';

  @override
  String get sbFetchNotes => 'Pobierz notatki';

  @override
  String actSetNote(String sha) {
    return 'Zapisanie notatki do $sha';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Usunięcie notatki z $sha';
  }

  @override
  String actPushNotes(String remote) {
    return 'Wypchnięcie notatek do $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Pobranie notatek z $remote';
  }

  @override
  String actFetchPr(int number) {
    return 'Pobranie pull requesta #$number';
  }

  @override
  String actFetchMr(int number) {
    return 'Pobranie merge requesta !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin go nie ma. Mógł zostać usunięty albo origin nie jest repozytorium, w którym go otwarto.';

  @override
  String get actPrMovedWhileOpening =>
      'Request zmienił się podczas otwierania. Spróbuj ponownie.';

  @override
  String get actPrTargetUnusable =>
      'Request jest skierowany do gałęzi o nazwie, której git nie może pobrać.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin nie ma gałęzi $branch, do której jest skierowany request.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch jest już aktualna';
  }

  @override
  String get actNoNotesToPush => 'Brak notatek do wypchnięcia';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote nie ma notatek';
  }

  @override
  String get mdViewSource => 'Źródło';

  @override
  String get mdViewRendered => 'Podgląd';

  @override
  String get mdRemoteImageBlocked => 'Obrazy zdalne nie są wczytywane';

  @override
  String get mdSideAbsent => 'Plik nie istnieje po tej stronie';

  @override
  String get mdCouldNotOpenLink => 'Nie można otworzyć linku w przeglądarce';

  @override
  String ntfOpFinished(String op) {
    return '$op: zakończono';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op: niepowodzenie: $error';
  }

  @override
  String get ntfCloneFinished => 'Klonowanie zakończone';

  @override
  String ntfCloneFailed(String error) {
    return 'Klonowanie nie powiodło się: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'Otwarto PR $ref: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'Otwarto MR $ref: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'Scalono PR $ref';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'Scalono MR $ref';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'Zamknięto PR $ref';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'Zamknięto MR $ref';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref nie jest już otwarty';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref nie jest już otwarty';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI zaliczone na $branch';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI niezaliczone na $branch';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI zaliczone na $branch ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI niezaliczone na $branch ($ref)';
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
      other: 'Otwarto $n PR',
      many: 'Otwarto $n PR',
      few: 'Otwarto $n PR',
      one: 'Otwarto $n PR',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Otwarto $n MR',
      many: 'Otwarto $n MR',
      few: 'Otwarto $n MR',
      one: 'Otwarto $n MR',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zamknięto $n PR',
      many: 'Zamknięto $n PR',
      few: 'Zamknięto $n PR',
      one: 'Zamknięto $n PR',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zamknięto $n MR',
      many: 'Zamknięto $n MR',
      few: 'Zamknięto $n MR',
      one: 'Zamknięto $n MR',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI niezaliczone na $n commita',
      many: 'CI niezaliczone na $n commitach',
      few: 'CI niezaliczone na $n commitach',
      one: 'CI niezaliczone na $n commicie',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI zaliczone na $n commita',
      many: 'CI zaliczone na $n commitach',
      few: 'CI zaliczone na $n commitach',
      one: 'CI zaliczone na $n commicie',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Powiadomienia';

  @override
  String get ntfMaster => 'Powiadomienia na pulpicie';

  @override
  String get ntfEventLongOps => 'Zakończenie długich operacji';

  @override
  String get ntfEventCi => 'Wyniki CI';

  @override
  String get ntfEventPullRequests => 'Zmiany w pull requestach';

  @override
  String get ntfLongOpThreshold => 'Powiadamiaj o operacjach dłuższych niż';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n s';
  }

  @override
  String get ntfForgeHelp =>
      'Powiadomienia o CI i pull requestach obejmują każdy otwarty pull request w repozytorium oraz bieżącą gałąź. Sprawdzają GitHub/GitLab w tle, gdy Mergelio nie jest aktywne, i tylko dla otwartych repozytoriów, w których je włączono.';

  @override
  String get ntfRepoSection => 'Powiadomienia dla tego repozytorium';

  @override
  String get ntfRepoMasterOff =>
      'Powiadomienia na pulpicie są wyłączone w ustawieniach globalnych, więc nic nie będzie wyświetlane, dopóki nie zostaną włączone.';

  @override
  String ntfUseGlobal(String state) {
    return 'Użyj globalnego ($state)';
  }

  @override
  String get ntfOn => 'Wł.';

  @override
  String get ntfOff => 'Wył.';

  @override
  String get ntfNoForge =>
      'Brak konta forge dla tego repozytorium — powiadomienia o CI i pull requestach nie mogą działać.';

  @override
  String get prefsTabNetwork => 'Sieć';

  @override
  String get proxyTitle =>
      'Proxy dla pull requestów i sprawdzania aktualizacji';

  @override
  String get proxyModeAuto => 'Tak jak git';

  @override
  String get proxyModeManual => 'Ręcznie';

  @override
  String get proxyModeOff => 'Bez proxy';

  @override
  String get proxyUrlLabel => 'URL proxy';

  @override
  String get proxyStatusDirect => 'Obecnie: połączenie bezpośrednie';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Obecnie: połączenie bezpośrednie, ustawione przez $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Obecnie: przez $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Obecnie: przez $address, z $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting wskazuje proxy SOCKS lub https://, którego własne żądania Mergelio nie mogą użyć, więc idą bezpośrednio.';
  }

  @override
  String get proxyAutoNote =>
      'Używa http.proxy z globalnej lub systemowej konfiguracji gita, a następnie zmiennych środowiskowych HTTPS_PROXY, http_proxy i ALL_PROXY, pomijając hosty wymienione w NO_PROXY. Proxy ustawione w konfiguracji jednego repozytorium dotyczy tylko poleceń git w tym repozytorium.';

  @override
  String get proxyGuiEnvNote =>
      'Aplikacje otwierane z Findera lub Docka nie widzą zmiennych eksportowanych w profilu powłoki. Ustaw http.proxy gita, aby objąć każde uruchomienie.';

  @override
  String get proxyGitNote =>
      'Własne polecenia gita — fetch, pull, push, clone — zawsze stosują się do konfiguracji gita.';

  @override
  String get proxyManualNote =>
      'Każde żądanie przechodzi przez to proxy, także do hostów wymienionych w NO_PROXY.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'Nie można wysłać nazwy użytkownika i hasła z $setting: Mergelio potrzebuje obu, bez \';\' w żadnym z nich i bez \':\' w nazwie użytkownika. Proxy, które ich wymaga, odrzuci te żądania.';
  }

  @override
  String get proxyForGit => 'Używaj tego ustawienia także dla poleceń git';

  @override
  String get proxyForGitNote =>
      'Fetch, pull, push i clone przez https używają tego ustawienia zamiast własnej konfiguracji proxy gita. Proxy skonfigurowane w gicie dla konkretnego URL nadal ma pierwszeństwo, a zdalne repozytoria ssh nie są objęte.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version nie obsługuje tego ustawienia; wymagany jest git 2.31 lub nowszy, więc polecenia git zachowują własną konfigurację proxy.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'łączą się',
      many: 'łączą się',
      few: 'łączą się',
      one: 'łączy się',
    );
    return 'W $repo $remotes $_temp0 przez ssh, czego to ustawienie nie obejmuje: git wysyła ruch ssh bezpośrednio do serwera.';
  }

  @override
  String get convTitle => 'ROZMOWA';

  @override
  String convTitleCount(int count) {
    return 'ROZMOWA ($count)';
  }

  @override
  String get convCommentsTitle => 'KOMENTARZE';

  @override
  String convCommentsTitleCount(int count) {
    return 'KOMENTARZE ($count)';
  }

  @override
  String get convEmpty => 'Brak komentarzy.';

  @override
  String get convApproved => 'Zatwierdzono';

  @override
  String get convChangesRequested => 'Zażądano zmian';

  @override
  String get convCommented => 'Skomentowano';

  @override
  String get convDismissed => 'Odrzucono';

  @override
  String convApprovedBy(String names) {
    return 'Zatwierdzili: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Zażądali zmian: $names';
  }

  @override
  String get convOutdated => 'Nieaktualne';

  @override
  String get convResolved => 'Rozwiązane';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Dyskusja wyświetlona do $dateString. Otwórz w przeglądarce, aby zobaczyć resztę.';
  }

  @override
  String get convTruncatedUndated =>
      'Wyświetlono tylko część dyskusji. Otwórz w przeglądarce, aby zobaczyć resztę.';

  @override
  String get convRefresh => 'Odśwież rozmowę';

  @override
  String get fwComposerHint => 'Dodaj komentarz';

  @override
  String get fwComment => 'Skomentuj';

  @override
  String get fwApprove => 'Zatwierdź';

  @override
  String get fwRequestChanges => 'Zażądaj zmian';

  @override
  String get fwReply => 'Odpowiedz';

  @override
  String get fwReplyHint => 'Napisz odpowiedź';

  @override
  String get fwSend => 'Wyślij';

  @override
  String get fwPosted => 'Opublikowano komentarz';

  @override
  String get fwReplied => 'Opublikowano odpowiedź';

  @override
  String get fwApprovedDone => 'Zatwierdzono';

  @override
  String get fwChangesRequestedDone => 'Zażądano zmian';

  @override
  String fwFailed(String forge) {
    return 'Nie można opublikować w $forge';
  }

  @override
  String get fwBlockedOff =>
      'Akcje w serwisie forge są wyłączone. Włącz je w Preferencje → Poświadczenia, aby komentować i recenzować tutaj.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Dodaj token $forge w Preferencje → Poświadczenia, aby komentować i recenzować tutaj.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Ten token pozwala tylko na odczyt. Komentowanie i recenzowanie wymagają zakresu „$scope”.';
  }

  @override
  String get fwBlockedNoForge =>
      'To repozytorium nie jest w serwisie forge, w którym Mergelio może zapisywać.';

  @override
  String get fwCheckingAccess => 'Sprawdzanie uprawnień tego tokena…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge odmówił: ten token lub konto nie ma tu takich uprawnień.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge odrzucił: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge odrzucił zmianę.';
  }

  @override
  String get pfForgeWrites => 'Zezwalaj na akcje w serwisie forge';

  @override
  String get pfForgeWritesBody =>
      'Pozwala Mergelio tworzyć pull i merge requesty, komentować, odpowiadać, przesyłać recenzje, scalać, zamykać lub ponownie otwierać je, ponownie uruchamiać nieudane CI oraz tworzyć, komentować, zamykać, ponownie otwierać i etykietować zgłoszenia przy użyciu Twojego tokena — każdorazowo tylko po kliknięciu. Wyłączone: Mergelio tylko odczytuje dane z serwisów forge.';

  @override
  String get fwMaybeSent =>
      'Brak odpowiedzi na czas — mogło to zostać opublikowane mimo to. Sprawdź rozmowę przed ponownym wysłaniem.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'Komentarz nie został opublikowany: $reason';
  }

  @override
  String get fwMerge => 'Scal…';

  @override
  String fwMergeTitle(String label, String target) {
    return 'Scalić $label z $target?';
  }

  @override
  String get fwMergeMethodMerge => 'Utwórz commit scalający';

  @override
  String get fwMergeMethodSquash => 'Squash i scal';

  @override
  String get fwMergeMethodRebase => 'Rebase i scal';

  @override
  String get fwMergeConfirm => 'Scal';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge wykonuje scalenie po swojej stronie — Mergelio niczego nie zatwierdza lokalnie. Pobierz później, aby zobaczyć je tutaj. Tego nie można cofnąć z poziomu Mergelio.';
  }

  @override
  String get fwMergedDone => 'Scalono';

  @override
  String get fwMergeHeadMoved =>
      'Od otwarcia tego przeglądu wypchnięto nowe commity. Otwórz przegląd ponownie, aby scalić to, co zostało przejrzane.';

  @override
  String get fwMergeNoMethod =>
      'To repozytorium nie dopuszcza żadnej metody scalania, której Mergelio może użyć.';

  @override
  String get fwClose => 'Zamknij';

  @override
  String get fwReopen => 'Otwórz ponownie';

  @override
  String get fwClosedDone => 'Zamknięto';

  @override
  String get fwReopenedDone => 'Otwarto ponownie';

  @override
  String get fwRerun => 'Uruchom ponownie nieudane';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ponowne uruchamianie $count nieudanego przebiegu',
      many: 'Ponowne uruchamianie $count nieudanych przebiegów',
      few: 'Ponowne uruchamianie $count nieudanych przebiegów',
      one: 'Ponowne uruchamianie $count nieudanego przebiegu',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Brak nieudanego przebiegu, który $forge może uruchomić ponownie';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nie można było uruchomić ponownie',
      many: '$count nie można było uruchomić ponownie',
      few: '$count nie można było uruchomić ponownie',
      one: '$count nie można było uruchomić ponownie',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge pokazuje teraz inne różnice dla tego requesta. Otwórz przegląd ponownie, aby skomentować aktualny stan.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Skomentuj wiersz $line';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Skomentuj wiersze $start–$end';
  }

  @override
  String get rcCommentThisLine => 'Skomentuj ten wiersz';

  @override
  String get rcCommentHint => 'Skomentuj te wiersze';

  @override
  String get rcAddToReview => 'Dodaj do recenzji';

  @override
  String get rcSave => 'Zapisz';

  @override
  String get rcEdit => 'Edytuj';

  @override
  String get rcDelete => 'Usuń';

  @override
  String get rcPending => 'Oczekujący';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oczekującego komentarza',
      many: '$count oczekujących komentarzy',
      few: '$count oczekujące komentarze',
      one: '$count oczekujący komentarz',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Prześlij recenzję…';

  @override
  String get rcDiscard => 'Odrzuć';

  @override
  String get rcDiscardTitle => 'Odrzucić oczekujące komentarze?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count napisanego komentarza zostanie utracone.',
      many: '$count napisanych komentarzy zostanie utraconych.',
      few: '$count napisane komentarze zostaną utracone.',
      one: '$count napisany komentarz zostanie utracony.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Napisane dla innej wersji tego requesta, więc nie można ich już wysłać. Skopiuj to, czego potrzebujesz, a następnie je odrzuć.';

  @override
  String rcSubmitTitle(String label) {
    return 'Recenzja $label';
  }

  @override
  String get rcSummaryHint => 'Podsumowanie (opcjonalnie)';

  @override
  String get rcSummaryNeeded => 'Żądanie zmian wymaga podsumowania.';

  @override
  String get rcSubmit => 'Prześlij';

  @override
  String get rcSubmitted => 'Przesłano recenzję';

  @override
  String get rcDropTitle => 'Odrzucić pisany komentarz?';

  @override
  String get rcDropBody => 'To, co w nim napisano, zostanie utracone.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'Masz nieopublikowane wersje robocze komentarzy do tego requesta w $forge. Najpierw je tam opublikuj lub usuń — wysłanie tej recenzji również by je opublikowało.';
  }

  @override
  String get rcSubmitDropTitle => 'Przesłać bez pisanego komentarza?';

  @override
  String get rcSubmitDropBody =>
      'Nie jest jeszcze częścią recenzji i zostanie utracony. Najpierw go dodaj lub zapisz, aby wysłać go razem z pozostałymi.';

  @override
  String get rcSubmitDropConfirm => 'Prześlij bez niego';

  @override
  String rcWhyTwoDot(String mode) {
    return 'Komentarze do wierszy pisze się w widoku „$mode” — tym, który pokazuje własne różnice requesta.';
  }

  @override
  String get cprTitlePr => 'Utwórz pull request';

  @override
  String get cprTitleMr => 'Utwórz merge request';

  @override
  String get cprTitleLabel => 'Tytuł';

  @override
  String get cprDescriptionLabel => 'Opis';

  @override
  String get cprTargetHint => 'Gałąź docelowa';

  @override
  String get cprDraft => 'Utwórz jako szkic';

  @override
  String cprPublishNote(String branch) {
    return 'Gałęzi $branch nie ma jeszcze w origin. Najpierw zostanie tam wypchnięta i ustawiona do jej śledzenia.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Najpierw wypchnij $count nowego commita',
      many: 'Najpierw wypchnij $count nowych commitów',
      few: 'Najpierw wypchnij $count nowe commity',
      one: 'Najpierw wypchnij $count nowy commit',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Utwórz';

  @override
  String get cprPushAndCreate => 'Wypchnij i utwórz';

  @override
  String get cprOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String cprCreatedPr(int number) {
    return 'Utworzono pull request #$number';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Utworzono merge request !$number';
  }

  @override
  String get cprOpenReview => 'Przegląd';

  @override
  String get cprMaybeCreatedPr =>
      'Brak odpowiedzi na czas — mógł zostać utworzony mimo to. Sprawdź pull requesty przed ponownym utworzeniem.';

  @override
  String get cprMaybeCreatedMr =>
      'Brak odpowiedzi na czas — mógł zostać utworzony mimo to. Sprawdź merge requesty przed ponownym utworzeniem.';

  @override
  String actPushBranch(String branch) {
    return 'Wypchnięcie $branch';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Origin nie ma jeszcze $count commita z $branch — strona requesta pokazuje tylko to, co ma origin',
      many:
          'Origin nie ma jeszcze $count commitów z $branch — strona requesta pokazuje tylko to, co ma origin',
      few:
          'Origin nie ma jeszcze $count commitów z $branch — strona requesta pokazuje tylko to, co ma origin',
      one:
          'Origin nie ma jeszcze $count commita z $branch — strona requesta pokazuje tylko to, co ma origin',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Wypchnij';

  @override
  String cprAccessUnknown(String forge) {
    return 'Nie można sprawdzić uprawnień tokena $forge, więc zamiast tego otwarto stronę requesta';
  }

  @override
  String get cprOpenedInBrowser => 'Otwarto w przeglądarce';

  @override
  String get cprHintOffPr =>
      'Aby tworzyć pull requesty w Mergelio, włącz „Zezwalaj na akcje w serwisie forge” w Preferencje → Poświadczenia.';

  @override
  String get cprHintOffMr =>
      'Aby tworzyć merge requesty w Mergelio, włącz „Zezwalaj na akcje w serwisie forge” w Preferencje → Poświadczenia.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Aby tworzyć pull requesty w Mergelio, dodaj token $forge w Preferencje → Poświadczenia.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Aby tworzyć merge requesty w Mergelio, dodaj token $forge w Preferencje → Poświadczenia.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Ten token pozwala tylko na odczyt. Tworzenie pull requestów w Mergelio wymaga zakresu „$scope”.';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Ten token pozwala tylko na odczyt. Tworzenie merge requestów w Mergelio wymaga zakresu „$scope”.';
  }

  @override
  String get ixClose => 'Zamknij zgłoszenie';

  @override
  String get ixReopen => 'Otwórz ponownie zgłoszenie';

  @override
  String get ixClosedDone => 'Zamknięto zgłoszenie';

  @override
  String get ixReopenedDone => 'Ponownie otwarto zgłoszenie';

  @override
  String get ixLabels => 'Etykiety…';

  @override
  String ixLabelsTitle(int number) {
    return 'Etykiety #$number';
  }

  @override
  String get ixLabelsNone =>
      'To repozytorium nie ma jeszcze etykiet. Etykiety tworzy się w serwisie forge.';

  @override
  String get ixLabelsSave => 'Zapisz';

  @override
  String get ixLabelsDone => 'Zaktualizowano etykiety';

  @override
  String get ixNew => 'Nowe zgłoszenie';

  @override
  String ixCreated(int number) {
    return 'Utworzono zgłoszenie #$number';
  }

  @override
  String get ixOpenIssue => 'Otwórz';

  @override
  String get ixMaybeCreated =>
      'Brak odpowiedzi na czas — mogło zostać utworzone mimo to. Sprawdź zgłoszenia przed ponownym utworzeniem.';

  @override
  String ixAccessUnknown(String forge) {
    return 'Nie można sprawdzić uprawnień tokena $forge, więc zamiast tego otwarto stronę nowego zgłoszenia';
  }

  @override
  String get ixHintOff =>
      'Aby tworzyć zgłoszenia w Mergelio, włącz „Zezwalaj na akcje w serwisie forge” w Preferencje → Poświadczenia.';

  @override
  String ixHintNoToken(String forge) {
    return 'Aby tworzyć zgłoszenia w Mergelio, dodaj token $forge w Preferencje → Poświadczenia.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Ten token pozwala tylko na odczyt. Tworzenie zgłoszeń w Mergelio wymaga zakresu „$scope”.';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'Nie można otworzyć strony nowego zgłoszenia w przeglądarce';

  @override
  String get prefsTabAi => 'AI';

  @override
  String get aiOllamaTitle => 'Modele lokalne (Ollama)';

  @override
  String get aiOllamaEnable => 'Używaj lokalnych modeli Ollama';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio komunikuje się tylko z serwerem Ollama pod poniższym adresem. Gdy ta opcja jest wyłączona, nic nie jest kontaktowane.';

  @override
  String get aiOllamaAddress => 'Adres serwera';

  @override
  String get aiOllamaAddressInvalid =>
      'Wpisz adres http:// lub https:// bez nazwy użytkownika i hasła, np. http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Sprawdzanie…';

  @override
  String aiOllamaConnected(String version) {
    return 'Połączono — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama nie działa pod adresem $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'Pod tym adresem coś odpowiedziało, ale to nie jest Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'Serwer odpowiedział kodem HTTP $code. Jeśli Ollama działa za proxy, sprawdź, czy przepuszcza ono żądania.';
  }

  @override
  String get aiOllamaRefresh => 'Sprawdź ponownie';

  @override
  String get aiOllamaModel => 'Model';

  @override
  String get aiOllamaNoModels =>
      'Nie pobrano jeszcze żadnych modeli. Uruchom „ollama pull <model>” w terminalu, a następnie sprawdź ponownie.';

  @override
  String get aiOllamaModelsFailed =>
      'Nie można wyświetlić listy pobranych modeli';

  @override
  String get aiOllamaModelNone => 'Wybierz model';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model nie jest już pobrany na tym serwerze';
  }

  @override
  String get aiGenButton => 'Napisz komunikat z AI';

  @override
  String get aiGenTitle => 'Pisanie komunikatu commita';

  @override
  String aiGenWorking(String model) {
    return '$model pisze komunikat…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Twoje zmiany zostaną w tym celu wysłane do $host.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'Nie napisano komunikatu: $reason';
  }

  @override
  String get aiGenNothing => 'odpowiedź modelu nie zawierała komunikatu';

  @override
  String get aiGenOwnTitle => 'Napisz komunikat samodzielnie';

  @override
  String get aiGenOwnHint =>
      'To komunikat utworzony przez gita przez połączenie scalonych commitów. Zmień go lub pozostaw bez zmian.';

  @override
  String get aiGenKeep => 'Zachowaj komunikat gita';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Połączony commit $index z $count: $subject';
  }

  @override
  String get rbAiSquash => 'Pisz komunikaty połączonych commitów z AI';

  @override
  String rbAiSquashHint(String model) {
    return 'Po zakończeniu rebase $model napisze nowy komunikat dla każdego commita utworzonego przez squash. Można to anulować i napisać własny.';
  }

  @override
  String get aiMergeButton => 'Zaproponuj scalenie z AI';

  @override
  String get aiMergeAll => 'Zaproponuj wszystko z AI';

  @override
  String get aiMergeTitle => 'Scalanie konfliktu';

  @override
  String aiMergeWorking(String model) {
    return '$model scala konflikt…';
  }

  @override
  String get aiMergeSuggestion =>
      'Propozycja AI — sprawdź ją, a następnie użyj lub zmień. Nic nie zostanie rozwiązane, dopóki tego nie zrobisz.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Konflikt $index z $count w $path';
  }

  @override
  String get mergeLineByLine =>
      'Każdy wiersz został zmieniony tylko po jednej stronie, więc scalono to wiersz po wierszu od bazy. Sprawdź wynik, a następnie go użyj.';

  @override
  String get aiMergeReplaceTitle => 'Zastąpić Twoją edycję?';

  @override
  String get aiMergeReplaceBody =>
      'Wynik tego konfliktu zawiera Twoje zmiany. Nowa propozycja je zastąpi.';

  @override
  String get aiMergeReplace => 'Zastąp';

  @override
  String get insTitle => 'Statystyki repozytorium';

  @override
  String get insPaletteOpen => 'Statystyki repozytorium…';

  @override
  String get insPeriodAll => 'Cała historia';

  @override
  String get insPeriodYear => 'Ostatnie 12 miesięcy';

  @override
  String get insPeriodQuarter => 'Ostatnie 90 dni';

  @override
  String get insPeriodMonth => 'Ostatnie 30 dni';

  @override
  String get insStatCommits => 'Commity';

  @override
  String get insStatContributors => 'Autorzy';

  @override
  String get insStatLines => 'Zmienione wiersze';

  @override
  String get insStatFiles => 'Zmienione pliki';

  @override
  String get insActivity => 'Aktywność commitów';

  @override
  String get insPerWeek => 'na tydzień';

  @override
  String get insPerMonth => 'na miesiąc';

  @override
  String get insPerYear => 'na rok';

  @override
  String get insLoadFailed => 'Nie udało się odczytać historii.';

  @override
  String get insRetry => 'Spróbuj ponownie';

  @override
  String insWeekOf(String date) {
    return 'Tydzień od $date';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commita',
      many: '$count commitów',
      few: '$count commity',
      one: '$count commit',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'Autorzy';

  @override
  String get insFiles => 'Najczęściej zmieniane pliki';

  @override
  String insShowAll(int count) {
    return 'Pokaż wszystkich ($count)';
  }

  @override
  String get insShowFewer => 'Pokaż mniej';

  @override
  String get insOnlyAuthor => 'Pokaż tylko pracę tej osoby';

  @override
  String get insShowEveryone => 'Pokaż wszystkich';

  @override
  String get insEmpty => 'Brak commitów w tym okresie.';

  @override
  String get insFootnote =>
      'Commity scalające nie są liczone. Daty oznaczają, kiedy zmiana została napisana (data autora). Nazwy pochodzą z pliku .mailmap repozytorium.';

  @override
  String insTruncated(String count) {
    return 'Liczone jest tylko $count najnowszych commitów.';
  }
}
