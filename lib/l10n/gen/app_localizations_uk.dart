// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'Скасувати';

  @override
  String get save => 'Зберегти';

  @override
  String get delete => 'Видалити';

  @override
  String get close => 'Закрити';

  @override
  String get apply => 'Застосувати';

  @override
  String get import => 'Імпорт';

  @override
  String get export => 'Експорт';

  @override
  String get tooltipTerminal => 'Термінал (⌘`)';

  @override
  String get tooltipSearch => 'Пошук (⌘F)';

  @override
  String get tooltipPalette => 'Палітра команд (⌘K)';

  @override
  String get tooltipPreferences => 'Налаштування (⌘,)';

  @override
  String get tooltipProfiles => 'Профілі';

  @override
  String get tooltipProjectFiles => 'Файли проєкту';

  @override
  String get tooltipHistory => 'Історія';

  @override
  String get opFetch => 'Отримати';

  @override
  String get opPull => 'Стягнути';

  @override
  String get opPullRebase => 'Стягнути (перебазувати)';

  @override
  String get opPush => 'Відправити';

  @override
  String get opPushOrigin => 'Відправити в origin';

  @override
  String get opForcePush => 'Примусово відправити (with lease)';

  @override
  String get opPushOptions => 'Відправити…';

  @override
  String get welcomeOpen => 'Відкрити';

  @override
  String get welcomeRecents => 'Нещодавні репозиторії';

  @override
  String get welcomeNoRecents => 'Ще немає нещодавніх репозиторіїв';

  @override
  String get prefsTitle => 'Налаштування';

  @override
  String get prefsTabGeneral => 'Загальні';

  @override
  String get prefsTabAppearance => 'Вигляд';

  @override
  String get prefsTabShortcuts => 'Комбінації клавіш';

  @override
  String get prefsTabCredentials => 'Облікові дані';

  @override
  String get prefsAutoFetch => 'Автоотримання';

  @override
  String get prefsFetchNotesWithFetch =>
      'Отримувати нотатки з кожним отриманням';

  @override
  String get prefsAutoFetchInterval => 'Інтервал автоотримання';

  @override
  String get prefsConfirmDestructive => 'Підтверджувати руйнівні дії';

  @override
  String get prefsRestoreTabs => 'Відновлювати вкладки при запуску';

  @override
  String get prefsZoom => 'Масштаб';

  @override
  String get prefsGroupStyle => 'Перемикач груп';

  @override
  String get prefsPullStrategy => 'Стратегія стягування';

  @override
  String get prefsPullAutostash => 'Автосхов під час стягування';

  @override
  String get prefsDateFormat => 'Формат дати';

  @override
  String get prefsGraphColumns => 'Стовпці графа';

  @override
  String get prefsCompactRows => 'Компактні рядки';

  @override
  String get prefsLanguage => 'Мова';

  @override
  String get prefsTheme => 'Тема';

  @override
  String get prefsAccent => 'Акцент';

  @override
  String get prefsBranchColours => 'Кольори гілок';

  @override
  String get prefsResetColours => 'Скинути кольори';

  @override
  String get prefsSavedThemes => 'Збережені теми';

  @override
  String get prefsSaveCurrent => 'Зберегти поточну…';

  @override
  String get strategyMerge => 'злиття';

  @override
  String get strategyRebase => 'перебазування';

  @override
  String get dateMedium => 'середній';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'короткий';

  @override
  String get prefsClockFormat => 'Годинник';

  @override
  String get clock24 => '24-годинний';

  @override
  String get clock12 => '12-годинний';

  @override
  String get themeDark => 'темна';

  @override
  String get themeLight => 'світла';

  @override
  String get themeSystem => 'системна';

  @override
  String get languageSystem => 'Системна';

  @override
  String get graphHistory => 'ІСТОРІЯ';

  @override
  String get graphLoadingOlder => 'Завантаження давніших комітів…';

  @override
  String get graphCompact => 'Компактно';

  @override
  String get filterHideMerges => 'Сховати злиття';

  @override
  String get filterHideTags => 'Сховати теги';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'У змінах…';

  @override
  String get searchContentHelp => 'Коміти, які додали або видалили цей текст';

  @override
  String get searchContentRegexHelp =>
      'Коміти з доданим або видаленим рядком, що відповідає цьому регулярному виразу';

  @override
  String get searchRunning => 'Пошук…';

  @override
  String get searchNoMatches => 'Немає збігів';

  @override
  String get searchAuthorHelp => 'Ім\'я або email, пошук по всій історії';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще до $count збігу у давнішій історії — завантажити',
      many: 'Ще до $count збігів у давнішій історії — завантажити',
      few: 'Ще до $count збігів у давнішій історії — завантажити',
      one: 'Ще до $count збігу у давнішій історії — завантажити',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'Дата';

  @override
  String get filterDateHelp => 'Фільтр за датою створення коміту автором';

  @override
  String get filterDateAny => 'Будь-коли';

  @override
  String get filterDateWeek => 'Останні 7 днів';

  @override
  String get filterDateMonth => 'Останні 30 днів';

  @override
  String get filterDateYear => 'Останні 12 місяців';

  @override
  String get filterDateCustom => 'Власний період…';

  @override
  String filterDateSince(String date) {
    return 'Від $date';
  }

  @override
  String filterDateUntil(String date) {
    return 'До $date';
  }

  @override
  String get menuCheckout => 'Переключитися на цей коміт';

  @override
  String get menuCreateBranch => 'Створити гілку тут';

  @override
  String get menuCreateTag => 'Створити тег тут';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'Відкотити';

  @override
  String get menuRebaseHere => 'Перебазувати сюди…';

  @override
  String get menuCreateFixup => 'Підготувати fixup для цього коміту';

  @override
  String get menuResetMixed => 'Скинути сюди (--mixed)';

  @override
  String get menuResetHard => 'Скинути сюди (--hard)';

  @override
  String get menuEditMessage => 'Редагувати повідомлення…';

  @override
  String get menuSplitCommit => 'Розділити коміт…';

  @override
  String get menuCopySummary => 'Копіювати заголовок';

  @override
  String get menuCopyDescription => 'Копіювати опис';

  @override
  String get menuCopyMessage => 'Копіювати повідомлення';

  @override
  String get menuCopySha => 'Копіювати SHA';

  @override
  String get menuMarkCompare => 'Позначити для порівняння';

  @override
  String get menuClearCompareMark => 'Зняти позначку порівняння';

  @override
  String menuCompareWith(String ref) {
    return 'Порівняти з $ref';
  }

  @override
  String get rewordTitle => 'Редагувати повідомлення коміту';

  @override
  String get commitMessageUnreadable =>
      'Не вдалося прочитати повідомлення цього коміту';

  @override
  String get rewordPushedTitle => 'Переписати відправлений коміт?';

  @override
  String rewordPushedBody(String branches) {
    return 'Цей коміт уже є в $branches. Зміна повідомлення переписує історію, тож гілку доведеться відправити примусово, а всі, хто її отримав, муситимуть зробити reset.';
  }

  @override
  String get rewordPushedConfirm => 'Все одно переписати';

  @override
  String splitPushedBody(String branches) {
    return 'Цей коміт уже є в $branches. Розділення переписує історію, тож гілку доведеться відправити примусово, а всі, хто її отримав, муситимуть зробити reset.';
  }

  @override
  String get mergeResolveConflicts => 'Вирішити конфлікти';

  @override
  String get mergeRebase => 'Перебазувати';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return 'Відкотити $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return 'Злиття $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return 'Злиття $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total вирішено';
  }

  @override
  String get mergeNextUnresolved => 'Наступний невирішений';

  @override
  String get mergeAbort => 'Перервати';

  @override
  String get mergeResolve => 'Вирішити';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'Коміт $sha від $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'Зміни в робочому дереві';

  @override
  String get a11yCommitGraph => 'Граф історії комітів';

  @override
  String get shellAddRepository => 'Додати репозиторій';

  @override
  String get shellOpenRepoMenu => 'Відкрити…';

  @override
  String get shellCloneRepoMenu => 'Клонувати…';

  @override
  String get shellCreateRepoMenu => 'Створити…';

  @override
  String get shellOpenRecentMenu => 'Відкрити нещодавні';

  @override
  String get shellRepoGroup => 'Група репозиторіїв';

  @override
  String get shellAllGroups => 'Усі';

  @override
  String get shellNewGroup => 'Нова група';

  @override
  String get shellNewGroupMenu => 'Нова група…';

  @override
  String get shellGroupName => 'Назва групи';

  @override
  String get shellRenameGroup => 'Перейменувати групу';

  @override
  String get shellRenameMenu => 'Перейменувати…';

  @override
  String get shellRenameGroupMenu => 'Перейменувати групу…';

  @override
  String get shellDeleteGroupTitle => 'Видалити групу?';

  @override
  String get shellDeleteGroupMenu => 'Видалити групу…';

  @override
  String shellDeleteGroupBody(String name) {
    return '«$name» буде вилучено з перемикача. Репозиторії з неї залишаться відкритими, але без групи.';
  }

  @override
  String get shellCloseTab => 'Закрити вкладку';

  @override
  String get shellCloseOthers => 'Закрити інші';

  @override
  String shellRemoveFromGroup(String name) {
    return 'Вилучити з $name';
  }

  @override
  String shellMoveToGroup(String name) {
    return 'Перемістити до $name';
  }

  @override
  String get tabWorktree => 'Робоче дерево';

  @override
  String tabWorktreeOf(String parent) {
    return 'Робоче дерево репозиторію $parent';
  }

  @override
  String get wtAdd => 'Додати робоче дерево';

  @override
  String get wtLocation => 'Розташування';

  @override
  String get wtBrowse => 'Огляд…';

  @override
  String get wtNewBranch => 'Нова гілка';

  @override
  String get wtFrom => 'від';

  @override
  String get wtExistingBranch => 'Наявна гілка';

  @override
  String get wtDetachedAt => 'Відокремлено на';

  @override
  String wtHeldBy(String name) {
    return '— у $name';
  }

  @override
  String get wtBranchExists => 'Така гілка вже існує';

  @override
  String get wtDirNotEmpty => 'Ця тека не порожня';

  @override
  String get wtSubmodulesNote =>
      'Підмодулі не отримуються в новому робочому дереві; ініціалізуйте їх там самостійно.';

  @override
  String get wtOpenInNewTab => 'Відкрити в новій вкладці';

  @override
  String get wtRemoveTitle => 'Видалити робоче дерево?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'Переключено на: $branch';
  }

  @override
  String get wtDirDeleted => 'Теку буде видалено.';

  @override
  String get wtRemove => 'Видалити';

  @override
  String get wtHasChangesTitle => 'Робоче дерево має зміни';

  @override
  String get wtForcingDiscards => 'Примусове видалення відкине ці зміни.';

  @override
  String get wtForceRemove => 'Видалити примусово';

  @override
  String get wtMoveTitle => 'Перемістити робоче дерево';

  @override
  String get wtAlreadyThere => 'Воно вже там';

  @override
  String wtNewLocationFor(String name) {
    return 'Нове розташування для $name';
  }

  @override
  String get wtMove => 'Перемістити';

  @override
  String get wtAlreadyCheckedOut => 'Уже переключено';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return 'Гілку $branch використовує робоче дерево за шляхом';
  }

  @override
  String get wtTwoPlacesWarning =>
      'Перемикання попри це розмістить гілку у двох місцях одночасно; коміти, зроблені в одному, не потраплять до іншого.';

  @override
  String get wtCheckoutAnyway => 'Усе одно переключитися';

  @override
  String get wtOpenWorktree => 'Відкрити робоче дерево';

  @override
  String get wtPruneTitle => 'Очистити застарілі робочі дерева';

  @override
  String get wtNothingToPrune => 'Нема чого очищати.';

  @override
  String get wtEntriesWillBeRemoved => 'Ці записи буде видалено:';

  @override
  String get wtPrune => 'Очистити';

  @override
  String get sbRepository => 'Репозиторій';

  @override
  String get sbCollapse => 'Згорнути';

  @override
  String get sbCouldNotRead => 'Не вдалося прочитати репозиторій';

  @override
  String get sbRetry => 'Повторити';

  @override
  String get sbBranches => 'Гілки';

  @override
  String get sbNoBranches => 'Немає гілок';

  @override
  String get sbRemotes => 'Віддалені репозиторії';

  @override
  String get sbNoRemotes => 'Немає віддалених репозиторіїв';

  @override
  String get sbTags => 'Теги';

  @override
  String get sbNoTags => 'Немає тегів';

  @override
  String get sbStashes => 'Схованки';

  @override
  String get sbNoStashes => 'Немає схованок';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'Немає записів reflog';

  @override
  String get sbCopySha => 'Копіювати SHA';

  @override
  String get sbReflogFailed => 'Не вдалося прочитати reflog';

  @override
  String sbReflogTruncated(int count) {
    return 'Показано перші $count записів';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return 'Переключитися на $sha?';
  }

  @override
  String get sbReflogDetachBody =>
      'HEAD буде відокремлено на цьому коміті. Жодна гілка не переміщується, тож ви можете будь-коли повернутися до своєї гілки.';

  @override
  String get sbReflogDetach => 'Переключитися';

  @override
  String get sbReflogFilter => 'Фільтрувати записи';

  @override
  String get sbReflogNoMatches => 'Немає відповідних записів';

  @override
  String get sbBranchFilter => 'Фільтрувати гілки';

  @override
  String get sbBranchNoMatches => 'Немає відповідних гілок';

  @override
  String get sbClearFilter => 'Очистити фільтр';

  @override
  String get grfHide => 'Сховати в графі';

  @override
  String get grfShow => 'Показати в графі';

  @override
  String get grfSolo => 'Лише ця гілка в графі';

  @override
  String get grfUnsolo => 'Показати не лише цю';

  @override
  String get grfHiddenMark => 'Схована в графі';

  @override
  String get grfSoloMark => 'Показана окремо в графі';

  @override
  String grfBarSolo(String names) {
    return 'Граф показує лише $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гілки сховано з графа',
      many: '$count гілок сховано з графа',
      few: '$count гілки сховано з графа',
      one: '$count гілку сховано з графа',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'Показати всі';

  @override
  String get sbSubmodules => 'Підмодулі';

  @override
  String get sbNoSubmodules => 'Немає підмодулів';

  @override
  String get sbAddRemoteRow => 'Додати віддалений…';

  @override
  String get sbAddRemoteTitle => 'Додати віддалений';

  @override
  String get sbAdd => 'Додати';

  @override
  String get sbAddSubmoduleRow => 'Додати підмодуль…';

  @override
  String get sbPop => 'Дістати';

  @override
  String get sbInit => 'Ініціалізувати';

  @override
  String get sbUpdate => 'Оновити';

  @override
  String get sbUpdateToRemote => 'Оновити до віддаленого';

  @override
  String get sbSync => 'Синхронізувати';

  @override
  String get sbDeinit => 'Деініціалізувати';

  @override
  String get sbReset => 'Скинути';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return 'Скинути $branch до $upstream?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count невідправленого коміта у $branch буде вилучено. Цю дію можна скасувати.',
      many:
          '$count невідправлених комітів у $branch буде вилучено. Цю дію можна скасувати.',
      few:
          '$count невідправлені коміти у $branch буде вилучено. Цю дію можна скасувати.',
      one:
          '$count невідправлений коміт у $branch буде вилучено. Цю дію можна скасувати.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch буде переміщено до $upstream. Цю дію можна скасувати.';
  }

  @override
  String get sbCheckout => 'Переключитися';

  @override
  String get sbMergeIntoCurrent => 'Злити в поточну';

  @override
  String get sbRebaseOntoCurrent => 'Перебазувати на поточну';

  @override
  String get sbCompareWithCurrent => 'Порівняти з поточною';

  @override
  String get sbSetUpstreamItem => 'Встановити відстеження…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return 'Відстеження для $branch';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'напр. origin/$branch';
  }

  @override
  String get sbResetToRemote => 'Скинути до віддаленої…';

  @override
  String get sbRenameItem => 'Перейменувати…';

  @override
  String get sbRenameBranchTitle => 'Перейменувати гілку';

  @override
  String get sbDeleteBranch => 'Видалити гілку';

  @override
  String sbDeleteBranchTitle(String branch) {
    return 'Видалити $branch?';
  }

  @override
  String get sbDeleteBranchBody =>
      'Посилання на гілку буде вилучено. Цю дію можна скасувати.';

  @override
  String get sbDeleteBranchAndRemote => 'Видалити гілку та віддалену…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return 'Видалити $branch і $upstream?';
  }

  @override
  String get sbDeleteBothBody =>
      'Гілку буде вилучено тут і на віддаленому репозиторії. Скасувати можна лише локальну половину.';

  @override
  String get sbDeleteBoth => 'Видалити обидві';

  @override
  String sbCheckedOutIn(String name) {
    return 'Використовується в $name';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return 'Злити «$source» у «$target»';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return 'Перебазувати «$source» на «$target»';
  }

  @override
  String bdFastForward(String source, String target) {
    return 'Перемотати «$target» до «$source»';
  }

  @override
  String bdMoveHere(String source, String target) {
    return 'Перемістити «$source» на «$target»';
  }

  @override
  String bdResetSoft(String source, String target) {
    return 'Скинути «$source» до «$target» (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return 'Скинути «$source» до «$target» (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return 'Скинути «$source» до «$target» (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return 'Перенести «$target» на «$source» (cherry-pick)';
  }

  @override
  String bdMergeBody(String source, String target) {
    return 'Перемикає на «$target» і зливає в неї «$source».';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return 'Перемикає на «$source» і переносить її коміти на «$target».';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return 'Пересуває «$target» вперед до «$source». Новий коміт не створюється.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return 'Спрямовує «$source» на «$target» без перемикання. Коміти, що були лише в «$source», можуть стати недосяжними; скасування повертає гілку назад.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return 'Пересуває «$source» на «$target». Зміни з покинутих комітів лишаються в індексі.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return 'Пересуває «$source» на «$target». Зміни з покинутих комітів лишаються в робочому дереві, не проіндексовані.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return 'Пересуває «$source» на «$target» і відкидає покинуті коміти. Незакомічені зміни спершу ховаються в stash.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return 'Перемикає на «$source» і застосовує коміт «$target» поверх неї.';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'Клацніть, щоб показати вершину · подвійне клацання — переключитися на $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'Клацніть, щоб показати вершину · подвійне клацання — переключитися на $name';
  }

  @override
  String get sbHasLocalBranch => 'Має локальну гілку';

  @override
  String sbSwitchTo(String branch) {
    return 'Переключитися на $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return 'Переключитися на $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return 'Злити $name у поточну';
  }

  @override
  String sbResetToThis(String branch) {
    return 'Скинути $branch до цього';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'Гілку буде видалено на $remote. Локальна гілка з такою ж назвою залишиться. Цю дію не можна скасувати.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return 'Видалити $name…';
  }

  @override
  String sbFetchRemote(String remote) {
    return 'Отримати з $remote';
  }

  @override
  String get sbPrune => 'Очистити';

  @override
  String get sbCopyUrl => 'Копіювати URL';

  @override
  String get sbEditRemoteTitle => 'Редагувати віддалений';

  @override
  String get sbEditRemoteItem => 'Редагувати віддалений…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'Вилучити віддалений $remote?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'Його гілки відстеження зникнуть разом із ним. Скасування відновить віддалений; отримайте зміни, щоб повернути гілки.';

  @override
  String get sbRemove => 'Вилучити';

  @override
  String get sbRemoveRemoteItem => 'Вилучити віддалений…';

  @override
  String get sbPushTag => 'Відправити тег';

  @override
  String get sbDeleteRemoteTag => 'Видалити тег на віддаленому…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return 'Видалити тег $tag на $remote?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'Тег буде видалено з віддаленого репозиторію. Локальний тег залишиться, і цю дію не можна скасувати.';

  @override
  String get sbCopyName => 'Копіювати назву';

  @override
  String sbCopyNamed(String name) {
    return 'Копіювати «$name»';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'Видалити тег $tag?';
  }

  @override
  String get sbDeleteTagBody =>
      'Тег буде вилучено локально. Цю дію можна скасувати.';

  @override
  String get sbDeleteTag => 'Видалити тег';

  @override
  String get sbRenameTagTitle => 'Перейменувати тег';

  @override
  String get sbCheckoutDetached => 'Переключитися (відʼєднаний HEAD)';

  @override
  String get sbCreateBranchFromTag => 'Створити гілку з тегу…';

  @override
  String sbDropStashTitle(String ref) {
    return 'Вилучити $ref?';
  }

  @override
  String get sbDropStashBody =>
      'Схованку буде видалено. Спливне сповіщення дозволить її відновити.';

  @override
  String get sbDrop => 'Вилучити';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return 'Вилучити $name?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return 'Підмодуль за шляхом $path буде деініціалізовано та вилучено з .gitmodules. Цю дію не можна скасувати.';
  }

  @override
  String get discard => 'Відкинути';

  @override
  String get create => 'Створити';

  @override
  String get edit => 'Редагувати';

  @override
  String get rename => 'Перейменувати';

  @override
  String get commonUnsavedChanges => 'Незбережені зміни';

  @override
  String get commonFileChangedOnDisk => 'Файл змінено на диску';

  @override
  String get commonOverwrite => 'Перезаписати';

  @override
  String get diffDiscardEditsTitle => 'Відкинути зміни?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'Введений тут текст не було записано у $path.';
  }

  @override
  String get diffSelectAll => 'Вибрати все';

  @override
  String diffDiscardFileTitle(String path) {
    return 'Відкинути $path?';
  }

  @override
  String get diffDiscardFileBody =>
      'Це видалить невідстежуваний файл. Дію можна скасувати.';

  @override
  String get filesEditor => 'Редактор';

  @override
  String filesClosePath(String path) {
    return 'Закрити $path';
  }

  @override
  String get filesName => 'Назва';

  @override
  String get filesRenameTitle => 'Перейменувати';

  @override
  String get filesNewName => 'Нова назва';

  @override
  String filesDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return 'Відкинути зміни у $name?';
  }

  @override
  String get filesRefresh => 'Оновити';

  @override
  String get filesCollapse => 'Згорнути';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Також видалити $count невідстежуваного файла',
      many: 'Також видалити $count невідстежуваних файлів',
      few: 'Також видалити $count невідстежувані файли',
      one: 'Також видалити $count невідстежуваний файл',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'Відкинути блок змін?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкинути $count рядка?',
      many: 'Відкинути $count рядків?',
      few: 'Відкинути $count рядки?',
      one: 'Відкинути $count рядок?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'Це вилучить вибрані зміни з робочого дерева. Дію можна скасувати.';

  @override
  String get bbOpenRepoFirst => 'Спершу відкрийте репозиторій';

  @override
  String get bbOperationRunning => 'Операція вже виконується';

  @override
  String get bbNoRemote => 'Віддалений репозиторій не налаштовано';

  @override
  String bbUndoLabelled(String label) {
    return 'Скасувати $label (⌘Z)';
  }

  @override
  String get bbUndo => 'Скасувати (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return 'Повторити $label (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'Повторити (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'Отримати з origin';

  @override
  String get bbFetchAllRemotes => 'Отримати з усіх віддалених';

  @override
  String get bbPullAllRemotes => 'Стягнути (усі віддалені)';

  @override
  String get bbPullFfOnly => 'Стягнути (лише перемотка)';

  @override
  String get bbPullMerge => 'Стягнути (злиття)';

  @override
  String get bbForcePushTitle => 'Примусово відправити?';

  @override
  String get bbForcePushBody =>
      'Це перезапише віддалену гілку вашою локальною історією (через --force-with-lease, який усе одно відмовить, якщо віддалена гілка несподівано змінилася).';

  @override
  String get bbForcePush => 'Примусово відправити';

  @override
  String get bbBranch => 'Гілка';

  @override
  String get bbMerge => 'Злити';

  @override
  String get bbStash => 'Сховати';

  @override
  String get sbarNoProfile => 'Немає профілю';

  @override
  String get sbarNoRepository => 'Немає репозиторію';

  @override
  String get sbarDark => 'Темна';

  @override
  String get sbarLight => 'Світла';

  @override
  String sbarCancelBusy(String label) {
    return 'Скасувати $label';
  }

  @override
  String get tbComingLater => 'З’явиться на пізнішому етапі';

  @override
  String get tbTerminal => 'Термінал';

  @override
  String get tbGlobalSearch => 'Глобальний пошук';

  @override
  String get tbCommandPalette => 'Палітра команд';

  @override
  String get railExpand => 'Розгорнути';

  @override
  String gaCheckoutBranch(String name) {
    return 'Переключитися: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'Перейти до: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'щойно';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes хв тому';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours год тому';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days дн. тому';
  }

  @override
  String get rmcNotFetched => 'Цей репозиторій ще нічого не отримував.';

  @override
  String rmcLastFetched(String age) {
    return 'Останнє отримання $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return 'Злити з $remote?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source — це гілка відстеження. Вона актуальна лише станом на останнє отримання з $remote.';
  }

  @override
  String get rmcMergeAsIs => 'Злити як є';

  @override
  String get rmcFetchAndMerge => 'Отримати і злити';

  @override
  String get ropCreateBranchTitle => 'Створити гілку';

  @override
  String get ropCurrentBranch => 'поточну гілку';

  @override
  String ropMergeIntoTitle(String branch) {
    return 'Злити в $branch';
  }

  @override
  String get ropCreateTagTitle => 'Створити тег';

  @override
  String get ropTagName => 'Назва тегу';

  @override
  String get ropType => 'Тип';

  @override
  String get ropTagMessage => 'Повідомлення тегу';

  @override
  String get ropTagLightweight => 'легкий';

  @override
  String get ropTagAnnotated => 'анотований';

  @override
  String get ropTagSign => 'Підписати тег';

  @override
  String get ropTagSigningKey => 'Ключ підпису';

  @override
  String get ropTagDefaultKey => 'Типовий ключ';

  @override
  String get ropPushTitle => 'Відправити';

  @override
  String get ropPushRemote => 'Віддалений репозиторій';

  @override
  String get ropPushTags => 'Також відправити всі теги';

  @override
  String get ropPushNotes => 'Також відправити нотатки';

  @override
  String get ropPushForce => 'Примусово (with lease)';

  @override
  String get ropPushNoRemotes =>
      'У цьому репозиторії немає віддалених репозиторіїв. Додайте один перед відправленням.';

  @override
  String get ropStashChangesTitle => 'Сховати зміни';

  @override
  String get ropBranchName => 'Назва гілки';

  @override
  String get ropStartFrom => 'Почати від';

  @override
  String get ropCheckoutAfterCreating => 'Переключитися після створення';

  @override
  String get ropNoOtherBranches => 'Немає інших гілок для злиття.';

  @override
  String get ropBranchToMerge => 'Гілка для злиття';

  @override
  String get ropMerge => 'Злити';

  @override
  String get ropSquash => 'Стиснути (проіндексувати, без коміту)';

  @override
  String get ropNoCommit => 'Проіндексувати злиття, без коміту';

  @override
  String get ropFavorLabel => 'Якщо обидві сторони змінили ті самі рядки';

  @override
  String get ropFavorAsk => 'Запитати';

  @override
  String get ropFavorOurs => 'Наші';

  @override
  String get ropFavorTheirs => 'Їхні';

  @override
  String get ropMessageOptional => 'Повідомлення (необов’язково)';

  @override
  String get ropOnlyStaged => 'Лише проіндексовані зміни';

  @override
  String get ropStash => 'Сховати';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'Відкотити злиття $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'Cherry-pick злиття $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      'Злиття поєднало дві лінії історії, тож git має знати, яку з них залишити. Зміни з іншої гілки буде скасовано.';

  @override
  String get ropMainlineCherryPickBody =>
      'У злиття немає єдиного набору змін для повторення, тож git потрібен батьківський коміт для порівняння. Зміни з іншої гілки буде застосовано.';

  @override
  String ropMainlineParent(int n) {
    return 'Батьківський коміт $n';
  }

  @override
  String get ropMainlineParentFirst => 'гілка, у яку зливали';

  @override
  String get ropMainlineParentOther => 'злита гілка';

  @override
  String get shellPrevOpUnfinished => 'Попередня операція могла не завершитися';

  @override
  String get wtpChanges => 'ЗМІНИ';

  @override
  String get wtpDiscardAll => 'Відкинути всі зміни';

  @override
  String get repoRefresh => 'Оновити';

  @override
  String get repoRefreshTooltip => 'Оновити (⌘R)';

  @override
  String get wtpUnstaged => 'НЕПРОІНДЕКСОВАНІ';

  @override
  String get wtpStageAll => 'Проіндексувати все';

  @override
  String get wtpStaged => 'ПРОІНДЕКСОВАНІ';

  @override
  String get wtpUnstageAll => 'Зняти індексацію з усього';

  @override
  String wtpAbortTitle(String name) {
    return 'Перервати $name?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'Проіндексоване вирішення буде відкинуто, і репозиторій повернеться до стану, з якого почався $name.';
  }

  @override
  String get wtpAbort => 'Перервати';

  @override
  String wtpOpPausedBody(String name) {
    return '$name призупинено. Перегляньте проіндексовані файли, потім продовжте.';
  }

  @override
  String get wtpMergeOpenBody =>
      'Триває злиття. Перегляньте проіндексовані файли, потім зробіть коміт.';

  @override
  String get wtpBreakPausedBody =>
      'Перебазування призупинено на зупинці. Роззирніться, за потреби зробіть коміт чи виправте його, потім продовжте.';

  @override
  String get wtpRewordRejectedBody =>
      'Перебазування призупинено: нове повідомлення коміту відхилено, зазвичай хуком. Виправте повідомлення самостійно або продовжте, щоб залишити старе.';

  @override
  String get wtpSplitPausedBody =>
      'Перебазування призупинено на коміті для редагування. Під час розділення його зміни повернуто в робоче дерево, не проіндексованими: проіндексуйте й закомітьте їх стількома частинами, скільки потрібно, потім продовжте.';

  @override
  String wtpExecFailedBody(String command) {
    return 'Крок exec `$command` завершився з помилкою. Виправте проблему й закомітьте виправлення, потім продовжте — команда повторно не виконується.';
  }

  @override
  String get wtpShowOutput => 'Показати вивід';

  @override
  String get wtpHideOutput => 'Сховати вивід';

  @override
  String wtpContinueOp(String name) {
    return 'Продовжити $name';
  }

  @override
  String get wtpTreeClean => 'Робоче дерево чисте';

  @override
  String get wtpNothingToCommit => 'Нема чого комітити';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'Історія файлу';

  @override
  String get wtpBlame => 'Авторство';

  @override
  String get rfvRestoreThisVersion => 'Відновити цю версію';

  @override
  String get rfvRestoreParentVersion => 'Відновити версію до цього коміту';

  @override
  String get wtpDiscardChanges => 'Відкинути зміни';

  @override
  String get wtpFinishOpFirst => 'Спершу завершіть операцію';

  @override
  String get wtpFinishOpBody =>
      'Продовжте або перервіть її вище; коміт тут залишить решту послідовності незавершеною.';

  @override
  String get wtpMessageEmpty => 'Повідомлення коміту порожнє';

  @override
  String get wtpNothingStaged => 'Нічого не проіндексовано для коміту';

  @override
  String get wtpCommitted => 'Закомічено';

  @override
  String get wtpCommitFailed => 'Не вдалося зробити коміт';

  @override
  String get wtpSummary => 'Заголовок';

  @override
  String get wtpDescription => 'Опис';

  @override
  String get wtpCoauthorsHint => 'Співавтори: Ім’я <email>, Ім’я2 <email2>';

  @override
  String get wtpAmend => 'Виправити';

  @override
  String get wtpSign => 'Підписати';

  @override
  String get wtpTrailers => 'Трейлери';

  @override
  String get wtpSignoff => 'Засвідчити';

  @override
  String get wtpSignoffTip =>
      'Додати трейлер Signed-off-by від імені того, хто робить коміт';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'Параметри повідомлення';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'Ліміт заголовка: $limit';
  }

  @override
  String get wtpEditTemplate => 'Шаблон повідомлення…';

  @override
  String wtpWrapDescription(int width) {
    return 'Перенести опис до $width колонок';
  }

  @override
  String get wtpRecentMessages => 'Нещодавні повідомлення';

  @override
  String get wtpNoRecent => 'Нещодавніх повідомлень немає';

  @override
  String get wtpScopeHint => 'область';

  @override
  String get wtpTypeNone => 'без типу';

  @override
  String get wtpBreaking => 'Несумісне';

  @override
  String get wtpBreakingTip => 'Позначає заголовок знаком ! як несумісну зміну';

  @override
  String get wtpTemplateUntouched => 'Спершу відредагуйте шаблон';

  @override
  String get wtpTemplateUntouchedBody =>
      'Повідомлення досі точно збігається з шаблоном.';

  @override
  String get wtpTemplateTitle => 'Шаблон повідомлення';

  @override
  String wtpTemplateBody(String char) {
    return 'Початок кожного нового повідомлення коміту в цьому репозиторії. Рядки, що починаються з $char, — підказки, у коміт вони не потрапляють. Залиште порожнім, щоб використовувати commit.template з git або .gitmessage у корені репозиторію.';
  }

  @override
  String get wtpTemplateClear => 'Очистити';

  @override
  String get wtpCommit => 'Коміт';

  @override
  String get wtpDiscardAllTitle => 'Відкинути всі зміни?';

  @override
  String get wtpDiscardAllBody =>
      'Це поверне кожен відстежуваний файл до стану останнього коміту, відкинувши проіндексовані та непроіндексовані зміни. Дію можна скасувати.';

  @override
  String wtpDiscardFileTitle(String path) {
    return 'Відкинути зміни у $path?';
  }

  @override
  String get wtpDiscardFileBody =>
      'Це поверне файл до стану останнього коміту, відкинувши проіндексовані та непроіндексовані зміни. Дію можна скасувати.';

  @override
  String get wtsWorktrees => 'Робочі дерева';

  @override
  String get wtsNoWorktrees => 'Немає робочих дерев';

  @override
  String get wtsPruneMenu => 'Очистити застарілі робочі дерева…';

  @override
  String wtsLockTitle(String name) {
    return 'Заблокувати $name';
  }

  @override
  String get wtsReasonOptional => 'Причина (необов’язково)';

  @override
  String get wtsLock => 'Заблокувати';

  @override
  String get wtsLocked => 'Заблоковано';

  @override
  String get wtsPrunable => 'Можна очистити';

  @override
  String get wtsOpenInTab => 'Відкрити у вкладці';

  @override
  String get wtsRevealInFinder => 'Показати у Finder';

  @override
  String get wtsMoveMenu => 'Перемістити…';

  @override
  String get wtsUnlock => 'Розблокувати';

  @override
  String get wtsLockMenu => 'Заблокувати…';

  @override
  String get wtsRemoveMenu => 'Вилучити…';

  @override
  String get cdCommit => 'КОМІТ';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'Автор';

  @override
  String get cdDate => 'Дата';

  @override
  String get cdTagger => 'Автор';

  @override
  String get cdTagUnreadable => 'Не вдалося прочитати тег';

  @override
  String get cdParent => 'Батьківський';

  @override
  String get cdCoauthored => 'Співавторство';

  @override
  String get cdChangedFiles => 'ЗМІНЕНІ ФАЙЛИ';

  @override
  String get cdCouldNotRead => 'Не вдалося прочитати зміни';

  @override
  String get cdNoChanges => 'Немає змін';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'ПОРІВНЯННЯ';

  @override
  String get cmpSwap => 'Поміняти сторони';

  @override
  String get cmpNoDifferences => 'Немає відмінностей';

  @override
  String get cmpCouldNotRead => 'Не вдалося прочитати порівняння';

  @override
  String get asdTitle => 'Додати підмодуль';

  @override
  String get asdRepoUrl => 'URL репозиторію';

  @override
  String get asdPath => 'Шлях';

  @override
  String get asdPathHint => 'тека в цьому репозиторії';

  @override
  String get asdBranchOptional => 'Гілка (необов’язково)';

  @override
  String get asdBranchHint => 'відстежувати гілку';

  @override
  String get rdName => 'Назва';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return 'Скинути $branch до $target?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'Це перемістить локальну $branch до $target, відкинувши коміти, яких немає на віддаленому. Незакомічені зміни буде сховано (з можливістю повернення).';
  }

  @override
  String get bsResetAndSwitch => 'Скинути й переключитися';

  @override
  String get wvChanges => 'Зміни';

  @override
  String get wvChangesSub => 'Робоче дерево · індексація · коміт';

  @override
  String get rdlgCloneTitle => 'Клонувати репозиторій';

  @override
  String get rdlgCreateTitle => 'Створити репозиторій';

  @override
  String get rdlgFolderName => 'Назва теки';

  @override
  String get rdlgFolderHint => 'походить з URL';

  @override
  String get rdlgDestFolder => 'Тека призначення';

  @override
  String get rdlgCloning => 'Клонування…';

  @override
  String get rdlgClone => 'Клонувати';

  @override
  String get rdlgRepoName => 'Назва репозиторію';

  @override
  String get rdlgParentFolder => 'Батьківська тека';

  @override
  String get rdlgDefaultBranch => 'Типова гілка';

  @override
  String get rdlgInitReadme => 'Створити з README.md';

  @override
  String get rdlgAddGitignore => 'Додати порожній .gitignore';

  @override
  String get rdlgCreating => 'Створення…';

  @override
  String get rdlgChooseFolder => 'Виберіть теку…';

  @override
  String get rdlgBrowse => 'Огляд';

  @override
  String get welTitle => 'Ласкаво просимо до Mergelio';

  @override
  String get welSubtitle => 'Безкоштовний візуальний клієнт Git. Почніть:';

  @override
  String get welCloneSub => 'З URL (HTTPS/SSH) у теку';

  @override
  String get welCreateSub => 'Новий локальний репозиторій з README/.gitignore';

  @override
  String get welOpenTitle => 'Відкрити репозиторій';

  @override
  String get welOpenSub => 'Виберіть наявну теку з .git';

  @override
  String get welUnpin => 'Відкріпити';

  @override
  String get welPin => 'Закріпити';

  @override
  String get welRemoveRecent => 'Прибрати з нещодавніх';

  @override
  String get welNotARepo => 'Це не репозиторій git';

  @override
  String get welGitUnavailable => 'Git не може запуститися';

  @override
  String get gvSearchCommits => 'Пошук комітів…';

  @override
  String get gvAuthorFilter => 'Автор…';

  @override
  String get gvPrevMatch => 'Попередній (⇧N)';

  @override
  String get gvNextMatch => 'Наступний (N)';

  @override
  String get gvCloseSearch => 'Закрити (Esc)';

  @override
  String get gvColumns => 'Стовпці';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Незакомічені зміни · $count файла',
      many: 'Незакомічені зміни · $count файлів',
      few: 'Незакомічені зміни · $count файли',
      one: 'Незакомічені зміни · $count файл',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => 'Неможливо перебазувати на цей коміт';

  @override
  String gvCannotRebaseBody(String sha) {
    return 'Коміти вище $sha містять злиття, яке перебазування розгорнуло б у лінійну історію.';
  }

  @override
  String get gvNothingToRebaseTitle => 'Нема чого перебазовувати';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha вже є частиною цієї гілки, і план нічого не змінює.';
  }

  @override
  String gvResetTitle(String sha) {
    return 'Скинути до $sha?';
  }

  @override
  String get gvResetBody =>
      'Переміщує поточну гілку на цей коміт і відкидає всі незакомічені зміни. Їх буде втрачено безповоротно.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return 'Скинути до $sha?';
  }

  @override
  String get gvResetMixedBody =>
      'Переміщує поточну гілку на цей коміт і залишає зміни незакоміченими в робочій копії. Дію можна скасувати.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'Гілка';

  @override
  String get cpTypeCommand => 'Введіть команду…';

  @override
  String get termClose => 'Закрити термінал (⌘`)';

  @override
  String get fiHistory => 'Історія';

  @override
  String get fiCouldNotLoad => 'Не вдалося завантажити історію';

  @override
  String get fiCouldNotBlame => 'Не вдалося визначити авторство цього файлу';

  @override
  String get forgePullRequests => 'Пулреквести';

  @override
  String get forgeNoPullRequests => 'Немає відкритих пулреквестів';

  @override
  String get forgeMergeRequests => 'Запити на злиття';

  @override
  String get forgeNoMergeRequests => 'Немає відкритих запитів на злиття';

  @override
  String get forgeIssues => 'Тікети';

  @override
  String get forgeNoIssues => 'Немає відкритих тікетів';

  @override
  String get forgeRefresh => 'Оновити';

  @override
  String get forgeCouldNotOpenPr => 'Не вдалося відкрити пулреквест у браузері';

  @override
  String get forgeCouldNotOpenMr =>
      'Не вдалося відкрити запит на злиття у браузері';

  @override
  String get forgeCouldNotOpenIssue => 'Не вдалося відкрити тікет у браузері';

  @override
  String get forgeOpenInBrowser => 'Відкрити у браузері';

  @override
  String forgeCheckoutLocally(String branch) {
    return 'Переключитися локально на $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return 'Оновити $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return 'Замінити $branch?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'У $branch є $count коміту, яких запит більше не має: його примусово відправили чи перебазували, або коміти зроблено тут. Заміна переносить $branch на голову запиту. Скасування поверне як було.',
      many:
          'У $branch є $count комітів, яких запит більше не має: його примусово відправили чи перебазували, або коміти зроблено тут. Заміна переносить $branch на голову запиту. Скасування поверне як було.',
      few:
          'У $branch є $count коміти, яких запит більше не має: його примусово відправили чи перебазували, або коміти зроблено тут. Заміна переносить $branch на голову запиту. Скасування поверне як було.',
      one:
          'У $branch є $count коміт, якого запит більше не має: його примусово відправили чи перебазували, або коміт зроблено тут. Заміна переносить $branch на голову запиту. Скасування поверне як було.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'Замінити';

  @override
  String get forgeCreatePr => 'Створити пулреквест…';

  @override
  String get forgeCreateMr => 'Створити запит на злиття…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'Не вдалося відкрити сторінку нового пулреквесту у браузері';

  @override
  String get forgeCouldNotOpenNewMr =>
      'Не вдалося відкрити сторінку нового запиту на злиття у браузері';

  @override
  String forgePushBeforePr(String branch) {
    return 'Спершу відправте $branch в origin, потім створіть пулреквест.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'Спершу відправте $branch в origin, потім створіть запит на злиття.';
  }

  @override
  String get forgeConnectHint =>
      'Без токена: без автооновлення, 60 запитів на годину. Підключіть у Налаштуваннях → Облікові дані.';

  @override
  String get forgeConnectHintGitlab =>
      'Без токена: без автооновлення і зі спільним нижчим лімітом запитів. Підключіть у Налаштуваннях → Облікові дані.';

  @override
  String get forgeConnectHintSelfHosted =>
      'Без токена: без автооновлення і лише те, що цей сервер дозволяє анонімним запитам. Підключіть у Налаштуваннях → Облікові дані.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge відхилив збережений токен. Підключіться знову в Налаштуваннях.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return 'Ліміт запитів $forge вичерпано. Він оновиться о $time.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return 'Ліміт запитів $forge вичерпано. Спробуйте трохи пізніше.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'Цей репозиторій недоступний для поточного токена $forge.';
  }

  @override
  String forgeErrOffline(String forge) {
    return 'Не вдалося зʼєднатися з $forge.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge відповів помилкою ($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge надіслав відповідь, яку ця версія не змогла прочитати.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return 'Обліковий запис $forge';
  }

  @override
  String get forgeAccountConnected => 'Підключено';

  @override
  String get forgeAccountNotConnected => 'Не підключено';

  @override
  String get forgeTokenLabel => 'Персональний токен доступу';

  @override
  String get forgeConnect => 'Підключити';

  @override
  String get forgeDisconnect => 'Відключити';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge відхилив цей токен.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return 'Підключено до $forge.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge прийняв токен, але жодне сховище в цій системі його не зберегло. Налаштуйте credential helper для git і спробуйте ще раз.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return 'Токен $forge видалено.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return 'Не вдалося видалити токен $forge. Він може залишатися у сховищі облікових даних git.';
  }

  @override
  String get forgeRateBenefit =>
      'Без токена GitHub дозволяє 60 запитів на годину; з токеном — 5000. Відкриття репозиторію коштує близько 23: по одному запиту на кожен список, два на перевірки кожного пулреквеста і один на сам репозиторій.';

  @override
  String get forgeRateBenefitGitlab =>
      'Без токена запити до GitLab використовують спільний нижчий ліміт з усіма іншими анонімними користувачами. Підключення піднімає ліміт до ліміту вашого облікового запису.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return 'Залишилось $remaining з $limit запитів цієї години.';
  }

  @override
  String get forgeRefreshInterval =>
      'Інтервал оновлення пулреквестів і запитів на злиття';

  @override
  String get forgeAccountsHeading => 'Облікові записи форджів';

  @override
  String get forgeAddAccount => 'Додати обліковий запис…';

  @override
  String get forgeNoAccounts =>
      'Облікових записів ще немає. Токен підвищує ліміт запитів форджа й вмикає автооновлення. Власний сервер GitHub Enterprise або GitLab треба додати тут, щоб його репозиторії розпізнавалися.';

  @override
  String get forgeAddAccountTitle => 'Додати обліковий запис форджа';

  @override
  String forgeTokenForTitle(String server) {
    return 'Токен для $server';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'Власний GitLab';

  @override
  String get forgeServerUrlLabel => 'URL сервера';

  @override
  String get forgeUrlInvalid =>
      'Введіть адресу сервера, наприклад https://git.example.com.';

  @override
  String get forgeUrlNotHttps =>
      'Підтримується лише https: через http токен передавався б незашифрованим.';

  @override
  String get forgeUrlHasPath =>
      'Сервер у підкаталозі поки не підтримується. Введіть лише хост і, якщо є, порт.';

  @override
  String get forgeUrlIsCloud => 'Це публічний сервіс. Виберіть його вище.';

  @override
  String get forgeConnectAccount => 'Підключити…';

  @override
  String get forgeReplaceToken => 'Замінити токен…';

  @override
  String get forgeRemoveServer => 'Видалити';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return 'Не вдалося видалити токен, збережений для $server, тож нічого не змінено. Спробуйте ще раз або спершу видаліть $server.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return 'Усе одно видалити $server?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio не зміг видалити свій токен для $server з менеджера облікових даних git. Якщо видалити сервер зараз, токен може там лишитися, і його доведеться видалити засобами самого менеджера.';
  }

  @override
  String get forgeRemoveAnyway => 'Усе одно видалити';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server видалено. Його токен може лишатися в менеджері облікових даних.';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server видалено.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · рядок $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · рядки $range';
  }

  @override
  String get lhLineHistory => 'Історія рядків';

  @override
  String get lhCouldNotLoad => 'Не вдалося завантажити історію рядків';

  @override
  String get lhNoChanges => 'Жоден коміт не змінював ці рядки';

  @override
  String get ftvFlatList => 'Показати плоским списком';

  @override
  String get ftvGroupByFolder => 'Групувати за текою';

  @override
  String get confirmAction => 'Підтвердити';

  @override
  String get pfScCommandPalette => 'Палітра команд';

  @override
  String get pfScSearchCommits => 'Пошук комітів';

  @override
  String get pfScNextPrevMatch => 'Наступний / попередній збіг';

  @override
  String get pfScPrevNextConflict => 'Попередній / наступний конфлікт (злиття)';

  @override
  String get pfScCommit => 'Коміт (у редакторі)';

  @override
  String get pfScCreateBranch => 'Створити гілку';

  @override
  String get pfScRefresh => 'Оновити репозиторій';

  @override
  String get pfScCollapsePanel => 'Згорнути ліву панель';

  @override
  String get pfScToggleTerminal => 'Показати/сховати термінал';

  @override
  String get pfScZoom => 'Збільшити / зменшити';

  @override
  String get pfScResetZoom => 'Скинути масштаб';

  @override
  String get pfScUndo => 'Скасувати останню дію';

  @override
  String get pfScRedo => 'Повторити';

  @override
  String get pfScPreferences => 'Налаштування';

  @override
  String get pfScCloseDialog => 'Закрити діалог / скасувати';

  @override
  String get pfGenerateSshKey => 'Згенерувати ключ SSH';

  @override
  String pfAddPassphraseHint(String name) {
    return 'Виконайте ssh-keygen -p -f ~/.ssh/$name, щоб додати її.';
  }

  @override
  String get pfGenerateFailed => 'Не вдалося згенерувати';

  @override
  String get pfAuthentication => 'Автентифікація';

  @override
  String get pfAuthBody =>
      'Віддалені HTTPS використовують системний помічник облікових даних git; віддалені SSH — ваш агент SSH і ключі. Mergelio ніколи не зберігає й не читає ваші паролі чи приватні ключі — тут перелічено лише публічні.';

  @override
  String get pfSshKeys => 'КЛЮЧІ SSH';

  @override
  String get pfGenerateKeyMenu => 'Згенерувати ключ…';

  @override
  String get pfNoSshKeys => 'У ~/.ssh не знайдено ключів SSH';

  @override
  String get pfCopyPublicKey => 'Копіювати публічний ключ';

  @override
  String get pfPublicKeyCopied => 'Публічний ключ скопійовано';

  @override
  String get pfThemeJsonCopied => 'JSON теми скопійовано';

  @override
  String get pfImportTheme => 'Імпортувати тему';

  @override
  String get pfPasteThemeJson => 'Вставте JSON теми';

  @override
  String get pfInvalidThemeJson => 'Некоректний JSON теми';

  @override
  String pfThemeApplied(String name) {
    return 'Застосовано «$name»';
  }

  @override
  String get pfSaveTheme => 'Зберегти тему';

  @override
  String get pfThemeName => 'Назва теми';

  @override
  String pfThemeSaved(String name) {
    return 'Збережено «$name»';
  }

  @override
  String get pfCustomColour => 'Власний колір';

  @override
  String get pfHexHint => 'Hex (напр. #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'Не вдалося відкрити теку журналів: $error';
  }

  @override
  String get lgDiagnosticLogs => 'Діагностичні журнали';

  @override
  String get lgNotActive => 'Запис журналу у файл вимкнено';

  @override
  String get lgReveal => 'Показати';

  @override
  String get pdEmpty =>
      'Профілів ще немає. Додайте один, щоб задати особу для комітів.';

  @override
  String get pdUse => 'Використати';

  @override
  String pdDeleteTitle(String label) {
    return 'Видалити профіль $label?';
  }

  @override
  String get pdDeleteBody =>
      'Профіль буде вилучено. Ключі, на які він посилається у сховищі, залишаться недоторканими.';

  @override
  String get pdAddProfile => 'Додати профіль';

  @override
  String get pfmNew => 'Новий профіль';

  @override
  String get pfmEdit => 'Редагувати профіль';

  @override
  String get pfmProfileName => 'Назва профілю';

  @override
  String get pfmProfileNameHint => 'Робота, Особисте, …';

  @override
  String get pfmDeveloperName => 'Ім’я розробника';

  @override
  String get pfmDeveloperNameHint => 'Ваше ім’я в комітах';

  @override
  String get pfmEmail => 'Email';

  @override
  String get fpTitle => 'Створіть свій перший профіль';

  @override
  String get fpBody =>
      'Кожна група й репозиторій належать до профілю. Перемикання профілів згодом показуватиме лише роботу цього профілю.';

  @override
  String get fpCreateProfile => 'Створити профіль';

  @override
  String get mtCurrent => 'Поточна';

  @override
  String mtCurrentNamed(String into) {
    return 'Поточна — $into';
  }

  @override
  String get mtIncoming => 'Вхідна';

  @override
  String mtIncomingNamed(String branch) {
    return 'Вхідна — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ потребує перевірки';

  @override
  String get mtResolved => '✓ вирішено';

  @override
  String get mtBothAccepted => 'Прийнято обидві ⚠ потребує перевірки';

  @override
  String get mtAcceptBoth => 'Прийняти обидві';

  @override
  String get mtResult => 'РЕЗУЛЬТАТ';

  @override
  String get mtUseEdit => 'Використати редагування';

  @override
  String get mtAccept => 'Прийняти';

  @override
  String get mtKeepMine => 'Залишити мою';

  @override
  String get mtKeepTheirs => 'Залишити вхідну';

  @override
  String get mtDeleteFile => 'Видалити файл';

  @override
  String get mtBinaryConflict =>
      'Двійковий файл — git не може злити його вміст. Залишіть одну версію.';

  @override
  String get mtSubmoduleConflict =>
      'Підмодуль — гілки вказують на різні коміти. Залишіть один.';

  @override
  String get mtDeletedByUs => 'Видалено в цій гілці, змінено у вхідній.';

  @override
  String get mtDeletedByThem => 'Змінено в цій гілці, видалено у вхідній.';

  @override
  String get mtAddedByUs => 'Додано лише в цій гілці.';

  @override
  String get mtAddedByThem => 'Додано лише вхідною гілкою.';

  @override
  String get mtBothDeleted => 'Видалено в обох гілках.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count конфлікту',
      many: '$count конфліктів',
      few: '$count конфлікти',
      one: '$count конфлікт',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'Конфлікт $current з $total';
  }

  @override
  String get mtPrevConflict => 'Попередній конфлікт (⌥↑)';

  @override
  String get mtNextConflict => 'Наступний конфлікт (⌥↓)';

  @override
  String get rbPick => 'залишити цей коміт як є';

  @override
  String get rbReword => 'залишити цей коміт, змінити його повідомлення';

  @override
  String get rbSquash =>
      'об’єднати з комітом вище, зберегти обидва повідомлення';

  @override
  String get rbFixup => 'об’єднати з комітом вище, відкинути його повідомлення';

  @override
  String get rbDrop => 'повністю вилучити цей коміт';

  @override
  String get rbExec =>
      'виконати команду оболонки тут; якщо вона завершиться з помилкою, перебазування призупиниться';

  @override
  String get rbBreak =>
      'зупинитися тут, щоб роззирнутися чи виправити коміт, потім продовжити';

  @override
  String get rbEdit =>
      'зупинитися на цьому коміті, щоб розділити його на кілька';

  @override
  String get rbPresetAsIs => 'Перемістити коміти як є';

  @override
  String get rbPresetSquashAll => 'Об’єднати в один коміт';

  @override
  String get rbPresetSquashKeepFirst =>
      'Об’єднати, зберегти перше повідомлення';

  @override
  String rbSummaryAsIs(int count) {
    return 'Відтворити всі $count комітів на новій основі. Історія збереже свою форму.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'Об’єднати всі $count в один коміт; усі повідомлення буде збережено, одне за одним.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'Об’єднати всі $count в один коміт; збережено буде лише перше повідомлення.';
  }

  @override
  String get rbTitle => 'Інтерактивне перебазування';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коміта',
      many: '$count комітів',
      few: '$count коміти',
      one: '$count коміт',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коміта на $onto',
      many: '$count комітів на $onto',
      few: '$count коміти на $onto',
      one: '$count коміт на $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'Почати перебазування';

  @override
  String get rbNeedsTwo => 'Потрібно щонайменше 2 коміти.';

  @override
  String get rbCustomize => 'Налаштувати кожен коміт';

  @override
  String get rbCustomizeHint =>
      'Виберіть дію для кожного коміту або перетягніть, щоб змінити порядок.';

  @override
  String get rbAutosquash => 'Вбудувати fixup-коміти в їхні цілі';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Знайдено $count коміту fixup!/squash! — кожен переміститься під коміт, який називає.',
      many:
          'Знайдено $count комітів fixup!/squash! — кожен переміститься під коміт, який називає.',
      few:
          'Знайдено $count коміти fixup!/squash! — кожен переміститься під коміт, який називає.',
      one:
          'Знайдено $count коміт fixup!/squash! — він переміститься під коміт, який називає.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ у $target';
  }

  @override
  String get rbUpdateRefs => 'Перемістити й гілки зверху';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches вказують на ці коміти й підуть за ними.';
  }

  @override
  String get rbAddExec => 'Додати крок exec';

  @override
  String get rbAddBreak => 'Додати зупинку';

  @override
  String get rbExecFieldHint => 'Команда оболонки, напр. flutter test';

  @override
  String get rbRemoveStep => 'Вилучити крок';

  @override
  String get rbExecConfirmTitle => 'Виконати ці команди?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ці команди ($count) виконаються в репозиторії між комітами точно так, як написано. Якщо одна завершиться з помилкою, перебазування там призупиниться.',
      one: 'Ця команда виконається в репозиторії між комітами точно так, як написано. Якщо вона завершиться з помилкою, перебазування там призупиниться.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'Запустити перебазування';

  @override
  String get dlgEditCommitMessage => 'Редагувати повідомлення коміту';

  @override
  String dlgUnsavedOne(String path) {
    return '$path має зміни, яких немає на диску.';
  }

  @override
  String get dlgUnsavedMany => 'Ці файли мають зміни, яких немає на диску:';

  @override
  String fteConflictBody(String name) {
    return 'Щось інше записало $name, поки файл був відкритий тут. Збереження замінить ті зміни цим текстом.';
  }

  @override
  String get fteCouldNotOpen => 'Не вдалося відкрити цей файл';

  @override
  String get fteNoResults => 'Немає результатів';

  @override
  String get fteFind => 'Знайти';

  @override
  String get fteReplaceWith => 'Замінити на';

  @override
  String get fteMatchCase => 'Враховувати регістр';

  @override
  String get ftePreviousMatch => 'Попередній збіг';

  @override
  String get fteNextMatch => 'Наступний збіг';

  @override
  String get fteReplaceThis => 'Замінити цей збіг';

  @override
  String get fteReplaceAll => 'Замінити все';

  @override
  String get diffEditingWorkingTree =>
      'Редагування робочого дерева — збережені зміни залишаються непроіндексованими';

  @override
  String get diffStageSelectedLines => 'Проіндексувати вибрані рядки';

  @override
  String get diffUnstageSelectedLines => 'Зняти індексацію з вибраних рядків';

  @override
  String get diffDiscardSelectedLines => 'Відкинути вибрані рядки';

  @override
  String diffUnsavedBody(String path) {
    return 'Введений у $path текст не було записано в робоче дерево.';
  }

  @override
  String get diffUncommittedWorkingTree => 'Незакомічені зміни · робоче дерево';

  @override
  String get diffStageFile => 'Проіндексувати файл';

  @override
  String get diffUnstageFile => 'Зняти індексацію з файлу';

  @override
  String get diffShowWholeFile => 'Показати весь файл';

  @override
  String get diffOptions => 'Параметри порівняння';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рядка',
      many: '$count рядків',
      few: '$count рядки',
      one: '$count рядок',
    );
    return 'Контекст: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'Показувати пробіли';

  @override
  String get diffWhitespaceIgnoreChange => 'Ігнорувати зміни пробілів';

  @override
  String get diffWhitespaceIgnoreAll => 'Ігнорувати всі пробіли';

  @override
  String get diffWhitespaceNotice =>
      'Пробіли приховано, тому фрагменти й рядки тут не можна індексувати чи відкидати. Покажіть пробіли, щоб скористатися цим.';

  @override
  String get diffWhitespaceOnly => 'Змінено лише пробіли';

  @override
  String get diffMoreActions => 'Інші дії';

  @override
  String get diffViewInline => 'Суцільно';

  @override
  String get diffViewSplit => 'Поруч';

  @override
  String get diffCouldNotLoad => 'Не вдалося завантажити зміни';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Зберігається через Git LFS';

  @override
  String get lfsCardModified => 'Об\'єкт LFS';

  @override
  String get lfsCardAdded => 'Додано об\'єкт LFS';

  @override
  String get lfsCardDeleted => 'Видалено об\'єкт LFS';

  @override
  String get lfsCardMovedIn => 'Перенесено в LFS';

  @override
  String get lfsCardMovedOut => 'Винесено з LFS';

  @override
  String get lfsDownloaded => 'Завантажено';

  @override
  String get lfsNotDownloaded => 'Не завантажено';

  @override
  String get lfsToolMissing =>
      'git-lfs не встановлено — файли показано як вказівники';

  @override
  String get lfsMismatch =>
      'Відстежується LFS, але збережено як звичайний blob';

  @override
  String get lfsShowTextDiff => 'Показати текстові зміни';

  @override
  String get lfsBannerText =>
      'Цей репозиторій зберігає файли через Git LFS, але git-lfs не встановлено. Доки ви його не встановите, файли показано як вказівники.';

  @override
  String get lfsBannerDismiss => 'Закрити';

  @override
  String get lfsInstallHomebrew =>
      'Встановіть командою `brew install git-lfs`, потім виконайте `git lfs install`.';

  @override
  String get lfsInstallGitForWindows =>
      'Він входить до Git for Windows — перевстановіть його з позначкою Git LFS, потім виконайте `git lfs install`.';

  @override
  String get lfsInstallPackageManager =>
      'Встановіть git-lfs через менеджер пакетів, потім виконайте `git lfs install`.';

  @override
  String get lfsOpPull => 'Завантажити файли LFS';

  @override
  String get lfsOpFetchAll => 'Отримати всі об\'єкти LFS';

  @override
  String get lfsOpPrune => 'Очистити об\'єкти LFS…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлів LFS не завантажено',
      few: '$count файли LFS не завантажено',
      one: '$count файл LFS не завантажено',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'Завантажити';

  @override
  String get lfsNoRemote =>
      'Немає віддаленого репозиторію, з якого завантажити';

  @override
  String get lfsDownloadUnsafePath =>
      'Цей файл не можна завантажити окремо через його назву — скористайтеся «Завантажити файли LFS».';

  @override
  String get lfsPruneNothing => 'Нічого очищати';

  @override
  String get lfsPruneUnreadable => 'Не вдалося переглянути очищення';

  @override
  String get lfsPruneTitle => 'Очистити об\'єкти LFS';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count завантажених об\'єктів LFS?',
      few: 'Видалити $count завантажені об\'єкти LFS?',
      one: 'Видалити $count завантажений об\'єкт LFS?',
    );
    return '$_temp0 Вони не потрібні недавнім комітам і їх можна завантажити знову.';
  }

  @override
  String get lfsPruneConfirm => 'Очистити';

  @override
  String lfsTrackExtension(String pattern) {
    return 'Відстежувати $pattern через LFS';
  }

  @override
  String get lfsTrackFile => 'Відстежувати цей файл через LFS';

  @override
  String get lfsUntrack => 'Припинити відстеження LFS…';

  @override
  String get lfsUntrackTitle => 'Припинити відстеження LFS';

  @override
  String get lfsUntrackBody =>
      'Виберіть шаблон, який прибрати з .gitattributes. Файли, вже збережені в LFS, там і лишаться.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count закомічених файлів відповідають шаблону, але не в LFS',
      few: '$count закомічені файли відповідають шаблону, але не в LFS',
      one: '$count закомічений файл відповідає шаблону, але не в LFS',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'Перетворити…';

  @override
  String get lfsConvertTitle => 'Перетворити файли на LFS';

  @override
  String get lfsConvertBody =>
      'Ці файли буде проіндексовано як вказівники LFS разом зі зміною .gitattributes, яка це визначає, і з усіма вашими змінами в них. Нічого не комітиться.';

  @override
  String lfsConvertMore(int count) {
    return 'і ще $count';
  }

  @override
  String get lfsConvertConfirm => 'Проіндексувати як LFS';

  @override
  String get lfsPushHookTitle => 'Хуки LFS не встановлено';

  @override
  String get lfsPushHookBody =>
      'Цей репозиторій зберігає файли через Git LFS, але push звідси надішле лише вказівники — хуки LFS не встановлено.';

  @override
  String get lfsPushInstallAndPush => 'Встановити хуки LFS і надіслати';

  @override
  String get lfsPushHookNotRunnable =>
      'Хук pre-push існує, але git не запустить його, бо файл не виконуваний. Нічого не надіслано.';

  @override
  String get lfsLockChipYou => 'Ви';

  @override
  String lfsLockTooltip(String owner, String age) {
    return 'Заблоковано: $owner · $age';
  }

  @override
  String get lfsLockFile => 'Заблокувати файл';

  @override
  String get lfsUnlockFile => 'Розблокувати файл';

  @override
  String get lfsForceUnlock => 'Примусово розблокувати…';

  @override
  String get lfsForceUnlockTitle => 'Зняти чуже блокування';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return 'Файл заблоковано користувачем $owner ($age). Зняття блокування не завадить надіслати їхні зміни, і їхня робота може бути втрачена.';
  }

  @override
  String get lfsForceUnlockConfirm => 'Зняти блокування';

  @override
  String get lfsLocksSection => 'Блокування';

  @override
  String get lfsLocksYours => 'Ваші';

  @override
  String get lfsLocksOthers => 'Інші';

  @override
  String get lfsLocksRefresh => 'Оновити';

  @override
  String get lfsLocksStale =>
      'Не вдалося оновити блокування — показано останній відомий список';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'і ще $count',
      many: 'і ще $count',
      few: 'і ще $count',
      one: 'і ще $count',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'і ще $count+',
      many: 'і ще $count+',
      few: 'і ще $count+',
      one: 'і ще $count+',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return 'Заблоковано: $owner';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return 'Файл заблоковано користувачем $owner. Зняття блокування не завадить надіслати їхні зміни, і їхня робота може бути втрачена.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'Останнє оновлення: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'Сервер цього репозиторію не підтримує блокування файлів.';

  @override
  String get lfsPushLockedTitle => 'Файли, заблоковані іншими';

  @override
  String get lfsPushLockedBody =>
      'Ці файли заблокували інші. Надсилання змін до них може перезаписати чужу роботу.';

  @override
  String get lfsPushAnyway => 'Однаково надіслати';

  @override
  String get lfsPushToolTitle => 'git-lfs не встановлено';

  @override
  String get lfsPushToolBody =>
      'Цей репозиторій зберігає файли через Git LFS. Push без git-lfs надсилає вказівники без вмісту.';

  @override
  String get diffCouldNotStage => 'Не вдалося проіндексувати';

  @override
  String get diffCouldNotUnstage => 'Не вдалося зняти індексацію';

  @override
  String get diffCouldNotDiscard => 'Не вдалося відкинути';

  @override
  String get diffStageHunk => 'Проіндексувати блок';

  @override
  String get diffUnstageHunk => 'Зняти індексацію з блоку';

  @override
  String get diffDiscardHunk => 'Відкинути блок';

  @override
  String get diffUnstagedLabel => 'Непроіндексовані';

  @override
  String get diffStagedLabel => 'Проіндексовані';

  @override
  String get fepOpenAFile => 'Відкрийте файл, щоб редагувати його';

  @override
  String get fepDeletedOnDisk => 'Видалено з диска — збереження вимкнено';

  @override
  String get pnpNewFileMenu => 'Новий файл…';

  @override
  String get pnpNewFolderMenu => 'Нова тека…';

  @override
  String get pnpRenameMenu => 'Перейменувати…';

  @override
  String get pnpDeleteMenu => 'Видалити…';

  @override
  String get pnpStage => 'Проіндексувати';

  @override
  String get pnpUnstage => 'Зняти індексацію';

  @override
  String get pnpDiscardMenu => 'Відкинути зміни…';

  @override
  String get pnpShowHistory => 'Показати історію';

  @override
  String get pnpRevealInFinder => 'Показати у Finder';

  @override
  String get pnpShowInExplorer => 'Показати в Провіднику';

  @override
  String get pnpOpenContainingFolder => 'Відкрити теку з файлом';

  @override
  String get pnpNewFile => 'Новий файл';

  @override
  String get pnpNewFolder => 'Нова тека';

  @override
  String get pnpDeleteFolderBody =>
      'Теку й увесь її вміст буде вилучено з диска, а не лише з git.';

  @override
  String get pnpDeleteFileBody =>
      'Файл буде вилучено з диска, а не лише з git.';

  @override
  String get pnpDiscardUntrackedBody =>
      'Файл не відстежується, тож відкидання видалить його.';

  @override
  String get pnpDiscardTrackedBody =>
      'Файл повернеться до стану останнього коміту.';

  @override
  String get pnpCouldNotOpenFileManager =>
      'Не вдалося відкрити файловий менеджер';

  @override
  String get pnpOperationFailed => 'Операція не вдалася';

  @override
  String pnpMore(int count) {
    return '…ще $count';
  }

  @override
  String get pnpProject => 'Проєкт';

  @override
  String get pnpShowIgnored => 'Показати ігноровані файли';

  @override
  String get pnpHideIgnored => 'Сховати ігноровані файли';

  @override
  String get prefsTabUpdates => 'Оновлення';

  @override
  String updateBannerAvailable(String version) {
    return 'Доступна Mergelio $version';
  }

  @override
  String get updateBannerDownloading => 'Завантаження оновлення…';

  @override
  String get updateBannerReady => 'Оновлення готове до встановлення';

  @override
  String get updateActionDownload => 'Завантажити';

  @override
  String get updateActionInstall => 'Встановити й перезапустити';

  @override
  String get updateActionNotes => 'Опис змін';

  @override
  String get updateActionSkip => 'Пропустити цю версію';

  @override
  String get updateActionLater => 'Пізніше';

  @override
  String get updateBlockedBusy => 'Чекаємо, поки завершиться поточна операція';

  @override
  String get updateManualNone => 'У вас найновіша версія';

  @override
  String get updateManualFailed => 'Не вдалося перевірити оновлення';

  @override
  String get updateLinuxHint => 'Встановіть через менеджер пакетів';

  @override
  String get updateConsentTitle => 'Перевіряти оновлення?';

  @override
  String get updateConsentBody =>
      'Mergelio може раз на добу питати GitHub про новий реліз. Без акаунта, без ідентифікаторів, нічого про ваші репозиторії не надсилається.';

  @override
  String get updateConsentYes => 'Перевіряти';

  @override
  String get updateConsentNo => 'Не перевіряти';

  @override
  String updatePrefsCurrent(String version) {
    return 'Поточна версія: $version';
  }

  @override
  String get updatePrefsAuto => 'Перевіряти оновлення автоматично';

  @override
  String get updatePrefsCheckNow => 'Перевірити зараз';

  @override
  String updatePrefsLastCheck(String when) {
    return 'Остання перевірка: $when';
  }

  @override
  String get updatePrefsNever => 'ніколи';

  @override
  String get askpassTitle => 'Потрібна автентифікація';

  @override
  String get askpassFallback => 'Введіть облікові дані';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'Так';

  @override
  String get askpassNo => 'Ні';

  @override
  String get forgeAgoNow => 'зараз';

  @override
  String forgeAgoMinutes(int n) {
    return '$nхв';
  }

  @override
  String forgeAgoHours(int n) {
    return '$nгод';
  }

  @override
  String forgeAgoDays(int n) {
    return '$nд';
  }

  @override
  String get bisectAwaitingGood =>
      'Бісекція триває. Позначте коміт, який точно робочий.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'залишилося $count коміта',
      many: 'залишилося $count комітів',
      few: 'залишилося $count коміти',
      one: 'залишився $count коміт',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'приблизно $count кроку',
      many: 'приблизно $count кроків',
      few: 'приблизно $count кроки',
      one: 'приблизно $count крок',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return 'Перевіряємо $sha';
  }

  @override
  String get bisectGood => 'Робочий';

  @override
  String get bisectBad => 'Зламаний';

  @override
  String get bisectSkip => 'Пропустити';

  @override
  String get bisectReset => 'Скинути бісекцію';

  @override
  String get bisectLog => 'Журнал';

  @override
  String get bisectLogFailed => 'Не вдалося прочитати журнал бісекції.';

  @override
  String get bisectLogEmpty => 'Рішень ще не записано.';

  @override
  String get bisectFirstBadTitle => 'Перший зламаний коміт';

  @override
  String get bisectJumpToCommit => 'Перейти до коміта';

  @override
  String get bisectCopySha => 'Копіювати SHA';

  @override
  String get bisectCopyFixup => 'Копіювати fixup!';

  @override
  String get bisectRevertCommit => 'Відкотити цей коміт';

  @override
  String get bisectRevertNotLoaded =>
      'Цей коміт поза завантаженою історією. Прогорніть граф, щоб завантажити його, і відкотіть із його рядка.';

  @override
  String get bisectPillGood => 'робочий';

  @override
  String get bisectPillBad => 'зламаний';

  @override
  String get bisectPillSkip => 'пропущено';

  @override
  String get bisectMenuStart => 'Почати бісекцію звідси';

  @override
  String get bisectMenuGood => 'Позначити як робочий';

  @override
  String get bisectMenuBad => 'Позначити як зламаний';

  @override
  String get bisectMenuSkip => 'Пропустити цей коміт';

  @override
  String get bisectQuitTitle => 'Бісекція триває';

  @override
  String get bisectQuitBody =>
      'Вихід або закриття репозиторію залишить його у стані detached HEAD. Спочатку скинути бісекцію?';

  @override
  String get bisectQuitAnyway => 'Все одно продовжити';

  @override
  String get bisectNoMarks =>
      'Бісекція триває. Позначте зламаний коміт, щоб почати.';

  @override
  String get bisectUnreadable => 'Не вдалося прочитати стан бісекції';

  @override
  String get bisectRun => 'Запустити команду…';

  @override
  String get bisectRunTitle => 'Запустити команду для бісекції';

  @override
  String get bisectRunHint => 'Команда для тестування кожного коміта';

  @override
  String get bisectRunWillExecute => 'Буде виконано:';

  @override
  String get bisectRunTreeWarning =>
      'Команда, яка змінює відслідковувані файли, зламає запуск.';

  @override
  String get bisectRunStart => 'Запустити';

  @override
  String bisectRunning(String command) {
    return 'Виконання $command';
  }

  @override
  String get bisectRunExhausted =>
      'Усі коміти, що залишилися, пропущено, тому git не може звузити пошук.';

  @override
  String get bisectRunUnrunnable =>
      'Вашу команду не можна запустити. Переконайтеся, що вона існує та є виконуваною.';

  @override
  String get bisectRunTreeDirtied =>
      'Ваша команда змінила відслідковувані файли, тому git не зміг переключитися на наступний коміт.';

  @override
  String get bisectRunCancelled =>
      'Запуск скасовано. Записані рішення збережені.';

  @override
  String get mntTitle => 'Обслуговування репозиторію';

  @override
  String get mntPaletteOpen => 'Обслуговування репозиторію…';

  @override
  String get bcTitle => 'Прибирання гілок';

  @override
  String get bcOpen => 'Прибрати гілки…';

  @override
  String get mntStorage => 'Сховище';

  @override
  String mntStorageTotal(String size) {
    return 'Дані git: $size';
  }

  @override
  String get mntPacks => 'Пакети';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пакетів',
      few: '$count пакети',
      one: '$count пакет',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'Окремі об\'єкти';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count об\'єктів',
      few: '$count об\'єкти',
      one: '$count об\'єкт',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'Об\'єкти LFS';

  @override
  String get mntOther => 'Інші дані git';

  @override
  String get mntStorageNote => 'Файли робочого дерева не враховуються.';

  @override
  String mntReadFailed(String error) {
    return 'Не вдалося прочитати: $error';
  }

  @override
  String get mntBlobs => 'Найбільші файли в історії';

  @override
  String get mntBlobsIntro =>
      'Переглядає кожен об\'єкт в історії репозиторію. На великому репозиторії це може тривати кілька хвилин.';

  @override
  String get mntScan => 'Сканувати';

  @override
  String get mntRescan => 'Сканувати знову';

  @override
  String get mntScanning => 'Сканування історії…';

  @override
  String mntScannedAt(String when) {
    return 'Скановано $when';
  }

  @override
  String get mntScanStale =>
      'Застаріло: гілки або теги змінилися після сканування';

  @override
  String mntScanFailed(String error) {
    return 'Сканування не вдалося: $error';
  }

  @override
  String get mntNoBlobs => 'В історії немає файлів.';

  @override
  String get mntNoPath => '(без шляху)';

  @override
  String get mntNoCommit => 'немає в історії жодної гілки чи тегу';

  @override
  String get mntBranches => 'Гілки';

  @override
  String mntMergedInto(String trunk, int days) {
    return 'Злиті в $trunk, або без змін понад $days дн., або їхня віддалена гілка зникла.';
  }

  @override
  String get mntNoBranches => 'Немає злитих чи застарілих гілок.';

  @override
  String get mntTagMerged => 'злита';

  @override
  String get mntTagStale => 'застаріла';

  @override
  String get mntTagGone => 'віддалена гілка зникла';

  @override
  String mntHeldBy(String path) {
    return 'відкрита в $path';
  }

  @override
  String get mntSelectAll => 'Вибрати всі';

  @override
  String get mntSelectMerged => 'Вибрати злиті';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count гілок',
      few: 'Видалити $count гілки',
      one: 'Видалити $count гілку',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'Видалення гілок';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count гілок?',
      few: 'Видалити $count гілки?',
      one: 'Видалити $count гілку?',
    );
    return '$_temp0 Скасування поверне їх.';
  }

  @override
  String get mntDeleteForce =>
      'Ці гілки не злиті й будуть видалені примусово. Їхні коміти залишаться доступними лише через reflog:';

  @override
  String get mntDeleteConfirm => 'Видалити';

  @override
  String get mntWorktrees => 'Робочі дерева';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count робочих дерев вказують на відсутні каталоги',
      few: '$count робочі дерева вказують на відсутні каталоги',
      one: '$count робоче дерево вказує на відсутній каталог',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'Нічого очищати.';

  @override
  String get mntPrune => 'Очистити…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Наступний gc видалить $count записів reflog.',
      few: 'Наступний gc видалить $count записи reflog.',
      one: 'Наступний gc видалить $count запис reflog.',
      zero: 'Наступний gc не видалить жодного запису reflog.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'Прибирання';

  @override
  String get mntHousekeepingHint =>
      'Перепаковує об\'єкти й видаляє недосяжні, які git вважає застарілими. Mergelio ніколи не запускає це сам.';

  @override
  String get mntRunGc => 'Запустити gc';

  @override
  String get mntRunMaintenance => 'Запустити maintenance';

  @override
  String get mntGcTitle => 'Запустити git gc?';

  @override
  String get mntGcBody =>
      'git gc перепаковує репозиторій і видаляє недосяжні об\'єкти, старші за налаштований термін. Це може тривати довго; скасувати можна з рядка стану.';

  @override
  String get mntMaintenanceTitle => 'Запустити git maintenance?';

  @override
  String get mntMaintenanceBody =>
      'Виконує завдання обслуговування, увімкнені в налаштуваннях репозиторію (gc, якщо жодне не задано). Це може тривати довго; скасувати можна з рядка стану.';

  @override
  String get mntRun => 'Запустити';

  @override
  String mntSizeChange(String before, String after) {
    return 'Дані git: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return 'відкрита в $path, якого вже немає. Спершу очистіть робочі дерева.';
  }

  @override
  String get mntShowCommit => 'Показати цей коміт у графі';

  @override
  String get bdSideBySide => 'Поруч';

  @override
  String get bdSwipe => 'Шторка';

  @override
  String get bdOnionSkin => 'Накладання';

  @override
  String get bdDifference => 'Різниця';

  @override
  String get bdBefore => 'До';

  @override
  String get bdAfter => 'Після';

  @override
  String get bdTooLarge => 'Завеликий для перегляду';

  @override
  String get bdUnavailable => 'Перегляд недоступний';

  @override
  String get bdNothingToShow => 'Немає вмісту з жодного боку';

  @override
  String bdHexPreview(int count) {
    return 'Перші $count байтів';
  }

  @override
  String get stTitle => 'СХОВАНКА';

  @override
  String stBase(String sha) {
    return 'Створено на $sha';
  }

  @override
  String get stUntrackedFiles => 'НЕВІДСТЕЖУВАНІ ФАЙЛИ';

  @override
  String get stNoChanges => 'Ця схованка не містить змін';

  @override
  String get stCouldNotRead => 'Не вдалося прочитати схованку';

  @override
  String get stRename => 'Перейменувати';

  @override
  String get stRenameMenu => 'Перейменувати…';

  @override
  String stRenameTitle(String ref) {
    return 'Перейменувати $ref';
  }

  @override
  String get stRenameLabel => 'Повідомлення';

  @override
  String get stBranch => 'Гілка…';

  @override
  String get stBranchMenu => 'Гілка зі схованки…';

  @override
  String stBranchTitle(String ref) {
    return 'Гілка з $ref';
  }

  @override
  String get stBranchLabel => 'Назва нової гілки';

  @override
  String get stBranchConfirm => 'Створити гілку';

  @override
  String get stApplyFile => 'Застосувати до робочого дерева';

  @override
  String get stApplyHunk => 'Застосувати блок';

  @override
  String get ropKeepIndex => 'Залишити проіндексовані зміни на місці';

  @override
  String get ropIncludeUntracked => 'Включити невідстежувані файли';

  @override
  String get ropStashFiles => 'Файли для схову';

  @override
  String get ropNothingToStash => 'Нічого ховати';

  @override
  String get rvTitle => 'ПЕРЕГЛЯД';

  @override
  String get rvPickTitle => 'Перегляд гілок';

  @override
  String get rvBase => 'База';

  @override
  String get rvHead => 'Гілка змін';

  @override
  String get rvSideHint => 'Гілка, тег, віддалена гілка або коміт';

  @override
  String get rvWorktreeNote =>
      'Робоче дерево береться за останнім комітом; його незакомічені зміни до перегляду не входять.';

  @override
  String rvNotACommit(String ref) {
    return '«$ref» — не коміт у цьому репозиторії';
  }

  @override
  String get rvOpen => 'Відкрити перегляд';

  @override
  String get rvSwap => 'Поміняти базу й гілку змін';

  @override
  String get rvModeThreeDot => 'Від розгалуження';

  @override
  String get rvModeTwoDot => 'Між вершинами';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: що змінила $head від відгалуження з $base, як у пул-реквесті.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: усі відмінності між вершинами $base і $head, зокрема зміни, зроблені лише в $base.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head: попереду на $ahead, позаду на $behind відносно $base';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return 'переглянуто $viewed з $total';
  }

  @override
  String get rvViewed => 'Переглянуто';

  @override
  String rvCommits(int count) {
    return 'КОМІТИ ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'Показано $count найновіших';
  }

  @override
  String get rvNoCommits => 'У гілці змін немає комітів, яких бракує базі';

  @override
  String get rvFiles => 'ФАЙЛИ';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base і $head не мають спільної історії, тож точки розгалуження немає. Режим «Між вершинами» все одно покаже відмінності.';
  }

  @override
  String get rvUseTwoDot => 'Показати між вершинами';

  @override
  String get rvNoChanges => 'Змін у файлах немає';

  @override
  String get rvCouldNotRead => 'Не вдалося прочитати перегляд';

  @override
  String get rvCouldNotReadFile => 'Не вдалося прочитати зміни цього файлу';

  @override
  String get rvCollapseAll => 'Згорнути все';

  @override
  String get rvExpandAll => 'Розгорнути все';

  @override
  String rvLargeDiff(int count) {
    return 'Великий diff ($count рядків). Розгорніть, щоб показати.';
  }

  @override
  String get rvBinary =>
      'Двійковий або LFS-файл. Відкрийте його в переглядачі змін, щоб порівняти.';

  @override
  String get rvNoContentChange => 'Перейменовано без змін вмісту';

  @override
  String get rvOpenInDiff => 'Відкрити в переглядачі змін';

  @override
  String get rvPrDescription => 'ОПИС';

  @override
  String get rvPrNoDescription => 'Опис не додано.';

  @override
  String get rvPrChecksTitle => 'ПЕРЕВІРКИ';

  @override
  String get ciRefresh => 'Оновити перевірки';

  @override
  String get ciShowLog => 'Показати журнал';

  @override
  String get ciLogLive => 'Наживо';

  @override
  String get ciLogNoOutput => 'Ще немає виводу';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge показує журнали завдань лише підключеному обліковому запису. Підключіть у Налаштуваннях → Облікові дані.';
  }

  @override
  String get ciLogAfterFinish =>
      'Журнал з’явиться тут, щойно завдання завершиться.';

  @override
  String get ciLogTruncated => 'Показано кінець довгого журналу.';

  @override
  String get ciOpenFullLog => 'Відкрити повний журнал';

  @override
  String cpBranchConflicts(String into, int count) {
    return 'Злиття в $into дасть конфлікти у файлах: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'Pull дасть конфлікти у файлах: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return 'Злиття в $target дасть конфлікти у файлах: $count (перевірено локально)';
  }

  @override
  String cpReviewClean(String target) {
    return 'Зливається в $target без конфліктів (перевірено локально)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'і ще $count';
  }

  @override
  String get ciBadgeFailed => 'CI не пройшов';

  @override
  String get ciBadgePassed => 'CI пройшов';

  @override
  String get ciBadgeRunning => 'CI виконується';

  @override
  String get ciBadgeMixed => 'CI завершився з різними результатами';

  @override
  String get ciStatusesRun => 'Статуси коміту';

  @override
  String get ciRerunJob => 'Перезапустити завдання';

  @override
  String ciRerunJobDone(String job) {
    return 'Перезапуск $job';
  }

  @override
  String get ciCouldNotOpen => 'Не вдалося відкрити сторінку';

  @override
  String rvPrChecks(int count) {
    return 'ПЕРЕВІРКИ ($count)';
  }

  @override
  String get rvPrNoChecks => 'Для цього коміту перевірок немає';

  @override
  String get rvPrHeadMoved =>
      'Відтоді, як цей перегляд відкрито, у запиті з\'явилися нові коміти. Відкрийте його знову, щоб їх побачити.';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'Тепер запит спрямовано в $now; цей перегляд порівнює його з $was. Відкрийте його знову, щоб порівняти з $now.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio не вдалося прочитати цей запит: origin більше не на платформі, яку він розпізнає.';

  @override
  String get issueViewNoForge =>
      'Mergelio не вдалося прочитати цей тікет: origin більше не на платформі, яку він розпізнає.';

  @override
  String get rvPrStateOpen => 'Відкритий';

  @override
  String get rvPrStateDraft => 'Чернетка';

  @override
  String get rvPrStateMerged => 'Злитий';

  @override
  String get rvPrStateClosed => 'Закритий';

  @override
  String get rvCheckQueued => 'У черзі';

  @override
  String get rvCheckRunning => 'Виконується';

  @override
  String get rvCheckSuccess => 'Успішно';

  @override
  String get rvCheckFailure => 'Невдало';

  @override
  String get rvCheckCancelled => 'Скасовано';

  @override
  String get rvCheckSkipped => 'Пропущено';

  @override
  String get rvCheckUnknown => 'Невідомий стан';

  @override
  String get rvFileHistoryAtHead => 'Історія файлу в гілці змін';

  @override
  String get rvBlameAtHead => 'Авторство в гілці змін';

  @override
  String get rvExport => 'Експорт patch-файлів';

  @override
  String get rvSavePatches => 'Зберегти як patch-файли…';

  @override
  String get rvCopyPatch => 'Копіювати як patch';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено $count patch-файлу у $dir',
      many: 'Збережено $count patch-файлів у $dir',
      few: 'Збережено $count patch-файли у $dir',
      one: 'Збережено $count patch-файл у $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'Patch скопійовано';

  @override
  String get rvExportFailed => 'Не вдалося експортувати patch-файли';

  @override
  String get rvOpenPr => 'Відкрити пул-реквест';

  @override
  String get rvOpenMr => 'Відкрити мерж-реквест';

  @override
  String get rvKindBranch => 'гілка';

  @override
  String get rvKindRemote => 'віддалена';

  @override
  String get rvKindTag => 'тег';

  @override
  String get rvKindWorktree => 'робоче дерево';

  @override
  String get rvReviewAgainstCurrent => 'Переглянути відносно поточної';

  @override
  String get rvPaletteReview => 'Перегляд гілок…';

  @override
  String rvNoOpenPr(String branch) {
    return 'Немає єдиного відкритого пул-реквесту для $branch';
  }

  @override
  String rvNoOpenMr(String branch) {
    return 'Немає єдиного відкритого мерж-реквесту для $branch';
  }

  @override
  String get rvPrLookupFailed => 'Не вдалося знайти пул-реквест';

  @override
  String get rvMrLookupFailed => 'Не вдалося знайти мерж-реквест';

  @override
  String get sigGood => 'Перевірений підпис';

  @override
  String get sigUntrusted => 'Дійсний, ключ без довіри';

  @override
  String get sigExpired => 'Прострочений підпис';

  @override
  String get sigExpiredKey => 'Прострочений ключ';

  @override
  String get sigRevoked => 'Відкликаний ключ';

  @override
  String get sigBad => 'Недійсний підпис';

  @override
  String get sigUnverifiable => 'Не вдалося перевірити підпис';

  @override
  String get sigNone => 'Без підпису';

  @override
  String get sigShowDetails => 'Показати деталі підпису';

  @override
  String get sigHideDetails => 'Сховати деталі підпису';

  @override
  String get sigSigner => 'Підписант';

  @override
  String get sigKey => 'Ключ';

  @override
  String get sigFingerprint => 'Відбиток';

  @override
  String get sigPrimaryKey => 'Основний ключ';

  @override
  String get sigTrust => 'Довіра';

  @override
  String get sigFormat => 'Формат';

  @override
  String get sigUnknownSigner => 'Невідомий підписант';

  @override
  String get sigHintNoAllowedSigners =>
      'Підпис відповідає ключу, але git називає SSH-підписанта лише тоді, коли задано gpg.ssh.allowedSignersFile.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'Цього SSH-ключа немає у файлі дозволених підписантів ($path).';
  }

  @override
  String get sigHintMissingKey =>
      'Публічного ключа підписанта немає на цьому комп\'ютері, тож підпис не вдалося перевірити.';

  @override
  String sigTag(String name) {
    return 'Тег $name';
  }

  @override
  String get sigPaletteAudit => 'Перевірити підписи…';

  @override
  String get sigAuditTitle => 'Перевірка підписів';

  @override
  String get sigAuditBase => 'Від';

  @override
  String get sigAuditBaseHint => 'гілка, тег або коміт';

  @override
  String get sigAuditRun => 'Перевірити';

  @override
  String sigAuditRange(String range) {
    return 'Перевіряє $range: коміти, досяжні з HEAD, але не з бази.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усі $count комітів мають перевірений підпис',
      few: 'Усі $count коміти мають перевірений підпис',
      one: '$count коміт має перевірений підпис',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$unverified комітів із $count не мають перевіреного підпису',
      few: '$unverified коміти з $count не мають перевіреного підпису',
      one: '$unverified коміт із $count не має перевіреного підпису',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'У цьому діапазоні немає комітів';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перевірено лише останні $count комітів.',
      few: 'Перевірено лише останні $count коміти.',
      one: 'Перевірено лише останній $count коміт.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'Не вдалося перевірити підписи';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'Не вдалося відкрити файл дозволених підписантів ($path), тож git не може назвати підписанта.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git не зміг запустити $program, тож нічого не перевірено. Встановіть його або вкажіть шлях для git (gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перевірити ще $count тегів',
      few: 'Перевірити ще $count теги',
      one: 'Перевірити ще $count тег',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git перевіряє SSH-підписи лише тоді, коли gpg.ssh.allowedSignersFile вказує на файл дозволених підписантів. Задайте його, щоб перевіряти коміти з SSH-підписом.';

  @override
  String get hkTitle => 'Git-хуки';

  @override
  String get hkPaletteOpen => 'Git-хуки…';

  @override
  String get hkDir => 'Каталог хуків';

  @override
  String hkCustomPath(String path) {
    return 'Задано через core.hooksPath: $path';
  }

  @override
  String hkManaged(String tool) {
    return 'Керується $tool — він може перезаписати зміни, зроблені тут, коли перевстановить свої хуки.';
  }

  @override
  String get hkEmpty => 'У цьому репозиторії немає хуків.';

  @override
  String get hkStateActive => 'Активний';

  @override
  String get hkStateDisabled => 'Вимкнений';

  @override
  String get hkStateSample => 'Зразок';

  @override
  String get hkEdit => 'Редагувати';

  @override
  String get hkUseSample => 'Використати зразок';

  @override
  String get hkEnable => 'Увімкнути — git запускатиме цей хук';

  @override
  String get hkDisable => 'Вимкнути — git пропускатиме цей хук';

  @override
  String hkEditorTitle(String hook) {
    return 'Редагування хука $hook';
  }

  @override
  String get hkSkipHooks => 'Без хуків';

  @override
  String get hkSkipArmed => 'Наступний коміт пропустить хуки (--no-verify)';

  @override
  String get hkSkipDisarm => 'Знову запускати хуки';

  @override
  String hkRejectedTitle(String hook) {
    return 'Хук $hook відхилив коміт';
  }

  @override
  String hkOutputFrom(String hook) {
    return 'Вивід $hook';
  }

  @override
  String get hkNoOutput => 'Хук нічого не вивів.';

  @override
  String get hkMessageKept => 'Ваше повідомлення збережено.';

  @override
  String get hkManage => 'Керувати хуками…';

  @override
  String get hkSkipNext => 'Пропустити хуки для наступного коміту';

  @override
  String get hkLinkedNoToggle =>
      'Посилання на файл в іншому місці — змінюйте його режим там, щоб зміна не відбувалася непомітно.';

  @override
  String hkChangeFailed(String hook) {
    return 'Не вдалося змінити хук $hook';
  }

  @override
  String get hkFailNotFound => 'Файлу хука більше немає.';

  @override
  String get hkFailExists => 'Хук із такою назвою вже існує.';

  @override
  String get hkFailOutside =>
      'Хук посилається на файл поза репозиторієм, тож звідси його не змінено.';

  @override
  String get hkFailLinked =>
      'Хук посилається на файл в іншому місці; змініть режим того файлу.';

  @override
  String get hkRewordSkip => 'Змінити без хуків';

  @override
  String get dashTitle => 'Панель';

  @override
  String get dashToolbarTooltip =>
      'Усі репозиторії цієї групи з першого погляду (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count репозиторію',
      many: '$count репозиторіїв',
      few: '$count репозиторії',
      one: '$count репозиторій',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'Отримати все';

  @override
  String get dashFetchAllTooltip =>
      'Виконати fetch для кожного репозиторію групи, по кілька одночасно';

  @override
  String get dashPullAll => 'Pull із перемотуванням';

  @override
  String get dashPullAllTooltip =>
      'Перемотати вперед кожну чисту гілку, яка лише відстає від upstream. Нічого не зливається й не комітиться; решту перелічено з причиною.';

  @override
  String get dashRefresh => 'Оновити';

  @override
  String get dashEmpty => 'У цій групі немає репозиторіїв.';

  @override
  String get dashDetached => 'відʼєднаний HEAD';

  @override
  String get dashUnborn => 'ще немає комітів';

  @override
  String get dashNoUpstream => 'без upstream';

  @override
  String get dashUpstreamGone => 'upstream зник';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream більше не існує на віддаленому репозиторії';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return 'попереду на $ahead, позаду на $behind відносно $upstream';
  }

  @override
  String dashChanged(int count) {
    return 'змінено: $count';
  }

  @override
  String dashConflicted(int count) {
    return 'конфліктів: $count';
  }

  @override
  String dashUntracked(int count) {
    return 'невідстежуваних: $count';
  }

  @override
  String dashStashes(int count) {
    return 'у схованці: $count';
  }

  @override
  String get dashClean => 'чисто';

  @override
  String dashFetchedAgo(String age) {
    return 'fetch $age';
  }

  @override
  String get dashNeverFetched => 'fetch ще не виконувався';

  @override
  String get dashUnreadable => 'Не вдалося прочитати цей репозиторій';

  @override
  String get dashOpMerge => 'злиття';

  @override
  String get dashOpRebase => 'rebase';

  @override
  String get dashOpAm => 'застосування патчів';

  @override
  String get dashOpCherryPick => 'cherry-pick';

  @override
  String get dashOpRevert => 'скасування коміту';

  @override
  String get dashOpBisect => 'bisect';

  @override
  String get dashRunQueued => 'у черзі';

  @override
  String get dashRunFetched => 'отримано';

  @override
  String get dashRunPulled => 'оновлено';

  @override
  String get dashRunFailed => 'помилка';

  @override
  String get dashRunCancelled => 'скасовано';

  @override
  String get dashSkipNoRemote => 'пропущено: немає віддаленого репозиторію';

  @override
  String get dashSkipUnreadable => 'пропущено: не вдалося прочитати';

  @override
  String get dashSkipOperation => 'пропущено: триває операція';

  @override
  String get dashSkipDetached => 'пропущено: відʼєднаний HEAD';

  @override
  String get dashSkipNoUpstream => 'пропущено: без upstream';

  @override
  String get dashSkipUpstreamGone => 'пропущено: upstream зник';

  @override
  String get dashSkipDirty => 'пропущено: незакомічені зміни';

  @override
  String get dashSkipDiverged =>
      'пропущено: гілки розійшлися, потрібне злиття або rebase';

  @override
  String get dashSkipUpToDate => 'пропущено: актуально';

  @override
  String get dashFetchBusy => 'Fetch усіх репозиторіїв';

  @override
  String get dashPullBusy => 'Pull репозиторіїв із перемотуванням';

  @override
  String get dashFetchDone => 'Fetch усіх завершено';

  @override
  String get dashPullDone => 'Pull завершено';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return 'успішно: $done, помилок: $failed, пропущено: $skipped, скасовано: $cancelled';
  }

  @override
  String get dashPaletteOpen => 'Відкрити панель';

  @override
  String dashPaletteGoTo(String name) {
    return 'Перейти до $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return 'Вибрано: $count';
  }

  @override
  String get wtpStage => 'Проіндексувати';

  @override
  String get wtpUnstage => 'Зняти індексацію';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Проіндексувати $count файла',
      many: 'Проіндексувати $count файлів',
      few: 'Проіндексувати $count файли',
      one: 'Проіндексувати $count файл',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зняти індексацію з $count файла',
      many: 'Зняти індексацію з $count файлів',
      few: 'Зняти індексацію з $count файлів',
      one: 'Зняти індексацію з $count файлу',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкинути $count файла…',
      many: 'Відкинути $count файлів…',
      few: 'Відкинути $count файли…',
      one: 'Відкинути $count файл…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сховати $count файла…',
      many: 'Сховати $count файлів…',
      few: 'Сховати $count файли…',
      one: 'Сховати $count файл…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'Зняти виділення';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкинути зміни в $count файла?',
      many: 'Відкинути зміни в $count файлах?',
      few: 'Відкинути зміни в $count файлах?',
      one: 'Відкинути зміни в $count файлі?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'Відстежувані файли повернуться до закомічених версій, без індексованих і неіндексованих змін; невідстежувані файли буде видалено. Дію можна скасувати.';

  @override
  String get wtpStageFolder => 'Проіндексувати теку';

  @override
  String get wtpUnstageFolder => 'Зняти індексацію з теки';

  @override
  String get wtpIgnore => 'Ігнорувати…';

  @override
  String get ignTitle => 'Додати правило ігнорування';

  @override
  String get ignWhat => 'Що ігнорувати';

  @override
  String get ignScopeFile => 'Цей файл';

  @override
  String ignScopeExtension(String ext) {
    return 'Усі файли $ext';
  }

  @override
  String get ignScopeFolder => 'Усю теку';

  @override
  String get ignWhere => 'Записати правило в';

  @override
  String get ignTargetRoot => '.gitignore у корені репозиторію';

  @override
  String ignTargetNearest(String path) {
    return 'Найближчий .gitignore ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'Лише цей клон; не потрапляє в коміт';

  @override
  String get ignAdd => 'Додати правило';

  @override
  String get apcPaletteOpen => 'Застосувати патч…';

  @override
  String get apcTitle => 'Застосувати патч';

  @override
  String get apcPickPatch => 'Патч або поштова скринька';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення',
      many: '$count повідомлень',
      few: '$count повідомлення',
      one: '$count повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'Повідомлення комітів та автори з цього файлу не застосовуються. Зміни залишаються вам для перегляду та коміту.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файли',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'Як застосувати';

  @override
  String get apcModeWorktree => 'Застосувати до робочого дерева';

  @override
  String get apcModeWorktreeHint => 'Нічого не індексується';

  @override
  String get apcModeStage => 'Застосувати й проіндексувати';

  @override
  String get apcModeStageHint => 'Зміни потрапляють і до індексу';

  @override
  String get apcModeThreeWay => 'Тристороннє злиття';

  @override
  String get apcModeThreeWayClean =>
      'Патч уже не накладається напряму; тристороннє злиття застосує його без конфліктів';

  @override
  String get apcModeThreeWayConflicts =>
      'Патч уже не накладається; тристороннє злиття залишить конфлікти для розв\'язання';

  @override
  String get apcCannotApply => 'Цей патч не застосовується до робочого дерева.';

  @override
  String get apcApply => 'Застосувати';

  @override
  String get apcTooLarge => 'Файл патча завеликий';

  @override
  String get apcReadFailed => 'Не вдалося прочитати файл патча';

  @override
  String get apcAllFiles => 'Усі файли';

  @override
  String get apcNotAPatch => 'Це не файл патча';

  @override
  String get apcApplied => 'Патч застосовано';

  @override
  String get apcAppliedStaged => 'Патч застосовано й проіндексовано';

  @override
  String get apcConflicts => 'Патч застосовано з конфліктами';

  @override
  String get apcConflictsHint =>
      'Розв\'яжіть конфлікти у файлах, потім зробіть коміт.';

  @override
  String get apcApplyFailed => 'Не вдалося застосувати патч';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вибрано $count коміта',
      many: 'Вибрано $count комітів',
      few: 'Вибрано $count коміти',
      one: 'Вибрано $count коміт',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'Cherry-pick без коміту';

  @override
  String get pickClear => 'Очистити';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count коміта',
      many: 'Cherry-pick $count комітів',
      few: 'Cherry-pick $count комітів',
      one: 'Cherry-pick $count коміту',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count коміта без коміту',
      many: 'Cherry-pick $count комітів без коміту',
      few: 'Cherry-pick $count комітів без коміту',
      one: 'Cherry-pick $count коміту без коміту',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle => 'Merge-коміти не можна вибирати разом';

  @override
  String pickMergeBody(String sha) {
    return '$sha — merge-коміт. Зробіть cherry-pick окремо, щоб вибрати батьківський коміт.';
  }

  @override
  String get boOptions => 'Параметри blame';

  @override
  String get boIgnoreWhitespace => 'Ігнорувати пробіли';

  @override
  String get boMovesOff => 'Не відстежувати переміщені рядки';

  @override
  String get boMovesWithinFile =>
      'Відстежувати рядки, переміщені в межах файлу';

  @override
  String get boMovesAcrossFiles =>
      'Відстежувати рядки, переміщені з інших файлів';

  @override
  String boSkipRevs(String file) {
    return 'Пропускати ревізії з $file';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return 'Не вдається використати $file: хибний рядок «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return 'Не вдається прочитати $file';
  }

  @override
  String get cloOptions => 'Параметри клонування';

  @override
  String get cloShallow => 'Поверхневе клонування';

  @override
  String get cloDepth => 'Глибина';

  @override
  String get cloBlobless => 'Без вмісту файлів: завантажувати за потреби';

  @override
  String get cloBranch => 'Гілка';

  @override
  String get cloBranchHint => 'типова гілка віддаленого';

  @override
  String get cloSingleBranch => 'Лише цю гілку';

  @override
  String get cloSubmodules => 'Разом із підмодулями';

  @override
  String get cloBadDepth => 'Глибина має бути додатним числом';

  @override
  String get cloBadBranch => 'Неприпустима назва гілки';

  @override
  String get cloShallowBadge => 'Поверхневий';

  @override
  String get cloShallowTooltip =>
      'Поверхневий клон: тут лише недавня історія. Натисніть, щоб отримати повну історію.';

  @override
  String get rnTabTitle => 'Що нового';

  @override
  String get rnCloseTab => 'Закрити примітки до випуску';

  @override
  String get rnEmpty => 'Для цієї версії немає приміток до випуску.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'Уже виконується інша операція';

  @override
  String actComplete(String label) {
    return '$label: готово';
  }

  @override
  String actCancelled(String label) {
    return '$label: скасовано';
  }

  @override
  String actFailed(String label) {
    return '$label: не вдалося';
  }

  @override
  String get actUnexpectedError => 'Неочікувана помилка';

  @override
  String actHookStopped(String hook, String label) {
    return 'Хук $hook зупинив: $label';
  }

  @override
  String get actFetch => 'Отримання';

  @override
  String get actFetchFullHistory => 'Отримання повної історії';

  @override
  String actPruneRemote(String remote) {
    return 'Очищення $remote';
  }

  @override
  String get actPull => 'Стягування';

  @override
  String get actPush => 'Відправлення';

  @override
  String get actForcePush => 'Примусове відправлення';

  @override
  String actAddRemote(String name) {
    return 'Додавання віддаленого $name';
  }

  @override
  String actRemoveRemote(String name) {
    return 'Вилучення віддаленого $name';
  }

  @override
  String actEditRemote(String name) {
    return 'Редагування віддаленого $name';
  }

  @override
  String get actLfsNoRemote =>
      'Цей репозиторій не має віддаленого, з якого можна завантажити файли LFS.';

  @override
  String get actLfsPull => 'Стягування файлів LFS';

  @override
  String get actLfsFetchAll => 'Отримання всіх об\'єктів LFS';

  @override
  String actLfsDownload(String file) {
    return 'Завантаження $file';
  }

  @override
  String get actLfsPrunePreview => 'Попередній перегляд очищення LFS';

  @override
  String get actLfsPrune => 'Очищення об\'єктів LFS';

  @override
  String actLfsTrack(String pattern) {
    return 'Відстеження $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return 'Припинення відстеження $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source поза репозиторієм';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return 'Не вдалося вилучити $pattern з $source';
  }

  @override
  String get actLfsConvert => 'Перетворення файлів на LFS';

  @override
  String get actLfsInstallHooks => 'Встановлення хуків LFS';

  @override
  String actLfsLock(String path) {
    return 'Блокування $path';
  }

  @override
  String actLfsUnlock(String path) {
    return 'Розблокування $path';
  }

  @override
  String actLfsForceUnlock(String path) {
    return 'Примусове розблокування $path';
  }

  @override
  String get actSubmoduleUpdateAll => 'Оновлення підмодулів';

  @override
  String actSubmoduleUpdate(String path) {
    return 'Оновлення $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return 'Оновлення $path до віддаленого';
  }

  @override
  String get actSubmoduleAdd => 'Додавання підмодуля';

  @override
  String get actSubmoduleSync => 'Синхронізація підмодулів';

  @override
  String actSubmoduleDeinit(String path) {
    return 'Деініціалізація $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return 'Вилучення $path';
  }

  @override
  String get actBisectRunning => 'Триває автоматична бісекція';

  @override
  String get actApplyPatch => 'Застосування патча';

  @override
  String get actApplyStagePatch => 'Застосування й індексування патча';

  @override
  String get actApplyPatch3Way => 'Застосування патча (3-way)';

  @override
  String actDiscardFile(String path) {
    return 'Відкидання $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return 'Відновлення $path з $sha';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path не є файлом у $sha';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path не існує в $sha';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path уже збігається з $sha';
  }

  @override
  String get actDiscardAll => 'Відкидання всіх змін';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відкидання $count файлу',
      many: 'Відкидання $count файлів',
      few: 'Відкидання $count файлів',
      one: 'Відкидання $count файлу',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'Відкидання блоку змін';

  @override
  String actEditFile(String path) {
    return 'Редагування $path';
  }

  @override
  String actCouldNotSave(String path) {
    return 'Не вдалося зберегти $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule уже є в $file';
  }

  @override
  String actIgnore(String rule) {
    return 'Ігнорування $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return 'Не вдалося записати $file';
  }

  @override
  String get actAmendCommit => 'Виправлення коміту';

  @override
  String get actMergeCommit => 'Коміт злиття';

  @override
  String get actCommit => 'Коміт';

  @override
  String get actUndoDirty =>
      'Незакомічені зміни — закомітьте або сховайте їх перед скасуванням';

  @override
  String get actRedoDirty =>
      'Незакомічені зміни — закомітьте або сховайте їх перед повторенням';

  @override
  String get actUndo => 'Скасування';

  @override
  String get actRedo => 'Повторення';

  @override
  String get actUndoFailed => 'Не вдалося скасувати';

  @override
  String get actRedoFailed => 'Не вдалося повторити';

  @override
  String get actUndoButton => 'Скасувати';

  @override
  String actCheckout(String ref) {
    return 'Переключення на $ref';
  }

  @override
  String get actCheckoutLabel => 'Переключення';

  @override
  String actResetBranchTo(String branch, String target) {
    return 'Скидання $branch до $target';
  }

  @override
  String actCreateBranch(String name) {
    return 'Створення гілки $name';
  }

  @override
  String actDeleteBranch(String name) {
    return 'Видалення гілки $name';
  }

  @override
  String get actDeleteBranchesLabel => 'Видалення гілок';

  @override
  String actBranchGone(String name) {
    return '$name: більше не існує';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: більше не злита з $target';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалення $count гілки',
      many: 'Видалення $count гілок',
      few: 'Видалення $count гілок',
      one: 'Видалення $count гілки',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'Деякі гілки не видалено';

  @override
  String get actRunGc => 'Запуск gc';

  @override
  String get actRunMaintenance => 'Запуск обслуговування';

  @override
  String actDeleteRef(String name) {
    return 'Видалення $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name видалено тут — $upstream досі є на віддаленому';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'Перейменування $from → $to';
  }

  @override
  String get actSetUpstream => 'Встановлення upstream';

  @override
  String actCreateTag(String name) {
    return 'Створення тегу $name';
  }

  @override
  String actDeleteTag(String name) {
    return 'Видалення тегу $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'Перейменування тегу $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '«$name» — недопустима назва тегу';
  }

  @override
  String actPushTag(String name) {
    return 'Відправлення тегу $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return 'Видалення тегу $name на $remote';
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
      other: 'Cherry-pick $count коміту',
      many: 'Cherry-pick $count комітів',
      few: 'Cherry-pick $count комітів',
      one: 'Cherry-pick $count коміту',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether => 'Коміти злиття не можна переносити разом';

  @override
  String actMergePickAlone(String sha) {
    return '$sha — коміт злиття. Перенесіть його окремо, щоб вибрати батька, відносно якого його відтворити.';
  }

  @override
  String get actUncommittedChanges => 'Незакомічені зміни';

  @override
  String get actPickNoCommitDirty =>
      'Закомітьте або сховайте зміни, перш ніж переносити без коміту.';

  @override
  String actCherryPickNoCommit(String sha) {
    return 'Cherry-pick $sha без коміту';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cherry-pick $count коміту без коміту',
      many: 'Cherry-pick $count комітів без коміту',
      few: 'Cherry-pick $count комітів без коміту',
      one: 'Cherry-pick $count коміту без коміту',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return 'Перенесено $sha';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перенесено $count коміт',
      many: 'Перенесено $count комітів',
      few: 'Перенесено $count коміти',
      one: 'Перенесено $count коміт',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'Зміни проіндексовано — перегляньте й закомітьте їх.';

  @override
  String get actNothingPicked => 'Конфлікти — нічого не перенесено';

  @override
  String get actPickOneByOne =>
      'Перенесіть із комітами, щоб розв\'язати конфлікти по одному, а потім об\'єднайте їх.';

  @override
  String actRevert(String sha) {
    return 'Відкочування $sha';
  }

  @override
  String get actSequencerUnfinished =>
      'Cherry-pick або відкочування не завершено';

  @override
  String get actSequencerFinishFirst =>
      'Продовжте або перервіть його, перш ніж переносити знову.';

  @override
  String get actUnresolvedConflicts => 'Нерозв\'язані конфлікти';

  @override
  String get actFinishResolution =>
      'Спершу завершіть або перервіть розв\'язання конфліктів.';

  @override
  String get actResolveButton => 'Розв\'язати';

  @override
  String get actResolveConflicts => 'Розв\'язання конфліктів';

  @override
  String actResetTo(String target) {
    return 'Скидання до $target';
  }

  @override
  String actResetToMixed(String target) {
    return 'Скидання до $target (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return 'Скидання до $target (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'Неможливо скинути, поки є нерозв\'язані конфлікти';

  @override
  String get actFinishOpFirst =>
      'Спершу завершіть або перервіть поточну операцію';

  @override
  String get actCannotMoveCurrent => 'Неможливо перемістити поточну гілку';

  @override
  String get actResetInstead => 'Натомість скиньте її';

  @override
  String actMoveBranch(String name, String target) {
    return 'Переміщення $name до $target';
  }

  @override
  String actCannotFastForward(String target) {
    return 'Неможливо перемотати $target';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target має коміти, яких немає в $to';
  }

  @override
  String actFastForward(String target, String to) {
    return 'Перемотування $target до $to';
  }

  @override
  String get actStash => 'Сховання змін';

  @override
  String get actBranchFromStash => 'Гілка зі схованки';

  @override
  String get actRenameStash => 'Перейменування схованки';

  @override
  String actApplyFromStash(String path) {
    return 'Застосування $path зі схованки';
  }

  @override
  String get actApplyHunkFromStash => 'Застосування блоку зі схованки';

  @override
  String get actStashApply => 'Застосування схованки';

  @override
  String get actStashPop => 'Вилучення схованки';

  @override
  String get actStashedChanges => 'Сховані зміни';

  @override
  String get actDroppedStash => 'Схованку видалено';

  @override
  String get actRestoreStash => 'Відновлення схованки';

  @override
  String get actStashDrop => 'Видалення схованки';

  @override
  String actMerge(String branch) {
    return 'Злиття $branch';
  }

  @override
  String get actMergeLabel => 'Злиття';

  @override
  String actMergedStaged(String branch) {
    return '$branch злито — проіндексовано, не закомічено';
  }

  @override
  String actMerged(String branch) {
    return '$branch злито';
  }

  @override
  String get actSwitchFinished => 'Переключення вже завершилося.';

  @override
  String actCouldNotSwitch(String branch) {
    return 'Не вдалося переключитися на $branch';
  }

  @override
  String get actRebase => 'Перебазування';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count коміт злиття випрямлено в лінійну історію. Скасування його відновить.',
      many:
          '$count комітів злиття випрямлено в лінійну історію. Скасування їх відновить.',
      few:
          '$count коміти злиття випрямлено в лінійну історію. Скасування їх відновить.',
      one:
          '$count коміт злиття випрямлено в лінійну історію. Скасування його відновить.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Повідомлення fixup готове';

  @override
  String get actFixupHint =>
      'Проіндексуйте виправлення й закомітьте його; перебазування з autosquash вбудує його.';

  @override
  String actRebaseStoppedAt(String command) {
    return 'Зупинено на `$command`. Те, що воно запустило, може досі працювати. Продовжте без нього або перервіть.';
  }

  @override
  String get actExecFailed => 'Крок exec не вдався';

  @override
  String get actRewordRejected => 'Нове повідомлення коміту відхилено';

  @override
  String get actRebaseBreak => 'Перебазування зупинено на break';

  @override
  String actExecFailedHint(String command) {
    return '`$command` не вдалося. Виправте, закомітьте й продовжте з панелі змін.';
  }

  @override
  String get actRewordRejectedHint =>
      'git його відхилив — зазвичай через хук коміту. Виправте повідомлення самостійно або продовжте, щоб залишити старе.';

  @override
  String get actBreakHint =>
      'Огляньтеся або виправте коміт, а потім продовжте з панелі змін.';

  @override
  String get actSplitReady => 'Коміт готовий до розділення';

  @override
  String get actSplitHint =>
      'Проіндексуйте й закомітьте його зміни частинами, а потім продовжте з панелі змін.';

  @override
  String get actCommitMessageEmpty => 'Повідомлення коміту порожнє';

  @override
  String get actReword => 'Зміна повідомлення коміту';

  @override
  String get actNotOnBranch => 'Коміт не належить поточній гілці';

  @override
  String get actCannotEditMessage => 'Неможливо змінити це повідомлення';

  @override
  String get actRewordWouldFlatten =>
      'Переписування відтворить коміт злиття, і це випрямить історію над ним.';

  @override
  String get actCannotSplit => 'Неможливо розділити цей коміт';

  @override
  String get actSplitRootCommit =>
      'Перший коміт історії не має батьківського, відносно якого його можна розділити.';

  @override
  String get actSplitMergeCommit => 'Коміт злиття не можна розділити.';

  @override
  String get actSplitUnfinished => 'Залишилися зміни';

  @override
  String get actSplitUnfinishedHint =>
      'Закомітьте решту змін як ще одну частину або скасуйте їх, а потім продовжте.';

  @override
  String get actRebaseInProgress => 'Перебазування вже триває';

  @override
  String get actRebaseFinishFirst =>
      'Завершіть або перервіть його, перш ніж починати інше.';

  @override
  String get actAbortRebase => 'Перервати перебазування';

  @override
  String get actRebaseRestored => 'Гілка така сама, як до перебазування.';

  @override
  String get actRebasePaused => 'Перебазування призупинено';

  @override
  String get actRebaseNothingToResolve =>
      'Нічого розв\'язувати — продовжте з панелі змін або перервіть, щоб повернутися.';

  @override
  String get actConflictsResolved => 'Конфлікти розв\'язано';

  @override
  String get actReviewThenCommit =>
      'Перегляньте проіндексований результат, потім закомітьте його.';

  @override
  String get actReviewThenContinue =>
      'Перегляньте проіндексований результат, потім продовжте.';

  @override
  String get actContinueRebase => 'Продовження перебазування';

  @override
  String actContinueCherryPick(String sha) {
    return 'Продовження cherry-pick $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return 'Продовження відкочування $sha';
  }

  @override
  String get actAbort => 'Переривання';

  @override
  String get actBisect => 'Бісекція';

  @override
  String get actBisectRun => 'Автоматична бісекція';

  @override
  String get actBisectStartStep => 'Бісекція: початок';

  @override
  String actBisectMarkStep(String term) {
    return 'Бісекція: позначка $term';
  }

  @override
  String get actBisectResetStep => 'Бісекція: скидання';

  @override
  String get actBisectRunStep => 'Бісекція: автоматичний запуск';

  @override
  String get actBisectLogStep => 'Бісекція: журнал';

  @override
  String get actBisectDirty =>
      'Закомітьте або сховайте зміни, перш ніж починати бісекцію.';

  @override
  String get actBisectNeedsBad =>
      'Позначте поганий коміт, щоб почати бісекцію.';

  @override
  String get actBisectRunDirty =>
      'Закомітьте або сховайте зміни, перш ніж передавати пошук команді: вона перевірятиме ваші незакомічені правки, а вердикт запише для коміту, на який переключився git.';

  @override
  String get actAddWorktree => 'Додавання робочого дерева';

  @override
  String get actRemoveWorktree => 'Вилучення робочого дерева';

  @override
  String get actMoveWorktree => 'Переміщення робочого дерева';

  @override
  String get actLockWorktree => 'Блокування робочого дерева';

  @override
  String get actUnlockWorktree => 'Розблокування робочого дерева';

  @override
  String get actPruneWorktrees => 'Очищення робочих дерев';

  @override
  String get bootClone => 'Клонування';

  @override
  String get bootCreate => 'Створення';

  @override
  String get bootUrlDestRequired => 'URL і папка призначення обов\'язкові';

  @override
  String get bootBadDepth => 'Глибина має бути додатним числом';

  @override
  String get bootBadBranch => 'Неприпустима назва гілки';

  @override
  String get bootBadFolder => 'Неприпустима назва папки';

  @override
  String get bootOutsideParent => 'Папка призначення поза батьківською папкою';

  @override
  String bootDestExists(String path) {
    return 'Папка призначення вже існує: $path';
  }

  @override
  String get bootNameFolderRequired => 'Назва й папка обов\'язкові';

  @override
  String bootFolderExists(String path) {
    return 'Папка вже існує: $path';
  }

  @override
  String get bootInitialCommitFailed => 'Не вдалося створити початковий коміт';

  @override
  String get pfSshKeyFileName => 'Назва файлу ключа (напр. id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'Ключ створено без парольної фрази';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'Неприпустима назва ключа: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return 'Ключ із назвою $name уже існує';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen не вдалося: $detail';
  }

  @override
  String get prefsTabRepository => 'Репозиторій';

  @override
  String get rcfgNoRepo =>
      'Відкрийте репозиторій, щоб побачити його налаштування git.';

  @override
  String get rcfgWriteTo => 'Записувати в';

  @override
  String get rcfgScopeLocal => 'Цей репозиторій';

  @override
  String get rcfgScopeGlobal => 'Глобально';

  @override
  String get rcfgScopeSystem => 'Система';

  @override
  String get rcfgScopeWorktree => 'Робоче дерево';

  @override
  String get rcfgScopeCommand => 'Командний рядок';

  @override
  String get rcfgScopeOther => 'Інше';

  @override
  String get rcfgInherit => 'Успадкувати';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'Діє: $value — $scope';
  }

  @override
  String get rcfgNotSet => 'Діє: не задано — типове значення git';

  @override
  String get rcfgUserName => 'Ім\'я';

  @override
  String get rcfgUserEmail => 'Ел. пошта';

  @override
  String get rcfgPullRebase => 'Pull з rebase';

  @override
  String get rcfgAutoSetupRemote =>
      'Встановлювати upstream під час першого push';

  @override
  String get rcfgFetchPrune => 'Prune під час fetch';

  @override
  String get rcfgAutocrlf => 'Закінчення рядків';

  @override
  String get rcfgGpgSign => 'Підписувати коміти';

  @override
  String get rcfgRerere => 'Повторно використовувати записані розв\'язки';

  @override
  String get rcfgSave => 'Зберегти';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Коміти в Mergelio використовують профіль «$label»: $name <$email>. Ці значення діють для git поза Mergelio.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Стратегія pull у Mergelio — Rebase, тож Mergelio виконує pull з --rebase незалежно від цього значення.';

  @override
  String get rcfgPullMergeApp =>
      'Стратегія pull у Mergelio — Merge, вона залишає вибір git: вирішує це налаштування.';

  @override
  String get rcfgPruneNote =>
      'Mergelio завжди виконує prune під час fetch; це налаштування діє для git поза Mergelio.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio сам встановлює upstream під час першого push гілки; це налаштування діє для git поза Mergelio.';

  @override
  String rcfgWriteFailed(String key) {
    return 'Не вдалося змінити $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'Не вдалося прочитати конфігурацію git: $error';
  }

  @override
  String get extOpenInEditor => 'Відкрити в редакторі';

  @override
  String get extOpenInDiffTool => 'Відкрити в інструменті порівняння';

  @override
  String get extOpenInMergeTool => 'Відкрити в інструменті злиття';

  @override
  String extOpenInMergeToolNamed(String path) {
    return 'Відкрити $path в інструменті злиття';
  }

  @override
  String get extMergeTool => 'Інструмент злиття';

  @override
  String extFileMissing(String path) {
    return '$path немає в робочому дереві';
  }

  @override
  String get extBadCommand => 'Не вдається прочитати команду редактора';

  @override
  String get extBadCommandHint =>
      'Перевірте лапки в Налаштування → Загальні → Відкривати файли в.';

  @override
  String extLaunchFailed(String program) {
    return 'Не вдалося відкрити $program';
  }

  @override
  String get extNoDiffTool => 'Інструмент порівняння не задано';

  @override
  String get extNoDiffToolHint =>
      'Задайте його командою: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'Інструмент злиття не задано';

  @override
  String get extNoMergeToolHint =>
      'Задайте його командою: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool працює в терміналі';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio не може показати термінальний інструмент. Задайте графічний у diff.guitool або merge.guitool.';

  @override
  String extToolFailed(String tool) {
    return '$tool повідомив про помилку';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path розв\'язано в $tool';
  }

  @override
  String extStillConflicted(String path) {
    return '$path досі має конфлікти';
  }

  @override
  String get extStillConflictedHint =>
      'Інструмент злиття не повідомив про успіх, тож git залишив файл нерозв\'язаним.';

  @override
  String get prefsOpenFilesWith => 'Відкривати файли в';

  @override
  String get extEditorSystem => 'Системна програма';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'Власна';

  @override
  String get extEditorCommandLabel => 'Команда редактора';

  @override
  String get extEditorPlaceholders => 'Підставляються:';

  @override
  String get extOpenIn => 'Відкрити в…';

  @override
  String extTooManyDiffTools(int count) {
    return '$count інструменти порівняння вже відкрито';
  }

  @override
  String get extTooManyDiffToolsHint => 'Закрийте один, щоб відкрити інший.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path видалено з одного боку';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'Інструмент злиття цього не розв\'яже. Залиште одну зі сторін або видаліть файл тут.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool може бути досі відкритий';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio більше не чекає на нього. Файл залишається з конфліктами, а те, що інструмент збереже тепер, не буде проіндексовано.';

  @override
  String get menuAddNote => 'Додати нотатку…';

  @override
  String get menuEditNote => 'Редагувати нотатку…';

  @override
  String get menuRemoveNote => 'Видалити нотатку';

  @override
  String get cdNote => 'Нотатка';

  @override
  String get cdNoteUnreadable => 'Не вдалося прочитати нотатку';

  @override
  String get cdCopyNote => 'Копіювати нотатку';

  @override
  String get noteAddTitle => 'Додати нотатку';

  @override
  String get noteEditTitle => 'Редагувати нотатку';

  @override
  String get noteHint =>
      'Нотатка прикріплюється до коміту, не змінюючи його. Збережіть порожню, щоб видалити. Нотатки залишаються на цьому комп\'ютері, доки ви не відправите їх з меню віддаленого репозиторію.';

  @override
  String get sbPushNotes => 'Відправити нотатки';

  @override
  String get sbFetchNotes => 'Отримати нотатки';

  @override
  String actSetNote(String sha) {
    return 'Збереження нотатки до $sha';
  }

  @override
  String actRemoveNote(String sha) {
    return 'Видалення нотатки до $sha';
  }

  @override
  String actPushNotes(String remote) {
    return 'Відправлення нотаток до $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return 'Отримання нотаток з $remote';
  }

  @override
  String actFetchPr(int number) {
    return 'Отримання пулреквесту #$number';
  }

  @override
  String actFetchMr(int number) {
    return 'Отримання запиту на злиття !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'В origin його немає. Можливо, його видалено, або origin — не той репозиторій, у якому його відкрито.';

  @override
  String get actPrMovedWhileOpening =>
      'Запит змінився, поки його відкривали. Спробуйте ще раз.';

  @override
  String get actPrTargetUnusable =>
      'Запит спрямовано в гілку з назвою, яку git не може отримати.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'В origin немає гілки $branch, у яку спрямовано запит.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch уже актуальна';
  }

  @override
  String get actNoNotesToPush => 'Немає нотаток для відправлення';

  @override
  String actRemoteHasNoNotes(String remote) {
    return 'У $remote немає нотаток';
  }

  @override
  String get mdViewSource => 'Код';

  @override
  String get mdViewRendered => 'Перегляд';

  @override
  String get mdRemoteImageBlocked => 'Зображення з мережі не завантажуються';

  @override
  String get mdSideAbsent => 'З цього боку файлу немає';

  @override
  String get mdCouldNotOpenLink => 'Не вдалося відкрити посилання в браузері';

  @override
  String ntfOpFinished(String op) {
    return '$op: завершено';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op: помилка: $error';
  }

  @override
  String get ntfCloneFinished => 'Клонування завершено';

  @override
  String ntfCloneFailed(String error) {
    return 'Клонування не вдалося: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref відкрито: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref відкрито: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref злито';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref злито';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref закрито';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref закрито';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref більше не відкритий';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref більше не відкритий';
  }

  @override
  String ntfCiPassed(String branch) {
    return 'CI пройдено в $branch';
  }

  @override
  String ntfCiFailed(String branch) {
    return 'CI не пройдено в $branch';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return 'CI пройдено в $branch ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return 'CI не пройдено в $branch ($ref)';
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
      other: '$n PR відкрито',
      many: '$n PR відкрито',
      few: '$n PR відкрито',
      one: '$n PR відкрито',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR відкрито',
      many: '$n MR відкрито',
      few: '$n MR відкрито',
      one: '$n MR відкрито',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PR закрито',
      many: '$n PR закрито',
      few: '$n PR закрито',
      one: '$n PR закрито',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR закрито',
      many: '$n MR закрито',
      few: '$n MR закрито',
      one: '$n MR закрито',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI не пройдено для $n коміту',
      many: 'CI не пройдено для $n комітів',
      few: 'CI не пройдено для $n комітів',
      one: 'CI не пройдено для $n коміту',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'CI пройдено для $n коміту',
      many: 'CI пройдено для $n комітів',
      few: 'CI пройдено для $n комітів',
      one: 'CI пройдено для $n коміту',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'Сповіщення';

  @override
  String get ntfMaster => 'Сповіщення на робочому столі';

  @override
  String get ntfEventLongOps => 'Завершення тривалих операцій';

  @override
  String get ntfEventCi => 'Результати CI';

  @override
  String get ntfEventPullRequests => 'Зміни в pull request';

  @override
  String get ntfLongOpThreshold => 'Сповіщати про операції довші за';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n с';
  }

  @override
  String get ntfForgeHelp =>
      'Сповіщення про CI та pull request охоплюють усі відкриті pull request у репозиторії, а також поточну гілку. Вони перевіряють GitHub/GitLab у фоні, поки Mergelio не в фокусі, і лише для відкритих репозиторіїв, де їх увімкнено.';

  @override
  String get ntfRepoSection => 'Сповіщення для цього репозиторію';

  @override
  String get ntfRepoMasterOff =>
      'Сповіщення на робочому столі вимкнено в глобальних налаштуваннях, тож нічого не показуватиметься, доки їх не ввімкнуть.';

  @override
  String ntfUseGlobal(String state) {
    return 'Як глобально ($state)';
  }

  @override
  String get ntfOn => 'Увімк.';

  @override
  String get ntfOff => 'Вимк.';

  @override
  String get ntfNoForge =>
      'Для цього репозиторію немає облікового запису forge — сповіщення про CI та pull request не працюватимуть.';

  @override
  String get prefsTabNetwork => 'Мережа';

  @override
  String get proxyTitle => 'Проксі для pull request і перевірки оновлень';

  @override
  String get proxyModeAuto => 'Як у git';

  @override
  String get proxyModeManual => 'Вручну';

  @override
  String get proxyModeOff => 'Без проксі';

  @override
  String get proxyUrlLabel => 'URL проксі';

  @override
  String get proxyStatusDirect => 'Зараз: пряме з\'єднання';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'Зараз: пряме з\'єднання, задано в $setting';
  }

  @override
  String proxyStatusVia(String address) {
    return 'Зараз: через $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'Зараз: через $address, з $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting вказує на SOCKS- або https://-проксі, якого власні запити Mergelio не підтримують, тож вони йдуть напряму.';
  }

  @override
  String get proxyAutoNote =>
      'Використовує http.proxy із глобальних або системних налаштувань git, потім змінні середовища HTTPS_PROXY, http_proxy і ALL_PROXY, оминаючи хости з NO_PROXY. Проксі, заданий у налаштуваннях окремого репозиторію, діє лише на команди git у ньому.';

  @override
  String get proxyGuiEnvNote =>
      'Застосунки, відкриті з Finder або Dock, не бачать змінних, експортованих у профілі оболонки. Задайте http.proxy у git, щоб це діяло за будь-якого запуску.';

  @override
  String get proxyGitNote =>
      'Власні команди git — fetch, pull, push, clone — завжди дотримуються налаштувань git.';

  @override
  String get proxyManualNote =>
      'Усі запити йдуть через цей проксі, зокрема до хостів із NO_PROXY.';

  @override
  String proxyCredentialsDropped(String setting) {
    return 'Ім\'я користувача та пароль із $setting не можна надіслати: Mergelio потрібні обидва, без \';\' у жодному і без \':\' в імені. Проксі, що їх вимагає, відхилятиме ці запити.';
  }

  @override
  String get proxyForGit => 'Використовувати це налаштування і для команд git';

  @override
  String get proxyForGitNote =>
      'Fetch, pull, push і clone через https використовують це налаштування замість власних налаштувань проксі git. Проксі, заданий у git для конкретної URL-адреси, усе одно має перевагу, а ssh-віддалені репозиторії це не зачіпає.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version не може прийняти це налаштування; потрібен git 2.31 або новіший, тож команди git і далі використовують власні налаштування проксі.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'віддалені репозиторії $remotes під\'єднуються',
      many: 'віддалені репозиторії $remotes під\'єднуються',
      few: 'віддалені репозиторії $remotes під\'єднуються',
      one: 'віддалений репозиторій $remotes під\'єднується',
    );
    return 'У $repo $_temp0 через ssh, на який це налаштування не поширюється: git надсилає ssh-трафік напряму на сервер.';
  }

  @override
  String get convTitle => 'ОБГОВОРЕННЯ';

  @override
  String convTitleCount(int count) {
    return 'ОБГОВОРЕННЯ ($count)';
  }

  @override
  String get convCommentsTitle => 'КОМЕНТАРІ';

  @override
  String convCommentsTitleCount(int count) {
    return 'КОМЕНТАРІ ($count)';
  }

  @override
  String get convEmpty => 'Коментарів поки немає.';

  @override
  String get convApproved => 'Схвалено';

  @override
  String get convChangesRequested => 'Потрібні зміни';

  @override
  String get convCommented => 'Прокоментовано';

  @override
  String get convDismissed => 'Знято';

  @override
  String convApprovedBy(String names) {
    return 'Схвалили: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'Просять змін: $names';
  }

  @override
  String get convOutdated => 'Застаріло';

  @override
  String get convResolved => 'Вирішено';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Обговорення показано до $dateString. Решту відкрийте в браузері.';
  }

  @override
  String get convTruncatedUndated =>
      'Показано лише частину обговорення. Решту відкрийте в браузері.';

  @override
  String get convRefresh => 'Оновити обговорення';

  @override
  String get fwComposerHint => 'Залиште коментар';

  @override
  String get fwComment => 'Коментувати';

  @override
  String get fwApprove => 'Схвалити';

  @override
  String get fwRequestChanges => 'Попросити змін';

  @override
  String get fwReply => 'Відповісти';

  @override
  String get fwReplyHint => 'Напишіть відповідь';

  @override
  String get fwSend => 'Надіслати';

  @override
  String get fwPosted => 'Коментар опубліковано';

  @override
  String get fwReplied => 'Відповідь опубліковано';

  @override
  String get fwApprovedDone => 'Схвалено';

  @override
  String get fwChangesRequestedDone => 'Попрошено змін';

  @override
  String fwFailed(String forge) {
    return 'Не вдалося надіслати до $forge';
  }

  @override
  String get fwBlockedOff =>
      'Дії на форджі вимкнено. Увімкніть їх у Налаштуваннях → Облікові дані, щоб коментувати й рецензувати тут.';

  @override
  String fwBlockedNoToken(String forge) {
    return 'Додайте токен $forge у Налаштуваннях → Облікові дані, щоб коментувати й рецензувати тут.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'Цей токен може лише читати. Для коментарів і рецензій потрібен дозвіл «$scope».';
  }

  @override
  String get fwBlockedNoForge =>
      'Цей репозиторій не на форджі, куди Mergelio може писати.';

  @override
  String get fwCheckingAccess => 'Перевіряємо, що дозволено цьому токену…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge відмовив: цей токен або обліковий запис не може цього робити тут.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge відхилив: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge відхилив зміну.';
  }

  @override
  String get pfForgeWrites => 'Дозволити дії на форджі';

  @override
  String get pfForgeWritesBody =>
      'Дозволяє Mergelio вашим токеном створювати pull і merge requests, коментувати, відповідати, надсилати рецензії, зливати, закривати чи знову відкривати їх перезапускати невдалий CI, а також створювати тікети, коментувати, закривати, знову відкривати їх і змінювати їхні мітки — щоразу лише після вашого натискання. Вимкнено: Mergelio лише читає з форджів.';

  @override
  String get fwMaybeSent =>
      'Відповіді не дочекалися — можливо, все одно опубліковано. Перегляньте обговорення, перш ніж надсилати знову.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'Коментар не опубліковано: $reason';
  }

  @override
  String get fwMerge => 'Злити…';

  @override
  String fwMergeTitle(String label, String target) {
    return 'Злити $label у $target?';
  }

  @override
  String get fwMergeMethodMerge => 'Створити коміт злиття';

  @override
  String get fwMergeMethodSquash => 'Об’єднати коміти й злити';

  @override
  String get fwMergeMethodRebase => 'Перебазувати й злити';

  @override
  String get fwMergeConfirm => 'Злити';

  @override
  String fwMergeForgeCommits(String forge) {
    return 'Злиття робить $forge на своєму боці — Mergelio нічого не комітить локально. Щоб побачити його тут, зробіть fetch. Скасувати це з Mergelio не можна.';
  }

  @override
  String get fwMergedDone => 'Злито';

  @override
  String get fwMergeHeadMoved =>
      'Відтоді, як відкрили цей перегляд, з’явилися нові коміти. Відкрийте перегляд знову, щоб злити те, що ви бачили.';

  @override
  String get fwMergeNoMethod =>
      'Цей репозиторій не дозволяє жодного способу злиття, доступного Mergelio.';

  @override
  String get fwClose => 'Закрити';

  @override
  String get fwReopen => 'Відкрити знову';

  @override
  String get fwClosedDone => 'Закрито';

  @override
  String get fwReopenedDone => 'Відкрито знову';

  @override
  String get fwRerun => 'Перезапустити невдалі';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перезапущено $count невдалого запуску',
      many: 'Перезапущено $count невдалих запусків',
      few: 'Перезапущено $count невдалі запуски',
      one: 'Перезапущено 1 невдалий запуск',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'Тут немає невдалих запусків, які $forge може перезапустити';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count не вдалося перезапустити',
      many: '$count не вдалося перезапустити',
      few: '$count не вдалося перезапустити',
      one: '1 не вдалося перезапустити',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge тепер показує інший diff цього запиту. Відкрийте рецензію знову, щоб коментувати те, що там зараз.';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'Коментувати рядок $line';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'Коментувати рядки $start–$end';
  }

  @override
  String get rcCommentThisLine => 'Коментувати цей рядок';

  @override
  String get rcCommentHint => 'Коментар до цих рядків';

  @override
  String get rcAddToReview => 'Додати до рецензії';

  @override
  String get rcSave => 'Зберегти';

  @override
  String get rcEdit => 'Редагувати';

  @override
  String get rcDelete => 'Видалити';

  @override
  String get rcPending => 'Очікує';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коментаря очікують',
      many: '$count коментарів очікують',
      few: '$count коментарі очікують',
      one: '1 коментар очікує',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'Надіслати рецензію…';

  @override
  String get rcDiscard => 'Відкинути';

  @override
  String get rcDiscardTitle => 'Відкинути коментарі, що очікують?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count написаного коментаря буде втрачено.',
      many: '$count написаних коментарів буде втрачено.',
      few: '$count написані коментарі буде втрачено.',
      one: 'Написаний коментар буде втрачено.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'Написані до іншої версії цього запиту, тож їх уже не можна надіслати. Скопіюйте потрібне, а тоді відкиньте їх.';

  @override
  String rcSubmitTitle(String label) {
    return 'Рецензія на $label';
  }

  @override
  String get rcSummaryHint => 'Підсумок (необов’язково)';

  @override
  String get rcSummaryNeeded => 'Щоб попросити змін, потрібен підсумок.';

  @override
  String get rcSubmit => 'Надіслати';

  @override
  String get rcSubmitted => 'Рецензію надіслано';

  @override
  String get rcDropTitle => 'Відкинути коментар, який ви пишете?';

  @override
  String get rcDropBody => 'Написане в ньому буде втрачено.';

  @override
  String fwErrDraftsPending(String forge) {
    return 'У вас є неопубліковані чернетки коментарів до цього запиту в $forge. Спершу опублікуйте або видаліть їх там — інакше ця рецензія опублікує і їх.';
  }

  @override
  String get rcSubmitDropTitle => 'Надіслати без коментаря, який ви пишете?';

  @override
  String get rcSubmitDropBody =>
      'Його ще немає в рецензії, і його буде втрачено. Спершу додайте або збережіть його, щоб надіслати разом з іншими.';

  @override
  String get rcSubmitDropConfirm => 'Надіслати без нього';

  @override
  String rcWhyTwoDot(String mode) {
    return 'Коментарі до рядків пишуть у режимі «$mode» — він показує власний diff запиту.';
  }

  @override
  String get cprTitlePr => 'Створити пулреквест';

  @override
  String get cprTitleMr => 'Створити запит на злиття';

  @override
  String get cprTitleLabel => 'Заголовок';

  @override
  String get cprDescriptionLabel => 'Опис';

  @override
  String get cprTargetHint => 'Цільова гілка';

  @override
  String get cprDraft => 'Створити як чернетку';

  @override
  String cprPublishNote(String branch) {
    return '$branch ще немає в origin. Її спершу буде відправлено туди й налаштовано на відстеження.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Спершу відправити $count нового коміту',
      many: 'Спершу відправити $count нових комітів',
      few: 'Спершу відправити $count нові коміти',
      one: 'Спершу відправити 1 новий коміт',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'Створити';

  @override
  String get cprPushAndCreate => 'Відправити й створити';

  @override
  String get cprOpenInBrowser => 'Відкрити в браузері';

  @override
  String cprCreatedPr(int number) {
    return 'Пулреквест #$number створено';
  }

  @override
  String cprCreatedMr(int number) {
    return 'Запит на злиття !$number створено';
  }

  @override
  String get cprOpenReview => 'Переглянути';

  @override
  String get cprMaybeCreatedPr =>
      'Відповіді не дочекалися — можливо, його все одно створено. Перегляньте пулреквести, перш ніж створювати знову.';

  @override
  String get cprMaybeCreatedMr =>
      'Відповіді не дочекалися — можливо, його все одно створено. Перегляньте запити на злиття, перш ніж створювати знову.';

  @override
  String actPushBranch(String branch) {
    return 'Відправлення $branch';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'В origin ще немає $count коміту з $branch — сторінка запиту показує лише те, що є в origin',
      many:
          'В origin ще немає $count комітів з $branch — сторінка запиту показує лише те, що є в origin',
      few:
          'В origin ще немає $count комітів з $branch — сторінка запиту показує лише те, що є в origin',
      one:
          'В origin ще немає 1 коміту з $branch — сторінка запиту показує лише те, що є в origin',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'Відправити';

  @override
  String cprAccessUnknown(String forge) {
    return 'Не вдалося перевірити, що може токен $forge, тож натомість відкрито сторінку запиту';
  }

  @override
  String get cprOpenedInBrowser => 'Відкрито в браузері';

  @override
  String get cprHintOffPr =>
      'Щоб створювати пулреквести в Mergelio, увімкніть «Дозволити дії на форджі» у Налаштуваннях → Облікові дані.';

  @override
  String get cprHintOffMr =>
      'Щоб створювати запити на злиття в Mergelio, увімкніть «Дозволити дії на форджі» у Налаштуваннях → Облікові дані.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Щоб створювати пулреквести в Mergelio, додайте токен $forge у Налаштуваннях → Облікові дані.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Щоб створювати запити на злиття в Mergelio, додайте токен $forge у Налаштуваннях → Облікові дані.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'Цей токен може лише читати. Для створення пулреквестів у Mergelio потрібна область «$scope».';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'Цей токен може лише читати. Для створення запитів на злиття в Mergelio потрібна область «$scope».';
  }

  @override
  String get ixClose => 'Закрити тікет';

  @override
  String get ixReopen => 'Відкрити тікет знову';

  @override
  String get ixClosedDone => 'Тікет закрито';

  @override
  String get ixReopenedDone => 'Тікет знову відкрито';

  @override
  String get ixLabels => 'Мітки…';

  @override
  String ixLabelsTitle(int number) {
    return 'Мітки тікета #$number';
  }

  @override
  String get ixLabelsNone =>
      'У цьому репозиторії ще немає міток. Мітки створюються на форджі.';

  @override
  String get ixLabelsSave => 'Зберегти';

  @override
  String get ixLabelsDone => 'Мітки оновлено';

  @override
  String get ixNew => 'Новий тікет';

  @override
  String ixCreated(int number) {
    return 'Тікет #$number створено';
  }

  @override
  String get ixOpenIssue => 'Відкрити';

  @override
  String get ixMaybeCreated =>
      'Відповіді не дочекалися — можливо, його все одно створено. Перегляньте тікети, перш ніж створювати знову.';

  @override
  String ixAccessUnknown(String forge) {
    return 'Не вдалося перевірити, що може токен $forge, тож натомість відкрито сторінку нового тікета';
  }

  @override
  String get ixHintOff =>
      'Щоб створювати тікети в Mergelio, увімкніть «Дозволити дії на форджі» у Налаштуваннях → Облікові дані.';

  @override
  String ixHintNoToken(String forge) {
    return 'Щоб створювати тікети в Mergelio, додайте токен $forge у Налаштуваннях → Облікові дані.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'Цей токен може лише читати. Для створення тікетів у Mergelio потрібна область «$scope».';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'Не вдалося відкрити сторінку нового тікета у браузері';

  @override
  String get prefsTabAi => 'ШІ';

  @override
  String get aiOllamaTitle => 'Локальні моделі (Ollama)';

  @override
  String get aiOllamaEnable => 'Використовувати локальні моделі Ollama';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio звертається лише до сервера Ollama за адресою нижче. Поки це вимкнено, жодних запитів немає.';

  @override
  String get aiOllamaAddress => 'Адреса сервера';

  @override
  String get aiOllamaAddressInvalid =>
      'Введіть адресу http:// або https:// без імені користувача й пароля, наприклад http://localhost:11434';

  @override
  String get aiOllamaChecking => 'Перевірка…';

  @override
  String aiOllamaConnected(String version) {
    return 'Підключено — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama не запущено за адресою $address';
  }

  @override
  String get aiOllamaNotOllama =>
      'За цією адресою щось відповідає, але це не Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return 'Сервер відповів кодом HTTP $code. Якщо Ollama стоїть за проксі, перевірте, що він пропускає запити.';
  }

  @override
  String get aiOllamaRefresh => 'Перевірити ще раз';

  @override
  String get aiOllamaModel => 'Модель';

  @override
  String get aiOllamaNoModels =>
      'Ще немає завантажених моделей. Виконайте «ollama pull <модель>» у терміналі, потім перевірте ще раз.';

  @override
  String get aiOllamaModelsFailed =>
      'Не вдалося отримати список завантажених моделей';

  @override
  String get aiOllamaModelNone => 'Виберіть модель';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model більше не завантажена на цьому сервері';
  }

  @override
  String get aiGenButton => 'Написати повідомлення за допомогою ШІ';

  @override
  String get aiGenTitle => 'Написання повідомлення коміту';

  @override
  String aiGenWorking(String model) {
    return '$model пише повідомлення…';
  }

  @override
  String aiGenRemote(String host) {
    return 'Для цього ваші зміни надсилаються на $host.';
  }

  @override
  String aiGenFailed(String reason) {
    return 'Повідомлення не написано: $reason';
  }

  @override
  String get aiGenNothing => 'у відповіді моделі не було повідомлення';

  @override
  String get aiGenOwnTitle => 'Напишіть повідомлення самі';

  @override
  String get aiGenOwnHint =>
      'Це повідомлення git склав зі сквошених комітів. Змініть його або залиште як є.';

  @override
  String get aiGenKeep => 'Залишити повідомлення git';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'Сквошений коміт $index з $count: $subject';
  }

  @override
  String get rbAiSquash =>
      'Писати повідомлення сквошених комітів за допомогою ШІ';

  @override
  String rbAiSquashHint(String model) {
    return 'Коли ребейз завершиться, $model напише нове повідомлення для кожного коміту, зробленого через squash. Можна скасувати й написати своє.';
  }

  @override
  String get aiMergeButton => 'Запропонувати злиття за допомогою ШІ';

  @override
  String get aiMergeAll => 'Запропонувати всі за допомогою ШІ';

  @override
  String get aiMergeTitle => 'Злиття конфлікту';

  @override
  String aiMergeWorking(String model) {
    return '$model зливає конфлікт…';
  }

  @override
  String get aiMergeSuggestion =>
      'Пропозиція ШІ — перевірте її, потім використайте або змініть. Доки ви цього не зробите, нічого не розв\'язано.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return 'Конфлікт $index з $count у $path';
  }

  @override
  String get mergeLineByLine =>
      'Кожен рядок змінено лише з одного боку, тож тут злито рядок за рядком від спільної основи. Перевірте, потім використайте.';

  @override
  String get aiMergeReplaceTitle => 'Замінити ваші зміни?';

  @override
  String get aiMergeReplaceBody =>
      'Результат цього конфлікту містить ваші правки. Нова пропозиція їх замінить.';

  @override
  String get aiMergeReplace => 'Замінити';

  @override
  String get insTitle => 'Аналітика репозиторію';

  @override
  String get insPaletteOpen => 'Аналітика репозиторію…';

  @override
  String get insPeriodAll => 'Уся історія';

  @override
  String get insPeriodYear => 'Останні 12 місяців';

  @override
  String get insPeriodQuarter => 'Останні 90 днів';

  @override
  String get insPeriodMonth => 'Останні 30 днів';

  @override
  String get insStatCommits => 'Коміти';

  @override
  String get insStatContributors => 'Автори';

  @override
  String get insStatLines => 'Змінено рядків';

  @override
  String get insStatFiles => 'Змінено файлів';

  @override
  String get insActivity => 'Активність комітів';

  @override
  String get insPerWeek => 'за тиждень';

  @override
  String get insPerMonth => 'за місяць';

  @override
  String get insPerYear => 'за рік';

  @override
  String get insLoadFailed => 'Не вдалося прочитати історію.';

  @override
  String get insRetry => 'Спробувати ще раз';

  @override
  String insWeekOf(String date) {
    return 'Тиждень від $date';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count коміту',
      many: '$count комітів',
      few: '$count коміти',
      one: '$count коміт',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'Автори';

  @override
  String get insFiles => 'Найчастіше змінювані файли';

  @override
  String insShowAll(int count) {
    return 'Показати всіх ($count)';
  }

  @override
  String get insShowFewer => 'Показати менше';

  @override
  String get insOnlyAuthor => 'Показати лише роботу цієї людини';

  @override
  String get insShowEveryone => 'Показати всіх';

  @override
  String get insEmpty => 'За цей період комітів немає.';

  @override
  String get insFootnote =>
      'Коміти злиття не враховуються. Дати — коли зміну було написано (дата автора). Імена беруться з .mailmap репозиторію.';

  @override
  String insTruncated(String count) {
    return 'Враховано лише останні $count комітів.';
  }
}
