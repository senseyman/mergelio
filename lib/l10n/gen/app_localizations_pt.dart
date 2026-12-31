// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get close => 'Fechar';

  @override
  String get apply => 'Aplicar';

  @override
  String get import => 'Importar';

  @override
  String get export => 'Exportar';

  @override
  String get tooltipTerminal => 'Terminal (⌘`)';

  @override
  String get tooltipSearch => 'Pesquisar (⌘F)';

  @override
  String get tooltipPalette => 'Paleta de comandos (⌘K)';

  @override
  String get tooltipPreferences => 'Preferências (⌘,)';

  @override
  String get tooltipProfiles => 'Perfis';

  @override
  String get tooltipProjectFiles => 'Arquivos do projeto';

  @override
  String get tooltipHistory => 'Histórico';

  @override
  String get opFetch => 'Fetch';

  @override
  String get opPull => 'Pull';

  @override
  String get opPullRebase => 'Pull (rebase)';

  @override
  String get opPush => 'Push';

  @override
  String get opPushOrigin => 'Push para origin';

  @override
  String get opForcePush => 'Force push (with lease)';

  @override
  String get opPushOptions => 'Push…';

  @override
  String get welcomeOpen => 'Abrir';

  @override
  String get welcomeRecents => 'Repositórios recentes';

  @override
  String get welcomeNoRecents => 'Nenhum repositório recente ainda';

  @override
  String get prefsTitle => 'Preferências';

  @override
  String get prefsTabGeneral => 'Geral';

  @override
  String get prefsTabAppearance => 'Aparência';

  @override
  String get prefsTabShortcuts => 'Atalhos';

  @override
  String get prefsTabCredentials => 'Credenciais';

  @override
  String get prefsAutoFetch => 'Fetch automático';

  @override
  String get prefsFetchNotesWithFetch => 'Buscar notas a cada fetch';

  @override
  String get prefsAutoFetchInterval => 'Intervalo do fetch automático';

  @override
  String get prefsConfirmDestructive => 'Confirmar ações destrutivas';

  @override
  String get prefsRestoreTabs => 'Restaurar abas ao iniciar';

  @override
  String get prefsZoom => 'Zoom';

  @override
  String get prefsGroupStyle => 'Seletor de grupos';

  @override
  String get prefsPullStrategy => 'Estratégia de pull';

  @override
  String get prefsPullAutostash => 'Autostash no pull';

  @override
  String get prefsDateFormat => 'Formato de data';

  @override
  String get prefsGraphColumns => 'Colunas do grafo';

  @override
  String get prefsCompactRows => 'Linhas compactas';

  @override
  String get prefsLanguage => 'Idioma';

  @override
  String get prefsTheme => 'Tema';

  @override
  String get prefsAccent => 'Destaque';

  @override
  String get prefsBranchColours => 'Cores dos branches';

  @override
  String get prefsResetColours => 'Redefinir cores';

  @override
  String get prefsSavedThemes => 'Temas salvos';

  @override
  String get prefsSaveCurrent => 'Salvar atual…';

  @override
  String get strategyMerge => 'merge';

  @override
  String get strategyRebase => 'rebase';

  @override
  String get dateMedium => 'média';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'curta';

  @override
  String get prefsClockFormat => 'Relógio';

  @override
  String get clock24 => '24 horas';

  @override
  String get clock12 => '12 horas';

  @override
  String get themeDark => 'escuro';

  @override
  String get themeLight => 'claro';

  @override
  String get themeSystem => 'sistema';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get graphHistory => 'HISTÓRICO';

  @override
  String get graphLoadingOlder => 'Carregando commits mais antigos…';

  @override
  String get graphCompact => 'Compacto';

  @override
  String get filterHideMerges => 'Ocultar merges';

  @override
  String get filterHideTags => 'Ocultar tags';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'Nos diffs…';

  @override
  String get searchContentHelp =>
      'Commits que adicionaram ou removeram este texto';

  @override
  String get searchContentRegexHelp =>
      'Commits com uma linha adicionada ou removida que corresponde a esta expressão regular';

  @override
  String get searchRunning => 'Pesquisando…';

  @override
  String get searchNoMatches => 'Nenhum resultado';

  @override
  String get searchAuthorHelp =>
      'Nome ou e-mail, pesquisado em todo o histórico';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Até $count resultados a mais no histórico antigo — carregar mais',
      one: 'Até $count resultado a mais no histórico antigo — carregar mais',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Data';

  @override
  String get filterDateHelp => 'Filtrar pela data de autoria do commit';

  @override
  String get filterDateAny => 'Qualquer data';

  @override
  String get filterDateWeek => 'Últimos 7 dias';

  @override
  String get filterDateMonth => 'Últimos 30 dias';

  @override
  String get filterDateYear => 'Últimos 12 meses';

  @override
  String get filterDateCustom => 'Período personalizado…';

  @override
  String filterDateSince(String date) {
    return 'Desde $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'Até $date';
  }

  @override
  String get menuCheckout => 'Fazer checkout deste commit';

  @override
  String get menuCreateBranch => 'Criar branch aqui';

  @override
  String get menuCreateTag => 'Criar tag aqui';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'Reverter';

  @override
  String get menuRebaseHere => 'Rebase até aqui…';

  @override
  String get menuCreateFixup => 'Preparar fixup para este commit';

  @override
  String get menuResetMixed => 'Redefinir para aqui (--mixed)';

  @override
  String get menuResetHard => 'Redefinir para aqui (--hard)';

  @override
  String get menuEditMessage => 'Editar mensagem…';

  @override
  String get menuSplitCommit => 'Dividir commit…';

  @override
  String get menuCopySummary => 'Copiar resumo';

  @override
  String get menuCopyDescription => 'Copiar descrição';

  @override
  String get menuCopyMessage => 'Copiar mensagem';

  @override
  String get menuCopySha => 'Copiar SHA';

  @override
  String get menuMarkCompare => 'Marcar para comparação';

  @override
  String get menuClearCompareMark => 'Limpar marca de comparação';

  @override
  String menuCompareWith(String ref) {
    return 'Comparar com $ref';
  }

  @override
  String get rewordTitle => 'Editar mensagem do commit';

  @override
  String get commitMessageUnreadable =>
      'Não foi possível ler a mensagem deste commit';

  @override
  String get rewordPushedTitle => 'Reescrever um commit já enviado?';

  @override
  String rewordPushedBody(String branches) {
    return 'Este commit já está em $branches. Alterar a mensagem reescreve o histórico, então o branch vai precisar de um force push e quem já fez pull dele terá que fazer reset.';
  }

  @override
  String get rewordPushedConfirm => 'Reescrever mesmo assim';

  @override
  String splitPushedBody(String branches) {
    return 'Este commit já está em $branches. Dividi-lo reescreve o histórico, então o branch vai precisar de um force push e quem já fez pull dele terá que fazer reset.';
  }

  @override
  String get mergeResolveConflicts => 'Resolver conflitos';

  @override
  String get mergeRebase => 'Rebase';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Reverter $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Merge de $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Merge de $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total resolvidos';
  }

  @override
  String get mergeNextUnresolved => 'Próximo não resolvido';

  @override
  String get mergeAbort => 'Abortar';

  @override
  String get mergeResolve => 'Resolver';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Commit $sha de $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'Alterações da árvore de trabalho';

  @override
  String get a11yCommitGraph => 'Grafo do histórico de commits';

  @override
  String get shellAddRepository => 'Adicionar repositório';

  @override
  String get shellOpenRepoMenu => 'Abrir…';

  @override
  String get shellCloneRepoMenu => 'Clonar…';

  @override
  String get shellCreateRepoMenu => 'Criar…';

  @override
  String get shellOpenRecentMenu => 'Abrir recente';

  @override
  String get shellRepoGroup => 'Grupo de repositórios';

  @override
  String get shellAllGroups => 'Todos';

  @override
  String get shellNewGroup => 'Novo grupo';

  @override
  String get shellNewGroupMenu => 'Novo grupo…';

  @override
  String get shellGroupName => 'Nome do grupo';

  @override
  String get shellRenameGroup => 'Renomear grupo';

  @override
  String get shellRenameMenu => 'Renomear…';

  @override
  String get shellRenameGroupMenu => 'Renomear grupo…';

  @override
  String get shellDeleteGroupTitle => 'Excluir grupo?';

  @override
  String get shellDeleteGroupMenu => 'Excluir grupo…';

  @override
  String shellDeleteGroupBody(String name) {
    return '\"$name\" será removido do seletor. Os repositórios dele continuam abertos, sem grupo.';
  }

  @override
  String get shellCloseTab => 'Fechar aba';

  @override
  String get shellCloseOthers => 'Fechar outras';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Remover de $name';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Mover para $name';
  }

  @override
  String get tabWorktree => 'Worktree';

  @override
  String tabWorktreeOf(String parent) {
    return 'Worktree de $parent';
  }

  @override
  String get wtAdd => 'Adicionar worktree';

  @override
  String get wtLocation => 'Local';

  @override
  String get wtBrowse => 'Procurar…';

  @override
  String get wtNewBranch => 'Novo branch';

  @override
  String get wtFrom => 'a partir de';

  @override
  String get wtExistingBranch => 'Branch existente';

  @override
  String get wtDetachedAt => 'Desanexado em';

  @override
  String wtHeldBy(String name) {
    return '— em $name';
  }

  @override
  String get wtBranchExists => 'Esse branch já existe';

  @override
  String get wtDirNotEmpty => 'Esse diretório não está vazio';

  @override
  String get wtSubmodulesNote =>
      'Os submódulos não recebem checkout em um novo worktree; inicialize-os lá você mesmo.';

  @override
  String get wtOpenInNewTab => 'Abrir em uma nova aba';

  @override
  String get wtRemoveTitle => 'Remover worktree?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Em checkout: $branch';
  }

  @override
  String get wtDirDeleted => 'O diretório será excluído.';

  @override
  String get wtRemove => 'Remover';

  @override
  String get wtHasChangesTitle => 'O worktree tem alterações';

  @override
  String get wtForcingDiscards => 'Forçar descarta essas alterações.';

  @override
  String get wtForceRemove => 'Forçar remoção';

  @override
  String get wtMoveTitle => 'Mover worktree';

  @override
  String get wtAlreadyThere => 'Ele já está nesse local';

  @override
  String wtNewLocationFor(String name) {
    return 'Novo local para $name';
  }

  @override
  String get wtMove => 'Mover';

  @override
  String get wtAlreadyCheckedOut => 'Já em checkout';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch está em checkout no worktree em';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Fazer checkout mesmo assim coloca o branch em dois lugares ao mesmo tempo; commits feitos em um deixam o outro para trás.';

  @override
  String get wtCheckoutAnyway => 'Fazer checkout mesmo assim';

  @override
  String get wtOpenWorktree => 'Abrir worktree';

  @override
  String get wtPruneTitle => 'Podar worktrees obsoletos';

  @override
  String get wtNothingToPrune => 'Nada para podar.';

  @override
  String get wtEntriesWillBeRemoved => 'Estas entradas serão removidas:';

  @override
  String get wtPrune => 'Podar';

  @override
  String get sbRepository => 'Repositório';

  @override
  String get sbCollapse => 'Recolher';

  @override
  String get sbCouldNotRead => 'Não foi possível ler o repositório';

  @override
  String get sbRetry => 'Tentar novamente';

  @override
  String get sbBranches => 'Branches';

  @override
  String get sbNoBranches => 'Nenhum branch';

  @override
  String get sbRemotes => 'Remotos';

  @override
  String get sbNoRemotes => 'Nenhum remoto';

  @override
  String get sbTags => 'Tags';

  @override
  String get sbNoTags => 'Nenhuma tag';

  @override
  String get sbStashes => 'Stashes';

  @override
  String get sbNoStashes => 'Nenhum stash';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'Nenhuma entrada no reflog';

  @override
  String get sbCopySha => 'Copiar SHA';

  @override
  String get sbReflogFailed => 'Não foi possível ler o reflog';

  @override
  String sbReflogTruncated(int count) {
    return 'Mostrando as primeiras $count entradas';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return 'Fazer checkout de $sha?';
  }

  @override
  String get sbReflogDetachBody =>
      'Deixa o HEAD desanexado neste commit. Nenhum branch se move, então você pode voltar ao branch em que estava a qualquer momento.';

  @override
  String get sbReflogDetach => 'Fazer checkout';

  @override
  String get sbReflogFilter => 'Filtrar entradas';

  @override
  String get sbReflogNoMatches => 'Nenhuma entrada correspondente';

  @override
  String get sbBranchFilter => 'Filtrar branches';

  @override
  String get sbBranchNoMatches => 'Nenhum branch correspondente';

  @override
  String get sbClearFilter => 'Limpar filtro';

  @override
  String get grfHide => 'Ocultar no grafo';

  @override
  String get grfShow => 'Mostrar no grafo';

  @override
  String get grfSolo => 'Isolar no grafo';

  @override
  String get grfUnsolo => 'Parar de isolar';

  @override
  String get grfHiddenMark => 'Oculto no grafo';

  @override
  String get grfSoloMark => 'Isolado no grafo';

  @override
  String grfBarSolo(String names) {
    return 'O grafo mostra apenas $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branches ocultos no grafo',
      one: '$count branch oculto no grafo',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Mostrar todos';

  @override
  String get sbSubmodules => 'Submódulos';

  @override
  String get sbNoSubmodules => 'Nenhum submódulo';

  @override
  String get sbAddRemoteRow => 'Adicionar remoto…';

  @override
  String get sbAddRemoteTitle => 'Adicionar remoto';

  @override
  String get sbAdd => 'Adicionar';

  @override
  String get sbAddSubmoduleRow => 'Adicionar submódulo…';

  @override
  String get sbPop => 'Pop';

  @override
  String get sbInit => 'Init';

  @override
  String get sbUpdate => 'Atualizar';

  @override
  String get sbUpdateToRemote => 'Atualizar para o remoto';

  @override
  String get sbSync => 'Sincronizar';

  @override
  String get sbDeinit => 'Deinit';

  @override
  String get sbReset => 'Redefinir';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return 'Redefinir $branch para $upstream?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits não enviados em $branch serão removidos. Isso pode ser desfeito.',
      one:
          '$count commit não enviado em $branch será removido. Isso pode ser desfeito.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch será movido para $upstream. Isso pode ser desfeito.';
  }

  @override
  String get sbCheckout => 'Checkout';

  @override
  String get sbMergeIntoCurrent => 'Merge no atual';

  @override
  String get sbRebaseOntoCurrent => 'Rebase sobre o atual';

  @override
  String get sbCompareWithCurrent => 'Comparar com o atual';

  @override
  String get sbSetUpstreamItem => 'Definir upstream…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Definir upstream de $branch';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'ex.: origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Redefinir para o remoto…';

  @override
  String get sbRenameItem => 'Renomear…';

  @override
  String get sbRenameBranchTitle => 'Renomear branch';

  @override
  String get sbDeleteBranch => 'Excluir branch';

  @override
  String sbDeleteBranchTitle(String branch) {
    return 'Excluir $branch?';
  }

  @override
  String get sbDeleteBranchBody =>
      'A ref do branch será removida. Isso pode ser desfeito.';

  @override
  String get sbDeleteBranchAndRemote => 'Excluir branch e remoto…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return 'Excluir $branch e $upstream?';
  }

  @override
  String get sbDeleteBothBody =>
      'O branch será removido aqui e no remoto. Apenas a parte local pode ser desfeita.';

  @override
  String get sbDeleteBoth => 'Excluir ambos';

  @override
  String sbCheckedOutIn(String name) {
    return 'Em checkout em $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return 'Merge de «$source» em «$target»';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Rebase de «$source» sobre «$target»';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Fast-forward de «$target» até «$source»';
  }

  @override
  String bdMoveHere(String source, String target) {
    return 'Mover «$source» para «$target»';
  }

  @override
  String bdResetSoft(String source, String target) {
    return 'Redefinir «$source» para «$target» (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return 'Redefinir «$source» para «$target» (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return 'Redefinir «$source» para «$target» (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Cherry-pick de «$target» sobre «$source»';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Muda para «$target» e faz merge de «$source» nele.';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Muda para «$source» e reaplica os commits dele sobre «$target».';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Avança «$target» até «$source». Nenhum commit novo é criado.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Aponta «$source» para «$target» sem mudar para ele. Commits que só «$source» tinha podem ficar inalcançáveis; desfazer o restaura.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Move «$source» para «$target». As alterações dos commits deixados para trás continuam preparadas.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Move «$source» para «$target». As alterações dos commits deixados para trás ficam na árvore de trabalho, não preparadas.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Move «$source» para «$target» e descarta os commits deixados para trás. O trabalho sem commit vai para um stash antes.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Muda para «$source» e aplica o commit «$target» sobre ele.';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Clique para mostrar a ponta · clique duas vezes para mudar para $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Clique para mostrar a ponta · clique duas vezes para fazer checkout de $name';
  }

  @override
  String get sbHasLocalBranch => 'Tem um branch local';

  @override
  String sbSwitchTo(String branch) {
    return 'Mudar para $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return 'Fazer checkout de $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return 'Merge de $name no atual';
  }

  @override
  String sbResetToThis(String branch) {
    return 'Redefinir $branch para este';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'O branch será excluído em $remote. Qualquer branch local com o mesmo nome é mantido. Isso não pode ser desfeito.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return 'Excluir $name…';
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
    return 'Remover o remoto $remote?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Os branches de rastreamento remoto dele também são removidos. Desfazer restaura o remoto; faça fetch para trazer os branches de volta.';

  @override
  String get sbRemove => 'Remover';

  @override
  String get sbRemoveRemoteItem => 'Remover remoto…';

  @override
  String get sbPushTag => 'Push da tag';

  @override
  String get sbDeleteRemoteTag => 'Excluir tag no remoto…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return 'Excluir a tag $tag em $remote?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'A tag é removida do remoto. A tag local é mantida, e isso não pode ser desfeito.';

  @override
  String get sbCopyName => 'Copiar nome';

  @override
  String sbCopyNamed(String name) {
    return 'Copiar «$name»';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'Excluir a tag $tag?';
  }

  @override
  String get sbDeleteTagBody =>
      'A tag será removida localmente. Isso pode ser desfeito.';

  @override
  String get sbDeleteTag => 'Excluir tag';

  @override
  String get sbRenameTagTitle => 'Renomear tag';

  @override
  String get sbCheckoutDetached => 'Checkout (HEAD desanexado)';

  @override
  String get sbCreateBranchFromTag => 'Criar branch a partir da tag…';

  @override
  String sbDropStashTitle(String ref) {
    return 'Descartar $ref?';
  }

  @override
  String get sbDropStashBody =>
      'O stash será excluído. Um aviso com Desfazer permite restaurá-lo.';

  @override
  String get sbDrop => 'Descartar';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return 'Remover $name?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'O submódulo em $path será desinicializado e removido do .gitmodules. Isso não pode ser desfeito.';
  }

  @override
  String get discard => 'Descartar';

  @override
  String get create => 'Criar';

  @override
  String get edit => 'Editar';

  @override
  String get rename => 'Renomear';

  @override
  String get commonUnsavedChanges => 'Alterações não salvas';

  @override
  String get commonFileChangedOnDisk => 'Arquivo alterado no disco';

  @override
  String get commonOverwrite => 'Substituir';

  @override
  String get diffDiscardEditsTitle => 'Descartar edições?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'O que você digitou aqui não foi gravado em $path.';
  }

  @override
  String get diffSelectAll => 'Selecionar tudo';

  @override
  String diffDiscardFileTitle(String path) {
    return 'Descartar $path?';
  }

  @override
  String get diffDiscardFileBody =>
      'Isso exclui o arquivo não rastreado. Você pode desfazer.';

  @override
  String get filesEditor => 'Editor';

  @override
  String filesClosePath(String path) {
    return 'Fechar $path';
  }

  @override
  String get filesName => 'Nome';

  @override
  String get filesRenameTitle => 'Renomear';

  @override
  String get filesNewName => 'Novo nome';

  @override
  String filesDeleteTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return 'Descartar as alterações em $name?';
  }

  @override
  String get filesRefresh => 'Atualizar';

  @override
  String get filesCollapse => 'Recolher';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir também $count arquivos não rastreados',
      one: 'Excluir também $count arquivo não rastreado',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'Descartar bloco?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar $count linhas?',
      one: 'Descartar $count linha?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Isso remove as alterações selecionadas da árvore de trabalho. Você pode desfazer.';

  @override
  String get bbOpenRepoFirst => 'Abra um repositório primeiro';

  @override
  String get bbOperationRunning => 'Uma operação já está em andamento';

  @override
  String get bbNoRemote => 'Nenhum remoto configurado';

  @override
  String bbUndoLabelled(String label) {
    return 'Desfazer $label (⌘Z)';
  }

  @override
  String get bbUndo => 'Desfazer (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return 'Refazer $label (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Refazer (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Fetch de origin';

  @override
  String get bbFetchAllRemotes => 'Fetch de todos os remotos';

  @override
  String get bbPullAllRemotes => 'Pull (todos os remotos)';

  @override
  String get bbPullFfOnly => 'Pull (somente fast-forward)';

  @override
  String get bbPullMerge => 'Pull (merge)';

  @override
  String get bbForcePushTitle => 'Force push?';

  @override
  String get bbForcePushBody =>
      'Isso sobrescreve o branch remoto com o seu histórico local (usando --force-with-lease, que ainda recusa se o remoto tiver mudado inesperadamente).';

  @override
  String get bbForcePush => 'Force push';

  @override
  String get bbBranch => 'Branch';

  @override
  String get bbMerge => 'Merge';

  @override
  String get bbStash => 'Stash';

  @override
  String get sbarNoProfile => 'Nenhum perfil';

  @override
  String get sbarNoRepository => 'Nenhum repositório';

  @override
  String get sbarDark => 'Escuro';

  @override
  String get sbarLight => 'Claro';

  @override
  String sbarCancelBusy(String label) {
    return 'Cancelar $label';
  }

  @override
  String get tbComingLater => 'Disponível em uma etapa futura';

  @override
  String get tbTerminal => 'Terminal';

  @override
  String get tbGlobalSearch => 'Pesquisa global';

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
    return 'Ir para: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'agora há pouco';

  @override
  String rmcMinutesAgo(int minutes) {
    return 'há $minutes min';
  }

  @override
  String rmcHoursAgo(int hours) {
    return 'há $hours h';
  }

  @override
  String rmcDaysAgo(int days) {
    return 'há $days d';
  }

  @override
  String get rmcNotFetched => 'Este repositório ainda não fez fetch.';

  @override
  String rmcLastFetched(String age) {
    return 'Último fetch $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return 'Fazer merge a partir de $remote?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source é um branch de rastreamento remoto. Ele só está tão atualizado quanto o último fetch de $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Fazer merge assim mesmo';

  @override
  String get rmcFetchAndMerge => 'Fetch e merge';

  @override
  String get ropCreateBranchTitle => 'Criar branch';

  @override
  String get ropCurrentBranch => 'branch atual';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'Merge em $branch';
  }

  @override
  String get ropCreateTagTitle => 'Criar tag';

  @override
  String get ropTagName => 'Nome da tag';

  @override
  String get ropType => 'Tipo';

  @override
  String get ropTagMessage => 'Mensagem da tag';

  @override
  String get ropTagLightweight => 'leve';

  @override
  String get ropTagAnnotated => 'anotada';

  @override
  String get ropTagSign => 'Assinar tag';

  @override
  String get ropTagSigningKey => 'Chave de assinatura';

  @override
  String get ropTagDefaultKey => 'Chave padrão';

  @override
  String get ropPushTitle => 'Push';

  @override
  String get ropPushRemote => 'Remoto';

  @override
  String get ropPushTags => 'Enviar também todas as tags';

  @override
  String get ropPushNotes => 'Enviar também as notas';

  @override
  String get ropPushForce => 'Forçar (with lease)';

  @override
  String get ropPushNoRemotes =>
      'Este repositório não tem remotos. Adicione um antes de fazer push.';

  @override
  String get ropStashChangesTitle => 'Fazer stash das alterações';

  @override
  String get ropBranchName => 'Nome do branch';

  @override
  String get ropStartFrom => 'Começar de';

  @override
  String get ropCheckoutAfterCreating => 'Fazer checkout após criar';

  @override
  String get ropNoOtherBranches => 'Nenhum outro branch para merge.';

  @override
  String get ropBranchToMerge => 'Branch para merge';

  @override
  String get ropMerge => 'Merge';

  @override
  String get ropSquash => 'Squash (preparar, sem commit)';

  @override
  String get ropNoCommit => 'Preparar o merge, sem commit';

  @override
  String get ropFavorLabel => 'Se os dois lados alteraram as mesmas linhas';

  @override
  String get ropFavorAsk => 'Perguntar';

  @override
  String get ropFavorOurs => 'Nossa versão';

  @override
  String get ropFavorTheirs => 'Versão deles';

  @override
  String get ropMessageOptional => 'Mensagem (opcional)';

  @override
  String get ropOnlyStaged => 'Somente alterações preparadas';

  @override
  String get ropStash => 'Stash';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Reverter o merge $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-pick do merge $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Um merge uniu duas linhas do histórico, então o git precisa saber qual delas manter. As alterações que vieram do outro pai são desfeitas.';

  @override
  String get ropMainlineCherryPickBody =>
      'Um merge não tem um único conjunto de alterações para reaplicar, então o git precisa de um pai para comparar. As alterações que vieram do outro pai são aplicadas.';

  @override
  String ropMainlineParent(int n) {
    return 'Pai $n';
  }

  @override
  String get ropMainlineParentFirst => 'o branch que recebeu o merge';

  @override
  String get ropMainlineParentOther => 'o branch mesclado';

  @override
  String get shellPrevOpUnfinished =>
      'Uma operação anterior pode não ter terminado';

  @override
  String get wtpChanges => 'ALTERAÇÕES';

  @override
  String get wtpDiscardAll => 'Descartar todas as alterações';

  @override
  String get repoRefresh => 'Atualizar';

  @override
  String get repoRefreshTooltip => 'Atualizar (⌘R)';

  @override
  String get wtpUnstaged => 'NÃO PREPARADAS';

  @override
  String get wtpStageAll => 'Preparar tudo';

  @override
  String get wtpStaged => 'PREPARADAS';

  @override
  String get wtpUnstageAll => 'Remover tudo do stage';

  @override
  String wtpAbortTitle(String name) {
    return 'Abortar $name?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'A resolução preparada é descartada e o repositório volta ao ponto onde o $name começou.';
  }

  @override
  String get wtpAbort => 'Abortar';

  @override
  String wtpOpPausedBody(String name) {
    return 'Um $name está pausado. Revise os arquivos preparados e depois continue.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Um merge está aberto. Revise os arquivos preparados e depois faça o commit.';

  @override
  String get wtpBreakPausedBody =>
      'O rebase está pausado em um break. Dê uma olhada, faça commit ou amend se quiser e depois continue.';

  @override
  String get wtpRewordRejectedBody =>
      'O rebase está pausado: a nova mensagem de um commit foi rejeitada, geralmente por um hook de commit. Faça amend da mensagem você mesmo ou continue para manter a antiga.';

  @override
  String get wtpSplitPausedBody =>
      'O rebase está pausado em um commit para editar. Ao dividi-lo, as alterações dele voltam para a árvore de trabalho, não preparadas: prepare e faça commit delas em quantas partes quiser e depois continue.';

  @override
  String wtpExecFailedBody(String command) {
    return 'A etapa exec `$command` falhou. Corrija o problema e faça commit da correção, depois continue — o comando não é executado de novo.';
  }

  @override
  String get wtpShowOutput => 'Mostrar saída';

  @override
  String get wtpHideOutput => 'Ocultar saída';

  @override
  String wtpContinueOp(String name) {
    return 'Continuar $name';
  }

  @override
  String get wtpTreeClean => 'Árvore de trabalho limpa';

  @override
  String get wtpNothingToCommit => 'Nada para commit';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Histórico do arquivo';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'Restaurar esta versão';

  @override
  String get rfvRestoreParentVersion =>
      'Restaurar a versão anterior a este commit';

  @override
  String get wtpDiscardChanges => 'Descartar alterações';

  @override
  String get wtpFinishOpFirst => 'Conclua a operação primeiro';

  @override
  String get wtpFinishOpBody =>
      'Continue ou aborte acima; fazer commit aqui deixaria o restante da sequência abandonado.';

  @override
  String get wtpMessageEmpty => 'A mensagem do commit está vazia';

  @override
  String get wtpNothingStaged => 'Nada preparado para commit';

  @override
  String get wtpCommitted => 'Commit feito';

  @override
  String get wtpCommitFailed => 'Falha no commit';

  @override
  String get wtpSummary => 'Resumo';

  @override
  String get wtpDescription => 'Descrição';

  @override
  String get wtpCoauthorsHint => 'Coautores: Nome <email>, Nome2 <email2>';

  @override
  String get wtpAmend => 'Amend';

  @override
  String get wtpSign => 'Assinar';

  @override
  String get wtpTrailers => 'Trailers';

  @override
  String get wtpSignoff => 'Sign-off';

  @override
  String get wtpSignoffTip =>
      'Adicionar um trailer Signed-off-by para a identidade que faz o commit';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Opções do editor de mensagem';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Limite do assunto: $limit';
  }

  @override
  String get wtpEditTemplate => 'Modelo de mensagem…';

  @override
  String wtpWrapDescription(int width) {
    return 'Quebrar a descrição em $width colunas';
  }

  @override
  String get wtpRecentMessages => 'Mensagens recentes';

  @override
  String get wtpNoRecent => 'Nenhuma mensagem recente';

  @override
  String get wtpScopeHint => 'escopo';

  @override
  String get wtpTypeNone => 'sem tipo';

  @override
  String get wtpBreaking => 'Breaking';

  @override
  String get wtpBreakingTip => 'Marca o assunto com ! como uma breaking change';

  @override
  String get wtpTemplateUntouched => 'Edite o modelo primeiro';

  @override
  String get wtpTemplateUntouchedBody =>
      'A mensagem ainda é exatamente o modelo.';

  @override
  String get wtpTemplateTitle => 'Modelo de mensagem';

  @override
  String wtpTemplateBody(String char) {
    return 'Inicia toda nova mensagem de commit neste repositório. Linhas que começam com $char são orientações e ficam fora do commit. Deixe vazio para usar o commit.template do git ou um .gitmessage na raiz do repositório.';
  }

  @override
  String get wtpTemplateClear => 'Limpar';

  @override
  String get wtpCommit => 'Commit';

  @override
  String get wtpDiscardAllTitle => 'Descartar todas as alterações?';

  @override
  String get wtpDiscardAllBody =>
      'Isso reverte todos os arquivos rastreados ao estado do commit, descartando as alterações preparadas e não preparadas. Você pode desfazer.';

  @override
  String wtpDiscardFileTitle(String path) {
    return 'Descartar as alterações em $path?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Isso reverte o arquivo ao estado do commit, descartando as alterações preparadas e não preparadas. Você pode desfazer.';

  @override
  String get wtsWorktrees => 'Worktrees';

  @override
  String get wtsNoWorktrees => 'Nenhum worktree';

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
  String get wtsPrunable => 'Podável';

  @override
  String get wtsOpenInTab => 'Abrir em aba';

  @override
  String get wtsRevealInFinder => 'Mostrar no Finder';

  @override
  String get wtsMoveMenu => 'Mover…';

  @override
  String get wtsUnlock => 'Desbloquear';

  @override
  String get wtsLockMenu => 'Bloquear…';

  @override
  String get wtsRemoveMenu => 'Remover…';

  @override
  String get cdCommit => 'COMMIT';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Autor';

  @override
  String get cdDate => 'Data';

  @override
  String get cdTagger => 'Autor da tag';

  @override
  String get cdTagUnreadable => 'Não foi possível ler esta tag';

  @override
  String get cdParent => 'Pai';

  @override
  String get cdCoauthored => 'Coautoria';

  @override
  String get cdChangedFiles => 'ARQUIVOS ALTERADOS';

  @override
  String get cdCouldNotRead => 'Não foi possível ler as alterações';

  @override
  String get cdNoChanges => 'Nenhuma alteração';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'COMPARAR';

  @override
  String get cmpSwap => 'Inverter lados';

  @override
  String get cmpNoDifferences => 'Nenhuma diferença';

  @override
  String get cmpCouldNotRead => 'Não foi possível ler a comparação';

  @override
  String get asdTitle => 'Adicionar submódulo';

  @override
  String get asdRepoUrl => 'URL do repositório';

  @override
  String get asdPath => 'Caminho';

  @override
  String get asdPathHint => 'pasta neste repositório';

  @override
  String get asdBranchOptional => 'Branch (opcional)';

  @override
  String get asdBranchHint => 'acompanhar um branch';

  @override
  String get rdName => 'Nome';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return 'Redefinir $branch para $target?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'Isso move o $branch local para $target, descartando todos os commits que não estão no remoto. As alterações sem commit vão para um stash (pode ser desfeito).';
  }

  @override
  String get bsResetAndSwitch => 'Redefinir e mudar';

  @override
  String get wvChanges => 'Alterações';

  @override
  String get wvChangesSub => 'Árvore de trabalho · preparação · commit';

  @override
  String get rdlgCloneTitle => 'Clonar repositório';

  @override
  String get rdlgCreateTitle => 'Criar repositório';

  @override
  String get rdlgFolderName => 'Nome da pasta';

  @override
  String get rdlgFolderHint => 'derivado da URL';

  @override
  String get rdlgDestFolder => 'Pasta de destino';

  @override
  String get rdlgCloning => 'Clonando…';

  @override
  String get rdlgClone => 'Clonar';

  @override
  String get rdlgRepoName => 'Nome do repositório';

  @override
  String get rdlgParentFolder => 'Pasta pai';

  @override
  String get rdlgDefaultBranch => 'Branch padrão';

  @override
  String get rdlgInitReadme => 'Inicializar com README.md';

  @override
  String get rdlgAddGitignore => 'Adicionar um .gitignore vazio';

  @override
  String get rdlgCreating => 'Criando…';

  @override
  String get rdlgChooseFolder => 'Escolher uma pasta…';

  @override
  String get rdlgBrowse => 'Procurar';

  @override
  String get welTitle => 'Bem-vindo ao Mergelio';

  @override
  String get welSubtitle => 'Cliente Git visual e gratuito. Para começar:';

  @override
  String get welCloneSub => 'De uma URL (HTTPS/SSH) para uma pasta';

  @override
  String get welCreateSub => 'Novo repositório local com README/.gitignore';

  @override
  String get welOpenTitle => 'Abrir repositório';

  @override
  String get welOpenSub => 'Escolha uma pasta existente com .git';

  @override
  String get welUnpin => 'Desafixar';

  @override
  String get welPin => 'Fixar';

  @override
  String get welRemoveRecent => 'Remover dos recentes';

  @override
  String get welNotARepo => 'Não é um repositório git';

  @override
  String get welGitUnavailable => 'Não foi possível executar o Git';

  @override
  String get gvSearchCommits => 'Pesquisar commits…';

  @override
  String get gvAuthorFilter => 'Autor…';

  @override
  String get gvPrevMatch => 'Anterior (⇧N)';

  @override
  String get gvNextMatch => 'Próximo (N)';

  @override
  String get gvCloseSearch => 'Fechar (Esc)';

  @override
  String get gvColumns => 'Colunas';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alterações sem commit · $count arquivos',
      one: 'Alterações sem commit · $count arquivo',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle =>
      'Não é possível fazer rebase sobre este commit';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'Os commits acima de $sha incluem um merge, que um rebase achataria.';
  }

  @override
  String get gvNothingToRebaseTitle => 'Nada para rebase';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha já faz parte deste branch e o plano não altera nada.';
  }

  @override
  String gvResetTitle(String sha) {
    return 'Redefinir para $sha?';
  }

  @override
  String get gvResetBody =>
      'Move o branch atual para este commit e descarta todas as alterações sem commit. Isso não pode ser desfeito a partir do disco.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return 'Redefinir para $sha?';
  }

  @override
  String get gvResetMixedBody =>
      'Move o branch atual para este commit e mantém as alterações como edições não preparadas na árvore de trabalho. Isso pode ser desfeito.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Branch';

  @override
  String get cpTypeCommand => 'Digite um comando…';

  @override
  String get termClose => 'Fechar terminal (⌘`)';

  @override
  String get fiHistory => 'Histórico';

  @override
  String get fiCouldNotLoad => 'Não foi possível carregar o histórico';

  @override
  String get fiCouldNotBlame => 'Não foi possível fazer blame deste arquivo';

  @override
  String get forgePullRequests => 'Pull requests';

  @override
  String get forgeNoPullRequests => 'Nenhum pull request aberto';

  @override
  String get forgeMergeRequests => 'Merge requests';

  @override
  String get forgeNoMergeRequests => 'Nenhum merge request aberto';

  @override
  String get forgeIssues => 'Issues';

  @override
  String get forgeNoIssues => 'Nenhuma issue aberta';

  @override
  String get forgeRefresh => 'Atualizar';

  @override
  String get forgeCouldNotOpenPr =>
      'Não foi possível abrir o pull request no navegador';

  @override
  String get forgeCouldNotOpenMr =>
      'Não foi possível abrir o merge request no navegador';

  @override
  String get forgeCouldNotOpenIssue =>
      'Não foi possível abrir a issue no navegador';

  @override
  String get forgeOpenInBrowser => 'Abrir no navegador';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Fazer checkout local como $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return 'Atualizar $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return 'Substituir $branch?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch tem $count commits que a solicitação não tem mais — ela recebeu force push ou rebase, ou os commits foram feitos aqui. Substituir move $branch para o head da solicitação. Desfazer o restaura.',
      one:
          '$branch tem 1 commit que a solicitação não tem mais — ela recebeu force push ou rebase, ou o commit foi feito aqui. Substituir move $branch para o head da solicitação. Desfazer o restaura.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Substituir';

  @override
  String get forgeCreatePr => 'Criar pull request…';

  @override
  String get forgeCreateMr => 'Criar merge request…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'Não foi possível abrir a página de novo pull request no navegador';

  @override
  String get forgeCouldNotOpenNewMr =>
      'Não foi possível abrir a página de novo merge request no navegador';

  @override
  String forgePushBeforePr(String branch) {
    return 'Faça push de $branch para origin primeiro e depois crie o pull request.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Faça push de $branch para origin primeiro e depois crie o merge request.';
  }

  @override
  String get forgeConnectHint =>
      'Sem token: sem atualização automática, 60 requisições por hora. Conecte em Preferências → Credenciais.';

  @override
  String get forgeConnectHintGitlab =>
      'Sem token: sem atualização automática e com um limite compartilhado mais baixo. Conecte em Preferências → Credenciais.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Sem token: sem atualização automática e apenas o que este servidor permite a chamadas anônimas. Conecte em Preferências → Credenciais.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge rejeitou o token salvo. Reconecte em Preferências.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return 'Limite de requisições do $forge atingido. Ele é redefinido às $time.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return 'Limite de requisições do $forge atingido. Tente novamente em breve.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'Este repositório não está visível para o token atual do $forge.';
  }

  @override
  String forgeErrOffline(String forge) {
    return 'Não foi possível acessar o $forge.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge respondeu com um erro ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge enviou uma resposta que esta versão não conseguiu ler.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return 'Conta do $forge';
  }

  @override
  String get forgeAccountConnected => 'Conectado';

  @override
  String get forgeAccountNotConnected => 'Não conectado';

  @override
  String get forgeTokenLabel => 'Token de acesso pessoal';

  @override
  String get forgeConnect => 'Conectar';

  @override
  String get forgeDisconnect => 'Desconectar';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge rejeitou esse token.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Conectado ao $forge.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge aceitou o token, mas nada neste sistema o guardou. Configure um credential helper do git e tente novamente.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return 'Token do $forge removido.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'Não foi possível remover o token do $forge. Ele ainda pode estar armazenado pelo credential helper do git.';
  }

  @override
  String get forgeRateBenefit =>
      'Sem token, o GitHub permite 60 requisições por hora; com um, 5.000. Abrir um repositório custa cerca de 23: uma requisição para cada lista, duas para as verificações de cada pull request e uma para o próprio repositório.';

  @override
  String get forgeRateBenefitGitlab =>
      'Sem token, as requisições ao GitLab compartilham um limite baixo com todos os outros usuários anônimos. Conectar eleva o limite ao da sua própria conta.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return '$remaining de $limit requisições restantes nesta hora.';
  }

  @override
  String get forgeRefreshInterval =>
      'Intervalo de atualização de pull e merge requests';

  @override
  String get forgeAccountsHeading => 'Contas de forge';

  @override
  String get forgeAddAccount => 'Adicionar conta…';

  @override
  String get forgeNoAccounts =>
      'Nenhuma conta ainda. Um token aumenta o limite de requisições do forge e ativa a atualização automática. Um servidor GitHub Enterprise ou GitLab auto-hospedado precisa ser adicionado aqui antes que os repositórios dele sejam reconhecidos.';

  @override
  String get forgeAddAccountTitle => 'Adicionar conta de forge';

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
  String get forgeWhereSelfGitlab => 'GitLab autogerenciado';

  @override
  String get forgeServerUrlLabel => 'URL do servidor';

  @override
  String get forgeUrlInvalid =>
      'Digite o endereço do servidor, como https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'Somente https é suportado: via http o token trafegaria sem criptografia.';

  @override
  String get forgeUrlHasPath =>
      'Um servidor em um subcaminho ainda não é suportado. Digite apenas o host e a porta, se houver.';

  @override
  String get forgeUrlIsCloud => 'Esse é o serviço público. Escolha-o acima.';

  @override
  String get forgeConnectAccount => 'Conectar…';

  @override
  String get forgeReplaceToken => 'Substituir token…';

  @override
  String get forgeRemoveServer => 'Remover';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'Não foi possível remover o token armazenado para $server, então nada foi alterado. Tente novamente ou remova $server primeiro.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return 'Remover $server mesmo assim?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'O Mergelio não conseguiu remover o token de $server do seu credential helper do git. Se você remover o servidor agora, o token pode continuar lá, e você terá que excluí-lo com a ferramenta do próprio helper.';
  }

  @override
  String get forgeRemoveAnyway => 'Remover mesmo assim';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server removido. O token dele ainda pode estar no seu credential helper.';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server removido.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · linha $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · linhas $range';
  }

  @override
  String get lhLineHistory => 'Histórico da linha';

  @override
  String get lhCouldNotLoad => 'Não foi possível carregar o histórico da linha';

  @override
  String get lhNoChanges => 'Nenhum commit alterou estas linhas';

  @override
  String get ftvFlatList => 'Mostrar como lista simples';

  @override
  String get ftvGroupByFolder => 'Agrupar por pasta';

  @override
  String get confirmAction => 'Confirmar';

  @override
  String get pfScCommandPalette => 'Paleta de comandos';

  @override
  String get pfScSearchCommits => 'Pesquisar commits';

  @override
  String get pfScNextPrevMatch => 'Resultado seguinte / anterior da pesquisa';

  @override
  String get pfScPrevNextConflict =>
      'Conflito anterior / seguinte (ferramenta de merge)';

  @override
  String get pfScCommit => 'Commit (no editor de mensagem)';

  @override
  String get pfScCreateBranch => 'Criar branch';

  @override
  String get pfScRefresh => 'Atualizar o repositório';

  @override
  String get pfScCollapsePanel => 'Recolher o painel esquerdo';

  @override
  String get pfScToggleTerminal => 'Mostrar/ocultar terminal';

  @override
  String get pfScZoom => 'Aumentar / diminuir zoom';

  @override
  String get pfScResetZoom => 'Redefinir zoom';

  @override
  String get pfScUndo => 'Desfazer a última ação';

  @override
  String get pfScRedo => 'Refazer';

  @override
  String get pfScPreferences => 'Preferências';

  @override
  String get pfScCloseDialog => 'Fechar diálogo / cancelar';

  @override
  String get pfGenerateSshKey => 'Gerar chave SSH';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Execute ssh-keygen -p -f ~/.ssh/$name para adicionar uma.';
  }

  @override
  String get pfGenerateFailed => 'Falha ao gerar';

  @override
  String get pfAuthentication => 'Autenticação';

  @override
  String get pfAuthBody =>
      'Remotos HTTPS usam o credential helper do git do seu sistema; remotos SSH usam o seu agente SSH e suas chaves. O Mergelio nunca armazena nem lê suas senhas ou chaves privadas — apenas as chaves públicas são listadas aqui.';

  @override
  String get pfSshKeys => 'CHAVES SSH';

  @override
  String get pfGenerateKeyMenu => 'Gerar chave…';

  @override
  String get pfNoSshKeys => 'Nenhuma chave SSH encontrada em ~/.ssh';

  @override
  String get pfCopyPublicKey => 'Copiar chave pública';

  @override
  String get pfPublicKeyCopied => 'Chave pública copiada';

  @override
  String get pfThemeJsonCopied => 'JSON do tema copiado';

  @override
  String get pfImportTheme => 'Importar tema';

  @override
  String get pfPasteThemeJson => 'Cole o JSON do tema';

  @override
  String get pfInvalidThemeJson => 'JSON de tema inválido';

  @override
  String pfThemeApplied(String name) {
    return '\"$name\" aplicado';
  }

  @override
  String get pfSaveTheme => 'Salvar tema';

  @override
  String get pfThemeName => 'Nome do tema';

  @override
  String pfThemeSaved(String name) {
    return '\"$name\" salvo';
  }

  @override
  String get pfCustomColour => 'Cor personalizada';

  @override
  String get pfHexHint => 'Hex (ex.: #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'Não foi possível abrir a pasta de logs: $error';
  }

  @override
  String get lgDiagnosticLogs => 'Logs de diagnóstico';

  @override
  String get lgNotActive => 'O registro em arquivo não está ativo';

  @override
  String get lgReveal => 'Mostrar';

  @override
  String get pdEmpty =>
      'Nenhum perfil ainda. Adicione um para definir sua identidade nos commits.';

  @override
  String get pdUse => 'Usar';

  @override
  String pdDeleteTitle(String label) {
    return 'Excluir o perfil $label?';
  }

  @override
  String get pdDeleteBody =>
      'O perfil é removido. As chaves que ele referencia no chaveiro não são alteradas.';

  @override
  String get pdAddProfile => 'Adicionar perfil';

  @override
  String get pfmNew => 'Novo perfil';

  @override
  String get pfmEdit => 'Editar perfil';

  @override
  String get pfmProfileName => 'Nome do perfil';

  @override
  String get pfmProfileNameHint => 'Trabalho, Pessoal, …';

  @override
  String get pfmDeveloperName => 'Nome do desenvolvedor';

  @override
  String get pfmDeveloperNameHint => 'Seu nome nos commits';

  @override
  String get pfmEmail => 'E-mail';

  @override
  String get fpTitle => 'Crie seu primeiro perfil';

  @override
  String get fpBody =>
      'Todo grupo e repositório pertence a um perfil. Mudar de perfil depois mostra apenas o trabalho daquele perfil.';

  @override
  String get fpCreateProfile => 'Criar perfil';

  @override
  String get mtCurrent => 'Atual';

  @override
  String mtCurrentNamed(String into) {
    return 'Atual — $into';
  }

  @override
  String get mtIncoming => 'Recebida';

  @override
  String mtIncomingNamed(String branch) {
    return 'Recebida — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ precisa de revisão';

  @override
  String get mtResolved => '✓ resolvido';

  @override
  String get mtBothAccepted => 'Ambas aceitas ⚠ precisa de revisão';

  @override
  String get mtAcceptBoth => 'Aceitar ambas';

  @override
  String get mtResult => 'RESULTADO';

  @override
  String get mtUseEdit => 'Usar edição';

  @override
  String get mtAccept => 'Aceitar';

  @override
  String get mtKeepMine => 'Manter a minha';

  @override
  String get mtKeepTheirs => 'Manter a deles';

  @override
  String get mtDeleteFile => 'Excluir arquivo';

  @override
  String get mtBinaryConflict =>
      'Arquivo binário — o git não consegue mesclar o conteúdo. Mantenha uma versão.';

  @override
  String get mtSubmoduleConflict =>
      'Submódulo — os branches apontam para commits diferentes. Mantenha um.';

  @override
  String get mtDeletedByUs =>
      'Excluído neste branch, alterado pelo branch recebido.';

  @override
  String get mtDeletedByThem =>
      'Alterado neste branch, excluído pelo branch recebido.';

  @override
  String get mtAddedByUs => 'Adicionado apenas neste branch.';

  @override
  String get mtAddedByThem => 'Adicionado apenas pelo branch recebido.';

  @override
  String get mtBothDeleted => 'Excluído nos dois branches.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conflitos',
      one: '$count conflito',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Conflito $current de $total';
  }

  @override
  String get mtPrevConflict => 'Conflito anterior (⌥↑)';

  @override
  String get mtNextConflict => 'Próximo conflito (⌥↓)';

  @override
  String get rbPick => 'manter este commit como está';

  @override
  String get rbReword => 'manter este commit, alterar a mensagem';

  @override
  String get rbSquash => 'mesclar no commit acima, manter as duas mensagens';

  @override
  String get rbFixup => 'mesclar no commit acima, descartar a mensagem dele';

  @override
  String get rbDrop => 'remover este commit completamente';

  @override
  String get rbExec =>
      'executar um comando de shell aqui; se falhar, o rebase pausa';

  @override
  String get rbBreak =>
      'pausar aqui para você dar uma olhada ou fazer amend, depois continuar';

  @override
  String get rbEdit =>
      'parar neste commit para que ele possa ser dividido em vários';

  @override
  String get rbPresetAsIs => 'Mover commits como estão';

  @override
  String get rbPresetSquashAll => 'Squash em um único commit';

  @override
  String get rbPresetSquashKeepFirst => 'Squash, manter a primeira mensagem';

  @override
  String rbSummaryAsIs(int count) {
    return 'Reaplicar todos os $count commits sobre a nova base. O histórico mantém o formato.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Combinar todos os $count em um único commit; todas as mensagens são mantidas, uma após a outra.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Combinar todos os $count em um único commit; apenas a primeira mensagem é mantida.';
  }

  @override
  String get rbTitle => 'Rebase interativo';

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
  String get rbNeedsTwo => 'Precisa de pelo menos 2 commits.';

  @override
  String get rbCustomize => 'Personalizar por commit';

  @override
  String get rbCustomizeHint =>
      'Escolha uma ação para cada commit ou arraste para reordená-los.';

  @override
  String get rbAutosquash => 'Incorporar commits de fixup nos seus alvos';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits fixup!/squash! encontrados — cada um vai para baixo do commit que nomeia.',
      one:
          '$count commit fixup!/squash! encontrado — ele vai para baixo do commit que nomeia.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ em $target';
  }

  @override
  String get rbUpdateRefs => 'Mover também os branches empilhados';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches apontam para estes commits e vão acompanhá-los.';
  }

  @override
  String get rbAddExec => 'Adicionar etapa exec';

  @override
  String get rbAddBreak => 'Adicionar break';

  @override
  String get rbExecFieldHint => 'Comando de shell, ex.: flutter test';

  @override
  String get rbRemoveStep => 'Remover etapa';

  @override
  String get rbExecConfirmTitle => 'Executar estes comandos?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Estes $count comandos são executados no repositório entre os commits, exatamente como escritos. Se um falhar, o rebase pausa ali.',
      one:
          '$count comando é executado no repositório entre os commits, exatamente como escrito. Se falhar, o rebase pausa ali.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Executar rebase';

  @override
  String get dlgEditCommitMessage => 'Editar mensagem do commit';

  @override
  String dlgUnsavedOne(String path) {
    return '$path tem alterações que não estão no disco.';
  }

  @override
  String get dlgUnsavedMany =>
      'Estes arquivos têm alterações que não estão no disco:';

  @override
  String fteConflictBody(String name) {
    return 'Outro programa gravou $name enquanto ele estava aberto aqui. Salvar substitui essas alterações por este texto.';
  }

  @override
  String get fteCouldNotOpen => 'Não foi possível abrir este arquivo';

  @override
  String get fteNoResults => 'Nenhum resultado';

  @override
  String get fteFind => 'Localizar';

  @override
  String get fteReplaceWith => 'Substituir por';

  @override
  String get fteMatchCase => 'Diferenciar maiúsculas';

  @override
  String get ftePreviousMatch => 'Resultado anterior';

  @override
  String get fteNextMatch => 'Próximo resultado';

  @override
  String get fteReplaceThis => 'Substituir este resultado';

  @override
  String get fteReplaceAll => 'Substituir tudo';

  @override
  String get diffEditingWorkingTree =>
      'Editando a árvore de trabalho — as alterações salvas ficam não preparadas';

  @override
  String get diffStageSelectedLines => 'Preparar as linhas selecionadas';

  @override
  String get diffUnstageSelectedLines =>
      'Remover as linhas selecionadas do stage';

  @override
  String get diffDiscardSelectedLines => 'Descartar as linhas selecionadas';

  @override
  String diffUnsavedBody(String path) {
    return 'O que você digitou em $path não foi gravado na árvore de trabalho.';
  }

  @override
  String get diffUncommittedWorkingTree =>
      'Alterações sem commit · árvore de trabalho';

  @override
  String get diffStageFile => 'Preparar arquivo';

  @override
  String get diffUnstageFile => 'Remover arquivo do stage';

  @override
  String get diffShowWholeFile => 'Mostrar o arquivo inteiro';

  @override
  String get diffOptions => 'Opções do diff';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas',
      one: '$count linha',
    );
    return 'Contexto: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Mostrar espaços em branco';

  @override
  String get diffWhitespaceIgnoreChange =>
      'Ignorar alterações de espaços em branco';

  @override
  String get diffWhitespaceIgnoreAll => 'Ignorar todos os espaços em branco';

  @override
  String get diffWhitespaceNotice =>
      'Os espaços em branco estão ocultos, então blocos e linhas não podem ser preparados nem descartados aqui. Mostre os espaços em branco para usá-los.';

  @override
  String get diffWhitespaceOnly => 'Apenas espaços em branco foram alterados';

  @override
  String get diffMoreActions => 'Mais ações';

  @override
  String get diffViewInline => 'Em linha';

  @override
  String get diffViewSplit => 'Lado a lado';

  @override
  String get diffCouldNotLoad => 'Não foi possível carregar o diff';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Armazenado com Git LFS';

  @override
  String get lfsCardModified => 'Objeto LFS';

  @override
  String get lfsCardAdded => 'Objeto LFS adicionado';

  @override
  String get lfsCardDeleted => 'Objeto LFS excluído';

  @override
  String get lfsCardMovedIn => 'Movido para o LFS';

  @override
  String get lfsCardMovedOut => 'Removido do LFS';

  @override
  String get lfsDownloaded => 'Baixado';

  @override
  String get lfsNotDownloaded => 'Não baixado';

  @override
  String get lfsToolMissing =>
      'O git-lfs não está instalado — os arquivos aparecem como ponteiros';

  @override
  String get lfsMismatch =>
      'Rastreado pelo LFS, mas armazenado como blob comum';

  @override
  String get lfsShowTextDiff => 'Mostrar diff de texto';

  @override
  String get lfsBannerText =>
      'Este repositório armazena arquivos com Git LFS, mas o git-lfs não está instalado. Os arquivos aparecem como ponteiros até você instalá-lo.';

  @override
  String get lfsBannerDismiss => 'Dispensar';

  @override
  String get lfsInstallHomebrew =>
      'Instale com `brew install git-lfs` e depois execute `git lfs install`.';

  @override
  String get lfsInstallGitForWindows =>
      'O Git for Windows já o inclui — reinstale com Git LFS selecionado e depois execute `git lfs install`.';

  @override
  String get lfsInstallPackageManager =>
      'Instale o git-lfs com o seu gerenciador de pacotes e depois execute `git lfs install`.';

  @override
  String get lfsOpPull => 'Pull de arquivos LFS';

  @override
  String get lfsOpFetchAll => 'Fetch de todos os objetos LFS';

  @override
  String get lfsOpPrune => 'Podar objetos LFS…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos LFS não foram baixados',
      one: '$count arquivo LFS não foi baixado',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Baixar';

  @override
  String get lfsNoRemote => 'Nenhum remoto de onde baixar';

  @override
  String get lfsDownloadUnsafePath =>
      'O nome deste arquivo não permite baixá-lo isoladamente — use Pull de arquivos LFS.';

  @override
  String get lfsPruneNothing => 'Nada para podar';

  @override
  String get lfsPruneUnreadable => 'Não foi possível pré-visualizar a poda';

  @override
  String get lfsPruneTitle => 'Podar objetos LFS';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remover $count objetos LFS baixados?',
      one: 'Remover $count objeto LFS baixado?',
    );
    return '$_temp0 Eles não são necessários para os commits recentes e podem ser baixados novamente.';
  }

  @override
  String get lfsPruneConfirm => 'Podar';

  @override
  String lfsTrackExtension(String pattern) {
    return 'Rastrear $pattern com LFS';
  }

  @override
  String get lfsTrackFile => 'Rastrear este arquivo com LFS';

  @override
  String get lfsUntrack => 'Parar de rastrear com LFS…';

  @override
  String get lfsUntrackTitle => 'Parar de rastrear com LFS';

  @override
  String get lfsUntrackBody =>
      'Escolha o padrão a remover do .gitattributes. Os arquivos já armazenados no LFS continuam lá.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos com commit correspondem, mas não estão no LFS',
      one: '$count arquivo com commit corresponde, mas não está no LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Converter…';

  @override
  String get lfsConvertTitle => 'Converter arquivos para LFS';

  @override
  String get lfsConvertBody =>
      'Isso prepara estes arquivos como ponteiros LFS, junto com a alteração no .gitattributes que os torna ponteiros, incluindo as edições que você tiver neles. Nenhum commit é feito.';

  @override
  String lfsConvertMore(int count) {
    return 'e mais $count';
  }

  @override
  String get lfsConvertConfirm => 'Preparar como LFS';

  @override
  String get lfsPushHookTitle => 'Os hooks do LFS não estão instalados';

  @override
  String get lfsPushHookBody =>
      'Este repositório armazena arquivos com Git LFS, mas fazer push daqui enviaria apenas ponteiros — os hooks do LFS não estão instalados.';

  @override
  String get lfsPushInstallAndPush => 'Instalar hooks do LFS e fazer push';

  @override
  String get lfsPushHookNotRunnable =>
      'O hook pre-push existe, mas o git não vai executá-lo porque o arquivo não é executável. Nada foi enviado.';

  @override
  String get lfsLockChipYou => 'Você';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Bloqueado por $owner · $age';
  }

  @override
  String get lfsLockFile => 'Bloquear arquivo';

  @override
  String get lfsUnlockFile => 'Desbloquear arquivo';

  @override
  String get lfsForceUnlock => 'Forçar desbloqueio…';

  @override
  String get lfsForceUnlockTitle => 'Quebrar o bloqueio de outra pessoa';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Bloqueado por $owner ($age). Quebrar o bloqueio não impede que essa pessoa faça push das alterações dela, e ela pode perder trabalho.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Quebrar bloqueio';

  @override
  String get lfsLocksSection => 'Bloqueios';

  @override
  String get lfsLocksYours => 'Seus';

  @override
  String get lfsLocksOthers => 'De outros';

  @override
  String get lfsLocksRefresh => 'Atualizar';

  @override
  String get lfsLocksStale =>
      'Não foi possível atualizar os bloqueios — mostrando a última lista conhecida';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e mais $count',
      one: 'e mais $count',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e mais $count+',
      one: 'e mais $count+',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Bloqueado por $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Bloqueado por $owner. Quebrar o bloqueio não impede que essa pessoa faça push das alterações dela, e ela pode perder trabalho.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Última atualização: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'O servidor deste repositório não suporta bloqueio de arquivos.';

  @override
  String get lfsPushLockedTitle => 'Arquivos bloqueados por outra pessoa';

  @override
  String get lfsPushLockedBody =>
      'Estes arquivos estão bloqueados por outra pessoa. Fazer push de alterações neles pode sobrescrever o trabalho dela.';

  @override
  String get lfsPushAnyway => 'Fazer push mesmo assim';

  @override
  String get lfsPushToolTitle => 'O git-lfs não está instalado';

  @override
  String get lfsPushToolBody =>
      'Este repositório armazena arquivos com Git LFS. Fazer push sem o git-lfs envia ponteiros sem o conteúdo deles.';

  @override
  String get diffCouldNotStage => 'Não foi possível preparar';

  @override
  String get diffCouldNotUnstage => 'Não foi possível remover do stage';

  @override
  String get diffCouldNotDiscard => 'Não foi possível descartar';

  @override
  String get diffStageHunk => 'Preparar bloco';

  @override
  String get diffUnstageHunk => 'Remover bloco do stage';

  @override
  String get diffDiscardHunk => 'Descartar bloco';

  @override
  String get diffUnstagedLabel => 'Não preparadas';

  @override
  String get diffStagedLabel => 'Preparadas';

  @override
  String get fepOpenAFile => 'Abra um arquivo para editá-lo';

  @override
  String get fepDeletedOnDisk => 'Excluído do disco — salvar está desativado';

  @override
  String get pnpNewFileMenu => 'Novo arquivo…';

  @override
  String get pnpNewFolderMenu => 'Nova pasta…';

  @override
  String get pnpRenameMenu => 'Renomear…';

  @override
  String get pnpDeleteMenu => 'Excluir…';

  @override
  String get pnpStage => 'Preparar';

  @override
  String get pnpUnstage => 'Remover do stage';

  @override
  String get pnpDiscardMenu => 'Descartar alterações…';

  @override
  String get pnpShowHistory => 'Mostrar histórico';

  @override
  String get pnpRevealInFinder => 'Mostrar no Finder';

  @override
  String get pnpShowInExplorer => 'Mostrar no Explorer';

  @override
  String get pnpOpenContainingFolder => 'Abrir a pasta que o contém';

  @override
  String get pnpNewFile => 'Novo arquivo';

  @override
  String get pnpNewFolder => 'Nova pasta';

  @override
  String get pnpDeleteFolderBody =>
      'A pasta e tudo o que há nela são removidos do disco, não apenas do git.';

  @override
  String get pnpDeleteFileBody =>
      'O arquivo é removido do disco, não apenas do git.';

  @override
  String get pnpDiscardUntrackedBody =>
      'O arquivo não é rastreado, então descartar o exclui.';

  @override
  String get pnpDiscardTrackedBody =>
      'O arquivo volta ao que era no último commit.';

  @override
  String get pnpCouldNotOpenFileManager =>
      'Não foi possível abrir o gerenciador de arquivos';

  @override
  String get pnpOperationFailed => 'A operação falhou';

  @override
  String pnpMore(int count) {
    return '…mais $count';
  }

  @override
  String get pnpProject => 'Projeto';

  @override
  String get pnpShowIgnored => 'Mostrar arquivos ignorados';

  @override
  String get pnpHideIgnored => 'Ocultar arquivos ignorados';

  @override
  String get prefsTabUpdates => 'Atualizações';

  @override
  String updateBannerAvailable(String version) {
    return 'O Mergelio $version está disponível';
  }

  @override
  String get updateBannerDownloading => 'Baixando atualização…';

  @override
  String get updateBannerReady => 'Atualização pronta para instalar';

  @override
  String get updateActionDownload => 'Baixar';

  @override
  String get updateActionInstall => 'Instalar e reiniciar';

  @override
  String get updateActionNotes => 'Notas da versão';

  @override
  String get updateActionSkip => 'Ignorar esta versão';

  @override
  String get updateActionLater => 'Mais tarde';

  @override
  String get updateBlockedBusy => 'Aguardando a operação atual terminar';

  @override
  String get updateManualNone => 'O Mergelio está atualizado';

  @override
  String get updateManualFailed => 'Não foi possível verificar atualizações';

  @override
  String get updateLinuxHint => 'Instale pelo seu gerenciador de pacotes';

  @override
  String get updateConsentTitle => 'Verificar atualizações?';

  @override
  String get updateConsentBody =>
      'O Mergelio pode verificar no GitHub uma vez por dia se há uma nova versão. Nenhuma conta, nenhum identificador, nada sobre os seus repositórios é enviado.';

  @override
  String get updateConsentYes => 'Verificar atualizações';

  @override
  String get updateConsentNo => 'Não verificar';

  @override
  String updatePrefsCurrent(String version) {
    return 'Versão atual: $version';
  }

  @override
  String get updatePrefsAuto => 'Verificar atualizações automaticamente';

  @override
  String get updatePrefsCheckNow => 'Verificar agora';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Última verificação: $when';
  }

  @override
  String get updatePrefsNever => 'nunca';

  @override
  String get askpassTitle => 'Autenticação necessária';

  @override
  String get askpassFallback => 'Digite suas credenciais';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Sim';

  @override
  String get askpassNo => 'Não';

  @override
  String get forgeAgoNow => 'agora';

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
      'Bisect em andamento. Marque um commit que você sabe que está bom.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisões restantes',
      one: '$count revisão restante',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'cerca de $count etapas',
      one: 'cerca de $count etapa',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return 'Testando $sha';
  }

  @override
  String get bisectGood => 'Bom';

  @override
  String get bisectBad => 'Ruim';

  @override
  String get bisectSkip => 'Pular';

  @override
  String get bisectReset => 'Redefinir bisect';

  @override
  String get bisectLog => 'Log';

  @override
  String get bisectLogFailed => 'Não foi possível ler o log do bisect.';

  @override
  String get bisectLogEmpty => 'Nenhum veredito registrado ainda.';

  @override
  String get bisectFirstBadTitle => 'Primeiro commit ruim';

  @override
  String get bisectJumpToCommit => 'Ir para o commit';

  @override
  String get bisectCopySha => 'Copiar SHA';

  @override
  String get bisectCopyFixup => 'Copiar fixup!';

  @override
  String get bisectRevertCommit => 'Reverter este commit';

  @override
  String get bisectRevertNotLoaded =>
      'Este commit está fora do histórico carregado. Role o grafo para carregá-lo e depois reverta-o a partir da linha dele.';

  @override
  String get bisectPillGood => 'bom';

  @override
  String get bisectPillBad => 'ruim';

  @override
  String get bisectPillSkip => 'pulado';

  @override
  String get bisectMenuStart => 'Iniciar bisect a partir daqui';

  @override
  String get bisectMenuGood => 'Marcar como bom';

  @override
  String get bisectMenuBad => 'Marcar como ruim';

  @override
  String get bisectMenuSkip => 'Pular este commit';

  @override
  String get bisectQuitTitle => 'Bisect em andamento';

  @override
  String get bisectQuitBody =>
      'Sair, ou fechar este repositório, o deixa com HEAD desanexado. Redefinir o bisect primeiro?';

  @override
  String get bisectQuitAnyway => 'Continuar mesmo assim';

  @override
  String get bisectNoMarks =>
      'Bisect em andamento. Marque um commit ruim para começar.';

  @override
  String get bisectUnreadable => 'Não foi possível ler o estado do bisect';

  @override
  String get bisectRun => 'Executar um comando…';

  @override
  String get bisectRunTitle => 'Executar um comando para o bisect';

  @override
  String get bisectRunHint => 'Comando para testar cada commit';

  @override
  String get bisectRunWillExecute => 'Será executado:';

  @override
  String get bisectRunTreeWarning =>
      'Um comando que modifica arquivos rastreados vai interromper a execução.';

  @override
  String get bisectRunStart => 'Executar';

  @override
  String bisectRunning(String command) {
    return 'Executando $command';
  }

  @override
  String get bisectRunExhausted =>
      'Todos os commits restantes foram pulados, então o git não consegue restringir mais.';

  @override
  String get bisectRunUnrunnable =>
      'Não foi possível executar o seu comando. Verifique se ele existe e é executável.';

  @override
  String get bisectRunTreeDirtied =>
      'O seu comando modificou arquivos rastreados, então o git não conseguiu fazer checkout do próximo commit.';

  @override
  String get bisectRunCancelled =>
      'Execução cancelada. As marcações registradas até agora são mantidas.';

  @override
  String get mntTitle => 'Manutenção do repositório';

  @override
  String get mntPaletteOpen => 'Manutenção do repositório…';

  @override
  String get bcTitle => 'Limpar branches';

  @override
  String get bcOpen => 'Limpar branches…';

  @override
  String get mntStorage => 'Armazenamento';

  @override
  String mntStorageTotal(String size) {
    return 'Dados do Git: $size';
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
  String get mntLoose => 'Objetos soltos';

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
  String get mntOther => 'Outros dados do Git';

  @override
  String get mntStorageNote =>
      'Os arquivos da árvore de trabalho não são contados.';

  @override
  String mntReadFailed(String error) {
    return 'Não foi possível ler isto: $error';
  }

  @override
  String get mntBlobs => 'Maiores arquivos do histórico';

  @override
  String get mntBlobsIntro =>
      'Examina todos os objetos do histórico do repositório. Em um repositório grande, isso pode levar vários minutos.';

  @override
  String get mntScan => 'Examinar';

  @override
  String get mntRescan => 'Examinar novamente';

  @override
  String get mntScanning => 'Examinando o histórico…';

  @override
  String mntScannedAt(String when) {
    return 'Examinado $when';
  }

  @override
  String get mntScanStale =>
      'Desatualizado: branches ou tags se moveram desde este exame';

  @override
  String mntScanFailed(String error) {
    return 'Falha no exame: $error';
  }

  @override
  String get mntNoBlobs => 'Nenhum arquivo no histórico.';

  @override
  String get mntNoPath => '(sem caminho)';

  @override
  String get mntNoCommit => 'fora do histórico de qualquer branch ou tag';

  @override
  String get mntBranches => 'Branches';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'Com merge em $trunk, ou sem alterações há $days dias, ou cujo upstream não existe mais.';
  }

  @override
  String get mntNoBranches => 'Nenhum branch com merge ou obsoleto.';

  @override
  String get mntTagMerged => 'com merge';

  @override
  String get mntTagStale => 'obsoleto';

  @override
  String get mntTagGone => 'upstream sumiu';

  @override
  String mntHeldBy(String path) {
    return 'em checkout em $path';
  }

  @override
  String get mntSelectAll => 'Selecionar tudo';

  @override
  String get mntSelectMerged => 'Selecionar com merge';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count branches',
      one: 'Excluir $count branch',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Excluir branches';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count branches?',
      one: 'Excluir $count branch?',
    );
    return '$_temp0 Desfazer os restaura.';
  }

  @override
  String get mntDeleteForce =>
      'Estes não tiveram merge e serão excluídos à força. Os commits deles continuam alcançáveis apenas pelo reflog:';

  @override
  String get mntDeleteConfirm => 'Excluir';

  @override
  String get mntWorktrees => 'Worktrees';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worktrees apontam para diretórios inexistentes',
      one: '$count worktree aponta para um diretório inexistente',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'Nada para podar.';

  @override
  String get mntPrune => 'Podar…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'O próximo gc expiraria $count entradas do reflog.',
      one: 'O próximo gc expiraria $count entrada do reflog.',
      zero: 'O próximo gc não expiraria nenhuma entrada do reflog.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Manutenção geral';

  @override
  String get mntHousekeepingHint =>
      'Reempacota objetos e remove os inalcançáveis que o git considera expirados. O Mergelio nunca executa isso por conta própria.';

  @override
  String get mntRunGc => 'Executar gc';

  @override
  String get mntRunMaintenance => 'Executar maintenance';

  @override
  String get mntGcTitle => 'Executar git gc?';

  @override
  String get mntGcBody =>
      'O git gc reempacota o repositório e exclui objetos inalcançáveis mais antigos que as configurações de expiração. Pode demorar e pode ser cancelado pela barra de status.';

  @override
  String get mntMaintenanceTitle => 'Executar git maintenance?';

  @override
  String get mntMaintenanceBody =>
      'Executa as tarefas de manutenção que a configuração deste repositório ativa (gc quando nenhuma está definida). Pode demorar e pode ser cancelado pela barra de status.';

  @override
  String get mntRun => 'Executar';

  @override
  String mntSizeChange(String before, String after) {
    return 'Dados do Git: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'em checkout em $path, que não existe mais. Pode os worktrees primeiro.';
  }

  @override
  String get mntShowCommit => 'Mostrar este commit no grafo';

  @override
  String get bdSideBySide => 'Lado a lado';

  @override
  String get bdSwipe => 'Deslizar';

  @override
  String get bdOnionSkin => 'Sobreposição';

  @override
  String get bdDifference => 'Diferença';

  @override
  String get bdBefore => 'Antes';

  @override
  String get bdAfter => 'Depois';

  @override
  String get bdTooLarge => 'Grande demais para pré-visualizar';

  @override
  String get bdUnavailable => 'Pré-visualização indisponível';

  @override
  String get bdNothingToShow => 'Nada para mostrar em nenhum dos lados';

  @override
  String bdHexPreview(int count) {
    return 'Primeiros $count bytes';
  }

  @override
  String get stTitle => 'STASH';

  @override
  String stBase(String sha) {
    return 'Criado em $sha';
  }

  @override
  String get stUntrackedFiles => 'ARQUIVOS NÃO RASTREADOS';

  @override
  String get stNoChanges => 'Este stash não contém alterações';

  @override
  String get stCouldNotRead => 'Não foi possível ler o stash';

  @override
  String get stRename => 'Renomear';

  @override
  String get stRenameMenu => 'Renomear…';

  @override
  String stRenameTitle(String ref) {
    return 'Renomear $ref';
  }

  @override
  String get stRenameLabel => 'Mensagem';

  @override
  String get stBranch => 'Branch…';

  @override
  String get stBranchMenu => 'Criar branch a partir do stash…';

  @override
  String stBranchTitle(String ref) {
    return 'Branch a partir de $ref';
  }

  @override
  String get stBranchLabel => 'Nome do novo branch';

  @override
  String get stBranchConfirm => 'Criar branch';

  @override
  String get stApplyFile => 'Aplicar na árvore de trabalho';

  @override
  String get stApplyHunk => 'Aplicar bloco';

  @override
  String get ropKeepIndex => 'Manter as alterações preparadas no lugar';

  @override
  String get ropIncludeUntracked => 'Incluir arquivos não rastreados';

  @override
  String get ropStashFiles => 'Arquivos para o stash';

  @override
  String get ropNothingToStash => 'Nada para o stash';

  @override
  String get rvTitle => 'REVISÃO';

  @override
  String get rvPickTitle => 'Revisar branches';

  @override
  String get rvBase => 'Base';

  @override
  String get rvHead => 'Head';

  @override
  String get rvSideHint => 'Branch, tag, branch remoto ou commit';

  @override
  String get rvWorktreeNote =>
      'Um worktree é lido no último commit dele; as edições sem commit não fazem parte da revisão.';

  @override
  String rvNotACommit(String ref) {
    return '\"$ref\" não é um commit neste repositório';
  }

  @override
  String get rvOpen => 'Abrir revisão';

  @override
  String get rvSwap => 'Inverter base e head';

  @override
  String get rvModeThreeDot => 'Desde o ponto de ramificação';

  @override
  String get rvModeTwoDot => 'Ponta a ponta';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: o que $head alterou desde que se ramificou de $base, como um pull request mostra.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: todas as diferenças entre as pontas de $base e $head, incluindo alterações feitas apenas em $base.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head está $ahead à frente e $behind atrás de $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '1 arquivo',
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
    return 'Mostrando os $count mais recentes';
  }

  @override
  String get rvNoCommits => 'O head não tem commits que faltam na base';

  @override
  String get rvFiles => 'ARQUIVOS';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base e $head não compartilham histórico, então não há ponto de ramificação para ler. Ponta a ponta ainda mostra como eles diferem.';
  }

  @override
  String get rvUseTwoDot => 'Mostrar ponta a ponta';

  @override
  String get rvNoChanges => 'Nenhuma alteração em arquivos';

  @override
  String get rvCouldNotRead => 'Não foi possível ler a revisão';

  @override
  String get rvCouldNotReadFile => 'Não foi possível ler o diff deste arquivo';

  @override
  String get rvCollapseAll => 'Recolher tudo';

  @override
  String get rvExpandAll => 'Expandir tudo';

  @override
  String rvLargeDiff(int count) {
    return 'Diff grande ($count linhas). Expanda para mostrá-lo.';
  }

  @override
  String get rvBinary =>
      'Arquivo binário ou LFS. Abra-o no visualizador de diff para comparar.';

  @override
  String get rvNoContentChange => 'Renomeado sem alterações no conteúdo';

  @override
  String get rvOpenInDiff => 'Abrir no visualizador de diff';

  @override
  String get rvPrDescription => 'DESCRIÇÃO';

  @override
  String get rvPrNoDescription => 'Nenhuma descrição fornecida.';

  @override
  String get rvPrChecksTitle => 'VERIFICAÇÕES';

  @override
  String get ciRefresh => 'Atualizar verificações';

  @override
  String get ciShowLog => 'Mostrar log';

  @override
  String get ciLogLive => 'Ao vivo';

  @override
  String get ciLogNoOutput => 'Ainda sem saída';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge mostra os logs dos jobs apenas para uma conta conectada. Conecte em Preferências → Credenciais.';
  }

  @override
  String get ciLogAfterFinish => 'O log aparecerá aqui quando o job terminar.';

  @override
  String get ciLogTruncated => 'Mostrando o fim de um log longo.';

  @override
  String get ciOpenFullLog => 'Abrir log completo';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Mesclar em $into geraria conflitos em arquivos: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'O pull geraria conflitos em arquivos: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Mesclar em $target geraria conflitos em arquivos: $count (verificado localmente)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Mescla sem conflitos em $target (verificado localmente)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'e mais $count';
  }

  @override
  String get ciBadgeFailed => 'A CI falhou';

  @override
  String get ciBadgePassed => 'A CI passou';

  @override
  String get ciBadgeRunning => 'CI em execução';

  @override
  String get ciBadgeMixed => 'A CI terminou com resultados mistos';

  @override
  String get ciStatusesRun => 'Status do commit';

  @override
  String get ciRerunJob => 'Executar job novamente';

  @override
  String ciRerunJobDone(String job) {
    return 'Executando $job novamente';
  }

  @override
  String get ciCouldNotOpen => 'Não foi possível abrir a página';

  @override
  String rvPrChecks(int count) {
    return 'VERIFICAÇÕES ($count)';
  }

  @override
  String get rvPrNoChecks => 'Nenhuma verificação informada para este commit';

  @override
  String get rvPrHeadMoved =>
      'A solicitação tem novos commits desde que esta revisão foi aberta. Abra-a novamente para vê-los.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'A solicitação agora tem como destino $now; esta revisão a lê em relação a $was. Abra-a novamente para comparar com $now.';
  }

  @override
  String get rvPrNoForge =>
      'O Mergelio não conseguiu ler esta solicitação: origin não está mais em um forge que ele reconhece.';

  @override
  String get issueViewNoForge =>
      'O Mergelio não conseguiu ler esta issue: origin não está mais em um forge que ele reconhece.';

  @override
  String get rvPrStateOpen => 'Aberto';

  @override
  String get rvPrStateDraft => 'Rascunho';

  @override
  String get rvPrStateMerged => 'Com merge';

  @override
  String get rvPrStateClosed => 'Fechado';

  @override
  String get rvCheckQueued => 'Na fila';

  @override
  String get rvCheckRunning => 'Em execução';

  @override
  String get rvCheckSuccess => 'Passou';

  @override
  String get rvCheckFailure => 'Falhou';

  @override
  String get rvCheckCancelled => 'Cancelada';

  @override
  String get rvCheckSkipped => 'Pulada';

  @override
  String get rvCheckUnknown => 'Estado desconhecido';

  @override
  String get rvFileHistoryAtHead => 'Histórico do arquivo no head';

  @override
  String get rvBlameAtHead => 'Blame no head';

  @override
  String get rvExport => 'Exportar patches';

  @override
  String get rvSavePatches => 'Salvar como arquivos de patch…';

  @override
  String get rvCopyPatch => 'Copiar como patch';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patches salvos em $dir',
      one: '1 patch salvo em $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Patch copiado';

  @override
  String get rvExportFailed => 'Não foi possível exportar os patches';

  @override
  String get rvOpenPr => 'Abrir pull request';

  @override
  String get rvOpenMr => 'Abrir merge request';

  @override
  String get rvKindBranch => 'branch';

  @override
  String get rvKindRemote => 'remoto';

  @override
  String get rvKindTag => 'tag';

  @override
  String get rvKindWorktree => 'worktree';

  @override
  String get rvReviewAgainstCurrent => 'Revisar em relação ao atual';

  @override
  String get rvPaletteReview => 'Revisar branches…';

  @override
  String rvNoOpenPr(String branch) {
    return 'Não há um único pull request aberto para $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'Não há um único merge request aberto para $branch';
  }

  @override
  String get rvPrLookupFailed => 'Não foi possível localizar o pull request';

  @override
  String get rvMrLookupFailed => 'Não foi possível localizar o merge request';

  @override
  String get sigGood => 'Assinatura verificada';

  @override
  String get sigUntrusted => 'Válida, chave não confiável';

  @override
  String get sigExpired => 'Assinatura expirada';

  @override
  String get sigExpiredKey => 'Chave expirada';

  @override
  String get sigRevoked => 'Chave revogada';

  @override
  String get sigBad => 'Assinatura inválida';

  @override
  String get sigUnverifiable => 'Não é possível verificar a assinatura';

  @override
  String get sigNone => 'Não assinado';

  @override
  String get sigShowDetails => 'Mostrar detalhes da assinatura';

  @override
  String get sigHideDetails => 'Ocultar detalhes da assinatura';

  @override
  String get sigSigner => 'Signatário';

  @override
  String get sigKey => 'Chave';

  @override
  String get sigFingerprint => 'Impressão digital';

  @override
  String get sigPrimaryKey => 'Chave primária';

  @override
  String get sigTrust => 'Confiança';

  @override
  String get sigFormat => 'Formato';

  @override
  String get sigUnknownSigner => 'Signatário desconhecido';

  @override
  String get sigHintNoAllowedSigners =>
      'A assinatura corresponde à chave, mas o git só identifica um signatário SSH quando gpg.ssh.allowedSignersFile está definido.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Esta chave SSH não está listada no arquivo de signatários permitidos ($path).';
  }

  @override
  String get sigHintMissingKey =>
      'A chave pública do signatário não está disponível nesta máquina, então a assinatura não pôde ser verificada.';

  @override
  String sigTag(String name) {
    return 'Tag $name';
  }

  @override
  String get sigPaletteAudit => 'Verificar assinaturas…';

  @override
  String get sigAuditTitle => 'Verificação de assinaturas';

  @override
  String get sigAuditBase => 'Desde';

  @override
  String get sigAuditBaseHint => 'branch, tag ou commit';

  @override
  String get sigAuditRun => 'Verificar';

  @override
  String sigAuditRange(String range) {
    return 'Verifica $range: commits alcançáveis a partir do HEAD, mas não da base.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todos os $count commits têm assinatura verificada',
      one: '$count commit tem assinatura verificada',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified de $count commits não têm assinatura verificada',
      one: '$unverified de $count commits não tem assinatura verificada',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'Nenhum commit neste intervalo';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apenas os $count commits mais recentes foram verificados.',
      one: 'Apenas $count commit, o mais recente, foi verificado.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'Não foi possível verificar as assinaturas';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'Não foi possível abrir o arquivo de signatários permitidos ($path), então o git não consegue identificar o signatário.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'O git não conseguiu iniciar $program, então nada foi verificado. Instale-o ou aponte o git para ele (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verificar mais $count tags',
      one: 'Verificar mais $count tag',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'O git só verifica assinaturas SSH quando gpg.ssh.allowedSignersFile aponta para um arquivo de signatários permitidos. Defina-o para verificar commits assinados com SSH.';

  @override
  String get hkTitle => 'Hooks do Git';

  @override
  String get hkPaletteOpen => 'Hooks do Git…';

  @override
  String get hkDir => 'Diretório de hooks';

  @override
  String hkCustomPath(String path) {
    return 'Definido por core.hooksPath: $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Gerenciado por $tool — ele pode sobrescrever as alterações feitas aqui quando reinstalar os hooks.';
  }

  @override
  String get hkEmpty => 'Nenhum hook neste repositório.';

  @override
  String get hkStateActive => 'Ativo';

  @override
  String get hkStateDisabled => 'Desativado';

  @override
  String get hkStateSample => 'Exemplo';

  @override
  String get hkEdit => 'Editar';

  @override
  String get hkUseSample => 'Usar exemplo';

  @override
  String get hkEnable => 'Ativar — o git executa este hook';

  @override
  String get hkDisable => 'Desativar — o git ignora este hook';

  @override
  String hkEditorTitle(String hook) {
    return 'Editar o hook $hook';
  }

  @override
  String get hkSkipHooks => 'Ignorar hooks';

  @override
  String get hkSkipArmed => 'O próximo commit ignora os hooks (--no-verify)';

  @override
  String get hkSkipDisarm => 'Executar hooks novamente';

  @override
  String hkRejectedTitle(String hook) {
    return 'O hook $hook rejeitou o commit';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Saída de $hook';
  }

  @override
  String get hkNoOutput => 'O hook não exibiu nada.';

  @override
  String get hkMessageKept => 'Sua mensagem foi mantida.';

  @override
  String get hkManage => 'Gerenciar hooks…';

  @override
  String get hkSkipNext => 'Ignorar hooks no próximo commit';

  @override
  String get hkLinkedNoToggle =>
      'Vinculado a um arquivo em outro lugar — altere o modo dele lá, para que a alteração não seja feita sem você saber.';

  @override
  String hkChangeFailed(String hook) {
    return 'Não foi possível alterar o hook $hook';
  }

  @override
  String get hkFailNotFound => 'O arquivo do hook não existe mais.';

  @override
  String get hkFailExists => 'Já existe um hook com este nome.';

  @override
  String get hkFailOutside =>
      'O hook aponta para um arquivo fora do repositório, então ele não é alterado daqui.';

  @override
  String get hkFailLinked =>
      'O hook aponta para um arquivo em outro lugar; altere o modo desse arquivo.';

  @override
  String get hkRewordSkip => 'Reescrever sem hooks';

  @override
  String get dashTitle => 'Painel';

  @override
  String get dashToolbarTooltip =>
      'Todos os repositórios deste grupo em um relance (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositórios',
      one: '1 repositório',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Fetch de todos';

  @override
  String get dashFetchAllTooltip =>
      'Fazer fetch de todos os repositórios deste grupo, alguns por vez';

  @override
  String get dashPullAll => 'Pull dos que permitem fast-forward';

  @override
  String get dashPullAllTooltip =>
      'Faz fast-forward de cada branch limpo que está apenas atrás do upstream. Nenhum merge ou commit é feito; os demais são listados com o motivo.';

  @override
  String get dashRefresh => 'Atualizar';

  @override
  String get dashEmpty => 'Nenhum repositório neste grupo.';

  @override
  String get dashDetached => 'HEAD desanexado';

  @override
  String get dashUnborn => 'nenhum commit ainda';

  @override
  String get dashNoUpstream => 'sem upstream';

  @override
  String get dashUpstreamGone => 'upstream sumiu';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream não existe mais no remoto';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$ahead à frente, $behind atrás de $upstream';
  }

  @override
  String dashChanged(int count) {
    return '$count alterados';
  }

  @override
  String dashConflicted(int count) {
    return '$count em conflito';
  }

  @override
  String dashUntracked(int count) {
    return '$count não rastreados';
  }

  @override
  String dashStashes(int count) {
    return '$count em stash';
  }

  @override
  String get dashClean => 'limpo';

  @override
  String dashFetchedAgo(String age) {
    return 'fetch $age';
  }

  @override
  String get dashNeverFetched => 'nunca fez fetch';

  @override
  String get dashUnreadable => 'Não foi possível ler este repositório';

  @override
  String get dashOpMerge => 'em merge';

  @override
  String get dashOpRebase => 'em rebase';

  @override
  String get dashOpAm => 'aplicando patches';

  @override
  String get dashOpCherryPick => 'em cherry-pick';

  @override
  String get dashOpRevert => 'revertendo';

  @override
  String get dashOpBisect => 'em bisect';

  @override
  String get dashRunQueued => 'na fila';

  @override
  String get dashRunFetched => 'fetch feito';

  @override
  String get dashRunPulled => 'pull feito';

  @override
  String get dashRunFailed => 'falhou';

  @override
  String get dashRunCancelled => 'cancelado';

  @override
  String get dashSkipNoRemote => 'pulado: sem remoto';

  @override
  String get dashSkipUnreadable => 'pulado: não foi possível ler';

  @override
  String get dashSkipOperation => 'pulado: operação em andamento';

  @override
  String get dashSkipDetached => 'pulado: HEAD desanexado';

  @override
  String get dashSkipNoUpstream => 'pulado: sem upstream';

  @override
  String get dashSkipUpstreamGone => 'pulado: upstream sumiu';

  @override
  String get dashSkipDirty => 'pulado: alterações sem commit';

  @override
  String get dashSkipDiverged => 'pulado: divergiu, precisa de merge ou rebase';

  @override
  String get dashSkipUpToDate => 'pulado: atualizado';

  @override
  String get dashFetchBusy => 'Fazendo fetch de todos os repositórios';

  @override
  String get dashPullBusy =>
      'Fazendo pull dos repositórios que permitem fast-forward';

  @override
  String get dashFetchDone => 'Fetch de todos concluído';

  @override
  String get dashPullDone => 'Pull concluído';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done concluídos, $failed com falha, $skipped pulados, $cancelled cancelados';
  }

  @override
  String get dashPaletteOpen => 'Abrir painel';

  @override
  String dashPaletteGoTo(String name) {
    return 'Ir para $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count selecionados';
  }

  @override
  String get wtpStage => 'Preparar';

  @override
  String get wtpUnstage => 'Remover do stage';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preparar $count arquivos',
      one: 'Preparar $count arquivo',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remover $count arquivos do stage',
      one: 'Remover $count arquivo do stage',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar $count arquivos…',
      one: 'Descartar $count arquivo…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stash de $count arquivos…',
      one: 'Stash de $count arquivo…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Limpar seleção';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar as alterações em $count arquivos?',
      one: 'Descartar as alterações em $count arquivo?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'Os arquivos rastreados voltam ao estado do commit, descartando as alterações preparadas e não preparadas; os arquivos não rastreados são excluídos. Você pode desfazer.';

  @override
  String get wtpStageFolder => 'Preparar pasta';

  @override
  String get wtpUnstageFolder => 'Remover pasta do stage';

  @override
  String get wtpIgnore => 'Ignorar…';

  @override
  String get ignTitle => 'Adicionar uma regra de ignorar';

  @override
  String get ignWhat => 'O que ignorar';

  @override
  String get ignScopeFile => 'Este arquivo';

  @override
  String ignScopeExtension(String ext) {
    return 'Todos os arquivos $ext';
  }

  @override
  String get ignScopeFolder => 'A pasta inteira';

  @override
  String get ignWhere => 'Gravar a regra em';

  @override
  String get ignTargetRoot => '.gitignore na raiz do repositório';

  @override
  String ignTargetNearest(String path) {
    return '.gitignore mais próximo ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'Apenas este clone; nunca entra em commit';

  @override
  String get ignAdd => 'Adicionar regra';

  @override
  String get apcPaletteOpen => 'Aplicar patch…';

  @override
  String get apcTitle => 'Aplicar patch';

  @override
  String get apcPickPatch => 'Patch ou mailbox';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens',
      one: '$count mensagem',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'As mensagens de commit e os autores deste arquivo não são aplicados. As alterações ficam para você revisar e fazer commit.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '$count arquivo',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Como aplicar';

  @override
  String get apcModeWorktree => 'Aplicar na árvore de trabalho';

  @override
  String get apcModeWorktreeHint => 'Nada é preparado';

  @override
  String get apcModeStage => 'Aplicar e preparar';

  @override
  String get apcModeStageHint => 'As alterações vão também para o índice';

  @override
  String get apcModeThreeWay => 'Merge de 3 vias';

  @override
  String get apcModeThreeWayClean =>
      'O patch não se encaixa mais diretamente; um merge de 3 vias o aplica sem conflitos';

  @override
  String get apcModeThreeWayConflicts =>
      'O patch não se encaixa mais; um merge de 3 vias vai deixar conflitos para resolver';

  @override
  String get apcCannotApply => 'Este patch não se aplica à árvore de trabalho.';

  @override
  String get apcApply => 'Aplicar';

  @override
  String get apcTooLarge => 'O arquivo de patch é grande demais';

  @override
  String get apcReadFailed => 'Não foi possível ler o arquivo de patch';

  @override
  String get apcAllFiles => 'Todos os arquivos';

  @override
  String get apcNotAPatch => 'Não é um arquivo de patch';

  @override
  String get apcApplied => 'Patch aplicado';

  @override
  String get apcAppliedStaged => 'Patch aplicado e preparado';

  @override
  String get apcConflicts => 'Patch aplicado com conflitos';

  @override
  String get apcConflictsHint =>
      'Resolva os arquivos em conflito e depois faça o commit.';

  @override
  String get apcApplyFailed => 'Não foi possível aplicar o patch';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits selecionados',
      one: '$count commit selecionado',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'Cherry-pick sem commit';

  @override
  String get pickClear => 'Limpar';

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
      other: 'Cherry-pick de $count commits sem fazer commit',
      one: 'Cherry-pick de $count commit sem fazer commit',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle =>
      'Commits de merge não podem ser escolhidos juntos';

  @override
  String pickMergeBody(String sha) {
    return '$sha é um merge. Faça cherry-pick dele sozinho para escolher em relação a qual pai reaplicá-lo.';
  }

  @override
  String get boOptions => 'Opções do blame';

  @override
  String get boIgnoreWhitespace => 'Ignorar espaços em branco';

  @override
  String get boMovesOff => 'Não seguir linhas movidas';

  @override
  String get boMovesWithinFile => 'Seguir linhas movidas dentro do arquivo';

  @override
  String get boMovesAcrossFiles => 'Seguir linhas movidas de outros arquivos';

  @override
  String boSkipRevs(String file) {
    return 'Pular as revisões listadas em $file';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return 'Não é possível usar $file: linha inválida «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return 'Não é possível ler $file';
  }

  @override
  String get cloOptions => 'Opções de clonagem';

  @override
  String get cloShallow => 'Clone raso';

  @override
  String get cloDepth => 'Profundidade';

  @override
  String get cloBlobless =>
      'Sem blobs: buscar o conteúdo dos arquivos sob demanda';

  @override
  String get cloBranch => 'Branch';

  @override
  String get cloBranchHint => 'padrão do remoto';

  @override
  String get cloSingleBranch => 'Apenas este branch';

  @override
  String get cloSubmodules => 'Incluir submódulos';

  @override
  String get cloBadDepth => 'A profundidade deve ser um número positivo';

  @override
  String get cloBadBranch => 'Nome de branch inválido';

  @override
  String get cloShallowBadge => 'Raso';

  @override
  String get cloShallowTooltip =>
      'Clone raso: apenas o histórico recente está aqui. Clique para buscar o histórico completo.';

  @override
  String get rnTabTitle => 'Novidades';

  @override
  String get rnCloseTab => 'Fechar notas da versão';

  @override
  String get rnEmpty => 'Não há notas para esta versão.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Uma operação já está em andamento';

  @override
  String actComplete(String label) {
    return '$label: concluído';
  }

  @override
  String actCancelled(String label) {
    return '$label: cancelado';
  }

  @override
  String actFailed(String label) {
    return '$label: falhou';
  }

  @override
  String get actUnexpectedError => 'Erro inesperado';

  @override
  String actHookStopped(String hook, String label) {
    return 'O hook $hook interrompeu: $label';
  }

  @override
  String get actFetch => 'Fetch';

  @override
  String get actFetchFullHistory => 'Fetch do histórico completo';

  @override
  String actPruneRemote(String remote) {
    return 'Podar $remote';
  }

  @override
  String get actPull => 'Pull';

  @override
  String get actPush => 'Push';

  @override
  String get actForcePush => 'Force push';

  @override
  String actAddRemote(String name) {
    return 'Adicionar remoto $name';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Remover remoto $name';
  }

  @override
  String actEditRemote(String name) {
    return 'Editar remoto $name';
  }

  @override
  String get actLfsNoRemote =>
      'Este repositório não tem remoto de onde baixar arquivos LFS.';

  @override
  String get actLfsPull => 'Pull de arquivos LFS';

  @override
  String get actLfsFetchAll => 'Fetch de todos os objetos LFS';

  @override
  String actLfsDownload(String file) {
    return 'Baixar $file';
  }

  @override
  String get actLfsPrunePreview => 'Pré-visualizar poda do LFS';

  @override
  String get actLfsPrune => 'Podar objetos LFS';

  @override
  String actLfsTrack(String pattern) {
    return 'Rastrear $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Parar de rastrear $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source está fora do repositório';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return 'Não foi possível remover $pattern de $source';
  }

  @override
  String get actLfsConvert => 'Converter arquivos para LFS';

  @override
  String get actLfsInstallHooks => 'Instalar hooks do LFS';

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
    return 'Forçar desbloqueio de $path';
  }

  @override
  String get actSubmoduleUpdateAll => 'Atualizar submódulos';

  @override
  String actSubmoduleUpdate(String path) {
    return 'Atualizar $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return 'Atualizar $path para o remoto';
  }

  @override
  String get actSubmoduleAdd => 'Adicionar submódulo';

  @override
  String get actSubmoduleSync => 'Sincronizar submódulos';

  @override
  String actSubmoduleDeinit(String path) {
    return 'Deinit de $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return 'Remover $path';
  }

  @override
  String get actBisectRunning => 'Uma execução de bisect está em andamento';

  @override
  String get actApplyPatch => 'Aplicar patch';

  @override
  String get actApplyStagePatch => 'Aplicar e preparar patch';

  @override
  String get actApplyPatch3Way => 'Aplicar patch (3 vias)';

  @override
  String actDiscardFile(String path) {
    return 'Descartar $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return 'Restaurar $path de $sha';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path não é um arquivo em $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path não existe em $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path já corresponde a $sha';
  }

  @override
  String get actDiscardAll => 'Descartar todas as alterações';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Descartar $count arquivos',
      one: 'Descartar $count arquivo',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Descartar bloco';

  @override
  String actEditFile(String path) {
    return 'Editar $path';
  }

  @override
  String actCouldNotSave(String path) {
    return 'Não foi possível salvar $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule já está em $file';
  }

  @override
  String actIgnore(String rule) {
    return 'Ignorar $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return 'Não foi possível gravar $file';
  }

  @override
  String get actAmendCommit => 'Amend do commit';

  @override
  String get actMergeCommit => 'Commit de merge';

  @override
  String get actCommit => 'Commit';

  @override
  String get actUndoDirty =>
      'Alterações sem commit — faça commit ou stash antes de desfazer';

  @override
  String get actRedoDirty =>
      'Alterações sem commit — faça commit ou stash antes de refazer';

  @override
  String get actUndo => 'Desfazer';

  @override
  String get actRedo => 'Refazer';

  @override
  String get actUndoFailed => 'Falha ao desfazer';

  @override
  String get actRedoFailed => 'Falha ao refazer';

  @override
  String get actUndoButton => 'Desfazer';

  @override
  String actCheckout(String ref) {
    return 'Checkout de $ref';
  }

  @override
  String get actCheckoutLabel => 'Checkout';

  @override
  String actResetBranchTo(String branch, String target) {
    return 'Redefinir $branch para $target';
  }

  @override
  String actCreateBranch(String name) {
    return 'Criar branch $name';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Excluir branch $name';
  }

  @override
  String get actDeleteBranchesLabel => 'Excluir branches';

  @override
  String actBranchGone(String name) {
    return '$name: não existe mais';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: não está mais com merge em $target';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count branches',
      one: 'Excluir $count branch',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'Alguns branches não foram excluídos';

  @override
  String get actRunGc => 'Executar gc';

  @override
  String get actRunMaintenance => 'Executar maintenance';

  @override
  String actDeleteRef(String name) {
    return 'Excluir $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name excluído aqui — $upstream continua no remoto';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'Renomear $from → $to';
  }

  @override
  String get actSetUpstream => 'Definir upstream';

  @override
  String actCreateTag(String name) {
    return 'Criar tag $name';
  }

  @override
  String actDeleteTag(String name) {
    return 'Excluir tag $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Renomear tag $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '\"$name\" não é um nome de tag válido';
  }

  @override
  String actPushTag(String name) {
    return 'Push da tag $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Excluir tag $name em $remote';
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
      'Commits de merge não podem ser escolhidos juntos';

  @override
  String actMergePickAlone(String sha) {
    return '$sha é um merge. Faça cherry-pick dele sozinho para escolher em relação a qual pai reaplicá-lo.';
  }

  @override
  String get actUncommittedChanges => 'Alterações sem commit';

  @override
  String get actPickNoCommitDirty =>
      'Faça commit ou stash das suas alterações antes de escolher commits sem fazer commit.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-pick de $sha sem fazer commit';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick de $count commits sem fazer commit',
      one: 'Cherry-pick de $count commit sem fazer commit',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '$sha aplicado';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits aplicados',
      one: '$count commit aplicado',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'As alterações estão preparadas — revise e faça o commit.';

  @override
  String get actNothingPicked => 'Conflitos — nada foi aplicado';

  @override
  String get actPickOneByOne =>
      'Faça o cherry-pick com commits para resolver os conflitos um de cada vez e depois faça squash deles.';

  @override
  String actRevert(String sha) {
    return 'Reverter $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Um cherry-pick ou revert não foi concluído';

  @override
  String get actSequencerFinishFirst =>
      'Continue ou aborte-o antes de escolher de novo.';

  @override
  String get actUnresolvedConflicts => 'Conflitos não resolvidos';

  @override
  String get actFinishResolution =>
      'Conclua ou aborte a resolução de conflitos primeiro.';

  @override
  String get actResolveButton => 'Resolver';

  @override
  String get actResolveConflicts => 'Resolver conflitos';

  @override
  String actResetTo(String target) {
    return 'Redefinir para $target';
  }

  @override
  String actResetToMixed(String target) {
    return 'Redefinir para $target (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Redefinir para $target (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'Não é possível redefinir com conflitos não resolvidos';

  @override
  String get actFinishOpFirst =>
      'Conclua ou aborte a operação em andamento primeiro';

  @override
  String get actCannotMoveCurrent => 'Não é possível mover o branch atual';

  @override
  String get actResetInstead => 'Redefina-o em vez disso';

  @override
  String actMoveBranch(String name, String target) {
    return 'Mover $name para $target';
  }

  @override
  String actCannotFastForward(String target) {
    return 'Não é possível fazer fast-forward de $target';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target tem commits que $to não tem';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Fast-forward de $target até $to';
  }

  @override
  String get actStash => 'Stash';

  @override
  String get actBranchFromStash => 'Branch a partir do stash';

  @override
  String get actRenameStash => 'Renomear stash';

  @override
  String actApplyFromStash(String path) {
    return 'Aplicar $path do stash';
  }

  @override
  String get actApplyHunkFromStash => 'Aplicar bloco do stash';

  @override
  String get actStashApply => 'Stash apply';

  @override
  String get actStashPop => 'Stash pop';

  @override
  String get actStashedChanges => 'Alterações guardadas no stash';

  @override
  String get actDroppedStash => 'Stash descartado';

  @override
  String get actRestoreStash => 'Restaurar stash';

  @override
  String get actStashDrop => 'Stash drop';

  @override
  String actMerge(String branch) {
    return 'Merge de $branch';
  }

  @override
  String get actMergeLabel => 'Merge';

  @override
  String actMergedStaged(String branch) {
    return 'Merge de $branch feito — preparado, sem commit';
  }

  @override
  String actMerged(String branch) {
    return 'Merge de $branch feito';
  }

  @override
  String get actSwitchFinished => 'A troca já tinha terminado.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'Não foi possível mudar para $branch';
  }

  @override
  String get actRebase => 'Rebase';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count commits de merge foram achatados em um histórico linear. Desfazer os restaura.',
      one: 'Um commit de merge foi achatado em um histórico linear. Desfazer o restaura.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Mensagem de fixup pronta';

  @override
  String get actFixupHint =>
      'Prepare a correção e faça commit dela; um rebase com autosquash a incorpora.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Parado em `$command`. O que ele iniciou ainda pode estar em execução. Continue sem ele ou aborte.';
  }

  @override
  String get actExecFailed => 'A etapa exec falhou';

  @override
  String get actRewordRejected => 'A nova mensagem do commit foi rejeitada';

  @override
  String get actRebaseBreak => 'Rebase pausado em um break';

  @override
  String actExecFailedHint(String command) {
    return '`$command` falhou. Corrija, faça commit e continue a partir do painel Alterações.';
  }

  @override
  String get actRewordRejectedHint =>
      'O git a recusou — geralmente por um hook de commit. Faça amend da mensagem você mesmo ou continue para manter a antiga.';

  @override
  String get actBreakHint =>
      'Dê uma olhada ou faça amend e continue a partir do painel Alterações.';

  @override
  String get actSplitReady => 'Commit pronto para dividir';

  @override
  String get actSplitHint =>
      'Prepare e faça commit das alterações dele em partes e continue a partir do painel Alterações.';

  @override
  String get actCommitMessageEmpty => 'A mensagem do commit está vazia';

  @override
  String get actReword => 'Reescrever mensagem do commit';

  @override
  String get actNotOnBranch => 'O commit não está no branch atual';

  @override
  String get actCannotEditMessage => 'Não é possível editar esta mensagem';

  @override
  String get actRewordWouldFlatten =>
      'Reescrevê-la reaplicaria um commit de merge, o que achataria o histórico acima dele.';

  @override
  String get actCannotSplit => 'Não é possível dividir este commit';

  @override
  String get actSplitRootCommit =>
      'O primeiro commit do histórico não tem um pai em relação ao qual dividi-lo.';

  @override
  String get actSplitMergeCommit => 'Um commit de merge não pode ser dividido.';

  @override
  String get actSplitUnfinished => 'Sobraram alterações';

  @override
  String get actSplitUnfinishedHint =>
      'Faça commit das alterações restantes como outra parte, ou descarte-as, e depois continue.';

  @override
  String get actRebaseInProgress => 'Um rebase já está em andamento';

  @override
  String get actRebaseFinishFirst =>
      'Conclua ou aborte-o antes de iniciar outro.';

  @override
  String get actAbortRebase => 'Abortar rebase';

  @override
  String get actRebaseRestored => 'O branch está como antes do rebase.';

  @override
  String get actRebasePaused => 'Rebase pausado';

  @override
  String get actRebaseNothingToResolve =>
      'Nada para resolver — continue a partir do painel Alterações ou aborte para voltar.';

  @override
  String get actConflictsResolved => 'Conflitos resolvidos';

  @override
  String get actReviewThenCommit =>
      'Revise o resultado preparado e depois faça o commit.';

  @override
  String get actReviewThenContinue =>
      'Revise o resultado preparado e depois continue.';

  @override
  String get actContinueRebase => 'Continuar rebase';

  @override
  String actContinueCherryPick(String sha) {
    return 'Continuar cherry-pick de $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Continuar revert de $sha';
  }

  @override
  String get actAbort => 'Abortar';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Execução do bisect';

  @override
  String get actBisectStartStep => 'Bisect: iniciar';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: marcar $term';
  }

  @override
  String get actBisectResetStep => 'Bisect: redefinir';

  @override
  String get actBisectRunStep => 'Bisect: executar';

  @override
  String get actBisectLogStep => 'Bisect: log';

  @override
  String get actBisectDirty =>
      'Faça commit ou stash das suas alterações antes de iniciar um bisect.';

  @override
  String get actBisectNeedsBad =>
      'Marque um commit ruim para iniciar um bisect.';

  @override
  String get actBisectRunDirty =>
      'Faça commit ou stash das suas alterações antes de entregar a busca a um comando: ele testaria as suas edições sem commit e registraria o veredito para o commit em que o git fez checkout.';

  @override
  String get actAddWorktree => 'Adicionar worktree';

  @override
  String get actRemoveWorktree => 'Remover worktree';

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
  String get bootCreate => 'Criar';

  @override
  String get bootUrlDestRequired => 'URL e destino são obrigatórios';

  @override
  String get bootBadDepth => 'A profundidade deve ser um número positivo';

  @override
  String get bootBadBranch => 'Nome de branch inválido';

  @override
  String get bootBadFolder => 'Nome de pasta inválido';

  @override
  String get bootOutsideParent => 'O destino está fora do diretório pai';

  @override
  String bootDestExists(String path) {
    return 'O destino já existe: $path';
  }

  @override
  String get bootNameFolderRequired => 'Nome e pasta são obrigatórios';

  @override
  String bootFolderExists(String path) {
    return 'A pasta já existe: $path';
  }

  @override
  String get bootInitialCommitFailed => 'Falha no commit inicial';

  @override
  String get pfSshKeyFileName =>
      'Nome do arquivo da chave (ex.: id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Chave gerada sem frase secreta';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Nome de chave inválido: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Já existe uma chave chamada $name';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'Falha no ssh-keygen: $detail';
  }

  @override
  String get prefsTabRepository => 'Repositório';

  @override
  String get rcfgNoRepo =>
      'Abra um repositório para ver as configurações do git dele.';

  @override
  String get rcfgWriteTo => 'Gravar em';

  @override
  String get rcfgScopeLocal => 'Este repositório';

  @override
  String get rcfgScopeGlobal => 'Global';

  @override
  String get rcfgScopeSystem => 'Sistema';

  @override
  String get rcfgScopeWorktree => 'Worktree';

  @override
  String get rcfgScopeCommand => 'Linha de comando';

  @override
  String get rcfgScopeOther => 'Outro';

  @override
  String get rcfgInherit => 'Herdar';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'Em vigor: $value — $scope';
  }

  @override
  String get rcfgNotSet => 'Em vigor: não definido — padrão do git';

  @override
  String get rcfgUserName => 'Nome';

  @override
  String get rcfgUserEmail => 'E-mail';

  @override
  String get rcfgPullRebase => 'Pull com rebase';

  @override
  String get rcfgAutoSetupRemote => 'Definir upstream no primeiro push';

  @override
  String get rcfgFetchPrune => 'Podar no fetch';

  @override
  String get rcfgAutocrlf => 'Finais de linha';

  @override
  String get rcfgGpgSign => 'Assinar commits';

  @override
  String get rcfgRerere => 'Reutilizar resoluções registradas';

  @override
  String get rcfgSave => 'Salvar';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Os commits feitos no Mergelio usam o perfil «$label»: $name <$email>. Estes valores se aplicam ao git fora do Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'A estratégia de pull do Mergelio é Rebase, então o Mergelio faz pull com --rebase independentemente do que esta opção diz.';

  @override
  String get rcfgPullMergeApp =>
      'A estratégia de pull do Mergelio é Merge, que deixa a decisão para o git: esta opção decide.';

  @override
  String get rcfgPruneNote =>
      'O Mergelio sempre poda ao fazer fetch; isto se aplica ao git fora do Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'O Mergelio define o upstream no primeiro push de um branch por conta própria; isto se aplica ao git fora do Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return 'Não foi possível alterar $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'Não foi possível ler a configuração do git: $error';
  }

  @override
  String get extOpenInEditor => 'Abrir no editor';

  @override
  String get extOpenInDiffTool => 'Abrir na ferramenta de diff';

  @override
  String get extOpenInMergeTool => 'Abrir na ferramenta de merge';

  @override
  String extOpenInMergeToolNamed(String path) {
    return 'Abrir $path na ferramenta de merge';
  }

  @override
  String get extMergeTool => 'Ferramenta de merge';

  @override
  String extFileMissing(String path) {
    return '$path não está na árvore de trabalho';
  }

  @override
  String get extBadCommand => 'Não é possível ler o comando do editor';

  @override
  String get extBadCommandHint =>
      'Verifique as aspas em Preferências → Geral → Abrir arquivos com.';

  @override
  String extLaunchFailed(String program) {
    return 'Não foi possível abrir $program';
  }

  @override
  String get extNoDiffTool => 'Nenhuma ferramenta de diff definida';

  @override
  String get extNoDiffToolHint =>
      'Defina uma com: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'Nenhuma ferramenta de merge definida';

  @override
  String get extNoMergeToolHint =>
      'Defina uma com: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool é executado em um terminal';
  }

  @override
  String get extTerminalToolHint =>
      'O Mergelio não consegue exibir uma ferramenta de terminal. Defina uma gráfica em diff.guitool ou merge.guitool.';

  @override
  String extToolFailed(String tool) {
    return '$tool informou um erro';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path resolvido em $tool';
  }

  @override
  String extStillConflicted(String path) {
    return '$path ainda tem conflitos';
  }

  @override
  String get extStillConflictedHint =>
      'A ferramenta de merge não informou sucesso, então o git deixou o arquivo sem resolver.';

  @override
  String get prefsOpenFilesWith => 'Abrir arquivos com';

  @override
  String get extEditorSystem => 'Padrão do sistema';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Personalizado';

  @override
  String get extEditorCommandLabel => 'Comando do editor';

  @override
  String get extEditorPlaceholders => 'Preenchido:';

  @override
  String get extOpenIn => 'Abrir em…';

  @override
  String extTooManyDiffTools(int count) {
    return '$count ferramentas de diff já estão abertas';
  }

  @override
  String get extTooManyDiffToolsHint => 'Feche uma para abrir outra.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path foi excluído em um dos lados';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Uma ferramenta de merge não consegue resolver isso. Mantenha um lado ou exclua o arquivo aqui.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool pode ainda estar aberto';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'O Mergelio parou de esperar por ele. O arquivo continua em conflito, e o que a ferramenta salvar agora não será preparado.';

  @override
  String get menuAddNote => 'Adicionar nota…';

  @override
  String get menuEditNote => 'Editar nota…';

  @override
  String get menuRemoveNote => 'Remover nota';

  @override
  String get cdNote => 'Nota';

  @override
  String get cdNoteUnreadable => 'Não foi possível ler a nota';

  @override
  String get cdCopyNote => 'Copiar nota';

  @override
  String get noteAddTitle => 'Adicionar nota';

  @override
  String get noteEditTitle => 'Editar nota';

  @override
  String get noteHint =>
      'Uma nota é anexada ao commit sem alterá-lo. Salve-a vazia para removê-la. As notas ficam nesta máquina até você fazer push delas pelo menu de um remoto.';

  @override
  String get sbPushNotes => 'Push das notas';

  @override
  String get sbFetchNotes => 'Fetch das notas';

  @override
  String actSetNote(String sha) {
    return 'Salvar nota em $sha';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Remover nota de $sha';
  }

  @override
  String actPushNotes(String remote) {
    return 'Push das notas para $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Fetch das notas de $remote';
  }

  @override
  String actFetchPr(int number) {
    return 'Fetch do pull request #$number';
  }

  @override
  String actFetchMr(int number) {
    return 'Fetch do merge request !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin não o tem. Ele pode ter sido excluído, ou origin não é o repositório em que ele foi aberto.';

  @override
  String get actPrMovedWhileOpening =>
      'A solicitação mudou enquanto estava sendo aberta. Tente novamente.';

  @override
  String get actPrTargetUnusable =>
      'A solicitação tem como destino um nome de branch do qual o git não consegue fazer fetch.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin não tem o branch $branch, que é o destino da solicitação.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch já está atualizado';
  }

  @override
  String get actNoNotesToPush => 'Nenhuma nota para enviar';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote não tem notas';
  }

  @override
  String get mdViewSource => 'Código-fonte';

  @override
  String get mdViewRendered => 'Visualização';

  @override
  String get mdRemoteImageBlocked => 'Imagens remotas não são carregadas';

  @override
  String get mdSideAbsent => 'O arquivo não existe neste lado';

  @override
  String get mdCouldNotOpenLink => 'Não foi possível abrir o link no navegador';

  @override
  String ntfOpFinished(String op) {
    return '$op concluído';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op falhou: $error';
  }

  @override
  String get ntfCloneFinished => 'Clonagem concluída';

  @override
  String ntfCloneFailed(String error) {
    return 'Falha na clonagem: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref aberto: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref aberto: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref com merge';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref com merge';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref fechado';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref fechado';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref não está mais aberto';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref não está mais aberto';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI passou em $branch';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI falhou em $branch';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI passou em $branch ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI falhou em $branch ($ref)';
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
      other: '$n PRs abertos',
      one: '$n PR aberto',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MRs abertos',
      one: '$n MR aberto',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PRs fechados',
      one: '$n PR fechado',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MRs fechados',
      one: '$n MR fechado',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI falhou em $n commits',
      one: 'CI falhou em $n commit',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI passou em $n commits',
      one: 'CI passou em $n commit',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Notificações';

  @override
  String get ntfMaster => 'Notificações na área de trabalho';

  @override
  String get ntfEventLongOps => 'Conclusão de operações demoradas';

  @override
  String get ntfEventCi => 'Resultados de CI';

  @override
  String get ntfEventPullRequests => 'Alterações em pull requests';

  @override
  String get ntfLongOpThreshold => 'Notificar operações com mais de';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n s';
  }

  @override
  String get ntfForgeHelp =>
      'As notificações de CI e de pull requests cobrem todos os pull requests abertos do repositório, além do branch atual. Elas consultam o GitHub/GitLab em segundo plano enquanto o Mergelio não está em foco, e apenas para repositórios abertos que as tenham ativadas.';

  @override
  String get ntfRepoSection => 'Notificações deste repositório';

  @override
  String get ntfRepoMasterOff =>
      'As notificações na área de trabalho estão desativadas nas configurações globais, então nada é exibido até que sejam ativadas.';

  @override
  String ntfUseGlobal(String state) {
    return 'Usar global ($state)';
  }

  @override
  String get ntfOn => 'Ativado';

  @override
  String get ntfOff => 'Desativado';

  @override
  String get ntfNoForge =>
      'Nenhuma conta de forge para este repositório — as notificações de CI e de pull requests não podem ser executadas.';

  @override
  String get prefsTabNetwork => 'Rede';

  @override
  String get proxyTitle =>
      'Proxy para pull requests e verificação de atualizações';

  @override
  String get proxyModeAuto => 'Igual ao git';

  @override
  String get proxyModeManual => 'Manual';

  @override
  String get proxyModeOff => 'Sem proxy';

  @override
  String get proxyUrlLabel => 'URL do proxy';

  @override
  String get proxyStatusDirect => 'Atualmente: conexão direta';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Atualmente: conexão direta, definida por $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Atualmente: via $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Atualmente: via $address, de $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting indica um proxy SOCKS ou https://, que as requisições do próprio Mergelio não conseguem usar, então elas vão diretamente.';
  }

  @override
  String get proxyAutoNote =>
      'Usa o http.proxy da configuração global ou de sistema do git e, em seguida, as variáveis de ambiente HTTPS_PROXY, http_proxy e ALL_PROXY, ignorando os hosts listados em NO_PROXY. Um proxy definido na configuração de um repositório se aplica apenas aos comandos do git nesse repositório.';

  @override
  String get proxyGuiEnvNote =>
      'Apps abertos pelo Finder ou pelo Dock não veem variáveis exportadas em um perfil de shell. Defina o http.proxy do git para cobrir todas as formas de abertura.';

  @override
  String get proxyGitNote =>
      'Os comandos do próprio git — fetch, pull, push, clone — sempre seguem a configuração do git.';

  @override
  String get proxyManualNote =>
      'Todas as requisições passam por este proxy, incluindo os hosts listados em NO_PROXY.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'O nome de usuário e a senha em $setting não podem ser enviados: o Mergelio precisa dos dois, sem \';\' em nenhum deles e sem \':\' no nome de usuário. Um proxy que os exija vai recusar estas requisições.';
  }

  @override
  String get proxyForGit =>
      'Usar esta configuração também para os comandos do git';

  @override
  String get proxyForGitNote =>
      'Fetch, pull, push e clone via https usam esta configuração em vez da configuração de proxy do próprio git. Um proxy que o git tenha configurado para uma URL específica ainda tem prioridade, e remotos ssh não são afetados.';

  @override
  String proxyForGitTooOld(String version) {
    return 'O Git $version não aceita esta configuração; é necessário o git 2.31 ou mais recente, então os comandos do git mantêm a própria configuração de proxy.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'se conectam',
      one: 'se conecta',
    );
    return 'Em $repo, $remotes $_temp0 via ssh, que esta configuração não cobre: o git envia o tráfego ssh diretamente ao servidor.';
  }

  @override
  String get convTitle => 'CONVERSA';

  @override
  String convTitleCount(int count) {
    return 'CONVERSA ($count)';
  }

  @override
  String get convCommentsTitle => 'COMENTÁRIOS';

  @override
  String convCommentsTitleCount(int count) {
    return 'COMENTÁRIOS ($count)';
  }

  @override
  String get convEmpty => 'Nenhum comentário ainda.';

  @override
  String get convApproved => 'Aprovado';

  @override
  String get convChangesRequested => 'Alterações solicitadas';

  @override
  String get convCommented => 'Comentou';

  @override
  String get convDismissed => 'Dispensado';

  @override
  String convApprovedBy(String names) {
    return 'Aprovado: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Alterações solicitadas: $names';
  }

  @override
  String get convOutdated => 'Desatualizado';

  @override
  String get convResolved => 'Resolvido';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Discussão exibida até $dateString. Abra no navegador para ver o restante.';
  }

  @override
  String get convTruncatedUndated =>
      'Apenas parte da discussão é exibida. Abra no navegador para ver o restante.';

  @override
  String get convRefresh => 'Atualizar conversa';

  @override
  String get fwComposerHint => 'Deixe um comentário';

  @override
  String get fwComment => 'Comentar';

  @override
  String get fwApprove => 'Aprovar';

  @override
  String get fwRequestChanges => 'Solicitar alterações';

  @override
  String get fwReply => 'Responder';

  @override
  String get fwReplyHint => 'Escreva uma resposta';

  @override
  String get fwSend => 'Enviar';

  @override
  String get fwPosted => 'Comentário publicado';

  @override
  String get fwReplied => 'Resposta publicada';

  @override
  String get fwApprovedDone => 'Aprovado';

  @override
  String get fwChangesRequestedDone => 'Alterações solicitadas';

  @override
  String fwFailed(String forge) {
    return 'Não foi possível publicar no $forge';
  }

  @override
  String get fwBlockedOff =>
      'As ações no forge estão desativadas. Ative-as em Preferências → Credenciais para comentar e revisar aqui.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Adicione um token do $forge em Preferências → Credenciais para comentar e revisar aqui.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Este token só tem permissão de leitura. Comentar e revisar exigem o escopo “$scope”.';
  }

  @override
  String get fwBlockedNoForge =>
      'Este repositório não está em um forge no qual o Mergelio possa escrever.';

  @override
  String get fwCheckingAccess => 'Verificando o que este token pode fazer…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge recusou: este token ou conta não pode fazer isso aqui.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge recusou: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge recusou a alteração.';
  }

  @override
  String get pfForgeWrites => 'Permitir ações no forge';

  @override
  String get pfForgeWritesBody =>
      'Permite que o Mergelio crie pull e merge requests, comente, responda, envie revisões, faça merge, feche ou reabra, execute novamente CI com falha e crie, comente, feche, reabra e rotule issues com o seu token, sempre apenas quando você clicar. Desativado: o Mergelio só lê dos forges.';

  @override
  String get fwMaybeSent =>
      'Sem resposta a tempo — pode ter sido publicado mesmo assim. Verifique a conversa antes de enviar de novo.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'O comentário não foi publicado: $reason';
  }

  @override
  String get fwMerge => 'Merge…';

  @override
  String fwMergeTitle(String label, String target) {
    return 'Fazer merge de $label em $target?';
  }

  @override
  String get fwMergeMethodMerge => 'Criar um commit de merge';

  @override
  String get fwMergeMethodSquash => 'Squash e merge';

  @override
  String get fwMergeMethodRebase => 'Rebase e merge';

  @override
  String get fwMergeConfirm => 'Fazer merge';

  @override
  String fwMergeForgeCommits(String forge) {
    return 'O $forge faz o merge do lado dele — o Mergelio não faz nenhum commit localmente. Faça fetch depois para vê-lo aqui. Isso não pode ser desfeito pelo Mergelio.';
  }

  @override
  String get fwMergedDone => 'Merge feito';

  @override
  String get fwMergeHeadMoved =>
      'Novos commits receberam push desde que esta revisão foi aberta. Abra a revisão novamente para fazer merge do que você viu.';

  @override
  String get fwMergeNoMethod =>
      'Este repositório não permite nenhum método de merge que o Mergelio possa usar.';

  @override
  String get fwClose => 'Fechar';

  @override
  String get fwReopen => 'Reabrir';

  @override
  String get fwClosedDone => 'Fechado';

  @override
  String get fwReopenedDone => 'Reaberto';

  @override
  String get fwRerun => 'Executar novamente as falhas';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Executando novamente $count execuções com falha',
      one: 'Executando novamente 1 execução com falha',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Nenhuma execução com falha aqui que o $forge possa executar novamente';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count não puderam ser executadas novamente',
      one: '1 não pôde ser executada novamente',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return 'O $forge agora mostra um diff diferente para esta solicitação. Abra a revisão novamente para comentar sobre o que está lá agora.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Comentar na linha $line';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Comentar nas linhas $start–$end';
  }

  @override
  String get rcCommentThisLine => 'Comentar nesta linha';

  @override
  String get rcCommentHint => 'Comente nestas linhas';

  @override
  String get rcAddToReview => 'Adicionar à revisão';

  @override
  String get rcSave => 'Salvar';

  @override
  String get rcEdit => 'Editar';

  @override
  String get rcDelete => 'Excluir';

  @override
  String get rcPending => 'Pendente';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comentários pendentes',
      one: '1 comentário pendente',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Enviar revisão…';

  @override
  String get rcDiscard => 'Descartar';

  @override
  String get rcDiscardTitle => 'Descartar os comentários pendentes?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os $count comentários que você escreveu serão perdidos.',
      one: 'O comentário que você escreveu será perdido.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Escritos em outra versão desta solicitação, então não podem mais ser enviados. Copie o que precisar e depois descarte-os.';

  @override
  String rcSubmitTitle(String label) {
    return 'Revisar $label';
  }

  @override
  String get rcSummaryHint => 'Resumo (opcional)';

  @override
  String get rcSummaryNeeded => 'Solicitar alterações exige um resumo.';

  @override
  String get rcSubmit => 'Enviar';

  @override
  String get rcSubmitted => 'Revisão enviada';

  @override
  String get rcDropTitle => 'Descartar o comentário que você está escrevendo?';

  @override
  String get rcDropBody => 'O que você escreveu nele será perdido.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'Você tem comentários em rascunho não publicados nesta solicitação no $forge. Publique-os ou exclua-os lá primeiro — enviar esta revisão os publicaria também.';
  }

  @override
  String get rcSubmitDropTitle =>
      'Enviar sem o comentário que você está escrevendo?';

  @override
  String get rcSubmitDropBody =>
      'Ele ainda não faz parte da revisão e será perdido. Adicione-o ou salve-o primeiro para enviá-lo com os outros.';

  @override
  String get rcSubmitDropConfirm => 'Enviar sem ele';

  @override
  String rcWhyTwoDot(String mode) {
    return 'Comentários de linha são escritos na visualização “$mode” — a que mostra o próprio diff da solicitação.';
  }

  @override
  String get cprTitlePr => 'Criar pull request';

  @override
  String get cprTitleMr => 'Criar merge request';

  @override
  String get cprTitleLabel => 'Título';

  @override
  String get cprDescriptionLabel => 'Descrição';

  @override
  String get cprTargetHint => 'Branch de destino';

  @override
  String get cprDraft => 'Criar como rascunho';

  @override
  String cprPublishNote(String branch) {
    return '$branch ainda não está em origin. Ele receberá push para lá primeiro e passará a rastreá-lo.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fazer push de $count commits novos primeiro',
      one: 'Fazer push de 1 commit novo primeiro',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Criar';

  @override
  String get cprPushAndCreate => 'Push e criar';

  @override
  String get cprOpenInBrowser => 'Abrir no navegador';

  @override
  String cprCreatedPr(int number) {
    return 'Pull request #$number criado';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Merge request !$number criado';
  }

  @override
  String get cprOpenReview => 'Revisar';

  @override
  String get cprMaybeCreatedPr =>
      'Sem resposta a tempo — pode ter sido criado mesmo assim. Verifique os pull requests antes de criá-lo de novo.';

  @override
  String get cprMaybeCreatedMr =>
      'Sem resposta a tempo — pode ter sido criado mesmo assim. Verifique os merge requests antes de criá-lo de novo.';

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
          'origin ainda não tem $count commits de $branch — a página da solicitação mostra apenas o que origin tem',
      one:
          'origin ainda não tem 1 commit de $branch — a página da solicitação mostra apenas o que origin tem',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Push';

  @override
  String cprAccessUnknown(String forge) {
    return 'Não foi possível verificar o que o token do $forge pode fazer, então a página da solicitação foi aberta';
  }

  @override
  String get cprOpenedInBrowser => 'Aberto no navegador';

  @override
  String get cprHintOffPr =>
      'Para criar pull requests no Mergelio, ative “Permitir ações no forge” em Preferências → Credenciais.';

  @override
  String get cprHintOffMr =>
      'Para criar merge requests no Mergelio, ative “Permitir ações no forge” em Preferências → Credenciais.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Para criar pull requests no Mergelio, adicione um token do $forge em Preferências → Credenciais.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Para criar merge requests no Mergelio, adicione um token do $forge em Preferências → Credenciais.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Este token só tem permissão de leitura. Criar pull requests no Mergelio exige o escopo “$scope”.';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Este token só tem permissão de leitura. Criar merge requests no Mergelio exige o escopo “$scope”.';
  }

  @override
  String get ixClose => 'Fechar issue';

  @override
  String get ixReopen => 'Reabrir issue';

  @override
  String get ixClosedDone => 'Issue fechada';

  @override
  String get ixReopenedDone => 'Issue reaberta';

  @override
  String get ixLabels => 'Rótulos…';

  @override
  String ixLabelsTitle(int number) {
    return 'Rótulos em #$number';
  }

  @override
  String get ixLabelsNone =>
      'Este repositório ainda não tem rótulos. Os rótulos são criados no forge.';

  @override
  String get ixLabelsSave => 'Salvar';

  @override
  String get ixLabelsDone => 'Rótulos atualizados';

  @override
  String get ixNew => 'Nova issue';

  @override
  String ixCreated(int number) {
    return 'Issue #$number criada';
  }

  @override
  String get ixOpenIssue => 'Abrir';

  @override
  String get ixMaybeCreated =>
      'Sem resposta a tempo — pode ter sido criada mesmo assim. Verifique as issues antes de criá-la de novo.';

  @override
  String ixAccessUnknown(String forge) {
    return 'Não foi possível verificar o que o token do $forge pode fazer, então a página de nova issue foi aberta';
  }

  @override
  String get ixHintOff =>
      'Para criar issues no Mergelio, ative “Permitir ações no forge” em Preferências → Credenciais.';

  @override
  String ixHintNoToken(String forge) {
    return 'Para criar issues no Mergelio, adicione um token do $forge em Preferências → Credenciais.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Este token só tem permissão de leitura. Criar issues no Mergelio exige o escopo “$scope”.';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'Não foi possível abrir a página de nova issue no navegador';

  @override
  String get prefsTabAi => 'IA';

  @override
  String get aiOllamaTitle => 'Modelos locais (Ollama)';

  @override
  String get aiOllamaEnable => 'Usar modelos locais do Ollama';

  @override
  String get aiOllamaEnableHint =>
      'O Mergelio se comunica apenas com o servidor Ollama no endereço abaixo. Nada é contatado enquanto isto estiver desativado.';

  @override
  String get aiOllamaAddress => 'Endereço do servidor';

  @override
  String get aiOllamaAddressInvalid =>
      'Digite um endereço http:// ou https:// sem nome de usuário nem senha, como http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Verificando…';

  @override
  String aiOllamaConnected(String version) {
    return 'Conectado — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'O Ollama não está em execução em $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'Algo respondeu neste endereço, mas não é o Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'O servidor respondeu com HTTP $code. Se o Ollama estiver atrás de um proxy, verifique se ele deixa as requisições passarem.';
  }

  @override
  String get aiOllamaRefresh => 'Verificar novamente';

  @override
  String get aiOllamaModel => 'Modelo';

  @override
  String get aiOllamaNoModels =>
      'Nenhum modelo baixado ainda. Execute “ollama pull <model>” em um terminal e verifique novamente.';

  @override
  String get aiOllamaModelsFailed =>
      'Não foi possível listar os modelos baixados';

  @override
  String get aiOllamaModelNone => 'Escolha um modelo';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model não está mais baixado neste servidor';
  }

  @override
  String get aiGenButton => 'Escrever mensagem com IA';

  @override
  String get aiGenTitle => 'Escrevendo a mensagem do commit';

  @override
  String aiGenWorking(String model) {
    return '$model está escrevendo a mensagem…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Para isso, suas alterações são enviadas para $host.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'Nenhuma mensagem foi escrita: $reason';
  }

  @override
  String get aiGenNothing =>
      'a resposta do modelo não continha nenhuma mensagem';

  @override
  String get aiGenOwnTitle => 'Escreva a mensagem você mesmo';

  @override
  String get aiGenOwnHint =>
      'Esta é a mensagem que o git criou juntando os commits do squash. Altere-a ou mantenha-a como está.';

  @override
  String get aiGenKeep => 'Manter a mensagem do git';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Commit de squash $index de $count: $subject';
  }

  @override
  String get rbAiSquash => 'Escrever as mensagens dos commits de squash com IA';

  @override
  String rbAiSquashHint(String model) {
    return 'Quando o rebase terminar, $model escreve uma nova mensagem para cada commit feito com squash. Você pode cancelar e escrever a sua.';
  }

  @override
  String get aiMergeButton => 'Sugerir um merge com IA';

  @override
  String get aiMergeAll => 'Sugerir todos com IA';

  @override
  String get aiMergeTitle => 'Mesclando o conflito';

  @override
  String aiMergeWorking(String model) {
    return '$model está mesclando o conflito…';
  }

  @override
  String get aiMergeSuggestion =>
      'Sugestão da IA — confira e depois use ou altere. Nada é resolvido até você fazer isso.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Conflito $index de $count em $path';
  }

  @override
  String get mergeLineByLine =>
      'Cada linha foi alterada em apenas um lado, então isto foi mesclado linha por linha a partir da base. Confira e depois use.';

  @override
  String get aiMergeReplaceTitle => 'Substituir a sua edição?';

  @override
  String get aiMergeReplaceBody =>
      'O resultado deste conflito tem alterações suas. Uma nova sugestão as substitui.';

  @override
  String get aiMergeReplace => 'Substituir';

  @override
  String get insTitle => 'Estatísticas do repositório';

  @override
  String get insPaletteOpen => 'Estatísticas do repositório…';

  @override
  String get insPeriodAll => 'Todo o histórico';

  @override
  String get insPeriodYear => 'Últimos 12 meses';

  @override
  String get insPeriodQuarter => 'Últimos 90 dias';

  @override
  String get insPeriodMonth => 'Últimos 30 dias';

  @override
  String get insStatCommits => 'Commits';

  @override
  String get insStatContributors => 'Colaboradores';

  @override
  String get insStatLines => 'Linhas alteradas';

  @override
  String get insStatFiles => 'Arquivos alterados';

  @override
  String get insActivity => 'Atividade de commits';

  @override
  String get insPerWeek => 'por semana';

  @override
  String get insPerMonth => 'por mês';

  @override
  String get insPerYear => 'por ano';

  @override
  String get insLoadFailed => 'Não foi possível ler o histórico.';

  @override
  String get insRetry => 'Tentar novamente';

  @override
  String insWeekOf(String date) {
    return 'Semana de $date';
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
  String get insFiles => 'Arquivos mais alterados';

  @override
  String insShowAll(int count) {
    return 'Mostrar todos ($count)';
  }

  @override
  String get insShowFewer => 'Mostrar menos';

  @override
  String get insOnlyAuthor => 'Mostrar só o trabalho desta pessoa';

  @override
  String get insShowEveryone => 'Mostrar todos';

  @override
  String get insEmpty => 'Nenhum commit neste período.';

  @override
  String get insFootnote =>
      'Commits de merge não são contados. As datas são de quando cada mudança foi escrita (data do autor). Os nomes seguem o .mailmap do repositório.';

  @override
  String insTruncated(String count) {
    return 'Só os $count commits mais recentes são contados.';
  }
}
