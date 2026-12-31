// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get close => 'Cerrar';

  @override
  String get apply => 'Aplicar';

  @override
  String get import => 'Importar';

  @override
  String get export => 'Exportar';

  @override
  String get tooltipTerminal => 'Terminal (⌘`)';

  @override
  String get tooltipSearch => 'Buscar (⌘F)';

  @override
  String get tooltipPalette => 'Paleta de comandos (⌘K)';

  @override
  String get tooltipPreferences => 'Preferencias (⌘,)';

  @override
  String get tooltipProfiles => 'Perfiles';

  @override
  String get tooltipProjectFiles => 'Archivos del proyecto';

  @override
  String get tooltipHistory => 'Historial';

  @override
  String get opFetch => 'Fetch';

  @override
  String get opPull => 'Pull';

  @override
  String get opPullRebase => 'Pull (rebase)';

  @override
  String get opPush => 'Push';

  @override
  String get opPushOrigin => 'Push a origin';

  @override
  String get opForcePush => 'Push forzado (with lease)';

  @override
  String get opPushOptions => 'Push…';

  @override
  String get welcomeOpen => 'Abrir';

  @override
  String get welcomeRecents => 'Repositorios recientes';

  @override
  String get welcomeNoRecents => 'Aún no hay repositorios recientes';

  @override
  String get prefsTitle => 'Preferencias';

  @override
  String get prefsTabGeneral => 'General';

  @override
  String get prefsTabAppearance => 'Apariencia';

  @override
  String get prefsTabShortcuts => 'Atajos';

  @override
  String get prefsTabCredentials => 'Credenciales';

  @override
  String get prefsAutoFetch => 'Fetch automático';

  @override
  String get prefsFetchNotesWithFetch => 'Traer notas en cada fetch';

  @override
  String get prefsAutoFetchInterval => 'Intervalo de fetch automático';

  @override
  String get prefsConfirmDestructive => 'Confirmar acciones destructivas';

  @override
  String get prefsRestoreTabs => 'Restaurar pestañas al iniciar';

  @override
  String get prefsZoom => 'Zoom';

  @override
  String get prefsGroupStyle => 'Selector de grupos';

  @override
  String get prefsPullStrategy => 'Estrategia de pull';

  @override
  String get prefsPullAutostash => 'Autostash al hacer pull';

  @override
  String get prefsDateFormat => 'Formato de fecha';

  @override
  String get prefsGraphColumns => 'Columnas del gráfico';

  @override
  String get prefsCompactRows => 'Filas compactas';

  @override
  String get prefsLanguage => 'Idioma';

  @override
  String get prefsTheme => 'Tema';

  @override
  String get prefsAccent => 'Acento';

  @override
  String get prefsBranchColours => 'Colores de ramas';

  @override
  String get prefsResetColours => 'Restablecer colores';

  @override
  String get prefsSavedThemes => 'Temas guardados';

  @override
  String get prefsSaveCurrent => 'Guardar actual…';

  @override
  String get strategyMerge => 'merge';

  @override
  String get strategyRebase => 'rebase';

  @override
  String get dateMedium => 'media';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'corta';

  @override
  String get prefsClockFormat => 'Reloj';

  @override
  String get clock24 => '24 horas';

  @override
  String get clock12 => '12 horas';

  @override
  String get themeDark => 'oscuro';

  @override
  String get themeLight => 'claro';

  @override
  String get themeSystem => 'sistema';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get graphHistory => 'HISTORIAL';

  @override
  String get graphLoadingOlder => 'Cargando commits anteriores…';

  @override
  String get graphCompact => 'Compacto';

  @override
  String get filterHideMerges => 'Ocultar fusiones';

  @override
  String get filterHideTags => 'Ocultar etiquetas';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'En los diffs…';

  @override
  String get searchContentHelp =>
      'Commits que añadieron o eliminaron este texto';

  @override
  String get searchContentRegexHelp =>
      'Commits con una línea añadida o eliminada que coincide con esta expresión regular';

  @override
  String get searchRunning => 'Buscando…';

  @override
  String get searchNoMatches => 'Sin coincidencias';

  @override
  String get searchAuthorHelp =>
      'Nombre o correo, buscado en todo el historial';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hasta $count coincidencias más en el historial anterior — cargar más',
      one:
          'Hasta $count coincidencia más en el historial anterior — cargar más',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Fecha';

  @override
  String get filterDateHelp => 'Filtrar por la fecha de autoría del commit';

  @override
  String get filterDateAny => 'Cualquier fecha';

  @override
  String get filterDateWeek => 'Últimos 7 días';

  @override
  String get filterDateMonth => 'Últimos 30 días';

  @override
  String get filterDateYear => 'Últimos 12 meses';

  @override
  String get filterDateCustom => 'Rango personalizado…';

  @override
  String filterDateSince(String date) {
    return 'Desde $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'Hasta $date';
  }

  @override
  String get menuCheckout => 'Hacer checkout de este commit';

  @override
  String get menuCreateBranch => 'Crear rama aquí';

  @override
  String get menuCreateTag => 'Crear etiqueta aquí';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'Revertir';

  @override
  String get menuRebaseHere => 'Hacer rebase hasta aquí…';

  @override
  String get menuCreateFixup => 'Preparar fixup para este commit';

  @override
  String get menuResetMixed => 'Hacer reset aquí (--mixed)';

  @override
  String get menuResetHard => 'Hacer reset aquí (--hard)';

  @override
  String get menuEditMessage => 'Editar mensaje…';

  @override
  String get menuSplitCommit => 'Dividir commit…';

  @override
  String get menuCopySummary => 'Copiar resumen';

  @override
  String get menuCopyDescription => 'Copiar descripción';

  @override
  String get menuCopyMessage => 'Copiar mensaje';

  @override
  String get menuCopySha => 'Copiar SHA';

  @override
  String get menuMarkCompare => 'Marcar para comparar';

  @override
  String get menuClearCompareMark => 'Quitar marca de comparación';

  @override
  String menuCompareWith(String ref) {
    return 'Comparar con $ref';
  }

  @override
  String get rewordTitle => 'Editar mensaje del commit';

  @override
  String get commitMessageUnreadable =>
      'No se pudo leer el mensaje de este commit';

  @override
  String get rewordPushedTitle => '¿Reescribir un commit ya enviado?';

  @override
  String rewordPushedBody(String branches) {
    return 'Este commit ya está en $branches. Cambiar su mensaje reescribe el historial, así que la rama necesitará un push forzado y quien la haya traído tendrá que hacer reset.';
  }

  @override
  String get rewordPushedConfirm => 'Reescribir de todos modos';

  @override
  String splitPushedBody(String branches) {
    return 'Este commit ya está en $branches. Dividirlo reescribe el historial, así que la rama necesitará un push forzado y quien la haya traído tendrá que hacer reset.';
  }

  @override
  String get mergeResolveConflicts => 'Resolver conflictos';

  @override
  String get mergeRebase => 'Rebase';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Revertir $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Fusionar $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Fusionar $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total resueltos';
  }

  @override
  String get mergeNextUnresolved => 'Siguiente sin resolver';

  @override
  String get mergeAbort => 'Abortar';

  @override
  String get mergeResolve => 'Resolver';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Commit $sha de $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'Cambios del árbol de trabajo';

  @override
  String get a11yCommitGraph => 'Gráfico del historial de commits';

  @override
  String get shellAddRepository => 'Añadir repositorio';

  @override
  String get shellOpenRepoMenu => 'Abrir…';

  @override
  String get shellCloneRepoMenu => 'Clonar…';

  @override
  String get shellCreateRepoMenu => 'Crear…';

  @override
  String get shellOpenRecentMenu => 'Abrir reciente';

  @override
  String get shellRepoGroup => 'Grupo de repositorios';

  @override
  String get shellAllGroups => 'Todos';

  @override
  String get shellNewGroup => 'Nuevo grupo';

  @override
  String get shellNewGroupMenu => 'Nuevo grupo…';

  @override
  String get shellGroupName => 'Nombre del grupo';

  @override
  String get shellRenameGroup => 'Renombrar grupo';

  @override
  String get shellRenameMenu => 'Renombrar…';

  @override
  String get shellRenameGroupMenu => 'Renombrar grupo…';

  @override
  String get shellDeleteGroupTitle => '¿Eliminar grupo?';

  @override
  String get shellDeleteGroupMenu => 'Eliminar grupo…';

  @override
  String shellDeleteGroupBody(String name) {
    return '\"$name\" se quita del selector. Sus repositorios siguen abiertos, sin grupo.';
  }

  @override
  String get shellCloseTab => 'Cerrar pestaña';

  @override
  String get shellCloseOthers => 'Cerrar las demás';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Quitar de $name';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Mover a $name';
  }

  @override
  String get tabWorktree => 'Worktree';

  @override
  String tabWorktreeOf(String parent) {
    return 'Worktree de $parent';
  }

  @override
  String get wtAdd => 'Añadir worktree';

  @override
  String get wtLocation => 'Ubicación';

  @override
  String get wtBrowse => 'Examinar…';

  @override
  String get wtNewBranch => 'Nueva rama';

  @override
  String get wtFrom => 'desde';

  @override
  String get wtExistingBranch => 'Rama existente';

  @override
  String get wtDetachedAt => 'Desacoplado en';

  @override
  String wtHeldBy(String name) {
    return '— en $name';
  }

  @override
  String get wtBranchExists => 'Esa rama ya existe';

  @override
  String get wtDirNotEmpty => 'Ese directorio no está vacío';

  @override
  String get wtSubmodulesNote =>
      'Los submódulos no se extraen en un worktree nuevo; inicialízalos allí tú mismo.';

  @override
  String get wtOpenInNewTab => 'Abrir en una pestaña nueva';

  @override
  String get wtRemoveTitle => '¿Quitar worktree?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Rama actual: $branch';
  }

  @override
  String get wtDirDeleted => 'Se eliminará el directorio.';

  @override
  String get wtRemove => 'Quitar';

  @override
  String get wtHasChangesTitle => 'El worktree tiene cambios';

  @override
  String get wtForcingDiscards => 'Forzar descarta esos cambios.';

  @override
  String get wtForceRemove => 'Forzar eliminación';

  @override
  String get wtMoveTitle => 'Mover worktree';

  @override
  String get wtAlreadyThere => 'Ya está en esa ubicación';

  @override
  String wtNewLocationFor(String name) {
    return 'Nueva ubicación para $name';
  }

  @override
  String get wtMove => 'Mover';

  @override
  String get wtAlreadyCheckedOut => 'Ya está extraída';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch está extraída en el worktree de';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Hacer checkout de todos modos pone la rama en dos sitios a la vez; los commits hechos en uno dejan atrás al otro.';

  @override
  String get wtCheckoutAnyway => 'Hacer checkout de todos modos';

  @override
  String get wtOpenWorktree => 'Abrir worktree';

  @override
  String get wtPruneTitle => 'Podar worktrees obsoletos';

  @override
  String get wtNothingToPrune => 'No hay nada que podar.';

  @override
  String get wtEntriesWillBeRemoved => 'Se quitarán estas entradas:';

  @override
  String get wtPrune => 'Podar';

  @override
  String get sbRepository => 'Repositorio';

  @override
  String get sbCollapse => 'Contraer';

  @override
  String get sbCouldNotRead => 'No se pudo leer el repositorio';

  @override
  String get sbRetry => 'Reintentar';

  @override
  String get sbBranches => 'Ramas';

  @override
  String get sbNoBranches => 'No hay ramas';

  @override
  String get sbRemotes => 'Remotos';

  @override
  String get sbNoRemotes => 'No hay remotos';

  @override
  String get sbTags => 'Etiquetas';

  @override
  String get sbNoTags => 'No hay etiquetas';

  @override
  String get sbStashes => 'Stashes';

  @override
  String get sbNoStashes => 'No hay stashes';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'No hay entradas en el reflog';

  @override
  String get sbCopySha => 'Copiar SHA';

  @override
  String get sbReflogFailed => 'No se pudo leer el reflog';

  @override
  String sbReflogTruncated(int count) {
    return 'Mostrando las primeras $count entradas';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return '¿Hacer checkout de $sha?';
  }

  @override
  String get sbReflogDetachBody =>
      'Deja HEAD desacoplado en este commit. Ninguna rama se mueve, así que puedes volver a la rama en la que estabas en cualquier momento.';

  @override
  String get sbReflogDetach => 'Hacer checkout';

  @override
  String get sbReflogFilter => 'Filtrar entradas';

  @override
  String get sbReflogNoMatches => 'No hay entradas que coincidan';

  @override
  String get sbBranchFilter => 'Filtrar ramas';

  @override
  String get sbBranchNoMatches => 'No hay ramas que coincidan';

  @override
  String get sbClearFilter => 'Borrar filtro';

  @override
  String get grfHide => 'Ocultar en el gráfico';

  @override
  String get grfShow => 'Mostrar en el gráfico';

  @override
  String get grfSolo => 'Aislar en el gráfico';

  @override
  String get grfUnsolo => 'Dejar de aislar';

  @override
  String get grfHiddenMark => 'Oculta en el gráfico';

  @override
  String get grfSoloMark => 'Aislada en el gráfico';

  @override
  String grfBarSolo(String names) {
    return 'El gráfico solo muestra $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ramas ocultas en el gráfico',
      one: '$count rama oculta en el gráfico',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Mostrar todo';

  @override
  String get sbSubmodules => 'Submódulos';

  @override
  String get sbNoSubmodules => 'No hay submódulos';

  @override
  String get sbAddRemoteRow => 'Añadir remoto…';

  @override
  String get sbAddRemoteTitle => 'Añadir remoto';

  @override
  String get sbAdd => 'Añadir';

  @override
  String get sbAddSubmoduleRow => 'Añadir submódulo…';

  @override
  String get sbPop => 'Pop';

  @override
  String get sbInit => 'Inicializar';

  @override
  String get sbUpdate => 'Actualizar';

  @override
  String get sbUpdateToRemote => 'Actualizar al remoto';

  @override
  String get sbSync => 'Sincronizar';

  @override
  String get sbDeinit => 'Desinicializar';

  @override
  String get sbReset => 'Reset';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return '¿Hacer reset de $branch a $upstream?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se eliminarán $count commits sin enviar de $branch. Se puede deshacer.',
      one:
          'Se eliminará $count commit sin enviar de $branch. Se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch se moverá a $upstream. Se puede deshacer.';
  }

  @override
  String get sbCheckout => 'Hacer checkout';

  @override
  String get sbMergeIntoCurrent => 'Fusionar en la actual';

  @override
  String get sbRebaseOntoCurrent => 'Hacer rebase sobre la actual';

  @override
  String get sbCompareWithCurrent => 'Comparar con la actual';

  @override
  String get sbSetUpstreamItem => 'Establecer upstream…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Establecer upstream de $branch';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'p. ej. origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Hacer reset al remoto…';

  @override
  String get sbRenameItem => 'Renombrar…';

  @override
  String get sbRenameBranchTitle => 'Renombrar rama';

  @override
  String get sbDeleteBranch => 'Eliminar rama';

  @override
  String sbDeleteBranchTitle(String branch) {
    return '¿Eliminar $branch?';
  }

  @override
  String get sbDeleteBranchBody =>
      'Se eliminará la referencia de la rama. Se puede deshacer.';

  @override
  String get sbDeleteBranchAndRemote => 'Eliminar rama y remota…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return '¿Eliminar $branch y $upstream?';
  }

  @override
  String get sbDeleteBothBody =>
      'La rama se eliminará aquí y en el remoto. Solo se puede deshacer la parte local.';

  @override
  String get sbDeleteBoth => 'Eliminar ambas';

  @override
  String sbCheckedOutIn(String name) {
    return 'Extraída en $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return 'Fusionar «$source» en «$target»';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Hacer rebase de «$source» sobre «$target»';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Avance rápido de «$target» a «$source»';
  }

  @override
  String bdMoveHere(String source, String target) {
    return 'Mover «$source» a «$target»';
  }

  @override
  String bdResetSoft(String source, String target) {
    return 'Reset de «$source» a «$target» (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return 'Reset de «$source» a «$target» (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return 'Reset de «$source» a «$target» (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Cherry-pick de «$target» sobre «$source»';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Cambia a «$target» y fusiona «$source» en ella.';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Cambia a «$source» y vuelve a aplicar sus commits sobre «$target».';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Avanza «$target» hasta «$source». No se crea ningún commit nuevo.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Apunta «$source» a «$target» sin cambiar a ella. Los commits que solo tenía «$source» pueden quedar inalcanzables; deshacer la devuelve a su sitio.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Mueve «$source» a «$target». Los cambios de los commits que deja atrás siguen preparados.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Mueve «$source» a «$target». Los cambios de los commits que deja atrás siguen en el árbol de trabajo, sin preparar.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Mueve «$source» a «$target» y descarta los commits que deja atrás. El trabajo sin confirmar se guarda antes en un stash.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Cambia a «$source» y aplica el commit «$target» encima.';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Clic para ver su punta · doble clic para cambiar a $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Clic para ver su punta · doble clic para hacer checkout de $name';
  }

  @override
  String get sbHasLocalBranch => 'Tiene una rama local';

  @override
  String sbSwitchTo(String branch) {
    return 'Cambiar a $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return 'Hacer checkout de $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return 'Fusionar $name en la actual';
  }

  @override
  String sbResetToThis(String branch) {
    return 'Hacer reset de $branch a esta';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'La rama se eliminará en $remote. Cualquier rama local con el mismo nombre se mantiene. Esto no se puede deshacer.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return 'Eliminar $name…';
  }

  @override
  String sbFetchRemote(String remote) {
    return 'Fetch de $remote';
  }

  @override
  String get sbPrune => 'Podar';

  @override
  String get sbCopyUrl => 'Copiar URL';

  @override
  String get sbEditRemoteTitle => 'Editar remoto';

  @override
  String get sbEditRemoteItem => 'Editar remoto…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return '¿Quitar el remoto $remote?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Sus ramas de seguimiento remoto se van con él. Deshacer restaura el remoto; haz fetch para recuperar las ramas.';

  @override
  String get sbRemove => 'Quitar';

  @override
  String get sbRemoveRemoteItem => 'Quitar remoto…';

  @override
  String get sbPushTag => 'Push de la etiqueta';

  @override
  String get sbDeleteRemoteTag => 'Eliminar etiqueta en el remoto…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return '¿Eliminar la etiqueta $tag en $remote?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'La etiqueta se elimina del remoto. La etiqueta local se mantiene y esto no se puede deshacer.';

  @override
  String get sbCopyName => 'Copiar nombre';

  @override
  String sbCopyNamed(String name) {
    return 'Copiar «$name»';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return '¿Eliminar la etiqueta $tag?';
  }

  @override
  String get sbDeleteTagBody =>
      'La etiqueta se eliminará localmente. Se puede deshacer.';

  @override
  String get sbDeleteTag => 'Eliminar etiqueta';

  @override
  String get sbRenameTagTitle => 'Renombrar etiqueta';

  @override
  String get sbCheckoutDetached => 'Checkout (HEAD desacoplado)';

  @override
  String get sbCreateBranchFromTag => 'Crear rama desde la etiqueta…';

  @override
  String sbDropStashTitle(String ref) {
    return '¿Eliminar $ref?';
  }

  @override
  String get sbDropStashBody =>
      'Se eliminará el stash. Un aviso con Deshacer te permite restaurarlo.';

  @override
  String get sbDrop => 'Eliminar';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return '¿Quitar $name?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'El submódulo en $path se desinicializará y se quitará de .gitmodules. Esto no se puede deshacer.';
  }

  @override
  String get discard => 'Descartar';

  @override
  String get create => 'Crear';

  @override
  String get edit => 'Editar';

  @override
  String get rename => 'Renombrar';

  @override
  String get commonUnsavedChanges => 'Cambios sin guardar';

  @override
  String get commonFileChangedOnDisk => 'El archivo cambió en el disco';

  @override
  String get commonOverwrite => 'Sobrescribir';

  @override
  String get diffDiscardEditsTitle => '¿Descartar ediciones?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'Lo que escribiste aquí no se ha escrito en $path.';
  }

  @override
  String get diffSelectAll => 'Seleccionar todo';

  @override
  String diffDiscardFileTitle(String path) {
    return '¿Descartar $path?';
  }

  @override
  String get diffDiscardFileBody =>
      'Esto elimina el archivo sin seguimiento. Puedes deshacerlo.';

  @override
  String get filesEditor => 'Editor';

  @override
  String filesClosePath(String path) {
    return 'Cerrar $path';
  }

  @override
  String get filesName => 'Nombre';

  @override
  String get filesRenameTitle => 'Renombrar';

  @override
  String get filesNewName => 'Nuevo nombre';

  @override
  String filesDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return '¿Descartar los cambios de $name?';
  }

  @override
  String get filesRefresh => 'Actualizar';

  @override
  String get filesCollapse => 'Contraer';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar también $count archivos sin seguimiento',
      one: 'Eliminar también $count archivo sin seguimiento',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => '¿Descartar fragmento?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Descartar $count líneas?',
      one: '¿Descartar $count línea?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Esto quita los cambios seleccionados del árbol de trabajo. Puedes deshacerlo.';

  @override
  String get bbOpenRepoFirst => 'Abre primero un repositorio';

  @override
  String get bbOperationRunning => 'Ya hay una operación en curso';

  @override
  String get bbNoRemote => 'No hay ningún remoto configurado';

  @override
  String bbUndoLabelled(String label) {
    return 'Deshacer $label (⌘Z)';
  }

  @override
  String get bbUndo => 'Deshacer (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return 'Rehacer $label (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Rehacer (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Fetch de origin';

  @override
  String get bbFetchAllRemotes => 'Fetch de todos los remotos';

  @override
  String get bbPullAllRemotes => 'Pull (todos los remotos)';

  @override
  String get bbPullFfOnly => 'Pull (solo avance rápido)';

  @override
  String get bbPullMerge => 'Pull (merge)';

  @override
  String get bbForcePushTitle => '¿Push forzado?';

  @override
  String get bbForcePushBody =>
      'Esto sobrescribe la rama remota con tu historial local (usando --force-with-lease, que aun así se niega si el remoto se movió de forma inesperada).';

  @override
  String get bbForcePush => 'Push forzado';

  @override
  String get bbBranch => 'Rama';

  @override
  String get bbMerge => 'Fusionar';

  @override
  String get bbStash => 'Stash';

  @override
  String get sbarNoProfile => 'Sin perfil';

  @override
  String get sbarNoRepository => 'Sin repositorio';

  @override
  String get sbarDark => 'Oscuro';

  @override
  String get sbarLight => 'Claro';

  @override
  String sbarCancelBusy(String label) {
    return 'Cancelar $label';
  }

  @override
  String get tbComingLater => 'Disponible en una fase posterior';

  @override
  String get tbTerminal => 'Terminal';

  @override
  String get tbGlobalSearch => 'Búsqueda global';

  @override
  String get tbCommandPalette => 'Paleta de comandos';

  @override
  String get railExpand => 'Expandir';

  @override
  String gaCheckoutBranch(String name) {
    return 'Checkout: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'Ir a: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'hace un momento';

  @override
  String rmcMinutesAgo(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String rmcHoursAgo(int hours) {
    return 'hace $hours h';
  }

  @override
  String rmcDaysAgo(int days) {
    return 'hace $days d';
  }

  @override
  String get rmcNotFetched => 'Este repositorio aún no ha hecho fetch.';

  @override
  String rmcLastFetched(String age) {
    return 'Último fetch $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return '¿Fusionar desde $remote?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source es una rama de seguimiento remoto. Solo está tan al día como el último fetch de $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Fusionar tal cual';

  @override
  String get rmcFetchAndMerge => 'Fetch y fusionar';

  @override
  String get ropCreateBranchTitle => 'Crear rama';

  @override
  String get ropCurrentBranch => 'rama actual';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'Fusionar en $branch';
  }

  @override
  String get ropCreateTagTitle => 'Crear etiqueta';

  @override
  String get ropTagName => 'Nombre de la etiqueta';

  @override
  String get ropType => 'Tipo';

  @override
  String get ropTagMessage => 'Mensaje de la etiqueta';

  @override
  String get ropTagLightweight => 'ligera';

  @override
  String get ropTagAnnotated => 'anotada';

  @override
  String get ropTagSign => 'Firmar etiqueta';

  @override
  String get ropTagSigningKey => 'Clave de firma';

  @override
  String get ropTagDefaultKey => 'Clave predeterminada';

  @override
  String get ropPushTitle => 'Push';

  @override
  String get ropPushRemote => 'Remoto';

  @override
  String get ropPushTags => 'Hacer push también de todas las etiquetas';

  @override
  String get ropPushNotes => 'Hacer push también de las notas';

  @override
  String get ropPushForce => 'Forzar (with lease)';

  @override
  String get ropPushNoRemotes =>
      'Este repositorio no tiene remotos. Añade uno antes de hacer push.';

  @override
  String get ropStashChangesTitle => 'Guardar cambios en un stash';

  @override
  String get ropBranchName => 'Nombre de la rama';

  @override
  String get ropStartFrom => 'Empezar desde';

  @override
  String get ropCheckoutAfterCreating => 'Hacer checkout tras crearla';

  @override
  String get ropNoOtherBranches => 'No hay otras ramas que fusionar.';

  @override
  String get ropBranchToMerge => 'Rama que fusionar';

  @override
  String get ropMerge => 'Fusionar';

  @override
  String get ropSquash => 'Squash (preparar, sin confirmar)';

  @override
  String get ropNoCommit => 'Preparar la fusión, sin confirmar';

  @override
  String get ropFavorLabel => 'Si ambos lados cambiaron las mismas líneas';

  @override
  String get ropFavorAsk => 'Preguntar';

  @override
  String get ropFavorOurs => 'Nuestros';

  @override
  String get ropFavorTheirs => 'Suyos';

  @override
  String get ropMessageOptional => 'Mensaje (opcional)';

  @override
  String get ropOnlyStaged => 'Solo cambios preparados';

  @override
  String get ropStash => 'Stash';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Revertir la fusión $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-pick de la fusión $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Una fusión unió dos líneas del historial, así que git necesita saber cuál conservar. Se deshacen los cambios que llegaron del otro padre.';

  @override
  String get ropMainlineCherryPickBody =>
      'Una fusión no tiene un único conjunto de cambios que reaplicar, así que git necesita un padre con el que compararla. Se aplican los cambios que llegaron del otro padre.';

  @override
  String ropMainlineParent(int n) {
    return 'Padre $n';
  }

  @override
  String get ropMainlineParentFirst => 'la rama en la que se fusionó';

  @override
  String get ropMainlineParentOther => 'la rama fusionada';

  @override
  String get shellPrevOpUnfinished =>
      'Puede que una operación anterior no haya terminado';

  @override
  String get wtpChanges => 'CAMBIOS';

  @override
  String get wtpDiscardAll => 'Descartar todos los cambios';

  @override
  String get repoRefresh => 'Actualizar';

  @override
  String get repoRefreshTooltip => 'Actualizar (⌘R)';

  @override
  String get wtpUnstaged => 'SIN PREPARAR';

  @override
  String get wtpStageAll => 'Preparar todo';

  @override
  String get wtpStaged => 'PREPARADOS';

  @override
  String get wtpUnstageAll => 'Quitar todo de preparados';

  @override
  String wtpAbortTitle(String name) {
    return '¿Abortar $name?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'Se descarta la resolución preparada y el repositorio vuelve a donde empezó $name.';
  }

  @override
  String get wtpAbort => 'Abortar';

  @override
  String wtpOpPausedBody(String name) {
    return 'Hay un $name en pausa. Revisa los archivos preparados y después continúalo.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Hay una fusión abierta. Revisa los archivos preparados y después confírmala.';

  @override
  String get wtpBreakPausedBody =>
      'El rebase está en pausa en un break. Echa un vistazo, confirma o enmienda si quieres, y después continúalo.';

  @override
  String get wtpRewordRejectedBody =>
      'El rebase está en pausa: se rechazó el nuevo mensaje de un commit, normalmente por un hook de commit. Enmienda el mensaje tú mismo o continúa para conservar el anterior.';

  @override
  String get wtpSplitPausedBody =>
      'El rebase está en pausa en un commit para editar. Al dividirlo, sus cambios vuelven al árbol de trabajo, sin preparar: prepáralos y confírmalos en tantas partes como quieras y después continúa.';

  @override
  String wtpExecFailedBody(String command) {
    return 'Falló el paso exec `$command`. Corrige el problema y confirma la corrección; después continúa — el comando no se vuelve a ejecutar.';
  }

  @override
  String get wtpShowOutput => 'Mostrar salida';

  @override
  String get wtpHideOutput => 'Ocultar salida';

  @override
  String wtpContinueOp(String name) {
    return 'Continuar $name';
  }

  @override
  String get wtpTreeClean => 'Árbol de trabajo limpio';

  @override
  String get wtpNothingToCommit => 'Nada que confirmar';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Historial del archivo';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'Restaurar esta versión';

  @override
  String get rfvRestoreParentVersion =>
      'Restaurar la versión anterior a este commit';

  @override
  String get wtpDiscardChanges => 'Descartar cambios';

  @override
  String get wtpFinishOpFirst => 'Termina primero la operación';

  @override
  String get wtpFinishOpBody =>
      'Continúala o abórtala arriba; confirmar aquí dejaría a medias el resto de la secuencia.';

  @override
  String get wtpMessageEmpty => 'El mensaje del commit está vacío';

  @override
  String get wtpNothingStaged => 'No hay nada preparado para confirmar';

  @override
  String get wtpCommitted => 'Confirmado';

  @override
  String get wtpCommitFailed => 'Error al confirmar';

  @override
  String get wtpSummary => 'Resumen';

  @override
  String get wtpDescription => 'Descripción';

  @override
  String get wtpCoauthorsHint =>
      'Coautores: Nombre <correo>, Nombre2 <correo2>';

  @override
  String get wtpAmend => 'Enmendar';

  @override
  String get wtpSign => 'Firmar';

  @override
  String get wtpTrailers => 'Trailers';

  @override
  String get wtpSignoff => 'Sign-off';

  @override
  String get wtpSignoffTip =>
      'Añadir un trailer Signed-off-by con la identidad que confirma';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Opciones del editor de mensajes';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Límite del asunto: $limit';
  }

  @override
  String get wtpEditTemplate => 'Plantilla de mensaje…';

  @override
  String wtpWrapDescription(int width) {
    return 'Ajustar la descripción a $width columnas';
  }

  @override
  String get wtpRecentMessages => 'Mensajes recientes';

  @override
  String get wtpNoRecent => 'No hay mensajes recientes';

  @override
  String get wtpScopeHint => 'ámbito';

  @override
  String get wtpTypeNone => 'sin tipo';

  @override
  String get wtpBreaking => 'Incompatible';

  @override
  String get wtpBreakingTip => 'Marca el asunto con ! como cambio incompatible';

  @override
  String get wtpTemplateUntouched => 'Edita primero la plantilla';

  @override
  String get wtpTemplateUntouchedBody =>
      'El mensaje sigue siendo exactamente la plantilla.';

  @override
  String get wtpTemplateTitle => 'Plantilla de mensaje';

  @override
  String wtpTemplateBody(String char) {
    return 'Sirve de inicio para cada nuevo mensaje de commit en este repositorio. Las líneas que empiezan por $char son orientativas y no se incluyen en el commit. Déjala vacía para usar commit.template de git o un .gitmessage en la raíz del repositorio.';
  }

  @override
  String get wtpTemplateClear => 'Borrar';

  @override
  String get wtpCommit => 'Confirmar';

  @override
  String get wtpDiscardAllTitle => '¿Descartar todos los cambios?';

  @override
  String get wtpDiscardAllBody =>
      'Esto devuelve cada archivo con seguimiento a su estado confirmado y elimina los cambios preparados y sin preparar. Puedes deshacerlo.';

  @override
  String wtpDiscardFileTitle(String path) {
    return '¿Descartar los cambios de $path?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Esto devuelve el archivo a su estado confirmado y elimina los cambios preparados y sin preparar. Puedes deshacerlo.';

  @override
  String get wtsWorktrees => 'Worktrees';

  @override
  String get wtsNoWorktrees => 'No hay worktrees';

  @override
  String get wtsPruneMenu => 'Podar worktrees obsoletos…';

  @override
  String wtsLockTitle(String name) {
    return 'Bloquear $name';
  }

  @override
  String get wtsReasonOptional => 'Motivo (opcional)';

  @override
  String get wtsLock => 'Bloquear';

  @override
  String get wtsLocked => 'Bloqueado';

  @override
  String get wtsPrunable => 'Se puede podar';

  @override
  String get wtsOpenInTab => 'Abrir en pestaña';

  @override
  String get wtsRevealInFinder => 'Mostrar en Finder';

  @override
  String get wtsMoveMenu => 'Mover…';

  @override
  String get wtsUnlock => 'Desbloquear';

  @override
  String get wtsLockMenu => 'Bloquear…';

  @override
  String get wtsRemoveMenu => 'Quitar…';

  @override
  String get cdCommit => 'COMMIT';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Autor';

  @override
  String get cdDate => 'Fecha';

  @override
  String get cdTagger => 'Autor de la etiqueta';

  @override
  String get cdTagUnreadable => 'No se pudo leer esta etiqueta';

  @override
  String get cdParent => 'Padre';

  @override
  String get cdCoauthored => 'Coautoría';

  @override
  String get cdChangedFiles => 'ARCHIVOS MODIFICADOS';

  @override
  String get cdCouldNotRead => 'No se pudieron leer los cambios';

  @override
  String get cdNoChanges => 'Sin cambios';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'COMPARAR';

  @override
  String get cmpSwap => 'Intercambiar lados';

  @override
  String get cmpNoDifferences => 'Sin diferencias';

  @override
  String get cmpCouldNotRead => 'No se pudo leer la comparación';

  @override
  String get asdTitle => 'Añadir submódulo';

  @override
  String get asdRepoUrl => 'URL del repositorio';

  @override
  String get asdPath => 'Ruta';

  @override
  String get asdPathHint => 'carpeta en este repositorio';

  @override
  String get asdBranchOptional => 'Rama (opcional)';

  @override
  String get asdBranchHint => 'seguir una rama';

  @override
  String get rdName => 'Nombre';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return '¿Hacer reset de $branch a $target?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'Esto mueve la rama local $branch a $target y descarta los commits que no estén en el remoto. Los cambios sin confirmar se guardan en un stash (se puede deshacer).';
  }

  @override
  String get bsResetAndSwitch => 'Reset y cambiar';

  @override
  String get wvChanges => 'Cambios';

  @override
  String get wvChangesSub => 'Árbol de trabajo · preparación · commit';

  @override
  String get rdlgCloneTitle => 'Clonar repositorio';

  @override
  String get rdlgCreateTitle => 'Crear repositorio';

  @override
  String get rdlgFolderName => 'Nombre de la carpeta';

  @override
  String get rdlgFolderHint => 'derivado de la URL';

  @override
  String get rdlgDestFolder => 'Carpeta de destino';

  @override
  String get rdlgCloning => 'Clonando…';

  @override
  String get rdlgClone => 'Clonar';

  @override
  String get rdlgRepoName => 'Nombre del repositorio';

  @override
  String get rdlgParentFolder => 'Carpeta superior';

  @override
  String get rdlgDefaultBranch => 'Rama predeterminada';

  @override
  String get rdlgInitReadme => 'Inicializar con README.md';

  @override
  String get rdlgAddGitignore => 'Añadir un .gitignore vacío';

  @override
  String get rdlgCreating => 'Creando…';

  @override
  String get rdlgChooseFolder => 'Elegir una carpeta…';

  @override
  String get rdlgBrowse => 'Examinar';

  @override
  String get welTitle => 'Te damos la bienvenida a Mergelio';

  @override
  String get welSubtitle => 'Cliente visual de Git gratuito. Para empezar:';

  @override
  String get welCloneSub => 'Desde una URL (HTTPS/SSH) a una carpeta';

  @override
  String get welCreateSub => 'Nuevo repositorio local con README/.gitignore';

  @override
  String get welOpenTitle => 'Abrir repositorio';

  @override
  String get welOpenSub => 'Elige una carpeta existente con .git';

  @override
  String get welUnpin => 'Desanclar';

  @override
  String get welPin => 'Anclar';

  @override
  String get welRemoveRecent => 'Quitar de recientes';

  @override
  String get welNotARepo => 'No es un repositorio git';

  @override
  String get welGitUnavailable => 'No se puede ejecutar Git';

  @override
  String get gvSearchCommits => 'Buscar commits…';

  @override
  String get gvAuthorFilter => 'Autor…';

  @override
  String get gvPrevMatch => 'Anterior (⇧N)';

  @override
  String get gvNextMatch => 'Siguiente (N)';

  @override
  String get gvCloseSearch => 'Cerrar (Esc)';

  @override
  String get gvColumns => 'Columnas';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cambios sin confirmar · $count archivos',
      one: 'Cambios sin confirmar · $count archivo',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle =>
      'No se puede hacer rebase sobre este commit';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'Los commits por encima de $sha incluyen una fusión, que un rebase aplanaría.';
  }

  @override
  String get gvNothingToRebaseTitle => 'No hay nada para hacer rebase';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha ya forma parte de esta rama y el plan no cambia nada.';
  }

  @override
  String gvResetTitle(String sha) {
    return '¿Hacer reset a $sha?';
  }

  @override
  String get gvResetBody =>
      'Mueve la rama actual a este commit y descarta todos los cambios sin confirmar. Esto no se puede deshacer desde el disco.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return '¿Hacer reset a $sha?';
  }

  @override
  String get gvResetMixedBody =>
      'Mueve la rama actual a este commit y conserva los cambios como ediciones sin preparar en el árbol de trabajo. Se puede deshacer.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Rama';

  @override
  String get cpTypeCommand => 'Escribe un comando…';

  @override
  String get termClose => 'Cerrar terminal (⌘`)';

  @override
  String get fiHistory => 'Historial';

  @override
  String get fiCouldNotLoad => 'No se pudo cargar el historial';

  @override
  String get fiCouldNotBlame => 'No se pudo obtener el blame de este archivo';

  @override
  String get forgePullRequests => 'Pull requests';

  @override
  String get forgeNoPullRequests => 'No hay pull requests abiertos';

  @override
  String get forgeMergeRequests => 'Merge requests';

  @override
  String get forgeNoMergeRequests => 'No hay merge requests abiertos';

  @override
  String get forgeIssues => 'Issues';

  @override
  String get forgeNoIssues => 'No hay issues abiertos';

  @override
  String get forgeRefresh => 'Actualizar';

  @override
  String get forgeCouldNotOpenPr =>
      'No se pudo abrir el pull request en el navegador';

  @override
  String get forgeCouldNotOpenMr =>
      'No se pudo abrir el merge request en el navegador';

  @override
  String get forgeCouldNotOpenIssue =>
      'No se pudo abrir el issue en el navegador';

  @override
  String get forgeOpenInBrowser => 'Abrir en el navegador';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Hacer checkout local como $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return 'Actualizar $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return '¿Reemplazar $branch?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch tiene $count commits que la solicitud ya no tiene — se hizo un push forzado o un rebase, o los commits se hicieron aquí. Reemplazar mueve $branch a la punta de la solicitud. Deshacer la devuelve a su sitio.',
      one:
          '$branch tiene 1 commit que la solicitud ya no tiene — se hizo un push forzado o un rebase, o el commit se hizo aquí. Reemplazar mueve $branch a la punta de la solicitud. Deshacer la devuelve a su sitio.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Reemplazar';

  @override
  String get forgeCreatePr => 'Crear pull request…';

  @override
  String get forgeCreateMr => 'Crear merge request…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'No se pudo abrir en el navegador la página de nuevo pull request';

  @override
  String get forgeCouldNotOpenNewMr =>
      'No se pudo abrir en el navegador la página de nuevo merge request';

  @override
  String forgePushBeforePr(String branch) {
    return 'Haz primero push de $branch a origin y después crea el pull request.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Haz primero push de $branch a origin y después crea el merge request.';
  }

  @override
  String get forgeConnectHint =>
      'Sin token: sin actualización automática, 60 solicitudes por hora. Conéctate en Preferencias → Credenciales.';

  @override
  String get forgeConnectHintGitlab =>
      'Sin token: sin actualización automática y con un límite de solicitudes compartido más bajo. Conéctate en Preferencias → Credenciales.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Sin token: sin actualización automática y solo lo que este servidor permita a usuarios anónimos. Conéctate en Preferencias → Credenciales.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge rechazó el token guardado. Vuelve a conectarte en Preferencias.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return 'Se alcanzó el límite de solicitudes de $forge. Se restablece a las $time.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return 'Se alcanzó el límite de solicitudes de $forge. Inténtalo de nuevo en breve.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'Este repositorio no es visible para el token actual de $forge.';
  }

  @override
  String forgeErrOffline(String forge) {
    return 'No se pudo conectar con $forge.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge respondió con un error ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge envió una respuesta que esta versión no pudo leer.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return 'Cuenta de $forge';
  }

  @override
  String get forgeAccountConnected => 'Conectado';

  @override
  String get forgeAccountNotConnected => 'No conectado';

  @override
  String get forgeTokenLabel => 'Token de acceso personal';

  @override
  String get forgeConnect => 'Conectar';

  @override
  String get forgeDisconnect => 'Desconectar';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge rechazó ese token.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Conectado a $forge.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge aceptó el token, pero nada en este sistema lo guardó. Configura un credential helper de git e inténtalo de nuevo.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return 'Token de $forge eliminado.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'No se pudo eliminar el token de $forge. Puede que siga guardado en el credential helper de git.';
  }

  @override
  String get forgeRateBenefit =>
      'Sin token, GitHub permite 60 solicitudes por hora; con uno, 5000. Abrir un repositorio cuesta unas 23: una solicitud por cada lista, dos por las comprobaciones de cada pull request y una por el propio repositorio.';

  @override
  String get forgeRateBenefitGitlab =>
      'Sin token, las solicitudes a GitLab comparten un límite bajo con todos los demás usuarios anónimos. Al conectarte, el límite pasa a ser el de tu propia cuenta.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return 'Quedan $remaining de $limit solicitudes esta hora.';
  }

  @override
  String get forgeRefreshInterval =>
      'Intervalo de actualización de pull y merge requests';

  @override
  String get forgeAccountsHeading => 'Cuentas de forjas';

  @override
  String get forgeAddAccount => 'Añadir cuenta…';

  @override
  String get forgeNoAccounts =>
      'Aún no hay cuentas. Un token aumenta el límite de solicitudes de la forja y activa la actualización automática. Un servidor GitHub Enterprise o GitLab autoalojado debe añadirse aquí antes de que se reconozcan sus repositorios.';

  @override
  String get forgeAddAccountTitle => 'Añadir cuenta de forja';

  @override
  String forgeTokenForTitle(String server) {
    return 'Token para $server';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'GitLab autogestionado';

  @override
  String get forgeServerUrlLabel => 'URL del servidor';

  @override
  String get forgeUrlInvalid =>
      'Introduce la dirección del servidor, como https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'Solo se admite https: por http el token viajaría sin cifrar.';

  @override
  String get forgeUrlHasPath =>
      'Aún no se admiten servidores bajo una subruta. Introduce solo el host y, si lo tiene, el puerto.';

  @override
  String get forgeUrlIsCloud => 'Ese es el servicio público. Elígelo arriba.';

  @override
  String get forgeConnectAccount => 'Conectar…';

  @override
  String get forgeReplaceToken => 'Reemplazar token…';

  @override
  String get forgeRemoveServer => 'Quitar';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'No se pudo eliminar el token guardado para $server, así que no se cambió nada. Inténtalo de nuevo o quita primero $server.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return '¿Quitar $server de todos modos?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio no pudo eliminar su token para $server de tu credential helper de git. Si quitas el servidor ahora, puede que el token siga allí y tendrás que eliminarlo con la herramienta del propio helper.';
  }

  @override
  String get forgeRemoveAnyway => 'Quitar de todos modos';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return 'Se quitó $server. Puede que su token siga en tu credential helper.';
  }

  @override
  String forgeServerRemoved(String server) {
    return 'Se quitó $server.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · línea $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · líneas $range';
  }

  @override
  String get lhLineHistory => 'Historial de líneas';

  @override
  String get lhCouldNotLoad => 'No se pudo cargar el historial de líneas';

  @override
  String get lhNoChanges => 'Ningún commit cambió estas líneas';

  @override
  String get ftvFlatList => 'Mostrar como lista plana';

  @override
  String get ftvGroupByFolder => 'Agrupar por carpeta';

  @override
  String get confirmAction => 'Confirmar';

  @override
  String get pfScCommandPalette => 'Paleta de comandos';

  @override
  String get pfScSearchCommits => 'Buscar commits';

  @override
  String get pfScNextPrevMatch => 'Coincidencia siguiente / anterior';

  @override
  String get pfScPrevNextConflict =>
      'Conflicto anterior / siguiente (herramienta de fusión)';

  @override
  String get pfScCommit => 'Confirmar (en el editor de mensajes)';

  @override
  String get pfScCreateBranch => 'Crear rama';

  @override
  String get pfScRefresh => 'Actualizar el repositorio';

  @override
  String get pfScCollapsePanel => 'Contraer el panel izquierdo';

  @override
  String get pfScToggleTerminal => 'Mostrar u ocultar el terminal';

  @override
  String get pfScZoom => 'Acercar / alejar';

  @override
  String get pfScResetZoom => 'Restablecer zoom';

  @override
  String get pfScUndo => 'Deshacer la última acción';

  @override
  String get pfScRedo => 'Rehacer';

  @override
  String get pfScPreferences => 'Preferencias';

  @override
  String get pfScCloseDialog => 'Cerrar diálogo / cancelar';

  @override
  String get pfGenerateSshKey => 'Generar clave SSH';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Ejecuta ssh-keygen -p -f ~/.ssh/$name para añadir una.';
  }

  @override
  String get pfGenerateFailed => 'Error al generar';

  @override
  String get pfAuthentication => 'Autenticación';

  @override
  String get pfAuthBody =>
      'Los remotos HTTPS usan el credential helper de git de tu sistema; los remotos SSH usan tu agente SSH y tus claves. Mergelio nunca guarda ni lee tus contraseñas ni tus claves privadas — aquí solo se muestran las claves públicas.';

  @override
  String get pfSshKeys => 'CLAVES SSH';

  @override
  String get pfGenerateKeyMenu => 'Generar clave…';

  @override
  String get pfNoSshKeys => 'No se encontraron claves SSH en ~/.ssh';

  @override
  String get pfCopyPublicKey => 'Copiar clave pública';

  @override
  String get pfPublicKeyCopied => 'Clave pública copiada';

  @override
  String get pfThemeJsonCopied => 'JSON del tema copiado';

  @override
  String get pfImportTheme => 'Importar tema';

  @override
  String get pfPasteThemeJson => 'Pega el JSON del tema';

  @override
  String get pfInvalidThemeJson => 'JSON del tema no válido';

  @override
  String pfThemeApplied(String name) {
    return 'Se aplicó \"$name\"';
  }

  @override
  String get pfSaveTheme => 'Guardar tema';

  @override
  String get pfThemeName => 'Nombre del tema';

  @override
  String pfThemeSaved(String name) {
    return 'Se guardó \"$name\"';
  }

  @override
  String get pfCustomColour => 'Color personalizado';

  @override
  String get pfHexHint => 'Hex (p. ej. #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'No se pudo abrir la carpeta de registros: $error';
  }

  @override
  String get lgDiagnosticLogs => 'Registros de diagnóstico';

  @override
  String get lgNotActive => 'El registro en archivo no está activo';

  @override
  String get lgReveal => 'Mostrar';

  @override
  String get pdEmpty =>
      'Aún no hay perfiles. Añade uno para definir tu identidad en los commits.';

  @override
  String get pdUse => 'Usar';

  @override
  String pdDeleteTitle(String label) {
    return '¿Eliminar el perfil $label?';
  }

  @override
  String get pdDeleteBody =>
      'Se elimina el perfil. Las claves a las que hace referencia en el llavero no se tocan.';

  @override
  String get pdAddProfile => 'Añadir perfil';

  @override
  String get pfmNew => 'Nuevo perfil';

  @override
  String get pfmEdit => 'Editar perfil';

  @override
  String get pfmProfileName => 'Nombre del perfil';

  @override
  String get pfmProfileNameHint => 'Trabajo, Personal, …';

  @override
  String get pfmDeveloperName => 'Nombre del desarrollador';

  @override
  String get pfmDeveloperNameHint => 'Tu nombre en los commits';

  @override
  String get pfmEmail => 'Email';

  @override
  String get fpTitle => 'Crea tu primer perfil';

  @override
  String get fpBody =>
      'Cada grupo y repositorio pertenece a un perfil. Al cambiar de perfil más adelante, solo se muestra el trabajo de ese perfil.';

  @override
  String get fpCreateProfile => 'Crear perfil';

  @override
  String get mtCurrent => 'Actual';

  @override
  String mtCurrentNamed(String into) {
    return 'Actual — $into';
  }

  @override
  String get mtIncoming => 'Entrante';

  @override
  String mtIncomingNamed(String branch) {
    return 'Entrante — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ requiere revisión';

  @override
  String get mtResolved => '✓ resuelto';

  @override
  String get mtBothAccepted => 'Ambos aceptados ⚠ requiere revisión';

  @override
  String get mtAcceptBoth => 'Aceptar ambos';

  @override
  String get mtResult => 'RESULTADO';

  @override
  String get mtUseEdit => 'Usar edición';

  @override
  String get mtAccept => 'Aceptar';

  @override
  String get mtKeepMine => 'Conservar el mío';

  @override
  String get mtKeepTheirs => 'Conservar el suyo';

  @override
  String get mtDeleteFile => 'Eliminar archivo';

  @override
  String get mtBinaryConflict =>
      'Archivo binario — git no puede fusionar su contenido. Conserva una versión.';

  @override
  String get mtSubmoduleConflict =>
      'Submódulo — las ramas lo apuntan a commits distintos. Conserva uno.';

  @override
  String get mtDeletedByUs =>
      'Eliminado en esta rama, modificado por la entrante.';

  @override
  String get mtDeletedByThem =>
      'Modificado en esta rama, eliminado por la entrante.';

  @override
  String get mtAddedByUs => 'Añadido solo en esta rama.';

  @override
  String get mtAddedByThem => 'Añadido solo por la rama entrante.';

  @override
  String get mtBothDeleted => 'Eliminado en ambas ramas.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conflictos',
      one: '$count conflicto',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Conflicto $current de $total';
  }

  @override
  String get mtPrevConflict => 'Conflicto anterior (⌥↑)';

  @override
  String get mtNextConflict => 'Conflicto siguiente (⌥↓)';

  @override
  String get rbPick => 'conservar este commit tal cual';

  @override
  String get rbReword => 'conservar este commit, cambiar su mensaje';

  @override
  String get rbSquash =>
      'fusionar con el commit de arriba, conservar ambos mensajes';

  @override
  String get rbFixup =>
      'fusionar con el commit de arriba, descartar su mensaje';

  @override
  String get rbDrop => 'eliminar este commit por completo';

  @override
  String get rbExec =>
      'ejecutar aquí un comando de shell; si falla, el rebase se pausa';

  @override
  String get rbBreak =>
      'pausar aquí para echar un vistazo o enmendar, y después continuar';

  @override
  String get rbEdit =>
      'detenerse en este commit para poder dividirlo en varios';

  @override
  String get rbPresetAsIs => 'Mover los commits tal cual';

  @override
  String get rbPresetSquashAll => 'Squash en un solo commit';

  @override
  String get rbPresetSquashKeepFirst => 'Squash, conservar el primer mensaje';

  @override
  String rbSummaryAsIs(int count) {
    return 'Reaplicar los $count commits sobre la nueva base. El historial conserva su forma.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Combinar los $count en un solo commit; se conservan todos los mensajes, uno tras otro.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Combinar los $count en un solo commit; solo se conserva el primer mensaje.';
  }

  @override
  String get rbTitle => 'Rebase interactivo';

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
      other: '$count commits sobre $onto',
      one: '$count commit sobre $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'Iniciar rebase';

  @override
  String get rbNeedsTwo => 'Se necesitan al menos 2 commits.';

  @override
  String get rbCustomize => 'Personalizar por commit';

  @override
  String get rbCustomizeHint =>
      'Elige una acción para cada commit o arrástralos para reordenarlos.';

  @override
  String get rbAutosquash => 'Integrar los commits fixup en sus destinos';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits fixup!/squash! encontrados — cada uno se mueve bajo el commit que nombra.',
      one:
          '$count commit fixup!/squash! encontrado — se mueve bajo el commit que nombra.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ en $target';
  }

  @override
  String get rbUpdateRefs => 'Mover también las ramas apiladas';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches apuntan a estos commits y los seguirán.';
  }

  @override
  String get rbAddExec => 'Añadir paso exec';

  @override
  String get rbAddBreak => 'Añadir break';

  @override
  String get rbExecFieldHint => 'Comando de shell, p. ej. flutter test';

  @override
  String get rbRemoveStep => 'Quitar paso';

  @override
  String get rbExecConfirmTitle => '¿Ejecutar estos comandos?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Estos $count comandos se ejecutan en el repositorio entre commits, exactamente como están escritos. Si uno falla, el rebase se pausa ahí.',
      one:
          '$count comando se ejecuta en el repositorio entre commits, exactamente como está escrito. Si falla, el rebase se pausa ahí.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Ejecutar rebase';

  @override
  String get dlgEditCommitMessage => 'Editar mensaje del commit';

  @override
  String dlgUnsavedOne(String path) {
    return '$path tiene cambios que no están en el disco.';
  }

  @override
  String get dlgUnsavedMany =>
      'Estos archivos tienen cambios que no están en el disco:';

  @override
  String fteConflictBody(String name) {
    return 'Otra cosa escribió $name mientras estaba abierto aquí. Guardar reemplaza esos cambios con este texto.';
  }

  @override
  String get fteCouldNotOpen => 'No se pudo abrir este archivo';

  @override
  String get fteNoResults => 'Sin resultados';

  @override
  String get fteFind => 'Buscar';

  @override
  String get fteReplaceWith => 'Reemplazar por';

  @override
  String get fteMatchCase => 'Coincidir mayúsculas y minúsculas';

  @override
  String get ftePreviousMatch => 'Coincidencia anterior';

  @override
  String get fteNextMatch => 'Coincidencia siguiente';

  @override
  String get fteReplaceThis => 'Reemplazar esta coincidencia';

  @override
  String get fteReplaceAll => 'Reemplazar todo';

  @override
  String get diffEditingWorkingTree =>
      'Editando el árbol de trabajo — los cambios guardados quedan sin preparar';

  @override
  String get diffStageSelectedLines => 'Preparar líneas seleccionadas';

  @override
  String get diffUnstageSelectedLines =>
      'Quitar de preparados las líneas seleccionadas';

  @override
  String get diffDiscardSelectedLines => 'Descartar líneas seleccionadas';

  @override
  String diffUnsavedBody(String path) {
    return 'Lo que escribiste en $path no se ha escrito en el árbol de trabajo.';
  }

  @override
  String get diffUncommittedWorkingTree =>
      'Cambios sin confirmar · árbol de trabajo';

  @override
  String get diffStageFile => 'Preparar archivo';

  @override
  String get diffUnstageFile => 'Quitar archivo de preparados';

  @override
  String get diffShowWholeFile => 'Mostrar el archivo completo';

  @override
  String get diffOptions => 'Opciones de diff';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas',
      one: '$count línea',
    );
    return 'Contexto: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Mostrar espacios en blanco';

  @override
  String get diffWhitespaceIgnoreChange =>
      'Ignorar cambios de espacios en blanco';

  @override
  String get diffWhitespaceIgnoreAll => 'Ignorar todos los espacios en blanco';

  @override
  String get diffWhitespaceNotice =>
      'Los espacios en blanco están ocultos, así que aquí no se pueden preparar ni descartar fragmentos ni líneas. Muestra los espacios en blanco para usarlos.';

  @override
  String get diffWhitespaceOnly => 'Solo cambiaron espacios en blanco';

  @override
  String get diffMoreActions => 'Más acciones';

  @override
  String get diffViewInline => 'En línea';

  @override
  String get diffViewSplit => 'Dividida';

  @override
  String get diffCouldNotLoad => 'No se pudo cargar el diff';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Almacenado con Git LFS';

  @override
  String get lfsCardModified => 'Objeto LFS';

  @override
  String get lfsCardAdded => 'Objeto LFS añadido';

  @override
  String get lfsCardDeleted => 'Objeto LFS eliminado';

  @override
  String get lfsCardMovedIn => 'Movido a LFS';

  @override
  String get lfsCardMovedOut => 'Sacado de LFS';

  @override
  String get lfsDownloaded => 'Descargado';

  @override
  String get lfsNotDownloaded => 'No descargado';

  @override
  String get lfsToolMissing =>
      'git-lfs no está instalado — los archivos se muestran como punteros';

  @override
  String get lfsMismatch => 'Seguido por LFS pero almacenado como blob normal';

  @override
  String get lfsShowTextDiff => 'Mostrar diff de texto';

  @override
  String get lfsBannerText =>
      'Este repositorio almacena archivos con Git LFS, pero git-lfs no está instalado. Los archivos se muestran como punteros hasta que lo instales.';

  @override
  String get lfsBannerDismiss => 'Descartar';

  @override
  String get lfsInstallHomebrew =>
      'Instálalo con `brew install git-lfs` y después ejecuta `git lfs install`.';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows lo incluye — reinstálalo con Git LFS seleccionado y después ejecuta `git lfs install`.';

  @override
  String get lfsInstallPackageManager =>
      'Instala git-lfs con tu gestor de paquetes y después ejecuta `git lfs install`.';

  @override
  String get lfsOpPull => 'Pull de archivos LFS';

  @override
  String get lfsOpFetchAll => 'Fetch de todos los objetos LFS';

  @override
  String get lfsOpPrune => 'Podar objetos LFS…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos LFS no están descargados',
      one: '$count archivo LFS no está descargado',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Descargar';

  @override
  String get lfsNoRemote => 'No hay ningún remoto del que descargar';

  @override
  String get lfsDownloadUnsafePath =>
      'El nombre de este archivo no permite descargarlo por separado — usa Pull de archivos LFS.';

  @override
  String get lfsPruneNothing => 'No hay nada que podar';

  @override
  String get lfsPruneUnreadable => 'No se pudo previsualizar la poda';

  @override
  String get lfsPruneTitle => 'Podar objetos LFS';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count objetos LFS descargados?',
      one: '¿Eliminar $count objeto LFS descargado?',
    );
    return '$_temp0 Los commits recientes no los necesitan y se pueden volver a descargar.';
  }

  @override
  String get lfsPruneConfirm => 'Podar';

  @override
  String lfsTrackExtension(String pattern) {
    return 'Seguir $pattern con LFS';
  }

  @override
  String get lfsTrackFile => 'Seguir este archivo con LFS';

  @override
  String get lfsUntrack => 'Dejar de seguir con LFS…';

  @override
  String get lfsUntrackTitle => 'Dejar de seguir con LFS';

  @override
  String get lfsUntrackBody =>
      'Elige el patrón que quitar de .gitattributes. Los archivos ya almacenados en LFS se quedan allí.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos confirmados coinciden pero no están en LFS',
      one: '$count archivo confirmado coincide pero no está en LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Convertir…';

  @override
  String get lfsConvertTitle => 'Convertir archivos a LFS';

  @override
  String get lfsConvertBody =>
      'Esto prepara estos archivos como punteros LFS, junto con el cambio de .gitattributes que lo hace posible, incluidas las ediciones que tengas en ellos. No se confirma nada.';

  @override
  String lfsConvertMore(int count) {
    return 'y $count más';
  }

  @override
  String get lfsConvertConfirm => 'Preparar como LFS';

  @override
  String get lfsPushHookTitle => 'Los hooks de LFS no están instalados';

  @override
  String get lfsPushHookBody =>
      'Este repositorio almacena archivos con Git LFS, pero hacer push desde aquí solo subiría los punteros — los hooks de LFS no están instalados.';

  @override
  String get lfsPushInstallAndPush => 'Instalar hooks de LFS y hacer push';

  @override
  String get lfsPushHookNotRunnable =>
      'El hook pre-push existe, pero git no lo ejecutará porque el archivo no es ejecutable. No se hizo push de nada.';

  @override
  String get lfsLockChipYou => 'Tú';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Bloqueado por $owner · $age';
  }

  @override
  String get lfsLockFile => 'Bloquear archivo';

  @override
  String get lfsUnlockFile => 'Desbloquear archivo';

  @override
  String get lfsForceUnlock => 'Forzar desbloqueo…';

  @override
  String get lfsForceUnlockTitle => 'Romper el bloqueo de otra persona';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Bloqueado por $owner ($age). Romper el bloqueo no le impide hacer push de sus cambios, y podría perder trabajo.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Romper bloqueo';

  @override
  String get lfsLocksSection => 'Bloqueos';

  @override
  String get lfsLocksYours => 'Tuyos';

  @override
  String get lfsLocksOthers => 'De otros';

  @override
  String get lfsLocksRefresh => 'Actualizar';

  @override
  String get lfsLocksStale =>
      'No se pudieron actualizar los bloqueos — se muestra la última lista conocida';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count más',
      one: 'y $count más',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'y $count+ más',
      one: 'y $count+ más',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Bloqueado por $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Bloqueado por $owner. Romper el bloqueo no le impide hacer push de sus cambios, y podría perder trabajo.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Última actualización: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'El servidor de este repositorio no admite bloqueos de archivos.';

  @override
  String get lfsPushLockedTitle => 'Archivos bloqueados por otra persona';

  @override
  String get lfsPushLockedBody =>
      'Estos archivos están bloqueados por otra persona. Hacer push de cambios en ellos puede sobrescribir su trabajo.';

  @override
  String get lfsPushAnyway => 'Hacer push de todos modos';

  @override
  String get lfsPushToolTitle => 'git-lfs no está instalado';

  @override
  String get lfsPushToolBody =>
      'Este repositorio almacena archivos con Git LFS. Hacer push sin git-lfs sube punteros sin su contenido.';

  @override
  String get diffCouldNotStage => 'No se pudo preparar';

  @override
  String get diffCouldNotUnstage => 'No se pudo quitar de preparados';

  @override
  String get diffCouldNotDiscard => 'No se pudo descartar';

  @override
  String get diffStageHunk => 'Preparar fragmento';

  @override
  String get diffUnstageHunk => 'Quitar fragmento de preparados';

  @override
  String get diffDiscardHunk => 'Descartar fragmento';

  @override
  String get diffUnstagedLabel => 'Sin preparar';

  @override
  String get diffStagedLabel => 'Preparados';

  @override
  String get fepOpenAFile => 'Abre un archivo para editarlo';

  @override
  String get fepDeletedOnDisk => 'Eliminado del disco — no se puede guardar';

  @override
  String get pnpNewFileMenu => 'Nuevo archivo…';

  @override
  String get pnpNewFolderMenu => 'Nueva carpeta…';

  @override
  String get pnpRenameMenu => 'Renombrar…';

  @override
  String get pnpDeleteMenu => 'Eliminar…';

  @override
  String get pnpStage => 'Preparar';

  @override
  String get pnpUnstage => 'Quitar de preparados';

  @override
  String get pnpDiscardMenu => 'Descartar cambios…';

  @override
  String get pnpShowHistory => 'Mostrar historial';

  @override
  String get pnpRevealInFinder => 'Mostrar en Finder';

  @override
  String get pnpShowInExplorer => 'Mostrar en el Explorador';

  @override
  String get pnpOpenContainingFolder => 'Abrir carpeta contenedora';

  @override
  String get pnpNewFile => 'Nuevo archivo';

  @override
  String get pnpNewFolder => 'Nueva carpeta';

  @override
  String get pnpDeleteFolderBody =>
      'La carpeta y todo su contenido se eliminan del disco, no solo de git.';

  @override
  String get pnpDeleteFileBody =>
      'El archivo se elimina del disco, no solo de git.';

  @override
  String get pnpDiscardUntrackedBody =>
      'El archivo no tiene seguimiento, así que descartarlo lo elimina.';

  @override
  String get pnpDiscardTrackedBody =>
      'El archivo vuelve a como estaba en el último commit.';

  @override
  String get pnpCouldNotOpenFileManager =>
      'No se pudo abrir el gestor de archivos';

  @override
  String get pnpOperationFailed => 'La operación falló';

  @override
  String pnpMore(int count) {
    return '…$count más';
  }

  @override
  String get pnpProject => 'Proyecto';

  @override
  String get pnpShowIgnored => 'Mostrar archivos ignorados';

  @override
  String get pnpHideIgnored => 'Ocultar archivos ignorados';

  @override
  String get prefsTabUpdates => 'Actualizaciones';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version está disponible';
  }

  @override
  String get updateBannerDownloading => 'Descargando actualización…';

  @override
  String get updateBannerReady => 'Actualización lista para instalar';

  @override
  String get updateActionDownload => 'Descargar';

  @override
  String get updateActionInstall => 'Instalar y reiniciar';

  @override
  String get updateActionNotes => 'Notas de la versión';

  @override
  String get updateActionSkip => 'Omitir esta versión';

  @override
  String get updateActionLater => 'Más tarde';

  @override
  String get updateBlockedBusy => 'Esperando a que termine la operación actual';

  @override
  String get updateManualNone => 'Mergelio está actualizado';

  @override
  String get updateManualFailed => 'No se pudo buscar actualizaciones';

  @override
  String get updateLinuxHint => 'Instálala con tu gestor de paquetes';

  @override
  String get updateConsentTitle => '¿Buscar actualizaciones?';

  @override
  String get updateConsentBody =>
      'Mergelio puede consultar GitHub una vez al día en busca de una nueva versión. No se envía ninguna cuenta, ningún identificador ni nada sobre tus repositorios.';

  @override
  String get updateConsentYes => 'Buscar actualizaciones';

  @override
  String get updateConsentNo => 'No buscar';

  @override
  String updatePrefsCurrent(String version) {
    return 'Versión actual: $version';
  }

  @override
  String get updatePrefsAuto => 'Buscar actualizaciones automáticamente';

  @override
  String get updatePrefsCheckNow => 'Buscar ahora';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Última comprobación: $when';
  }

  @override
  String get updatePrefsNever => 'nunca';

  @override
  String get askpassTitle => 'Se requiere autenticación';

  @override
  String get askpassFallback => 'Introduce tus credenciales';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Sí';

  @override
  String get askpassNo => 'No';

  @override
  String get forgeAgoNow => 'ahora';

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
    return '$n d';
  }

  @override
  String get bisectAwaitingGood =>
      'Bisect en curso. Marca un commit que sepas que es bueno.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan $count revisiones',
      one: 'queda $count revisión',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'unos $count pasos',
      one: 'unos $count paso',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return 'Probando $sha';
  }

  @override
  String get bisectGood => 'Bueno';

  @override
  String get bisectBad => 'Malo';

  @override
  String get bisectSkip => 'Omitir';

  @override
  String get bisectReset => 'Restablecer bisect';

  @override
  String get bisectLog => 'Registro';

  @override
  String get bisectLogFailed => 'No se pudo leer el registro del bisect.';

  @override
  String get bisectLogEmpty => 'Aún no hay veredictos registrados.';

  @override
  String get bisectFirstBadTitle => 'Primer commit malo';

  @override
  String get bisectJumpToCommit => 'Ir al commit';

  @override
  String get bisectCopySha => 'Copiar SHA';

  @override
  String get bisectCopyFixup => 'Copiar fixup!';

  @override
  String get bisectRevertCommit => 'Revertir este commit';

  @override
  String get bisectRevertNotLoaded =>
      'Este commit está fuera del historial cargado. Desplaza el gráfico para cargarlo y después reviértelo desde su fila.';

  @override
  String get bisectPillGood => 'bueno';

  @override
  String get bisectPillBad => 'malo';

  @override
  String get bisectPillSkip => 'omitido';

  @override
  String get bisectMenuStart => 'Iniciar bisect desde aquí';

  @override
  String get bisectMenuGood => 'Marcar como bueno';

  @override
  String get bisectMenuBad => 'Marcar como malo';

  @override
  String get bisectMenuSkip => 'Omitir este commit';

  @override
  String get bisectQuitTitle => 'Bisect en curso';

  @override
  String get bisectQuitBody =>
      'Salir, o cerrar este repositorio, lo deja con HEAD desacoplado. ¿Restablecer antes el bisect?';

  @override
  String get bisectQuitAnyway => 'Continuar de todos modos';

  @override
  String get bisectNoMarks =>
      'Bisect en curso. Marca un commit malo para empezar.';

  @override
  String get bisectUnreadable => 'No se pudo leer el estado del bisect';

  @override
  String get bisectRun => 'Ejecutar un comando…';

  @override
  String get bisectRunTitle => 'Ejecutar un comando para el bisect';

  @override
  String get bisectRunHint => 'Comando para probar cada commit';

  @override
  String get bisectRunWillExecute => 'Se ejecutará:';

  @override
  String get bisectRunTreeWarning =>
      'Un comando que modifique archivos con seguimiento interrumpirá la ejecución.';

  @override
  String get bisectRunStart => 'Ejecutar';

  @override
  String bisectRunning(String command) {
    return 'Ejecutando $command';
  }

  @override
  String get bisectRunExhausted =>
      'Se omitieron todos los commits restantes, así que git no puede acotar más.';

  @override
  String get bisectRunUnrunnable =>
      'No se pudo ejecutar tu comando. Comprueba que existe y que es ejecutable.';

  @override
  String get bisectRunTreeDirtied =>
      'Tu comando modificó archivos con seguimiento, así que git no pudo hacer checkout del siguiente commit.';

  @override
  String get bisectRunCancelled =>
      'Ejecución cancelada. Se conservan las marcas registradas hasta ahora.';

  @override
  String get mntTitle => 'Mantenimiento del repositorio';

  @override
  String get mntPaletteOpen => 'Mantenimiento del repositorio…';

  @override
  String get bcTitle => 'Limpiar ramas';

  @override
  String get bcOpen => 'Limpiar ramas…';

  @override
  String get mntStorage => 'Almacenamiento';

  @override
  String mntStorageTotal(String size) {
    return 'Datos de Git: $size';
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
  String get mntLoose => 'Objetos sueltos';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count objetos',
      one: '$count objeto',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'Objetos LFS';

  @override
  String get mntOther => 'Otros datos de git';

  @override
  String get mntStorageNote =>
      'No se cuentan los archivos del árbol de trabajo.';

  @override
  String mntReadFailed(String error) {
    return 'No se pudo leer: $error';
  }

  @override
  String get mntBlobs => 'Archivos más grandes del historial';

  @override
  String get mntBlobsIntro =>
      'Analiza todos los objetos del historial del repositorio. En un repositorio grande puede tardar varios minutos.';

  @override
  String get mntScan => 'Analizar';

  @override
  String get mntRescan => 'Volver a analizar';

  @override
  String get mntScanning => 'Analizando el historial…';

  @override
  String mntScannedAt(String when) {
    return 'Analizado $when';
  }

  @override
  String get mntScanStale =>
      'Desactualizado: las ramas o etiquetas se han movido desde este análisis';

  @override
  String mntScanFailed(String error) {
    return 'Error en el análisis: $error';
  }

  @override
  String get mntNoBlobs => 'No hay archivos en el historial.';

  @override
  String get mntNoPath => '(sin ruta)';

  @override
  String get mntNoCommit =>
      'no está en el historial de ninguna rama ni etiqueta';

  @override
  String get mntBranches => 'Ramas';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'Fusionadas en $trunk, sin tocar desde hace $days días, o cuyo upstream ya no existe.';
  }

  @override
  String get mntNoBranches => 'No hay ramas fusionadas ni obsoletas.';

  @override
  String get mntTagMerged => 'fusionada';

  @override
  String get mntTagStale => 'obsoleta';

  @override
  String get mntTagGone => 'upstream eliminado';

  @override
  String mntHeldBy(String path) {
    return 'extraída en $path';
  }

  @override
  String get mntSelectAll => 'Seleccionar todo';

  @override
  String get mntSelectMerged => 'Seleccionar fusionadas';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count ramas',
      one: 'Eliminar $count rama',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Eliminar ramas';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count ramas?',
      one: '¿Eliminar $count rama?',
    );
    return '$_temp0 Deshacer las devuelve a su sitio.';
  }

  @override
  String get mntDeleteForce =>
      'Estas no están fusionadas y se eliminarán a la fuerza. Sus commits solo seguirán siendo alcanzables a través del reflog:';

  @override
  String get mntDeleteConfirm => 'Eliminar';

  @override
  String get mntWorktrees => 'Worktrees';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worktrees apuntan a directorios que no existen',
      one: '$count worktree apunta a un directorio que no existe',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'No hay nada que podar.';

  @override
  String get mntPrune => 'Podar…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'El próximo gc caducaría $count entradas del reflog.',
      one: 'El próximo gc caducaría $count entrada del reflog.',
      zero: 'El próximo gc no caducaría ninguna entrada del reflog.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Limpieza';

  @override
  String get mntHousekeepingHint =>
      'Reempaqueta los objetos y elimina los inalcanzables que git considera caducados. Mergelio nunca lo ejecuta por su cuenta.';

  @override
  String get mntRunGc => 'Ejecutar gc';

  @override
  String get mntRunMaintenance => 'Ejecutar maintenance';

  @override
  String get mntGcTitle => '¿Ejecutar git gc?';

  @override
  String get mntGcBody =>
      'git gc reempaqueta el repositorio y elimina los objetos inalcanzables más antiguos que su configuración de caducidad. Puede tardar un rato y se puede cancelar desde la barra de estado.';

  @override
  String get mntMaintenanceTitle => '¿Ejecutar git maintenance?';

  @override
  String get mntMaintenanceBody =>
      'Ejecuta las tareas de mantenimiento que habilita la configuración de este repositorio (gc si no hay ninguna). Puede tardar un rato y se puede cancelar desde la barra de estado.';

  @override
  String get mntRun => 'Ejecutar';

  @override
  String mntSizeChange(String before, String after) {
    return 'Datos de Git: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'extraída en $path, que ya no existe. Poda primero los worktrees.';
  }

  @override
  String get mntShowCommit => 'Mostrar este commit en el gráfico';

  @override
  String get bdSideBySide => 'En paralelo';

  @override
  String get bdSwipe => 'Deslizar';

  @override
  String get bdOnionSkin => 'Superposición';

  @override
  String get bdDifference => 'Diferencia';

  @override
  String get bdBefore => 'Antes';

  @override
  String get bdAfter => 'Después';

  @override
  String get bdTooLarge => 'Demasiado grande para previsualizar';

  @override
  String get bdUnavailable => 'Vista previa no disponible';

  @override
  String get bdNothingToShow => 'No hay nada que mostrar en ningún lado';

  @override
  String bdHexPreview(int count) {
    return 'Primeros $count bytes';
  }

  @override
  String get stTitle => 'STASH';

  @override
  String stBase(String sha) {
    return 'Creado sobre $sha';
  }

  @override
  String get stUntrackedFiles => 'ARCHIVOS SIN SEGUIMIENTO';

  @override
  String get stNoChanges => 'Este stash no contiene cambios';

  @override
  String get stCouldNotRead => 'No se pudo leer el stash';

  @override
  String get stRename => 'Renombrar';

  @override
  String get stRenameMenu => 'Renombrar…';

  @override
  String stRenameTitle(String ref) {
    return 'Renombrar $ref';
  }

  @override
  String get stRenameLabel => 'Mensaje';

  @override
  String get stBranch => 'Rama…';

  @override
  String get stBranchMenu => 'Crear rama desde el stash…';

  @override
  String stBranchTitle(String ref) {
    return 'Crear rama desde $ref';
  }

  @override
  String get stBranchLabel => 'Nombre de la nueva rama';

  @override
  String get stBranchConfirm => 'Crear rama';

  @override
  String get stApplyFile => 'Aplicar al árbol de trabajo';

  @override
  String get stApplyHunk => 'Aplicar fragmento';

  @override
  String get ropKeepIndex => 'Mantener los cambios preparados';

  @override
  String get ropIncludeUntracked => 'Incluir archivos sin seguimiento';

  @override
  String get ropStashFiles => 'Archivos para el stash';

  @override
  String get ropNothingToStash => 'Nada que guardar en el stash';

  @override
  String get rvTitle => 'REVISIÓN';

  @override
  String get rvPickTitle => 'Revisar ramas';

  @override
  String get rvBase => 'Base';

  @override
  String get rvHead => 'Head';

  @override
  String get rvSideHint => 'Rama, etiqueta, rama remota o commit';

  @override
  String get rvWorktreeNote =>
      'Un worktree se lee en su último commit; sus ediciones sin confirmar no forman parte de la revisión.';

  @override
  String rvNotACommit(String ref) {
    return '\"$ref\" no es un commit de este repositorio';
  }

  @override
  String get rvOpen => 'Abrir revisión';

  @override
  String get rvSwap => 'Intercambiar base y head';

  @override
  String get rvModeThreeDot => 'Desde el punto de bifurcación';

  @override
  String get rvModeTwoDot => 'Punta a punta';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: lo que cambió $head desde que se bifurcó de $base, como lo muestra un pull request.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: todas las diferencias entre las puntas de $base y $head, incluidos los cambios hechos solo en $base.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head va $ahead por delante y $behind por detrás de $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '1 archivo',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$viewed de $total vistos';
  }

  @override
  String get rvViewed => 'Visto';

  @override
  String rvCommits(int count) {
    return 'COMMITS ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'Mostrando los $count más recientes';
  }

  @override
  String get rvNoCommits => 'Head no tiene commits que falten en base';

  @override
  String get rvFiles => 'ARCHIVOS';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base y $head no comparten historial, así que no hay punto de bifurcación desde el que leer. Punta a punta sigue mostrando en qué se diferencian.';
  }

  @override
  String get rvUseTwoDot => 'Mostrar punta a punta';

  @override
  String get rvNoChanges => 'No hay cambios en archivos';

  @override
  String get rvCouldNotRead => 'No se pudo leer la revisión';

  @override
  String get rvCouldNotReadFile => 'No se pudo leer el diff de este archivo';

  @override
  String get rvCollapseAll => 'Contraer todo';

  @override
  String get rvExpandAll => 'Expandir todo';

  @override
  String rvLargeDiff(int count) {
    return 'Diff grande ($count líneas). Expándelo para mostrarlo.';
  }

  @override
  String get rvBinary =>
      'Archivo binario o LFS. Ábrelo en el visor de diff para compararlo.';

  @override
  String get rvNoContentChange => 'Renombrado sin cambios de contenido';

  @override
  String get rvOpenInDiff => 'Abrir en el visor de diff';

  @override
  String get rvPrDescription => 'DESCRIPCIÓN';

  @override
  String get rvPrNoDescription => 'No se proporcionó ninguna descripción.';

  @override
  String get rvPrChecksTitle => 'COMPROBACIONES';

  @override
  String get ciRefresh => 'Actualizar comprobaciones';

  @override
  String get ciShowLog => 'Ver registro';

  @override
  String get ciLogLive => 'En vivo';

  @override
  String get ciLogNoOutput => 'Aún no hay salida';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge solo muestra los registros de los jobs a una cuenta conectada. Conéctate en Preferencias → Credenciales.';
  }

  @override
  String get ciLogAfterFinish =>
      'El registro aparecerá aquí cuando termine el trabajo.';

  @override
  String get ciLogTruncated => 'Se muestra el final de un registro largo.';

  @override
  String get ciOpenFullLog => 'Abrir registro completo';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Fusionar en $into daría conflictos en archivos: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'El pull daría conflictos en archivos: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Fusionar en $target daría conflictos en archivos: $count (comprobado localmente)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Se fusiona sin conflictos en $target (comprobado localmente)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'y $count más';
  }

  @override
  String get ciBadgeFailed => 'La CI falló';

  @override
  String get ciBadgePassed => 'La CI pasó';

  @override
  String get ciBadgeRunning => 'CI en curso';

  @override
  String get ciBadgeMixed => 'La CI terminó con resultados mixtos';

  @override
  String get ciStatusesRun => 'Estados del commit';

  @override
  String get ciRerunJob => 'Volver a ejecutar el trabajo';

  @override
  String ciRerunJobDone(String job) {
    return 'Volviendo a ejecutar $job';
  }

  @override
  String get ciCouldNotOpen => 'No se pudo abrir la página';

  @override
  String rvPrChecks(int count) {
    return 'COMPROBACIONES ($count)';
  }

  @override
  String get rvPrNoChecks =>
      'No hay comprobaciones notificadas para este commit';

  @override
  String get rvPrHeadMoved =>
      'La solicitud tiene commits nuevos desde que se abrió esta revisión. Vuelve a abrirla para verlos.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'La solicitud ahora apunta a $now; esta revisión la compara con $was. Vuelve a abrirla para compararla con $now.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio no pudo leer esta solicitud: origin ya no está en una forja que reconozca.';

  @override
  String get issueViewNoForge =>
      'Mergelio no pudo leer este issue: origin ya no está en una forja que reconozca.';

  @override
  String get rvPrStateOpen => 'Abierto';

  @override
  String get rvPrStateDraft => 'Borrador';

  @override
  String get rvPrStateMerged => 'Fusionado';

  @override
  String get rvPrStateClosed => 'Cerrado';

  @override
  String get rvCheckQueued => 'En cola';

  @override
  String get rvCheckRunning => 'En ejecución';

  @override
  String get rvCheckSuccess => 'Superada';

  @override
  String get rvCheckFailure => 'Fallida';

  @override
  String get rvCheckCancelled => 'Cancelada';

  @override
  String get rvCheckSkipped => 'Omitida';

  @override
  String get rvCheckUnknown => 'Estado desconocido';

  @override
  String get rvFileHistoryAtHead => 'Historial del archivo en head';

  @override
  String get rvBlameAtHead => 'Blame en head';

  @override
  String get rvExport => 'Exportar parches';

  @override
  String get rvSavePatches => 'Guardar como archivos de parche…';

  @override
  String get rvCopyPatch => 'Copiar como parche';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se guardaron $count parches en $dir',
      one: 'Se guardó 1 parche en $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Parche copiado';

  @override
  String get rvExportFailed => 'No se pudieron exportar los parches';

  @override
  String get rvOpenPr => 'Abrir pull request';

  @override
  String get rvOpenMr => 'Abrir merge request';

  @override
  String get rvKindBranch => 'rama';

  @override
  String get rvKindRemote => 'remota';

  @override
  String get rvKindTag => 'etiqueta';

  @override
  String get rvKindWorktree => 'worktree';

  @override
  String get rvReviewAgainstCurrent => 'Revisar frente a la actual';

  @override
  String get rvPaletteReview => 'Revisar ramas…';

  @override
  String rvNoOpenPr(String branch) {
    return 'No hay un único pull request abierto para $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'No hay un único merge request abierto para $branch';
  }

  @override
  String get rvPrLookupFailed => 'No se pudo buscar el pull request';

  @override
  String get rvMrLookupFailed => 'No se pudo buscar el merge request';

  @override
  String get sigGood => 'Firma verificada';

  @override
  String get sigUntrusted => 'Válida, clave no confiable';

  @override
  String get sigExpired => 'Firma caducada';

  @override
  String get sigExpiredKey => 'Clave caducada';

  @override
  String get sigRevoked => 'Clave revocada';

  @override
  String get sigBad => 'Firma incorrecta';

  @override
  String get sigUnverifiable => 'No se puede verificar la firma';

  @override
  String get sigNone => 'Sin firmar';

  @override
  String get sigShowDetails => 'Mostrar detalles de la firma';

  @override
  String get sigHideDetails => 'Ocultar detalles de la firma';

  @override
  String get sigSigner => 'Firmante';

  @override
  String get sigKey => 'Clave';

  @override
  String get sigFingerprint => 'Huella digital';

  @override
  String get sigPrimaryKey => 'Clave principal';

  @override
  String get sigTrust => 'Confianza';

  @override
  String get sigFormat => 'Formato';

  @override
  String get sigUnknownSigner => 'Firmante desconocido';

  @override
  String get sigHintNoAllowedSigners =>
      'La firma coincide con la clave, pero git solo nombra a un firmante SSH cuando gpg.ssh.allowedSignersFile está configurado.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Esta clave SSH no figura en el archivo de firmantes permitidos ($path).';
  }

  @override
  String get sigHintMissingKey =>
      'La clave pública del firmante no está disponible en este equipo, así que no se pudo comprobar la firma.';

  @override
  String sigTag(String name) {
    return 'Etiqueta $name';
  }

  @override
  String get sigPaletteAudit => 'Comprobar firmas…';

  @override
  String get sigAuditTitle => 'Comprobación de firmas';

  @override
  String get sigAuditBase => 'Desde';

  @override
  String get sigAuditBaseHint => 'rama, etiqueta o commit';

  @override
  String get sigAuditRun => 'Comprobar';

  @override
  String sigAuditRange(String range) {
    return 'Comprueba $range: commits alcanzables desde HEAD pero no desde la base.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count commits tienen una firma verificada',
      one: '$count commit tiene una firma verificada',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified commits de $count no tienen una firma verificada',
      one: '$unverified commit de $count no tiene una firma verificada',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'No hay commits en este rango';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo se comprobaron los últimos $count commits.',
      one: 'Solo se comprobó $count commit, el más reciente.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'No se pudieron comprobar las firmas';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'No se pudo abrir el archivo de firmantes permitidos ($path), así que git no puede nombrar al firmante.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git no pudo iniciar $program, así que no se comprobó nada. Instálalo o indícaselo a git (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verificar $count etiquetas más',
      one: 'Verificar $count etiqueta más',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git solo verifica firmas SSH cuando gpg.ssh.allowedSignersFile apunta a un archivo de firmantes permitidos. Configúralo para comprobar commits firmados con SSH.';

  @override
  String get hkTitle => 'Hooks de Git';

  @override
  String get hkPaletteOpen => 'Hooks de Git…';

  @override
  String get hkDir => 'Directorio de hooks';

  @override
  String hkCustomPath(String path) {
    return 'Definido por core.hooksPath: $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Gestionado por $tool — puede sobrescribir los cambios hechos aquí cuando reinstale sus hooks.';
  }

  @override
  String get hkEmpty => 'No hay hooks en este repositorio.';

  @override
  String get hkStateActive => 'Activo';

  @override
  String get hkStateDisabled => 'Desactivado';

  @override
  String get hkStateSample => 'Ejemplo';

  @override
  String get hkEdit => 'Editar';

  @override
  String get hkUseSample => 'Usar ejemplo';

  @override
  String get hkEnable => 'Activar — git ejecuta este hook';

  @override
  String get hkDisable => 'Desactivar — git omite este hook';

  @override
  String hkEditorTitle(String hook) {
    return 'Editar el hook $hook';
  }

  @override
  String get hkSkipHooks => 'Omitir hooks';

  @override
  String get hkSkipArmed => 'El próximo commit omite los hooks (--no-verify)';

  @override
  String get hkSkipDisarm => 'Volver a ejecutar hooks';

  @override
  String hkRejectedTitle(String hook) {
    return 'El hook $hook rechazó el commit';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Salida de $hook';
  }

  @override
  String get hkNoOutput => 'El hook no imprimió nada.';

  @override
  String get hkMessageKept => 'Se conservó tu mensaje.';

  @override
  String get hkManage => 'Gestionar hooks…';

  @override
  String get hkSkipNext => 'Omitir hooks en el próximo commit';

  @override
  String get hkLinkedNoToggle =>
      'Enlazado a un archivo en otra ubicación — cambia su modo allí, para que el cambio no se haga a tus espaldas.';

  @override
  String hkChangeFailed(String hook) {
    return 'No se pudo cambiar el hook $hook';
  }

  @override
  String get hkFailNotFound => 'El archivo del hook ya no está.';

  @override
  String get hkFailExists => 'Ya existe un hook con este nombre.';

  @override
  String get hkFailOutside =>
      'El hook enlaza a un archivo fuera del repositorio, así que no se cambia desde aquí.';

  @override
  String get hkFailLinked =>
      'El hook enlaza a un archivo en otra ubicación; cambia el modo de ese archivo.';

  @override
  String get hkRewordSkip => 'Cambiar mensaje sin hooks';

  @override
  String get dashTitle => 'Panel';

  @override
  String get dashToolbarTooltip =>
      'Todos los repositorios de este grupo de un vistazo (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositorios',
      one: '1 repositorio',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Fetch de todos';

  @override
  String get dashFetchAllTooltip =>
      'Hacer fetch de cada repositorio de este grupo, unos pocos a la vez';

  @override
  String get dashPullAll => 'Pull con avance rápido';

  @override
  String get dashPullAllTooltip =>
      'Avanza rápido cada rama limpia que solo va por detrás de su upstream. No se fusiona ni se confirma nada; las demás se listan con el motivo.';

  @override
  String get dashRefresh => 'Actualizar';

  @override
  String get dashEmpty => 'No hay repositorios en este grupo.';

  @override
  String get dashDetached => 'HEAD desacoplado';

  @override
  String get dashUnborn => 'aún sin commits';

  @override
  String get dashNoUpstream => 'sin upstream';

  @override
  String get dashUpstreamGone => 'upstream eliminado';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream ya no existe en el remoto';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$ahead por delante, $behind por detrás de $upstream';
  }

  @override
  String dashChanged(int count) {
    return '$count modificados';
  }

  @override
  String dashConflicted(int count) {
    return '$count en conflicto';
  }

  @override
  String dashUntracked(int count) {
    return '$count sin seguimiento';
  }

  @override
  String dashStashes(int count) {
    return '$count en stash';
  }

  @override
  String get dashClean => 'limpio';

  @override
  String dashFetchedAgo(String age) {
    return 'fetch $age';
  }

  @override
  String get dashNeverFetched => 'nunca se hizo fetch';

  @override
  String get dashUnreadable => 'No se pudo leer este repositorio';

  @override
  String get dashOpMerge => 'fusionando';

  @override
  String get dashOpRebase => 'haciendo rebase';

  @override
  String get dashOpAm => 'aplicando parches';

  @override
  String get dashOpCherryPick => 'haciendo cherry-pick';

  @override
  String get dashOpRevert => 'revirtiendo';

  @override
  String get dashOpBisect => 'haciendo bisect';

  @override
  String get dashRunQueued => 'en cola';

  @override
  String get dashRunFetched => 'fetch hecho';

  @override
  String get dashRunPulled => 'pull hecho';

  @override
  String get dashRunFailed => 'falló';

  @override
  String get dashRunCancelled => 'cancelado';

  @override
  String get dashSkipNoRemote => 'omitido: sin remoto';

  @override
  String get dashSkipUnreadable => 'omitido: no se pudo leer';

  @override
  String get dashSkipOperation => 'omitido: operación en curso';

  @override
  String get dashSkipDetached => 'omitido: HEAD desacoplado';

  @override
  String get dashSkipNoUpstream => 'omitido: sin upstream';

  @override
  String get dashSkipUpstreamGone => 'omitido: upstream eliminado';

  @override
  String get dashSkipDirty => 'omitido: cambios sin confirmar';

  @override
  String get dashSkipDiverged =>
      'omitido: divergente, requiere fusión o rebase';

  @override
  String get dashSkipUpToDate => 'omitido: al día';

  @override
  String get dashFetchBusy => 'Haciendo fetch de todos los repositorios';

  @override
  String get dashPullBusy =>
      'Haciendo pull de los repositorios con avance rápido';

  @override
  String get dashFetchDone => 'Fetch de todos terminado';

  @override
  String get dashPullDone => 'Pull terminado';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done hechos, $failed con error, $skipped omitidos, $cancelled cancelados';
  }

  @override
  String get dashPaletteOpen => 'Abrir panel';

  @override
  String dashPaletteGoTo(String name) {
    return 'Ir a $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count seleccionados';
  }

  @override
  String get wtpStage => 'Preparar';

  @override
  String get wtpUnstage => 'Quitar de preparados';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preparar $count archivos',
      one: 'Preparar $count archivo',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quitar $count archivos de preparados',
      one: 'Quitar $count archivo de preparados',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar $count archivos…',
      one: 'Descartar $count archivo…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count archivos en un stash…',
      one: 'Guardar $count archivo en un stash…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Borrar selección';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Descartar los cambios de $count archivos?',
      one: '¿Descartar los cambios de $count archivo?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'Los archivos con seguimiento vuelven a su estado confirmado y se eliminan los cambios preparados y sin preparar; los archivos sin seguimiento se borran. Puedes deshacerlo.';

  @override
  String get wtpStageFolder => 'Preparar carpeta';

  @override
  String get wtpUnstageFolder => 'Quitar carpeta de preparados';

  @override
  String get wtpIgnore => 'Ignorar…';

  @override
  String get ignTitle => 'Añadir una regla de ignorado';

  @override
  String get ignWhat => 'Qué ignorar';

  @override
  String get ignScopeFile => 'Este archivo';

  @override
  String ignScopeExtension(String ext) {
    return 'Todos los archivos $ext';
  }

  @override
  String get ignScopeFolder => 'Toda la carpeta';

  @override
  String get ignWhere => 'Escribir la regla en';

  @override
  String get ignTargetRoot => '.gitignore en la raíz del repositorio';

  @override
  String ignTargetNearest(String path) {
    return '.gitignore más cercano ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'Solo este clon; nunca se confirma';

  @override
  String get ignAdd => 'Añadir regla';

  @override
  String get apcPaletteOpen => 'Aplicar parche…';

  @override
  String get apcTitle => 'Aplicar parche';

  @override
  String get apcPickPatch => 'Parche o mailbox';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes',
      one: '$count mensaje',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'Los mensajes de commit y los autores de este archivo no se aplican. Los cambios quedan para que los revises y confirmes.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos',
      one: '$count archivo',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Cómo aplicar';

  @override
  String get apcModeWorktree => 'Aplicar al árbol de trabajo';

  @override
  String get apcModeWorktreeHint => 'No se prepara nada';

  @override
  String get apcModeStage => 'Aplicar y preparar';

  @override
  String get apcModeStageHint => 'Los cambios llegan también al índice';

  @override
  String get apcModeThreeWay => 'Fusión a 3 bandas';

  @override
  String get apcModeThreeWayClean =>
      'El parche ya no encaja directamente; una fusión a 3 bandas lo aplica limpiamente';

  @override
  String get apcModeThreeWayConflicts =>
      'El parche ya no encaja; una fusión a 3 bandas dejará conflictos por resolver';

  @override
  String get apcCannotApply => 'Este parche no se aplica al árbol de trabajo.';

  @override
  String get apcApply => 'Aplicar';

  @override
  String get apcTooLarge => 'El archivo de parche es demasiado grande';

  @override
  String get apcReadFailed => 'No se pudo leer el archivo de parche';

  @override
  String get apcAllFiles => 'Todos los archivos';

  @override
  String get apcNotAPatch => 'No es un archivo de parche';

  @override
  String get apcApplied => 'Parche aplicado';

  @override
  String get apcAppliedStaged => 'Parche aplicado y preparado';

  @override
  String get apcConflicts => 'Parche aplicado con conflictos';

  @override
  String get apcConflictsHint =>
      'Resuelve los archivos en conflicto y después confirma.';

  @override
  String get apcApplyFailed => 'No se pudo aplicar el parche';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits seleccionados',
      one: '$count commit seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'Cherry-pick sin confirmar';

  @override
  String get pickClear => 'Borrar';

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
      other: 'Cherry-pick de $count commits sin confirmar',
      one: 'Cherry-pick de $count commit sin confirmar',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle =>
      'Los commits de fusión no se pueden elegir junto con otros';

  @override
  String pickMergeBody(String sha) {
    return '$sha es una fusión. Haz cherry-pick de él por separado para elegir contra qué padre reaplicarlo.';
  }

  @override
  String get boOptions => 'Opciones de blame';

  @override
  String get boIgnoreWhitespace => 'Ignorar espacios en blanco';

  @override
  String get boMovesOff => 'No seguir líneas movidas';

  @override
  String get boMovesWithinFile => 'Seguir líneas movidas dentro del archivo';

  @override
  String get boMovesAcrossFiles => 'Seguir líneas movidas desde otros archivos';

  @override
  String boSkipRevs(String file) {
    return 'Omitir las revisiones listadas en $file';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return 'No se puede usar $file: línea incorrecta «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return 'No se puede leer $file';
  }

  @override
  String get cloOptions => 'Opciones de clonado';

  @override
  String get cloShallow => 'Clon superficial';

  @override
  String get cloDepth => 'Profundidad';

  @override
  String get cloBlobless =>
      'Sin blobs: traer el contenido de los archivos bajo demanda';

  @override
  String get cloBranch => 'Rama';

  @override
  String get cloBranchHint => 'predeterminada del remoto';

  @override
  String get cloSingleBranch => 'Solo esta rama';

  @override
  String get cloSubmodules => 'Incluir submódulos';

  @override
  String get cloBadDepth => 'La profundidad debe ser un número positivo';

  @override
  String get cloBadBranch => 'No es un nombre de rama válido';

  @override
  String get cloShallowBadge => 'Superficial';

  @override
  String get cloShallowTooltip =>
      'Clon superficial: aquí solo está el historial reciente. Haz clic para traer el historial completo.';

  @override
  String get rnTabTitle => 'Novedades';

  @override
  String get rnCloseTab => 'Cerrar notas de la versión';

  @override
  String get rnEmpty => 'No hay notas para esta versión.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Ya hay una operación en curso';

  @override
  String actComplete(String label) {
    return '$label: completado';
  }

  @override
  String actCancelled(String label) {
    return '$label: cancelado';
  }

  @override
  String actFailed(String label) {
    return '$label: error';
  }

  @override
  String get actUnexpectedError => 'Error inesperado';

  @override
  String actHookStopped(String hook, String label) {
    return 'El hook $hook detuvo $label';
  }

  @override
  String get actFetch => 'Fetch';

  @override
  String get actFetchFullHistory => 'Traer el historial completo';

  @override
  String actPruneRemote(String remote) {
    return 'Podar $remote';
  }

  @override
  String get actPull => 'Pull';

  @override
  String get actPush => 'Push';

  @override
  String get actForcePush => 'Push forzado';

  @override
  String actAddRemote(String name) {
    return 'Añadir remoto $name';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Quitar remoto $name';
  }

  @override
  String actEditRemote(String name) {
    return 'Editar remoto $name';
  }

  @override
  String get actLfsNoRemote =>
      'Este repositorio no tiene ningún remoto del que descargar archivos LFS.';

  @override
  String get actLfsPull => 'Pull de archivos LFS';

  @override
  String get actLfsFetchAll => 'Fetch de todos los objetos LFS';

  @override
  String actLfsDownload(String file) {
    return 'Descargar $file';
  }

  @override
  String get actLfsPrunePreview => 'Previsualizar poda de LFS';

  @override
  String get actLfsPrune => 'Podar objetos LFS';

  @override
  String actLfsTrack(String pattern) {
    return 'Seguir $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Dejar de seguir $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source está fuera del repositorio';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return 'No se pudo quitar $pattern de $source';
  }

  @override
  String get actLfsConvert => 'Convertir archivos a LFS';

  @override
  String get actLfsInstallHooks => 'Instalar hooks de LFS';

  @override
  String actLfsLock(String path) {
    return 'Bloquear $path';
  }

  @override
  String actLfsUnlock(String path) {
    return 'Desbloquear $path';
  }

  @override
  String actLfsForceUnlock(String path) {
    return 'Forzar desbloqueo de $path';
  }

  @override
  String get actSubmoduleUpdateAll => 'Actualizar submódulos';

  @override
  String actSubmoduleUpdate(String path) {
    return 'Actualizar $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return 'Actualizar $path al remoto';
  }

  @override
  String get actSubmoduleAdd => 'Añadir submódulo';

  @override
  String get actSubmoduleSync => 'Sincronizar submódulos';

  @override
  String actSubmoduleDeinit(String path) {
    return 'Desinicializar $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return 'Quitar $path';
  }

  @override
  String get actBisectRunning => 'Hay una ejecución de bisect en curso';

  @override
  String get actApplyPatch => 'Aplicar parche';

  @override
  String get actApplyStagePatch => 'Aplicar y preparar parche';

  @override
  String get actApplyPatch3Way => 'Aplicar parche (3 bandas)';

  @override
  String actDiscardFile(String path) {
    return 'Descartar $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return 'Restaurar $path desde $sha';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path no es un archivo en $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path no existe en $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path ya coincide con $sha';
  }

  @override
  String get actDiscardAll => 'Descartar todos los cambios';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar $count archivos',
      one: 'Descartar $count archivo',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Descartar fragmento';

  @override
  String actEditFile(String path) {
    return 'Editar $path';
  }

  @override
  String actCouldNotSave(String path) {
    return 'No se pudo guardar $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule ya está en $file';
  }

  @override
  String actIgnore(String rule) {
    return 'Ignorar $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return 'No se pudo escribir $file';
  }

  @override
  String get actAmendCommit => 'Enmendar commit';

  @override
  String get actMergeCommit => 'Commit de fusión';

  @override
  String get actCommit => 'Commit';

  @override
  String get actUndoDirty =>
      'Hay cambios sin confirmar — confírmalos o guárdalos en un stash antes de deshacer';

  @override
  String get actRedoDirty =>
      'Hay cambios sin confirmar — confírmalos o guárdalos en un stash antes de rehacer';

  @override
  String get actUndo => 'Deshacer';

  @override
  String get actRedo => 'Rehacer';

  @override
  String get actUndoFailed => 'No se pudo deshacer';

  @override
  String get actRedoFailed => 'No se pudo rehacer';

  @override
  String get actUndoButton => 'Deshacer';

  @override
  String actCheckout(String ref) {
    return 'Checkout de $ref';
  }

  @override
  String get actCheckoutLabel => 'Checkout';

  @override
  String actResetBranchTo(String branch, String target) {
    return 'Reset de $branch a $target';
  }

  @override
  String actCreateBranch(String name) {
    return 'Crear rama $name';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Eliminar rama $name';
  }

  @override
  String get actDeleteBranchesLabel => 'Eliminar ramas';

  @override
  String actBranchGone(String name) {
    return '$name: ya no existe';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: ya no está fusionada en $target';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count ramas',
      one: 'Eliminar $count rama',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'Algunas ramas no se eliminaron';

  @override
  String get actRunGc => 'Ejecutar gc';

  @override
  String get actRunMaintenance => 'Ejecutar maintenance';

  @override
  String actDeleteRef(String name) {
    return 'Eliminar $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return 'Se eliminó $name aquí — $upstream sigue en el remoto';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'Renombrar $from → $to';
  }

  @override
  String get actSetUpstream => 'Establecer upstream';

  @override
  String actCreateTag(String name) {
    return 'Crear etiqueta $name';
  }

  @override
  String actDeleteTag(String name) {
    return 'Eliminar etiqueta $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Renombrar etiqueta $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '\"$name\" no es un nombre de etiqueta válido';
  }

  @override
  String actPushTag(String name) {
    return 'Push de la etiqueta $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Eliminar la etiqueta $name en $remote';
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
      'Los commits de fusión no se pueden elegir junto con otros';

  @override
  String actMergePickAlone(String sha) {
    return '$sha es una fusión. Haz cherry-pick de él por separado para elegir contra qué padre reaplicarlo.';
  }

  @override
  String get actUncommittedChanges => 'Cambios sin confirmar';

  @override
  String get actPickNoCommitDirty =>
      'Confirma o guarda en un stash tus cambios antes de hacer cherry-pick sin confirmar.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-pick de $sha sin confirmar';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick de $count commits sin confirmar',
      one: 'Cherry-pick de $count commit sin confirmar',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return 'Cherry-pick de $sha hecho';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick de $count commits hecho',
      one: 'Cherry-pick de $count commit hecho',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'Los cambios están preparados — revísalos y confírmalos.';

  @override
  String get actNothingPicked => 'Conflictos — no se aplicó nada';

  @override
  String get actPickOneByOne =>
      'Haz cherry-pick con commits para resolver los conflictos de uno en uno y después aplica squash.';

  @override
  String actRevert(String sha) {
    return 'Revertir $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Hay un cherry-pick o una reversión sin terminar';

  @override
  String get actSequencerFinishFirst =>
      'Continúalo o abórtalo antes de volver a hacer cherry-pick.';

  @override
  String get actUnresolvedConflicts => 'Conflictos sin resolver';

  @override
  String get actFinishResolution =>
      'Termina o aborta primero la resolución de conflictos.';

  @override
  String get actResolveButton => 'Resolver';

  @override
  String get actResolveConflicts => 'Resolver conflictos';

  @override
  String actResetTo(String target) {
    return 'Reset a $target';
  }

  @override
  String actResetToMixed(String target) {
    return 'Reset a $target (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Reset a $target (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'No se puede hacer reset con conflictos sin resolver';

  @override
  String get actFinishOpFirst =>
      'Termina o aborta primero la operación en curso';

  @override
  String get actCannotMoveCurrent => 'No se puede mover la rama actual';

  @override
  String get actResetInstead => 'Haz reset en su lugar';

  @override
  String actMoveBranch(String name, String target) {
    return 'Mover $name a $target';
  }

  @override
  String actCannotFastForward(String target) {
    return 'No se puede hacer avance rápido de $target';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target tiene commits que $to no tiene';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Avance rápido de $target a $to';
  }

  @override
  String get actStash => 'Stash';

  @override
  String get actBranchFromStash => 'Crear rama desde el stash';

  @override
  String get actRenameStash => 'Renombrar stash';

  @override
  String actApplyFromStash(String path) {
    return 'Aplicar $path desde el stash';
  }

  @override
  String get actApplyHunkFromStash => 'Aplicar fragmento desde el stash';

  @override
  String get actStashApply => 'Stash apply';

  @override
  String get actStashPop => 'Stash pop';

  @override
  String get actStashedChanges => 'Cambios guardados en el stash';

  @override
  String get actDroppedStash => 'Stash eliminado';

  @override
  String get actRestoreStash => 'Restaurar stash';

  @override
  String get actStashDrop => 'Stash drop';

  @override
  String actMerge(String branch) {
    return 'Fusionar $branch';
  }

  @override
  String get actMergeLabel => 'Fusionar';

  @override
  String actMergedStaged(String branch) {
    return 'Se fusionó $branch — preparado, sin confirmar';
  }

  @override
  String actMerged(String branch) {
    return 'Se fusionó $branch';
  }

  @override
  String get actSwitchFinished => 'El cambio de rama ya había terminado.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'No se pudo cambiar a $branch';
  }

  @override
  String get actRebase => 'Rebase';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits de fusión se aplanaron en un historial lineal. Deshacer los restaura.',
      one: 'Un commit de fusión se aplanó en un historial lineal. Deshacer lo restaura.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Mensaje de fixup listo';

  @override
  String get actFixupHint =>
      'Prepara la corrección y confírmala; un rebase con autosquash la integrará.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Detenido en `$command`. Lo que haya iniciado puede seguir en ejecución. Continúa sin ello o aborta.';
  }

  @override
  String get actExecFailed => 'Falló el paso exec';

  @override
  String get actRewordRejected => 'Se rechazó el nuevo mensaje del commit';

  @override
  String get actRebaseBreak => 'Rebase en pausa en un break';

  @override
  String actExecFailedHint(String command) {
    return '`$command` falló. Corrígelo, confirma y después continúa desde el panel Cambios.';
  }

  @override
  String get actRewordRejectedHint =>
      'git lo rechazó — normalmente por un hook de commit. Enmienda el mensaje tú mismo o continúa para conservar el anterior.';

  @override
  String get actBreakHint =>
      'Echa un vistazo o enmienda y después continúa desde el panel Cambios.';

  @override
  String get actSplitReady => 'Commit listo para dividir';

  @override
  String get actSplitHint =>
      'Prepara y confirma sus cambios por partes y después continúa desde el panel Cambios.';

  @override
  String get actCommitMessageEmpty => 'El mensaje del commit está vacío';

  @override
  String get actReword => 'Cambiar mensaje del commit';

  @override
  String get actNotOnBranch => 'El commit no está en la rama actual';

  @override
  String get actCannotEditMessage => 'No se puede editar este mensaje';

  @override
  String get actRewordWouldFlatten =>
      'Reescribirlo reaplicaría un commit de fusión, lo que aplanaría el historial que tiene encima.';

  @override
  String get actCannotSplit => 'No se puede dividir este commit';

  @override
  String get actSplitRootCommit =>
      'El primer commit del historial no tiene un padre contra el que dividirlo.';

  @override
  String get actSplitMergeCommit => 'Un commit de fusión no se puede dividir.';

  @override
  String get actSplitUnfinished => 'Quedan cambios';

  @override
  String get actSplitUnfinishedHint =>
      'Confirma los cambios restantes como otra parte o descártalos, y después continúa.';

  @override
  String get actRebaseInProgress => 'Ya hay un rebase en curso';

  @override
  String get actRebaseFinishFirst =>
      'Termínalo o abórtalo antes de iniciar otro.';

  @override
  String get actAbortRebase => 'Abortar rebase';

  @override
  String get actRebaseRestored => 'La rama está como antes del rebase.';

  @override
  String get actRebasePaused => 'Rebase en pausa';

  @override
  String get actRebaseNothingToResolve =>
      'No hay nada que resolver — continúalo desde el panel Cambios o aborta para volver atrás.';

  @override
  String get actConflictsResolved => 'Conflictos resueltos';

  @override
  String get actReviewThenCommit =>
      'Revisa el resultado preparado y después confírmalo.';

  @override
  String get actReviewThenContinue =>
      'Revisa el resultado preparado y después continúa.';

  @override
  String get actContinueRebase => 'Continuar rebase';

  @override
  String actContinueCherryPick(String sha) {
    return 'Continuar cherry-pick $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Continuar reversión $sha';
  }

  @override
  String get actAbort => 'Abortar';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Ejecución de bisect';

  @override
  String get actBisectStartStep => 'Bisect: iniciar';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: marcar $term';
  }

  @override
  String get actBisectResetStep => 'Bisect: restablecer';

  @override
  String get actBisectRunStep => 'Bisect: ejecutar';

  @override
  String get actBisectLogStep => 'Bisect: registro';

  @override
  String get actBisectDirty =>
      'Confirma o guarda en un stash tus cambios antes de iniciar un bisect.';

  @override
  String get actBisectNeedsBad =>
      'Marca un commit malo para iniciar un bisect.';

  @override
  String get actBisectRunDirty =>
      'Confirma o guarda en un stash tus cambios antes de pasar la búsqueda a un comando: probaría tus ediciones sin confirmar y registraría el veredicto contra el commit que git extrajo.';

  @override
  String get actAddWorktree => 'Añadir worktree';

  @override
  String get actRemoveWorktree => 'Quitar worktree';

  @override
  String get actMoveWorktree => 'Mover worktree';

  @override
  String get actLockWorktree => 'Bloquear worktree';

  @override
  String get actUnlockWorktree => 'Desbloquear worktree';

  @override
  String get actPruneWorktrees => 'Podar worktrees';

  @override
  String get bootClone => 'Clonar';

  @override
  String get bootCreate => 'Crear';

  @override
  String get bootUrlDestRequired => 'La URL y el destino son obligatorios';

  @override
  String get bootBadDepth => 'La profundidad debe ser un número positivo';

  @override
  String get bootBadBranch => 'Nombre de rama no válido';

  @override
  String get bootBadFolder => 'Nombre de carpeta no válido';

  @override
  String get bootOutsideParent =>
      'El destino está fuera del directorio superior';

  @override
  String bootDestExists(String path) {
    return 'El destino ya existe: $path';
  }

  @override
  String get bootNameFolderRequired =>
      'El nombre y la carpeta son obligatorios';

  @override
  String bootFolderExists(String path) {
    return 'La carpeta ya existe: $path';
  }

  @override
  String get bootInitialCommitFailed => 'Falló el commit inicial';

  @override
  String get pfSshKeyFileName =>
      'Nombre del archivo de clave (p. ej. id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Clave generada sin frase de contraseña';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Nombre de clave no válido: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Ya existe una clave llamada $name';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen falló: $detail';
  }

  @override
  String get prefsTabRepository => 'Repositorio';

  @override
  String get rcfgNoRepo =>
      'Abre un repositorio para ver su configuración de git.';

  @override
  String get rcfgWriteTo => 'Escribir en';

  @override
  String get rcfgScopeLocal => 'Este repositorio';

  @override
  String get rcfgScopeGlobal => 'Global';

  @override
  String get rcfgScopeSystem => 'Sistema';

  @override
  String get rcfgScopeWorktree => 'Worktree';

  @override
  String get rcfgScopeCommand => 'Línea de comandos';

  @override
  String get rcfgScopeOther => 'Otro';

  @override
  String get rcfgInherit => 'Heredar';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'En vigor: $value — $scope';
  }

  @override
  String get rcfgNotSet =>
      'En vigor: sin definir — valor predeterminado de git';

  @override
  String get rcfgUserName => 'Nombre';

  @override
  String get rcfgUserEmail => 'Email';

  @override
  String get rcfgPullRebase => 'Pull con rebase';

  @override
  String get rcfgAutoSetupRemote => 'Establecer upstream en el primer push';

  @override
  String get rcfgFetchPrune => 'Podar al hacer fetch';

  @override
  String get rcfgAutocrlf => 'Finales de línea';

  @override
  String get rcfgGpgSign => 'Firmar commits';

  @override
  String get rcfgRerere => 'Reutilizar resoluciones registradas';

  @override
  String get rcfgSave => 'Guardar';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Los commits hechos en Mergelio usan el perfil «$label»: $name <$email>. Estos valores se aplican a git fuera de Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'La estrategia de pull de Mergelio es Rebase, así que Mergelio hace pull con --rebase diga lo que diga esto.';

  @override
  String get rcfgPullMergeApp =>
      'La estrategia de pull de Mergelio es Merge, que lo deja en manos de git: decide este ajuste.';

  @override
  String get rcfgPruneNote =>
      'Mergelio siempre poda al hacer fetch; esto se aplica a git fuera de Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio establece por sí mismo el upstream en el primer push de una rama; esto se aplica a git fuera de Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return 'No se pudo cambiar $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'No se pudo leer la configuración de git: $error';
  }

  @override
  String get extOpenInEditor => 'Abrir en el editor';

  @override
  String get extOpenInDiffTool => 'Abrir en la herramienta de diff';

  @override
  String get extOpenInMergeTool => 'Abrir en la herramienta de fusión';

  @override
  String extOpenInMergeToolNamed(String path) {
    return 'Abrir $path en la herramienta de fusión';
  }

  @override
  String get extMergeTool => 'Herramienta de fusión';

  @override
  String extFileMissing(String path) {
    return '$path no está en el árbol de trabajo';
  }

  @override
  String get extBadCommand => 'No se puede leer el comando del editor';

  @override
  String get extBadCommandHint =>
      'Revisa sus comillas en Preferencias → General → Abrir archivos con.';

  @override
  String extLaunchFailed(String program) {
    return 'No se pudo abrir $program';
  }

  @override
  String get extNoDiffTool => 'No hay ninguna herramienta de diff configurada';

  @override
  String get extNoDiffToolHint =>
      'Configura una con: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool =>
      'No hay ninguna herramienta de fusión configurada';

  @override
  String get extNoMergeToolHint =>
      'Configura una con: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool se ejecuta en un terminal';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio no puede mostrar una herramienta de terminal. Configura una gráfica en diff.guitool o merge.guitool.';

  @override
  String extToolFailed(String tool) {
    return '$tool notificó un error';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path resuelto en $tool';
  }

  @override
  String extStillConflicted(String path) {
    return '$path todavía tiene conflictos';
  }

  @override
  String get extStillConflictedHint =>
      'La herramienta de fusión no notificó éxito, así que git dejó el archivo sin resolver.';

  @override
  String get prefsOpenFilesWith => 'Abrir archivos con';

  @override
  String get extEditorSystem => 'Predeterminado del sistema';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Personalizado';

  @override
  String get extEditorCommandLabel => 'Comando del editor';

  @override
  String get extEditorPlaceholders => 'Se rellenan:';

  @override
  String get extOpenIn => 'Abrir en…';

  @override
  String extTooManyDiffTools(int count) {
    return 'Ya hay $count herramientas de diff abiertas';
  }

  @override
  String get extTooManyDiffToolsHint => 'Cierra una para abrir otra.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path se eliminó en uno de los lados';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Una herramienta de fusión no puede resolver eso. Conserva un lado o elimina el archivo aquí.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return 'Puede que $tool siga abierto';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio dejó de esperarlo. El archivo sigue en conflicto y lo que la herramienta guarde ahora no se preparará.';

  @override
  String get menuAddNote => 'Añadir nota…';

  @override
  String get menuEditNote => 'Editar nota…';

  @override
  String get menuRemoveNote => 'Quitar nota';

  @override
  String get cdNote => 'Nota';

  @override
  String get cdNoteUnreadable => 'No se pudo leer la nota';

  @override
  String get cdCopyNote => 'Copiar nota';

  @override
  String get noteAddTitle => 'Añadir nota';

  @override
  String get noteEditTitle => 'Editar nota';

  @override
  String get noteHint =>
      'Una nota se adjunta al commit sin modificarlo. Guárdala vacía para quitarla. Las notas se quedan en este equipo hasta que hagas push de ellas desde el menú de un remoto.';

  @override
  String get sbPushNotes => 'Push de notas';

  @override
  String get sbFetchNotes => 'Fetch de notas';

  @override
  String actSetNote(String sha) {
    return 'Guardar nota en $sha';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Quitar nota de $sha';
  }

  @override
  String actPushNotes(String remote) {
    return 'Push de notas a $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Fetch de notas desde $remote';
  }

  @override
  String actFetchPr(int number) {
    return 'Fetch del pull request #$number';
  }

  @override
  String actFetchMr(int number) {
    return 'Fetch del merge request !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin no la tiene. Puede que se haya eliminado, o que origin no sea el repositorio en el que se abrió.';

  @override
  String get actPrMovedWhileOpening =>
      'La solicitud cambió mientras se abría. Inténtalo de nuevo.';

  @override
  String get actPrTargetUnusable =>
      'La solicitud apunta a un nombre de rama del que git no puede hacer fetch.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin no tiene la rama $branch, a la que apunta la solicitud.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch ya está al día';
  }

  @override
  String get actNoNotesToPush => 'No hay notas para hacer push';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote no tiene notas';
  }

  @override
  String get mdViewSource => 'Código';

  @override
  String get mdViewRendered => 'Vista previa';

  @override
  String get mdRemoteImageBlocked => 'Las imágenes remotas no se cargan';

  @override
  String get mdSideAbsent => 'El archivo no existe en este lado';

  @override
  String get mdCouldNotOpenLink => 'No se pudo abrir el enlace en el navegador';

  @override
  String ntfOpFinished(String op) {
    return '$op terminado';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op falló: $error';
  }

  @override
  String get ntfCloneFinished => 'Clonado terminado';

  @override
  String ntfCloneFailed(String error) {
    return 'Error al clonar: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref abierto: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref abierto: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref fusionado';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref fusionado';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref cerrado';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref cerrado';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref ya no está abierto';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref ya no está abierto';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI superada en $branch';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI fallida en $branch';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI superada en $branch ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI fallida en $branch ($ref)';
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
      other: '$n PR abiertos',
      one: '$n PR abierto',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR abiertos',
      one: '$n MR abierto',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PR cerrados',
      one: '$n PR cerrado',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR cerrados',
      one: '$n MR cerrado',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI fallida en $n commits',
      one: 'CI fallida en $n commit',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI superada en $n commits',
      one: 'CI superada en $n commit',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Notificaciones';

  @override
  String get ntfMaster => 'Notificaciones de escritorio';

  @override
  String get ntfEventLongOps => 'Fin de operaciones largas';

  @override
  String get ntfEventCi => 'Resultados de CI';

  @override
  String get ntfEventPullRequests => 'Cambios en pull requests';

  @override
  String get ntfLongOpThreshold => 'Notificar operaciones de más de';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n s';
  }

  @override
  String get ntfForgeHelp =>
      'Las notificaciones de CI y de pull requests cubren todos los pull requests abiertos del repositorio, además de la rama actual. Consultan GitHub/GitLab en segundo plano mientras Mergelio no tiene el foco, y solo para los repositorios abiertos que las tengan activadas.';

  @override
  String get ntfRepoSection => 'Notificaciones de este repositorio';

  @override
  String get ntfRepoMasterOff =>
      'Las notificaciones de escritorio están desactivadas en la configuración global, así que no se mostrará nada hasta que se activen.';

  @override
  String ntfUseGlobal(String state) {
    return 'Usar global ($state)';
  }

  @override
  String get ntfOn => 'Activadas';

  @override
  String get ntfOff => 'Desactivadas';

  @override
  String get ntfNoForge =>
      'No hay ninguna cuenta de forja para este repositorio — las notificaciones de CI y de pull requests no pueden funcionar.';

  @override
  String get prefsTabNetwork => 'Red';

  @override
  String get proxyTitle =>
      'Proxy para pull requests y búsqueda de actualizaciones';

  @override
  String get proxyModeAuto => 'Igual que git';

  @override
  String get proxyModeManual => 'Manual';

  @override
  String get proxyModeOff => 'Sin proxy';

  @override
  String get proxyUrlLabel => 'URL del proxy';

  @override
  String get proxyStatusDirect => 'Ahora: conexión directa';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Ahora: conexión directa, definida por $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Ahora: a través de $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Ahora: a través de $address, desde $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting indica un proxy SOCKS o https://, que las solicitudes propias de Mergelio no pueden usar, así que van directas.';
  }

  @override
  String get proxyAutoNote =>
      'Usa http.proxy de la configuración global o del sistema de git y, después, las variables de entorno HTTPS_PROXY, http_proxy y ALL_PROXY, omitiendo los hosts listados en NO_PROXY. Un proxy definido en la configuración de un repositorio solo se aplica a los comandos de git en ese repositorio.';

  @override
  String get proxyGuiEnvNote =>
      'Las apps abiertas desde Finder o el Dock no ven las variables exportadas en un perfil de shell. Configura http.proxy de git para cubrir cualquier forma de inicio.';

  @override
  String get proxyGitNote =>
      'Los comandos propios de Git — fetch, pull, push, clone — siempre siguen la configuración de git.';

  @override
  String get proxyManualNote =>
      'Todas las solicitudes pasan por este proxy, incluidos los hosts listados en NO_PROXY.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'El nombre de usuario y la contraseña de $setting no se pueden enviar: Mergelio necesita ambos, sin \';\' en ninguno y sin \':\' en el nombre de usuario. Un proxy que los requiera rechazará estas solicitudes.';
  }

  @override
  String get proxyForGit => 'Usar este ajuste también para los comandos de git';

  @override
  String get proxyForGitNote =>
      'Fetch, pull, push y clone por https usan este ajuste en lugar de la configuración de proxy propia de git. Un proxy que git tenga configurado para una URL concreta sigue teniendo prioridad, y los remotos ssh no se ven afectados.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version no admite este ajuste; se necesita git 2.31 o posterior, así que los comandos de git mantienen su propia configuración de proxy.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'se conectan',
      one: 'se conecta',
    );
    return 'En $repo, $remotes $_temp0 por ssh, que este ajuste no cubre: git envía el tráfico ssh directamente al servidor.';
  }

  @override
  String get convTitle => 'CONVERSACIÓN';

  @override
  String convTitleCount(int count) {
    return 'CONVERSACIÓN ($count)';
  }

  @override
  String get convCommentsTitle => 'COMENTARIOS';

  @override
  String convCommentsTitleCount(int count) {
    return 'COMENTARIOS ($count)';
  }

  @override
  String get convEmpty => 'Aún no hay comentarios.';

  @override
  String get convApproved => 'Aprobado';

  @override
  String get convChangesRequested => 'Cambios solicitados';

  @override
  String get convCommented => 'Comentado';

  @override
  String get convDismissed => 'Descartado';

  @override
  String convApprovedBy(String names) {
    return 'Aprobado: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Cambios solicitados: $names';
  }

  @override
  String get convOutdated => 'Obsoleto';

  @override
  String get convResolved => 'Resuelto';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Discusión mostrada hasta $dateString. Ábrela en el navegador para ver el resto.';
  }

  @override
  String get convTruncatedUndated =>
      'Solo se muestra parte de la discusión. Ábrela en el navegador para ver el resto.';

  @override
  String get convRefresh => 'Actualizar conversación';

  @override
  String get fwComposerHint => 'Deja un comentario';

  @override
  String get fwComment => 'Comentar';

  @override
  String get fwApprove => 'Aprobar';

  @override
  String get fwRequestChanges => 'Solicitar cambios';

  @override
  String get fwReply => 'Responder';

  @override
  String get fwReplyHint => 'Escribe una respuesta';

  @override
  String get fwSend => 'Enviar';

  @override
  String get fwPosted => 'Comentario publicado';

  @override
  String get fwReplied => 'Respuesta publicada';

  @override
  String get fwApprovedDone => 'Aprobado';

  @override
  String get fwChangesRequestedDone => 'Cambios solicitados';

  @override
  String fwFailed(String forge) {
    return 'No se pudo publicar en $forge';
  }

  @override
  String get fwBlockedOff =>
      'Las acciones en la forja están desactivadas. Actívalas en Preferencias → Credenciales para comentar y revisar aquí.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Añade un token de $forge en Preferencias → Credenciales para comentar y revisar aquí.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Este token solo puede leer. Comentar y revisar requieren el ámbito “$scope”.';
  }

  @override
  String get fwBlockedNoForge =>
      'Este repositorio no está en una forja en la que Mergelio pueda escribir.';

  @override
  String get fwCheckingAccess => 'Comprobando qué puede hacer este token…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge lo rechazó: este token o esta cuenta no pueden hacer eso aquí.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge lo denegó: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge denegó el cambio.';
  }

  @override
  String get pfForgeWrites => 'Permitir acciones en la forja';

  @override
  String get pfForgeWritesBody =>
      'Permite que Mergelio cree pull y merge requests, comente, responda, envíe revisiones, los fusione, cierre o reabra, vuelva a ejecutar la CI fallida, y cree, comente, cierre, reabra y etiquete issues con tu token, cada vez solo cuando hagas clic. Desactivado: Mergelio solo lee de las forjas.';

  @override
  String get fwMaybeSent =>
      'No hubo respuesta a tiempo — puede que se haya publicado de todos modos. Revisa la conversación antes de volver a enviar.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'No se publicó el comentario: $reason';
  }

  @override
  String get fwMerge => 'Fusionar…';

  @override
  String fwMergeTitle(String label, String target) {
    return '¿Fusionar $label en $target?';
  }

  @override
  String get fwMergeMethodMerge => 'Crear un commit de fusión';

  @override
  String get fwMergeMethodSquash => 'Squash y fusionar';

  @override
  String get fwMergeMethodRebase => 'Rebase y fusionar';

  @override
  String get fwMergeConfirm => 'Fusionar';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge hace la fusión en su lado — Mergelio no confirma nada localmente. Haz fetch después para verla aquí. Esto no se puede deshacer desde Mergelio.';
  }

  @override
  String get fwMergedDone => 'Fusionado';

  @override
  String get fwMergeHeadMoved =>
      'Se han hecho push de commits nuevos desde que se abrió esta revisión. Vuelve a abrir la revisión para fusionar lo que has visto.';

  @override
  String get fwMergeNoMethod =>
      'Este repositorio no permite ningún método de fusión que Mergelio pueda usar.';

  @override
  String get fwClose => 'Cerrar';

  @override
  String get fwReopen => 'Reabrir';

  @override
  String get fwClosedDone => 'Cerrado';

  @override
  String get fwReopenedDone => 'Reabierto';

  @override
  String get fwRerun => 'Reejecutar fallidas';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reejecutando $count ejecuciones fallidas',
      one: 'Reejecutando 1 ejecución fallida',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Aquí no hay ninguna ejecución fallida que $forge pueda reejecutar';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count no se pudieron reejecutar',
      one: '1 no se pudo reejecutar',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge muestra ahora un diff distinto para esta solicitud. Vuelve a abrir la revisión para comentar lo que hay ahora.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Comentar la línea $line';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Comentar las líneas $start–$end';
  }

  @override
  String get rcCommentThisLine => 'Comentar esta línea';

  @override
  String get rcCommentHint => 'Comentar estas líneas';

  @override
  String get rcAddToReview => 'Añadir a la revisión';

  @override
  String get rcSave => 'Guardar';

  @override
  String get rcEdit => 'Editar';

  @override
  String get rcDelete => 'Eliminar';

  @override
  String get rcPending => 'Pendiente';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comentarios pendientes',
      one: '1 comentario pendiente',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Enviar revisión…';

  @override
  String get rcDiscard => 'Descartar';

  @override
  String get rcDiscardTitle => '¿Descartar los comentarios pendientes?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se perderán los $count comentarios que escribiste.',
      one: 'Se perderá el comentario que escribiste.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Se escribieron sobre otra versión de esta solicitud, así que ya no se pueden enviar. Copia lo que necesites y después descártalos.';

  @override
  String rcSubmitTitle(String label) {
    return 'Revisar $label';
  }

  @override
  String get rcSummaryHint => 'Resumen (opcional)';

  @override
  String get rcSummaryNeeded => 'Solicitar cambios requiere un resumen.';

  @override
  String get rcSubmit => 'Enviar';

  @override
  String get rcSubmitted => 'Revisión enviada';

  @override
  String get rcDropTitle => '¿Descartar el comentario que estás escribiendo?';

  @override
  String get rcDropBody => 'Se perderá lo que hayas escrito en él.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'Tienes comentarios en borrador sin publicar en esta solicitud en $forge. Publícalos o elimínalos allí primero — enviar esta revisión también los publicaría.';
  }

  @override
  String get rcSubmitDropTitle =>
      '¿Enviar sin el comentario que estás escribiendo?';

  @override
  String get rcSubmitDropBody =>
      'Todavía no forma parte de la revisión y se perderá. Añádelo o guárdalo primero para enviarlo con los demás.';

  @override
  String get rcSubmitDropConfirm => 'Enviar sin él';

  @override
  String rcWhyTwoDot(String mode) {
    return 'Los comentarios de línea se escriben en la vista “$mode” — la que muestra el diff propio de la solicitud.';
  }

  @override
  String get cprTitlePr => 'Crear pull request';

  @override
  String get cprTitleMr => 'Crear merge request';

  @override
  String get cprTitleLabel => 'Título';

  @override
  String get cprDescriptionLabel => 'Descripción';

  @override
  String get cprTargetHint => 'Rama de destino';

  @override
  String get cprDraft => 'Crear como borrador';

  @override
  String cprPublishNote(String branch) {
    return '$branch aún no está en origin. Primero se hará push allí y se configurará para seguirla.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hacer push primero de $count commits nuevos',
      one: 'Hacer push primero de 1 commit nuevo',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Crear';

  @override
  String get cprPushAndCreate => 'Hacer push y crear';

  @override
  String get cprOpenInBrowser => 'Abrir en el navegador';

  @override
  String cprCreatedPr(int number) {
    return 'Pull request #$number creado';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Merge request !$number creado';
  }

  @override
  String get cprOpenReview => 'Revisar';

  @override
  String get cprMaybeCreatedPr =>
      'No hubo respuesta a tiempo — puede que se haya creado de todos modos. Revisa los pull requests antes de volver a crearlo.';

  @override
  String get cprMaybeCreatedMr =>
      'No hubo respuesta a tiempo — puede que se haya creado de todos modos. Revisa los merge requests antes de volver a crearlo.';

  @override
  String actPushBranch(String branch) {
    return 'Push de $branch';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Origin aún no tiene $count commits de $branch — la página de la solicitud solo muestra lo que tiene origin',
      one:
          'Origin aún no tiene 1 commit de $branch — la página de la solicitud solo muestra lo que tiene origin',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Push';

  @override
  String cprAccessUnknown(String forge) {
    return 'No se pudo comprobar qué puede hacer el token de $forge, así que se abrió la página de la solicitud';
  }

  @override
  String get cprOpenedInBrowser => 'Abierto en el navegador';

  @override
  String get cprHintOffPr =>
      'Para crear pull requests en Mergelio, activa “Permitir acciones en la forja” en Preferencias → Credenciales.';

  @override
  String get cprHintOffMr =>
      'Para crear merge requests en Mergelio, activa “Permitir acciones en la forja” en Preferencias → Credenciales.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Para crear pull requests en Mergelio, añade un token de $forge en Preferencias → Credenciales.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Para crear merge requests en Mergelio, añade un token de $forge en Preferencias → Credenciales.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Este token solo puede leer. Crear pull requests en Mergelio requiere el ámbito “$scope”.';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Este token solo puede leer. Crear merge requests en Mergelio requiere el ámbito “$scope”.';
  }

  @override
  String get ixClose => 'Cerrar issue';

  @override
  String get ixReopen => 'Reabrir issue';

  @override
  String get ixClosedDone => 'Issue cerrado';

  @override
  String get ixReopenedDone => 'Issue reabierto';

  @override
  String get ixLabels => 'Etiquetas…';

  @override
  String ixLabelsTitle(int number) {
    return 'Etiquetas de #$number';
  }

  @override
  String get ixLabelsNone =>
      'Este repositorio aún no tiene etiquetas. Las etiquetas se crean en la forja.';

  @override
  String get ixLabelsSave => 'Guardar';

  @override
  String get ixLabelsDone => 'Etiquetas actualizadas';

  @override
  String get ixNew => 'Nuevo issue';

  @override
  String ixCreated(int number) {
    return 'Issue #$number creado';
  }

  @override
  String get ixOpenIssue => 'Abrir';

  @override
  String get ixMaybeCreated =>
      'No hubo respuesta a tiempo — puede que se haya creado de todos modos. Revisa los issues antes de volver a crearlo.';

  @override
  String ixAccessUnknown(String forge) {
    return 'No se pudo comprobar qué puede hacer el token de $forge, así que se abrió la página de nuevo issue';
  }

  @override
  String get ixHintOff =>
      'Para crear issues en Mergelio, activa “Permitir acciones en la forja” en Preferencias → Credenciales.';

  @override
  String ixHintNoToken(String forge) {
    return 'Para crear issues en Mergelio, añade un token de $forge en Preferencias → Credenciales.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Este token solo puede leer. Crear issues en Mergelio requiere el ámbito “$scope”.';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'No se pudo abrir en el navegador la página de nuevo issue';

  @override
  String get prefsTabAi => 'IA';

  @override
  String get aiOllamaTitle => 'Modelos locales (Ollama)';

  @override
  String get aiOllamaEnable => 'Usar modelos locales de Ollama';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio solo se comunica con el servidor de Ollama en la dirección de abajo. No se contacta con nada mientras esto esté desactivado.';

  @override
  String get aiOllamaAddress => 'Dirección del servidor';

  @override
  String get aiOllamaAddressInvalid =>
      'Introduce una dirección http:// o https:// sin nombre de usuario ni contraseña, como http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Comprobando…';

  @override
  String aiOllamaConnected(String version) {
    return 'Conectado — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama no se está ejecutando en $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'Algo respondió en esta dirección, pero no es Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'El servidor respondió con HTTP $code. Si Ollama está detrás de un proxy, comprueba que deja pasar las solicitudes.';
  }

  @override
  String get aiOllamaRefresh => 'Volver a comprobar';

  @override
  String get aiOllamaModel => 'Modelo';

  @override
  String get aiOllamaNoModels =>
      'Aún no hay modelos descargados. Ejecuta “ollama pull <model>” en un terminal y vuelve a comprobar.';

  @override
  String get aiOllamaModelsFailed =>
      'No se pudieron listar los modelos descargados';

  @override
  String get aiOllamaModelNone => 'Elige un modelo';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model ya no está descargado en este servidor';
  }

  @override
  String get aiGenButton => 'Escribir mensaje con IA';

  @override
  String get aiGenTitle => 'Escribiendo el mensaje del commit';

  @override
  String aiGenWorking(String model) {
    return '$model está escribiendo el mensaje…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Para ello, tus cambios se envían a $host.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'No se escribió ningún mensaje: $reason';
  }

  @override
  String get aiGenNothing =>
      'la respuesta del modelo no contenía ningún mensaje';

  @override
  String get aiGenOwnTitle => 'Escribe el mensaje tú mismo';

  @override
  String get aiGenOwnHint =>
      'Este es el mensaje que creó git uniendo los commits combinados con squash. Cámbialo o déjalo como está.';

  @override
  String get aiGenKeep => 'Conservar el mensaje de git';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Commit combinado $index de $count: $subject';
  }

  @override
  String get rbAiSquash =>
      'Escribir con IA los mensajes de los commits combinados';

  @override
  String rbAiSquashHint(String model) {
    return 'Cuando termine el rebase, $model escribirá un mensaje nuevo para cada commit hecho con squash. Puedes cancelarlo y escribir el tuyo.';
  }

  @override
  String get aiMergeButton => 'Sugerir una fusión con IA';

  @override
  String get aiMergeAll => 'Sugerir todo con IA';

  @override
  String get aiMergeTitle => 'Fusionando el conflicto';

  @override
  String aiMergeWorking(String model) {
    return '$model está fusionando el conflicto…';
  }

  @override
  String get aiMergeSuggestion =>
      'Sugerencia de IA — revísala y después úsala o cámbiala. No se resuelve nada hasta que lo hagas.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Conflicto $index de $count en $path';
  }

  @override
  String get mergeLineByLine =>
      'Cada línea se cambió en un solo lado, así que esto se fusiona línea a línea desde la base. Revísalo y después úsalo.';

  @override
  String get aiMergeReplaceTitle => '¿Reemplazar tu edición?';

  @override
  String get aiMergeReplaceBody =>
      'El resultado de este conflicto tiene cambios tuyos. Una nueva sugerencia los reemplaza.';

  @override
  String get aiMergeReplace => 'Reemplazar';

  @override
  String get insTitle => 'Estadísticas del repositorio';

  @override
  String get insPaletteOpen => 'Estadísticas del repositorio…';

  @override
  String get insPeriodAll => 'Todo el historial';

  @override
  String get insPeriodYear => 'Últimos 12 meses';

  @override
  String get insPeriodQuarter => 'Últimos 90 días';

  @override
  String get insPeriodMonth => 'Últimos 30 días';

  @override
  String get insStatCommits => 'Commits';

  @override
  String get insStatContributors => 'Colaboradores';

  @override
  String get insStatLines => 'Líneas cambiadas';

  @override
  String get insStatFiles => 'Archivos cambiados';

  @override
  String get insActivity => 'Actividad de commits';

  @override
  String get insPerWeek => 'por semana';

  @override
  String get insPerMonth => 'por mes';

  @override
  String get insPerYear => 'por año';

  @override
  String get insLoadFailed => 'No se pudo leer el historial.';

  @override
  String get insRetry => 'Reintentar';

  @override
  String insWeekOf(String date) {
    return 'Semana del $date';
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
  String get insContributors => 'Colaboradores';

  @override
  String get insFiles => 'Archivos más modificados';

  @override
  String insShowAll(int count) {
    return 'Mostrar todos ($count)';
  }

  @override
  String get insShowFewer => 'Mostrar menos';

  @override
  String get insOnlyAuthor => 'Mostrar solo el trabajo de esta persona';

  @override
  String get insShowEveryone => 'Mostrar a todos';

  @override
  String get insEmpty => 'No hay commits en este periodo.';

  @override
  String get insFootnote =>
      'Los commits de fusión no se cuentan. Las fechas son cuándo se escribió cada cambio (fecha de autor). Los nombres siguen el .mailmap del repositorio.';

  @override
  String insTruncated(String count) {
    return 'Solo se cuentan los $count commits más recientes.';
  }
}
