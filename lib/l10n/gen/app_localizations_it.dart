// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get close => 'Chiudi';

  @override
  String get apply => 'Applica';

  @override
  String get import => 'Importa';

  @override
  String get export => 'Esporta';

  @override
  String get tooltipTerminal => 'Terminale (⌘`)';

  @override
  String get tooltipSearch => 'Cerca (⌘F)';

  @override
  String get tooltipPalette => 'Palette comandi (⌘K)';

  @override
  String get tooltipPreferences => 'Preferenze (⌘,)';

  @override
  String get tooltipProfiles => 'Profili';

  @override
  String get tooltipProjectFiles => 'File del progetto';

  @override
  String get tooltipHistory => 'Cronologia';

  @override
  String get opFetch => 'Fetch';

  @override
  String get opPull => 'Pull';

  @override
  String get opPullRebase => 'Pull (rebase)';

  @override
  String get opPush => 'Push';

  @override
  String get opPushOrigin => 'Push su origin';

  @override
  String get opForcePush => 'Force push (with lease)';

  @override
  String get opPushOptions => 'Push…';

  @override
  String get welcomeOpen => 'Apri';

  @override
  String get welcomeRecents => 'Repository recenti';

  @override
  String get welcomeNoRecents => 'Ancora nessun repository recente';

  @override
  String get prefsTitle => 'Preferenze';

  @override
  String get prefsTabGeneral => 'Generali';

  @override
  String get prefsTabAppearance => 'Aspetto';

  @override
  String get prefsTabShortcuts => 'Scorciatoie';

  @override
  String get prefsTabCredentials => 'Credenziali';

  @override
  String get prefsAutoFetch => 'Fetch automatico';

  @override
  String get prefsFetchNotesWithFetch => 'Scarica le note a ogni fetch';

  @override
  String get prefsAutoFetchInterval => 'Intervallo del fetch automatico';

  @override
  String get prefsConfirmDestructive => 'Conferma le azioni distruttive';

  @override
  String get prefsRestoreTabs => 'Ripristina le schede all\'avvio';

  @override
  String get prefsZoom => 'Zoom';

  @override
  String get prefsGroupStyle => 'Selettore gruppi';

  @override
  String get prefsPullStrategy => 'Strategia di pull';

  @override
  String get prefsPullAutostash => 'Autostash al pull';

  @override
  String get prefsDateFormat => 'Formato data';

  @override
  String get prefsGraphColumns => 'Colonne del grafo';

  @override
  String get prefsCompactRows => 'Righe compatte';

  @override
  String get prefsLanguage => 'Lingua';

  @override
  String get prefsTheme => 'Tema';

  @override
  String get prefsAccent => 'Colore principale';

  @override
  String get prefsBranchColours => 'Colori dei branch';

  @override
  String get prefsResetColours => 'Ripristina i colori';

  @override
  String get prefsSavedThemes => 'Temi salvati';

  @override
  String get prefsSaveCurrent => 'Salva attuale…';

  @override
  String get strategyMerge => 'merge';

  @override
  String get strategyRebase => 'rebase';

  @override
  String get dateMedium => 'medio';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'breve';

  @override
  String get prefsClockFormat => 'Orologio';

  @override
  String get clock24 => '24 ore';

  @override
  String get clock12 => '12 ore';

  @override
  String get themeDark => 'scuro';

  @override
  String get themeLight => 'chiaro';

  @override
  String get themeSystem => 'sistema';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get graphHistory => 'CRONOLOGIA';

  @override
  String get graphLoadingOlder => 'Caricamento dei commit meno recenti…';

  @override
  String get graphCompact => 'Compatto';

  @override
  String get filterHideMerges => 'Nascondi i merge';

  @override
  String get filterHideTags => 'Nascondi i tag';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'Nei diff…';

  @override
  String get searchContentHelp =>
      'Commit che hanno aggiunto o rimosso questo testo';

  @override
  String get searchContentRegexHelp =>
      'Commit con una riga aggiunta o rimossa che corrisponde a questa espressione regolare';

  @override
  String get searchRunning => 'Ricerca in corso…';

  @override
  String get searchNoMatches => 'Nessun risultato';

  @override
  String get searchAuthorHelp => 'Nome o email, cercati in tutta la cronologia';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Fino a $count altri risultati nella cronologia meno recente — carica altro',
      one:
          'Fino a $count altro risultato nella cronologia meno recente — carica altro',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Data';

  @override
  String get filterDateHelp => 'Filtra per data di creazione del commit';

  @override
  String get filterDateAny => 'Qualsiasi data';

  @override
  String get filterDateWeek => 'Ultimi 7 giorni';

  @override
  String get filterDateMonth => 'Ultimi 30 giorni';

  @override
  String get filterDateYear => 'Ultimi 12 mesi';

  @override
  String get filterDateCustom => 'Intervallo personalizzato…';

  @override
  String filterDateSince(String date) {
    return 'Dal $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'Fino al $date';
  }

  @override
  String get menuCheckout => 'Checkout di questo commit';

  @override
  String get menuCreateBranch => 'Crea branch qui';

  @override
  String get menuCreateTag => 'Crea tag qui';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'Revert';

  @override
  String get menuRebaseHere => 'Rebase fino a qui…';

  @override
  String get menuCreateFixup => 'Prepara fixup per questo commit';

  @override
  String get menuResetMixed => 'Reset qui (--mixed)';

  @override
  String get menuResetHard => 'Reset qui (--hard)';

  @override
  String get menuEditMessage => 'Modifica messaggio…';

  @override
  String get menuSplitCommit => 'Dividi commit…';

  @override
  String get menuCopySummary => 'Copia riepilogo';

  @override
  String get menuCopyDescription => 'Copia descrizione';

  @override
  String get menuCopyMessage => 'Copia messaggio';

  @override
  String get menuCopySha => 'Copia SHA';

  @override
  String get menuMarkCompare => 'Segna per il confronto';

  @override
  String get menuClearCompareMark => 'Rimuovi segno di confronto';

  @override
  String menuCompareWith(String ref) {
    return 'Confronta con $ref';
  }

  @override
  String get rewordTitle => 'Modifica messaggio di commit';

  @override
  String get commitMessageUnreadable =>
      'Impossibile leggere il messaggio di questo commit';

  @override
  String get rewordPushedTitle => 'Riscrivere un commit già inviato?';

  @override
  String rewordPushedBody(String branches) {
    return 'Questo commit è già su $branches. Cambiarne il messaggio riscrive la cronologia: il branch richiederà un force push e chi lo ha già scaricato con pull dovrà fare un reset.';
  }

  @override
  String get rewordPushedConfirm => 'Riscrivi comunque';

  @override
  String splitPushedBody(String branches) {
    return 'Questo commit è già su $branches. Dividerlo riscrive la cronologia: il branch richiederà un force push e chi lo ha già scaricato con pull dovrà fare un reset.';
  }

  @override
  String get mergeResolveConflicts => 'Risolvi i conflitti';

  @override
  String get mergeRebase => 'Rebase';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Revert $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Merge di $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Merge di $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total risolti';
  }

  @override
  String get mergeNextUnresolved => 'Prossimo non risolto';

  @override
  String get mergeAbort => 'Interrompi';

  @override
  String get mergeResolve => 'Risolvi';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Commit $sha di $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'Modifiche nell\'albero di lavoro';

  @override
  String get a11yCommitGraph => 'Grafo della cronologia dei commit';

  @override
  String get shellAddRepository => 'Aggiungi repository';

  @override
  String get shellOpenRepoMenu => 'Apri…';

  @override
  String get shellCloneRepoMenu => 'Clona…';

  @override
  String get shellCreateRepoMenu => 'Crea…';

  @override
  String get shellOpenRecentMenu => 'Apri recenti';

  @override
  String get shellRepoGroup => 'Gruppo di repository';

  @override
  String get shellAllGroups => 'Tutti';

  @override
  String get shellNewGroup => 'Nuovo gruppo';

  @override
  String get shellNewGroupMenu => 'Nuovo gruppo…';

  @override
  String get shellGroupName => 'Nome del gruppo';

  @override
  String get shellRenameGroup => 'Rinomina gruppo';

  @override
  String get shellRenameMenu => 'Rinomina…';

  @override
  String get shellRenameGroupMenu => 'Rinomina gruppo…';

  @override
  String get shellDeleteGroupTitle => 'Eliminare il gruppo?';

  @override
  String get shellDeleteGroupMenu => 'Elimina gruppo…';

  @override
  String shellDeleteGroupBody(String name) {
    return '\"$name\" verrà rimosso dal selettore. I repository che contiene restano aperti, senza gruppo.';
  }

  @override
  String get shellCloseTab => 'Chiudi scheda';

  @override
  String get shellCloseOthers => 'Chiudi le altre';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Rimuovi da $name';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Sposta in $name';
  }

  @override
  String get tabWorktree => 'Worktree';

  @override
  String tabWorktreeOf(String parent) {
    return 'Worktree di $parent';
  }

  @override
  String get wtAdd => 'Aggiungi worktree';

  @override
  String get wtLocation => 'Posizione';

  @override
  String get wtBrowse => 'Sfoglia…';

  @override
  String get wtNewBranch => 'Nuovo branch';

  @override
  String get wtFrom => 'da';

  @override
  String get wtExistingBranch => 'Branch esistente';

  @override
  String get wtDetachedAt => 'Scollegato su';

  @override
  String wtHeldBy(String name) {
    return '— in $name';
  }

  @override
  String get wtBranchExists => 'Questo branch esiste già';

  @override
  String get wtDirNotEmpty => 'Questa cartella non è vuota';

  @override
  String get wtSubmodulesNote =>
      'In un nuovo worktree i submodule non vengono estratti; inizializzali tu stesso lì.';

  @override
  String get wtOpenInNewTab => 'Apri in una nuova scheda';

  @override
  String get wtRemoveTitle => 'Rimuovere il worktree?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Branch estratto: $branch';
  }

  @override
  String get wtDirDeleted => 'La cartella verrà eliminata.';

  @override
  String get wtRemove => 'Rimuovi';

  @override
  String get wtHasChangesTitle => 'Il worktree contiene modifiche';

  @override
  String get wtForcingDiscards =>
      'Forzando la rimozione, quelle modifiche andranno perse.';

  @override
  String get wtForceRemove => 'Forza rimozione';

  @override
  String get wtMoveTitle => 'Sposta worktree';

  @override
  String get wtAlreadyThere => 'Si trova già in questa posizione';

  @override
  String wtNewLocationFor(String name) {
    return 'Nuova posizione per $name';
  }

  @override
  String get wtMove => 'Sposta';

  @override
  String get wtAlreadyCheckedOut => 'Già estratto';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch è estratto nel worktree in';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Se esegui comunque il checkout, il branch sarà in due posti contemporaneamente: i commit fatti in uno lasceranno indietro l\'altro.';

  @override
  String get wtCheckoutAnyway => 'Esegui comunque il checkout';

  @override
  String get wtOpenWorktree => 'Apri worktree';

  @override
  String get wtPruneTitle => 'Elimina worktree obsoleti';

  @override
  String get wtNothingToPrune => 'Niente da eliminare.';

  @override
  String get wtEntriesWillBeRemoved => 'Queste voci verranno rimosse:';

  @override
  String get wtPrune => 'Elimina';

  @override
  String get sbRepository => 'Repository';

  @override
  String get sbCollapse => 'Comprimi';

  @override
  String get sbCouldNotRead => 'Impossibile leggere il repository';

  @override
  String get sbRetry => 'Riprova';

  @override
  String get sbBranches => 'Branch';

  @override
  String get sbNoBranches => 'Nessun branch';

  @override
  String get sbRemotes => 'Remote';

  @override
  String get sbNoRemotes => 'Nessun remote';

  @override
  String get sbTags => 'Tag';

  @override
  String get sbNoTags => 'Nessun tag';

  @override
  String get sbStashes => 'Stash';

  @override
  String get sbNoStashes => 'Nessuno stash';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'Nessuna voce nel reflog';

  @override
  String get sbCopySha => 'Copia SHA';

  @override
  String get sbReflogFailed => 'Impossibile leggere il reflog';

  @override
  String sbReflogTruncated(int count) {
    return 'Sono mostrate le prime $count voci';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return 'Eseguire il checkout di $sha?';
  }

  @override
  String get sbReflogDetachBody =>
      'HEAD resterà scollegato su questo commit. Nessun branch viene spostato, quindi puoi tornare al branch su cui eri in qualsiasi momento.';

  @override
  String get sbReflogDetach => 'Checkout';

  @override
  String get sbReflogFilter => 'Filtra voci';

  @override
  String get sbReflogNoMatches => 'Nessuna voce corrispondente';

  @override
  String get sbBranchFilter => 'Filtra branch';

  @override
  String get sbBranchNoMatches => 'Nessun branch corrispondente';

  @override
  String get sbClearFilter => 'Cancella filtro';

  @override
  String get grfHide => 'Nascondi nel grafo';

  @override
  String get grfShow => 'Mostra nel grafo';

  @override
  String get grfSolo => 'Solo questo nel grafo';

  @override
  String get grfUnsolo => 'Mostra anche gli altri';

  @override
  String get grfHiddenMark => 'Nascosto nel grafo';

  @override
  String get grfSoloMark => 'Unico mostrato nel grafo';

  @override
  String grfBarSolo(String names) {
    return 'Il grafo mostra solo $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branch nascosti nel grafo',
      one: '$count branch nascosto nel grafo',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Mostra tutti';

  @override
  String get sbSubmodules => 'Submodule';

  @override
  String get sbNoSubmodules => 'Nessun submodule';

  @override
  String get sbAddRemoteRow => 'Aggiungi remote…';

  @override
  String get sbAddRemoteTitle => 'Aggiungi remote';

  @override
  String get sbAdd => 'Aggiungi';

  @override
  String get sbAddSubmoduleRow => 'Aggiungi submodule…';

  @override
  String get sbPop => 'Pop';

  @override
  String get sbInit => 'Init';

  @override
  String get sbUpdate => 'Aggiorna';

  @override
  String get sbUpdateToRemote => 'Aggiorna al remote';

  @override
  String get sbSync => 'Sincronizza';

  @override
  String get sbDeinit => 'Deinit';

  @override
  String get sbReset => 'Reset';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return 'Reset di $branch su $upstream?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commit non inviati su $branch verranno rimossi. Puoi annullare l\'operazione.',
      one:
          '$count commit non inviato su $branch verrà rimosso. Puoi annullare l\'operazione.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch verrà spostato su $upstream. Puoi annullare l\'operazione.';
  }

  @override
  String get sbCheckout => 'Checkout';

  @override
  String get sbMergeIntoCurrent => 'Merge nel branch attuale';

  @override
  String get sbRebaseOntoCurrent => 'Rebase sul branch attuale';

  @override
  String get sbCompareWithCurrent => 'Confronta con l\'attuale';

  @override
  String get sbSetUpstreamItem => 'Imposta upstream…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Imposta upstream per $branch';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'es. origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Reset al remote…';

  @override
  String get sbRenameItem => 'Rinomina…';

  @override
  String get sbRenameBranchTitle => 'Rinomina branch';

  @override
  String get sbDeleteBranch => 'Elimina branch';

  @override
  String sbDeleteBranchTitle(String branch) {
    return 'Eliminare $branch?';
  }

  @override
  String get sbDeleteBranchBody =>
      'Il ref del branch verrà rimosso. Puoi annullare l\'operazione.';

  @override
  String get sbDeleteBranchAndRemote => 'Elimina branch e remoto…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return 'Eliminare $branch e $upstream?';
  }

  @override
  String get sbDeleteBothBody =>
      'Il branch verrà rimosso qui e sul remote. Solo la parte locale si può annullare.';

  @override
  String get sbDeleteBoth => 'Elimina entrambi';

  @override
  String sbCheckedOutIn(String name) {
    return 'Estratto in $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return 'Merge di «$source» in «$target»';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Rebase di «$source» su «$target»';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Fast-forward di «$target» a «$source»';
  }

  @override
  String bdMoveHere(String source, String target) {
    return 'Sposta «$source» su «$target»';
  }

  @override
  String bdResetSoft(String source, String target) {
    return 'Reset di «$source» su «$target» (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return 'Reset di «$source» su «$target» (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return 'Reset di «$source» su «$target» (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Cherry-pick di «$target» su «$source»';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Passa a «$target» ed esegue il merge di «$source» in esso.';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Passa a «$source» e riapplica i suoi commit su «$target».';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Porta avanti «$target» fino a «$source». Non viene creato alcun nuovo commit.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Fa puntare «$source» a «$target» senza passarci. I commit presenti solo in «$source» potrebbero diventare irraggiungibili; Annulla lo riporta indietro.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Sposta «$source» su «$target». Le modifiche dei commit lasciati indietro restano in stage.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Sposta «$source» su «$target». Le modifiche dei commit lasciati indietro restano nell\'albero di lavoro, fuori dallo stage.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Sposta «$source» su «$target» ed elimina i commit lasciati indietro. Il lavoro non committato viene prima messo in uno stash.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Passa a «$source» e applica sopra il commit «$target».';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Clic per mostrarne la punta · doppio clic per passare a $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Clic per mostrarne la punta · doppio clic per il checkout di $name';
  }

  @override
  String get sbHasLocalBranch => 'Ha un branch locale';

  @override
  String sbSwitchTo(String branch) {
    return 'Passa a $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return 'Checkout di $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return 'Merge di $name nel branch attuale';
  }

  @override
  String sbResetToThis(String branch) {
    return 'Reset di $branch a questo';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'Il branch verrà eliminato su $remote. Un eventuale branch locale con lo stesso nome resta. L\'operazione non può essere annullata.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return 'Elimina $name…';
  }

  @override
  String sbFetchRemote(String remote) {
    return 'Fetch di $remote';
  }

  @override
  String get sbPrune => 'Pulisci';

  @override
  String get sbCopyUrl => 'Copia URL';

  @override
  String get sbEditRemoteTitle => 'Modifica remote';

  @override
  String get sbEditRemoteItem => 'Modifica remote…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'Rimuovere il remote $remote?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Anche i suoi branch di tracciamento remoto verranno rimossi. Annulla ripristina il remote; esegui un fetch per recuperare i branch.';

  @override
  String get sbRemove => 'Rimuovi';

  @override
  String get sbRemoveRemoteItem => 'Rimuovi remote…';

  @override
  String get sbPushTag => 'Push del tag';

  @override
  String get sbDeleteRemoteTag => 'Elimina tag sul remote…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return 'Eliminare il tag $tag su $remote?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'Il tag verrà rimosso dal remote. Il tag locale resta e l\'operazione non può essere annullata.';

  @override
  String get sbCopyName => 'Copia nome';

  @override
  String sbCopyNamed(String name) {
    return 'Copia «$name»';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'Eliminare il tag $tag?';
  }

  @override
  String get sbDeleteTagBody =>
      'Il tag verrà rimosso in locale. Puoi annullare l\'operazione.';

  @override
  String get sbDeleteTag => 'Elimina tag';

  @override
  String get sbRenameTagTitle => 'Rinomina tag';

  @override
  String get sbCheckoutDetached => 'Checkout (HEAD scollegato)';

  @override
  String get sbCreateBranchFromTag => 'Crea branch dal tag…';

  @override
  String sbDropStashTitle(String ref) {
    return 'Eliminare $ref?';
  }

  @override
  String get sbDropStashBody =>
      'Lo stash verrà eliminato. Puoi ripristinarlo con Annulla nella notifica.';

  @override
  String get sbDrop => 'Elimina';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'Il submodule in $path verrà deinizializzato e rimosso da .gitmodules. L\'operazione non può essere annullata.';
  }

  @override
  String get discard => 'Scarta';

  @override
  String get create => 'Crea';

  @override
  String get edit => 'Modifica';

  @override
  String get rename => 'Rinomina';

  @override
  String get commonUnsavedChanges => 'Modifiche non salvate';

  @override
  String get commonFileChangedOnDisk => 'File modificato su disco';

  @override
  String get commonOverwrite => 'Sovrascrivi';

  @override
  String get diffDiscardEditsTitle => 'Scartare le modifiche?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'Ciò che hai scritto qui non è stato salvato in $path.';
  }

  @override
  String get diffSelectAll => 'Seleziona tutto';

  @override
  String diffDiscardFileTitle(String path) {
    return 'Scartare $path?';
  }

  @override
  String get diffDiscardFileBody =>
      'Il file non tracciato verrà eliminato. Puoi annullare l\'operazione.';

  @override
  String get filesEditor => 'Editor';

  @override
  String filesClosePath(String path) {
    return 'Chiudi $path';
  }

  @override
  String get filesName => 'Nome';

  @override
  String get filesRenameTitle => 'Rinomina';

  @override
  String get filesNewName => 'Nuovo nome';

  @override
  String filesDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return 'Scartare le modifiche a $name?';
  }

  @override
  String get filesRefresh => 'Aggiorna';

  @override
  String get filesCollapse => 'Comprimi';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina anche $count file non tracciati',
      one: 'Elimina anche $count file non tracciato',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'Scartare il blocco?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scartare $count righe?',
      one: 'Scartare $count riga?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Le modifiche selezionate verranno rimosse dall\'albero di lavoro. Puoi annullare l\'operazione.';

  @override
  String get bbOpenRepoFirst => 'Apri prima un repository';

  @override
  String get bbOperationRunning => 'Un\'operazione è già in corso';

  @override
  String get bbNoRemote => 'Nessun remote configurato';

  @override
  String bbUndoLabelled(String label) {
    return 'Annulla $label (⌘Z)';
  }

  @override
  String get bbUndo => 'Annulla (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return 'Ripeti $label (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Ripeti (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Fetch da origin';

  @override
  String get bbFetchAllRemotes => 'Fetch da tutti i remote';

  @override
  String get bbPullAllRemotes => 'Pull (tutti i remote)';

  @override
  String get bbPullFfOnly => 'Pull (solo fast-forward)';

  @override
  String get bbPullMerge => 'Pull (merge)';

  @override
  String get bbForcePushTitle => 'Eseguire il force push?';

  @override
  String get bbForcePushBody =>
      'Il branch remoto verrà sovrascritto con la tua cronologia locale (con --force-with-lease, che rifiuta comunque l\'operazione se il remote è cambiato inaspettatamente).';

  @override
  String get bbForcePush => 'Force push';

  @override
  String get bbBranch => 'Branch';

  @override
  String get bbMerge => 'Merge';

  @override
  String get bbStash => 'Stash';

  @override
  String get sbarNoProfile => 'Nessun profilo';

  @override
  String get sbarNoRepository => 'Nessun repository';

  @override
  String get sbarDark => 'Scuro';

  @override
  String get sbarLight => 'Chiaro';

  @override
  String sbarCancelBusy(String label) {
    return 'Annulla $label';
  }

  @override
  String get tbComingLater => 'Disponibile in una fase successiva';

  @override
  String get tbTerminal => 'Terminale';

  @override
  String get tbGlobalSearch => 'Ricerca globale';

  @override
  String get tbCommandPalette => 'Palette comandi';

  @override
  String get railExpand => 'Espandi';

  @override
  String gaCheckoutBranch(String name) {
    return 'Checkout: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'Vai a: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'pochi istanti fa';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes min fa';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours h fa';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days g fa';
  }

  @override
  String get rmcNotFetched =>
      'Questo repository non ha ancora eseguito un fetch.';

  @override
  String rmcLastFetched(String age) {
    return 'Ultimo fetch $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return 'Eseguire il merge da $remote?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source è un branch di tracciamento remoto. È aggiornato solo all\'ultimo fetch da $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Merge così com\'è';

  @override
  String get rmcFetchAndMerge => 'Fetch e merge';

  @override
  String get ropCreateBranchTitle => 'Crea branch';

  @override
  String get ropCurrentBranch => 'branch attuale';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'Merge in $branch';
  }

  @override
  String get ropCreateTagTitle => 'Crea tag';

  @override
  String get ropTagName => 'Nome del tag';

  @override
  String get ropType => 'Tipo';

  @override
  String get ropTagMessage => 'Messaggio del tag';

  @override
  String get ropTagLightweight => 'lightweight';

  @override
  String get ropTagAnnotated => 'annotato';

  @override
  String get ropTagSign => 'Firma il tag';

  @override
  String get ropTagSigningKey => 'Chiave di firma';

  @override
  String get ropTagDefaultKey => 'Chiave predefinita';

  @override
  String get ropPushTitle => 'Push';

  @override
  String get ropPushRemote => 'Remote';

  @override
  String get ropPushTags => 'Invia anche tutti i tag';

  @override
  String get ropPushNotes => 'Invia anche le note';

  @override
  String get ropPushForce => 'Forza (with lease)';

  @override
  String get ropPushNoRemotes =>
      'Questo repository non ha remote. Aggiungine uno prima del push.';

  @override
  String get ropStashChangesTitle => 'Stash delle modifiche';

  @override
  String get ropBranchName => 'Nome del branch';

  @override
  String get ropStartFrom => 'Parti da';

  @override
  String get ropCheckoutAfterCreating => 'Checkout dopo la creazione';

  @override
  String get ropNoOtherBranches => 'Nessun altro branch di cui fare il merge.';

  @override
  String get ropBranchToMerge => 'Branch da unire';

  @override
  String get ropMerge => 'Merge';

  @override
  String get ropSquash => 'Squash (in stage, senza commit)';

  @override
  String get ropNoCommit => 'Metti il merge in stage, senza commit';

  @override
  String get ropFavorLabel =>
      'Se entrambi i lati hanno modificato le stesse righe';

  @override
  String get ropFavorAsk => 'Chiedi';

  @override
  String get ropFavorOurs => 'Nostre';

  @override
  String get ropFavorTheirs => 'Loro';

  @override
  String get ropMessageOptional => 'Messaggio (facoltativo)';

  @override
  String get ropOnlyStaged => 'Solo le modifiche in stage';

  @override
  String get ropStash => 'Stash';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Revert del merge $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-pick del merge $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Un merge ha unito due linee di cronologia, quindi git deve sapere quale mantenere. Le modifiche arrivate dall\'altro genitore vengono annullate.';

  @override
  String get ropMainlineCherryPickBody =>
      'Un merge non ha un unico insieme di modifiche da riapplicare, quindi git ha bisogno di un genitore con cui confrontarlo. Vengono applicate le modifiche arrivate dall\'altro genitore.';

  @override
  String ropMainlineParent(int n) {
    return 'Genitore $n';
  }

  @override
  String get ropMainlineParentFirst =>
      'il branch in cui è stato fatto il merge';

  @override
  String get ropMainlineParentOther => 'il branch unito';

  @override
  String get shellPrevOpUnfinished =>
      'Un\'operazione precedente potrebbe non essere terminata';

  @override
  String get wtpChanges => 'MODIFICHE';

  @override
  String get wtpDiscardAll => 'Scarta tutte le modifiche';

  @override
  String get repoRefresh => 'Aggiorna';

  @override
  String get repoRefreshTooltip => 'Aggiorna (⌘R)';

  @override
  String get wtpUnstaged => 'NON IN STAGE';

  @override
  String get wtpStageAll => 'Metti tutto in stage';

  @override
  String get wtpStaged => 'IN STAGE';

  @override
  String get wtpUnstageAll => 'Togli tutto dallo stage';

  @override
  String wtpAbortTitle(String name) {
    return 'Interrompere $name?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'La risoluzione in stage verrà scartata e il repository tornerà al punto in cui era iniziato il $name.';
  }

  @override
  String get wtpAbort => 'Interrompi';

  @override
  String wtpOpPausedBody(String name) {
    return 'Un $name è in pausa. Controlla i file in stage, poi continua.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Un merge è aperto. Controlla i file in stage, poi esegui il commit.';

  @override
  String get wtpBreakPausedBody =>
      'Il rebase è in pausa su un break. Dai un\'occhiata, esegui un commit o un amend se vuoi, poi continua.';

  @override
  String get wtpRewordRejectedBody =>
      'Il rebase è in pausa: il nuovo messaggio di un commit è stato rifiutato, di solito da un hook di commit. Correggi tu il messaggio con un amend, oppure continua per mantenere quello vecchio.';

  @override
  String get wtpSplitPausedBody =>
      'Il rebase è in pausa su un commit da modificare. Per dividerlo, le sue modifiche sono di nuovo nell\'albero di lavoro, fuori dallo stage: mettile in stage ed esegui il commit in quante parti vuoi, poi continua.';

  @override
  String wtpExecFailedBody(String command) {
    return 'Il passaggio exec `$command` non è riuscito. Risolvi il problema ed esegui il commit della correzione, poi continua: il comando non verrà eseguito di nuovo.';
  }

  @override
  String get wtpShowOutput => 'Mostra output';

  @override
  String get wtpHideOutput => 'Nascondi output';

  @override
  String wtpContinueOp(String name) {
    return 'Continua $name';
  }

  @override
  String get wtpTreeClean => 'Albero di lavoro pulito';

  @override
  String get wtpNothingToCommit => 'Niente di cui eseguire il commit';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Cronologia del file';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'Ripristina questa versione';

  @override
  String get rfvRestoreParentVersion =>
      'Ripristina la versione precedente a questo commit';

  @override
  String get wtpDiscardChanges => 'Scarta modifiche';

  @override
  String get wtpFinishOpFirst => 'Prima completa l\'operazione';

  @override
  String get wtpFinishOpBody =>
      'Continuala o interrompila qui sopra; un commit qui lascerebbe in sospeso il resto della sequenza.';

  @override
  String get wtpMessageEmpty => 'Il messaggio di commit è vuoto';

  @override
  String get wtpNothingStaged => 'Niente in stage di cui eseguire il commit';

  @override
  String get wtpCommitted => 'Commit eseguito';

  @override
  String get wtpCommitFailed => 'Commit non riuscito';

  @override
  String get wtpSummary => 'Riepilogo';

  @override
  String get wtpDescription => 'Descrizione';

  @override
  String get wtpCoauthorsHint => 'Coautori: Nome <email>, Nome2 <email2>';

  @override
  String get wtpAmend => 'Amend';

  @override
  String get wtpSign => 'Firma';

  @override
  String get wtpTrailers => 'Trailer';

  @override
  String get wtpSignoff => 'Sign-off';

  @override
  String get wtpSignoffTip =>
      'Aggiungi un trailer Signed-off-by per l\'identità che esegue il commit';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Opzioni dell\'editor del messaggio';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Limite oggetto: $limit';
  }

  @override
  String get wtpEditTemplate => 'Modello di messaggio…';

  @override
  String wtpWrapDescription(int width) {
    return 'A capo nella descrizione a $width colonne';
  }

  @override
  String get wtpRecentMessages => 'Messaggi recenti';

  @override
  String get wtpNoRecent => 'Nessun messaggio recente';

  @override
  String get wtpScopeHint => 'ambito';

  @override
  String get wtpTypeNone => 'nessun tipo';

  @override
  String get wtpBreaking => 'Breaking';

  @override
  String get wtpBreakingTip => 'Segna l\'oggetto con ! come breaking change';

  @override
  String get wtpTemplateUntouched => 'Prima modifica il modello';

  @override
  String get wtpTemplateUntouchedBody =>
      'Il messaggio è ancora identico al modello.';

  @override
  String get wtpTemplateTitle => 'Modello di messaggio';

  @override
  String wtpTemplateBody(String char) {
    return 'Viene usato come inizio di ogni nuovo messaggio di commit in questo repository. Le righe che iniziano con $char sono indicazioni e non finiscono nel commit. Lascialo vuoto per usare commit.template di git, oppure un .gitmessage nella radice del repository.';
  }

  @override
  String get wtpTemplateClear => 'Cancella';

  @override
  String get wtpCommit => 'Commit';

  @override
  String get wtpDiscardAllTitle => 'Scartare tutte le modifiche?';

  @override
  String get wtpDiscardAllBody =>
      'Ogni file tracciato verrà riportato allo stato dell\'ultimo commit, eliminando le modifiche in stage e fuori dallo stage. Puoi annullare l\'operazione.';

  @override
  String wtpDiscardFileTitle(String path) {
    return 'Scartare le modifiche a $path?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Il file verrà riportato allo stato dell\'ultimo commit, eliminando le modifiche in stage e fuori dallo stage. Puoi annullare l\'operazione.';

  @override
  String get wtsWorktrees => 'Worktree';

  @override
  String get wtsNoWorktrees => 'Nessun worktree';

  @override
  String get wtsPruneMenu => 'Elimina worktree obsoleti…';

  @override
  String wtsLockTitle(String name) {
    return 'Blocca $name';
  }

  @override
  String get wtsReasonOptional => 'Motivo (facoltativo)';

  @override
  String get wtsLock => 'Blocca';

  @override
  String get wtsLocked => 'Bloccato';

  @override
  String get wtsPrunable => 'Eliminabile';

  @override
  String get wtsOpenInTab => 'Apri in una scheda';

  @override
  String get wtsRevealInFinder => 'Mostra nel Finder';

  @override
  String get wtsMoveMenu => 'Sposta…';

  @override
  String get wtsUnlock => 'Sblocca';

  @override
  String get wtsLockMenu => 'Blocca…';

  @override
  String get wtsRemoveMenu => 'Rimuovi…';

  @override
  String get cdCommit => 'COMMIT';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Autore';

  @override
  String get cdDate => 'Data';

  @override
  String get cdTagger => 'Autore del tag';

  @override
  String get cdTagUnreadable => 'Impossibile leggere questo tag';

  @override
  String get cdParent => 'Genitore';

  @override
  String get cdCoauthored => 'Coautori';

  @override
  String get cdChangedFiles => 'FILE MODIFICATI';

  @override
  String get cdCouldNotRead => 'Impossibile leggere le modifiche';

  @override
  String get cdNoChanges => 'Nessuna modifica';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'CONFRONTO';

  @override
  String get cmpSwap => 'Inverti i lati';

  @override
  String get cmpNoDifferences => 'Nessuna differenza';

  @override
  String get cmpCouldNotRead => 'Impossibile leggere il confronto';

  @override
  String get asdTitle => 'Aggiungi submodule';

  @override
  String get asdRepoUrl => 'URL del repository';

  @override
  String get asdPath => 'Percorso';

  @override
  String get asdPathHint => 'cartella in questo repository';

  @override
  String get asdBranchOptional => 'Branch (facoltativo)';

  @override
  String get asdBranchHint => 'traccia un branch';

  @override
  String get rdName => 'Nome';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return 'Reset di $branch su $target?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return '$branch locale verrà spostato su $target, scartando tutti i commit non presenti sul remote. Le modifiche non committate vengono messe in uno stash (annullabile).';
  }

  @override
  String get bsResetAndSwitch => 'Reset e passa';

  @override
  String get wvChanges => 'Modifiche';

  @override
  String get wvChangesSub => 'Albero di lavoro · stage · commit';

  @override
  String get rdlgCloneTitle => 'Clona repository';

  @override
  String get rdlgCreateTitle => 'Crea repository';

  @override
  String get rdlgFolderName => 'Nome della cartella';

  @override
  String get rdlgFolderHint => 'ricavato dall\'URL';

  @override
  String get rdlgDestFolder => 'Cartella di destinazione';

  @override
  String get rdlgCloning => 'Clonazione…';

  @override
  String get rdlgClone => 'Clona';

  @override
  String get rdlgRepoName => 'Nome del repository';

  @override
  String get rdlgParentFolder => 'Cartella superiore';

  @override
  String get rdlgDefaultBranch => 'Branch predefinito';

  @override
  String get rdlgInitReadme => 'Inizializza con README.md';

  @override
  String get rdlgAddGitignore => 'Aggiungi un .gitignore vuoto';

  @override
  String get rdlgCreating => 'Creazione…';

  @override
  String get rdlgChooseFolder => 'Scegli una cartella…';

  @override
  String get rdlgBrowse => 'Sfoglia';

  @override
  String get welTitle => 'Benvenuto in Mergelio';

  @override
  String get welSubtitle => 'Client Git visuale gratuito. Per iniziare:';

  @override
  String get welCloneSub => 'Da un URL (HTTPS/SSH) in una cartella';

  @override
  String get welCreateSub => 'Nuovo repository locale con README/.gitignore';

  @override
  String get welOpenTitle => 'Apri repository';

  @override
  String get welOpenSub => 'Scegli una cartella esistente con .git';

  @override
  String get welUnpin => 'Rimuovi dai fissati';

  @override
  String get welPin => 'Fissa';

  @override
  String get welRemoveRecent => 'Rimuovi dai recenti';

  @override
  String get welNotARepo => 'Non è un repository git';

  @override
  String get welGitUnavailable => 'Impossibile eseguire Git';

  @override
  String get gvSearchCommits => 'Cerca commit…';

  @override
  String get gvAuthorFilter => 'Autore…';

  @override
  String get gvPrevMatch => 'Precedente (⇧N)';

  @override
  String get gvNextMatch => 'Successivo (N)';

  @override
  String get gvCloseSearch => 'Chiudi (Esc)';

  @override
  String get gvColumns => 'Colonne';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Modifiche non committate · $count file',
      one: 'Modifiche non committate · $count file',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle =>
      'Impossibile eseguire il rebase su questo commit';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'I commit sopra $sha includono un merge, che un rebase appiattirebbe.';
  }

  @override
  String get gvNothingToRebaseTitle => 'Niente di cui eseguire il rebase';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha fa già parte di questo branch e il piano non cambia nulla.';
  }

  @override
  String gvResetTitle(String sha) {
    return 'Reset su $sha?';
  }

  @override
  String get gvResetBody =>
      'Sposta il branch attuale su questo commit e scarta tutte le modifiche non committate. L\'operazione non può essere annullata su disco.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return 'Reset su $sha?';
  }

  @override
  String get gvResetMixedBody =>
      'Sposta il branch attuale su questo commit e mantiene le modifiche nell\'albero di lavoro, fuori dallo stage. Puoi annullare l\'operazione.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Branch';

  @override
  String get cpTypeCommand => 'Digita un comando…';

  @override
  String get termClose => 'Chiudi terminale (⌘`)';

  @override
  String get fiHistory => 'Cronologia';

  @override
  String get fiCouldNotLoad => 'Impossibile caricare la cronologia';

  @override
  String get fiCouldNotBlame => 'Impossibile eseguire il blame di questo file';

  @override
  String get forgePullRequests => 'Pull request';

  @override
  String get forgeNoPullRequests => 'Nessuna pull request aperta';

  @override
  String get forgeMergeRequests => 'Merge request';

  @override
  String get forgeNoMergeRequests => 'Nessuna merge request aperta';

  @override
  String get forgeIssues => 'Issue';

  @override
  String get forgeNoIssues => 'Nessuna issue aperta';

  @override
  String get forgeRefresh => 'Aggiorna';

  @override
  String get forgeCouldNotOpenPr =>
      'Impossibile aprire la pull request nel browser';

  @override
  String get forgeCouldNotOpenMr =>
      'Impossibile aprire la merge request nel browser';

  @override
  String get forgeCouldNotOpenIssue =>
      'Impossibile aprire la issue nel browser';

  @override
  String get forgeOpenInBrowser => 'Apri nel browser';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Checkout in locale come $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return 'Aggiorna $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return 'Sostituire $branch?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch ha $count commit che la richiesta non contiene più: è stato fatto un force push o un rebase, oppure i commit sono stati creati qui. Sostituendolo, $branch verrà spostato sulla head della richiesta. Annulla lo riporta indietro.',
      one:
          '$branch ha 1 commit che la richiesta non contiene più: è stato fatto un force push o un rebase, oppure il commit è stato creato qui. Sostituendolo, $branch verrà spostato sulla head della richiesta. Annulla lo riporta indietro.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Sostituisci';

  @override
  String get forgeCreatePr => 'Crea pull request…';

  @override
  String get forgeCreateMr => 'Crea merge request…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'Impossibile aprire nel browser la pagina della nuova pull request';

  @override
  String get forgeCouldNotOpenNewMr =>
      'Impossibile aprire nel browser la pagina della nuova merge request';

  @override
  String forgePushBeforePr(String branch) {
    return 'Prima esegui il push di $branch su origin, poi crea la pull request.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Prima esegui il push di $branch su origin, poi crea la merge request.';
  }

  @override
  String get forgeConnectHint =>
      'Senza token: nessun aggiornamento automatico, 60 richieste all\'ora. Collegati in Preferenze → Credenziali.';

  @override
  String get forgeConnectHintGitlab =>
      'Senza token: nessun aggiornamento automatico e un limite di richieste condiviso più basso. Collegati in Preferenze → Credenziali.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Senza token: nessun aggiornamento automatico e solo ciò che questo server consente agli utenti anonimi. Collegati in Preferenze → Credenziali.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge ha rifiutato il token salvato. Ricollegati nelle Preferenze.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return 'Raggiunto il limite di richieste di $forge. Si azzera alle $time.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return 'Raggiunto il limite di richieste di $forge. Riprova tra poco.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'Questo repository non è visibile con il token $forge attuale.';
  }

  @override
  String forgeErrOffline(String forge) {
    return 'Impossibile raggiungere $forge.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge ha risposto con un errore ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge ha inviato una risposta che questa versione non riesce a leggere.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return 'Account $forge';
  }

  @override
  String get forgeAccountConnected => 'Collegato';

  @override
  String get forgeAccountNotConnected => 'Non collegato';

  @override
  String get forgeTokenLabel => 'Token di accesso personale';

  @override
  String get forgeConnect => 'Collega';

  @override
  String get forgeDisconnect => 'Scollega';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge ha rifiutato il token.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Collegato a $forge.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge ha accettato il token, ma nulla su questo sistema lo ha memorizzato. Configura un credential helper di git e riprova.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return 'Token $forge rimosso.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'Impossibile rimuovere il token $forge. Potrebbe essere ancora memorizzato dal credential helper di git.';
  }

  @override
  String get forgeRateBenefit =>
      'Senza token GitHub consente 60 richieste all\'ora; con un token, 5.000. Aprire un repository ne costa circa 23: una richiesta per ogni elenco, due per i controlli di ogni pull request e una per il repository stesso.';

  @override
  String get forgeRateBenefitGitlab =>
      'Senza token, le richieste a GitLab condividono un limite basso con tutti gli altri utenti anonimi. Collegandoti, il limite diventa quello del tuo account.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return '$remaining di $limit richieste rimaste in quest\'ora.';
  }

  @override
  String get forgeRefreshInterval =>
      'Intervallo di aggiornamento di pull e merge request';

  @override
  String get forgeAccountsHeading => 'Account forge';

  @override
  String get forgeAddAccount => 'Aggiungi account…';

  @override
  String get forgeNoAccounts =>
      'Ancora nessun account. Un token aumenta il limite di richieste della forge e attiva l\'aggiornamento automatico. Un server GitHub Enterprise o GitLab self-hosted va aggiunto qui prima che i suoi repository vengano riconosciuti.';

  @override
  String get forgeAddAccountTitle => 'Aggiungi account forge';

  @override
  String forgeTokenForTitle(String server) {
    return 'Token per $server';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'GitLab self-managed';

  @override
  String get forgeServerUrlLabel => 'URL del server';

  @override
  String get forgeUrlInvalid =>
      'Inserisci l\'indirizzo del server, ad esempio https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'È supportato solo https: con http il token viaggerebbe non cifrato.';

  @override
  String get forgeUrlHasPath =>
      'Un server in un sottopercorso non è ancora supportato. Inserisci solo l\'host e, se presente, la porta.';

  @override
  String get forgeUrlIsCloud =>
      'Questo è il servizio pubblico. Sceglilo qui sopra.';

  @override
  String get forgeConnectAccount => 'Collega…';

  @override
  String get forgeReplaceToken => 'Sostituisci token…';

  @override
  String get forgeRemoveServer => 'Rimuovi';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'Impossibile rimuovere il token memorizzato per $server, quindi non è stato modificato nulla. Riprova oppure rimuovi prima $server.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return 'Rimuovere comunque $server?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio non è riuscito a rimuovere il suo token per $server dal credential helper di git. Se rimuovi ora il server, il token potrebbe restare lì e dovresti eliminarlo con lo strumento dell\'helper stesso.';
  }

  @override
  String get forgeRemoveAnyway => 'Rimuovi comunque';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server rimosso. Il suo token potrebbe essere ancora nel credential helper.';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server rimosso.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · riga $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · righe $range';
  }

  @override
  String get lhLineHistory => 'Cronologia della riga';

  @override
  String get lhCouldNotLoad => 'Impossibile caricare la cronologia della riga';

  @override
  String get lhNoChanges => 'Nessun commit ha modificato queste righe';

  @override
  String get ftvFlatList => 'Mostra come elenco semplice';

  @override
  String get ftvGroupByFolder => 'Raggruppa per cartella';

  @override
  String get confirmAction => 'Conferma';

  @override
  String get pfScCommandPalette => 'Palette comandi';

  @override
  String get pfScSearchCommits => 'Cerca commit';

  @override
  String get pfScNextPrevMatch =>
      'Risultato di ricerca successivo / precedente';

  @override
  String get pfScPrevNextConflict =>
      'Conflitto precedente / successivo (strumento di merge)';

  @override
  String get pfScCommit => 'Commit (nell\'editor del messaggio)';

  @override
  String get pfScCreateBranch => 'Crea branch';

  @override
  String get pfScRefresh => 'Aggiorna il repository';

  @override
  String get pfScCollapsePanel => 'Comprimi il pannello sinistro';

  @override
  String get pfScToggleTerminal => 'Mostra/nascondi terminale';

  @override
  String get pfScZoom => 'Ingrandisci / riduci';

  @override
  String get pfScResetZoom => 'Ripristina zoom';

  @override
  String get pfScUndo => 'Annulla l\'ultima azione';

  @override
  String get pfScRedo => 'Ripeti';

  @override
  String get pfScPreferences => 'Preferenze';

  @override
  String get pfScCloseDialog => 'Chiudi finestra / annulla';

  @override
  String get pfGenerateSshKey => 'Genera chiave SSH';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Esegui ssh-keygen -p -f ~/.ssh/$name per aggiungerne una.';
  }

  @override
  String get pfGenerateFailed => 'Generazione non riuscita';

  @override
  String get pfAuthentication => 'Autenticazione';

  @override
  String get pfAuthBody =>
      'I remote HTTPS usano il credential helper git del sistema; i remote SSH usano l\'agente SSH e le tue chiavi. Mergelio non memorizza né legge mai password o chiavi private: qui sono elencate solo le chiavi pubbliche.';

  @override
  String get pfSshKeys => 'CHIAVI SSH';

  @override
  String get pfGenerateKeyMenu => 'Genera chiave…';

  @override
  String get pfNoSshKeys => 'Nessuna chiave SSH trovata in ~/.ssh';

  @override
  String get pfCopyPublicKey => 'Copia chiave pubblica';

  @override
  String get pfPublicKeyCopied => 'Chiave pubblica copiata';

  @override
  String get pfThemeJsonCopied => 'JSON del tema copiato';

  @override
  String get pfImportTheme => 'Importa tema';

  @override
  String get pfPasteThemeJson => 'Incolla il JSON del tema';

  @override
  String get pfInvalidThemeJson => 'JSON del tema non valido';

  @override
  String pfThemeApplied(String name) {
    return '\"$name\" applicato';
  }

  @override
  String get pfSaveTheme => 'Salva tema';

  @override
  String get pfThemeName => 'Nome del tema';

  @override
  String pfThemeSaved(String name) {
    return '\"$name\" salvato';
  }

  @override
  String get pfCustomColour => 'Colore personalizzato';

  @override
  String get pfHexHint => 'Esadecimale (es. #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'Impossibile aprire la cartella dei log: $error';
  }

  @override
  String get lgDiagnosticLogs => 'Log di diagnostica';

  @override
  String get lgNotActive => 'Il log su file non è attivo';

  @override
  String get lgReveal => 'Mostra';

  @override
  String get pdEmpty =>
      'Ancora nessun profilo. Aggiungine uno per impostare la tua identità nei commit.';

  @override
  String get pdUse => 'Usa';

  @override
  String pdDeleteTitle(String label) {
    return 'Eliminare il profilo $label?';
  }

  @override
  String get pdDeleteBody =>
      'Il profilo verrà rimosso. Le chiavi a cui fa riferimento nel portachiavi non vengono toccate.';

  @override
  String get pdAddProfile => 'Aggiungi profilo';

  @override
  String get pfmNew => 'Nuovo profilo';

  @override
  String get pfmEdit => 'Modifica profilo';

  @override
  String get pfmProfileName => 'Nome del profilo';

  @override
  String get pfmProfileNameHint => 'Lavoro, Personale, …';

  @override
  String get pfmDeveloperName => 'Nome dello sviluppatore';

  @override
  String get pfmDeveloperNameHint => 'Il tuo nome nei commit';

  @override
  String get pfmEmail => 'Email';

  @override
  String get fpTitle => 'Crea il tuo primo profilo';

  @override
  String get fpBody =>
      'Ogni gruppo e repository appartiene a un profilo. Se in seguito cambi profilo, vedrai solo il lavoro di quel profilo.';

  @override
  String get fpCreateProfile => 'Crea profilo';

  @override
  String get mtCurrent => 'Attuale';

  @override
  String mtCurrentNamed(String into) {
    return 'Attuale — $into';
  }

  @override
  String get mtIncoming => 'In arrivo';

  @override
  String mtIncomingNamed(String branch) {
    return 'In arrivo — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ da verificare';

  @override
  String get mtResolved => '✓ risolto';

  @override
  String get mtBothAccepted => 'Entrambi accettati ⚠ da verificare';

  @override
  String get mtAcceptBoth => 'Accetta entrambi';

  @override
  String get mtResult => 'RISULTATO';

  @override
  String get mtUseEdit => 'Usa la modifica';

  @override
  String get mtAccept => 'Accetta';

  @override
  String get mtKeepMine => 'Mantieni la mia';

  @override
  String get mtKeepTheirs => 'Mantieni la loro';

  @override
  String get mtDeleteFile => 'Elimina file';

  @override
  String get mtBinaryConflict =>
      'File binario: git non può unirne il contenuto. Mantieni una delle versioni.';

  @override
  String get mtSubmoduleConflict =>
      'Submodule: i branch lo fanno puntare a commit diversi. Mantienine uno.';

  @override
  String get mtDeletedByUs =>
      'Eliminato su questo branch, modificato da quello in arrivo.';

  @override
  String get mtDeletedByThem =>
      'Modificato su questo branch, eliminato da quello in arrivo.';

  @override
  String get mtAddedByUs => 'Aggiunto solo su questo branch.';

  @override
  String get mtAddedByThem => 'Aggiunto solo dal branch in arrivo.';

  @override
  String get mtBothDeleted => 'Eliminato su entrambi i branch.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conflitti',
      one: '$count conflitto',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Conflitto $current di $total';
  }

  @override
  String get mtPrevConflict => 'Conflitto precedente (⌥↑)';

  @override
  String get mtNextConflict => 'Conflitto successivo (⌥↓)';

  @override
  String get rbPick => 'mantieni questo commit così com\'è';

  @override
  String get rbReword => 'mantieni questo commit, cambiane il messaggio';

  @override
  String get rbSquash => 'unisci al commit sopra, mantieni entrambi i messaggi';

  @override
  String get rbFixup => 'unisci al commit sopra, scarta il suo messaggio';

  @override
  String get rbDrop => 'rimuovi completamente questo commit';

  @override
  String get rbExec =>
      'esegui qui un comando shell; se non riesce, il rebase va in pausa';

  @override
  String get rbBreak =>
      'fermati qui per dare un\'occhiata o fare un amend, poi continua';

  @override
  String get rbEdit =>
      'fermati su questo commit per poterlo dividere in più parti';

  @override
  String get rbPresetAsIs => 'Sposta i commit così come sono';

  @override
  String get rbPresetSquashAll => 'Squash in un unico commit';

  @override
  String get rbPresetSquashKeepFirst => 'Squash, mantieni il primo messaggio';

  @override
  String rbSummaryAsIs(int count) {
    return 'Riapplica tutti i $count commit sulla nuova base. La cronologia mantiene la sua forma.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Combina tutti i $count in un unico commit; vengono mantenuti tutti i messaggi, uno dopo l\'altro.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Combina tutti i $count in un unico commit; viene mantenuto solo il primo messaggio.';
  }

  @override
  String get rbTitle => 'Rebase interattivo';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '$count commit',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit su $onto',
      one: '$count commit su $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'Avvia rebase';

  @override
  String get rbNeedsTwo => 'Servono almeno 2 commit.';

  @override
  String get rbCustomize => 'Personalizza per commit';

  @override
  String get rbCustomizeHint =>
      'Scegli un\'azione per ogni commit, oppure trascinali per riordinarli.';

  @override
  String get rbAutosquash => 'Incorpora i commit di fixup nei loro destinatari';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Trovati $count commit fixup!/squash!: ognuno viene spostato sotto il commit che nomina.',
      one:
          'Trovato $count commit fixup!/squash!: viene spostato sotto il commit che nomina.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ in $target';
  }

  @override
  String get rbUpdateRefs => 'Sposta anche i branch impilati';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches puntano a questi commit e li seguiranno.';
  }

  @override
  String get rbAddExec => 'Aggiungi passaggio exec';

  @override
  String get rbAddBreak => 'Aggiungi break';

  @override
  String get rbExecFieldHint => 'Comando shell, es. flutter test';

  @override
  String get rbRemoveStep => 'Rimuovi passaggio';

  @override
  String get rbExecConfirmTitle => 'Eseguire questi comandi?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Questi $count comandi vengono eseguiti nel repository tra un commit e l\'altro, esattamente come sono scritti. Se uno non riesce, il rebase si ferma lì.',
      one:
          'Questo comando ($count) viene eseguito nel repository tra un commit e l\'altro, esattamente come è scritto. Se non riesce, il rebase si ferma lì.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Esegui rebase';

  @override
  String get dlgEditCommitMessage => 'Modifica messaggio di commit';

  @override
  String dlgUnsavedOne(String path) {
    return '$path ha modifiche non salvate su disco.';
  }

  @override
  String get dlgUnsavedMany =>
      'Questi file hanno modifiche non salvate su disco:';

  @override
  String fteConflictBody(String name) {
    return 'Qualcos\'altro ha scritto $name mentre era aperto qui. Salvando, quelle modifiche verranno sostituite con questo testo.';
  }

  @override
  String get fteCouldNotOpen => 'Impossibile aprire questo file';

  @override
  String get fteNoResults => 'Nessun risultato';

  @override
  String get fteFind => 'Trova';

  @override
  String get fteReplaceWith => 'Sostituisci con';

  @override
  String get fteMatchCase => 'Maiuscole/minuscole';

  @override
  String get ftePreviousMatch => 'Risultato precedente';

  @override
  String get fteNextMatch => 'Risultato successivo';

  @override
  String get fteReplaceThis => 'Sostituisci questo risultato';

  @override
  String get fteReplaceAll => 'Sostituisci tutto';

  @override
  String get diffEditingWorkingTree =>
      'Modifica dell\'albero di lavoro: le modifiche salvate restano fuori dallo stage';

  @override
  String get diffStageSelectedLines => 'Metti in stage le righe selezionate';

  @override
  String get diffUnstageSelectedLines =>
      'Togli dallo stage le righe selezionate';

  @override
  String get diffDiscardSelectedLines => 'Scarta le righe selezionate';

  @override
  String diffUnsavedBody(String path) {
    return 'Ciò che hai scritto in $path non è stato salvato nell\'albero di lavoro.';
  }

  @override
  String get diffUncommittedWorkingTree =>
      'Modifiche non committate · albero di lavoro';

  @override
  String get diffStageFile => 'Metti il file in stage';

  @override
  String get diffUnstageFile => 'Togli il file dallo stage';

  @override
  String get diffShowWholeFile => 'Mostra l\'intero file';

  @override
  String get diffOptions => 'Opzioni del diff';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe',
      one: '$count riga',
    );
    return 'Contesto: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Mostra gli spazi';

  @override
  String get diffWhitespaceIgnoreChange => 'Ignora le modifiche agli spazi';

  @override
  String get diffWhitespaceIgnoreAll => 'Ignora tutti gli spazi';

  @override
  String get diffWhitespaceNotice =>
      'Gli spazi sono nascosti, quindi qui non puoi mettere in stage o scartare blocchi e righe. Mostra gli spazi per usarli.';

  @override
  String get diffWhitespaceOnly => 'Sono cambiati solo gli spazi';

  @override
  String get diffMoreActions => 'Altre azioni';

  @override
  String get diffViewInline => 'In linea';

  @override
  String get diffViewSplit => 'Affiancato';

  @override
  String get diffCouldNotLoad => 'Impossibile caricare il diff';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Memorizzato con Git LFS';

  @override
  String get lfsCardModified => 'Oggetto LFS';

  @override
  String get lfsCardAdded => 'Oggetto LFS aggiunto';

  @override
  String get lfsCardDeleted => 'Oggetto LFS eliminato';

  @override
  String get lfsCardMovedIn => 'Spostato in LFS';

  @override
  String get lfsCardMovedOut => 'Spostato fuori da LFS';

  @override
  String get lfsDownloaded => 'Scaricato';

  @override
  String get lfsNotDownloaded => 'Non scaricato';

  @override
  String get lfsToolMissing =>
      'git-lfs non è installato: i file appaiono come puntatori';

  @override
  String get lfsMismatch => 'Tracciato da LFS ma memorizzato come blob normale';

  @override
  String get lfsShowTextDiff => 'Mostra il diff testuale';

  @override
  String get lfsBannerText =>
      'Questo repository memorizza file con Git LFS, ma git-lfs non è installato. I file appaiono come puntatori finché non lo installi.';

  @override
  String get lfsBannerDismiss => 'Ignora';

  @override
  String get lfsInstallHomebrew =>
      'Installalo con `brew install git-lfs`, poi esegui `git lfs install`.';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows lo include: reinstallalo selezionando Git LFS, poi esegui `git lfs install`.';

  @override
  String get lfsInstallPackageManager =>
      'Installa git-lfs con il tuo gestore di pacchetti, poi esegui `git lfs install`.';

  @override
  String get lfsOpPull => 'Pull dei file LFS';

  @override
  String get lfsOpFetchAll => 'Fetch di tutti gli oggetti LFS';

  @override
  String get lfsOpPrune => 'Pulisci oggetti LFS…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file LFS non sono scaricati',
      one: '$count file LFS non è scaricato',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Scarica';

  @override
  String get lfsNoRemote => 'Nessun remote da cui scaricare';

  @override
  String get lfsDownloadUnsafePath =>
      'Il nome di questo file non permette di scaricarlo singolarmente: usa Pull dei file LFS.';

  @override
  String get lfsPruneNothing => 'Niente da pulire';

  @override
  String get lfsPruneUnreadable =>
      'Impossibile visualizzare l\'anteprima della pulizia';

  @override
  String get lfsPruneTitle => 'Pulisci oggetti LFS';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rimuovere $count oggetti LFS scaricati?',
      one: 'Rimuovere $count oggetto LFS scaricato?',
    );
    return '$_temp0 Non servono ai commit recenti e possono essere scaricati di nuovo.';
  }

  @override
  String get lfsPruneConfirm => 'Pulisci';

  @override
  String lfsTrackExtension(String pattern) {
    return 'Traccia $pattern con LFS';
  }

  @override
  String get lfsTrackFile => 'Traccia questo file con LFS';

  @override
  String get lfsUntrack => 'Smetti di tracciare con LFS…';

  @override
  String get lfsUntrackTitle => 'Smetti di tracciare con LFS';

  @override
  String get lfsUntrackBody =>
      'Scegli il pattern da rimuovere da .gitattributes. I file già memorizzati in LFS restano lì.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file committati corrispondono ma non sono in LFS',
      one: '$count file committato corrisponde ma non è in LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Converti…';

  @override
  String get lfsConvertTitle => 'Converti file in LFS';

  @override
  String get lfsConvertBody =>
      'Questi file verranno messi in stage come puntatori LFS, insieme alla modifica di .gitattributes che li rende tali, incluse le modifiche che hai fatto al loro interno. Non viene eseguito alcun commit.';

  @override
  String lfsConvertMore(int count) {
    return 'e altri $count';
  }

  @override
  String get lfsConvertConfirm => 'Metti in stage come LFS';

  @override
  String get lfsPushHookTitle => 'Gli hook LFS non sono installati';

  @override
  String get lfsPushHookBody =>
      'Questo repository memorizza file con Git LFS, ma un push da qui caricherebbe solo i puntatori: gli hook LFS non sono installati.';

  @override
  String get lfsPushInstallAndPush => 'Installa gli hook LFS ed esegui il push';

  @override
  String get lfsPushHookNotRunnable =>
      'L\'hook pre-push esiste, ma git non lo eseguirà perché il file non è eseguibile. Non è stato inviato nulla.';

  @override
  String get lfsLockChipYou => 'Tu';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Bloccato da $owner · $age';
  }

  @override
  String get lfsLockFile => 'Blocca file';

  @override
  String get lfsUnlockFile => 'Sblocca file';

  @override
  String get lfsForceUnlock => 'Forza sblocco…';

  @override
  String get lfsForceUnlockTitle => 'Rompi il blocco di un altro utente';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Bloccato da $owner ($age). Rompere il blocco non gli impedisce di inviare le sue modifiche e potrebbe perdere lavoro.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Rompi blocco';

  @override
  String get lfsLocksSection => 'Blocchi';

  @override
  String get lfsLocksYours => 'Tuoi';

  @override
  String get lfsLocksOthers => 'Altri';

  @override
  String get lfsLocksRefresh => 'Aggiorna';

  @override
  String get lfsLocksStale =>
      'Impossibile aggiornare i blocchi: viene mostrato l\'ultimo elenco noto';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altri $count',
      one: 'e altro $count',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altri $count+',
      one: 'e altri $count+',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Bloccato da $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Bloccato da $owner. Rompere il blocco non gli impedisce di inviare le sue modifiche e potrebbe perdere lavoro.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Ultimo aggiornamento: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'Il server di questo repository non supporta il blocco dei file.';

  @override
  String get lfsPushLockedTitle => 'File bloccati da un altro utente';

  @override
  String get lfsPushLockedBody =>
      'Questi file sono bloccati da un altro utente. Inviare modifiche a questi file potrebbe sovrascrivere il suo lavoro.';

  @override
  String get lfsPushAnyway => 'Esegui comunque il push';

  @override
  String get lfsPushToolTitle => 'git-lfs non è installato';

  @override
  String get lfsPushToolBody =>
      'Questo repository memorizza file con Git LFS. Un push senza git-lfs carica i puntatori senza il loro contenuto.';

  @override
  String get diffCouldNotStage => 'Impossibile mettere in stage';

  @override
  String get diffCouldNotUnstage => 'Impossibile togliere dallo stage';

  @override
  String get diffCouldNotDiscard => 'Impossibile scartare';

  @override
  String get diffStageHunk => 'Metti il blocco in stage';

  @override
  String get diffUnstageHunk => 'Togli il blocco dallo stage';

  @override
  String get diffDiscardHunk => 'Scarta il blocco';

  @override
  String get diffUnstagedLabel => 'Non in stage';

  @override
  String get diffStagedLabel => 'In stage';

  @override
  String get fepOpenAFile => 'Apri un file per modificarlo';

  @override
  String get fepDeletedOnDisk =>
      'Eliminato su disco: il salvataggio è disattivato';

  @override
  String get pnpNewFileMenu => 'Nuovo file…';

  @override
  String get pnpNewFolderMenu => 'Nuova cartella…';

  @override
  String get pnpRenameMenu => 'Rinomina…';

  @override
  String get pnpDeleteMenu => 'Elimina…';

  @override
  String get pnpStage => 'Metti in stage';

  @override
  String get pnpUnstage => 'Togli dallo stage';

  @override
  String get pnpDiscardMenu => 'Scarta modifiche…';

  @override
  String get pnpShowHistory => 'Mostra cronologia';

  @override
  String get pnpRevealInFinder => 'Mostra nel Finder';

  @override
  String get pnpShowInExplorer => 'Mostra in Esplora risorse';

  @override
  String get pnpOpenContainingFolder => 'Apri cartella superiore';

  @override
  String get pnpNewFile => 'Nuovo file';

  @override
  String get pnpNewFolder => 'Nuova cartella';

  @override
  String get pnpDeleteFolderBody =>
      'La cartella e tutto il suo contenuto verranno rimossi dal disco, non solo da git.';

  @override
  String get pnpDeleteFileBody =>
      'Il file verrà rimosso dal disco, non solo da git.';

  @override
  String get pnpDiscardUntrackedBody =>
      'Il file non è tracciato, quindi scartarlo significa eliminarlo.';

  @override
  String get pnpDiscardTrackedBody =>
      'Il file torna com\'era all\'ultimo commit.';

  @override
  String get pnpCouldNotOpenFileManager => 'Impossibile aprire il gestore file';

  @override
  String get pnpOperationFailed => 'Operazione non riuscita';

  @override
  String pnpMore(int count) {
    return '…altri $count';
  }

  @override
  String get pnpProject => 'Progetto';

  @override
  String get pnpShowIgnored => 'Mostra i file ignorati';

  @override
  String get pnpHideIgnored => 'Nascondi i file ignorati';

  @override
  String get prefsTabUpdates => 'Aggiornamenti';

  @override
  String updateBannerAvailable(String version) {
    return 'È disponibile Mergelio $version';
  }

  @override
  String get updateBannerDownloading => 'Download dell\'aggiornamento…';

  @override
  String get updateBannerReady => 'Aggiornamento pronto per l\'installazione';

  @override
  String get updateActionDownload => 'Scarica';

  @override
  String get updateActionInstall => 'Installa e riavvia';

  @override
  String get updateActionNotes => 'Note di rilascio';

  @override
  String get updateActionSkip => 'Salta questa versione';

  @override
  String get updateActionLater => 'Più tardi';

  @override
  String get updateBlockedBusy =>
      'In attesa che l\'operazione in corso termini';

  @override
  String get updateManualNone => 'Mergelio è aggiornato';

  @override
  String get updateManualFailed =>
      'Impossibile verificare la presenza di aggiornamenti';

  @override
  String get updateLinuxHint =>
      'Installalo tramite il tuo gestore di pacchetti';

  @override
  String get updateConsentTitle => 'Verificare gli aggiornamenti?';

  @override
  String get updateConsentBody =>
      'Mergelio può controllare su GitHub una volta al giorno se c\'è una nuova versione. Non viene inviato nessun account, nessun identificativo e niente sui tuoi repository.';

  @override
  String get updateConsentYes => 'Verifica aggiornamenti';

  @override
  String get updateConsentNo => 'Non verificare';

  @override
  String updatePrefsCurrent(String version) {
    return 'Versione attuale: $version';
  }

  @override
  String get updatePrefsAuto => 'Verifica automaticamente gli aggiornamenti';

  @override
  String get updatePrefsCheckNow => 'Verifica ora';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Ultima verifica: $when';
  }

  @override
  String get updatePrefsNever => 'mai';

  @override
  String get askpassTitle => 'Autenticazione richiesta';

  @override
  String get askpassFallback => 'Inserisci le tue credenziali';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Sì';

  @override
  String get askpassNo => 'No';

  @override
  String get forgeAgoNow => 'ora';

  @override
  String forgeAgoMinutes(int n) {
    return '$n min';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n h';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n g';
  }

  @override
  String get bisectAwaitingGood =>
      'Bisect in corso. Segna un commit che sai essere buono.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisioni rimaste',
      one: '$count revisione rimasta',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'circa $count passaggi',
      one: 'circa $count passaggio',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return 'Test di $sha';
  }

  @override
  String get bisectGood => 'Buono';

  @override
  String get bisectBad => 'Cattivo';

  @override
  String get bisectSkip => 'Salta';

  @override
  String get bisectReset => 'Reset del bisect';

  @override
  String get bisectLog => 'Log';

  @override
  String get bisectLogFailed => 'Impossibile leggere il log del bisect.';

  @override
  String get bisectLogEmpty => 'Ancora nessun verdetto registrato.';

  @override
  String get bisectFirstBadTitle => 'Primo commit cattivo';

  @override
  String get bisectJumpToCommit => 'Vai al commit';

  @override
  String get bisectCopySha => 'Copia SHA';

  @override
  String get bisectCopyFixup => 'Copia fixup!';

  @override
  String get bisectRevertCommit => 'Revert di questo commit';

  @override
  String get bisectRevertNotLoaded =>
      'Questo commit è fuori dalla cronologia caricata. Scorri il grafo per caricarlo, poi esegui il revert dalla sua riga.';

  @override
  String get bisectPillGood => 'buono';

  @override
  String get bisectPillBad => 'cattivo';

  @override
  String get bisectPillSkip => 'saltato';

  @override
  String get bisectMenuStart => 'Avvia bisect da qui';

  @override
  String get bisectMenuGood => 'Segna come buono';

  @override
  String get bisectMenuBad => 'Segna come cattivo';

  @override
  String get bisectMenuSkip => 'Salta questo commit';

  @override
  String get bisectQuitTitle => 'Bisect in corso';

  @override
  String get bisectQuitBody =>
      'Uscendo, o chiudendo questo repository, resterà su un HEAD scollegato. Vuoi prima fare il reset del bisect?';

  @override
  String get bisectQuitAnyway => 'Continua comunque';

  @override
  String get bisectNoMarks =>
      'Bisect in corso. Segna un commit cattivo per iniziare.';

  @override
  String get bisectUnreadable => 'Impossibile leggere lo stato del bisect';

  @override
  String get bisectRun => 'Esegui un comando…';

  @override
  String get bisectRunTitle => 'Esegui un comando per il bisect';

  @override
  String get bisectRunHint => 'Comando per testare ogni commit';

  @override
  String get bisectRunWillExecute => 'Verrà eseguito:';

  @override
  String get bisectRunTreeWarning =>
      'Un comando che modifica i file tracciati interromperà l\'esecuzione.';

  @override
  String get bisectRunStart => 'Esegui';

  @override
  String bisectRunning(String command) {
    return 'Esecuzione di $command';
  }

  @override
  String get bisectRunExhausted =>
      'Tutti i commit rimanenti sono stati saltati, quindi git non può restringere ulteriormente la ricerca.';

  @override
  String get bisectRunUnrunnable =>
      'Impossibile eseguire il comando. Verifica che esista e sia eseguibile.';

  @override
  String get bisectRunTreeDirtied =>
      'Il comando ha modificato file tracciati, quindi git non ha potuto eseguire il checkout del commit successivo.';

  @override
  String get bisectRunCancelled =>
      'Esecuzione annullata. I segni registrati finora vengono mantenuti.';

  @override
  String get mntTitle => 'Manutenzione del repository';

  @override
  String get mntPaletteOpen => 'Manutenzione del repository…';

  @override
  String get bcTitle => 'Pulisci i branch';

  @override
  String get bcOpen => 'Pulisci i branch…';

  @override
  String get mntStorage => 'Spazio';

  @override
  String mntStorageTotal(String size) {
    return 'Dati Git: $size';
  }

  @override
  String get mntPacks => 'Pack';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pack',
      one: '$count pack',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'Oggetti sciolti';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oggetti',
      one: '$count oggetto',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'Oggetti LFS';

  @override
  String get mntOther => 'Altri dati git';

  @override
  String get mntStorageNote =>
      'I file nell\'albero di lavoro non sono conteggiati.';

  @override
  String mntReadFailed(String error) {
    return 'Impossibile leggere: $error';
  }

  @override
  String get mntBlobs => 'File più grandi nella cronologia';

  @override
  String get mntBlobsIntro =>
      'Analizza ogni oggetto nella cronologia del repository. Su un repository grande può richiedere diversi minuti.';

  @override
  String get mntScan => 'Analizza';

  @override
  String get mntRescan => 'Analizza di nuovo';

  @override
  String get mntScanning => 'Analisi della cronologia…';

  @override
  String mntScannedAt(String when) {
    return 'Analizzato $when';
  }

  @override
  String get mntScanStale =>
      'Non aggiornato: branch o tag si sono spostati dopo questa analisi';

  @override
  String mntScanFailed(String error) {
    return 'Analisi non riuscita: $error';
  }

  @override
  String get mntNoBlobs => 'Nessun file nella cronologia.';

  @override
  String get mntNoPath => '(nessun percorso)';

  @override
  String get mntNoCommit =>
      'non presente nella cronologia di alcun branch o tag';

  @override
  String get mntBranches => 'Branch';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'Uniti in $trunk, oppure non toccati da $days giorni, oppure il loro upstream non esiste più.';
  }

  @override
  String get mntNoBranches => 'Nessun branch unito o obsoleto.';

  @override
  String get mntTagMerged => 'unito';

  @override
  String get mntTagStale => 'obsoleto';

  @override
  String get mntTagGone => 'upstream scomparso';

  @override
  String mntHeldBy(String path) {
    return 'estratto in $path';
  }

  @override
  String get mntSelectAll => 'Seleziona tutti';

  @override
  String get mntSelectMerged => 'Seleziona gli uniti';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina $count branch',
      one: 'Elimina $count branch',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Elimina branch';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminare $count branch?',
      one: 'Eliminare $count branch?',
    );
    return '$_temp0 Annulla li ripristina.';
  }

  @override
  String get mntDeleteForce =>
      'Questi branch non sono uniti e verranno eliminati forzatamente. I loro commit resteranno raggiungibili solo tramite il reflog:';

  @override
  String get mntDeleteConfirm => 'Elimina';

  @override
  String get mntWorktrees => 'Worktree';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worktree puntano a cartelle mancanti',
      one: '$count worktree punta a una cartella mancante',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'Niente da eliminare.';

  @override
  String get mntPrune => 'Elimina…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il prossimo gc farebbe scadere $count voci del reflog.',
      one: 'Il prossimo gc farebbe scadere $count voce del reflog.',
      zero: 'Il prossimo gc non farebbe scadere alcuna voce del reflog.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Pulizia';

  @override
  String get mntHousekeepingHint =>
      'Ricompatta gli oggetti e rimuove quelli irraggiungibili che git considera scaduti. Mergelio non lo esegue mai di sua iniziativa.';

  @override
  String get mntRunGc => 'Esegui gc';

  @override
  String get mntRunMaintenance => 'Esegui manutenzione';

  @override
  String get mntGcTitle => 'Eseguire git gc?';

  @override
  String get mntGcBody =>
      'git gc ricompatta il repository ed elimina gli oggetti irraggiungibili più vecchi delle sue impostazioni di scadenza. Può richiedere del tempo e si può annullare dalla barra di stato.';

  @override
  String get mntMaintenanceTitle => 'Eseguire git maintenance?';

  @override
  String get mntMaintenanceBody =>
      'Esegue le attività di manutenzione abilitate nella configurazione di questo repository (gc se non ne è impostata nessuna). Può richiedere del tempo e si può annullare dalla barra di stato.';

  @override
  String get mntRun => 'Esegui';

  @override
  String mntSizeChange(String before, String after) {
    return 'Dati Git: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'estratto in $path, che non esiste più. Elimina prima i worktree obsoleti.';
  }

  @override
  String get mntShowCommit => 'Mostra questo commit nel grafo';

  @override
  String get bdSideBySide => 'Affiancate';

  @override
  String get bdSwipe => 'Scorrimento';

  @override
  String get bdOnionSkin => 'Sovrapposizione';

  @override
  String get bdDifference => 'Differenza';

  @override
  String get bdBefore => 'Prima';

  @override
  String get bdAfter => 'Dopo';

  @override
  String get bdTooLarge => 'Troppo grande per l\'anteprima';

  @override
  String get bdUnavailable => 'Anteprima non disponibile';

  @override
  String get bdNothingToShow => 'Niente da mostrare su nessuno dei due lati';

  @override
  String bdHexPreview(int count) {
    return 'Primi $count byte';
  }

  @override
  String get stTitle => 'STASH';

  @override
  String stBase(String sha) {
    return 'Creato su $sha';
  }

  @override
  String get stUntrackedFiles => 'FILE NON TRACCIATI';

  @override
  String get stNoChanges => 'Questo stash non contiene modifiche';

  @override
  String get stCouldNotRead => 'Impossibile leggere lo stash';

  @override
  String get stRename => 'Rinomina';

  @override
  String get stRenameMenu => 'Rinomina…';

  @override
  String stRenameTitle(String ref) {
    return 'Rinomina $ref';
  }

  @override
  String get stRenameLabel => 'Messaggio';

  @override
  String get stBranch => 'Branch…';

  @override
  String get stBranchMenu => 'Branch dallo stash…';

  @override
  String stBranchTitle(String ref) {
    return 'Branch da $ref';
  }

  @override
  String get stBranchLabel => 'Nome del nuovo branch';

  @override
  String get stBranchConfirm => 'Crea branch';

  @override
  String get stApplyFile => 'Applica all\'albero di lavoro';

  @override
  String get stApplyHunk => 'Applica blocco';

  @override
  String get ropKeepIndex => 'Lascia al loro posto le modifiche in stage';

  @override
  String get ropIncludeUntracked => 'Includi i file non tracciati';

  @override
  String get ropStashFiles => 'File da mettere nello stash';

  @override
  String get ropNothingToStash => 'Niente da mettere nello stash';

  @override
  String get rvTitle => 'REVISIONE';

  @override
  String get rvPickTitle => 'Revisiona branch';

  @override
  String get rvBase => 'Base';

  @override
  String get rvHead => 'Head';

  @override
  String get rvSideHint => 'Branch, tag, branch remoto o commit';

  @override
  String get rvWorktreeNote =>
      'Un worktree viene letto al suo ultimo commit; le sue modifiche non committate non fanno parte della revisione.';

  @override
  String rvNotACommit(String ref) {
    return '\"$ref\" non è un commit di questo repository';
  }

  @override
  String get rvOpen => 'Apri revisione';

  @override
  String get rvSwap => 'Inverti base e head';

  @override
  String get rvModeThreeDot => 'Dal punto di diramazione';

  @override
  String get rvModeTwoDot => 'Da punta a punta';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: cosa ha cambiato $head da quando si è diramato da $base, come lo mostra una pull request.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: ogni differenza tra le punte di $base e $head, incluse le modifiche fatte solo su $base.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head è $ahead avanti e $behind indietro rispetto a $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$viewed di $total visti';
  }

  @override
  String get rvViewed => 'Visto';

  @override
  String rvCommits(int count) {
    return 'COMMIT ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'Sono mostrati i $count più recenti';
  }

  @override
  String get rvNoCommits => 'Head non ha commit assenti in base';

  @override
  String get rvFiles => 'FILE';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base e $head non hanno cronologia in comune, quindi non c\'è un punto di diramazione da cui partire. Da punta a punta mostra comunque in cosa differiscono.';
  }

  @override
  String get rvUseTwoDot => 'Mostra da punta a punta';

  @override
  String get rvNoChanges => 'Nessuna modifica ai file';

  @override
  String get rvCouldNotRead => 'Impossibile leggere la revisione';

  @override
  String get rvCouldNotReadFile => 'Impossibile leggere il diff di questo file';

  @override
  String get rvCollapseAll => 'Comprimi tutto';

  @override
  String get rvExpandAll => 'Espandi tutto';

  @override
  String rvLargeDiff(int count) {
    return 'Diff di grandi dimensioni ($count righe). Espandi per mostrarlo.';
  }

  @override
  String get rvBinary =>
      'File binario o LFS. Aprilo nel visualizzatore di diff per confrontarlo.';

  @override
  String get rvNoContentChange => 'Rinominato senza modifiche al contenuto';

  @override
  String get rvOpenInDiff => 'Apri nel visualizzatore di diff';

  @override
  String get rvPrDescription => 'DESCRIZIONE';

  @override
  String get rvPrNoDescription => 'Nessuna descrizione fornita.';

  @override
  String get rvPrChecksTitle => 'CONTROLLI';

  @override
  String get ciRefresh => 'Aggiorna controlli';

  @override
  String get ciShowLog => 'Mostra log';

  @override
  String get ciLogLive => 'In diretta';

  @override
  String get ciLogNoOutput => 'Ancora nessun output';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge mostra i log dei job solo a un account collegato. Collegati in Preferenze → Credenziali.';
  }

  @override
  String get ciLogAfterFinish => 'Il log apparirà qui al termine del job.';

  @override
  String get ciLogTruncated => 'Viene mostrata la fine di un log lungo.';

  @override
  String get ciOpenFullLog => 'Apri log completo';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Unire in $into creerebbe conflitti nei file: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'Il pull creerebbe conflitti nei file: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Unire in $target creerebbe conflitti nei file: $count (verificato in locale)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Si unisce senza conflitti in $target (verificato in locale)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'e altri $count';
  }

  @override
  String get ciBadgeFailed => 'CI non superata';

  @override
  String get ciBadgePassed => 'CI superata';

  @override
  String get ciBadgeRunning => 'CI in esecuzione';

  @override
  String get ciBadgeMixed => 'CI terminata con risultati misti';

  @override
  String get ciStatusesRun => 'Stati del commit';

  @override
  String get ciRerunJob => 'Riesegui job';

  @override
  String ciRerunJobDone(String job) {
    return 'Riesecuzione di $job';
  }

  @override
  String get ciCouldNotOpen => 'Impossibile aprire la pagina';

  @override
  String rvPrChecks(int count) {
    return 'CONTROLLI ($count)';
  }

  @override
  String get rvPrNoChecks => 'Nessun controllo segnalato per questo commit';

  @override
  String get rvPrHeadMoved =>
      'La richiesta ha nuovi commit da quando è stata aperta questa revisione. Riaprila per vederli.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'La richiesta ora punta a $now; questa revisione la confronta con $was. Riaprila per confrontarla con $now.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio non è riuscito a leggere questa richiesta: origin non si trova più su una forge riconosciuta.';

  @override
  String get issueViewNoForge =>
      'Mergelio non è riuscito a leggere questa issue: origin non si trova più su una forge riconosciuta.';

  @override
  String get rvPrStateOpen => 'Aperta';

  @override
  String get rvPrStateDraft => 'Bozza';

  @override
  String get rvPrStateMerged => 'Unita';

  @override
  String get rvPrStateClosed => 'Chiusa';

  @override
  String get rvCheckQueued => 'In coda';

  @override
  String get rvCheckRunning => 'In esecuzione';

  @override
  String get rvCheckSuccess => 'Superato';

  @override
  String get rvCheckFailure => 'Non superato';

  @override
  String get rvCheckCancelled => 'Annullato';

  @override
  String get rvCheckSkipped => 'Saltato';

  @override
  String get rvCheckUnknown => 'Stato sconosciuto';

  @override
  String get rvFileHistoryAtHead => 'Cronologia del file su head';

  @override
  String get rvBlameAtHead => 'Blame su head';

  @override
  String get rvExport => 'Esporta patch';

  @override
  String get rvSavePatches => 'Salva come file patch…';

  @override
  String get rvCopyPatch => 'Copia come patch';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patch salvate in $dir',
      one: '1 patch salvata in $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Patch copiata';

  @override
  String get rvExportFailed => 'Impossibile esportare le patch';

  @override
  String get rvOpenPr => 'Apri pull request';

  @override
  String get rvOpenMr => 'Apri merge request';

  @override
  String get rvKindBranch => 'branch';

  @override
  String get rvKindRemote => 'remoto';

  @override
  String get rvKindTag => 'tag';

  @override
  String get rvKindWorktree => 'worktree';

  @override
  String get rvReviewAgainstCurrent => 'Revisiona rispetto all\'attuale';

  @override
  String get rvPaletteReview => 'Revisiona branch…';

  @override
  String rvNoOpenPr(String branch) {
    return 'Non c\'è un\'unica pull request aperta per $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'Non c\'è un\'unica merge request aperta per $branch';
  }

  @override
  String get rvPrLookupFailed => 'Impossibile trovare la pull request';

  @override
  String get rvMrLookupFailed => 'Impossibile trovare la merge request';

  @override
  String get sigGood => 'Firma verificata';

  @override
  String get sigUntrusted => 'Valida, chiave non attendibile';

  @override
  String get sigExpired => 'Firma scaduta';

  @override
  String get sigExpiredKey => 'Chiave scaduta';

  @override
  String get sigRevoked => 'Chiave revocata';

  @override
  String get sigBad => 'Firma non valida';

  @override
  String get sigUnverifiable => 'Impossibile verificare la firma';

  @override
  String get sigNone => 'Non firmato';

  @override
  String get sigShowDetails => 'Mostra dettagli della firma';

  @override
  String get sigHideDetails => 'Nascondi dettagli della firma';

  @override
  String get sigSigner => 'Firmatario';

  @override
  String get sigKey => 'Chiave';

  @override
  String get sigFingerprint => 'Impronta digitale';

  @override
  String get sigPrimaryKey => 'Chiave primaria';

  @override
  String get sigTrust => 'Attendibilità';

  @override
  String get sigFormat => 'Formato';

  @override
  String get sigUnknownSigner => 'Firmatario sconosciuto';

  @override
  String get sigHintNoAllowedSigners =>
      'La firma corrisponde alla chiave, ma git indica un firmatario SSH solo se è impostato gpg.ssh.allowedSignersFile.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Questa chiave SSH non è elencata nel file dei firmatari autorizzati ($path).';
  }

  @override
  String get sigHintMissingKey =>
      'La chiave pubblica del firmatario non è disponibile su questo computer, quindi la firma non ha potuto essere verificata.';

  @override
  String sigTag(String name) {
    return 'Tag $name';
  }

  @override
  String get sigPaletteAudit => 'Verifica firme…';

  @override
  String get sigAuditTitle => 'Verifica delle firme';

  @override
  String get sigAuditBase => 'Da';

  @override
  String get sigAuditBaseHint => 'branch, tag o commit';

  @override
  String get sigAuditRun => 'Verifica';

  @override
  String sigAuditRange(String range) {
    return 'Verifica $range: i commit raggiungibili da HEAD ma non dalla base.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutti i $count commit hanno una firma verificata',
      one: '$count commit su $count ha una firma verificata',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified commit su $count non hanno una firma verificata',
      one: '$unverified commit su $count non ha una firma verificata',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'Nessun commit in questo intervallo';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sono stati verificati solo i $count commit più recenti.',
      one: 'È stato verificato solo $count commit, il più recente.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'Impossibile verificare le firme';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'Impossibile aprire il file dei firmatari autorizzati ($path), quindi git non può indicare il firmatario.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git non è riuscito ad avviare $program, quindi non è stato verificato nulla. Installalo o indicalo a git (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verifica altri $count tag',
      one: 'Verifica $count altro tag',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git verifica le firme SSH solo se gpg.ssh.allowedSignersFile punta a un file di firmatari autorizzati. Impostalo per verificare i commit firmati con SSH.';

  @override
  String get hkTitle => 'Hook Git';

  @override
  String get hkPaletteOpen => 'Hook Git…';

  @override
  String get hkDir => 'Cartella degli hook';

  @override
  String hkCustomPath(String path) {
    return 'Impostata da core.hooksPath: $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Gestiti da $tool: potrebbe sovrascrivere le modifiche fatte qui quando reinstalla i suoi hook.';
  }

  @override
  String get hkEmpty => 'Nessun hook in questo repository.';

  @override
  String get hkStateActive => 'Attivo';

  @override
  String get hkStateDisabled => 'Disattivato';

  @override
  String get hkStateSample => 'Esempio';

  @override
  String get hkEdit => 'Modifica';

  @override
  String get hkUseSample => 'Usa l\'esempio';

  @override
  String get hkEnable => 'Attiva: git esegue questo hook';

  @override
  String get hkDisable => 'Disattiva: git salta questo hook';

  @override
  String hkEditorTitle(String hook) {
    return 'Modifica l\'hook $hook';
  }

  @override
  String get hkSkipHooks => 'Salta gli hook';

  @override
  String get hkSkipArmed => 'Il prossimo commit salta gli hook (--no-verify)';

  @override
  String get hkSkipDisarm => 'Esegui di nuovo gli hook';

  @override
  String hkRejectedTitle(String hook) {
    return 'L\'hook $hook ha rifiutato il commit';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Output di $hook';
  }

  @override
  String get hkNoOutput => 'L\'hook non ha stampato nulla.';

  @override
  String get hkMessageKept => 'Il tuo messaggio è stato mantenuto.';

  @override
  String get hkManage => 'Gestisci hook…';

  @override
  String get hkSkipNext => 'Salta gli hook al prossimo commit';

  @override
  String get hkLinkedNoToggle =>
      'Collegato a un file altrove: cambiane la modalità lì, così la modifica non avviene a tua insaputa.';

  @override
  String hkChangeFailed(String hook) {
    return 'Impossibile modificare l\'hook $hook';
  }

  @override
  String get hkFailNotFound => 'Il file dell\'hook non esiste più.';

  @override
  String get hkFailExists => 'Esiste già un hook con questo nome.';

  @override
  String get hkFailOutside =>
      'L\'hook è collegato a un file esterno al repository, quindi non viene modificato da qui.';

  @override
  String get hkFailLinked =>
      'L\'hook è collegato a un file altrove; cambia invece la modalità di quel file.';

  @override
  String get hkRewordSkip => 'Modifica il messaggio senza hook';

  @override
  String get dashTitle => 'Dashboard';

  @override
  String get dashToolbarTooltip =>
      'Tutti i repository di questo gruppo a colpo d\'occhio (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repository',
      one: '1 repository',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Fetch di tutti';

  @override
  String get dashFetchAllTooltip =>
      'Esegui il fetch di tutti i repository di questo gruppo, pochi alla volta';

  @override
  String get dashPullAll => 'Pull dei fast-forward';

  @override
  String get dashPullAllTooltip =>
      'Esegui il fast-forward di ogni branch pulito che è solo indietro rispetto al suo upstream. Non viene eseguito alcun merge né commit; gli altri sono elencati con il motivo.';

  @override
  String get dashRefresh => 'Aggiorna';

  @override
  String get dashEmpty => 'Nessun repository in questo gruppo.';

  @override
  String get dashDetached => 'HEAD scollegato';

  @override
  String get dashUnborn => 'ancora nessun commit';

  @override
  String get dashNoUpstream => 'nessun upstream';

  @override
  String get dashUpstreamGone => 'upstream scomparso';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream non esiste più sul remote';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$ahead avanti, $behind indietro rispetto a $upstream';
  }

  @override
  String dashChanged(int count) {
    return '$count modificati';
  }

  @override
  String dashConflicted(int count) {
    return '$count in conflitto';
  }

  @override
  String dashUntracked(int count) {
    return '$count non tracciati';
  }

  @override
  String dashStashes(int count) {
    return '$count in stash';
  }

  @override
  String get dashClean => 'pulito';

  @override
  String dashFetchedAgo(String age) {
    return 'fetch $age';
  }

  @override
  String get dashNeverFetched => 'mai eseguito il fetch';

  @override
  String get dashUnreadable => 'Impossibile leggere questo repository';

  @override
  String get dashOpMerge => 'merge in corso';

  @override
  String get dashOpRebase => 'rebase in corso';

  @override
  String get dashOpAm => 'applicazione patch';

  @override
  String get dashOpCherryPick => 'cherry-pick in corso';

  @override
  String get dashOpRevert => 'revert in corso';

  @override
  String get dashOpBisect => 'bisect in corso';

  @override
  String get dashRunQueued => 'in coda';

  @override
  String get dashRunFetched => 'fetch eseguito';

  @override
  String get dashRunPulled => 'pull eseguito';

  @override
  String get dashRunFailed => 'non riuscito';

  @override
  String get dashRunCancelled => 'annullato';

  @override
  String get dashSkipNoRemote => 'saltato: nessun remote';

  @override
  String get dashSkipUnreadable => 'saltato: impossibile leggere';

  @override
  String get dashSkipOperation => 'saltato: operazione in corso';

  @override
  String get dashSkipDetached => 'saltato: HEAD scollegato';

  @override
  String get dashSkipNoUpstream => 'saltato: nessun upstream';

  @override
  String get dashSkipUpstreamGone => 'saltato: upstream scomparso';

  @override
  String get dashSkipDirty => 'saltato: modifiche non committate';

  @override
  String get dashSkipDiverged =>
      'saltato: divergente, serve un merge o un rebase';

  @override
  String get dashSkipUpToDate => 'saltato: aggiornato';

  @override
  String get dashFetchBusy => 'Fetch di tutti i repository';

  @override
  String get dashPullBusy => 'Pull dei repository con fast-forward possibile';

  @override
  String get dashFetchDone => 'Fetch di tutti completato';

  @override
  String get dashPullDone => 'Pull completato';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done completati, $failed non riusciti, $skipped saltati, $cancelled annullati';
  }

  @override
  String get dashPaletteOpen => 'Apri dashboard';

  @override
  String dashPaletteGoTo(String name) {
    return 'Vai a $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String get wtpStage => 'Metti in stage';

  @override
  String get wtpUnstage => 'Togli dallo stage';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Metti in stage $count file',
      one: 'Metti in stage $count file',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Togli dallo stage $count file',
      one: 'Togli dallo stage $count file',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scarta $count file…',
      one: 'Scarta $count file…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stash di $count file…',
      one: 'Stash di $count file…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Annulla selezione';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scartare le modifiche a $count file?',
      one: 'Scartare le modifiche a $count file?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'I file tracciati tornano allo stato dell\'ultimo commit, perdendo le modifiche in stage e fuori dallo stage; i file non tracciati vengono eliminati. Puoi annullare l\'operazione.';

  @override
  String get wtpStageFolder => 'Metti la cartella in stage';

  @override
  String get wtpUnstageFolder => 'Togli la cartella dallo stage';

  @override
  String get wtpIgnore => 'Ignora…';

  @override
  String get ignTitle => 'Aggiungi una regola di esclusione';

  @override
  String get ignWhat => 'Cosa ignorare';

  @override
  String get ignScopeFile => 'Questo file';

  @override
  String ignScopeExtension(String ext) {
    return 'Ogni file $ext';
  }

  @override
  String get ignScopeFolder => 'L\'intera cartella';

  @override
  String get ignWhere => 'Scrivi la regola in';

  @override
  String get ignTargetRoot => '.gitignore nella radice del repository';

  @override
  String ignTargetNearest(String path) {
    return '.gitignore più vicino ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint =>
      'Solo questo clone; mai incluso nei commit';

  @override
  String get ignAdd => 'Aggiungi regola';

  @override
  String get apcPaletteOpen => 'Applica patch…';

  @override
  String get apcTitle => 'Applica patch';

  @override
  String get apcPickPatch => 'Patch o mailbox';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi',
      one: '$count messaggio',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'I messaggi di commit e gli autori presenti in questo file non vengono applicati. Le modifiche restano da rivedere e committare.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '$count file',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Come applicare';

  @override
  String get apcModeWorktree => 'Applica all\'albero di lavoro';

  @override
  String get apcModeWorktreeHint => 'Niente viene messo in stage';

  @override
  String get apcModeStage => 'Applica e metti in stage';

  @override
  String get apcModeStageHint => 'Le modifiche finiscono anche nell\'indice';

  @override
  String get apcModeThreeWay => 'Merge a 3 vie';

  @override
  String get apcModeThreeWayClean =>
      'La patch non si applica più direttamente; un merge a 3 vie la applica senza conflitti';

  @override
  String get apcModeThreeWayConflicts =>
      'La patch non si applica più; un merge a 3 vie lascerà dei conflitti da risolvere';

  @override
  String get apcCannotApply =>
      'Questa patch non si applica all\'albero di lavoro.';

  @override
  String get apcApply => 'Applica';

  @override
  String get apcTooLarge => 'Il file patch è troppo grande';

  @override
  String get apcReadFailed => 'Impossibile leggere il file patch';

  @override
  String get apcAllFiles => 'Tutti i file';

  @override
  String get apcNotAPatch => 'Non è un file patch';

  @override
  String get apcApplied => 'Patch applicata';

  @override
  String get apcAppliedStaged => 'Patch applicata e messa in stage';

  @override
  String get apcConflicts => 'Patch applicata con conflitti';

  @override
  String get apcConflictsHint =>
      'Risolvi i file in conflitto, poi esegui il commit.';

  @override
  String get apcApplyFailed => 'Impossibile applicare la patch';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit selezionati',
      one: '$count commit selezionato',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'Cherry-pick senza commit';

  @override
  String get pickClear => 'Cancella';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick di $count commit',
      one: 'Cherry-pick di $count commit',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick di $count commit senza commit',
      one: 'Cherry-pick di $count commit senza commit',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle =>
      'I commit di merge non si possono selezionare insieme ad altri';

  @override
  String pickMergeBody(String sha) {
    return '$sha è un merge. Eseguine il cherry-pick da solo per scegliere rispetto a quale genitore riapplicarlo.';
  }

  @override
  String get boOptions => 'Opzioni di blame';

  @override
  String get boIgnoreWhitespace => 'Ignora gli spazi';

  @override
  String get boMovesOff => 'Non seguire le righe spostate';

  @override
  String get boMovesWithinFile =>
      'Segui le righe spostate all\'interno del file';

  @override
  String get boMovesAcrossFiles => 'Segui le righe spostate da altri file';

  @override
  String boSkipRevs(String file) {
    return 'Salta le revisioni elencate in $file';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return 'Impossibile usare $file: riga non valida «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return 'Impossibile leggere $file';
  }

  @override
  String get cloOptions => 'Opzioni di clonazione';

  @override
  String get cloShallow => 'Clone superficiale';

  @override
  String get cloDepth => 'Profondità';

  @override
  String get cloBlobless =>
      'Senza blob: scarica il contenuto dei file su richiesta';

  @override
  String get cloBranch => 'Branch';

  @override
  String get cloBranchHint => 'predefinito del remote';

  @override
  String get cloSingleBranch => 'Solo questo branch';

  @override
  String get cloSubmodules => 'Includi i submodule';

  @override
  String get cloBadDepth => 'La profondità deve essere un numero positivo';

  @override
  String get cloBadBranch => 'Nome di branch non valido';

  @override
  String get cloShallowBadge => 'Superficiale';

  @override
  String get cloShallowTooltip =>
      'Clone superficiale: qui c\'è solo la cronologia recente. Fai clic per scaricare la cronologia completa.';

  @override
  String get rnTabTitle => 'Novità';

  @override
  String get rnCloseTab => 'Chiudi le note di rilascio';

  @override
  String get rnEmpty => 'Nessuna nota di rilascio per questa versione.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Un\'operazione è già in corso';

  @override
  String actComplete(String label) {
    return '$label completato';
  }

  @override
  String actCancelled(String label) {
    return '$label annullato';
  }

  @override
  String actFailed(String label) {
    return '$label non riuscito';
  }

  @override
  String get actUnexpectedError => 'Errore imprevisto';

  @override
  String actHookStopped(String hook, String label) {
    return 'L\'hook $hook ha interrotto $label';
  }

  @override
  String get actFetch => 'Fetch';

  @override
  String get actFetchFullHistory => 'Fetch della cronologia completa';

  @override
  String actPruneRemote(String remote) {
    return 'Pulizia di $remote';
  }

  @override
  String get actPull => 'Pull';

  @override
  String get actPush => 'Push';

  @override
  String get actForcePush => 'Force push';

  @override
  String actAddRemote(String name) {
    return 'Aggiunta del remote $name';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Rimozione del remote $name';
  }

  @override
  String actEditRemote(String name) {
    return 'Modifica del remote $name';
  }

  @override
  String get actLfsNoRemote =>
      'Questo repository non ha un remote da cui scaricare i file LFS.';

  @override
  String get actLfsPull => 'Pull dei file LFS';

  @override
  String get actLfsFetchAll => 'Fetch di tutti gli oggetti LFS';

  @override
  String actLfsDownload(String file) {
    return 'Download di $file';
  }

  @override
  String get actLfsPrunePreview => 'Anteprima della pulizia LFS';

  @override
  String get actLfsPrune => 'Pulizia degli oggetti LFS';

  @override
  String actLfsTrack(String pattern) {
    return 'Tracciamento di $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Fine del tracciamento di $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source è fuori dal repository';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return 'Impossibile rimuovere $pattern da $source';
  }

  @override
  String get actLfsConvert => 'Conversione dei file in LFS';

  @override
  String get actLfsInstallHooks => 'Installazione degli hook LFS';

  @override
  String actLfsLock(String path) {
    return 'Blocco di $path';
  }

  @override
  String actLfsUnlock(String path) {
    return 'Sblocco di $path';
  }

  @override
  String actLfsForceUnlock(String path) {
    return 'Sblocco forzato di $path';
  }

  @override
  String get actSubmoduleUpdateAll => 'Aggiornamento dei submodule';

  @override
  String actSubmoduleUpdate(String path) {
    return 'Aggiornamento di $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return 'Aggiornamento di $path al remote';
  }

  @override
  String get actSubmoduleAdd => 'Aggiunta del submodule';

  @override
  String get actSubmoduleSync => 'Sincronizzazione dei submodule';

  @override
  String actSubmoduleDeinit(String path) {
    return 'Deinit di $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return 'Rimozione di $path';
  }

  @override
  String get actBisectRunning => 'È in corso un\'esecuzione di bisect';

  @override
  String get actApplyPatch => 'Applicazione della patch';

  @override
  String get actApplyStagePatch => 'Applicazione della patch e stage';

  @override
  String get actApplyPatch3Way => 'Applicazione della patch (3 vie)';

  @override
  String actDiscardFile(String path) {
    return 'Scarta $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return 'Ripristino di $path da $sha';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path non è un file in $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path non esiste in $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path corrisponde già a $sha';
  }

  @override
  String get actDiscardAll => 'Scarta tutte le modifiche';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scarta $count file',
      one: 'Scarta $count file',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Scarta il blocco';

  @override
  String actEditFile(String path) {
    return 'Modifica di $path';
  }

  @override
  String actCouldNotSave(String path) {
    return 'Impossibile salvare $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule è già in $file';
  }

  @override
  String actIgnore(String rule) {
    return 'Ignora $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return 'Impossibile scrivere $file';
  }

  @override
  String get actAmendCommit => 'Amend del commit';

  @override
  String get actMergeCommit => 'Commit di merge';

  @override
  String get actCommit => 'Commit';

  @override
  String get actUndoDirty =>
      'Modifiche non committate: esegui il commit o lo stash prima di annullare';

  @override
  String get actRedoDirty =>
      'Modifiche non committate: esegui il commit o lo stash prima di ripetere';

  @override
  String get actUndo => 'Annulla';

  @override
  String get actRedo => 'Ripeti';

  @override
  String get actUndoFailed => 'Annullamento non riuscito';

  @override
  String get actRedoFailed => 'Ripetizione non riuscita';

  @override
  String get actUndoButton => 'Annulla';

  @override
  String actCheckout(String ref) {
    return 'Checkout di $ref';
  }

  @override
  String get actCheckoutLabel => 'Checkout';

  @override
  String actResetBranchTo(String branch, String target) {
    return 'Reset di $branch su $target';
  }

  @override
  String actCreateBranch(String name) {
    return 'Creazione del branch $name';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Eliminazione del branch $name';
  }

  @override
  String get actDeleteBranchesLabel => 'Eliminazione dei branch';

  @override
  String actBranchGone(String name) {
    return '$name: non esiste più';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: non è più unito in $target';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminazione di $count branch',
      one: 'Eliminazione di $count branch',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'Alcuni branch non sono stati eliminati';

  @override
  String get actRunGc => 'Esecuzione di gc';

  @override
  String get actRunMaintenance => 'Esecuzione della manutenzione';

  @override
  String actDeleteRef(String name) {
    return 'Eliminazione di $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name eliminato qui: $upstream è ancora sul remote';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'Rinomina $from → $to';
  }

  @override
  String get actSetUpstream => 'Impostazione dell\'upstream';

  @override
  String actCreateTag(String name) {
    return 'Creazione del tag $name';
  }

  @override
  String actDeleteTag(String name) {
    return 'Eliminazione del tag $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Rinomina tag $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '\"$name\" non è un nome di tag valido';
  }

  @override
  String actPushTag(String name) {
    return 'Push del tag $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Eliminazione del tag $name su $remote';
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
      other: 'Cherry-pick di $count commit',
      one: 'Cherry-pick di $count commit',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether =>
      'I commit di merge non si possono selezionare insieme ad altri';

  @override
  String actMergePickAlone(String sha) {
    return '$sha è un merge. Eseguine il cherry-pick da solo per scegliere rispetto a quale genitore riapplicarlo.';
  }

  @override
  String get actUncommittedChanges => 'Modifiche non committate';

  @override
  String get actPickNoCommitDirty =>
      'Esegui il commit o lo stash delle modifiche prima di un cherry-pick senza commit.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-pick di $sha senza commit';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick di $count commit senza commit',
      one: 'Cherry-pick di $count commit senza commit',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return 'Cherry-pick di $sha eseguito';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick di $count commit eseguito',
      one: 'Cherry-pick di $count commit eseguito',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'Le modifiche sono in stage: rivedile ed esegui il commit.';

  @override
  String get actNothingPicked => 'Conflitti: non è stato applicato nulla';

  @override
  String get actPickOneByOne =>
      'Esegui il cherry-pick con i commit per risolvere i conflitti uno alla volta, poi fanne lo squash.';

  @override
  String actRevert(String sha) {
    return 'Revert $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Un cherry-pick o un revert non è terminato';

  @override
  String get actSequencerFinishFirst =>
      'Continualo o interrompilo prima di un nuovo cherry-pick.';

  @override
  String get actUnresolvedConflicts => 'Conflitti non risolti';

  @override
  String get actFinishResolution =>
      'Prima completa o interrompi la risoluzione dei conflitti.';

  @override
  String get actResolveButton => 'Risolvi';

  @override
  String get actResolveConflicts => 'Risolvi i conflitti';

  @override
  String actResetTo(String target) {
    return 'Reset su $target';
  }

  @override
  String actResetToMixed(String target) {
    return 'Reset su $target (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Reset su $target (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'Impossibile eseguire il reset con conflitti non risolti';

  @override
  String get actFinishOpFirst =>
      'Prima completa o interrompi l\'operazione in corso';

  @override
  String get actCannotMoveCurrent => 'Impossibile spostare il branch attuale';

  @override
  String get actResetInstead => 'Esegui invece un reset';

  @override
  String actMoveBranch(String name, String target) {
    return 'Sposta $name su $target';
  }

  @override
  String actCannotFastForward(String target) {
    return 'Impossibile eseguire il fast-forward di $target';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target ha commit che $to non ha';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Fast-forward di $target a $to';
  }

  @override
  String get actStash => 'Stash';

  @override
  String get actBranchFromStash => 'Branch dallo stash';

  @override
  String get actRenameStash => 'Rinomina stash';

  @override
  String actApplyFromStash(String path) {
    return 'Applica $path dallo stash';
  }

  @override
  String get actApplyHunkFromStash => 'Applica il blocco dallo stash';

  @override
  String get actStashApply => 'Stash apply';

  @override
  String get actStashPop => 'Stash pop';

  @override
  String get actStashedChanges => 'Modifiche messe nello stash';

  @override
  String get actDroppedStash => 'Stash eliminato';

  @override
  String get actRestoreStash => 'Ripristina stash';

  @override
  String get actStashDrop => 'Stash drop';

  @override
  String actMerge(String branch) {
    return 'Merge di $branch';
  }

  @override
  String get actMergeLabel => 'Merge';

  @override
  String actMergedStaged(String branch) {
    return 'Merge di $branch eseguito: in stage, senza commit';
  }

  @override
  String actMerged(String branch) {
    return 'Merge di $branch eseguito';
  }

  @override
  String get actSwitchFinished => 'Il cambio di branch era già terminato.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'Impossibile passare a $branch';
  }

  @override
  String get actRebase => 'Rebase';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commit di merge sono stati appiattiti in una cronologia lineare. Annulla li ripristina.',
      one: 'Un commit di merge è stato appiattito in una cronologia lineare. Annulla lo ripristina.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Messaggio di fixup pronto';

  @override
  String get actFixupHint =>
      'Metti in stage la correzione ed esegui il commit; un rebase con autosquash la incorporerà.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Interrotto su `$command`. Ciò che ha avviato potrebbe essere ancora in esecuzione. Continua senza di esso oppure interrompi.';
  }

  @override
  String get actExecFailed => 'Passaggio exec non riuscito';

  @override
  String get actRewordRejected =>
      'Il nuovo messaggio di commit è stato rifiutato';

  @override
  String get actRebaseBreak => 'Rebase in pausa su un break';

  @override
  String actExecFailedHint(String command) {
    return '`$command` non è riuscito. Correggi, esegui il commit, poi continua dal pannello Modifiche.';
  }

  @override
  String get actRewordRejectedHint =>
      'git lo ha rifiutato, di solito per un hook di commit. Correggi tu il messaggio con un amend, oppure continua per mantenere quello vecchio.';

  @override
  String get actBreakHint =>
      'Dai un\'occhiata o fai un amend, poi continua dal pannello Modifiche.';

  @override
  String get actSplitReady => 'Commit pronto per essere diviso';

  @override
  String get actSplitHint =>
      'Metti in stage ed esegui il commit delle sue modifiche in più parti, poi continua dal pannello Modifiche.';

  @override
  String get actCommitMessageEmpty => 'Il messaggio di commit è vuoto';

  @override
  String get actReword => 'Modifica messaggio del commit';

  @override
  String get actNotOnBranch => 'Il commit non è sul branch attuale';

  @override
  String get actCannotEditMessage => 'Impossibile modificare questo messaggio';

  @override
  String get actRewordWouldFlatten =>
      'Riscriverlo comporterebbe la riapplicazione di un commit di merge, che appiattirebbe la cronologia sopra di esso.';

  @override
  String get actCannotSplit => 'Impossibile dividere questo commit';

  @override
  String get actSplitRootCommit =>
      'Il primo commit della cronologia non ha un genitore rispetto a cui dividerlo.';

  @override
  String get actSplitMergeCommit => 'Un commit di merge non può essere diviso.';

  @override
  String get actSplitUnfinished => 'Modifiche rimaste';

  @override
  String get actSplitUnfinishedHint =>
      'Esegui il commit delle modifiche rimanenti come un\'altra parte, oppure scartale, poi continua.';

  @override
  String get actRebaseInProgress => 'Un rebase è già in corso';

  @override
  String get actRebaseFinishFirst =>
      'Completalo o interrompilo prima di avviarne un altro.';

  @override
  String get actAbortRebase => 'Interrompi rebase';

  @override
  String get actRebaseRestored => 'Il branch è com\'era prima del rebase.';

  @override
  String get actRebasePaused => 'Rebase in pausa';

  @override
  String get actRebaseNothingToResolve =>
      'Niente da risolvere: continua dal pannello Modifiche, oppure interrompi per tornare indietro.';

  @override
  String get actConflictsResolved => 'Conflitti risolti';

  @override
  String get actReviewThenCommit =>
      'Controlla il risultato in stage, poi esegui il commit.';

  @override
  String get actReviewThenContinue =>
      'Controlla il risultato in stage, poi continua.';

  @override
  String get actContinueRebase => 'Continua rebase';

  @override
  String actContinueCherryPick(String sha) {
    return 'Continua cherry-pick $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Continua revert $sha';
  }

  @override
  String get actAbort => 'Interrompi';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Esecuzione bisect';

  @override
  String get actBisectStartStep => 'Bisect: avvio';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: segna $term';
  }

  @override
  String get actBisectResetStep => 'Bisect: reset';

  @override
  String get actBisectRunStep => 'Bisect: esecuzione';

  @override
  String get actBisectLogStep => 'Bisect: log';

  @override
  String get actBisectDirty =>
      'Esegui il commit o lo stash delle modifiche prima di avviare un bisect.';

  @override
  String get actBisectNeedsBad =>
      'Segna un commit cattivo per avviare un bisect.';

  @override
  String get actBisectRunDirty =>
      'Esegui il commit o lo stash delle modifiche prima di affidare la ricerca a un comando: testerebbe le tue modifiche non committate e registrerebbe il verdetto sul commit estratto da git.';

  @override
  String get actAddWorktree => 'Aggiunta del worktree';

  @override
  String get actRemoveWorktree => 'Rimozione del worktree';

  @override
  String get actMoveWorktree => 'Spostamento del worktree';

  @override
  String get actLockWorktree => 'Blocco del worktree';

  @override
  String get actUnlockWorktree => 'Sblocco del worktree';

  @override
  String get actPruneWorktrees => 'Pulizia dei worktree';

  @override
  String get bootClone => 'Clonazione';

  @override
  String get bootCreate => 'Creazione';

  @override
  String get bootUrlDestRequired => 'URL e destinazione sono obbligatori';

  @override
  String get bootBadDepth => 'La profondità deve essere un numero positivo';

  @override
  String get bootBadBranch => 'Nome di branch non valido';

  @override
  String get bootBadFolder => 'Nome di cartella non valido';

  @override
  String get bootOutsideParent =>
      'La destinazione è fuori dalla cartella superiore';

  @override
  String bootDestExists(String path) {
    return 'La destinazione esiste già: $path';
  }

  @override
  String get bootNameFolderRequired => 'Nome e cartella sono obbligatori';

  @override
  String bootFolderExists(String path) {
    return 'La cartella esiste già: $path';
  }

  @override
  String get bootInitialCommitFailed => 'Commit iniziale non riuscito';

  @override
  String get pfSshKeyFileName =>
      'Nome del file della chiave (es. id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Chiave generata senza passphrase';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Nome della chiave non valido: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Esiste già una chiave chiamata $name';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen non riuscito: $detail';
  }

  @override
  String get prefsTabRepository => 'Repository';

  @override
  String get rcfgNoRepo =>
      'Apri un repository per vederne le impostazioni git.';

  @override
  String get rcfgWriteTo => 'Scrivi in';

  @override
  String get rcfgScopeLocal => 'Questo repository';

  @override
  String get rcfgScopeGlobal => 'Globale';

  @override
  String get rcfgScopeSystem => 'Sistema';

  @override
  String get rcfgScopeWorktree => 'Worktree';

  @override
  String get rcfgScopeCommand => 'Riga di comando';

  @override
  String get rcfgScopeOther => 'Altro';

  @override
  String get rcfgInherit => 'Eredita';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'In uso: $value — $scope';
  }

  @override
  String get rcfgNotSet => 'In uso: non impostato — predefinito di git';

  @override
  String get rcfgUserName => 'Nome';

  @override
  String get rcfgUserEmail => 'Email';

  @override
  String get rcfgPullRebase => 'Pull con rebase';

  @override
  String get rcfgAutoSetupRemote => 'Imposta l\'upstream al primo push';

  @override
  String get rcfgFetchPrune => 'Pulisci durante il fetch';

  @override
  String get rcfgAutocrlf => 'Fine riga';

  @override
  String get rcfgGpgSign => 'Firma i commit';

  @override
  String get rcfgRerere => 'Riusa le risoluzioni registrate';

  @override
  String get rcfgSave => 'Salva';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'I commit fatti in Mergelio usano il profilo «$label»: $name <$email>. Questi valori si applicano a git fuori da Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'La strategia di pull di Mergelio è Rebase, quindi Mergelio esegue il pull con --rebase a prescindere da questa impostazione.';

  @override
  String get rcfgPullMergeApp =>
      'La strategia di pull di Mergelio è Merge, che lascia la scelta a git: decide questa impostazione.';

  @override
  String get rcfgPruneNote =>
      'Mergelio esegue sempre la pulizia durante il fetch; questa impostazione si applica a git fuori da Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio imposta da solo l\'upstream al primo push di un branch; questa impostazione si applica a git fuori da Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return 'Impossibile modificare $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'Impossibile leggere la configurazione di git: $error';
  }

  @override
  String get extOpenInEditor => 'Apri nell\'editor';

  @override
  String get extOpenInDiffTool => 'Apri nello strumento di diff';

  @override
  String get extOpenInMergeTool => 'Apri nello strumento di merge';

  @override
  String extOpenInMergeToolNamed(String path) {
    return 'Apri $path nello strumento di merge';
  }

  @override
  String get extMergeTool => 'Strumento di merge';

  @override
  String extFileMissing(String path) {
    return '$path non è nell\'albero di lavoro';
  }

  @override
  String get extBadCommand =>
      'Impossibile interpretare il comando dell\'editor';

  @override
  String get extBadCommandHint =>
      'Controllane le virgolette in Preferenze → Generali → Apri i file con.';

  @override
  String extLaunchFailed(String program) {
    return 'Impossibile aprire $program';
  }

  @override
  String get extNoDiffTool => 'Nessuno strumento di diff impostato';

  @override
  String get extNoDiffToolHint =>
      'Impostane uno con: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'Nessuno strumento di merge impostato';

  @override
  String get extNoMergeToolHint =>
      'Impostane uno con: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool viene eseguito in un terminale';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio non può mostrare uno strumento da terminale. Impostane uno grafico in diff.guitool o merge.guitool.';

  @override
  String extToolFailed(String tool) {
    return '$tool ha segnalato un errore';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path risolto in $tool';
  }

  @override
  String extStillConflicted(String path) {
    return '$path ha ancora conflitti';
  }

  @override
  String get extStillConflictedHint =>
      'Lo strumento di merge non ha segnalato la riuscita, quindi git ha lasciato il file non risolto.';

  @override
  String get prefsOpenFilesWith => 'Apri i file con';

  @override
  String get extEditorSystem => 'Predefinito di sistema';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Personalizzato';

  @override
  String get extEditorCommandLabel => 'Comando dell\'editor';

  @override
  String get extEditorPlaceholders => 'Sostituiti:';

  @override
  String get extOpenIn => 'Apri in…';

  @override
  String extTooManyDiffTools(int count) {
    return 'Ci sono già $count strumenti di diff aperti';
  }

  @override
  String get extTooManyDiffToolsHint => 'Chiudine uno per aprirne un altro.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path è stato eliminato su uno dei lati';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Uno strumento di merge non può risolverlo. Mantieni un lato o elimina il file qui.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool potrebbe essere ancora aperto';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio ha smesso di attenderlo. Il file resta in conflitto e ciò che lo strumento salva ora non viene messo in stage.';

  @override
  String get menuAddNote => 'Aggiungi nota…';

  @override
  String get menuEditNote => 'Modifica nota…';

  @override
  String get menuRemoveNote => 'Rimuovi nota';

  @override
  String get cdNote => 'Nota';

  @override
  String get cdNoteUnreadable => 'Impossibile leggere la nota';

  @override
  String get cdCopyNote => 'Copia nota';

  @override
  String get noteAddTitle => 'Aggiungi nota';

  @override
  String get noteEditTitle => 'Modifica nota';

  @override
  String get noteHint =>
      'Una nota viene allegata al commit senza modificarlo. Salvala vuota per rimuoverla. Le note restano su questo computer finché non ne esegui il push dal menu di un remote.';

  @override
  String get sbPushNotes => 'Push delle note';

  @override
  String get sbFetchNotes => 'Fetch delle note';

  @override
  String actSetNote(String sha) {
    return 'Salvataggio della nota su $sha';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Rimozione della nota su $sha';
  }

  @override
  String actPushNotes(String remote) {
    return 'Push delle note su $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Fetch delle note da $remote';
  }

  @override
  String actFetchPr(int number) {
    return 'Fetch della pull request #$number';
  }

  @override
  String actFetchMr(int number) {
    return 'Fetch della merge request !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin non la contiene. Potrebbe essere stata eliminata, oppure origin non è il repository su cui è stata aperta.';

  @override
  String get actPrMovedWhileOpening =>
      'La richiesta è cambiata mentre veniva aperta. Riprova.';

  @override
  String get actPrTargetUnusable =>
      'La richiesta punta a un nome di branch di cui git non può eseguire il fetch.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin non ha il branch $branch, a cui punta la richiesta.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch è già aggiornato';
  }

  @override
  String get actNoNotesToPush => 'Nessuna nota da inviare';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote non ha note';
  }

  @override
  String get mdViewSource => 'Sorgente';

  @override
  String get mdViewRendered => 'Anteprima';

  @override
  String get mdRemoteImageBlocked => 'Le immagini remote non vengono caricate';

  @override
  String get mdSideAbsent => 'Il file non esiste su questo lato';

  @override
  String get mdCouldNotOpenLink => 'Impossibile aprire il link nel browser';

  @override
  String ntfOpFinished(String op) {
    return '$op completato';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op non riuscito: $error';
  }

  @override
  String get ntfCloneFinished => 'Clonazione completata';

  @override
  String ntfCloneFailed(String error) {
    return 'Clonazione non riuscita: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref aperta: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref aperta: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref unita';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref unita';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref chiusa';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref chiusa';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref non più aperta';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref non più aperta';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI superata su $branch';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI non superata su $branch';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI superata su $branch ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI non superata su $branch ($ref)';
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
      other: '$n PR aperte',
      one: '$n PR aperta',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR aperte',
      one: '$n MR aperta',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PR chiuse',
      one: '$n PR chiusa',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR chiuse',
      one: '$n MR chiusa',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI non superata su $n commit',
      one: 'CI non superata su $n commit',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI superata su $n commit',
      one: 'CI superata su $n commit',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Notifiche';

  @override
  String get ntfMaster => 'Notifiche desktop';

  @override
  String get ntfEventLongOps => 'Fine delle operazioni lunghe';

  @override
  String get ntfEventCi => 'Risultati della CI';

  @override
  String get ntfEventPullRequests => 'Modifiche alle pull request';

  @override
  String get ntfLongOpThreshold => 'Notifica le operazioni più lunghe di';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n s';
  }

  @override
  String get ntfForgeHelp =>
      'Le notifiche di CI e pull request riguardano tutte le pull request aperte nel repository, più il branch attuale. Controllano GitHub/GitLab in background mentre Mergelio non è in primo piano, e solo per i repository aperti in cui sono attivate.';

  @override
  String get ntfRepoSection => 'Notifiche per questo repository';

  @override
  String get ntfRepoMasterOff =>
      'Le notifiche desktop sono disattivate nelle impostazioni globali, quindi non viene mostrato nulla finché non le attivi.';

  @override
  String ntfUseGlobal(String state) {
    return 'Usa globale ($state)';
  }

  @override
  String get ntfOn => 'Attive';

  @override
  String get ntfOff => 'Disattive';

  @override
  String get ntfNoForge =>
      'Nessun account forge per questo repository: le notifiche di CI e pull request non possono funzionare.';

  @override
  String get prefsTabNetwork => 'Rete';

  @override
  String get proxyTitle =>
      'Proxy per pull request e verifica degli aggiornamenti';

  @override
  String get proxyModeAuto => 'Come git';

  @override
  String get proxyModeManual => 'Manuale';

  @override
  String get proxyModeOff => 'Nessun proxy';

  @override
  String get proxyUrlLabel => 'URL del proxy';

  @override
  String get proxyStatusDirect => 'Attualmente: connessione diretta';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Attualmente: connessione diretta, impostata da $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Attualmente: tramite $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Attualmente: tramite $address, da $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting indica un proxy SOCKS o https://, che le richieste di Mergelio non possono usare, quindi vanno dirette.';
  }

  @override
  String get proxyAutoNote =>
      'Usa http.proxy dalla configurazione globale o di sistema di git, poi le variabili d\'ambiente HTTPS_PROXY, http_proxy e ALL_PROXY, escludendo gli host elencati in NO_PROXY. Un proxy impostato nella configurazione di un repository vale solo per i comandi git in quel repository.';

  @override
  String get proxyGuiEnvNote =>
      'Le app aperte dal Finder o dal Dock non vedono le variabili esportate in un profilo della shell. Imposta http.proxy di git per coprire ogni avvio.';

  @override
  String get proxyGitNote =>
      'I comandi di Git — fetch, pull, push, clone — seguono sempre la configurazione di git.';

  @override
  String get proxyManualNote =>
      'Ogni richiesta passa per questo proxy, inclusi gli host elencati in NO_PROXY.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'Il nome utente e la password in $setting non possono essere inviati: Mergelio ha bisogno di entrambi, senza \';\' in nessuno dei due e senza \':\' nel nome utente. Un proxy che li richiede rifiuterà queste richieste.';
  }

  @override
  String get proxyForGit => 'Usa questa impostazione anche per i comandi git';

  @override
  String get proxyForGitNote =>
      'Fetch, pull, push e clone via https usano questa impostazione invece della configurazione proxy di git. Un proxy che git ha configurato per un URL specifico ha comunque la precedenza, e i remote ssh non sono interessati.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version non supporta questa impostazione; serve git 2.31 o successivo, quindi i comandi git mantengono la propria configurazione proxy.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'si connettono',
      one: 'si connette',
    );
    return 'In $repo, $remotes $_temp0 via ssh, che questa impostazione non copre: git invia il traffico ssh direttamente al server.';
  }

  @override
  String get convTitle => 'CONVERSAZIONE';

  @override
  String convTitleCount(int count) {
    return 'CONVERSAZIONE ($count)';
  }

  @override
  String get convCommentsTitle => 'COMMENTI';

  @override
  String convCommentsTitleCount(int count) {
    return 'COMMENTI ($count)';
  }

  @override
  String get convEmpty => 'Ancora nessun commento.';

  @override
  String get convApproved => 'Approvata';

  @override
  String get convChangesRequested => 'Modifiche richieste';

  @override
  String get convCommented => 'Commentata';

  @override
  String get convDismissed => 'Respinta';

  @override
  String convApprovedBy(String names) {
    return 'Approvata da: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Modifiche richieste da: $names';
  }

  @override
  String get convOutdated => 'Obsoleto';

  @override
  String get convResolved => 'Risolto';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Discussione mostrata fino al $dateString. Apri nel browser per il resto.';
  }

  @override
  String get convTruncatedUndated =>
      'Viene mostrata solo una parte della discussione. Apri nel browser per il resto.';

  @override
  String get convRefresh => 'Aggiorna conversazione';

  @override
  String get fwComposerHint => 'Lascia un commento';

  @override
  String get fwComment => 'Commenta';

  @override
  String get fwApprove => 'Approva';

  @override
  String get fwRequestChanges => 'Richiedi modifiche';

  @override
  String get fwReply => 'Rispondi';

  @override
  String get fwReplyHint => 'Scrivi una risposta';

  @override
  String get fwSend => 'Invia';

  @override
  String get fwPosted => 'Commento pubblicato';

  @override
  String get fwReplied => 'Risposta pubblicata';

  @override
  String get fwApprovedDone => 'Approvata';

  @override
  String get fwChangesRequestedDone => 'Modifiche richieste';

  @override
  String fwFailed(String forge) {
    return 'Impossibile pubblicare su $forge';
  }

  @override
  String get fwBlockedOff =>
      'Le azioni sulla forge sono disattivate. Attivale in Preferenze → Credenziali per commentare e revisionare da qui.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Aggiungi un token $forge in Preferenze → Credenziali per commentare e revisionare da qui.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Questo token consente solo la lettura. Per commentare e revisionare serve l\'ambito “$scope”.';
  }

  @override
  String get fwBlockedNoForge =>
      'Questo repository non si trova su una forge su cui Mergelio può scrivere.';

  @override
  String get fwCheckingAccess => 'Verifica dei permessi di questo token…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge ha rifiutato: questo token o account non può farlo qui.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge ha rifiutato: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge ha rifiutato la modifica.';
  }

  @override
  String get pfForgeWrites => 'Consenti azioni sulla forge';

  @override
  String get pfForgeWritesBody =>
      'Consente a Mergelio, con il tuo token, di creare pull e merge request, commentare, rispondere, inviare revisioni, eseguirne il merge, chiuderle o riaprirle, rieseguire la CI non riuscita, e di creare, commentare, chiudere, riaprire ed etichettare issue, ogni volta solo quando fai clic. Se disattivato, Mergelio si limita a leggere dalle forge.';

  @override
  String get fwMaybeSent =>
      'Nessuna risposta in tempo: potrebbe essere stato pubblicato comunque. Controlla la conversazione prima di inviare di nuovo.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'Il commento non è stato pubblicato: $reason';
  }

  @override
  String get fwMerge => 'Merge…';

  @override
  String fwMergeTitle(String label, String target) {
    return 'Eseguire il merge di $label in $target?';
  }

  @override
  String get fwMergeMethodMerge => 'Crea un commit di merge';

  @override
  String get fwMergeMethodSquash => 'Squash e merge';

  @override
  String get fwMergeMethodRebase => 'Rebase e merge';

  @override
  String get fwMergeConfirm => 'Merge';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge esegue il merge dalla sua parte: Mergelio non esegue alcun commit in locale. Esegui poi un fetch per vederlo qui. L\'operazione non può essere annullata da Mergelio.';
  }

  @override
  String get fwMergedDone => 'Merge eseguito';

  @override
  String get fwMergeHeadMoved =>
      'Sono stati inviati nuovi commit da quando è stata aperta questa revisione. Riapri la revisione per eseguire il merge di ciò che hai visto.';

  @override
  String get fwMergeNoMethod =>
      'Questo repository non consente alcun metodo di merge utilizzabile da Mergelio.';

  @override
  String get fwClose => 'Chiudi';

  @override
  String get fwReopen => 'Riapri';

  @override
  String get fwClosedDone => 'Chiusa';

  @override
  String get fwReopenedDone => 'Riaperta';

  @override
  String get fwRerun => 'Riesegui non riusciti';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riesecuzione di $count run non riusciti',
      one: 'Riesecuzione di 1 run non riuscito',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Nessun run non riuscito qui che $forge possa rieseguire';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non è stato possibile rieseguirli',
      one: '1 non è stato possibile rieseguirlo',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge ora mostra un diff diverso per questa richiesta. Riapri la revisione per commentare ciò che c\'è adesso.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Commenta la riga $line';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Commenta le righe $start–$end';
  }

  @override
  String get rcCommentThisLine => 'Commenta questa riga';

  @override
  String get rcCommentHint => 'Commenta queste righe';

  @override
  String get rcAddToReview => 'Aggiungi alla revisione';

  @override
  String get rcSave => 'Salva';

  @override
  String get rcEdit => 'Modifica';

  @override
  String get rcDelete => 'Elimina';

  @override
  String get rcPending => 'In sospeso';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commenti in sospeso',
      one: '1 commento in sospeso',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Invia revisione…';

  @override
  String get rcDiscard => 'Scarta';

  @override
  String get rcDiscardTitle => 'Scartare i commenti in sospeso?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count commenti che hai scritto andranno persi.',
      one: 'Il commento che hai scritto andrà perso.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Scritti su un\'altra versione di questa richiesta, quindi non possono più essere inviati. Copia ciò che ti serve, poi scartali.';

  @override
  String rcSubmitTitle(String label) {
    return 'Revisione di $label';
  }

  @override
  String get rcSummaryHint => 'Riepilogo (facoltativo)';

  @override
  String get rcSummaryNeeded => 'Per richiedere modifiche serve un riepilogo.';

  @override
  String get rcSubmit => 'Invia';

  @override
  String get rcSubmitted => 'Revisione inviata';

  @override
  String get rcDropTitle => 'Scartare il commento che stai scrivendo?';

  @override
  String get rcDropBody => 'Ciò che hai scritto andrà perso.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'Hai commenti in bozza non pubblicati su questa richiesta in $forge. Pubblicali o eliminali prima lì: inviare questa revisione pubblicherebbe anche quelli.';
  }

  @override
  String get rcSubmitDropTitle =>
      'Inviare senza il commento che stai scrivendo?';

  @override
  String get rcSubmitDropBody =>
      'Non fa ancora parte della revisione e andrà perso. Aggiungilo o salvalo prima per inviarlo insieme agli altri.';

  @override
  String get rcSubmitDropConfirm => 'Invia senza';

  @override
  String rcWhyTwoDot(String mode) {
    return 'I commenti alle righe si scrivono nella vista “$mode”, quella che mostra il diff proprio della richiesta.';
  }

  @override
  String get cprTitlePr => 'Crea pull request';

  @override
  String get cprTitleMr => 'Crea merge request';

  @override
  String get cprTitleLabel => 'Titolo';

  @override
  String get cprDescriptionLabel => 'Descrizione';

  @override
  String get cprTargetHint => 'Branch di destinazione';

  @override
  String get cprDraft => 'Crea come bozza';

  @override
  String cprPublishNote(String branch) {
    return '$branch non è ancora su origin. Prima verrà inviato lì e impostato per tracciarlo.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prima esegui il push di $count nuovi commit',
      one: 'Prima esegui il push di 1 nuovo commit',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Crea';

  @override
  String get cprPushAndCreate => 'Push e crea';

  @override
  String get cprOpenInBrowser => 'Apri nel browser';

  @override
  String cprCreatedPr(int number) {
    return 'Pull request #$number creata';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Merge request !$number creata';
  }

  @override
  String get cprOpenReview => 'Revisiona';

  @override
  String get cprMaybeCreatedPr =>
      'Nessuna risposta in tempo: potrebbe essere stata creata comunque. Controlla le pull request prima di crearla di nuovo.';

  @override
  String get cprMaybeCreatedMr =>
      'Nessuna risposta in tempo: potrebbe essere stata creata comunque. Controlla le merge request prima di crearla di nuovo.';

  @override
  String actPushBranch(String branch) {
    return 'Push di $branch';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Origin non ha ancora $count commit di $branch: la pagina della richiesta mostra solo ciò che ha origin',
      one:
          'Origin non ha ancora 1 commit di $branch: la pagina della richiesta mostra solo ciò che ha origin',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Push';

  @override
  String cprAccessUnknown(String forge) {
    return 'Impossibile verificare i permessi del token $forge, quindi è stata aperta la pagina della richiesta';
  }

  @override
  String get cprOpenedInBrowser => 'Aperta nel browser';

  @override
  String get cprHintOffPr =>
      'Per creare pull request in Mergelio, attiva “Consenti azioni sulla forge” in Preferenze → Credenziali.';

  @override
  String get cprHintOffMr =>
      'Per creare merge request in Mergelio, attiva “Consenti azioni sulla forge” in Preferenze → Credenziali.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Per creare pull request in Mergelio, aggiungi un token $forge in Preferenze → Credenziali.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Per creare merge request in Mergelio, aggiungi un token $forge in Preferenze → Credenziali.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Questo token consente solo la lettura. Per creare pull request in Mergelio serve l\'ambito “$scope”.';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Questo token consente solo la lettura. Per creare merge request in Mergelio serve l\'ambito “$scope”.';
  }

  @override
  String get ixClose => 'Chiudi issue';

  @override
  String get ixReopen => 'Riapri issue';

  @override
  String get ixClosedDone => 'Issue chiusa';

  @override
  String get ixReopenedDone => 'Issue riaperta';

  @override
  String get ixLabels => 'Etichette…';

  @override
  String ixLabelsTitle(int number) {
    return 'Etichette di #$number';
  }

  @override
  String get ixLabelsNone =>
      'Questo repository non ha ancora etichette. Le etichette si creano sulla forge.';

  @override
  String get ixLabelsSave => 'Salva';

  @override
  String get ixLabelsDone => 'Etichette aggiornate';

  @override
  String get ixNew => 'Nuova issue';

  @override
  String ixCreated(int number) {
    return 'Issue #$number creata';
  }

  @override
  String get ixOpenIssue => 'Apri';

  @override
  String get ixMaybeCreated =>
      'Nessuna risposta in tempo: potrebbe essere stata creata comunque. Controlla le issue prima di crearla di nuovo.';

  @override
  String ixAccessUnknown(String forge) {
    return 'Impossibile verificare i permessi del token $forge, quindi è stata aperta la pagina della nuova issue';
  }

  @override
  String get ixHintOff =>
      'Per creare issue in Mergelio, attiva “Consenti azioni sulla forge” in Preferenze → Credenziali.';

  @override
  String ixHintNoToken(String forge) {
    return 'Per creare issue in Mergelio, aggiungi un token $forge in Preferenze → Credenziali.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Questo token consente solo la lettura. Per creare issue in Mergelio serve l\'ambito “$scope”.';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'Impossibile aprire nel browser la pagina della nuova issue';

  @override
  String get prefsTabAi => 'IA';

  @override
  String get aiOllamaTitle => 'Modelli locali (Ollama)';

  @override
  String get aiOllamaEnable => 'Usa i modelli Ollama locali';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio comunica solo con il server Ollama all\'indirizzo qui sotto. Finché è disattivato, non viene contattato nulla.';

  @override
  String get aiOllamaAddress => 'Indirizzo del server';

  @override
  String get aiOllamaAddressInvalid =>
      'Inserisci un indirizzo http:// o https:// senza nome utente né password, ad esempio http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Verifica in corso…';

  @override
  String aiOllamaConnected(String version) {
    return 'Collegato — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama non è in esecuzione su $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'A questo indirizzo ha risposto qualcosa, ma non è Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'Il server ha risposto con HTTP $code. Se Ollama si trova dietro un proxy, verifica che lasci passare le richieste.';
  }

  @override
  String get aiOllamaRefresh => 'Verifica di nuovo';

  @override
  String get aiOllamaModel => 'Modello';

  @override
  String get aiOllamaNoModels =>
      'Ancora nessun modello scaricato. Esegui “ollama pull <model>” in un terminale, poi verifica di nuovo.';

  @override
  String get aiOllamaModelsFailed => 'Impossibile elencare i modelli scaricati';

  @override
  String get aiOllamaModelNone => 'Scegli un modello';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model non è più scaricato su questo server';
  }

  @override
  String get aiGenButton => 'Scrivi il messaggio con l\'IA';

  @override
  String get aiGenTitle => 'Scrittura del messaggio di commit';

  @override
  String aiGenWorking(String model) {
    return '$model sta scrivendo il messaggio…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Per farlo, le tue modifiche vengono inviate a $host.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'Nessun messaggio scritto: $reason';
  }

  @override
  String get aiGenNothing =>
      'la risposta del modello non conteneva alcun messaggio';

  @override
  String get aiGenOwnTitle => 'Scrivi tu il messaggio';

  @override
  String get aiGenOwnHint =>
      'Questo è il messaggio che git ha creato unendo i commit compressi con squash. Modificalo o lascialo così com\'è.';

  @override
  String get aiGenKeep => 'Mantieni il messaggio di git';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Commit compresso $index di $count: $subject';
  }

  @override
  String get rbAiSquash => 'Scrivi con l\'IA i messaggi dei commit compressi';

  @override
  String rbAiSquashHint(String model) {
    return 'Al termine del rebase, $model scrive un nuovo messaggio per ogni commit creato con squash. Puoi annullare e scrivere il tuo.';
  }

  @override
  String get aiMergeButton => 'Suggerisci un merge con l\'IA';

  @override
  String get aiMergeAll => 'Suggerisci tutto con l\'IA';

  @override
  String get aiMergeTitle => 'Merge del conflitto';

  @override
  String aiMergeWorking(String model) {
    return '$model sta eseguendo il merge del conflitto…';
  }

  @override
  String get aiMergeSuggestion =>
      'Suggerimento dell\'IA: controllalo, poi usalo o modificalo. Nulla viene risolto finché non lo fai.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Conflitto $index di $count in $path';
  }

  @override
  String get mergeLineByLine =>
      'Ogni riga è stata modificata su un solo lato, quindi il merge è stato fatto riga per riga partendo dalla base. Controllalo, poi usalo.';

  @override
  String get aiMergeReplaceTitle => 'Sostituire la tua modifica?';

  @override
  String get aiMergeReplaceBody =>
      'Il risultato di questo conflitto contiene modifiche tue. Un nuovo suggerimento le sostituirà.';

  @override
  String get aiMergeReplace => 'Sostituisci';

  @override
  String get insTitle => 'Statistiche del repository';

  @override
  String get insPaletteOpen => 'Statistiche del repository…';

  @override
  String get insPeriodAll => 'Tutta la cronologia';

  @override
  String get insPeriodYear => 'Ultimi 12 mesi';

  @override
  String get insPeriodQuarter => 'Ultimi 90 giorni';

  @override
  String get insPeriodMonth => 'Ultimi 30 giorni';

  @override
  String get insStatCommits => 'Commit';

  @override
  String get insStatContributors => 'Contributori';

  @override
  String get insStatLines => 'Righe modificate';

  @override
  String get insStatFiles => 'File modificati';

  @override
  String get insActivity => 'Attività dei commit';

  @override
  String get insPerWeek => 'a settimana';

  @override
  String get insPerMonth => 'al mese';

  @override
  String get insPerYear => 'all\'anno';

  @override
  String get insLoadFailed => 'Impossibile leggere la cronologia.';

  @override
  String get insRetry => 'Riprova';

  @override
  String insWeekOf(String date) {
    return 'Settimana del $date';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '$count commit',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'Contributori';

  @override
  String get insFiles => 'File modificati più spesso';

  @override
  String insShowAll(int count) {
    return 'Mostra tutti ($count)';
  }

  @override
  String get insShowFewer => 'Mostra meno';

  @override
  String get insOnlyAuthor => 'Mostra solo il lavoro di questa persona';

  @override
  String get insShowEveryone => 'Mostra tutti';

  @override
  String get insEmpty => 'Nessun commit in questo periodo.';

  @override
  String get insFootnote =>
      'I commit di merge non sono conteggiati. Le date indicano quando è stata scritta ogni modifica (data dell\'autore). I nomi seguono il .mailmap del repository.';

  @override
  String insTruncated(String count) {
    return 'Sono conteggiati solo gli ultimi $count commit.';
  }
}
