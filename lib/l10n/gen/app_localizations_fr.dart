// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get close => 'Fermer';

  @override
  String get apply => 'Appliquer';

  @override
  String get import => 'Importer';

  @override
  String get export => 'Exporter';

  @override
  String get tooltipTerminal => 'Terminal (⌘`)';

  @override
  String get tooltipSearch => 'Rechercher (⌘F)';

  @override
  String get tooltipPalette => 'Palette de commandes (⌘K)';

  @override
  String get tooltipPreferences => 'Préférences (⌘,)';

  @override
  String get tooltipProfiles => 'Profils';

  @override
  String get tooltipProjectFiles => 'Fichiers du projet';

  @override
  String get tooltipHistory => 'Historique';

  @override
  String get opFetch => 'Récupérer';

  @override
  String get opPull => 'Tirer';

  @override
  String get opPullRebase => 'Tirer (rebase)';

  @override
  String get opPush => 'Pousser';

  @override
  String get opPushOrigin => 'Pousser vers origin';

  @override
  String get opForcePush => 'Pousser en force (with lease)';

  @override
  String get opPushOptions => 'Pousser…';

  @override
  String get welcomeOpen => 'Ouvrir';

  @override
  String get welcomeRecents => 'Dépôts récents';

  @override
  String get welcomeNoRecents => 'Aucun dépôt récent pour l\'instant';

  @override
  String get prefsTitle => 'Préférences';

  @override
  String get prefsTabGeneral => 'Général';

  @override
  String get prefsTabAppearance => 'Apparence';

  @override
  String get prefsTabShortcuts => 'Raccourcis';

  @override
  String get prefsTabCredentials => 'Identifiants';

  @override
  String get prefsAutoFetch => 'Récupération automatique';

  @override
  String get prefsFetchNotesWithFetch =>
      'Récupérer les notes à chaque récupération';

  @override
  String get prefsAutoFetchInterval => 'Intervalle de récupération automatique';

  @override
  String get prefsConfirmDestructive => 'Confirmer les actions destructives';

  @override
  String get prefsRestoreTabs => 'Restaurer les onglets au lancement';

  @override
  String get prefsZoom => 'Zoom';

  @override
  String get prefsGroupStyle => 'Sélecteur de groupe';

  @override
  String get prefsPullStrategy => 'Stratégie de pull';

  @override
  String get prefsPullAutostash => 'Remisage automatique au pull';

  @override
  String get prefsDateFormat => 'Format de date';

  @override
  String get prefsGraphColumns => 'Colonnes du graphe';

  @override
  String get prefsCompactRows => 'Lignes compactes';

  @override
  String get prefsLanguage => 'Langue';

  @override
  String get prefsTheme => 'Thème';

  @override
  String get prefsAccent => 'Couleur d\'accent';

  @override
  String get prefsBranchColours => 'Couleurs des branches';

  @override
  String get prefsResetColours => 'Réinitialiser les couleurs';

  @override
  String get prefsSavedThemes => 'Thèmes enregistrés';

  @override
  String get prefsSaveCurrent => 'Enregistrer l\'actuel…';

  @override
  String get strategyMerge => 'fusion';

  @override
  String get strategyRebase => 'rebase';

  @override
  String get dateMedium => 'moyen';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'court';

  @override
  String get prefsClockFormat => 'Horloge';

  @override
  String get clock24 => '24 heures';

  @override
  String get clock12 => '12 heures';

  @override
  String get themeDark => 'sombre';

  @override
  String get themeLight => 'clair';

  @override
  String get themeSystem => 'système';

  @override
  String get languageSystem => 'Système';

  @override
  String get graphHistory => 'HISTORIQUE';

  @override
  String get graphLoadingOlder => 'Chargement des commits plus anciens…';

  @override
  String get graphCompact => 'Compact';

  @override
  String get filterHideMerges => 'Masquer les fusions';

  @override
  String get filterHideTags => 'Masquer les tags';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'Dans les diffs…';

  @override
  String get searchContentHelp => 'Commits ayant ajouté ou supprimé ce texte';

  @override
  String get searchContentRegexHelp =>
      'Commits dont une ligne ajoutée ou supprimée correspond à cette expression régulière';

  @override
  String get searchRunning => 'Recherche…';

  @override
  String get searchNoMatches => 'Aucun résultat';

  @override
  String get searchAuthorHelp =>
      'Nom ou e-mail, recherché dans tout l\'historique';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Jusqu\'à $count autres résultats dans l\'historique plus ancien — charger plus',
      one:
          'Jusqu\'à $count autre résultat dans l\'historique plus ancien — charger plus',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Date';

  @override
  String get filterDateHelp => 'Filtrer par date de création du commit';

  @override
  String get filterDateAny => 'N\'importe quand';

  @override
  String get filterDateWeek => '7 derniers jours';

  @override
  String get filterDateMonth => '30 derniers jours';

  @override
  String get filterDateYear => '12 derniers mois';

  @override
  String get filterDateCustom => 'Période personnalisée…';

  @override
  String filterDateSince(String date) {
    return 'Depuis le $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'Jusqu\'au $date';
  }

  @override
  String get menuCheckout => 'Extraire ce commit';

  @override
  String get menuCreateBranch => 'Créer une branche ici';

  @override
  String get menuCreateTag => 'Créer un tag ici';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'Inverser';

  @override
  String get menuRebaseHere => 'Rebaser jusqu\'ici…';

  @override
  String get menuCreateFixup => 'Préparer un fixup pour ce commit';

  @override
  String get menuResetMixed => 'Réinitialiser ici (--mixed)';

  @override
  String get menuResetHard => 'Réinitialiser ici (--hard)';

  @override
  String get menuEditMessage => 'Modifier le message…';

  @override
  String get menuSplitCommit => 'Scinder le commit…';

  @override
  String get menuCopySummary => 'Copier le résumé';

  @override
  String get menuCopyDescription => 'Copier la description';

  @override
  String get menuCopyMessage => 'Copier le message';

  @override
  String get menuCopySha => 'Copier le SHA';

  @override
  String get menuMarkCompare => 'Marquer pour comparaison';

  @override
  String get menuClearCompareMark => 'Effacer la marque de comparaison';

  @override
  String menuCompareWith(String ref) {
    return 'Comparer avec $ref';
  }

  @override
  String get rewordTitle => 'Modifier le message du commit';

  @override
  String get commitMessageUnreadable =>
      'Impossible de lire le message de ce commit';

  @override
  String get rewordPushedTitle => 'Réécrire un commit déjà poussé ?';

  @override
  String rewordPushedBody(String branches) {
    return 'Ce commit est déjà sur $branches. Modifier son message réécrit l\'historique : la branche devra être poussée en force et toute personne l\'ayant tirée devra se réinitialiser.';
  }

  @override
  String get rewordPushedConfirm => 'Réécrire quand même';

  @override
  String splitPushedBody(String branches) {
    return 'Ce commit est déjà sur $branches. Le scinder réécrit l\'historique : la branche devra être poussée en force et toute personne l\'ayant tirée devra se réinitialiser.';
  }

  @override
  String get mergeResolveConflicts => 'Résoudre les conflits';

  @override
  String get mergeRebase => 'Rebase';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Inverser $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Fusionner $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Fusionner $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total résolus';
  }

  @override
  String get mergeNextUnresolved => 'Conflit suivant';

  @override
  String get mergeAbort => 'Abandonner';

  @override
  String get mergeResolve => 'Résoudre';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Commit $sha par $author : $message';
  }

  @override
  String get a11yWorkingChanges => 'Modifications de l\'arbre de travail';

  @override
  String get a11yCommitGraph => 'Graphe de l\'historique des commits';

  @override
  String get shellAddRepository => 'Ajouter un dépôt';

  @override
  String get shellOpenRepoMenu => 'Ouvrir…';

  @override
  String get shellCloneRepoMenu => 'Cloner…';

  @override
  String get shellCreateRepoMenu => 'Créer…';

  @override
  String get shellOpenRecentMenu => 'Ouvrir un récent';

  @override
  String get shellRepoGroup => 'Groupe de dépôts';

  @override
  String get shellAllGroups => 'Tous';

  @override
  String get shellNewGroup => 'Nouveau groupe';

  @override
  String get shellNewGroupMenu => 'Nouveau groupe…';

  @override
  String get shellGroupName => 'Nom du groupe';

  @override
  String get shellRenameGroup => 'Renommer le groupe';

  @override
  String get shellRenameMenu => 'Renommer…';

  @override
  String get shellRenameGroupMenu => 'Renommer le groupe…';

  @override
  String get shellDeleteGroupTitle => 'Supprimer le groupe ?';

  @override
  String get shellDeleteGroupMenu => 'Supprimer le groupe…';

  @override
  String shellDeleteGroupBody(String name) {
    return '« $name » est retiré du sélecteur. Ses dépôts restent ouverts, sans groupe.';
  }

  @override
  String get shellCloseTab => 'Fermer l\'onglet';

  @override
  String get shellCloseOthers => 'Fermer les autres';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Retirer de $name';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Déplacer vers $name';
  }

  @override
  String get tabWorktree => 'Worktree';

  @override
  String tabWorktreeOf(String parent) {
    return 'Worktree de $parent';
  }

  @override
  String get wtAdd => 'Ajouter un worktree';

  @override
  String get wtLocation => 'Emplacement';

  @override
  String get wtBrowse => 'Parcourir…';

  @override
  String get wtNewBranch => 'Nouvelle branche';

  @override
  String get wtFrom => 'depuis';

  @override
  String get wtExistingBranch => 'Branche existante';

  @override
  String get wtDetachedAt => 'Détaché sur';

  @override
  String wtHeldBy(String name) {
    return '— dans $name';
  }

  @override
  String get wtBranchExists => 'Cette branche existe déjà';

  @override
  String get wtDirNotEmpty => 'Ce dossier n\'est pas vide';

  @override
  String get wtSubmodulesNote =>
      'Les sous-modules ne sont pas extraits dans un nouveau worktree ; initialisez-les vous-même dans celui-ci.';

  @override
  String get wtOpenInNewTab => 'Ouvrir dans un nouvel onglet';

  @override
  String get wtRemoveTitle => 'Supprimer le worktree ?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Extraite : $branch';
  }

  @override
  String get wtDirDeleted => 'Le dossier sera supprimé.';

  @override
  String get wtRemove => 'Supprimer';

  @override
  String get wtHasChangesTitle => 'Le worktree contient des modifications';

  @override
  String get wtForcingDiscards =>
      'Forcer la suppression rejette ces modifications.';

  @override
  String get wtForceRemove => 'Forcer la suppression';

  @override
  String get wtMoveTitle => 'Déplacer le worktree';

  @override
  String get wtAlreadyThere => 'Il se trouve déjà à cet emplacement';

  @override
  String wtNewLocationFor(String name) {
    return 'Nouvel emplacement pour $name';
  }

  @override
  String get wtMove => 'Déplacer';

  @override
  String get wtAlreadyCheckedOut => 'Déjà extraite';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch est extraite dans le worktree situé à';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Extraire quand même place la branche à deux endroits à la fois ; les commits faits dans l\'un laissent l\'autre en arrière.';

  @override
  String get wtCheckoutAnyway => 'Extraire quand même';

  @override
  String get wtOpenWorktree => 'Ouvrir le worktree';

  @override
  String get wtPruneTitle => 'Élaguer les worktrees obsolètes';

  @override
  String get wtNothingToPrune => 'Rien à élaguer.';

  @override
  String get wtEntriesWillBeRemoved => 'Ces entrées seront supprimées :';

  @override
  String get wtPrune => 'Élaguer';

  @override
  String get sbRepository => 'Dépôt';

  @override
  String get sbCollapse => 'Réduire';

  @override
  String get sbCouldNotRead => 'Impossible de lire le dépôt';

  @override
  String get sbRetry => 'Réessayer';

  @override
  String get sbBranches => 'Branches';

  @override
  String get sbNoBranches => 'Aucune branche';

  @override
  String get sbRemotes => 'Dépôts distants';

  @override
  String get sbNoRemotes => 'Aucun dépôt distant';

  @override
  String get sbTags => 'Tags';

  @override
  String get sbNoTags => 'Aucun tag';

  @override
  String get sbStashes => 'Remisages';

  @override
  String get sbNoStashes => 'Aucun remisage';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'Aucune entrée de reflog';

  @override
  String get sbCopySha => 'Copier le SHA';

  @override
  String get sbReflogFailed => 'Impossible de lire le reflog';

  @override
  String sbReflogTruncated(int count) {
    return 'Affichage des $count premières entrées';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return 'Extraire $sha ?';
  }

  @override
  String get sbReflogDetachBody =>
      'Laisse HEAD détaché sur ce commit. Aucune branche ne bouge : vous pouvez revenir à tout moment sur la branche où vous étiez.';

  @override
  String get sbReflogDetach => 'Extraire';

  @override
  String get sbReflogFilter => 'Filtrer les entrées';

  @override
  String get sbReflogNoMatches => 'Aucune entrée correspondante';

  @override
  String get sbBranchFilter => 'Filtrer les branches';

  @override
  String get sbBranchNoMatches => 'Aucune branche correspondante';

  @override
  String get sbClearFilter => 'Effacer le filtre';

  @override
  String get grfHide => 'Masquer dans le graphe';

  @override
  String get grfShow => 'Afficher dans le graphe';

  @override
  String get grfSolo => 'Isoler dans le graphe';

  @override
  String get grfUnsolo => 'Ne plus isoler';

  @override
  String get grfHiddenMark => 'Masquée dans le graphe';

  @override
  String get grfSoloMark => 'Isolée dans le graphe';

  @override
  String grfBarSolo(String names) {
    return 'Le graphe affiche uniquement $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branches masquées dans le graphe',
      one: '$count branche masquée dans le graphe',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Tout afficher';

  @override
  String get sbSubmodules => 'Sous-modules';

  @override
  String get sbNoSubmodules => 'Aucun sous-module';

  @override
  String get sbAddRemoteRow => 'Ajouter un dépôt distant…';

  @override
  String get sbAddRemoteTitle => 'Ajouter un dépôt distant';

  @override
  String get sbAdd => 'Ajouter';

  @override
  String get sbAddSubmoduleRow => 'Ajouter un sous-module…';

  @override
  String get sbPop => 'Dépiler';

  @override
  String get sbInit => 'Initialiser';

  @override
  String get sbUpdate => 'Mettre à jour';

  @override
  String get sbUpdateToRemote => 'Mettre à jour depuis le distant';

  @override
  String get sbSync => 'Synchroniser';

  @override
  String get sbDeinit => 'Désinitialiser';

  @override
  String get sbReset => 'Réinitialiser';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return 'Réinitialiser $branch sur $upstream ?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits non poussés sur $branch seront supprimés. Cette action peut être annulée.',
      one:
          '$count commit non poussé sur $branch sera supprimé. Cette action peut être annulée.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch sera déplacée sur $upstream. Cette action peut être annulée.';
  }

  @override
  String get sbCheckout => 'Extraire';

  @override
  String get sbMergeIntoCurrent => 'Fusionner dans la branche actuelle';

  @override
  String get sbRebaseOntoCurrent => 'Rebaser sur la branche actuelle';

  @override
  String get sbCompareWithCurrent => 'Comparer avec la branche actuelle';

  @override
  String get sbSetUpstreamItem => 'Définir la branche amont…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Définir la branche amont de $branch';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'ex. origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Réinitialiser sur le distant…';

  @override
  String get sbRenameItem => 'Renommer…';

  @override
  String get sbRenameBranchTitle => 'Renommer la branche';

  @override
  String get sbDeleteBranch => 'Supprimer la branche';

  @override
  String sbDeleteBranchTitle(String branch) {
    return 'Supprimer $branch ?';
  }

  @override
  String get sbDeleteBranchBody =>
      'La référence de la branche sera supprimée. Cette action peut être annulée.';

  @override
  String get sbDeleteBranchAndRemote =>
      'Supprimer la branche et la branche distante…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return 'Supprimer $branch et $upstream ?';
  }

  @override
  String get sbDeleteBothBody =>
      'La branche sera supprimée ici et sur le dépôt distant. Seule la suppression locale peut être annulée.';

  @override
  String get sbDeleteBoth => 'Supprimer les deux';

  @override
  String sbCheckedOutIn(String name) {
    return 'Extraite dans $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return 'Fusionner «$source» dans «$target»';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Rebaser «$source» sur «$target»';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Avance rapide de «$target» jusqu\'à «$source»';
  }

  @override
  String bdMoveHere(String source, String target) {
    return 'Déplacer «$source» sur «$target»';
  }

  @override
  String bdResetSoft(String source, String target) {
    return 'Réinitialiser «$source» sur «$target» (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return 'Réinitialiser «$source» sur «$target» (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return 'Réinitialiser «$source» sur «$target» (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Cherry-pick de «$target» sur «$source»';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Bascule sur «$target» et y fusionne «$source».';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Bascule sur «$source» et rejoue ses commits sur «$target».';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Avance «$target» jusqu\'à «$source». Aucun nouveau commit n\'est créé.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Fait pointer «$source» sur «$target» sans basculer dessus. Les commits que seule «$source» contenait peuvent devenir inaccessibles ; l\'annulation la remet en place.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Déplace «$source» sur «$target». Les modifications des commits laissés de côté restent indexées.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Déplace «$source» sur «$target». Les modifications des commits laissés de côté restent dans l\'arbre de travail, non indexées.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Déplace «$source» sur «$target» et abandonne les commits laissés de côté. Le travail non commité est d\'abord remisé.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Bascule sur «$source» et applique le commit «$target» par-dessus.';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Cliquer pour afficher son sommet · double-cliquer pour basculer sur $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Cliquer pour afficher son sommet · double-cliquer pour extraire $name';
  }

  @override
  String get sbHasLocalBranch => 'A une branche locale';

  @override
  String sbSwitchTo(String branch) {
    return 'Basculer sur $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return 'Extraire $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return 'Fusionner $name dans la branche actuelle';
  }

  @override
  String sbResetToThis(String branch) {
    return 'Réinitialiser $branch ici';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'La branche sera supprimée sur $remote. Toute branche locale du même nom est conservée. Cette action est irréversible.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return 'Supprimer $name…';
  }

  @override
  String sbFetchRemote(String remote) {
    return 'Récupérer $remote';
  }

  @override
  String get sbPrune => 'Élaguer';

  @override
  String get sbCopyUrl => 'Copier l\'URL';

  @override
  String get sbEditRemoteTitle => 'Modifier le dépôt distant';

  @override
  String get sbEditRemoteItem => 'Modifier le dépôt distant…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'Supprimer le dépôt distant $remote ?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Ses branches de suivi sont supprimées avec lui. L\'annulation restaure le dépôt distant ; récupérez-le pour retrouver les branches.';

  @override
  String get sbRemove => 'Supprimer';

  @override
  String get sbRemoveRemoteItem => 'Supprimer le dépôt distant…';

  @override
  String get sbPushTag => 'Pousser le tag';

  @override
  String get sbDeleteRemoteTag => 'Supprimer le tag sur le distant…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return 'Supprimer le tag $tag sur $remote ?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'Le tag est supprimé du dépôt distant. Le tag local est conservé, et cette action est irréversible.';

  @override
  String get sbCopyName => 'Copier le nom';

  @override
  String sbCopyNamed(String name) {
    return 'Copier «$name»';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'Supprimer le tag $tag ?';
  }

  @override
  String get sbDeleteTagBody =>
      'Le tag sera supprimé localement. Cette action peut être annulée.';

  @override
  String get sbDeleteTag => 'Supprimer le tag';

  @override
  String get sbRenameTagTitle => 'Renommer le tag';

  @override
  String get sbCheckoutDetached => 'Extraire (HEAD détaché)';

  @override
  String get sbCreateBranchFromTag => 'Créer une branche depuis le tag…';

  @override
  String sbDropStashTitle(String ref) {
    return 'Supprimer $ref ?';
  }

  @override
  String get sbDropStashBody =>
      'Le remisage sera supprimé. Une notification Annuler permet de le restaurer.';

  @override
  String get sbDrop => 'Supprimer';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'Le sous-module situé à $path sera désinitialisé et retiré de .gitmodules. Cette action est irréversible.';
  }

  @override
  String get discard => 'Rejeter';

  @override
  String get create => 'Créer';

  @override
  String get edit => 'Modifier';

  @override
  String get rename => 'Renommer';

  @override
  String get commonUnsavedChanges => 'Modifications non enregistrées';

  @override
  String get commonFileChangedOnDisk => 'Fichier modifié sur le disque';

  @override
  String get commonOverwrite => 'Écraser';

  @override
  String get diffDiscardEditsTitle => 'Rejeter les modifications ?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'Ce que vous avez saisi ici n\'a pas été écrit dans $path.';
  }

  @override
  String get diffSelectAll => 'Tout sélectionner';

  @override
  String diffDiscardFileTitle(String path) {
    return 'Rejeter $path ?';
  }

  @override
  String get diffDiscardFileBody =>
      'Ceci supprime le fichier non suivi. Vous pouvez annuler cette action.';

  @override
  String get filesEditor => 'Éditeur';

  @override
  String filesClosePath(String path) {
    return 'Fermer $path';
  }

  @override
  String get filesName => 'Nom';

  @override
  String get filesRenameTitle => 'Renommer';

  @override
  String get filesNewName => 'Nouveau nom';

  @override
  String filesDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return 'Rejeter les modifications de $name ?';
  }

  @override
  String get filesRefresh => 'Actualiser';

  @override
  String get filesCollapse => 'Réduire';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer aussi $count fichiers non suivis',
      one: 'Supprimer aussi $count fichier non suivi',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'Rejeter le bloc ?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rejeter $count lignes ?',
      one: 'Rejeter $count ligne ?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Ceci retire les modifications sélectionnées de l\'arbre de travail. Vous pouvez annuler cette action.';

  @override
  String get bbOpenRepoFirst => 'Ouvrez d\'abord un dépôt';

  @override
  String get bbOperationRunning => 'Une opération est déjà en cours';

  @override
  String get bbNoRemote => 'Aucun dépôt distant configuré';

  @override
  String bbUndoLabelled(String label) {
    return 'Annuler : $label (⌘Z)';
  }

  @override
  String get bbUndo => 'Annuler (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return 'Rétablir : $label (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Rétablir (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Récupérer origin';

  @override
  String get bbFetchAllRemotes => 'Récupérer tous les dépôts distants';

  @override
  String get bbPullAllRemotes => 'Tirer (tous les dépôts distants)';

  @override
  String get bbPullFfOnly => 'Tirer (avance rapide uniquement)';

  @override
  String get bbPullMerge => 'Tirer (fusion)';

  @override
  String get bbForcePushTitle => 'Pousser en force ?';

  @override
  String get bbForcePushBody =>
      'Ceci écrase la branche distante avec votre historique local (avec --force-with-lease, qui refuse toujours si la branche distante a bougé de façon inattendue).';

  @override
  String get bbForcePush => 'Pousser en force';

  @override
  String get bbBranch => 'Branche';

  @override
  String get bbMerge => 'Fusionner';

  @override
  String get bbStash => 'Remiser';

  @override
  String get sbarNoProfile => 'Aucun profil';

  @override
  String get sbarNoRepository => 'Aucun dépôt';

  @override
  String get sbarDark => 'Sombre';

  @override
  String get sbarLight => 'Clair';

  @override
  String sbarCancelBusy(String label) {
    return 'Annuler : $label';
  }

  @override
  String get tbComingLater => 'Disponible dans une version ultérieure';

  @override
  String get tbTerminal => 'Terminal';

  @override
  String get tbGlobalSearch => 'Recherche globale';

  @override
  String get tbCommandPalette => 'Palette de commandes';

  @override
  String get railExpand => 'Développer';

  @override
  String gaCheckoutBranch(String name) {
    return 'Extraire : $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'Aller à : $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'à l\'instant';

  @override
  String rmcMinutesAgo(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String rmcHoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String rmcDaysAgo(int days) {
    return 'il y a $days j';
  }

  @override
  String get rmcNotFetched => 'Ce dépôt n\'a encore jamais été récupéré.';

  @override
  String rmcLastFetched(String age) {
    return 'Dernière récupération $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return 'Fusionner depuis $remote ?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source est une branche de suivi distante. Elle n\'est à jour qu\'à la dernière récupération depuis $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Fusionner tel quel';

  @override
  String get rmcFetchAndMerge => 'Récupérer et fusionner';

  @override
  String get ropCreateBranchTitle => 'Créer une branche';

  @override
  String get ropCurrentBranch => 'branche actuelle';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'Fusionner dans $branch';
  }

  @override
  String get ropCreateTagTitle => 'Créer un tag';

  @override
  String get ropTagName => 'Nom du tag';

  @override
  String get ropType => 'Type';

  @override
  String get ropTagMessage => 'Message du tag';

  @override
  String get ropTagLightweight => 'léger';

  @override
  String get ropTagAnnotated => 'annoté';

  @override
  String get ropTagSign => 'Signer le tag';

  @override
  String get ropTagSigningKey => 'Clé de signature';

  @override
  String get ropTagDefaultKey => 'Clé par défaut';

  @override
  String get ropPushTitle => 'Pousser';

  @override
  String get ropPushRemote => 'Dépôt distant';

  @override
  String get ropPushTags => 'Pousser aussi tous les tags';

  @override
  String get ropPushNotes => 'Pousser aussi les notes';

  @override
  String get ropPushForce => 'Forcer (with lease)';

  @override
  String get ropPushNoRemotes =>
      'Ce dépôt n\'a aucun dépôt distant. Ajoutez-en un avant de pousser.';

  @override
  String get ropStashChangesTitle => 'Remiser les modifications';

  @override
  String get ropBranchName => 'Nom de la branche';

  @override
  String get ropStartFrom => 'Partir de';

  @override
  String get ropCheckoutAfterCreating => 'Extraire après la création';

  @override
  String get ropNoOtherBranches => 'Aucune autre branche à fusionner.';

  @override
  String get ropBranchToMerge => 'Branche à fusionner';

  @override
  String get ropMerge => 'Fusionner';

  @override
  String get ropSquash => 'Squash (indexer, sans commiter)';

  @override
  String get ropNoCommit => 'Indexer la fusion, sans commiter';

  @override
  String get ropFavorLabel => 'Si les deux côtés ont modifié les mêmes lignes';

  @override
  String get ropFavorAsk => 'Demander';

  @override
  String get ropFavorOurs => 'Les nôtres';

  @override
  String get ropFavorTheirs => 'Les leurs';

  @override
  String get ropMessageOptional => 'Message (facultatif)';

  @override
  String get ropOnlyStaged => 'Modifications indexées uniquement';

  @override
  String get ropStash => 'Remiser';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Inverser la fusion $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-pick de la fusion $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Une fusion a réuni deux lignes d\'historique : git doit savoir laquelle conserver. Les modifications venues de l\'autre parent sont annulées.';

  @override
  String get ropMainlineCherryPickBody =>
      'Une fusion n\'a pas d\'ensemble unique de modifications à rejouer : git a besoin d\'un parent de référence. Les modifications venues de l\'autre parent sont appliquées.';

  @override
  String ropMainlineParent(int n) {
    return 'Parent $n';
  }

  @override
  String get ropMainlineParentFirst => 'la branche dans laquelle on a fusionné';

  @override
  String get ropMainlineParentOther => 'la branche fusionnée';

  @override
  String get shellPrevOpUnfinished =>
      'Une opération précédente n\'est peut-être pas terminée';

  @override
  String get wtpChanges => 'MODIFICATIONS';

  @override
  String get wtpDiscardAll => 'Rejeter toutes les modifications';

  @override
  String get repoRefresh => 'Actualiser';

  @override
  String get repoRefreshTooltip => 'Actualiser (⌘R)';

  @override
  String get wtpUnstaged => 'NON INDEXÉES';

  @override
  String get wtpStageAll => 'Tout indexer';

  @override
  String get wtpStaged => 'INDEXÉES';

  @override
  String get wtpUnstageAll => 'Tout désindexer';

  @override
  String wtpAbortTitle(String name) {
    return 'Abandonner l\'opération $name ?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'La résolution indexée est rejetée et le dépôt revient à l\'état d\'avant le début de l\'opération ($name).';
  }

  @override
  String get wtpAbort => 'Abandonner';

  @override
  String wtpOpPausedBody(String name) {
    return 'Opération $name en pause. Vérifiez les fichiers indexés, puis continuez.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Une fusion est en cours. Vérifiez les fichiers indexés, puis commitez-la.';

  @override
  String get wtpBreakPausedBody =>
      'Le rebase est en pause sur un point d\'arrêt (break). Examinez l\'état, commitez ou amendez si vous le souhaitez, puis continuez.';

  @override
  String get wtpRewordRejectedBody =>
      'Le rebase est en pause : le nouveau message d\'un commit a été refusé, généralement par un hook de commit. Amendez le message vous-même, ou continuez pour garder l\'ancien.';

  @override
  String get wtpSplitPausedBody =>
      'Le rebase est en pause sur un commit à modifier. Pour le scinder, ses modifications sont revenues dans l\'arbre de travail, non indexées : indexez-les et commitez-les en autant de parties que vous le souhaitez, puis continuez.';

  @override
  String wtpExecFailedBody(String command) {
    return 'L\'étape exec `$command` a échoué. Corrigez le problème et commitez la correction, puis continuez — la commande n\'est pas réexécutée.';
  }

  @override
  String get wtpShowOutput => 'Afficher la sortie';

  @override
  String get wtpHideOutput => 'Masquer la sortie';

  @override
  String wtpContinueOp(String name) {
    return 'Continuer : $name';
  }

  @override
  String get wtpTreeClean => 'Arbre de travail propre';

  @override
  String get wtpNothingToCommit => 'Rien à commiter';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Historique du fichier';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'Restaurer cette version';

  @override
  String get rfvRestoreParentVersion =>
      'Restaurer la version précédant ce commit';

  @override
  String get wtpDiscardChanges => 'Rejeter les modifications';

  @override
  String get wtpFinishOpFirst => 'Terminez d\'abord l\'opération';

  @override
  String get wtpFinishOpBody =>
      'Continuez-la ou abandonnez-la ci-dessus ; commiter ici laisserait le reste de la séquence en plan.';

  @override
  String get wtpMessageEmpty => 'Le message de commit est vide';

  @override
  String get wtpNothingStaged => 'Rien d\'indexé à commiter';

  @override
  String get wtpCommitted => 'Commit créé';

  @override
  String get wtpCommitFailed => 'Échec du commit';

  @override
  String get wtpSummary => 'Résumé';

  @override
  String get wtpDescription => 'Description';

  @override
  String get wtpCoauthorsHint => 'Co-auteurs : Nom <e-mail>, Nom2 <e-mail2>';

  @override
  String get wtpAmend => 'Amender';

  @override
  String get wtpSign => 'Signer';

  @override
  String get wtpTrailers => 'Trailers';

  @override
  String get wtpSignoff => 'Sign-off';

  @override
  String get wtpSignoffTip =>
      'Ajouter un trailer Signed-off-by pour l\'identité qui commite';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Options de rédaction';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Limite du sujet : $limit';
  }

  @override
  String get wtpEditTemplate => 'Modèle de message…';

  @override
  String wtpWrapDescription(int width) {
    return 'Couper la description à $width colonnes';
  }

  @override
  String get wtpRecentMessages => 'Messages récents';

  @override
  String get wtpNoRecent => 'Aucun message récent';

  @override
  String get wtpScopeHint => 'portée';

  @override
  String get wtpTypeNone => 'aucun type';

  @override
  String get wtpBreaking => 'Rupture';

  @override
  String get wtpBreakingTip =>
      'Marque le sujet d\'un ! comme changement non rétrocompatible';

  @override
  String get wtpTemplateUntouched => 'Modifiez d\'abord le modèle';

  @override
  String get wtpTemplateUntouchedBody =>
      'Le message est encore identique au modèle.';

  @override
  String get wtpTemplateTitle => 'Modèle de message';

  @override
  String wtpTemplateBody(String char) {
    return 'Sert de point de départ à chaque nouveau message de commit dans ce dépôt. Les lignes commençant par $char sont des indications et sont exclues du commit. Laissez vide pour utiliser commit.template de git, ou un fichier .gitmessage à la racine du dépôt.';
  }

  @override
  String get wtpTemplateClear => 'Effacer';

  @override
  String get wtpCommit => 'Commiter';

  @override
  String get wtpDiscardAllTitle => 'Rejeter toutes les modifications ?';

  @override
  String get wtpDiscardAllBody =>
      'Ceci ramène chaque fichier suivi à son état commité, en abandonnant les modifications indexées et non indexées. Vous pouvez annuler cette action.';

  @override
  String wtpDiscardFileTitle(String path) {
    return 'Rejeter les modifications de $path ?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Ceci ramène le fichier à son état commité, en abandonnant les modifications indexées et non indexées. Vous pouvez annuler cette action.';

  @override
  String get wtsWorktrees => 'Worktrees';

  @override
  String get wtsNoWorktrees => 'Aucun worktree';

  @override
  String get wtsPruneMenu => 'Élaguer les worktrees obsolètes…';

  @override
  String wtsLockTitle(String name) {
    return 'Verrouiller $name';
  }

  @override
  String get wtsReasonOptional => 'Raison (facultatif)';

  @override
  String get wtsLock => 'Verrouiller';

  @override
  String get wtsLocked => 'Verrouillé';

  @override
  String get wtsPrunable => 'Élagable';

  @override
  String get wtsOpenInTab => 'Ouvrir dans un onglet';

  @override
  String get wtsRevealInFinder => 'Afficher dans le Finder';

  @override
  String get wtsMoveMenu => 'Déplacer…';

  @override
  String get wtsUnlock => 'Déverrouiller';

  @override
  String get wtsLockMenu => 'Verrouiller…';

  @override
  String get wtsRemoveMenu => 'Supprimer…';

  @override
  String get cdCommit => 'COMMIT';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Auteur';

  @override
  String get cdDate => 'Date';

  @override
  String get cdTagger => 'Auteur du tag';

  @override
  String get cdTagUnreadable => 'Impossible de lire ce tag';

  @override
  String get cdParent => 'Parent';

  @override
  String get cdCoauthored => 'Co-écrit';

  @override
  String get cdChangedFiles => 'FICHIERS MODIFIÉS';

  @override
  String get cdCouldNotRead => 'Impossible de lire les modifications';

  @override
  String get cdNoChanges => 'Aucune modification';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'COMPARAISON';

  @override
  String get cmpSwap => 'Inverser les côtés';

  @override
  String get cmpNoDifferences => 'Aucune différence';

  @override
  String get cmpCouldNotRead => 'Impossible de lire la comparaison';

  @override
  String get asdTitle => 'Ajouter un sous-module';

  @override
  String get asdRepoUrl => 'URL du dépôt';

  @override
  String get asdPath => 'Chemin';

  @override
  String get asdPathHint => 'dossier de ce dépôt';

  @override
  String get asdBranchOptional => 'Branche (facultatif)';

  @override
  String get asdBranchHint => 'suivre une branche';

  @override
  String get rdName => 'Nom';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return 'Réinitialiser $branch sur $target ?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'Ceci déplace la branche locale $branch sur $target, en abandonnant tous les commits absents du dépôt distant. Les modifications non commitées sont remisées (annulable).';
  }

  @override
  String get bsResetAndSwitch => 'Réinitialiser et basculer';

  @override
  String get wvChanges => 'Modifications';

  @override
  String get wvChangesSub => 'Arbre de travail · index · commit';

  @override
  String get rdlgCloneTitle => 'Cloner un dépôt';

  @override
  String get rdlgCreateTitle => 'Créer un dépôt';

  @override
  String get rdlgFolderName => 'Nom du dossier';

  @override
  String get rdlgFolderHint => 'déduit de l\'URL';

  @override
  String get rdlgDestFolder => 'Dossier de destination';

  @override
  String get rdlgCloning => 'Clonage…';

  @override
  String get rdlgClone => 'Cloner';

  @override
  String get rdlgRepoName => 'Nom du dépôt';

  @override
  String get rdlgParentFolder => 'Dossier parent';

  @override
  String get rdlgDefaultBranch => 'Branche par défaut';

  @override
  String get rdlgInitReadme => 'Initialiser avec un README.md';

  @override
  String get rdlgAddGitignore => 'Ajouter un .gitignore vide';

  @override
  String get rdlgCreating => 'Création…';

  @override
  String get rdlgChooseFolder => 'Choisir un dossier…';

  @override
  String get rdlgBrowse => 'Parcourir';

  @override
  String get welTitle => 'Bienvenue dans Mergelio';

  @override
  String get welSubtitle => 'Client Git visuel gratuit. Pour commencer :';

  @override
  String get welCloneSub => 'Depuis une URL (HTTPS/SSH) vers un dossier';

  @override
  String get welCreateSub => 'Nouveau dépôt local avec README/.gitignore';

  @override
  String get welOpenTitle => 'Ouvrir un dépôt';

  @override
  String get welOpenSub => 'Choisir un dossier existant contenant .git';

  @override
  String get welUnpin => 'Désépingler';

  @override
  String get welPin => 'Épingler';

  @override
  String get welRemoveRecent => 'Retirer des récents';

  @override
  String get welNotARepo => 'Ce n\'est pas un dépôt git';

  @override
  String get welGitUnavailable => 'Impossible d\'exécuter Git';

  @override
  String get gvSearchCommits => 'Rechercher des commits…';

  @override
  String get gvAuthorFilter => 'Auteur…';

  @override
  String get gvPrevMatch => 'Précédent (⇧N)';

  @override
  String get gvNextMatch => 'Suivant (N)';

  @override
  String get gvCloseSearch => 'Fermer (Esc)';

  @override
  String get gvColumns => 'Colonnes';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Modifications non commitées · $count fichiers',
      one: 'Modifications non commitées · $count fichier',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => 'Impossible de rebaser sur ce commit';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'Les commits au-dessus de $sha comprennent une fusion, qu\'un rebase aplatirait.';
  }

  @override
  String get gvNothingToRebaseTitle => 'Rien à rebaser';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha fait déjà partie de cette branche et le plan ne change rien.';
  }

  @override
  String gvResetTitle(String sha) {
    return 'Réinitialiser sur $sha ?';
  }

  @override
  String get gvResetBody =>
      'Déplace la branche actuelle sur ce commit et abandonne toutes les modifications non commitées. Cette action ne peut pas être annulée sur le disque.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return 'Réinitialiser sur $sha ?';
  }

  @override
  String get gvResetMixedBody =>
      'Déplace la branche actuelle sur ce commit et conserve les modifications comme changements non indexés dans l\'arbre de travail. Cette action peut être annulée.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Branche';

  @override
  String get cpTypeCommand => 'Saisissez une commande…';

  @override
  String get termClose => 'Fermer le terminal (⌘`)';

  @override
  String get fiHistory => 'Historique';

  @override
  String get fiCouldNotLoad => 'Impossible de charger l\'historique';

  @override
  String get fiCouldNotBlame => 'Impossible d\'exécuter blame sur ce fichier';

  @override
  String get forgePullRequests => 'Pull requests';

  @override
  String get forgeNoPullRequests => 'Aucune pull request ouverte';

  @override
  String get forgeMergeRequests => 'Merge requests';

  @override
  String get forgeNoMergeRequests => 'Aucune merge request ouverte';

  @override
  String get forgeIssues => 'Tickets';

  @override
  String get forgeNoIssues => 'Aucun ticket ouvert';

  @override
  String get forgeRefresh => 'Actualiser';

  @override
  String get forgeCouldNotOpenPr =>
      'Impossible d\'ouvrir la pull request dans votre navigateur';

  @override
  String get forgeCouldNotOpenMr =>
      'Impossible d\'ouvrir la merge request dans votre navigateur';

  @override
  String get forgeCouldNotOpenIssue =>
      'Impossible d\'ouvrir le ticket dans le navigateur';

  @override
  String get forgeOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Extraire localement sous $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return 'Mettre à jour $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return 'Remplacer $branch ?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch contient $count commits que la demande n\'a plus — elle a été poussée en force ou rebasée, ou les commits ont été créés ici. Remplacer déplace $branch sur la tête de la demande. L\'annulation la remet en place.',
      one:
          '$branch contient 1 commit que la demande n\'a plus — elle a été poussée en force ou rebasée, ou le commit a été créé ici. Remplacer déplace $branch sur la tête de la demande. L\'annulation la remet en place.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Remplacer';

  @override
  String get forgeCreatePr => 'Créer une pull request…';

  @override
  String get forgeCreateMr => 'Créer une merge request…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'Impossible d\'ouvrir la page de nouvelle pull request dans votre navigateur';

  @override
  String get forgeCouldNotOpenNewMr =>
      'Impossible d\'ouvrir la page de nouvelle merge request dans votre navigateur';

  @override
  String forgePushBeforePr(String branch) {
    return 'Poussez d\'abord $branch vers origin, puis créez la pull request.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Poussez d\'abord $branch vers origin, puis créez la merge request.';
  }

  @override
  String get forgeConnectHint =>
      'Sans jeton : pas d\'actualisation automatique, 60 requêtes par heure. Connectez-vous dans Préférences → Identifiants.';

  @override
  String get forgeConnectHintGitlab =>
      'Sans jeton : pas d\'actualisation automatique, et une limite de débit partagée plus basse. Connectez-vous dans Préférences → Identifiants.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Sans jeton : pas d\'actualisation automatique, et seulement ce que ce serveur autorise aux appels anonymes. Connectez-vous dans Préférences → Identifiants.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge a refusé le jeton enregistré. Reconnectez-vous dans les Préférences.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return 'Limite de requêtes $forge atteinte. Elle sera réinitialisée à $time.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return 'Limite de requêtes $forge atteinte. Réessayez dans un instant.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'Ce dépôt n\'est pas visible avec le jeton $forge actuel.';
  }

  @override
  String forgeErrOffline(String forge) {
    return 'Impossible de joindre $forge.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge a répondu par une erreur ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge a envoyé une réponse que cette version ne sait pas lire.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return 'Compte $forge';
  }

  @override
  String get forgeAccountConnected => 'Connecté';

  @override
  String get forgeAccountNotConnected => 'Non connecté';

  @override
  String get forgeTokenLabel => 'Jeton d\'accès personnel';

  @override
  String get forgeConnect => 'Se connecter';

  @override
  String get forgeDisconnect => 'Se déconnecter';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge a refusé ce jeton.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Connecté à $forge.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge a accepté le jeton, mais rien sur ce système ne l\'a conservé. Configurez un credential helper git et réessayez.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return 'Jeton $forge supprimé.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'Impossible de supprimer le jeton $forge. Il est peut-être encore stocké par le credential helper de git.';
  }

  @override
  String get forgeRateBenefit =>
      'Sans jeton, GitHub autorise 60 requêtes par heure ; avec un jeton, 5 000. Ouvrir un dépôt en coûte environ 23 : une requête par liste, deux pour les vérifications de chaque pull request, et une pour le dépôt lui-même.';

  @override
  String get forgeRateBenefitGitlab =>
      'Sans jeton, les requêtes vers GitLab partagent une faible limite de débit avec tous les autres appels anonymes. Se connecter relève la limite à celle de votre propre compte.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return '$remaining requêtes restantes sur $limit pour cette heure.';
  }

  @override
  String get forgeRefreshInterval =>
      'Intervalle d\'actualisation des pull et merge requests';

  @override
  String get forgeAccountsHeading => 'Comptes de forge';

  @override
  String get forgeAddAccount => 'Ajouter un compte…';

  @override
  String get forgeNoAccounts =>
      'Aucun compte pour l\'instant. Un jeton relève la limite de requêtes de la forge et active l\'actualisation automatique. Un serveur GitHub Enterprise ou GitLab auto-hébergé doit être ajouté ici pour que ses dépôts soient reconnus.';

  @override
  String get forgeAddAccountTitle => 'Ajouter un compte de forge';

  @override
  String forgeTokenForTitle(String server) {
    return 'Jeton pour $server';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'GitLab autogéré';

  @override
  String get forgeServerUrlLabel => 'URL du serveur';

  @override
  String get forgeUrlInvalid =>
      'Saisissez l\'adresse du serveur, par exemple https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'Seul https est pris en charge : en http, le jeton circulerait en clair.';

  @override
  String get forgeUrlHasPath =>
      'Un serveur sous un sous-chemin n\'est pas encore pris en charge. Saisissez uniquement l\'hôte, et le port s\'il en a un.';

  @override
  String get forgeUrlIsCloud =>
      'Il s\'agit du service public. Choisissez-le plutôt ci-dessus.';

  @override
  String get forgeConnectAccount => 'Se connecter…';

  @override
  String get forgeReplaceToken => 'Remplacer le jeton…';

  @override
  String get forgeRemoveServer => 'Supprimer';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'Impossible de supprimer le jeton enregistré pour $server : rien n\'a été modifié. Réessayez, ou supprimez d\'abord $server.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return 'Supprimer $server quand même ?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio n\'a pas pu supprimer son jeton pour $server de votre credential helper git. Si vous supprimez le serveur maintenant, le jeton peut y rester, et vous devrez le supprimer avec l\'outil propre au helper.';
  }

  @override
  String get forgeRemoveAnyway => 'Supprimer quand même';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server supprimé. Son jeton est peut-être encore dans votre credential helper.';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server supprimé.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · ligne $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · lignes $range';
  }

  @override
  String get lhLineHistory => 'Historique des lignes';

  @override
  String get lhCouldNotLoad => 'Impossible de charger l\'historique des lignes';

  @override
  String get lhNoChanges => 'Aucun commit n\'a modifié ces lignes';

  @override
  String get ftvFlatList => 'Afficher en liste à plat';

  @override
  String get ftvGroupByFolder => 'Grouper par dossier';

  @override
  String get confirmAction => 'Confirmer';

  @override
  String get pfScCommandPalette => 'Palette de commandes';

  @override
  String get pfScSearchCommits => 'Rechercher des commits';

  @override
  String get pfScNextPrevMatch => 'Résultat de recherche suivant / précédent';

  @override
  String get pfScPrevNextConflict =>
      'Conflit précédent / suivant (outil de fusion)';

  @override
  String get pfScCommit => 'Commiter (dans l\'éditeur de message)';

  @override
  String get pfScCreateBranch => 'Créer une branche';

  @override
  String get pfScRefresh => 'Actualiser le dépôt';

  @override
  String get pfScCollapsePanel => 'Réduire le panneau de gauche';

  @override
  String get pfScToggleTerminal => 'Afficher/masquer le terminal';

  @override
  String get pfScZoom => 'Zoom avant / arrière';

  @override
  String get pfScResetZoom => 'Réinitialiser le zoom';

  @override
  String get pfScUndo => 'Annuler la dernière action';

  @override
  String get pfScRedo => 'Rétablir';

  @override
  String get pfScPreferences => 'Préférences';

  @override
  String get pfScCloseDialog => 'Fermer la boîte de dialogue / annuler';

  @override
  String get pfGenerateSshKey => 'Générer une clé SSH';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Exécutez ssh-keygen -p -f ~/.ssh/$name pour en ajouter une.';
  }

  @override
  String get pfGenerateFailed => 'Échec de la génération';

  @override
  String get pfAuthentication => 'Authentification';

  @override
  String get pfAuthBody =>
      'Les dépôts distants HTTPS utilisent le credential helper git de votre système ; les dépôts distants SSH utilisent votre agent et vos clés SSH. Mergelio ne stocke ni ne lit jamais vos mots de passe ou clés privées — seules les clés publiques sont listées ici.';

  @override
  String get pfSshKeys => 'CLÉS SSH';

  @override
  String get pfGenerateKeyMenu => 'Générer une clé…';

  @override
  String get pfNoSshKeys => 'Aucune clé SSH trouvée dans ~/.ssh';

  @override
  String get pfCopyPublicKey => 'Copier la clé publique';

  @override
  String get pfPublicKeyCopied => 'Clé publique copiée';

  @override
  String get pfThemeJsonCopied => 'JSON du thème copié';

  @override
  String get pfImportTheme => 'Importer un thème';

  @override
  String get pfPasteThemeJson => 'Collez le JSON du thème';

  @override
  String get pfInvalidThemeJson => 'JSON de thème non valide';

  @override
  String pfThemeApplied(String name) {
    return '« $name » appliqué';
  }

  @override
  String get pfSaveTheme => 'Enregistrer le thème';

  @override
  String get pfThemeName => 'Nom du thème';

  @override
  String pfThemeSaved(String name) {
    return '« $name » enregistré';
  }

  @override
  String get pfCustomColour => 'Couleur personnalisée';

  @override
  String get pfHexHint => 'Hex (ex. #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'Impossible d\'ouvrir le dossier des journaux : $error';
  }

  @override
  String get lgDiagnosticLogs => 'Journaux de diagnostic';

  @override
  String get lgNotActive =>
      'La journalisation dans un fichier n\'est pas active';

  @override
  String get lgReveal => 'Afficher';

  @override
  String get pdEmpty =>
      'Aucun profil pour l\'instant. Ajoutez-en un pour définir votre identité de commit.';

  @override
  String get pdUse => 'Utiliser';

  @override
  String pdDeleteTitle(String label) {
    return 'Supprimer le profil $label ?';
  }

  @override
  String get pdDeleteBody =>
      'Le profil est supprimé. Les clés qu\'il référence dans le trousseau ne sont pas touchées.';

  @override
  String get pdAddProfile => 'Ajouter un profil';

  @override
  String get pfmNew => 'Nouveau profil';

  @override
  String get pfmEdit => 'Modifier le profil';

  @override
  String get pfmProfileName => 'Nom du profil';

  @override
  String get pfmProfileNameHint => 'Travail, Personnel, …';

  @override
  String get pfmDeveloperName => 'Nom du développeur';

  @override
  String get pfmDeveloperNameHint => 'Votre nom dans les commits';

  @override
  String get pfmEmail => 'E-mail';

  @override
  String get fpTitle => 'Créez votre premier profil';

  @override
  String get fpBody =>
      'Chaque groupe et chaque dépôt appartient à un profil. Changer de profil par la suite n\'affiche que le travail de ce profil.';

  @override
  String get fpCreateProfile => 'Créer un profil';

  @override
  String get mtCurrent => 'Actuel';

  @override
  String mtCurrentNamed(String into) {
    return 'Actuel — $into';
  }

  @override
  String get mtIncoming => 'Entrant';

  @override
  String mtIncomingNamed(String branch) {
    return 'Entrant — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ à vérifier';

  @override
  String get mtResolved => '✓ résolu';

  @override
  String get mtBothAccepted => 'Les deux acceptés ⚠ à vérifier';

  @override
  String get mtAcceptBoth => 'Accepter les deux';

  @override
  String get mtResult => 'RÉSULTAT';

  @override
  String get mtUseEdit => 'Utiliser la modification';

  @override
  String get mtAccept => 'Accepter';

  @override
  String get mtKeepMine => 'Garder la mienne';

  @override
  String get mtKeepTheirs => 'Garder la leur';

  @override
  String get mtDeleteFile => 'Supprimer le fichier';

  @override
  String get mtBinaryConflict =>
      'Fichier binaire — git ne peut pas fusionner son contenu. Gardez une version.';

  @override
  String get mtSubmoduleConflict =>
      'Sous-module — les branches le font pointer sur des commits différents. Gardez-en un.';

  @override
  String get mtDeletedByUs =>
      'Supprimé sur cette branche, modifié par la branche entrante.';

  @override
  String get mtDeletedByThem =>
      'Modifié sur cette branche, supprimé par la branche entrante.';

  @override
  String get mtAddedByUs => 'Ajouté uniquement sur cette branche.';

  @override
  String get mtAddedByThem => 'Ajouté uniquement par la branche entrante.';

  @override
  String get mtBothDeleted => 'Supprimé sur les deux branches.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conflits',
      one: '$count conflit',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Conflit $current sur $total';
  }

  @override
  String get mtPrevConflict => 'Conflit précédent (⌥↑)';

  @override
  String get mtNextConflict => 'Conflit suivant (⌥↓)';

  @override
  String get rbPick => 'garder ce commit tel quel';

  @override
  String get rbReword => 'garder ce commit, modifier son message';

  @override
  String get rbSquash =>
      'fusionner dans le commit au-dessus, garder les deux messages';

  @override
  String get rbFixup =>
      'fusionner dans le commit au-dessus, abandonner son message';

  @override
  String get rbDrop => 'supprimer entièrement ce commit';

  @override
  String get rbExec =>
      'exécuter ici une commande shell ; si elle échoue, le rebase se met en pause';

  @override
  String get rbBreak =>
      'faire une pause ici pour examiner ou amender, puis continuer';

  @override
  String get rbEdit =>
      's\'arrêter sur ce commit pour pouvoir le scinder en plusieurs';

  @override
  String get rbPresetAsIs => 'Déplacer les commits tels quels';

  @override
  String get rbPresetSquashAll => 'Squasher en un seul commit';

  @override
  String get rbPresetSquashKeepFirst => 'Squasher, garder le premier message';

  @override
  String rbSummaryAsIs(int count) {
    return 'Rejouer les $count commits sur la nouvelle base. L\'historique garde sa forme.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Combiner les $count en un seul commit ; tous les messages sont conservés, les uns après les autres.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Combiner les $count en un seul commit ; seul le premier message est conservé.';
  }

  @override
  String get rbTitle => 'Rebase interactif';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '$count commit',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits sur $onto',
      one: '$count commit sur $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'Lancer le rebase';

  @override
  String get rbNeedsTwo => 'Il faut au moins 2 commits.';

  @override
  String get rbCustomize => 'Personnaliser par commit';

  @override
  String get rbCustomizeHint =>
      'Choisissez une action pour chaque commit, ou faites-les glisser pour les réordonner.';

  @override
  String get rbAutosquash => 'Intégrer les commits fixup dans leurs cibles';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits fixup!/squash! trouvés — chacun se place sous le commit qu\'il désigne.',
      one:
          '$count commit fixup!/squash! trouvé — il se place sous le commit qu\'il désigne.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ dans $target';
  }

  @override
  String get rbUpdateRefs => 'Déplacer aussi les branches empilées';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches pointent sur ces commits et les suivront.';
  }

  @override
  String get rbAddExec => 'Ajouter une étape exec';

  @override
  String get rbAddBreak => 'Ajouter un break';

  @override
  String get rbExecFieldHint => 'Commande shell, ex. flutter test';

  @override
  String get rbRemoveStep => 'Supprimer l\'étape';

  @override
  String get rbExecConfirmTitle => 'Exécuter ces commandes ?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ces $count commandes s\'exécutent dans le dépôt entre les commits, exactement telles qu\'elles sont écrites. Si l\'une échoue, le rebase se met en pause à cet endroit.',
      one:
          '$count commande s\'exécute dans le dépôt entre les commits, exactement telle qu\'elle est écrite. Si elle échoue, le rebase se met en pause à cet endroit.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Lancer le rebase';

  @override
  String get dlgEditCommitMessage => 'Modifier le message du commit';

  @override
  String dlgUnsavedOne(String path) {
    return '$path contient des modifications qui ne sont pas sur le disque.';
  }

  @override
  String get dlgUnsavedMany =>
      'Ces fichiers contiennent des modifications qui ne sont pas sur le disque :';

  @override
  String fteConflictBody(String name) {
    return 'Un autre programme a écrit $name pendant qu\'il était ouvert ici. Enregistrer remplace ces modifications par ce texte.';
  }

  @override
  String get fteCouldNotOpen => 'Impossible d\'ouvrir ce fichier';

  @override
  String get fteNoResults => 'Aucun résultat';

  @override
  String get fteFind => 'Rechercher';

  @override
  String get fteReplaceWith => 'Remplacer par';

  @override
  String get fteMatchCase => 'Respecter la casse';

  @override
  String get ftePreviousMatch => 'Résultat précédent';

  @override
  String get fteNextMatch => 'Résultat suivant';

  @override
  String get fteReplaceThis => 'Remplacer ce résultat';

  @override
  String get fteReplaceAll => 'Tout remplacer';

  @override
  String get diffEditingWorkingTree =>
      'Modification de l\'arbre de travail — les modifications enregistrées restent non indexées';

  @override
  String get diffStageSelectedLines => 'Indexer les lignes sélectionnées';

  @override
  String get diffUnstageSelectedLines => 'Désindexer les lignes sélectionnées';

  @override
  String get diffDiscardSelectedLines => 'Rejeter les lignes sélectionnées';

  @override
  String diffUnsavedBody(String path) {
    return 'Ce que vous avez saisi dans $path n\'a pas été écrit dans l\'arbre de travail.';
  }

  @override
  String get diffUncommittedWorkingTree =>
      'Modifications non commitées · arbre de travail';

  @override
  String get diffStageFile => 'Indexer le fichier';

  @override
  String get diffUnstageFile => 'Désindexer le fichier';

  @override
  String get diffShowWholeFile => 'Afficher le fichier entier';

  @override
  String get diffOptions => 'Options du diff';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes',
      one: '$count ligne',
    );
    return 'Contexte : $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Afficher les espaces';

  @override
  String get diffWhitespaceIgnoreChange =>
      'Ignorer les modifications d\'espaces';

  @override
  String get diffWhitespaceIgnoreAll => 'Ignorer tous les espaces';

  @override
  String get diffWhitespaceNotice =>
      'Les espaces sont masqués : les blocs et lignes ne peuvent donc pas être indexés ni rejetés ici. Affichez les espaces pour les utiliser.';

  @override
  String get diffWhitespaceOnly => 'Seuls des espaces ont changé';

  @override
  String get diffMoreActions => 'Plus d\'actions';

  @override
  String get diffViewInline => 'Unifié';

  @override
  String get diffViewSplit => 'Côte à côte';

  @override
  String get diffCouldNotLoad => 'Impossible de charger le diff';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Stocké avec Git LFS';

  @override
  String get lfsCardModified => 'Objet LFS';

  @override
  String get lfsCardAdded => 'Objet LFS ajouté';

  @override
  String get lfsCardDeleted => 'Objet LFS supprimé';

  @override
  String get lfsCardMovedIn => 'Déplacé dans LFS';

  @override
  String get lfsCardMovedOut => 'Sorti de LFS';

  @override
  String get lfsDownloaded => 'Téléchargé';

  @override
  String get lfsNotDownloaded => 'Non téléchargé';

  @override
  String get lfsToolMissing =>
      'git-lfs n\'est pas installé — les fichiers apparaissent comme des pointeurs';

  @override
  String get lfsMismatch => 'Suivi par LFS mais stocké comme blob ordinaire';

  @override
  String get lfsShowTextDiff => 'Afficher le diff texte';

  @override
  String get lfsBannerText =>
      'Ce dépôt stocke des fichiers avec Git LFS, mais git-lfs n\'est pas installé. Les fichiers apparaissent comme des pointeurs tant que vous ne l\'avez pas installé.';

  @override
  String get lfsBannerDismiss => 'Ignorer';

  @override
  String get lfsInstallHomebrew =>
      'Installez-le avec `brew install git-lfs`, puis exécutez `git lfs install`.';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows l\'inclut — réinstallez-le en sélectionnant Git LFS, puis exécutez `git lfs install`.';

  @override
  String get lfsInstallPackageManager =>
      'Installez git-lfs avec votre gestionnaire de paquets, puis exécutez `git lfs install`.';

  @override
  String get lfsOpPull => 'Tirer les fichiers LFS';

  @override
  String get lfsOpFetchAll => 'Récupérer tous les objets LFS';

  @override
  String get lfsOpPrune => 'Élaguer les objets LFS…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers LFS ne sont pas téléchargés',
      one: '$count fichier LFS n\'est pas téléchargé',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Télécharger';

  @override
  String get lfsNoRemote => 'Aucun dépôt distant depuis lequel télécharger';

  @override
  String get lfsDownloadUnsafePath =>
      'Le nom de ce fichier ne permet pas de le télécharger seul — utilisez Tirer les fichiers LFS.';

  @override
  String get lfsPruneNothing => 'Rien à élaguer';

  @override
  String get lfsPruneUnreadable => 'Impossible de prévisualiser l\'élagage';

  @override
  String get lfsPruneTitle => 'Élaguer les objets LFS';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count objets LFS téléchargés ?',
      one: 'Supprimer $count objet LFS téléchargé ?',
    );
    return '$_temp0 Ils ne sont pas nécessaires aux commits récents et peuvent être téléchargés à nouveau.';
  }

  @override
  String get lfsPruneConfirm => 'Élaguer';

  @override
  String lfsTrackExtension(String pattern) {
    return 'Suivre $pattern avec LFS';
  }

  @override
  String get lfsTrackFile => 'Suivre ce fichier avec LFS';

  @override
  String get lfsUntrack => 'Ne plus suivre avec LFS…';

  @override
  String get lfsUntrackTitle => 'Ne plus suivre avec LFS';

  @override
  String get lfsUntrackBody =>
      'Choisissez le motif à retirer de .gitattributes. Les fichiers déjà stockés dans LFS y restent.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers commités correspondent mais ne sont pas dans LFS',
      one: '$count fichier commité correspond mais n\'est pas dans LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Convertir…';

  @override
  String get lfsConvertTitle => 'Convertir les fichiers en LFS';

  @override
  String get lfsConvertBody =>
      'Ceci indexe ces fichiers comme pointeurs LFS, avec la modification de .gitattributes qui les rend tels, y compris les modifications que vous y avez faites. Rien n\'est commité.';

  @override
  String lfsConvertMore(int count) {
    return 'et $count de plus';
  }

  @override
  String get lfsConvertConfirm => 'Indexer en LFS';

  @override
  String get lfsPushHookTitle => 'Les hooks LFS ne sont pas installés';

  @override
  String get lfsPushHookBody =>
      'Ce dépôt stocke des fichiers avec Git LFS, mais pousser d\'ici n\'enverrait que des pointeurs — les hooks LFS ne sont pas installés.';

  @override
  String get lfsPushInstallAndPush => 'Installer les hooks LFS et pousser';

  @override
  String get lfsPushHookNotRunnable =>
      'Le hook pre-push existe, mais git ne l\'exécutera pas car le fichier n\'est pas exécutable. Rien n\'a été poussé.';

  @override
  String get lfsLockChipYou => 'Vous';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Verrouillé par $owner · $age';
  }

  @override
  String get lfsLockFile => 'Verrouiller le fichier';

  @override
  String get lfsUnlockFile => 'Déverrouiller le fichier';

  @override
  String get lfsForceUnlock => 'Forcer le déverrouillage…';

  @override
  String get lfsForceUnlockTitle => 'Briser le verrou de quelqu\'un d\'autre';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Verrouillé par $owner ($age). Briser le verrou ne l\'empêche pas de pousser ses modifications, et cette personne risque de perdre du travail.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Briser le verrou';

  @override
  String get lfsLocksSection => 'Verrous';

  @override
  String get lfsLocksYours => 'Les vôtres';

  @override
  String get lfsLocksOthers => 'Les autres';

  @override
  String get lfsLocksRefresh => 'Actualiser';

  @override
  String get lfsLocksStale =>
      'Impossible d\'actualiser les verrous — affichage de la dernière liste connue';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count de plus',
      one: 'et $count de plus',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count+ de plus',
      one: 'et $count+ de plus',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Verrouillé par $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Verrouillé par $owner. Briser le verrou ne l\'empêche pas de pousser ses modifications, et cette personne risque de perdre du travail.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Dernière actualisation : $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'Le serveur de ce dépôt ne prend pas en charge le verrouillage de fichiers.';

  @override
  String get lfsPushLockedTitle =>
      'Fichiers verrouillés par quelqu\'un d\'autre';

  @override
  String get lfsPushLockedBody =>
      'Ces fichiers sont verrouillés par quelqu\'un d\'autre. Pousser des modifications sur ces fichiers risque d\'écraser son travail.';

  @override
  String get lfsPushAnyway => 'Pousser quand même';

  @override
  String get lfsPushToolTitle => 'git-lfs n\'est pas installé';

  @override
  String get lfsPushToolBody =>
      'Ce dépôt stocke des fichiers avec Git LFS. Pousser sans git-lfs envoie des pointeurs sans leur contenu.';

  @override
  String get diffCouldNotStage => 'Impossible d\'indexer';

  @override
  String get diffCouldNotUnstage => 'Impossible de désindexer';

  @override
  String get diffCouldNotDiscard => 'Impossible de rejeter';

  @override
  String get diffStageHunk => 'Indexer le bloc';

  @override
  String get diffUnstageHunk => 'Désindexer le bloc';

  @override
  String get diffDiscardHunk => 'Rejeter le bloc';

  @override
  String get diffUnstagedLabel => 'Non indexé';

  @override
  String get diffStagedLabel => 'Indexé';

  @override
  String get fepOpenAFile => 'Ouvrez un fichier pour le modifier';

  @override
  String get fepDeletedOnDisk =>
      'Supprimé sur le disque — enregistrement désactivé';

  @override
  String get pnpNewFileMenu => 'Nouveau fichier…';

  @override
  String get pnpNewFolderMenu => 'Nouveau dossier…';

  @override
  String get pnpRenameMenu => 'Renommer…';

  @override
  String get pnpDeleteMenu => 'Supprimer…';

  @override
  String get pnpStage => 'Indexer';

  @override
  String get pnpUnstage => 'Désindexer';

  @override
  String get pnpDiscardMenu => 'Rejeter les modifications…';

  @override
  String get pnpShowHistory => 'Afficher l\'historique';

  @override
  String get pnpRevealInFinder => 'Afficher dans le Finder';

  @override
  String get pnpShowInExplorer => 'Afficher dans l\'Explorateur';

  @override
  String get pnpOpenContainingFolder => 'Ouvrir le dossier parent';

  @override
  String get pnpNewFile => 'Nouveau fichier';

  @override
  String get pnpNewFolder => 'Nouveau dossier';

  @override
  String get pnpDeleteFolderBody =>
      'Le dossier et tout son contenu sont supprimés du disque, pas seulement de git.';

  @override
  String get pnpDeleteFileBody =>
      'Le fichier est supprimé du disque, pas seulement de git.';

  @override
  String get pnpDiscardUntrackedBody =>
      'Le fichier n\'est pas suivi : le rejeter le supprime.';

  @override
  String get pnpDiscardTrackedBody =>
      'Le fichier revient à son état du dernier commit.';

  @override
  String get pnpCouldNotOpenFileManager =>
      'Impossible d\'ouvrir le gestionnaire de fichiers';

  @override
  String get pnpOperationFailed => 'Échec de l\'opération';

  @override
  String pnpMore(int count) {
    return '…$count de plus';
  }

  @override
  String get pnpProject => 'Projet';

  @override
  String get pnpShowIgnored => 'Afficher les fichiers ignorés';

  @override
  String get pnpHideIgnored => 'Masquer les fichiers ignorés';

  @override
  String get prefsTabUpdates => 'Mises à jour';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version est disponible';
  }

  @override
  String get updateBannerDownloading => 'Téléchargement de la mise à jour…';

  @override
  String get updateBannerReady => 'Mise à jour prête à être installée';

  @override
  String get updateActionDownload => 'Télécharger';

  @override
  String get updateActionInstall => 'Installer et redémarrer';

  @override
  String get updateActionNotes => 'Notes de version';

  @override
  String get updateActionSkip => 'Ignorer cette version';

  @override
  String get updateActionLater => 'Plus tard';

  @override
  String get updateBlockedBusy =>
      'En attente de la fin de l\'opération en cours';

  @override
  String get updateManualNone => 'Mergelio est à jour';

  @override
  String get updateManualFailed => 'Impossible de rechercher des mises à jour';

  @override
  String get updateLinuxHint =>
      'Installez-la via votre gestionnaire de paquets';

  @override
  String get updateConsentTitle => 'Rechercher des mises à jour ?';

  @override
  String get updateConsentBody =>
      'Mergelio peut consulter GitHub une fois par jour pour détecter une nouvelle version. Aucun compte, aucun identifiant, rien sur vos dépôts n\'est envoyé.';

  @override
  String get updateConsentYes => 'Rechercher des mises à jour';

  @override
  String get updateConsentNo => 'Ne pas rechercher';

  @override
  String updatePrefsCurrent(String version) {
    return 'Version actuelle : $version';
  }

  @override
  String get updatePrefsAuto => 'Rechercher automatiquement des mises à jour';

  @override
  String get updatePrefsCheckNow => 'Rechercher maintenant';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Dernière recherche : $when';
  }

  @override
  String get updatePrefsNever => 'jamais';

  @override
  String get askpassTitle => 'Authentification requise';

  @override
  String get askpassFallback => 'Saisissez vos identifiants';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Oui';

  @override
  String get askpassNo => 'Non';

  @override
  String get forgeAgoNow => 'maintenant';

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
    return '$n j';
  }

  @override
  String get bisectAwaitingGood =>
      'Bisection en cours. Marquez un commit que vous savez bon.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count révisions restantes',
      one: '$count révision restante',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'environ $count étapes',
      one: 'environ $count étape',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return 'Test de $sha';
  }

  @override
  String get bisectGood => 'Bon';

  @override
  String get bisectBad => 'Mauvais';

  @override
  String get bisectSkip => 'Ignorer';

  @override
  String get bisectReset => 'Réinitialiser la bisection';

  @override
  String get bisectLog => 'Journal';

  @override
  String get bisectLogFailed => 'Impossible de lire le journal de bisection.';

  @override
  String get bisectLogEmpty => 'Aucun verdict enregistré pour l\'instant.';

  @override
  String get bisectFirstBadTitle => 'Premier mauvais commit';

  @override
  String get bisectJumpToCommit => 'Aller au commit';

  @override
  String get bisectCopySha => 'Copier le SHA';

  @override
  String get bisectCopyFixup => 'Copier fixup!';

  @override
  String get bisectRevertCommit => 'Inverser ce commit';

  @override
  String get bisectRevertNotLoaded =>
      'Ce commit est en dehors de l\'historique chargé. Faites défiler le graphe pour le charger, puis inversez-le depuis sa ligne.';

  @override
  String get bisectPillGood => 'bon';

  @override
  String get bisectPillBad => 'mauvais';

  @override
  String get bisectPillSkip => 'ignoré';

  @override
  String get bisectMenuStart => 'Lancer une bisection à partir d\'ici';

  @override
  String get bisectMenuGood => 'Marquer comme bon';

  @override
  String get bisectMenuBad => 'Marquer comme mauvais';

  @override
  String get bisectMenuSkip => 'Ignorer ce commit';

  @override
  String get bisectQuitTitle => 'Bisection en cours';

  @override
  String get bisectQuitBody =>
      'Quitter, ou fermer ce dépôt, le laisse sur un HEAD détaché. Réinitialiser d\'abord la bisection ?';

  @override
  String get bisectQuitAnyway => 'Continuer quand même';

  @override
  String get bisectNoMarks =>
      'Bisection en cours. Marquez un mauvais commit pour commencer.';

  @override
  String get bisectUnreadable => 'Impossible de lire l\'état de la bisection';

  @override
  String get bisectRun => 'Exécuter une commande…';

  @override
  String get bisectRunTitle => 'Exécuter une commande pour la bisection';

  @override
  String get bisectRunHint => 'Commande pour tester chaque commit';

  @override
  String get bisectRunWillExecute => 'Exécutera :';

  @override
  String get bisectRunTreeWarning =>
      'Une commande qui modifie des fichiers suivis fera échouer l\'exécution.';

  @override
  String get bisectRunStart => 'Exécuter';

  @override
  String bisectRunning(String command) {
    return 'Exécution de $command';
  }

  @override
  String get bisectRunExhausted =>
      'Tous les commits restants ont été ignorés : git ne peut pas affiner davantage.';

  @override
  String get bisectRunUnrunnable =>
      'Impossible d\'exécuter votre commande. Vérifiez qu\'elle existe et qu\'elle est exécutable.';

  @override
  String get bisectRunTreeDirtied =>
      'Votre commande a modifié des fichiers suivis : git n\'a pas pu extraire le commit suivant.';

  @override
  String get bisectRunCancelled =>
      'Exécution annulée. Les marques déjà enregistrées sont conservées.';

  @override
  String get mntTitle => 'Maintenance du dépôt';

  @override
  String get mntPaletteOpen => 'Maintenance du dépôt…';

  @override
  String get bcTitle => 'Nettoyer les branches';

  @override
  String get bcOpen => 'Nettoyer les branches…';

  @override
  String get mntStorage => 'Stockage';

  @override
  String mntStorageTotal(String size) {
    return 'Données Git : $size';
  }

  @override
  String get mntPacks => 'Packs';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packs',
      one: '$count pack',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'Objets isolés';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objets',
      one: '$count objet',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'Objets LFS';

  @override
  String get mntOther => 'Autres données git';

  @override
  String get mntStorageNote =>
      'Les fichiers de l\'arbre de travail ne sont pas comptés.';

  @override
  String mntReadFailed(String error) {
    return 'Impossible de lire ceci : $error';
  }

  @override
  String get mntBlobs => 'Fichiers les plus volumineux de l\'historique';

  @override
  String get mntBlobsIntro =>
      'Analyse chaque objet de l\'historique du dépôt. Sur un gros dépôt, cela peut prendre plusieurs minutes.';

  @override
  String get mntScan => 'Analyser';

  @override
  String get mntRescan => 'Réanalyser';

  @override
  String get mntScanning => 'Analyse de l\'historique…';

  @override
  String mntScannedAt(String when) {
    return 'Analysé $when';
  }

  @override
  String get mntScanStale =>
      'Obsolète : des branches ou des tags ont bougé depuis cette analyse';

  @override
  String mntScanFailed(String error) {
    return 'Échec de l\'analyse : $error';
  }

  @override
  String get mntNoBlobs => 'Aucun fichier dans l\'historique.';

  @override
  String get mntNoPath => '(aucun chemin)';

  @override
  String get mntNoCommit =>
      'absent de l\'historique de toute branche ou de tout tag';

  @override
  String get mntBranches => 'Branches';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'Fusionnées dans $trunk, inchangées depuis $days jours, ou dont la branche amont a disparu.';
  }

  @override
  String get mntNoBranches => 'Aucune branche fusionnée ou obsolète.';

  @override
  String get mntTagMerged => 'fusionnée';

  @override
  String get mntTagStale => 'obsolète';

  @override
  String get mntTagGone => 'amont disparue';

  @override
  String mntHeldBy(String path) {
    return 'extraite dans $path';
  }

  @override
  String get mntSelectAll => 'Tout sélectionner';

  @override
  String get mntSelectMerged => 'Sélectionner les fusionnées';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count branches',
      one: 'Supprimer $count branche',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Supprimer des branches';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count branches ?',
      one: 'Supprimer $count branche ?',
    );
    return '$_temp0 L\'annulation les remet en place.';
  }

  @override
  String get mntDeleteForce =>
      'Celles-ci ne sont pas fusionnées et seront supprimées de force. Leurs commits ne restent accessibles que par le reflog :';

  @override
  String get mntDeleteConfirm => 'Supprimer';

  @override
  String get mntWorktrees => 'Worktrees';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worktrees pointent vers des dossiers manquants',
      one: '$count worktree pointe vers un dossier manquant',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'Rien à élaguer.';

  @override
  String get mntPrune => 'Élaguer…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le prochain gc ferait expirer $count entrées du reflog.',
      one: 'Le prochain gc ferait expirer $count entrée du reflog.',
      zero: 'Le prochain gc ne ferait expirer aucune entrée du reflog.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Entretien';

  @override
  String get mntHousekeepingHint =>
      'Recompacte les objets et supprime les objets inaccessibles que git considère comme expirés. Mergelio ne l\'exécute jamais de lui-même.';

  @override
  String get mntRunGc => 'Exécuter gc';

  @override
  String get mntRunMaintenance => 'Exécuter maintenance';

  @override
  String get mntGcTitle => 'Exécuter git gc ?';

  @override
  String get mntGcBody =>
      'git gc recompacte le dépôt et supprime les objets inaccessibles plus anciens que ses paramètres d\'expiration. Cela peut prendre du temps et peut être annulé depuis la barre d\'état.';

  @override
  String get mntMaintenanceTitle => 'Exécuter git maintenance ?';

  @override
  String get mntMaintenanceBody =>
      'Exécute les tâches de maintenance activées par la configuration de ce dépôt (gc si aucune n\'est définie). Cela peut prendre du temps et peut être annulé depuis la barre d\'état.';

  @override
  String get mntRun => 'Exécuter';

  @override
  String mntSizeChange(String before, String after) {
    return 'Données Git : $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'extraite dans $path, qui n\'existe plus. Élaguez d\'abord les worktrees.';
  }

  @override
  String get mntShowCommit => 'Afficher ce commit dans le graphe';

  @override
  String get bdSideBySide => 'Côte à côte';

  @override
  String get bdSwipe => 'Balayage';

  @override
  String get bdOnionSkin => 'Pelure d\'oignon';

  @override
  String get bdDifference => 'Différence';

  @override
  String get bdBefore => 'Avant';

  @override
  String get bdAfter => 'Après';

  @override
  String get bdTooLarge => 'Trop volumineux pour l\'aperçu';

  @override
  String get bdUnavailable => 'Aperçu indisponible';

  @override
  String get bdNothingToShow => 'Rien à afficher d\'un côté comme de l\'autre';

  @override
  String bdHexPreview(int count) {
    return '$count premiers octets';
  }

  @override
  String get stTitle => 'REMISAGE';

  @override
  String stBase(String sha) {
    return 'Créé sur $sha';
  }

  @override
  String get stUntrackedFiles => 'FICHIERS NON SUIVIS';

  @override
  String get stNoChanges => 'Ce remisage ne contient aucune modification';

  @override
  String get stCouldNotRead => 'Impossible de lire le remisage';

  @override
  String get stRename => 'Renommer';

  @override
  String get stRenameMenu => 'Renommer…';

  @override
  String stRenameTitle(String ref) {
    return 'Renommer $ref';
  }

  @override
  String get stRenameLabel => 'Message';

  @override
  String get stBranch => 'Branche…';

  @override
  String get stBranchMenu => 'Créer une branche depuis le remisage…';

  @override
  String stBranchTitle(String ref) {
    return 'Créer une branche depuis $ref';
  }

  @override
  String get stBranchLabel => 'Nom de la nouvelle branche';

  @override
  String get stBranchConfirm => 'Créer la branche';

  @override
  String get stApplyFile => 'Appliquer à l\'arbre de travail';

  @override
  String get stApplyHunk => 'Appliquer le bloc';

  @override
  String get ropKeepIndex => 'Garder les modifications indexées en place';

  @override
  String get ropIncludeUntracked => 'Inclure les fichiers non suivis';

  @override
  String get ropStashFiles => 'Fichiers à remiser';

  @override
  String get ropNothingToStash => 'Rien à remiser';

  @override
  String get rvTitle => 'REVUE';

  @override
  String get rvPickTitle => 'Revue de branches';

  @override
  String get rvBase => 'Base';

  @override
  String get rvHead => 'Tête';

  @override
  String get rvSideHint => 'Branche, tag, branche distante ou commit';

  @override
  String get rvWorktreeNote =>
      'Un worktree est lu à son dernier commit ; ses modifications non commitées ne font pas partie de la revue.';

  @override
  String rvNotACommit(String ref) {
    return '« $ref » n\'est pas un commit de ce dépôt';
  }

  @override
  String get rvOpen => 'Ouvrir la revue';

  @override
  String get rvSwap => 'Inverser base et tête';

  @override
  String get rvModeThreeDot => 'Depuis le point de divergence';

  @override
  String get rvModeTwoDot => 'Sommet à sommet';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range : ce que $head a changé depuis sa divergence avec $base, comme le montre une pull request.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range : toutes les différences entre les sommets de $base et de $head, y compris les modifications faites uniquement sur $base.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head a $ahead d\'avance et $behind de retard sur $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '$count fichier',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$viewed sur $total vus';
  }

  @override
  String get rvViewed => 'Vu';

  @override
  String rvCommits(int count) {
    return 'COMMITS ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'Affichage des $count plus récents';
  }

  @override
  String get rvNoCommits => 'La tête n\'a aucun commit absent de la base';

  @override
  String get rvFiles => 'FICHIERS';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base et $head n\'ont aucun historique commun : il n\'y a pas de point de divergence à partir duquel lire. Le mode sommet à sommet montre quand même leurs différences.';
  }

  @override
  String get rvUseTwoDot => 'Afficher sommet à sommet';

  @override
  String get rvNoChanges => 'Aucune modification de fichier';

  @override
  String get rvCouldNotRead => 'Impossible de lire la revue';

  @override
  String get rvCouldNotReadFile => 'Impossible de lire le diff de ce fichier';

  @override
  String get rvCollapseAll => 'Tout réduire';

  @override
  String get rvExpandAll => 'Tout développer';

  @override
  String rvLargeDiff(int count) {
    return 'Diff volumineux ($count lignes). Développez pour l\'afficher.';
  }

  @override
  String get rvBinary =>
      'Fichier binaire ou LFS. Ouvrez-le dans la visionneuse de diff pour comparer.';

  @override
  String get rvNoContentChange => 'Renommé sans modification de contenu';

  @override
  String get rvOpenInDiff => 'Ouvrir dans la visionneuse de diff';

  @override
  String get rvPrDescription => 'DESCRIPTION';

  @override
  String get rvPrNoDescription => 'Aucune description fournie.';

  @override
  String get rvPrChecksTitle => 'VÉRIFICATIONS';

  @override
  String get ciRefresh => 'Actualiser les vérifications';

  @override
  String get ciShowLog => 'Afficher le journal';

  @override
  String get ciLogLive => 'En direct';

  @override
  String get ciLogNoOutput => 'Pas encore de sortie';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge n\'affiche les journaux des jobs qu\'à un compte connecté. Connectez-vous dans Préférences → Identifiants.';
  }

  @override
  String get ciLogAfterFinish =>
      'Le journal apparaîtra ici une fois la tâche terminée.';

  @override
  String get ciLogTruncated => 'Affichage de la fin d’un long journal.';

  @override
  String get ciOpenFullLog => 'Ouvrir le journal complet';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Fusionner dans $into créerait des conflits dans des fichiers : $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'Le pull créerait des conflits dans des fichiers : $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Fusionner dans $target créerait des conflits dans des fichiers : $count (vérifié localement)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Fusionne sans conflit dans $target (vérifié localement)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'et $count de plus';
  }

  @override
  String get ciBadgeFailed => 'La CI a échoué';

  @override
  String get ciBadgePassed => 'La CI a réussi';

  @override
  String get ciBadgeRunning => 'CI en cours';

  @override
  String get ciBadgeMixed => 'La CI s’est terminée avec des résultats mitigés';

  @override
  String get ciStatusesRun => 'Statuts du commit';

  @override
  String get ciRerunJob => 'Relancer la tâche';

  @override
  String ciRerunJobDone(String job) {
    return 'Relance de $job';
  }

  @override
  String get ciCouldNotOpen => 'Impossible d’ouvrir la page';

  @override
  String rvPrChecks(int count) {
    return 'VÉRIFICATIONS ($count)';
  }

  @override
  String get rvPrNoChecks => 'Aucune vérification signalée pour ce commit';

  @override
  String get rvPrHeadMoved =>
      'La demande a de nouveaux commits depuis l\'ouverture de cette revue. Rouvrez-la pour les voir.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'La demande cible désormais $now ; cette revue la compare à $was. Rouvrez-la pour comparer avec $now.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio n\'a pas pu lire cette demande : origin n\'est plus sur une forge qu\'il reconnaît.';

  @override
  String get issueViewNoForge =>
      'Mergelio n\'a pas pu lire ce ticket : origin n\'est plus sur une forge qu\'il reconnaît.';

  @override
  String get rvPrStateOpen => 'Ouverte';

  @override
  String get rvPrStateDraft => 'Brouillon';

  @override
  String get rvPrStateMerged => 'Fusionnée';

  @override
  String get rvPrStateClosed => 'Fermée';

  @override
  String get rvCheckQueued => 'En file d\'attente';

  @override
  String get rvCheckRunning => 'En cours';

  @override
  String get rvCheckSuccess => 'Réussie';

  @override
  String get rvCheckFailure => 'Échouée';

  @override
  String get rvCheckCancelled => 'Annulée';

  @override
  String get rvCheckSkipped => 'Ignorée';

  @override
  String get rvCheckUnknown => 'État inconnu';

  @override
  String get rvFileHistoryAtHead => 'Historique du fichier à la tête';

  @override
  String get rvBlameAtHead => 'Blame à la tête';

  @override
  String get rvExport => 'Exporter les patchs';

  @override
  String get rvSavePatches => 'Enregistrer comme fichiers patch…';

  @override
  String get rvCopyPatch => 'Copier comme patch';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patchs enregistrés dans $dir',
      one: '1 patch enregistré dans $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Patch copié';

  @override
  String get rvExportFailed => 'Impossible d\'exporter les patchs';

  @override
  String get rvOpenPr => 'Ouvrir la pull request';

  @override
  String get rvOpenMr => 'Ouvrir la merge request';

  @override
  String get rvKindBranch => 'branche';

  @override
  String get rvKindRemote => 'distante';

  @override
  String get rvKindTag => 'tag';

  @override
  String get rvKindWorktree => 'worktree';

  @override
  String get rvReviewAgainstCurrent =>
      'Revue par rapport à la branche actuelle';

  @override
  String get rvPaletteReview => 'Revue de branches…';

  @override
  String rvNoOpenPr(String branch) {
    return 'Aucune pull request ouverte unique pour $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'Aucune merge request ouverte unique pour $branch';
  }

  @override
  String get rvPrLookupFailed => 'Impossible de trouver la pull request';

  @override
  String get rvMrLookupFailed => 'Impossible de trouver la merge request';

  @override
  String get sigGood => 'Signature vérifiée';

  @override
  String get sigUntrusted => 'Valide, clé non approuvée';

  @override
  String get sigExpired => 'Signature expirée';

  @override
  String get sigExpiredKey => 'Clé expirée';

  @override
  String get sigRevoked => 'Clé révoquée';

  @override
  String get sigBad => 'Signature invalide';

  @override
  String get sigUnverifiable => 'Impossible de vérifier la signature';

  @override
  String get sigNone => 'Non signé';

  @override
  String get sigShowDetails => 'Afficher les détails de la signature';

  @override
  String get sigHideDetails => 'Masquer les détails de la signature';

  @override
  String get sigSigner => 'Signataire';

  @override
  String get sigKey => 'Clé';

  @override
  String get sigFingerprint => 'Empreinte';

  @override
  String get sigPrimaryKey => 'Clé principale';

  @override
  String get sigTrust => 'Confiance';

  @override
  String get sigFormat => 'Format';

  @override
  String get sigUnknownSigner => 'Signataire inconnu';

  @override
  String get sigHintNoAllowedSigners =>
      'La signature correspond à la clé, mais git ne nomme un signataire SSH que si gpg.ssh.allowedSignersFile est défini.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Cette clé SSH ne figure pas dans le fichier des signataires autorisés ($path).';
  }

  @override
  String get sigHintMissingKey =>
      'La clé publique du signataire n\'est pas disponible sur cette machine : la signature n\'a pas pu être vérifiée.';

  @override
  String sigTag(String name) {
    return 'Tag $name';
  }

  @override
  String get sigPaletteAudit => 'Vérifier les signatures…';

  @override
  String get sigAuditTitle => 'Vérification des signatures';

  @override
  String get sigAuditBase => 'Depuis';

  @override
  String get sigAuditBaseHint => 'branche, tag ou commit';

  @override
  String get sigAuditRun => 'Vérifier';

  @override
  String sigAuditRange(String range) {
    return 'Vérifie $range : les commits accessibles depuis HEAD mais pas depuis la base.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count commits ont tous une signature vérifiée',
      one: '$count commit a une signature vérifiée',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified commits sur $count n\'ont pas de signature vérifiée',
      one: '$unverified commit sur $count n\'a pas de signature vérifiée',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'Aucun commit dans cette plage';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seuls les $count derniers commits ont été vérifiés.',
      one: 'Seul $count commit, le plus récent, a été vérifié.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'Impossible de vérifier les signatures';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'Impossible d\'ouvrir le fichier des signataires autorisés ($path) : git ne peut pas nommer le signataire.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git n\'a pas pu lancer $program : rien n\'a été vérifié. Installez-le ou indiquez-le à git (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vérifier $count tags de plus',
      one: 'Vérifier $count tag de plus',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git ne vérifie les signatures SSH que si gpg.ssh.allowedSignersFile pointe vers un fichier de signataires autorisés. Définissez-le pour vérifier les commits signés avec SSH.';

  @override
  String get hkTitle => 'Hooks Git';

  @override
  String get hkPaletteOpen => 'Hooks Git…';

  @override
  String get hkDir => 'Dossier des hooks';

  @override
  String hkCustomPath(String path) {
    return 'Défini par core.hooksPath : $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Géré par $tool — il peut écraser les modifications faites ici lorsqu\'il réinstalle ses hooks.';
  }

  @override
  String get hkEmpty => 'Aucun hook dans ce dépôt.';

  @override
  String get hkStateActive => 'Actif';

  @override
  String get hkStateDisabled => 'Désactivé';

  @override
  String get hkStateSample => 'Exemple';

  @override
  String get hkEdit => 'Modifier';

  @override
  String get hkUseSample => 'Utiliser l\'exemple';

  @override
  String get hkEnable => 'Activer — git exécute ce hook';

  @override
  String get hkDisable => 'Désactiver — git ignore ce hook';

  @override
  String hkEditorTitle(String hook) {
    return 'Modifier le hook $hook';
  }

  @override
  String get hkSkipHooks => 'Ignorer les hooks';

  @override
  String get hkSkipArmed =>
      'Le prochain commit ignorera les hooks (--no-verify)';

  @override
  String get hkSkipDisarm => 'Réactiver les hooks';

  @override
  String hkRejectedTitle(String hook) {
    return 'Le hook $hook a refusé le commit';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Sortie de $hook';
  }

  @override
  String get hkNoOutput => 'Le hook n\'a rien affiché.';

  @override
  String get hkMessageKept => 'Votre message a été conservé.';

  @override
  String get hkManage => 'Gérer les hooks…';

  @override
  String get hkSkipNext => 'Ignorer les hooks pour le prochain commit';

  @override
  String get hkLinkedNoToggle =>
      'Lié à un fichier situé ailleurs — modifiez son mode là-bas, pour que le changement ne se fasse pas à votre insu.';

  @override
  String hkChangeFailed(String hook) {
    return 'Impossible de modifier le hook $hook';
  }

  @override
  String get hkFailNotFound => 'Le fichier du hook n\'existe plus.';

  @override
  String get hkFailExists => 'Un hook portant ce nom existe déjà.';

  @override
  String get hkFailOutside =>
      'Le hook pointe vers un fichier extérieur au dépôt : il n\'est pas modifié d\'ici.';

  @override
  String get hkFailLinked =>
      'Le hook pointe vers un fichier situé ailleurs ; modifiez plutôt le mode de ce fichier.';

  @override
  String get hkRewordSkip => 'Modifier le message sans hooks';

  @override
  String get dashTitle => 'Tableau de bord';

  @override
  String get dashToolbarTooltip =>
      'Tous les dépôts de ce groupe en un coup d\'œil (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dépôts',
      one: '$count dépôt',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Tout récupérer';

  @override
  String get dashFetchAllTooltip =>
      'Récupérer chaque dépôt de ce groupe, quelques-uns à la fois';

  @override
  String get dashPullAll => 'Tirer en avance rapide';

  @override
  String get dashPullAllTooltip =>
      'Avance rapide de chaque branche propre qui est seulement en retard sur sa branche amont. Rien n\'est fusionné ni commité ; les autres sont listées avec la raison.';

  @override
  String get dashRefresh => 'Actualiser';

  @override
  String get dashEmpty => 'Aucun dépôt dans ce groupe.';

  @override
  String get dashDetached => 'HEAD détaché';

  @override
  String get dashUnborn => 'aucun commit pour l\'instant';

  @override
  String get dashNoUpstream => 'pas de branche amont';

  @override
  String get dashUpstreamGone => 'amont disparue';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream n\'existe plus sur le dépôt distant';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$ahead d\'avance, $behind de retard sur $upstream';
  }

  @override
  String dashChanged(int count) {
    return '$count modifié(s)';
  }

  @override
  String dashConflicted(int count) {
    return '$count en conflit';
  }

  @override
  String dashUntracked(int count) {
    return '$count non suivi(s)';
  }

  @override
  String dashStashes(int count) {
    return '$count remisé(s)';
  }

  @override
  String get dashClean => 'propre';

  @override
  String dashFetchedAgo(String age) {
    return 'récupéré $age';
  }

  @override
  String get dashNeverFetched => 'jamais récupéré';

  @override
  String get dashUnreadable => 'Impossible de lire ce dépôt';

  @override
  String get dashOpMerge => 'fusion en cours';

  @override
  String get dashOpRebase => 'rebase en cours';

  @override
  String get dashOpAm => 'application de patchs';

  @override
  String get dashOpCherryPick => 'cherry-pick en cours';

  @override
  String get dashOpRevert => 'inversion en cours';

  @override
  String get dashOpBisect => 'bisection en cours';

  @override
  String get dashRunQueued => 'en attente';

  @override
  String get dashRunFetched => 'récupéré';

  @override
  String get dashRunPulled => 'tiré';

  @override
  String get dashRunFailed => 'échec';

  @override
  String get dashRunCancelled => 'annulé';

  @override
  String get dashSkipNoRemote => 'ignoré : aucun dépôt distant';

  @override
  String get dashSkipUnreadable => 'ignoré : lecture impossible';

  @override
  String get dashSkipOperation => 'ignoré : opération en cours';

  @override
  String get dashSkipDetached => 'ignoré : HEAD détaché';

  @override
  String get dashSkipNoUpstream => 'ignoré : pas de branche amont';

  @override
  String get dashSkipUpstreamGone => 'ignoré : amont disparue';

  @override
  String get dashSkipDirty => 'ignoré : modifications non commitées';

  @override
  String get dashSkipDiverged =>
      'ignoré : divergence, fusion ou rebase nécessaire';

  @override
  String get dashSkipUpToDate => 'ignoré : à jour';

  @override
  String get dashFetchBusy => 'Récupération de tous les dépôts';

  @override
  String get dashPullBusy => 'Pull des dépôts en avance rapide';

  @override
  String get dashFetchDone => 'Récupération globale terminée';

  @override
  String get dashPullDone => 'Pull terminé';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done terminé(s), $failed en échec, $skipped ignoré(s), $cancelled annulé(s)';
  }

  @override
  String get dashPaletteOpen => 'Ouvrir le tableau de bord';

  @override
  String dashPaletteGoTo(String name) {
    return 'Aller à $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get wtpStage => 'Indexer';

  @override
  String get wtpUnstage => 'Désindexer';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Indexer $count fichiers',
      one: 'Indexer $count fichier',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Désindexer $count fichiers',
      one: 'Désindexer $count fichier',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rejeter $count fichiers…',
      one: 'Rejeter $count fichier…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remiser $count fichiers…',
      one: 'Remiser $count fichier…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Effacer la sélection';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rejeter les modifications de $count fichiers ?',
      one: 'Rejeter les modifications de $count fichier ?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'Les fichiers suivis reviennent à leur état commité, en abandonnant les modifications indexées et non indexées ; les fichiers non suivis sont supprimés. Vous pouvez annuler cette action.';

  @override
  String get wtpStageFolder => 'Indexer le dossier';

  @override
  String get wtpUnstageFolder => 'Désindexer le dossier';

  @override
  String get wtpIgnore => 'Ignorer…';

  @override
  String get ignTitle => 'Ajouter une règle d\'exclusion';

  @override
  String get ignWhat => 'Quoi ignorer';

  @override
  String get ignScopeFile => 'Ce fichier';

  @override
  String ignScopeExtension(String ext) {
    return 'Tous les fichiers $ext';
  }

  @override
  String get ignScopeFolder => 'Le dossier entier';

  @override
  String get ignWhere => 'Écrire la règle dans';

  @override
  String get ignTargetRoot => '.gitignore à la racine du dépôt';

  @override
  String ignTargetNearest(String path) {
    return '.gitignore le plus proche ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'Ce clone uniquement ; jamais commité';

  @override
  String get ignAdd => 'Ajouter la règle';

  @override
  String get apcPaletteOpen => 'Appliquer un patch…';

  @override
  String get apcTitle => 'Appliquer un patch';

  @override
  String get apcPickPatch => 'Patch ou mailbox';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '$count message',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'Les messages de commit et les auteurs de ce fichier ne sont pas appliqués. Les modifications vous sont laissées pour vérification et commit.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '$count fichier',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Mode d\'application';

  @override
  String get apcModeWorktree => 'Appliquer à l\'arbre de travail';

  @override
  String get apcModeWorktreeHint => 'Rien n\'est indexé';

  @override
  String get apcModeStage => 'Appliquer et indexer';

  @override
  String get apcModeStageHint =>
      'Les modifications arrivent aussi dans l\'index';

  @override
  String get apcModeThreeWay => 'Fusion à 3 voies';

  @override
  String get apcModeThreeWayClean =>
      'Le patch ne s\'applique plus directement ; une fusion à 3 voies l\'applique proprement';

  @override
  String get apcModeThreeWayConflicts =>
      'Le patch ne s\'applique plus ; une fusion à 3 voies laissera des conflits à résoudre';

  @override
  String get apcCannotApply =>
      'Ce patch ne s\'applique pas à l\'arbre de travail.';

  @override
  String get apcApply => 'Appliquer';

  @override
  String get apcTooLarge => 'Le fichier patch est trop volumineux';

  @override
  String get apcReadFailed => 'Impossible de lire le fichier patch';

  @override
  String get apcAllFiles => 'Tous les fichiers';

  @override
  String get apcNotAPatch => 'Ce n\'est pas un fichier patch';

  @override
  String get apcApplied => 'Patch appliqué';

  @override
  String get apcAppliedStaged => 'Patch appliqué et indexé';

  @override
  String get apcConflicts => 'Patch appliqué avec des conflits';

  @override
  String get apcConflictsHint =>
      'Résolvez les fichiers en conflit, puis commitez.';

  @override
  String get apcApplyFailed => 'Impossible d\'appliquer le patch';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits sélectionnés',
      one: '$count commit sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'Cherry-pick sans commit';

  @override
  String get pickClear => 'Effacer';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick de $count commits',
      one: 'Cherry-pick de $count commit',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick de $count commits sans commit',
      one: 'Cherry-pick de $count commit sans commit',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle =>
      'Les commits de fusion ne peuvent pas être cherry-pickés ensemble';

  @override
  String pickMergeBody(String sha) {
    return '$sha est une fusion. Faites-en un cherry-pick seul pour choisir le parent par rapport auquel la rejouer.';
  }

  @override
  String get boOptions => 'Options de blame';

  @override
  String get boIgnoreWhitespace => 'Ignorer les espaces';

  @override
  String get boMovesOff => 'Ne pas suivre les lignes déplacées';

  @override
  String get boMovesWithinFile => 'Suivre les lignes déplacées dans le fichier';

  @override
  String get boMovesAcrossFiles =>
      'Suivre les lignes déplacées depuis d\'autres fichiers';

  @override
  String boSkipRevs(String file) {
    return 'Ignorer les révisions listées dans $file';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return 'Impossible d\'utiliser $file : ligne incorrecte «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return 'Impossible de lire $file';
  }

  @override
  String get cloOptions => 'Options de clonage';

  @override
  String get cloShallow => 'Clone superficiel';

  @override
  String get cloDepth => 'Profondeur';

  @override
  String get cloBlobless =>
      'Sans blobs : récupérer le contenu des fichiers à la demande';

  @override
  String get cloBranch => 'Branche';

  @override
  String get cloBranchHint => 'par défaut du distant';

  @override
  String get cloSingleBranch => 'Cette branche uniquement';

  @override
  String get cloSubmodules => 'Inclure les sous-modules';

  @override
  String get cloBadDepth => 'La profondeur doit être un nombre positif';

  @override
  String get cloBadBranch => 'Nom de branche non valide';

  @override
  String get cloShallowBadge => 'Superficiel';

  @override
  String get cloShallowTooltip =>
      'Clone superficiel : seul l\'historique récent est présent. Cliquez pour récupérer l\'historique complet.';

  @override
  String get rnTabTitle => 'Nouveautés';

  @override
  String get rnCloseTab => 'Fermer les notes de version';

  @override
  String get rnEmpty => 'Aucune note de version pour cette version.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Une opération est déjà en cours';

  @override
  String actComplete(String label) {
    return '$label : terminé';
  }

  @override
  String actCancelled(String label) {
    return '$label : annulé';
  }

  @override
  String actFailed(String label) {
    return '$label : échec';
  }

  @override
  String get actUnexpectedError => 'Erreur inattendue';

  @override
  String actHookStopped(String hook, String label) {
    return 'Le hook $hook a arrêté l\'opération : $label';
  }

  @override
  String get actFetch => 'Récupérer';

  @override
  String get actFetchFullHistory => 'Récupérer l\'historique complet';

  @override
  String actPruneRemote(String remote) {
    return 'Élaguer $remote';
  }

  @override
  String get actPull => 'Tirer';

  @override
  String get actPush => 'Pousser';

  @override
  String get actForcePush => 'Pousser en force';

  @override
  String actAddRemote(String name) {
    return 'Ajouter le dépôt distant $name';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Supprimer le dépôt distant $name';
  }

  @override
  String actEditRemote(String name) {
    return 'Modifier le dépôt distant $name';
  }

  @override
  String get actLfsNoRemote =>
      'Ce dépôt n\'a aucun dépôt distant depuis lequel télécharger les fichiers LFS.';

  @override
  String get actLfsPull => 'Tirer les fichiers LFS';

  @override
  String get actLfsFetchAll => 'Récupérer tous les objets LFS';

  @override
  String actLfsDownload(String file) {
    return 'Télécharger $file';
  }

  @override
  String get actLfsPrunePreview => 'Prévisualiser l\'élagage LFS';

  @override
  String get actLfsPrune => 'Élaguer les objets LFS';

  @override
  String actLfsTrack(String pattern) {
    return 'Suivre $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Ne plus suivre $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source est en dehors du dépôt';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return 'Impossible de retirer $pattern de $source';
  }

  @override
  String get actLfsConvert => 'Convertir les fichiers en LFS';

  @override
  String get actLfsInstallHooks => 'Installer les hooks LFS';

  @override
  String actLfsLock(String path) {
    return 'Verrouiller $path';
  }

  @override
  String actLfsUnlock(String path) {
    return 'Déverrouiller $path';
  }

  @override
  String actLfsForceUnlock(String path) {
    return 'Forcer le déverrouillage de $path';
  }

  @override
  String get actSubmoduleUpdateAll => 'Mettre à jour les sous-modules';

  @override
  String actSubmoduleUpdate(String path) {
    return 'Mettre à jour $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return 'Mettre à jour $path depuis le distant';
  }

  @override
  String get actSubmoduleAdd => 'Ajouter un sous-module';

  @override
  String get actSubmoduleSync => 'Synchroniser les sous-modules';

  @override
  String actSubmoduleDeinit(String path) {
    return 'Désinitialiser $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return 'Supprimer $path';
  }

  @override
  String get actBisectRunning => 'Une exécution de bisection est en cours';

  @override
  String get actApplyPatch => 'Appliquer le patch';

  @override
  String get actApplyStagePatch => 'Appliquer et indexer le patch';

  @override
  String get actApplyPatch3Way => 'Appliquer le patch (3 voies)';

  @override
  String actDiscardFile(String path) {
    return 'Rejeter $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return 'Restaurer $path depuis $sha';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path n\'est pas un fichier dans $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path n\'existe pas dans $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path correspond déjà à $sha';
  }

  @override
  String get actDiscardAll => 'Rejeter toutes les modifications';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rejeter $count fichiers',
      one: 'Rejeter $count fichier',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Rejeter le bloc';

  @override
  String actEditFile(String path) {
    return 'Modifier $path';
  }

  @override
  String actCouldNotSave(String path) {
    return 'Impossible d\'enregistrer $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule figure déjà dans $file';
  }

  @override
  String actIgnore(String rule) {
    return 'Ignorer $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return 'Impossible d\'écrire $file';
  }

  @override
  String get actAmendCommit => 'Amender le commit';

  @override
  String get actMergeCommit => 'Commit de fusion';

  @override
  String get actCommit => 'Commiter';

  @override
  String get actUndoDirty =>
      'Modifications non commitées — commitez ou remisez avant d\'annuler';

  @override
  String get actRedoDirty =>
      'Modifications non commitées — commitez ou remisez avant de rétablir';

  @override
  String get actUndo => 'Annuler';

  @override
  String get actRedo => 'Rétablir';

  @override
  String get actUndoFailed => 'Échec de l\'annulation';

  @override
  String get actRedoFailed => 'Échec du rétablissement';

  @override
  String get actUndoButton => 'Annuler';

  @override
  String actCheckout(String ref) {
    return 'Extraire $ref';
  }

  @override
  String get actCheckoutLabel => 'Extraire';

  @override
  String actResetBranchTo(String branch, String target) {
    return 'Réinitialiser $branch sur $target';
  }

  @override
  String actCreateBranch(String name) {
    return 'Créer la branche $name';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Supprimer la branche $name';
  }

  @override
  String get actDeleteBranchesLabel => 'Supprimer des branches';

  @override
  String actBranchGone(String name) {
    return '$name : n\'existe plus';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name : n\'est plus fusionnée dans $target';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count branches',
      one: 'Supprimer $count branche',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted =>
      'Certaines branches n\'ont pas été supprimées';

  @override
  String get actRunGc => 'Exécuter gc';

  @override
  String get actRunMaintenance => 'Exécuter maintenance';

  @override
  String actDeleteRef(String name) {
    return 'Supprimer $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name supprimée ici — $upstream est toujours sur le dépôt distant';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'Renommer $from → $to';
  }

  @override
  String get actSetUpstream => 'Définir la branche amont';

  @override
  String actCreateTag(String name) {
    return 'Créer le tag $name';
  }

  @override
  String actDeleteTag(String name) {
    return 'Supprimer le tag $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Renommer le tag $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '« $name » n\'est pas un nom de tag valide';
  }

  @override
  String actPushTag(String name) {
    return 'Pousser le tag $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Supprimer le tag $name sur $remote';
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
      other: 'Cherry-pick de $count commits',
      one: 'Cherry-pick de $count commit',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether =>
      'Les commits de fusion ne peuvent pas être cherry-pickés ensemble';

  @override
  String actMergePickAlone(String sha) {
    return '$sha est une fusion. Faites-en un cherry-pick seul pour choisir le parent par rapport auquel la rejouer.';
  }

  @override
  String get actUncommittedChanges => 'Modifications non commitées';

  @override
  String get actPickNoCommitDirty =>
      'Commitez ou remisez vos modifications avant un cherry-pick sans commit.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-pick $sha sans commit';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick de $count commits sans commit',
      one: 'Cherry-pick de $count commit sans commit',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '$sha cherry-pické';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits cherry-pickés',
      one: '$count commit cherry-pické',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'Les modifications sont indexées — vérifiez-les et commitez-les.';

  @override
  String get actNothingPicked => 'Conflits — rien n\'a été cherry-pické';

  @override
  String get actPickOneByOne =>
      'Faites le cherry-pick avec commits pour résoudre les conflits un par un, puis squashez-les.';

  @override
  String actRevert(String sha) {
    return 'Inverser $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Un cherry-pick ou une inversion n\'est pas terminé';

  @override
  String get actSequencerFinishFirst =>
      'Continuez-le ou abandonnez-le avant un nouveau cherry-pick.';

  @override
  String get actUnresolvedConflicts => 'Conflits non résolus';

  @override
  String get actFinishResolution =>
      'Terminez ou abandonnez d\'abord la résolution des conflits.';

  @override
  String get actResolveButton => 'Résoudre';

  @override
  String get actResolveConflicts => 'Résoudre les conflits';

  @override
  String actResetTo(String target) {
    return 'Réinitialiser sur $target';
  }

  @override
  String actResetToMixed(String target) {
    return 'Réinitialiser sur $target (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Réinitialiser sur $target (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'Impossible de réinitialiser avec des conflits non résolus';

  @override
  String get actFinishOpFirst =>
      'Terminez ou abandonnez d\'abord l\'opération en cours';

  @override
  String get actCannotMoveCurrent =>
      'Impossible de déplacer la branche actuelle';

  @override
  String get actResetInstead => 'Réinitialisez-la plutôt';

  @override
  String actMoveBranch(String name, String target) {
    return 'Déplacer $name sur $target';
  }

  @override
  String actCannotFastForward(String target) {
    return 'Impossible d\'avancer $target en avance rapide';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target a des commits que $to n\'a pas';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Avance rapide de $target jusqu\'à $to';
  }

  @override
  String get actStash => 'Remiser';

  @override
  String get actBranchFromStash => 'Créer une branche depuis le remisage';

  @override
  String get actRenameStash => 'Renommer le remisage';

  @override
  String actApplyFromStash(String path) {
    return 'Appliquer $path depuis le remisage';
  }

  @override
  String get actApplyHunkFromStash => 'Appliquer le bloc depuis le remisage';

  @override
  String get actStashApply => 'Appliquer le remisage';

  @override
  String get actStashPop => 'Dépiler le remisage';

  @override
  String get actStashedChanges => 'Modifications remisées';

  @override
  String get actDroppedStash => 'Remisage supprimé';

  @override
  String get actRestoreStash => 'Restaurer le remisage';

  @override
  String get actStashDrop => 'Supprimer le remisage';

  @override
  String actMerge(String branch) {
    return 'Fusionner $branch';
  }

  @override
  String get actMergeLabel => 'Fusionner';

  @override
  String actMergedStaged(String branch) {
    return '$branch fusionnée — indexée, non commitée';
  }

  @override
  String actMerged(String branch) {
    return '$branch fusionnée';
  }

  @override
  String get actSwitchFinished => 'Le basculement était déjà terminé.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'Impossible de basculer sur $branch';
  }

  @override
  String get actRebase => 'Rebase';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits de fusion ont été aplatis en un historique linéaire. L\'annulation les restaure.',
      one:
          '$count commit de fusion a été aplati en un historique linéaire. L\'annulation le restaure.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Message de fixup prêt';

  @override
  String get actFixupHint =>
      'Indexez la correction et commitez-la ; un rebase avec autosquash l\'intégrera.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Arrêté à `$command`. Ce qu\'elle a lancé peut encore être en cours d\'exécution. Continuez sans elle, ou abandonnez.';
  }

  @override
  String get actExecFailed => 'Échec de l\'étape exec';

  @override
  String get actRewordRejected => 'Le nouveau message de commit a été refusé';

  @override
  String get actRebaseBreak => 'Rebase en pause sur un break';

  @override
  String actExecFailedHint(String command) {
    return '`$command` a échoué. Corrigez le problème, commitez, puis continuez depuis le panneau Modifications.';
  }

  @override
  String get actRewordRejectedHint =>
      'git l\'a refusé — généralement à cause d\'un hook de commit. Amendez le message vous-même, ou continuez pour garder l\'ancien.';

  @override
  String get actBreakHint =>
      'Examinez l\'état ou amendez, puis continuez depuis le panneau Modifications.';

  @override
  String get actSplitReady => 'Commit prêt à être scindé';

  @override
  String get actSplitHint =>
      'Indexez et commitez ses modifications en plusieurs parties, puis continuez depuis le panneau Modifications.';

  @override
  String get actCommitMessageEmpty => 'Le message de commit est vide';

  @override
  String get actReword => 'Modifier le message du commit';

  @override
  String get actNotOnBranch => 'Le commit n\'est pas sur la branche actuelle';

  @override
  String get actCannotEditMessage => 'Impossible de modifier ce message';

  @override
  String get actRewordWouldFlatten =>
      'Le réécrire rejouerait un commit de fusion, ce qui aplatirait l\'historique au-dessus.';

  @override
  String get actCannotSplit => 'Impossible de scinder ce commit';

  @override
  String get actSplitRootCommit =>
      'Le premier commit de l\'historique n\'a pas de parent par rapport auquel le scinder.';

  @override
  String get actSplitMergeCommit =>
      'Un commit de fusion ne peut pas être scindé.';

  @override
  String get actSplitUnfinished => 'Modifications restantes';

  @override
  String get actSplitUnfinishedHint =>
      'Commitez les modifications restantes comme une autre partie, ou rejetez-les, puis continuez.';

  @override
  String get actRebaseInProgress => 'Un rebase est déjà en cours';

  @override
  String get actRebaseFinishFirst =>
      'Terminez-le ou abandonnez-le avant d\'en lancer un autre.';

  @override
  String get actAbortRebase => 'Abandonner le rebase';

  @override
  String get actRebaseRestored =>
      'La branche est revenue à son état d\'avant le rebase.';

  @override
  String get actRebasePaused => 'Rebase en pause';

  @override
  String get actRebaseNothingToResolve =>
      'Rien à résoudre — continuez-le depuis le panneau Modifications, ou abandonnez pour revenir en arrière.';

  @override
  String get actConflictsResolved => 'Conflits résolus';

  @override
  String get actReviewThenCommit =>
      'Vérifiez le résultat indexé, puis commitez-le.';

  @override
  String get actReviewThenContinue =>
      'Vérifiez le résultat indexé, puis continuez.';

  @override
  String get actContinueRebase => 'Continuer le rebase';

  @override
  String actContinueCherryPick(String sha) {
    return 'Continuer le cherry-pick de $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Continuer l\'inversion de $sha';
  }

  @override
  String get actAbort => 'Abandonner';

  @override
  String get actBisect => 'Bisection';

  @override
  String get actBisectRun => 'Exécution de bisection';

  @override
  String get actBisectStartStep => 'Bisection : démarrage';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisection : marquer $term';
  }

  @override
  String get actBisectResetStep => 'Bisection : réinitialisation';

  @override
  String get actBisectRunStep => 'Bisection : exécution';

  @override
  String get actBisectLogStep => 'Bisection : journal';

  @override
  String get actBisectDirty =>
      'Commitez ou remisez vos modifications avant de lancer une bisection.';

  @override
  String get actBisectNeedsBad =>
      'Marquez un mauvais commit pour lancer une bisection.';

  @override
  String get actBisectRunDirty =>
      'Commitez ou remisez vos modifications avant de confier la recherche à une commande : elle testerait vos modifications non commitées et enregistrerait le verdict pour le commit extrait par git.';

  @override
  String get actAddWorktree => 'Ajouter un worktree';

  @override
  String get actRemoveWorktree => 'Supprimer le worktree';

  @override
  String get actMoveWorktree => 'Déplacer le worktree';

  @override
  String get actLockWorktree => 'Verrouiller le worktree';

  @override
  String get actUnlockWorktree => 'Déverrouiller le worktree';

  @override
  String get actPruneWorktrees => 'Élaguer les worktrees';

  @override
  String get bootClone => 'Cloner';

  @override
  String get bootCreate => 'Créer';

  @override
  String get bootUrlDestRequired =>
      'L\'URL et la destination sont obligatoires';

  @override
  String get bootBadDepth => 'La profondeur doit être un nombre positif';

  @override
  String get bootBadBranch => 'Nom de branche non valide';

  @override
  String get bootBadFolder => 'Nom de dossier non valide';

  @override
  String get bootOutsideParent =>
      'La destination est en dehors du dossier parent';

  @override
  String bootDestExists(String path) {
    return 'La destination existe déjà : $path';
  }

  @override
  String get bootNameFolderRequired => 'Le nom et le dossier sont obligatoires';

  @override
  String bootFolderExists(String path) {
    return 'Le dossier existe déjà : $path';
  }

  @override
  String get bootInitialCommitFailed => 'Échec du commit initial';

  @override
  String get pfSshKeyFileName => 'Nom du fichier de clé (ex. id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Clé générée sans phrase secrète';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Nom de clé non valide : $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Une clé nommée $name existe déjà';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'Échec de ssh-keygen : $detail';
  }

  @override
  String get prefsTabRepository => 'Dépôt';

  @override
  String get rcfgNoRepo => 'Ouvrez un dépôt pour voir ses paramètres git.';

  @override
  String get rcfgWriteTo => 'Écrire dans';

  @override
  String get rcfgScopeLocal => 'Ce dépôt';

  @override
  String get rcfgScopeGlobal => 'Global';

  @override
  String get rcfgScopeSystem => 'Système';

  @override
  String get rcfgScopeWorktree => 'Worktree';

  @override
  String get rcfgScopeCommand => 'Ligne de commande';

  @override
  String get rcfgScopeOther => 'Autre';

  @override
  String get rcfgInherit => 'Hériter';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'En vigueur : $value — $scope';
  }

  @override
  String get rcfgNotSet => 'En vigueur : non défini — valeur par défaut de git';

  @override
  String get rcfgUserName => 'Nom';

  @override
  String get rcfgUserEmail => 'E-mail';

  @override
  String get rcfgPullRebase => 'Pull avec rebase';

  @override
  String get rcfgAutoSetupRemote => 'Définir la branche amont au premier push';

  @override
  String get rcfgFetchPrune => 'Élaguer lors de la récupération';

  @override
  String get rcfgAutocrlf => 'Fins de ligne';

  @override
  String get rcfgGpgSign => 'Signer les commits';

  @override
  String get rcfgRerere => 'Réutiliser les résolutions enregistrées';

  @override
  String get rcfgSave => 'Enregistrer';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Les commits faits dans Mergelio utilisent le profil «$label» : $name <$email>. Ces valeurs s\'appliquent à git en dehors de Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'La stratégie de pull de Mergelio est Rebase : Mergelio tire donc avec --rebase, quel que soit ce réglage.';

  @override
  String get rcfgPullMergeApp =>
      'La stratégie de pull de Mergelio est Fusion, qui laisse git décider : c\'est ce réglage qui s\'applique.';

  @override
  String get rcfgPruneNote =>
      'Mergelio élague toujours lors d\'une récupération ; ceci s\'applique à git en dehors de Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio définit lui-même la branche amont au premier push d\'une branche ; ceci s\'applique à git en dehors de Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return 'Impossible de modifier $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'Impossible de lire la configuration git : $error';
  }

  @override
  String get extOpenInEditor => 'Ouvrir dans l\'éditeur';

  @override
  String get extOpenInDiffTool => 'Ouvrir dans l\'outil de diff';

  @override
  String get extOpenInMergeTool => 'Ouvrir dans l\'outil de fusion';

  @override
  String extOpenInMergeToolNamed(String path) {
    return 'Ouvrir $path dans l\'outil de fusion';
  }

  @override
  String get extMergeTool => 'Outil de fusion';

  @override
  String extFileMissing(String path) {
    return '$path n\'est pas dans l\'arbre de travail';
  }

  @override
  String get extBadCommand => 'Impossible de lire la commande de l\'éditeur';

  @override
  String get extBadCommandHint =>
      'Vérifiez ses guillemets dans Préférences → Général → Ouvrir les fichiers avec.';

  @override
  String extLaunchFailed(String program) {
    return 'Impossible d\'ouvrir $program';
  }

  @override
  String get extNoDiffTool => 'Aucun outil de diff n\'est défini';

  @override
  String get extNoDiffToolHint =>
      'Définissez-en un avec : git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'Aucun outil de fusion n\'est défini';

  @override
  String get extNoMergeToolHint =>
      'Définissez-en un avec : git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool s\'exécute dans un terminal';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio ne peut pas afficher un outil en terminal. Définissez un outil graphique dans diff.guitool ou merge.guitool.';

  @override
  String extToolFailed(String tool) {
    return '$tool a signalé une erreur';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path résolu dans $tool';
  }

  @override
  String extStillConflicted(String path) {
    return '$path contient encore des conflits';
  }

  @override
  String get extStillConflictedHint =>
      'L\'outil de fusion n\'a pas signalé de réussite : git a laissé le fichier non résolu.';

  @override
  String get prefsOpenFilesWith => 'Ouvrir les fichiers avec';

  @override
  String get extEditorSystem => 'Application par défaut du système';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Personnalisé';

  @override
  String get extEditorCommandLabel => 'Commande de l\'éditeur';

  @override
  String get extEditorPlaceholders => 'Remplacés :';

  @override
  String get extOpenIn => 'Ouvrir dans…';

  @override
  String extTooManyDiffTools(int count) {
    return '$count outils de diff sont déjà ouverts';
  }

  @override
  String get extTooManyDiffToolsHint => 'Fermez-en un pour en ouvrir un autre.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path a été supprimé d\'un côté';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Un outil de fusion ne peut pas trancher ce cas. Gardez un côté ou supprimez le fichier ici.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool est peut-être encore ouvert';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio a cessé de l\'attendre. Le fichier reste en conflit, et ce que l\'outil enregistre désormais n\'est pas indexé.';

  @override
  String get menuAddNote => 'Ajouter une note…';

  @override
  String get menuEditNote => 'Modifier la note…';

  @override
  String get menuRemoveNote => 'Supprimer la note';

  @override
  String get cdNote => 'Note';

  @override
  String get cdNoteUnreadable => 'Impossible de lire la note';

  @override
  String get cdCopyNote => 'Copier la note';

  @override
  String get noteAddTitle => 'Ajouter une note';

  @override
  String get noteEditTitle => 'Modifier la note';

  @override
  String get noteHint =>
      'Une note est attachée au commit sans le modifier. Enregistrez-la vide pour la supprimer. Les notes restent sur cette machine jusqu\'à ce que vous les poussiez depuis le menu d\'un dépôt distant.';

  @override
  String get sbPushNotes => 'Pousser les notes';

  @override
  String get sbFetchNotes => 'Récupérer les notes';

  @override
  String actSetNote(String sha) {
    return 'Enregistrer la note sur $sha';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Supprimer la note sur $sha';
  }

  @override
  String actPushNotes(String remote) {
    return 'Pousser les notes vers $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Récupérer les notes depuis $remote';
  }

  @override
  String actFetchPr(int number) {
    return 'Récupérer la pull request #$number';
  }

  @override
  String actFetchMr(int number) {
    return 'Récupérer la merge request !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin ne l\'a pas. Elle a peut-être été supprimée, ou origin n\'est pas le dépôt sur lequel elle a été ouverte.';

  @override
  String get actPrMovedWhileOpening =>
      'La demande a changé pendant son ouverture. Réessayez.';

  @override
  String get actPrTargetUnusable =>
      'La demande cible un nom de branche que git ne peut pas récupérer.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin n\'a pas de branche $branch, que cible la demande.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch est déjà à jour';
  }

  @override
  String get actNoNotesToPush => 'Aucune note à pousser';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote n\'a aucune note';
  }

  @override
  String get mdViewSource => 'Source';

  @override
  String get mdViewRendered => 'Aperçu';

  @override
  String get mdRemoteImageBlocked =>
      'Les images distantes ne sont pas chargées';

  @override
  String get mdSideAbsent => 'Le fichier n\'existe pas de ce côté';

  @override
  String get mdCouldNotOpenLink =>
      'Impossible d\'ouvrir le lien dans votre navigateur';

  @override
  String ntfOpFinished(String op) {
    return '$op : terminé';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op : échec : $error';
  }

  @override
  String get ntfCloneFinished => 'Clonage terminé';

  @override
  String ntfCloneFailed(String error) {
    return 'Échec du clonage : $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref ouverte : $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref ouverte : $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref fusionnée';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref fusionnée';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref fermée';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref fermée';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref n\'est plus ouverte';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref n\'est plus ouverte';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI réussie sur $branch';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI en échec sur $branch';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI réussie sur $branch ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI en échec sur $branch ($ref)';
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
      other: '$n PR ouvertes',
      one: '$n PR ouverte',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR ouvertes',
      one: '$n MR ouverte',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PR fermées',
      one: '$n PR fermée',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR fermées',
      one: '$n MR fermée',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI en échec sur $n commits',
      one: 'CI en échec sur $n commit',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI réussie sur $n commits',
      one: 'CI réussie sur $n commit',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Notifications';

  @override
  String get ntfMaster => 'Notifications de bureau';

  @override
  String get ntfEventLongOps => 'Fin des opérations longues';

  @override
  String get ntfEventCi => 'Résultats de CI';

  @override
  String get ntfEventPullRequests => 'Changements des pull requests';

  @override
  String get ntfLongOpThreshold => 'Notifier pour les opérations de plus de';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n s';
  }

  @override
  String get ntfForgeHelp =>
      'Les notifications de CI et de pull requests couvrent toutes les pull requests ouvertes du dépôt, plus la branche actuelle. Elles interrogent GitHub/GitLab en arrière-plan lorsque Mergelio n\'a pas le focus, et uniquement pour les dépôts ouverts où elles sont activées.';

  @override
  String get ntfRepoSection => 'Notifications pour ce dépôt';

  @override
  String get ntfRepoMasterOff =>
      'Les notifications de bureau sont désactivées dans les réglages globaux : rien ne s\'affiche tant qu\'elles ne sont pas activées.';

  @override
  String ntfUseGlobal(String state) {
    return 'Utiliser le réglage global ($state)';
  }

  @override
  String get ntfOn => 'Activées';

  @override
  String get ntfOff => 'Désactivées';

  @override
  String get ntfNoForge =>
      'Aucun compte de forge pour ce dépôt — les notifications de CI et de pull requests ne peuvent pas fonctionner.';

  @override
  String get prefsTabNetwork => 'Réseau';

  @override
  String get proxyTitle =>
      'Proxy pour les pull requests et la recherche de mises à jour';

  @override
  String get proxyModeAuto => 'Comme git';

  @override
  String get proxyModeManual => 'Manuel';

  @override
  String get proxyModeOff => 'Aucun proxy';

  @override
  String get proxyUrlLabel => 'URL du proxy';

  @override
  String get proxyStatusDirect => 'Actuellement : connexion directe';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Actuellement : connexion directe, définie par $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Actuellement : via $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Actuellement : via $address, depuis $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting désigne un proxy SOCKS ou https://, que les requêtes propres à Mergelio ne peuvent pas utiliser : elles passent donc en direct.';
  }

  @override
  String get proxyAutoNote =>
      'Utilise http.proxy de la configuration globale ou système de git, puis les variables d\'environnement HTTPS_PROXY, http_proxy et ALL_PROXY, en excluant les hôtes listés dans NO_PROXY. Un proxy défini dans la configuration d\'un dépôt ne s\'applique qu\'aux commandes git de ce dépôt.';

  @override
  String get proxyGuiEnvNote =>
      'Les apps ouvertes depuis le Finder ou le Dock ne voient pas les variables exportées dans un profil de shell. Définissez http.proxy dans git pour couvrir tous les lancements.';

  @override
  String get proxyGitNote =>
      'Les commandes propres à git — fetch, pull, push, clone — suivent toujours la configuration de git.';

  @override
  String get proxyManualNote =>
      'Toutes les requêtes passent par ce proxy, y compris vers les hôtes listés dans NO_PROXY.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'Le nom d\'utilisateur et le mot de passe de $setting ne peuvent pas être envoyés : Mergelio a besoin des deux, sans \';\' dans l\'un ni l\'autre et sans \':\' dans le nom d\'utilisateur. Un proxy qui les exige refusera ces requêtes.';
  }

  @override
  String get proxyForGit => 'Utiliser aussi ce réglage pour les commandes git';

  @override
  String get proxyForGitNote =>
      'Fetch, pull, push et clone en https utilisent ce réglage au lieu de la configuration de proxy propre à git. Un proxy configuré dans git pour une URL précise reste prioritaire, et les dépôts distants ssh ne sont pas concernés.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version ne peut pas utiliser ce réglage ; git 2.31 ou ultérieur est nécessaire : les commandes git conservent donc leur propre configuration de proxy.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'se connectent',
      one: 'se connecte',
    );
    return 'Dans $repo, $remotes $_temp0 via ssh, ce que ce réglage ne couvre pas : git envoie le trafic ssh directement au serveur.';
  }

  @override
  String get convTitle => 'CONVERSATION';

  @override
  String convTitleCount(int count) {
    return 'CONVERSATION ($count)';
  }

  @override
  String get convCommentsTitle => 'COMMENTAIRES';

  @override
  String convCommentsTitleCount(int count) {
    return 'COMMENTAIRES ($count)';
  }

  @override
  String get convEmpty => 'Aucun commentaire pour l\'instant.';

  @override
  String get convApproved => 'Approuvée';

  @override
  String get convChangesRequested => 'Modifications demandées';

  @override
  String get convCommented => 'A commenté';

  @override
  String get convDismissed => 'Rejetée';

  @override
  String convApprovedBy(String names) {
    return 'Approuvée par : $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Modifications demandées par : $names';
  }

  @override
  String get convOutdated => 'Obsolète';

  @override
  String get convResolved => 'Résolu';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Discussion affichée jusqu\'au $dateString. Ouvrez-la dans le navigateur pour la suite.';
  }

  @override
  String get convTruncatedUndated =>
      'Seule une partie de la discussion est affichée. Ouvrez-la dans le navigateur pour la suite.';

  @override
  String get convRefresh => 'Actualiser la conversation';

  @override
  String get fwComposerHint => 'Laisser un commentaire';

  @override
  String get fwComment => 'Commenter';

  @override
  String get fwApprove => 'Approuver';

  @override
  String get fwRequestChanges => 'Demander des modifications';

  @override
  String get fwReply => 'Répondre';

  @override
  String get fwReplyHint => 'Rédiger une réponse';

  @override
  String get fwSend => 'Envoyer';

  @override
  String get fwPosted => 'Commentaire publié';

  @override
  String get fwReplied => 'Réponse publiée';

  @override
  String get fwApprovedDone => 'Approuvée';

  @override
  String get fwChangesRequestedDone => 'Modifications demandées';

  @override
  String fwFailed(String forge) {
    return 'Impossible de publier sur $forge';
  }

  @override
  String get fwBlockedOff =>
      'Les actions sur la forge sont désactivées. Activez-les dans Préférences → Identifiants pour commenter et faire des revues ici.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Ajoutez un jeton $forge dans Préférences → Identifiants pour commenter et faire des revues ici.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Ce jeton est en lecture seule. Commenter et faire des revues nécessite la portée « $scope ».';
  }

  @override
  String get fwBlockedNoForge =>
      'Ce dépôt n\'est pas sur une forge sur laquelle Mergelio peut écrire.';

  @override
  String get fwCheckingAccess => 'Vérification des droits de ce jeton…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge a refusé : ce jeton ou ce compte n\'est pas autorisé à faire cela ici.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge a décliné : $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge a décliné la modification.';
  }

  @override
  String get pfForgeWrites => 'Autoriser les actions sur la forge';

  @override
  String get pfForgeWritesBody =>
      'Permet à Mergelio de créer des pull et merge requests, de commenter, répondre, soumettre des revues, les fusionner, fermer ou rouvrir, de relancer la CI en échec, et de créer, commenter, fermer, rouvrir et étiqueter des tickets avec votre jeton, chaque fois uniquement lorsque vous cliquez. Désactivé : Mergelio ne fait que lire depuis les forges.';

  @override
  String get fwMaybeSent =>
      'Pas de réponse à temps — le message a peut-être été publié quand même. Vérifiez la conversation avant de renvoyer.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'Le commentaire n\'a pas été publié : $reason';
  }

  @override
  String get fwMerge => 'Fusionner…';

  @override
  String fwMergeTitle(String label, String target) {
    return 'Fusionner $label dans $target ?';
  }

  @override
  String get fwMergeMethodMerge => 'Créer un commit de fusion';

  @override
  String get fwMergeMethodSquash => 'Squash et fusion';

  @override
  String get fwMergeMethodRebase => 'Rebase et fusion';

  @override
  String get fwMergeConfirm => 'Fusionner';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge effectue la fusion de son côté — Mergelio ne commite rien localement. Récupérez ensuite pour la voir ici. Cette action ne peut pas être annulée depuis Mergelio.';
  }

  @override
  String get fwMergedDone => 'Fusionnée';

  @override
  String get fwMergeHeadMoved =>
      'De nouveaux commits ont été poussés depuis l\'ouverture de cette revue. Rouvrez la revue pour fusionner ce que vous avez vu.';

  @override
  String get fwMergeNoMethod =>
      'Ce dépôt n\'autorise aucune méthode de fusion utilisable par Mergelio.';

  @override
  String get fwClose => 'Fermer';

  @override
  String get fwReopen => 'Rouvrir';

  @override
  String get fwClosedDone => 'Fermée';

  @override
  String get fwReopenedDone => 'Rouverte';

  @override
  String get fwRerun => 'Relancer les échecs';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Relance de $count exécutions en échec',
      one: 'Relance de $count exécution en échec',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Aucune exécution en échec ici que $forge puisse relancer';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count n\'ont pas pu être relancées',
      one: '$count n\'a pas pu être relancée',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge affiche désormais un diff différent pour cette demande. Rouvrez la revue pour commenter ce qui s\'y trouve maintenant.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Commenter la ligne $line';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Commenter les lignes $start–$end';
  }

  @override
  String get rcCommentThisLine => 'Commenter cette ligne';

  @override
  String get rcCommentHint => 'Commenter ces lignes';

  @override
  String get rcAddToReview => 'Ajouter à la revue';

  @override
  String get rcSave => 'Enregistrer';

  @override
  String get rcEdit => 'Modifier';

  @override
  String get rcDelete => 'Supprimer';

  @override
  String get rcPending => 'En attente';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commentaires en attente',
      one: '$count commentaire en attente',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Soumettre la revue…';

  @override
  String get rcDiscard => 'Rejeter';

  @override
  String get rcDiscardTitle => 'Rejeter les commentaires en attente ?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count commentaires que vous avez rédigés seront perdus.',
      one: 'Le commentaire que vous avez rédigé sera perdu ($count).',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Rédigés sur une autre version de cette demande, ils ne peuvent plus être envoyés. Copiez ce dont vous avez besoin, puis rejetez-les.';

  @override
  String rcSubmitTitle(String label) {
    return 'Revue de $label';
  }

  @override
  String get rcSummaryHint => 'Résumé (facultatif)';

  @override
  String get rcSummaryNeeded =>
      'Demander des modifications nécessite un résumé.';

  @override
  String get rcSubmit => 'Soumettre';

  @override
  String get rcSubmitted => 'Revue soumise';

  @override
  String get rcDropTitle => 'Rejeter le commentaire en cours de rédaction ?';

  @override
  String get rcDropBody => 'Ce que vous y avez écrit sera perdu.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'Vous avez des brouillons de commentaires non publiés sur cette demande dans $forge. Publiez-les ou supprimez-les d\'abord là-bas — envoyer cette revue les publierait aussi.';
  }

  @override
  String get rcSubmitDropTitle =>
      'Soumettre sans le commentaire en cours de rédaction ?';

  @override
  String get rcSubmitDropBody =>
      'Il ne fait pas encore partie de la revue et sera perdu. Ajoutez-le ou enregistrez-le d\'abord pour l\'envoyer avec les autres.';

  @override
  String get rcSubmitDropConfirm => 'Soumettre sans';

  @override
  String rcWhyTwoDot(String mode) {
    return 'Les commentaires de ligne se rédigent dans la vue « $mode » — celle qui montre le diff propre à la demande.';
  }

  @override
  String get cprTitlePr => 'Créer une pull request';

  @override
  String get cprTitleMr => 'Créer une merge request';

  @override
  String get cprTitleLabel => 'Titre';

  @override
  String get cprDescriptionLabel => 'Description';

  @override
  String get cprTargetHint => 'Branche cible';

  @override
  String get cprDraft => 'Créer en tant que brouillon';

  @override
  String cprPublishNote(String branch) {
    return '$branch n\'est pas encore sur origin. Elle y sera d\'abord poussée, puis configurée pour la suivre.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pousser d\'abord $count nouveaux commits',
      one: 'Pousser d\'abord $count nouveau commit',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Créer';

  @override
  String get cprPushAndCreate => 'Pousser et créer';

  @override
  String get cprOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String cprCreatedPr(int number) {
    return 'Pull request #$number créée';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Merge request !$number créée';
  }

  @override
  String get cprOpenReview => 'Revue';

  @override
  String get cprMaybeCreatedPr =>
      'Pas de réponse à temps — elle a peut-être été créée quand même. Vérifiez les pull requests avant de la recréer.';

  @override
  String get cprMaybeCreatedMr =>
      'Pas de réponse à temps — elle a peut-être été créée quand même. Vérifiez les merge requests avant de la recréer.';

  @override
  String actPushBranch(String branch) {
    return 'Pousser $branch';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'origin n\'a pas encore $count commits de $branch — la page de la demande ne montre que ce qu\'origin contient',
      one:
          'origin n\'a pas encore $count commit de $branch — la page de la demande ne montre que ce qu\'origin contient',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Pousser';

  @override
  String cprAccessUnknown(String forge) {
    return 'Impossible de vérifier les droits du jeton $forge : la page de la demande a été ouverte à la place';
  }

  @override
  String get cprOpenedInBrowser => 'Ouvert dans votre navigateur';

  @override
  String get cprHintOffPr =>
      'Pour créer des pull requests dans Mergelio, activez « Autoriser les actions sur la forge » dans Préférences → Identifiants.';

  @override
  String get cprHintOffMr =>
      'Pour créer des merge requests dans Mergelio, activez « Autoriser les actions sur la forge » dans Préférences → Identifiants.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Pour créer des pull requests dans Mergelio, ajoutez un jeton $forge dans Préférences → Identifiants.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Pour créer des merge requests dans Mergelio, ajoutez un jeton $forge dans Préférences → Identifiants.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Ce jeton est en lecture seule. Créer des pull requests dans Mergelio nécessite la portée « $scope ».';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Ce jeton est en lecture seule. Créer des merge requests dans Mergelio nécessite la portée « $scope ».';
  }

  @override
  String get ixClose => 'Fermer le ticket';

  @override
  String get ixReopen => 'Rouvrir le ticket';

  @override
  String get ixClosedDone => 'Ticket fermé';

  @override
  String get ixReopenedDone => 'Ticket rouvert';

  @override
  String get ixLabels => 'Libellés…';

  @override
  String ixLabelsTitle(int number) {
    return 'Libellés de #$number';
  }

  @override
  String get ixLabelsNone =>
      'Ce dépôt n\'a encore aucun libellé. Les libellés se créent sur la forge.';

  @override
  String get ixLabelsSave => 'Enregistrer';

  @override
  String get ixLabelsDone => 'Libellés mis à jour';

  @override
  String get ixNew => 'Nouveau ticket';

  @override
  String ixCreated(int number) {
    return 'Ticket #$number créé';
  }

  @override
  String get ixOpenIssue => 'Ouvrir';

  @override
  String get ixMaybeCreated =>
      'Pas de réponse à temps — il a peut-être été créé quand même. Vérifiez les tickets avant de le recréer.';

  @override
  String ixAccessUnknown(String forge) {
    return 'Impossible de vérifier les droits du jeton $forge : la page de nouveau ticket a été ouverte à la place';
  }

  @override
  String get ixHintOff =>
      'Pour créer des tickets dans Mergelio, activez « Autoriser les actions sur la forge » dans Préférences → Identifiants.';

  @override
  String ixHintNoToken(String forge) {
    return 'Pour créer des tickets dans Mergelio, ajoutez un jeton $forge dans Préférences → Identifiants.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Ce jeton est en lecture seule. Créer des tickets dans Mergelio nécessite la portée « $scope ».';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'Impossible d\'ouvrir la page de nouveau ticket dans votre navigateur';

  @override
  String get prefsTabAi => 'IA';

  @override
  String get aiOllamaTitle => 'Modèles locaux (Ollama)';

  @override
  String get aiOllamaEnable => 'Utiliser les modèles Ollama locaux';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio communique uniquement avec le serveur Ollama à l\'adresse ci-dessous. Rien n\'est contacté tant que cette option est désactivée.';

  @override
  String get aiOllamaAddress => 'Adresse du serveur';

  @override
  String get aiOllamaAddressInvalid =>
      'Saisissez une adresse http:// ou https:// sans nom d\'utilisateur ni mot de passe, par exemple http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Vérification…';

  @override
  String aiOllamaConnected(String version) {
    return 'Connecté — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama ne tourne pas à l\'adresse $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'Quelque chose a répondu à cette adresse, mais ce n\'est pas Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'Le serveur a répondu HTTP $code. Si Ollama est derrière un proxy, vérifiez qu\'il laisse passer les requêtes.';
  }

  @override
  String get aiOllamaRefresh => 'Vérifier à nouveau';

  @override
  String get aiOllamaModel => 'Modèle';

  @override
  String get aiOllamaNoModels =>
      'Aucun modèle téléchargé pour l\'instant. Exécutez « ollama pull <model> » dans un terminal, puis vérifiez à nouveau.';

  @override
  String get aiOllamaModelsFailed =>
      'Impossible de lister les modèles téléchargés';

  @override
  String get aiOllamaModelNone => 'Choisir un modèle';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model n\'est plus téléchargé sur ce serveur';
  }

  @override
  String get aiGenButton => 'Rédiger le message avec l\'IA';

  @override
  String get aiGenTitle => 'Rédaction du message de commit';

  @override
  String aiGenWorking(String model) {
    return '$model rédige le message…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Pour cela, vos modifications sont envoyées à $host.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'Aucun message n\'a été rédigé : $reason';
  }

  @override
  String get aiGenNothing => 'la réponse du modèle ne contenait aucun message';

  @override
  String get aiGenOwnTitle => 'Rédiger le message vous-même';

  @override
  String get aiGenOwnHint =>
      'Voici le message créé par git en joignant les commits squashés. Modifiez-le, ou gardez-le tel quel.';

  @override
  String get aiGenKeep => 'Garder le message de git';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Commit squashé $index sur $count : $subject';
  }

  @override
  String get rbAiSquash =>
      'Rédiger les messages des commits squashés avec l\'IA';

  @override
  String rbAiSquashHint(String model) {
    return 'Une fois le rebase terminé, $model rédige un nouveau message pour chaque commit créé par squash. Vous pouvez l\'annuler et rédiger le vôtre.';
  }

  @override
  String get aiMergeButton => 'Suggérer une fusion avec l\'IA';

  @override
  String get aiMergeAll => 'Tout suggérer avec l\'IA';

  @override
  String get aiMergeTitle => 'Fusion du conflit';

  @override
  String aiMergeWorking(String model) {
    return '$model fusionne le conflit…';
  }

  @override
  String get aiMergeSuggestion =>
      'Suggestion de l\'IA — vérifiez-la, puis utilisez-la ou modifiez-la. Rien n\'est résolu tant que vous ne l\'avez pas fait.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Conflit $index sur $count dans $path';
  }

  @override
  String get mergeLineByLine =>
      'Chaque ligne n\'a été modifiée que d\'un seul côté : le résultat est donc fusionné ligne par ligne à partir de la base. Vérifiez-le, puis utilisez-le.';

  @override
  String get aiMergeReplaceTitle => 'Remplacer votre modification ?';

  @override
  String get aiMergeReplaceBody =>
      'Le résultat de ce conflit contient vos modifications. Une nouvelle suggestion les remplacera.';

  @override
  String get aiMergeReplace => 'Remplacer';

  @override
  String get insTitle => 'Statistiques du dépôt';

  @override
  String get insPaletteOpen => 'Statistiques du dépôt…';

  @override
  String get insPeriodAll => 'Tout l\'historique';

  @override
  String get insPeriodYear => '12 derniers mois';

  @override
  String get insPeriodQuarter => '90 derniers jours';

  @override
  String get insPeriodMonth => '30 derniers jours';

  @override
  String get insStatCommits => 'Commits';

  @override
  String get insStatContributors => 'Contributeurs';

  @override
  String get insStatLines => 'Lignes modifiées';

  @override
  String get insStatFiles => 'Fichiers modifiés';

  @override
  String get insActivity => 'Activité des commits';

  @override
  String get insPerWeek => 'par semaine';

  @override
  String get insPerMonth => 'par mois';

  @override
  String get insPerYear => 'par an';

  @override
  String get insLoadFailed => 'Impossible de lire l\'historique.';

  @override
  String get insRetry => 'Réessayer';

  @override
  String insWeekOf(String date) {
    return 'Semaine du $date';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '$count commit',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'Contributeurs';

  @override
  String get insFiles => 'Fichiers les plus modifiés';

  @override
  String insShowAll(int count) {
    return 'Tout afficher ($count)';
  }

  @override
  String get insShowFewer => 'Afficher moins';

  @override
  String get insOnlyAuthor =>
      'Afficher uniquement le travail de cette personne';

  @override
  String get insShowEveryone => 'Afficher tout le monde';

  @override
  String get insEmpty => 'Aucun commit sur cette période.';

  @override
  String get insFootnote =>
      'Les commits de fusion ne sont pas comptés. Les dates sont celles où chaque modification a été écrite (date d\'auteur). Les noms suivent le .mailmap du dépôt.';

  @override
  String insTruncated(String count) {
    return 'Seuls les $count commits les plus récents sont comptés.';
  }
}
