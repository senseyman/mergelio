// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get delete => '删除';

  @override
  String get close => '关闭';

  @override
  String get apply => '应用';

  @override
  String get import => '导入';

  @override
  String get export => '导出';

  @override
  String get tooltipTerminal => '终端（⌘`）';

  @override
  String get tooltipSearch => '搜索（⌘F）';

  @override
  String get tooltipPalette => '命令面板（⌘K）';

  @override
  String get tooltipPreferences => '偏好设置（⌘,）';

  @override
  String get tooltipProfiles => '配置文件';

  @override
  String get tooltipProjectFiles => '项目文件';

  @override
  String get tooltipHistory => '历史记录';

  @override
  String get opFetch => '获取';

  @override
  String get opPull => '拉取';

  @override
  String get opPullRebase => '拉取（变基）';

  @override
  String get opPush => '推送';

  @override
  String get opPushOrigin => '推送到 origin';

  @override
  String get opForcePush => '强制推送（with lease）';

  @override
  String get opPushOptions => '推送…';

  @override
  String get welcomeOpen => '打开';

  @override
  String get welcomeRecents => '最近的仓库';

  @override
  String get welcomeNoRecents => '暂无最近的仓库';

  @override
  String get prefsTitle => '偏好设置';

  @override
  String get prefsTabGeneral => '通用';

  @override
  String get prefsTabAppearance => '外观';

  @override
  String get prefsTabShortcuts => '快捷键';

  @override
  String get prefsTabCredentials => '凭据';

  @override
  String get prefsAutoFetch => '自动获取';

  @override
  String get prefsFetchNotesWithFetch => '每次获取时一并获取注释';

  @override
  String get prefsAutoFetchInterval => '自动获取间隔';

  @override
  String get prefsConfirmDestructive => '执行破坏性操作前确认';

  @override
  String get prefsRestoreTabs => '启动时恢复标签页';

  @override
  String get prefsZoom => '缩放';

  @override
  String get prefsGroupStyle => '分组切换器';

  @override
  String get prefsPullStrategy => '拉取策略';

  @override
  String get prefsPullAutostash => '拉取时自动储藏';

  @override
  String get prefsDateFormat => '日期格式';

  @override
  String get prefsGraphColumns => '图表列';

  @override
  String get prefsCompactRows => '紧凑行';

  @override
  String get prefsLanguage => '语言';

  @override
  String get prefsTheme => '主题';

  @override
  String get prefsAccent => '强调色';

  @override
  String get prefsBranchColours => '分支颜色';

  @override
  String get prefsResetColours => '重置颜色';

  @override
  String get prefsSavedThemes => '已保存的主题';

  @override
  String get prefsSaveCurrent => '保存当前主题…';

  @override
  String get strategyMerge => '合并';

  @override
  String get strategyRebase => '变基';

  @override
  String get dateMedium => '中';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => '短';

  @override
  String get prefsClockFormat => '时钟';

  @override
  String get clock24 => '24 小时制';

  @override
  String get clock12 => '12 小时制';

  @override
  String get themeDark => '深色';

  @override
  String get themeLight => '浅色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get graphHistory => '历史记录';

  @override
  String get graphLoadingOlder => '正在加载更早的提交…';

  @override
  String get graphCompact => '紧凑';

  @override
  String get filterHideMerges => '隐藏合并';

  @override
  String get filterHideTags => '隐藏标签';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => '在差异中…';

  @override
  String get searchContentHelp => '添加或删除了此文本的提交';

  @override
  String get searchContentRegexHelp => '有新增或删除的行匹配此正则表达式的提交';

  @override
  String get searchRunning => '正在搜索…';

  @override
  String get searchNoMatches => '无匹配项';

  @override
  String get searchAuthorHelp => '姓名或邮箱，在整个历史中搜索';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '更早的历史中还有最多 $count 个匹配项 — 加载更多',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => '日期';

  @override
  String get filterDateHelp => '按提交的作者日期筛选';

  @override
  String get filterDateAny => '任何时间';

  @override
  String get filterDateWeek => '最近 7 天';

  @override
  String get filterDateMonth => '最近 30 天';

  @override
  String get filterDateYear => '最近 12 个月';

  @override
  String get filterDateCustom => '自定义范围…';

  @override
  String filterDateSince(String date) {
    return '自 $date 起';
  }

  @override
  String filterDateUntil(String date) {
    return '截至 $date';
  }

  @override
  String get menuCheckout => '检出此提交';

  @override
  String get menuCreateBranch => '在此处创建分支';

  @override
  String get menuCreateTag => '在此处创建标签';

  @override
  String get menuCherryPick => '拣选';

  @override
  String get menuRevert => '还原';

  @override
  String get menuRebaseHere => '变基到此处…';

  @override
  String get menuCreateFixup => '为此提交准备 fixup';

  @override
  String get menuResetMixed => '重置到此处（--mixed）';

  @override
  String get menuResetHard => '重置到此处（--hard）';

  @override
  String get menuEditMessage => '编辑提交信息…';

  @override
  String get menuSplitCommit => '拆分提交…';

  @override
  String get menuCopySummary => '复制摘要';

  @override
  String get menuCopyDescription => '复制描述';

  @override
  String get menuCopyMessage => '复制提交信息';

  @override
  String get menuCopySha => '复制 SHA';

  @override
  String get menuMarkCompare => '标记以进行比较';

  @override
  String get menuClearCompareMark => '清除比较标记';

  @override
  String menuCompareWith(String ref) {
    return '与 $ref 比较';
  }

  @override
  String get rewordTitle => '编辑提交信息';

  @override
  String get commitMessageUnreadable => '无法读取此提交的信息';

  @override
  String get rewordPushedTitle => '要改写已推送的提交吗？';

  @override
  String rewordPushedBody(String branches) {
    return '此提交已在 $branches 上。修改其提交信息会改写历史，因此该分支需要强制推送，并且所有拉取过它的人都必须重置。';
  }

  @override
  String get rewordPushedConfirm => '仍然改写';

  @override
  String splitPushedBody(String branches) {
    return '此提交已在 $branches 上。拆分它会改写历史，因此该分支需要强制推送，并且所有拉取过它的人都必须重置。';
  }

  @override
  String get mergeResolveConflicts => '解决冲突';

  @override
  String get mergeRebase => '变基';

  @override
  String mergeCherryPick(String sha) {
    return '拣选 $sha';
  }

  @override
  String mergeRevert(String sha) {
    return '还原 $sha';
  }

  @override
  String mergeInto(String branch, String into) {
    return '合并 $branch → $into';
  }

  @override
  String mergeBranch(String branch) {
    return '合并 $branch';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '已解决 $resolved / $total';
  }

  @override
  String get mergeNextUnresolved => '下一个未解决';

  @override
  String get mergeAbort => '中止';

  @override
  String get mergeResolve => '解决';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return '提交 $sha，作者 $author：$message';
  }

  @override
  String get a11yWorkingChanges => '工作区更改';

  @override
  String get a11yCommitGraph => '提交历史图';

  @override
  String get shellAddRepository => '添加仓库';

  @override
  String get shellOpenRepoMenu => '打开…';

  @override
  String get shellCloneRepoMenu => '克隆…';

  @override
  String get shellCreateRepoMenu => '创建…';

  @override
  String get shellOpenRecentMenu => '打开最近使用';

  @override
  String get shellRepoGroup => '仓库分组';

  @override
  String get shellAllGroups => '全部';

  @override
  String get shellNewGroup => '新建分组';

  @override
  String get shellNewGroupMenu => '新建分组…';

  @override
  String get shellGroupName => '分组名称';

  @override
  String get shellRenameGroup => '重命名分组';

  @override
  String get shellRenameMenu => '重命名…';

  @override
  String get shellRenameGroupMenu => '重命名分组…';

  @override
  String get shellDeleteGroupTitle => '要删除分组吗？';

  @override
  String get shellDeleteGroupMenu => '删除分组…';

  @override
  String shellDeleteGroupBody(String name) {
    return '“$name”将从切换器中移除。其中的仓库保持打开，但不再属于任何分组。';
  }

  @override
  String get shellCloseTab => '关闭标签页';

  @override
  String get shellCloseOthers => '关闭其他标签页';

  @override
  String shellRemoveFromGroup(String name) {
    return '从 $name 中移除';
  }

  @override
  String shellMoveToGroup(String name) {
    return '移到 $name';
  }

  @override
  String get tabWorktree => '工作树';

  @override
  String tabWorktreeOf(String parent) {
    return '$parent 的工作树';
  }

  @override
  String get wtAdd => '添加工作树';

  @override
  String get wtLocation => '位置';

  @override
  String get wtBrowse => '浏览…';

  @override
  String get wtNewBranch => '新分支';

  @override
  String get wtFrom => '基于';

  @override
  String get wtExistingBranch => '现有分支';

  @override
  String get wtDetachedAt => '分离于';

  @override
  String wtHeldBy(String name) {
    return '— 位于 $name';
  }

  @override
  String get wtBranchExists => '该分支已存在';

  @override
  String get wtDirNotEmpty => '该目录不为空';

  @override
  String get wtSubmodulesNote => '新工作树中不会检出子模块，请自行在其中初始化。';

  @override
  String get wtOpenInNewTab => '在新标签页中打开';

  @override
  String get wtRemoveTitle => '要移除工作树吗？';

  @override
  String wtCheckedOutBranch(String branch) {
    return '已检出：$branch';
  }

  @override
  String get wtDirDeleted => '该目录将被删除。';

  @override
  String get wtRemove => '移除';

  @override
  String get wtHasChangesTitle => '工作树有更改';

  @override
  String get wtForcingDiscards => '强制移除会丢弃这些更改。';

  @override
  String get wtForceRemove => '强制移除';

  @override
  String get wtMoveTitle => '移动工作树';

  @override
  String get wtAlreadyThere => '它已经在该位置';

  @override
  String wtNewLocationFor(String name) {
    return '$name 的新位置';
  }

  @override
  String get wtMove => '移动';

  @override
  String get wtAlreadyCheckedOut => '已被检出';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch 已检出于以下位置的工作树';
  }

  @override
  String get wtTwoPlacesWarning => '仍然检出会让该分支同时出现在两个地方；在其中一处提交后，另一处会落后。';

  @override
  String get wtCheckoutAnyway => '仍然检出';

  @override
  String get wtOpenWorktree => '打开工作树';

  @override
  String get wtPruneTitle => '清理失效的工作树';

  @override
  String get wtNothingToPrune => '没有需要清理的内容。';

  @override
  String get wtEntriesWillBeRemoved => '将移除以下条目：';

  @override
  String get wtPrune => '清理';

  @override
  String get sbRepository => '仓库';

  @override
  String get sbCollapse => '折叠';

  @override
  String get sbCouldNotRead => '无法读取仓库';

  @override
  String get sbRetry => '重试';

  @override
  String get sbBranches => '分支';

  @override
  String get sbNoBranches => '无分支';

  @override
  String get sbRemotes => '远程';

  @override
  String get sbNoRemotes => '无远程';

  @override
  String get sbTags => '标签';

  @override
  String get sbNoTags => '无标签';

  @override
  String get sbStashes => '储藏';

  @override
  String get sbNoStashes => '无储藏';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => '无 reflog 条目';

  @override
  String get sbCopySha => '复制 SHA';

  @override
  String get sbReflogFailed => '无法读取 reflog';

  @override
  String sbReflogTruncated(int count) {
    return '显示前 $count 个条目';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return '要检出 $sha 吗？';
  }

  @override
  String get sbReflogDetachBody => 'HEAD 将分离在此提交上。不会移动任何分支，因此您随时可以回到之前所在的分支。';

  @override
  String get sbReflogDetach => '检出';

  @override
  String get sbReflogFilter => '筛选条目';

  @override
  String get sbReflogNoMatches => '无匹配的条目';

  @override
  String get sbBranchFilter => '筛选分支';

  @override
  String get sbBranchNoMatches => '无匹配的分支';

  @override
  String get sbClearFilter => '清除筛选';

  @override
  String get grfHide => '在图中隐藏';

  @override
  String get grfShow => '在图中显示';

  @override
  String get grfSolo => '在图中单独显示';

  @override
  String get grfUnsolo => '停止单独显示';

  @override
  String get grfHiddenMark => '已在图中隐藏';

  @override
  String get grfSoloMark => '已在图中单独显示';

  @override
  String grfBarSolo(String names) {
    return '图中仅显示 $names';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '图中隐藏了 $count 个分支',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => '全部显示';

  @override
  String get sbSubmodules => '子模块';

  @override
  String get sbNoSubmodules => '无子模块';

  @override
  String get sbAddRemoteRow => '添加远程…';

  @override
  String get sbAddRemoteTitle => '添加远程';

  @override
  String get sbAdd => '添加';

  @override
  String get sbAddSubmoduleRow => '添加子模块…';

  @override
  String get sbPop => '弹出';

  @override
  String get sbInit => '初始化';

  @override
  String get sbUpdate => '更新';

  @override
  String get sbUpdateToRemote => '更新到远程版本';

  @override
  String get sbSync => '同步';

  @override
  String get sbDeinit => '取消初始化';

  @override
  String get sbReset => '重置';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return '要将 $branch 重置到 $upstream 吗？';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$branch 上 $count 个未推送的提交将被移除。此操作可以撤销。',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch 将被移到 $upstream。此操作可以撤销。';
  }

  @override
  String get sbCheckout => '检出';

  @override
  String get sbMergeIntoCurrent => '合并到当前分支';

  @override
  String get sbRebaseOntoCurrent => '变基到当前分支';

  @override
  String get sbCompareWithCurrent => '与当前分支比较';

  @override
  String get sbSetUpstreamItem => '设置上游…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return '为 $branch 设置上游';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return '例如 origin/$branch';
  }

  @override
  String get sbResetToRemote => '重置到远程…';

  @override
  String get sbRenameItem => '重命名…';

  @override
  String get sbRenameBranchTitle => '重命名分支';

  @override
  String get sbDeleteBranch => '删除分支';

  @override
  String sbDeleteBranchTitle(String branch) {
    return '要删除 $branch 吗？';
  }

  @override
  String get sbDeleteBranchBody => '该分支引用将被移除。此操作可以撤销。';

  @override
  String get sbDeleteBranchAndRemote => '删除分支及远程分支…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return '要删除 $branch 和 $upstream 吗？';
  }

  @override
  String get sbDeleteBothBody => '该分支将在本地和远程同时被移除。只有本地部分可以撤销。';

  @override
  String get sbDeleteBoth => '全部删除';

  @override
  String sbCheckedOutIn(String name) {
    return '已在 $name 中检出';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return '将“$source”合并到“$target”';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return '将“$source”变基到“$target”';
  }

  @override
  String bdFastForward(String source, String target) {
    return '将“$target”快进到“$source”';
  }

  @override
  String bdMoveHere(String source, String target) {
    return '将“$source”移到“$target”';
  }

  @override
  String bdResetSoft(String source, String target) {
    return '将“$source”重置到“$target”（--soft）';
  }

  @override
  String bdResetMixed(String source, String target) {
    return '将“$source”重置到“$target”（--mixed）';
  }

  @override
  String bdResetHard(String source, String target) {
    return '将“$source”重置到“$target”（--hard）';
  }

  @override
  String bdCherryPick(String source, String target) {
    return '将“$target”拣选到“$source”上';
  }

  @override
  String bdMergeBody(String source, String target) {
    return '切换到“$target”，并将“$source”合并进来。';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return '切换到“$source”，并将其提交重放到“$target”上。';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return '将“$target”向前移到“$source”。不会产生新提交。';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return '将“$source”指向“$target”，但不切换过去。只有“$source”拥有的提交可能变得不可达；撤销可将其恢复。';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return '将“$source”移到“$target”。被丢下的提交中的更改将保持已暂存状态。';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return '将“$source”移到“$target”。被丢下的提交中的更改将保留在工作区中，处于未暂存状态。';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return '将“$source”移到“$target”，并丢弃被丢下的提交。未提交的工作会先被储藏。';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return '切换到“$source”，并在其之上应用提交“$target”。';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return '单击显示其最新提交 · 双击切换到 $branch';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return '单击显示其最新提交 · 双击检出 $name';
  }

  @override
  String get sbHasLocalBranch => '已有本地分支';

  @override
  String sbSwitchTo(String branch) {
    return '切换到 $branch';
  }

  @override
  String sbCheckOutNamed(String name) {
    return '检出 $name';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return '将 $name 合并到当前分支';
  }

  @override
  String sbResetToThis(String branch) {
    return '将 $branch 重置到此处';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return '要删除 $name 吗？';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return '该分支将在 $remote 上被删除。同名的本地分支会保留。此操作无法撤销。';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return '删除 $name…';
  }

  @override
  String sbFetchRemote(String remote) {
    return '获取 $remote';
  }

  @override
  String get sbPrune => '清理';

  @override
  String get sbCopyUrl => '复制 URL';

  @override
  String get sbEditRemoteTitle => '编辑远程';

  @override
  String get sbEditRemoteItem => '编辑远程…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return '要移除远程 $remote 吗？';
  }

  @override
  String get sbRemoveRemoteBody => '其远程跟踪分支也会一并移除。撤销可恢复该远程；再次获取即可找回这些分支。';

  @override
  String get sbRemove => '移除';

  @override
  String get sbRemoveRemoteItem => '移除远程…';

  @override
  String get sbPushTag => '推送标签';

  @override
  String get sbDeleteRemoteTag => '删除远程标签…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return '要删除 $remote 上的标签 $tag 吗？';
  }

  @override
  String get sbDeleteRemoteTagBody => '该标签将从远程移除。本地标签会保留，且此操作无法撤销。';

  @override
  String get sbCopyName => '复制名称';

  @override
  String sbCopyNamed(String name) {
    return '复制“$name”';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return '要删除标签 $tag 吗？';
  }

  @override
  String get sbDeleteTagBody => '该标签将在本地被移除。此操作可以撤销。';

  @override
  String get sbDeleteTag => '删除标签';

  @override
  String get sbRenameTagTitle => '重命名标签';

  @override
  String get sbCheckoutDetached => '检出（分离 HEAD）';

  @override
  String get sbCreateBranchFromTag => '从标签创建分支…';

  @override
  String sbDropStashTitle(String ref) {
    return '要删除 $ref 吗？';
  }

  @override
  String get sbDropStashBody => '该储藏将被删除。可通过“撤销”提示将其恢复。';

  @override
  String get sbDrop => '删除';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return '要移除 $name 吗？';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return '位于 $path 的子模块将被取消初始化并从 .gitmodules 中移除。此操作无法撤销。';
  }

  @override
  String get discard => '放弃';

  @override
  String get create => '创建';

  @override
  String get edit => '编辑';

  @override
  String get rename => '重命名';

  @override
  String get commonUnsavedChanges => '未保存的更改';

  @override
  String get commonFileChangedOnDisk => '文件已在磁盘上更改';

  @override
  String get commonOverwrite => '覆盖';

  @override
  String get diffDiscardEditsTitle => '要放弃编辑吗？';

  @override
  String diffDiscardEditsBody(String path) {
    return '您在此处输入的内容尚未写入 $path。';
  }

  @override
  String get diffSelectAll => '全选';

  @override
  String diffDiscardFileTitle(String path) {
    return '要放弃 $path 吗？';
  }

  @override
  String get diffDiscardFileBody => '这将删除该未跟踪文件。此操作可以撤销。';

  @override
  String get filesEditor => '编辑器';

  @override
  String filesClosePath(String path) {
    return '关闭 $path';
  }

  @override
  String get filesName => '名称';

  @override
  String get filesRenameTitle => '重命名';

  @override
  String get filesNewName => '新名称';

  @override
  String filesDeleteTitle(String name) {
    return '要删除 $name 吗？';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return '要放弃对 $name 的更改吗？';
  }

  @override
  String get filesRefresh => '刷新';

  @override
  String get filesCollapse => '折叠';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '同时删除 $count 个未跟踪文件',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => '要放弃此代码块吗？';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要放弃 $count 行吗？',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody => '这会从工作区中移除所选更改。此操作可以撤销。';

  @override
  String get bbOpenRepoFirst => '请先打开一个仓库';

  @override
  String get bbOperationRunning => '已有操作正在运行';

  @override
  String get bbNoRemote => '未配置远程';

  @override
  String bbUndoLabelled(String label) {
    return '撤销$label（⌘Z）';
  }

  @override
  String get bbUndo => '撤销（⌘Z）';

  @override
  String bbRedoLabelled(String label) {
    return '重做$label（⌘⇧Z）';
  }

  @override
  String get bbRedo => '重做（⌘⇧Z）';

  @override
  String get bbFetchOrigin => '获取 origin';

  @override
  String get bbFetchAllRemotes => '获取所有远程';

  @override
  String get bbPullAllRemotes => '拉取（所有远程）';

  @override
  String get bbPullFfOnly => '拉取（仅快进）';

  @override
  String get bbPullMerge => '拉取（合并）';

  @override
  String get bbForcePushTitle => '要强制推送吗？';

  @override
  String get bbForcePushBody =>
      '这会用您的本地历史覆盖远程分支（使用 --force-with-lease，如果远程发生了意外变动，仍会拒绝推送）。';

  @override
  String get bbForcePush => '强制推送';

  @override
  String get bbBranch => '分支';

  @override
  String get bbMerge => '合并';

  @override
  String get bbStash => '储藏';

  @override
  String get sbarNoProfile => '无配置文件';

  @override
  String get sbarNoRepository => '无仓库';

  @override
  String get sbarDark => '深色';

  @override
  String get sbarLight => '浅色';

  @override
  String sbarCancelBusy(String label) {
    return '取消$label';
  }

  @override
  String get tbComingLater => '将在后续版本中提供';

  @override
  String get tbTerminal => '终端';

  @override
  String get tbGlobalSearch => '全局搜索';

  @override
  String get tbCommandPalette => '命令面板';

  @override
  String get railExpand => '展开';

  @override
  String gaCheckoutBranch(String name) {
    return '检出：$name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return '跳转到：$sha  $message';
  }

  @override
  String get rmcMomentsAgo => '刚刚';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes 分钟前';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours 小时前';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days 天前';
  }

  @override
  String get rmcNotFetched => '此仓库尚未获取过。';

  @override
  String rmcLastFetched(String age) {
    return '上次获取于$age。';
  }

  @override
  String rmcMergeFrom(String remote) {
    return '要从 $remote 合并吗？';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source 是远程跟踪分支。它只与上次从 $remote 获取时一样新。';
  }

  @override
  String get rmcMergeAsIs => '按现状合并';

  @override
  String get rmcFetchAndMerge => '获取并合并';

  @override
  String get ropCreateBranchTitle => '创建分支';

  @override
  String get ropCurrentBranch => '当前分支';

  @override
  String ropMergeIntoTitle(String branch) {
    return '合并到 $branch';
  }

  @override
  String get ropCreateTagTitle => '创建标签';

  @override
  String get ropTagName => '标签名称';

  @override
  String get ropType => '类型';

  @override
  String get ropTagMessage => '标签信息';

  @override
  String get ropTagLightweight => '轻量';

  @override
  String get ropTagAnnotated => '附注';

  @override
  String get ropTagSign => '签名标签';

  @override
  String get ropTagSigningKey => '签名密钥';

  @override
  String get ropTagDefaultKey => '默认密钥';

  @override
  String get ropPushTitle => '推送';

  @override
  String get ropPushRemote => '远程';

  @override
  String get ropPushTags => '同时推送所有标签';

  @override
  String get ropPushNotes => '同时推送注释';

  @override
  String get ropPushForce => '强制（with lease）';

  @override
  String get ropPushNoRemotes => '此仓库没有远程。请先添加一个再推送。';

  @override
  String get ropStashChangesTitle => '储藏更改';

  @override
  String get ropBranchName => '分支名称';

  @override
  String get ropStartFrom => '起点';

  @override
  String get ropCheckoutAfterCreating => '创建后检出';

  @override
  String get ropNoOtherBranches => '没有其他可合并的分支。';

  @override
  String get ropBranchToMerge => '要合并的分支';

  @override
  String get ropMerge => '合并';

  @override
  String get ropSquash => '压缩（暂存，不提交）';

  @override
  String get ropNoCommit => '暂存合并结果，不提交';

  @override
  String get ropFavorLabel => '如果双方修改了相同的行';

  @override
  String get ropFavorAsk => '询问';

  @override
  String get ropFavorOurs => '我方';

  @override
  String get ropFavorTheirs => '对方';

  @override
  String get ropMessageOptional => '信息（可选）';

  @override
  String get ropOnlyStaged => '仅已暂存的更改';

  @override
  String get ropStash => '储藏';

  @override
  String ropMainlineRevertTitle(String sha) {
    return '还原合并 $sha';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return '拣选合并 $sha';
  }

  @override
  String get ropMainlineRevertBody =>
      '合并连接了两条历史线，因此 Git 需要知道保留哪一条。从另一个父提交引入的更改将被撤销。';

  @override
  String get ropMainlineCherryPickBody =>
      '合并没有单一的一组更改可供重放，因此 Git 需要一个父提交作为比较基准。从另一个父提交引入的更改将被应用。';

  @override
  String ropMainlineParent(int n) {
    return '父提交 $n';
  }

  @override
  String get ropMainlineParentFirst => '被合并入的分支';

  @override
  String get ropMainlineParentOther => '被合并的分支';

  @override
  String get shellPrevOpUnfinished => '之前的操作可能尚未完成';

  @override
  String get wtpChanges => '更改';

  @override
  String get wtpDiscardAll => '放弃所有更改';

  @override
  String get repoRefresh => '刷新';

  @override
  String get repoRefreshTooltip => '刷新（⌘R）';

  @override
  String get wtpUnstaged => '未暂存';

  @override
  String get wtpStageAll => '全部暂存';

  @override
  String get wtpStaged => '已暂存';

  @override
  String get wtpUnstageAll => '全部取消暂存';

  @override
  String wtpAbortTitle(String name) {
    return '要中止$name吗？';
  }

  @override
  String wtpAbortBody(String name) {
    return '已暂存的解决结果将被丢弃，仓库会回到$name开始之前的状态。';
  }

  @override
  String get wtpAbort => '中止';

  @override
  String wtpOpPausedBody(String name) {
    return '$name已暂停。请检查已暂存的文件，然后继续。';
  }

  @override
  String get wtpMergeOpenBody => '合并尚未完成。请检查已暂存的文件，然后提交。';

  @override
  String get wtpBreakPausedBody => '变基在 break 处暂停。您可以四处查看，按需提交或修补，然后继续。';

  @override
  String get wtpRewordRejectedBody =>
      '变基已暂停：某个提交的新信息被拒绝，通常是被提交钩子拒绝。请自行修改信息，或者继续以保留旧信息。';

  @override
  String get wtpSplitPausedBody =>
      '变基在一个待编辑的提交处暂停。拆分时，其更改会回到工作区并处于未暂存状态：按需分成任意多个部分暂存并提交，然后继续。';

  @override
  String wtpExecFailedBody(String command) {
    return 'exec 步骤 `$command` 失败。请修复问题并提交修复，然后继续 — 该命令不会再次运行。';
  }

  @override
  String get wtpShowOutput => '显示输出';

  @override
  String get wtpHideOutput => '隐藏输出';

  @override
  String wtpContinueOp(String name) {
    return '继续$name';
  }

  @override
  String get wtpTreeClean => '工作区干净';

  @override
  String get wtpNothingToCommit => '没有要提交的内容';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => '文件历史';

  @override
  String get wtpBlame => '追溯';

  @override
  String get rfvRestoreThisVersion => '恢复此版本';

  @override
  String get rfvRestoreParentVersion => '恢复此提交之前的版本';

  @override
  String get wtpDiscardChanges => '放弃更改';

  @override
  String get wtpFinishOpFirst => '请先完成当前操作';

  @override
  String get wtpFinishOpBody => '请在上方继续或中止该操作；在此处提交会导致序列中余下的部分无法完成。';

  @override
  String get wtpMessageEmpty => '提交信息为空';

  @override
  String get wtpNothingStaged => '没有已暂存的内容可提交';

  @override
  String get wtpCommitted => '已提交';

  @override
  String get wtpCommitFailed => '提交失败';

  @override
  String get wtpSummary => '摘要';

  @override
  String get wtpDescription => '描述';

  @override
  String get wtpCoauthorsHint => '共同作者：Name <email>, Name2 <email2>';

  @override
  String get wtpAmend => '修补';

  @override
  String get wtpSign => '签名';

  @override
  String get wtpTrailers => '尾注';

  @override
  String get wtpSignoff => 'Sign off';

  @override
  String get wtpSignoffTip => '为提交者身份添加 Signed-off-by 尾注';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => '撰写选项';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return '标题长度上限：$limit';
  }

  @override
  String get wtpEditTemplate => '信息模板…';

  @override
  String wtpWrapDescription(int width) {
    return '描述按 $width 列换行';
  }

  @override
  String get wtpRecentMessages => '最近的信息';

  @override
  String get wtpNoRecent => '无最近的信息';

  @override
  String get wtpScopeHint => 'scope';

  @override
  String get wtpTypeNone => '无类型';

  @override
  String get wtpBreaking => '破坏性变更';

  @override
  String get wtpBreakingTip => '用 ! 将标题标记为破坏性变更';

  @override
  String get wtpTemplateUntouched => '请先编辑模板';

  @override
  String get wtpTemplateUntouchedBody => '信息仍与模板完全相同。';

  @override
  String get wtpTemplateTitle => '信息模板';

  @override
  String wtpTemplateBody(String char) {
    return '作为此仓库中每条新提交信息的开头。以 $char 开头的行为提示，不会写入提交。留空则使用 Git 的 commit.template，或仓库根目录下的 .gitmessage。';
  }

  @override
  String get wtpTemplateClear => '清除';

  @override
  String get wtpCommit => '提交';

  @override
  String get wtpDiscardAllTitle => '要放弃所有更改吗？';

  @override
  String get wtpDiscardAllBody => '这会将每个已跟踪文件恢复到其已提交的状态，丢弃已暂存和未暂存的更改。此操作可以撤销。';

  @override
  String wtpDiscardFileTitle(String path) {
    return '要放弃对 $path 的更改吗？';
  }

  @override
  String get wtpDiscardFileBody => '这会将该文件恢复到其已提交的状态，丢弃已暂存和未暂存的更改。此操作可以撤销。';

  @override
  String get wtsWorktrees => '工作树';

  @override
  String get wtsNoWorktrees => '无工作树';

  @override
  String get wtsPruneMenu => '清理失效的工作树…';

  @override
  String wtsLockTitle(String name) {
    return '锁定 $name';
  }

  @override
  String get wtsReasonOptional => '原因（可选）';

  @override
  String get wtsLock => '锁定';

  @override
  String get wtsLocked => '已锁定';

  @override
  String get wtsPrunable => '可清理';

  @override
  String get wtsOpenInTab => '在标签页中打开';

  @override
  String get wtsRevealInFinder => '在访达中显示';

  @override
  String get wtsMoveMenu => '移动…';

  @override
  String get wtsUnlock => '解锁';

  @override
  String get wtsLockMenu => '锁定…';

  @override
  String get wtsRemoveMenu => '移除…';

  @override
  String get cdCommit => '提交';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => '作者';

  @override
  String get cdDate => '日期';

  @override
  String get cdTagger => '标签创建者';

  @override
  String get cdTagUnreadable => '无法读取此标签';

  @override
  String get cdParent => '父提交';

  @override
  String get cdCoauthored => '共同作者';

  @override
  String get cdChangedFiles => '更改的文件';

  @override
  String get cdCouldNotRead => '无法读取更改';

  @override
  String get cdNoChanges => '无更改';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => '比较';

  @override
  String get cmpSwap => '交换两侧';

  @override
  String get cmpNoDifferences => '无差异';

  @override
  String get cmpCouldNotRead => '无法读取比较结果';

  @override
  String get asdTitle => '添加子模块';

  @override
  String get asdRepoUrl => '仓库 URL';

  @override
  String get asdPath => '路径';

  @override
  String get asdPathHint => '此仓库中的文件夹';

  @override
  String get asdBranchOptional => '分支（可选）';

  @override
  String get asdBranchHint => '跟踪某个分支';

  @override
  String get rdName => '名称';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return '要将 $branch 重置到 $target 吗？';
  }

  @override
  String bsResetBody(String branch, String target) {
    return '这会将本地 $branch 移到 $target，丢弃所有不在远程上的提交。未提交的更改会被储藏（可撤销）。';
  }

  @override
  String get bsResetAndSwitch => '重置并切换';

  @override
  String get wvChanges => '更改';

  @override
  String get wvChangesSub => '工作区 · 暂存 · 提交';

  @override
  String get rdlgCloneTitle => '克隆仓库';

  @override
  String get rdlgCreateTitle => '创建仓库';

  @override
  String get rdlgFolderName => '文件夹名称';

  @override
  String get rdlgFolderHint => '根据 URL 生成';

  @override
  String get rdlgDestFolder => '目标文件夹';

  @override
  String get rdlgCloning => '正在克隆…';

  @override
  String get rdlgClone => '克隆';

  @override
  String get rdlgRepoName => '仓库名称';

  @override
  String get rdlgParentFolder => '父文件夹';

  @override
  String get rdlgDefaultBranch => '默认分支';

  @override
  String get rdlgInitReadme => '使用 README.md 初始化';

  @override
  String get rdlgAddGitignore => '添加空的 .gitignore';

  @override
  String get rdlgCreating => '正在创建…';

  @override
  String get rdlgChooseFolder => '选择文件夹…';

  @override
  String get rdlgBrowse => '浏览';

  @override
  String get welTitle => '欢迎使用 Mergelio';

  @override
  String get welSubtitle => '免费的可视化 Git 客户端。开始使用：';

  @override
  String get welCloneSub => '从 URL（HTTPS/SSH）克隆到文件夹';

  @override
  String get welCreateSub => '包含 README/.gitignore 的新本地仓库';

  @override
  String get welOpenTitle => '打开仓库';

  @override
  String get welOpenSub => '选择包含 .git 的现有文件夹';

  @override
  String get welUnpin => '取消固定';

  @override
  String get welPin => '固定';

  @override
  String get welRemoveRecent => '从最近使用中移除';

  @override
  String get welNotARepo => '不是 Git 仓库';

  @override
  String get welGitUnavailable => 'Git 无法运行';

  @override
  String get gvSearchCommits => '搜索提交…';

  @override
  String get gvAuthorFilter => '作者…';

  @override
  String get gvPrevMatch => '上一个（⇧N）';

  @override
  String get gvNextMatch => '下一个（N）';

  @override
  String get gvCloseSearch => '关闭（Esc）';

  @override
  String get gvColumns => '列';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未提交的更改 · $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => '无法变基到此提交';

  @override
  String gvCannotRebaseBody(String sha) {
    return '$sha 之上的提交中包含合并，变基会将其展平。';
  }

  @override
  String get gvNothingToRebaseTitle => '没有需要变基的内容';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha 已是此分支的一部分，该计划不会改变任何内容。';
  }

  @override
  String gvResetTitle(String sha) {
    return '要重置到 $sha 吗？';
  }

  @override
  String get gvResetBody => '将当前分支移到此提交，并丢弃所有未提交的更改。此操作无法从磁盘撤销。';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return '要重置到 $sha 吗？';
  }

  @override
  String get gvResetMixedBody => '将当前分支移到此提交，并将更改作为未暂存的编辑保留在工作区中。此操作可以撤销。';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => '分支';

  @override
  String get cpTypeCommand => '输入命令…';

  @override
  String get termClose => '关闭终端（⌘`）';

  @override
  String get fiHistory => '历史记录';

  @override
  String get fiCouldNotLoad => '无法加载历史记录';

  @override
  String get fiCouldNotBlame => '无法追溯此文件';

  @override
  String get forgePullRequests => '拉取请求';

  @override
  String get forgeNoPullRequests => '没有打开的拉取请求';

  @override
  String get forgeMergeRequests => '合并请求';

  @override
  String get forgeNoMergeRequests => '没有打开的合并请求';

  @override
  String get forgeIssues => '议题';

  @override
  String get forgeNoIssues => '没有打开的议题';

  @override
  String get forgeRefresh => '刷新';

  @override
  String get forgeCouldNotOpenPr => '无法在浏览器中打开该拉取请求';

  @override
  String get forgeCouldNotOpenMr => '无法在浏览器中打开该合并请求';

  @override
  String get forgeCouldNotOpenIssue => '无法在浏览器中打开该议题';

  @override
  String get forgeOpenInBrowser => '在浏览器中打开';

  @override
  String forgeCheckoutLocally(String branch) {
    return '在本地检出为 $branch';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return '更新 $branch';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return '要替换 $branch 吗？';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch 有 $count 个该请求已不再包含的提交 — 该请求被强制推送或变基过，或者这些提交是在本地创建的。替换会将 $branch 移到该请求的最新提交。撤销可将其恢复。',
      one:
          '$branch 有 1 个该请求已不再包含的提交 — 该请求被强制推送或变基过，或者该提交是在本地创建的。替换会将 $branch 移到该请求的最新提交。撤销可将其恢复。',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => '替换';

  @override
  String get forgeCreatePr => '创建拉取请求…';

  @override
  String get forgeCreateMr => '创建合并请求…';

  @override
  String get forgeCouldNotOpenNewPr => '无法在浏览器中打开新建拉取请求页面';

  @override
  String get forgeCouldNotOpenNewMr => '无法在浏览器中打开新建合并请求页面';

  @override
  String forgePushBeforePr(String branch) {
    return '请先将 $branch 推送到 origin，再创建拉取请求。';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return '请先将 $branch 推送到 origin，再创建合并请求。';
  }

  @override
  String get forgeConnectHint => '没有令牌时：不会自动刷新，每小时 60 个请求。请在“偏好设置 → 凭据”中连接。';

  @override
  String get forgeConnectHintGitlab =>
      '没有令牌时：不会自动刷新，且共享较低的速率限制。请在“偏好设置 → 凭据”中连接。';

  @override
  String get forgeConnectHintSelfHosted =>
      '没有令牌时：不会自动刷新，且只能使用此服务器允许匿名调用者使用的内容。请在“偏好设置 → 凭据”中连接。';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge 拒绝了已保存的令牌。请在偏好设置中重新连接。';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return '已达到 $forge 请求上限。将于 $time 重置。';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return '已达到 $forge 请求上限。请稍后重试。';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return '当前 $forge 令牌无法访问此仓库。';
  }

  @override
  String forgeErrOffline(String forge) {
    return '无法连接到 $forge。';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge 返回了错误（$status）。';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge 发送了此版本无法读取的响应。';
  }

  @override
  String forgeAccountTitle(String forge) {
    return '$forge 账户';
  }

  @override
  String get forgeAccountConnected => '已连接';

  @override
  String get forgeAccountNotConnected => '未连接';

  @override
  String get forgeTokenLabel => '个人访问令牌';

  @override
  String get forgeConnect => '连接';

  @override
  String get forgeDisconnect => '断开连接';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge 拒绝了该令牌。';
  }

  @override
  String forgeTokenSaved(String forge) {
    return '已连接到 $forge。';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge 接受了该令牌，但此系统上没有任何程序保存它。请设置 Git 凭据助手后重试。';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return '已移除 $forge 令牌。';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return '无法移除 $forge 令牌。它可能仍由 Git 的凭据助手保存着。';
  }

  @override
  String get forgeRateBenefit =>
      '没有令牌时，GitHub 每小时允许 60 个请求；有令牌时为 5,000 个。打开一个仓库大约消耗 23 个：每个列表一个请求，每个拉取请求的检查两个，仓库本身一个。';

  @override
  String get forgeRateBenefitGitlab =>
      '没有令牌时，对 GitLab 的请求与所有其他匿名调用者共享一个较低的速率限制。连接后，上限会提升为您自己账户的上限。';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return '本小时剩余 $remaining / $limit 个请求。';
  }

  @override
  String get forgeRefreshInterval => '拉取请求和合并请求的刷新间隔';

  @override
  String get forgeAccountsHeading => '代码托管平台账户';

  @override
  String get forgeAddAccount => '添加账户…';

  @override
  String get forgeNoAccounts =>
      '尚无账户。令牌可提高平台的请求上限并开启自动刷新。自托管的 GitHub Enterprise 或 GitLab 服务器必须先在此处添加，才能识别其仓库。';

  @override
  String get forgeAddAccountTitle => '添加代码托管平台账户';

  @override
  String forgeTokenForTitle(String server) {
    return '$server 的令牌';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => '自管理 GitLab';

  @override
  String get forgeServerUrlLabel => '服务器 URL';

  @override
  String get forgeUrlInvalid => '请输入服务器地址，例如 https://git.example.com。';

  @override
  String get forgeUrlNotHttps => '仅支持 https：通过 http 传输时，令牌将以未加密的形式传输。';

  @override
  String get forgeUrlHasPath => '暂不支持位于子路径下的服务器。请只输入主机名，如有端口请一并输入。';

  @override
  String get forgeUrlIsCloud => '这是公共服务。请改为在上方选择它。';

  @override
  String get forgeConnectAccount => '连接…';

  @override
  String get forgeReplaceToken => '替换令牌…';

  @override
  String get forgeRemoveServer => '移除';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return '无法移除为 $server 存储的令牌，因此未做任何更改。请重试，或先移除 $server。';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return '仍要移除 $server 吗？';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio 无法从您的 Git 凭据助手中移除 $server 的令牌。如果现在移除该服务器，令牌可能仍会留在那里，您需要使用凭据助手自己的工具将其删除。';
  }

  @override
  String get forgeRemoveAnyway => '仍然移除';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '已移除 $server。其令牌可能仍在您的凭据助手中。';
  }

  @override
  String forgeServerRemoved(String server) {
    return '已移除 $server。';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · 第 $line 行';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · 第 $range 行';
  }

  @override
  String get lhLineHistory => '行历史';

  @override
  String get lhCouldNotLoad => '无法加载行历史';

  @override
  String get lhNoChanges => '没有提交更改过这些行';

  @override
  String get ftvFlatList => '以平铺列表显示';

  @override
  String get ftvGroupByFolder => '按文件夹分组';

  @override
  String get confirmAction => '确认';

  @override
  String get pfScCommandPalette => '命令面板';

  @override
  String get pfScSearchCommits => '搜索提交';

  @override
  String get pfScNextPrevMatch => '下一个 / 上一个搜索匹配项';

  @override
  String get pfScPrevNextConflict => '上一个 / 下一个冲突（合并工具）';

  @override
  String get pfScCommit => '提交（在撰写区中）';

  @override
  String get pfScCreateBranch => '创建分支';

  @override
  String get pfScRefresh => '刷新仓库';

  @override
  String get pfScCollapsePanel => '折叠左侧面板';

  @override
  String get pfScToggleTerminal => '切换终端';

  @override
  String get pfScZoom => '放大 / 缩小';

  @override
  String get pfScResetZoom => '重置缩放';

  @override
  String get pfScUndo => '撤销上一个操作';

  @override
  String get pfScRedo => '重做';

  @override
  String get pfScPreferences => '偏好设置';

  @override
  String get pfScCloseDialog => '关闭对话框 / 取消';

  @override
  String get pfGenerateSshKey => '生成 SSH 密钥';

  @override
  String pfAddPassphraseHint(String name) {
    return '运行 ssh-keygen -p -f ~/.ssh/$name 来添加密码短语。';
  }

  @override
  String get pfGenerateFailed => '生成失败';

  @override
  String get pfAuthentication => '身份验证';

  @override
  String get pfAuthBody =>
      'HTTPS 远程使用系统的 Git 凭据助手；SSH 远程使用您的 SSH 代理和密钥。Mergelio 从不存储或读取您的密码或私钥 — 此处仅列出公钥。';

  @override
  String get pfSshKeys => 'SSH 密钥';

  @override
  String get pfGenerateKeyMenu => '生成密钥…';

  @override
  String get pfNoSshKeys => '在 ~/.ssh 中未找到 SSH 密钥';

  @override
  String get pfCopyPublicKey => '复制公钥';

  @override
  String get pfPublicKeyCopied => '已复制公钥';

  @override
  String get pfThemeJsonCopied => '已复制主题 JSON';

  @override
  String get pfImportTheme => '导入主题';

  @override
  String get pfPasteThemeJson => '粘贴主题 JSON';

  @override
  String get pfInvalidThemeJson => '主题 JSON 无效';

  @override
  String pfThemeApplied(String name) {
    return '已应用“$name”';
  }

  @override
  String get pfSaveTheme => '保存主题';

  @override
  String get pfThemeName => '主题名称';

  @override
  String pfThemeSaved(String name) {
    return '已保存“$name”';
  }

  @override
  String get pfCustomColour => '自定义颜色';

  @override
  String get pfHexHint => '十六进制（例如 #6E7BFF）';

  @override
  String lgCouldNotOpen(String error) {
    return '无法打开日志文件夹：$error';
  }

  @override
  String get lgDiagnosticLogs => '诊断日志';

  @override
  String get lgNotActive => '文件日志未启用';

  @override
  String get lgReveal => '显示';

  @override
  String get pdEmpty => '尚无配置文件。添加一个以设置您的提交身份。';

  @override
  String get pdUse => '使用';

  @override
  String pdDeleteTitle(String label) {
    return '要删除配置文件 $label 吗？';
  }

  @override
  String get pdDeleteBody => '该配置文件将被移除。它在钥匙串中引用的任何密钥都不会受影响。';

  @override
  String get pdAddProfile => '添加配置文件';

  @override
  String get pfmNew => '新建配置文件';

  @override
  String get pfmEdit => '编辑配置文件';

  @override
  String get pfmProfileName => '配置文件名称';

  @override
  String get pfmProfileNameHint => '工作、个人…';

  @override
  String get pfmDeveloperName => '开发者姓名';

  @override
  String get pfmDeveloperNameHint => '您在提交中的姓名';

  @override
  String get pfmEmail => '邮箱';

  @override
  String get fpTitle => '创建您的第一个配置文件';

  @override
  String get fpBody => '每个分组和仓库都属于一个配置文件。之后切换配置文件时，只会显示该配置文件的内容。';

  @override
  String get fpCreateProfile => '创建配置文件';

  @override
  String get mtCurrent => '当前';

  @override
  String mtCurrentNamed(String into) {
    return '当前 — $into';
  }

  @override
  String get mtIncoming => '传入';

  @override
  String mtIncomingNamed(String branch) {
    return '传入 — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ 需要检查';

  @override
  String get mtResolved => '✓ 已解决';

  @override
  String get mtBothAccepted => '已接受双方 ⚠ 需要检查';

  @override
  String get mtAcceptBoth => '接受双方';

  @override
  String get mtResult => '结果';

  @override
  String get mtUseEdit => '使用编辑内容';

  @override
  String get mtAccept => '接受';

  @override
  String get mtKeepMine => '保留我方';

  @override
  String get mtKeepTheirs => '保留对方';

  @override
  String get mtDeleteFile => '删除文件';

  @override
  String get mtBinaryConflict => '二进制文件 — Git 无法合并其内容。请保留其中一个版本。';

  @override
  String get mtSubmoduleConflict => '子模块 — 两个分支将其指向了不同的提交。请保留其中一个。';

  @override
  String get mtDeletedByUs => '在此分支上被删除，在传入分支上被更改。';

  @override
  String get mtDeletedByThem => '在此分支上被更改，在传入分支上被删除。';

  @override
  String get mtAddedByUs => '仅在此分支上添加。';

  @override
  String get mtAddedByThem => '仅由传入分支添加。';

  @override
  String get mtBothDeleted => '在两个分支上均被删除。';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个冲突',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return '第 $current 个冲突，共 $total 个';
  }

  @override
  String get mtPrevConflict => '上一个冲突（⌥↑）';

  @override
  String get mtNextConflict => '下一个冲突（⌥↓）';

  @override
  String get rbPick => '保持此提交不变';

  @override
  String get rbReword => '保留此提交，修改其提交信息';

  @override
  String get rbSquash => '合并到上方的提交，保留两者的提交信息';

  @override
  String get rbFixup => '合并到上方的提交，丢弃其提交信息';

  @override
  String get rbDrop => '完全移除此提交';

  @override
  String get rbExec => '在此处运行 shell 命令；如果失败，变基将暂停';

  @override
  String get rbBreak => '在此暂停，以便查看或修补，然后继续';

  @override
  String get rbEdit => '在此提交处停下，以便将其拆分为多个提交';

  @override
  String get rbPresetAsIs => '按原样移动提交';

  @override
  String get rbPresetSquashAll => '压缩为一个提交';

  @override
  String get rbPresetSquashKeepFirst => '压缩，保留第一条提交信息';

  @override
  String rbSummaryAsIs(int count) {
    return '在新基点上重放全部 $count 个提交。历史保持原有形态。';
  }

  @override
  String rbSummarySquashAll(int count) {
    return '将全部 $count 个提交合并为一个；所有提交信息依次保留。';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return '将全部 $count 个提交合并为一个；只保留第一条提交信息。';
  }

  @override
  String get rbTitle => '交互式变基';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个提交',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个提交变基到 $onto',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => '开始变基';

  @override
  String get rbNeedsTwo => '至少需要 2 个提交。';

  @override
  String get rbCustomize => '逐个提交自定义';

  @override
  String get rbCustomizeHint => '为每个提交选择操作，或拖动以重新排序。';

  @override
  String get rbAutosquash => '将 fixup 提交并入其目标提交';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '找到 $count 个 fixup!/squash! 提交 — 每个都会移到其指定的提交之下。',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ 并入 $target';
  }

  @override
  String get rbUpdateRefs => '同时移动堆叠的分支';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches 指向这些提交，将随之移动。';
  }

  @override
  String get rbAddExec => '添加 exec 步骤';

  @override
  String get rbAddBreak => '添加 break';

  @override
  String get rbExecFieldHint => 'Shell 命令，例如 flutter test';

  @override
  String get rbRemoveStep => '移除步骤';

  @override
  String get rbExecConfirmTitle => '要运行这些命令吗？';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这 $count 条命令会在提交之间于仓库中按原样运行。如果有一条失败，变基将在该处暂停。',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => '运行变基';

  @override
  String get dlgEditCommitMessage => '编辑提交信息';

  @override
  String dlgUnsavedOne(String path) {
    return '$path 有尚未写入磁盘的更改。';
  }

  @override
  String get dlgUnsavedMany => '以下文件有尚未写入磁盘的更改：';

  @override
  String fteConflictBody(String name) {
    return '在此处打开 $name 期间，有其他程序写入了该文件。保存会用此处的文本替换那些更改。';
  }

  @override
  String get fteCouldNotOpen => '无法打开此文件';

  @override
  String get fteNoResults => '无结果';

  @override
  String get fteFind => '查找';

  @override
  String get fteReplaceWith => '替换为';

  @override
  String get fteMatchCase => '区分大小写';

  @override
  String get ftePreviousMatch => '上一个匹配项';

  @override
  String get fteNextMatch => '下一个匹配项';

  @override
  String get fteReplaceThis => '替换此匹配项';

  @override
  String get fteReplaceAll => '全部替换';

  @override
  String get diffEditingWorkingTree => '正在编辑工作区 — 保存的更改保持未暂存';

  @override
  String get diffStageSelectedLines => '暂存所选行';

  @override
  String get diffUnstageSelectedLines => '取消暂存所选行';

  @override
  String get diffDiscardSelectedLines => '放弃所选行';

  @override
  String diffUnsavedBody(String path) {
    return '您在 $path 中输入的内容尚未写入工作区。';
  }

  @override
  String get diffUncommittedWorkingTree => '未提交的更改 · 工作区';

  @override
  String get diffStageFile => '暂存文件';

  @override
  String get diffUnstageFile => '取消暂存文件';

  @override
  String get diffShowWholeFile => '显示整个文件';

  @override
  String get diffOptions => '差异选项';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行',
    );
    return '上下文：$_temp0';
  }

  @override
  String get diffWhitespaceShow => '显示空白';

  @override
  String get diffWhitespaceIgnoreChange => '忽略空白变化';

  @override
  String get diffWhitespaceIgnoreAll => '忽略所有空白';

  @override
  String get diffWhitespaceNotice => '空白已隐藏，因此无法在此暂存或放弃代码块和行。显示空白后即可使用。';

  @override
  String get diffWhitespaceOnly => '仅空白有变化';

  @override
  String get diffMoreActions => '更多操作';

  @override
  String get diffViewInline => '内联';

  @override
  String get diffViewSplit => '并排';

  @override
  String get diffCouldNotLoad => '无法加载差异';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => '使用 Git LFS 存储';

  @override
  String get lfsCardModified => 'LFS 对象';

  @override
  String get lfsCardAdded => '新增的 LFS 对象';

  @override
  String get lfsCardDeleted => '删除的 LFS 对象';

  @override
  String get lfsCardMovedIn => '已移入 LFS';

  @override
  String get lfsCardMovedOut => '已移出 LFS';

  @override
  String get lfsDownloaded => '已下载';

  @override
  String get lfsNotDownloaded => '未下载';

  @override
  String get lfsToolMissing => '未安装 git-lfs — 文件显示为指针';

  @override
  String get lfsMismatch => '由 LFS 跟踪，但以普通 blob 存储';

  @override
  String get lfsShowTextDiff => '显示文本差异';

  @override
  String get lfsBannerText =>
      '此仓库使用 Git LFS 存储文件，但未安装 git-lfs。在您安装之前，文件将显示为指针。';

  @override
  String get lfsBannerDismiss => '忽略';

  @override
  String get lfsInstallHomebrew =>
      '使用 `brew install git-lfs` 安装，然后运行 `git lfs install`。';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows 已包含它 — 重新安装时勾选 Git LFS，然后运行 `git lfs install`。';

  @override
  String get lfsInstallPackageManager =>
      '使用您的包管理器安装 git-lfs，然后运行 `git lfs install`。';

  @override
  String get lfsOpPull => '拉取 LFS 文件';

  @override
  String get lfsOpFetchAll => '获取所有 LFS 对象';

  @override
  String get lfsOpPrune => '清理 LFS 对象…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个 LFS 文件尚未下载',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => '下载';

  @override
  String get lfsNoRemote => '没有可供下载的远程';

  @override
  String get lfsDownloadUnsafePath => '无法单独下载此文件名的文件 — 请使用“拉取 LFS 文件”。';

  @override
  String get lfsPruneNothing => '没有需要清理的内容';

  @override
  String get lfsPruneUnreadable => '无法预览清理结果';

  @override
  String get lfsPruneTitle => '清理 LFS 对象';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要移除 $count 个已下载的 LFS 对象吗？',
    );
    return '$_temp0最近的提交不需要它们，之后可以重新下载。';
  }

  @override
  String get lfsPruneConfirm => '清理';

  @override
  String lfsTrackExtension(String pattern) {
    return '使用 LFS 跟踪 $pattern';
  }

  @override
  String get lfsTrackFile => '使用 LFS 跟踪此文件';

  @override
  String get lfsUntrack => '停止使用 LFS 跟踪…';

  @override
  String get lfsUntrackTitle => '停止使用 LFS 跟踪';

  @override
  String get lfsUntrackBody =>
      '选择要从 .gitattributes 中移除的模式。已存储在 LFS 中的文件会保留在那里。';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个已提交的文件匹配，但不在 LFS 中',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => '转换…';

  @override
  String get lfsConvertTitle => '将文件转换为 LFS';

  @override
  String get lfsConvertBody =>
      '这会将这些文件暂存为 LFS 指针，同时暂存使其成为指针的 .gitattributes 更改，其中包括您在这些文件中所做的任何编辑。不会提交任何内容。';

  @override
  String lfsConvertMore(int count) {
    return '以及另外 $count 个';
  }

  @override
  String get lfsConvertConfirm => '暂存为 LFS';

  @override
  String get lfsPushHookTitle => '未安装 LFS 钩子';

  @override
  String get lfsPushHookBody => '此仓库使用 Git LFS 存储文件，但从这里推送只会上传指针 — 未安装 LFS 钩子。';

  @override
  String get lfsPushInstallAndPush => '安装 LFS 钩子并推送';

  @override
  String get lfsPushHookNotRunnable =>
      'pre-push 钩子存在，但由于该文件不可执行，Git 不会运行它。未推送任何内容。';

  @override
  String get lfsLockChipYou => '您';

  @override
  String lfsLockTooltip(String owner, String age) {
    return '被 $owner 锁定 · $age';
  }

  @override
  String get lfsLockFile => '锁定文件';

  @override
  String get lfsUnlockFile => '解锁文件';

  @override
  String get lfsForceUnlock => '强制解锁…';

  @override
  String get lfsForceUnlockTitle => '解除他人的锁';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return '被 $owner 锁定（$age）。解除锁定并不能阻止对方推送其更改，而且对方可能会丢失工作成果。';
  }

  @override
  String get lfsForceUnlockConfirm => '解除锁定';

  @override
  String get lfsLocksSection => '锁';

  @override
  String get lfsLocksYours => '我的';

  @override
  String get lfsLocksOthers => '他人的';

  @override
  String get lfsLocksRefresh => '刷新';

  @override
  String get lfsLocksStale => '无法刷新锁 — 显示最后已知的列表';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '以及另外 $count 个',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '以及另外 $count+ 个',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return '被 $owner 锁定';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return '被 $owner 锁定。解除锁定并不能阻止对方推送其更改，而且对方可能会丢失工作成果。';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return '上次刷新：$age';
  }

  @override
  String get lfsLocksUnsupported => '此仓库的服务器不支持文件锁。';

  @override
  String get lfsPushLockedTitle => '文件已被他人锁定';

  @override
  String get lfsPushLockedBody => '这些文件已被他人锁定。推送对它们的更改可能会覆盖对方的工作。';

  @override
  String get lfsPushAnyway => '仍然推送';

  @override
  String get lfsPushToolTitle => '未安装 git-lfs';

  @override
  String get lfsPushToolBody =>
      '此仓库使用 Git LFS 存储文件。在没有 git-lfs 的情况下推送，只会上传指针而不包含其内容。';

  @override
  String get diffCouldNotStage => '无法暂存';

  @override
  String get diffCouldNotUnstage => '无法取消暂存';

  @override
  String get diffCouldNotDiscard => '无法放弃';

  @override
  String get diffStageHunk => '暂存代码块';

  @override
  String get diffUnstageHunk => '取消暂存代码块';

  @override
  String get diffDiscardHunk => '放弃代码块';

  @override
  String get diffUnstagedLabel => '未暂存';

  @override
  String get diffStagedLabel => '已暂存';

  @override
  String get fepOpenAFile => '打开文件以进行编辑';

  @override
  String get fepDeletedOnDisk => '已在磁盘上删除 — 保存已禁用';

  @override
  String get pnpNewFileMenu => '新建文件…';

  @override
  String get pnpNewFolderMenu => '新建文件夹…';

  @override
  String get pnpRenameMenu => '重命名…';

  @override
  String get pnpDeleteMenu => '删除…';

  @override
  String get pnpStage => '暂存';

  @override
  String get pnpUnstage => '取消暂存';

  @override
  String get pnpDiscardMenu => '放弃更改…';

  @override
  String get pnpShowHistory => '显示历史记录';

  @override
  String get pnpRevealInFinder => '在访达中显示';

  @override
  String get pnpShowInExplorer => '在资源管理器中显示';

  @override
  String get pnpOpenContainingFolder => '打开所在文件夹';

  @override
  String get pnpNewFile => '新建文件';

  @override
  String get pnpNewFolder => '新建文件夹';

  @override
  String get pnpDeleteFolderBody => '该文件夹及其中的所有内容将从磁盘中移除，而不仅仅是从 Git 中移除。';

  @override
  String get pnpDeleteFileBody => '该文件将从磁盘中移除，而不仅仅是从 Git 中移除。';

  @override
  String get pnpDiscardUntrackedBody => '该文件未被跟踪，因此放弃会将其删除。';

  @override
  String get pnpDiscardTrackedBody => '该文件将恢复到上次提交时的状态。';

  @override
  String get pnpCouldNotOpenFileManager => '无法打开文件管理器';

  @override
  String get pnpOperationFailed => '操作失败';

  @override
  String pnpMore(int count) {
    return '…还有 $count 个';
  }

  @override
  String get pnpProject => '项目';

  @override
  String get pnpShowIgnored => '显示已忽略的文件';

  @override
  String get pnpHideIgnored => '隐藏已忽略的文件';

  @override
  String get prefsTabUpdates => '更新';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version 现已推出';
  }

  @override
  String get updateBannerDownloading => '正在下载更新…';

  @override
  String get updateBannerReady => '更新已可安装';

  @override
  String get updateActionDownload => '下载';

  @override
  String get updateActionInstall => '安装并重新启动';

  @override
  String get updateActionNotes => '发行说明';

  @override
  String get updateActionSkip => '跳过此版本';

  @override
  String get updateActionLater => '稍后';

  @override
  String get updateBlockedBusy => '正在等待当前操作完成';

  @override
  String get updateManualNone => 'Mergelio 已是最新版本';

  @override
  String get updateManualFailed => '无法检查更新';

  @override
  String get updateLinuxHint => '请通过您的包管理器安装';

  @override
  String get updateConsentTitle => '要检查更新吗？';

  @override
  String get updateConsentBody =>
      'Mergelio 可以每天在 GitHub 上检查一次新版本。不会发送任何账户、标识符或有关您仓库的信息。';

  @override
  String get updateConsentYes => '检查更新';

  @override
  String get updateConsentNo => '不检查';

  @override
  String updatePrefsCurrent(String version) {
    return '当前版本：$version';
  }

  @override
  String get updatePrefsAuto => '自动检查更新';

  @override
  String get updatePrefsCheckNow => '立即检查';

  @override
  String updatePrefsLastCheck(String when) {
    return '上次检查：$when';
  }

  @override
  String get updatePrefsNever => '从未';

  @override
  String get askpassTitle => '需要身份验证';

  @override
  String get askpassFallback => '请输入您的凭据';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => '是';

  @override
  String get askpassNo => '否';

  @override
  String get forgeAgoNow => '刚刚';

  @override
  String forgeAgoMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n 小时';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n 天';
  }

  @override
  String get bisectAwaitingGood => '正在二分查找。请标记一个您确定是好的提交。';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩余 $count 个修订',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约 $count 步',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return '正在测试 $sha';
  }

  @override
  String get bisectGood => '好';

  @override
  String get bisectBad => '坏';

  @override
  String get bisectSkip => '跳过';

  @override
  String get bisectReset => '重置二分查找';

  @override
  String get bisectLog => '日志';

  @override
  String get bisectLogFailed => '无法读取二分查找日志。';

  @override
  String get bisectLogEmpty => '尚未记录任何判定。';

  @override
  String get bisectFirstBadTitle => '第一个坏提交';

  @override
  String get bisectJumpToCommit => '跳转到提交';

  @override
  String get bisectCopySha => '复制 SHA';

  @override
  String get bisectCopyFixup => '复制 fixup!';

  @override
  String get bisectRevertCommit => '还原此提交';

  @override
  String get bisectRevertNotLoaded => '此提交不在已加载的历史中。请滚动图表加载它，然后从其所在行还原。';

  @override
  String get bisectPillGood => '好';

  @override
  String get bisectPillBad => '坏';

  @override
  String get bisectPillSkip => '跳过';

  @override
  String get bisectMenuStart => '从此处开始二分查找';

  @override
  String get bisectMenuGood => '标记为好';

  @override
  String get bisectMenuBad => '标记为坏';

  @override
  String get bisectMenuSkip => '跳过此提交';

  @override
  String get bisectQuitTitle => '二分查找正在进行';

  @override
  String get bisectQuitBody => '退出或关闭此仓库会使其停留在分离的 HEAD 上。要先重置二分查找吗？';

  @override
  String get bisectQuitAnyway => '仍然继续';

  @override
  String get bisectNoMarks => '正在二分查找。请标记一个坏提交以开始。';

  @override
  String get bisectUnreadable => '无法读取二分查找状态';

  @override
  String get bisectRun => '运行命令…';

  @override
  String get bisectRunTitle => '运行命令进行二分查找';

  @override
  String get bisectRunHint => '用于测试每个提交的命令';

  @override
  String get bisectRunWillExecute => '将运行：';

  @override
  String get bisectRunTreeWarning => '修改已跟踪文件的命令会导致运行中断。';

  @override
  String get bisectRunStart => '运行';

  @override
  String bisectRunning(String command) {
    return '正在运行 $command';
  }

  @override
  String get bisectRunExhausted => '所有剩余的提交都被跳过，因此 Git 无法进一步缩小范围。';

  @override
  String get bisectRunUnrunnable => '无法运行您的命令。请检查它是否存在且可执行。';

  @override
  String get bisectRunTreeDirtied => '您的命令修改了已跟踪文件，因此 Git 无法检出下一个提交。';

  @override
  String get bisectRunCancelled => '运行已取消。已记录的标记会保留。';

  @override
  String get mntTitle => '仓库维护';

  @override
  String get mntPaletteOpen => '仓库维护…';

  @override
  String get bcTitle => '清理分支';

  @override
  String get bcOpen => '清理分支…';

  @override
  String get mntStorage => '存储';

  @override
  String mntStorageTotal(String size) {
    return 'Git 数据：$size';
  }

  @override
  String get mntPacks => '包';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个包',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => '松散对象';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个对象',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'LFS 对象';

  @override
  String get mntOther => '其他 Git 数据';

  @override
  String get mntStorageNote => '不计入工作区中的文件。';

  @override
  String mntReadFailed(String error) {
    return '无法读取：$error';
  }

  @override
  String get mntBlobs => '历史中最大的文件';

  @override
  String get mntBlobsIntro => '扫描仓库历史中的每个对象。对于大型仓库，这可能需要几分钟。';

  @override
  String get mntScan => '扫描';

  @override
  String get mntRescan => '重新扫描';

  @override
  String get mntScanning => '正在扫描历史…';

  @override
  String mntScannedAt(String when) {
    return '扫描于$when';
  }

  @override
  String get mntScanStale => '已过时：自此次扫描以来，分支或标签已发生移动';

  @override
  String mntScanFailed(String error) {
    return '扫描失败：$error';
  }

  @override
  String get mntNoBlobs => '历史中没有文件。';

  @override
  String get mntNoPath => '（无路径）';

  @override
  String get mntNoCommit => '不在任何分支或标签的历史中';

  @override
  String get mntBranches => '分支';

  @override
  String mntMergedInto(String trunk, int days) {
    return '已合并到 $trunk、$days 天内未改动，或其上游已不存在。';
  }

  @override
  String get mntNoBranches => '没有已合并或陈旧的分支。';

  @override
  String get mntTagMerged => '已合并';

  @override
  String get mntTagStale => '陈旧';

  @override
  String get mntTagGone => '上游已不存在';

  @override
  String mntHeldBy(String path) {
    return '已在 $path 中检出';
  }

  @override
  String get mntSelectAll => '全选';

  @override
  String get mntSelectMerged => '选择已合并的';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 个分支',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => '删除分支';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要删除 $count 个分支吗？',
    );
    return '$_temp0撤销可将其恢复。';
  }

  @override
  String get mntDeleteForce => '以下分支尚未合并，将被强制删除。它们的提交只能通过 reflog 访问：';

  @override
  String get mntDeleteConfirm => '删除';

  @override
  String get mntWorktrees => '工作树';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个工作树指向不存在的目录',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => '没有需要清理的内容。';

  @override
  String get mntPrune => '清理…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '下次 gc 将使 $count 个 reflog 条目过期。',
      zero: '下次 gc 不会使任何 reflog 条目过期。',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => '日常维护';

  @override
  String get mntHousekeepingHint =>
      '重新打包对象，并移除 Git 认为已过期的不可达对象。Mergelio 从不自行运行此操作。';

  @override
  String get mntRunGc => '运行 gc';

  @override
  String get mntRunMaintenance => '运行 maintenance';

  @override
  String get mntGcTitle => '要运行 git gc 吗？';

  @override
  String get mntGcBody => 'git gc 会重新打包仓库，并删除超过过期设置的不可达对象。这可能需要一段时间，可在状态栏中取消。';

  @override
  String get mntMaintenanceTitle => '要运行 git maintenance 吗？';

  @override
  String get mntMaintenanceBody =>
      '运行此仓库配置中启用的维护任务（如未设置则运行 gc）。这可能需要一段时间，可在状态栏中取消。';

  @override
  String get mntRun => '运行';

  @override
  String mntSizeChange(String before, String after) {
    return 'Git 数据：$before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return '已在 $path 中检出，但该路径已不存在。请先清理工作树。';
  }

  @override
  String get mntShowCommit => '在图中显示此提交';

  @override
  String get bdSideBySide => '并排';

  @override
  String get bdSwipe => '滑动';

  @override
  String get bdOnionSkin => '洋葱皮';

  @override
  String get bdDifference => '差值';

  @override
  String get bdBefore => '之前';

  @override
  String get bdAfter => '之后';

  @override
  String get bdTooLarge => '文件过大，无法预览';

  @override
  String get bdUnavailable => '无法预览';

  @override
  String get bdNothingToShow => '两侧均无内容可显示';

  @override
  String bdHexPreview(int count) {
    return '前 $count 个字节';
  }

  @override
  String get stTitle => '储藏';

  @override
  String stBase(String sha) {
    return '创建于 $sha';
  }

  @override
  String get stUntrackedFiles => '未跟踪的文件';

  @override
  String get stNoChanges => '此储藏不包含任何更改';

  @override
  String get stCouldNotRead => '无法读取该储藏';

  @override
  String get stRename => '重命名';

  @override
  String get stRenameMenu => '重命名…';

  @override
  String stRenameTitle(String ref) {
    return '重命名 $ref';
  }

  @override
  String get stRenameLabel => '信息';

  @override
  String get stBranch => '分支…';

  @override
  String get stBranchMenu => '从储藏创建分支…';

  @override
  String stBranchTitle(String ref) {
    return '从 $ref 创建分支';
  }

  @override
  String get stBranchLabel => '新分支名称';

  @override
  String get stBranchConfirm => '创建分支';

  @override
  String get stApplyFile => '应用到工作区';

  @override
  String get stApplyHunk => '应用代码块';

  @override
  String get ropKeepIndex => '保留已暂存的更改';

  @override
  String get ropIncludeUntracked => '包括未跟踪的文件';

  @override
  String get ropStashFiles => '要储藏的文件';

  @override
  String get ropNothingToStash => '没有可储藏的内容';

  @override
  String get rvTitle => '审查';

  @override
  String get rvPickTitle => '审查分支';

  @override
  String get rvBase => '基准';

  @override
  String get rvHead => 'HEAD';

  @override
  String get rvSideHint => '分支、标签、远程分支或提交';

  @override
  String get rvWorktreeNote => '工作树按其最后一次提交读取；其未提交的编辑不包含在审查中。';

  @override
  String rvNotACommit(String ref) {
    return '“$ref”不是此仓库中的提交';
  }

  @override
  String get rvOpen => '打开审查';

  @override
  String get rvSwap => '交换基准和头部';

  @override
  String get rvModeThreeDot => '自分叉点起';

  @override
  String get rvModeTwoDot => '最新提交对比';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range：$head 自从 $base 分叉以来的更改，与拉取请求中显示的一致。';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range：$base 与 $head 最新提交之间的所有差异，包括仅在 $base 上所做的更改。';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head 领先 $base $ahead 个提交，落后 $behind 个';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
      one: '1 个文件',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '已查看 $viewed / $total';
  }

  @override
  String get rvViewed => '已查看';

  @override
  String rvCommits(int count) {
    return '提交（$count）';
  }

  @override
  String rvCommitsTruncated(int count) {
    return '显示最新的 $count 个';
  }

  @override
  String get rvNoCommits => '头部没有基准所缺少的提交';

  @override
  String get rvFiles => '文件';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base 与 $head 没有共同的历史，因此没有可读取的分叉点。最新提交对比仍可显示它们的差异。';
  }

  @override
  String get rvUseTwoDot => '显示最新提交对比';

  @override
  String get rvNoChanges => '无文件更改';

  @override
  String get rvCouldNotRead => '无法读取该审查';

  @override
  String get rvCouldNotReadFile => '无法读取此文件的差异';

  @override
  String get rvCollapseAll => '全部折叠';

  @override
  String get rvExpandAll => '全部展开';

  @override
  String rvLargeDiff(int count) {
    return '差异较大（$count 行）。展开以显示。';
  }

  @override
  String get rvBinary => '二进制或 LFS 文件。请在差异查看器中打开以进行比较。';

  @override
  String get rvNoContentChange => '已重命名，内容未更改';

  @override
  String get rvOpenInDiff => '在差异查看器中打开';

  @override
  String get rvPrDescription => '描述';

  @override
  String get rvPrNoDescription => '未提供描述。';

  @override
  String get rvPrChecksTitle => '检查';

  @override
  String get ciRefresh => '刷新检查';

  @override
  String get ciShowLog => '显示日志';

  @override
  String get ciLogLive => '实时';

  @override
  String get ciLogNoOutput => '暂无输出';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge 只向已连接的账户显示作业日志。请在“偏好设置 → 凭据”中连接。';
  }

  @override
  String get ciLogAfterFinish => '作业完成后，日志将显示在此处。';

  @override
  String get ciLogTruncated => '正在显示长日志的末尾。';

  @override
  String get ciOpenFullLog => '打开完整日志';

  @override
  String cpBranchConflicts(String into, int count) {
    return '合并到 $into 会产生冲突的文件：$count';
  }

  @override
  String cpPullConflicts(int count) {
    return '拉取会产生冲突的文件：$count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return '合并到 $target 会产生冲突的文件：$count（本地检查）';
  }

  @override
  String cpReviewClean(String target) {
    return '可无冲突地合并到 $target（本地检查）';
  }

  @override
  String cpMoreFiles(int count) {
    return '还有 $count 个';
  }

  @override
  String get ciBadgeFailed => 'CI 失败';

  @override
  String get ciBadgePassed => 'CI 通过';

  @override
  String get ciBadgeRunning => 'CI 运行中';

  @override
  String get ciBadgeMixed => 'CI 完成，结果不一';

  @override
  String get ciStatusesRun => '提交状态';

  @override
  String get ciRerunJob => '重新运行作业';

  @override
  String ciRerunJobDone(String job) {
    return '正在重新运行 $job';
  }

  @override
  String get ciCouldNotOpen => '无法打开页面';

  @override
  String rvPrChecks(int count) {
    return '检查（$count）';
  }

  @override
  String get rvPrNoChecks => '此提交没有报告任何检查';

  @override
  String get rvPrHeadMoved => '自打开此审查以来，该请求有了新的提交。请重新打开以查看。';

  @override
  String rvPrRetargeted(String now, String was) {
    return '该请求现在的目标是 $now；此审查是对照 $was 读取的。请重新打开以与 $now 比较。';
  }

  @override
  String get rvPrNoForge => 'Mergelio 无法读取此请求：origin 已不在可识别的代码托管平台上。';

  @override
  String get issueViewNoForge => 'Mergelio 无法读取此议题：origin 已不在可识别的代码托管平台上。';

  @override
  String get rvPrStateOpen => '打开';

  @override
  String get rvPrStateDraft => '草稿';

  @override
  String get rvPrStateMerged => '已合并';

  @override
  String get rvPrStateClosed => '已关闭';

  @override
  String get rvCheckQueued => '排队中';

  @override
  String get rvCheckRunning => '运行中';

  @override
  String get rvCheckSuccess => '通过';

  @override
  String get rvCheckFailure => '失败';

  @override
  String get rvCheckCancelled => '已取消';

  @override
  String get rvCheckSkipped => '已跳过';

  @override
  String get rvCheckUnknown => '未知状态';

  @override
  String get rvFileHistoryAtHead => '头部的文件历史';

  @override
  String get rvBlameAtHead => '在头部追溯';

  @override
  String get rvExport => '导出补丁';

  @override
  String get rvSavePatches => '另存为补丁文件…';

  @override
  String get rvCopyPatch => '复制为补丁';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个补丁保存到 $dir',
      one: '已将 1 个补丁保存到 $dir',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => '已复制补丁';

  @override
  String get rvExportFailed => '无法导出补丁';

  @override
  String get rvOpenPr => '打开拉取请求';

  @override
  String get rvOpenMr => '打开合并请求';

  @override
  String get rvKindBranch => '分支';

  @override
  String get rvKindRemote => '远程';

  @override
  String get rvKindTag => '标签';

  @override
  String get rvKindWorktree => '工作树';

  @override
  String get rvReviewAgainstCurrent => '与当前分支对比审查';

  @override
  String get rvPaletteReview => '审查分支…';

  @override
  String rvNoOpenPr(String branch) {
    return '$branch 没有唯一的已打开拉取请求';
  }

  @override
  String rvNoOpenMr(String branch) {
    return '$branch 没有唯一的已打开合并请求';
  }

  @override
  String get rvPrLookupFailed => '无法查找该拉取请求';

  @override
  String get rvMrLookupFailed => '无法查找该合并请求';

  @override
  String get sigGood => '签名已验证';

  @override
  String get sigUntrusted => '有效，但密钥不受信任';

  @override
  String get sigExpired => '签名已过期';

  @override
  String get sigExpiredKey => '密钥已过期';

  @override
  String get sigRevoked => '密钥已吊销';

  @override
  String get sigBad => '签名无效';

  @override
  String get sigUnverifiable => '无法验证签名';

  @override
  String get sigNone => '未签名';

  @override
  String get sigShowDetails => '显示签名详细信息';

  @override
  String get sigHideDetails => '隐藏签名详细信息';

  @override
  String get sigSigner => '签名者';

  @override
  String get sigKey => '密钥';

  @override
  String get sigFingerprint => '指纹';

  @override
  String get sigPrimaryKey => '主密钥';

  @override
  String get sigTrust => '信任';

  @override
  String get sigFormat => '格式';

  @override
  String get sigUnknownSigner => '未知签名者';

  @override
  String get sigHintNoAllowedSigners =>
      '签名与密钥匹配，但只有设置了 gpg.ssh.allowedSignersFile 时，Git 才会显示 SSH 签名者。';

  @override
  String sigHintKeyNotAllowed(String path) {
    return '此 SSH 密钥未列在允许的签名者文件（$path）中。';
  }

  @override
  String get sigHintMissingKey => '此计算机上没有签名者的公钥，因此无法检查签名。';

  @override
  String sigTag(String name) {
    return '标签 $name';
  }

  @override
  String get sigPaletteAudit => '检查签名…';

  @override
  String get sigAuditTitle => '签名检查';

  @override
  String get sigAuditBase => '起点';

  @override
  String get sigAuditBaseHint => '分支、标签或提交';

  @override
  String get sigAuditRun => '检查';

  @override
  String sigAuditRange(String range) {
    return '检查 $range：可从 HEAD 访问但无法从起点访问的提交。';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部 $count 个提交都有已验证的签名',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$count 个提交中有 $unverified 个缺少已验证的签名',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => '此范围内没有提交';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '仅检查了最新的 $count 个提交。',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => '无法检查签名';

  @override
  String sigHintSignersUnreadable(String path) {
    return '无法打开允许的签名者文件（$path），因此 Git 无法显示签名者。';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'Git 无法启动 $program，因此未进行任何检查。请安装它，或让 Git 指向它（gpg.program、gpg.ssh.program）。';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再验证 $count 个标签',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      '只有当 gpg.ssh.allowedSignersFile 指向允许的签名者文件时，Git 才会验证 SSH 签名。设置后即可检查 SSH 签名的提交。';

  @override
  String get hkTitle => 'Git 钩子';

  @override
  String get hkPaletteOpen => 'Git 钩子…';

  @override
  String get hkDir => '钩子目录';

  @override
  String hkCustomPath(String path) {
    return '由 core.hooksPath 设置：$path';
  }

  @override
  String hkManaged(String tool) {
    return '由 $tool 管理 — 它在重新安装钩子时可能会覆盖在此处所做的更改。';
  }

  @override
  String get hkEmpty => '此仓库中没有钩子。';

  @override
  String get hkStateActive => '已启用';

  @override
  String get hkStateDisabled => '已禁用';

  @override
  String get hkStateSample => '示例';

  @override
  String get hkEdit => '编辑';

  @override
  String get hkUseSample => '使用示例';

  @override
  String get hkEnable => '启用 — Git 将运行此钩子';

  @override
  String get hkDisable => '禁用 — Git 将跳过此钩子';

  @override
  String hkEditorTitle(String hook) {
    return '编辑 $hook 钩子';
  }

  @override
  String get hkSkipHooks => '跳过钩子';

  @override
  String get hkSkipArmed => '下一次提交将跳过钩子（--no-verify）';

  @override
  String get hkSkipDisarm => '重新运行钩子';

  @override
  String hkRejectedTitle(String hook) {
    return '$hook 钩子拒绝了此提交';
  }

  @override
  String hkOutputFrom(String hook) {
    return '$hook 的输出';
  }

  @override
  String get hkNoOutput => '该钩子没有输出任何内容。';

  @override
  String get hkMessageKept => '您的提交信息已保留。';

  @override
  String get hkManage => '管理钩子…';

  @override
  String get hkSkipNext => '下一次提交跳过钩子';

  @override
  String get hkLinkedNoToggle => '链接到其他位置的文件 — 请在那里更改其模式，以免在您不知情的情况下做出更改。';

  @override
  String hkChangeFailed(String hook) {
    return '无法更改 $hook 钩子';
  }

  @override
  String get hkFailNotFound => '该钩子文件已不存在。';

  @override
  String get hkFailExists => '已存在同名钩子。';

  @override
  String get hkFailOutside => '该钩子链接到仓库之外的文件，因此不会在此处更改。';

  @override
  String get hkFailLinked => '该钩子链接到其他位置的文件；请改为更改该文件的模式。';

  @override
  String get hkRewordSkip => '不运行钩子改写';

  @override
  String get dashTitle => '仪表板';

  @override
  String get dashToolbarTooltip => '一览此分组中的所有仓库（⌘⇧D）';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个仓库',
      one: '1 个仓库',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => '全部获取';

  @override
  String get dashFetchAllTooltip => '获取此分组中的每个仓库，每次处理几个';

  @override
  String get dashPullAll => '拉取可快进的';

  @override
  String get dashPullAllTooltip => '快进每个仅落后于其上游的干净分支。不会进行任何合并或提交；其余分支会列出原因。';

  @override
  String get dashRefresh => '刷新';

  @override
  String get dashEmpty => '此分组中没有仓库。';

  @override
  String get dashDetached => '分离的 HEAD';

  @override
  String get dashUnborn => '尚无提交';

  @override
  String get dashNoUpstream => '无上游';

  @override
  String get dashUpstreamGone => '上游已不存在';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream 在远程上已不存在';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '领先 $upstream $ahead 个，落后 $behind 个';
  }

  @override
  String dashChanged(int count) {
    return '$count 个已更改';
  }

  @override
  String dashConflicted(int count) {
    return '$count 个有冲突';
  }

  @override
  String dashUntracked(int count) {
    return '$count 个未跟踪';
  }

  @override
  String dashStashes(int count) {
    return '$count 个储藏';
  }

  @override
  String get dashClean => '干净';

  @override
  String dashFetchedAgo(String age) {
    return '获取于$age';
  }

  @override
  String get dashNeverFetched => '从未获取';

  @override
  String get dashUnreadable => '无法读取此仓库';

  @override
  String get dashOpMerge => '正在合并';

  @override
  String get dashOpRebase => '正在变基';

  @override
  String get dashOpAm => '正在应用补丁';

  @override
  String get dashOpCherryPick => '正在拣选';

  @override
  String get dashOpRevert => '正在还原';

  @override
  String get dashOpBisect => '正在二分查找';

  @override
  String get dashRunQueued => '排队中';

  @override
  String get dashRunFetched => '已获取';

  @override
  String get dashRunPulled => '已拉取';

  @override
  String get dashRunFailed => '失败';

  @override
  String get dashRunCancelled => '已取消';

  @override
  String get dashSkipNoRemote => '已跳过：无远程';

  @override
  String get dashSkipUnreadable => '已跳过：无法读取';

  @override
  String get dashSkipOperation => '已跳过：有操作正在进行';

  @override
  String get dashSkipDetached => '已跳过：分离的 HEAD';

  @override
  String get dashSkipNoUpstream => '已跳过：无上游';

  @override
  String get dashSkipUpstreamGone => '已跳过：上游已不存在';

  @override
  String get dashSkipDirty => '已跳过：有未提交的更改';

  @override
  String get dashSkipDiverged => '已跳过：已分叉，需要合并或变基';

  @override
  String get dashSkipUpToDate => '已跳过：已是最新';

  @override
  String get dashFetchBusy => '正在获取所有仓库';

  @override
  String get dashPullBusy => '正在拉取可快进的仓库';

  @override
  String get dashFetchDone => '全部获取已完成';

  @override
  String get dashPullDone => '拉取已完成';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done 个完成，$failed 个失败，$skipped 个跳过，$cancelled 个取消';
  }

  @override
  String get dashPaletteOpen => '打开仪表板';

  @override
  String dashPaletteGoTo(String name) {
    return '转到 $name';
  }

  @override
  String wtpSelectedCount(int count) {
    return '已选择 $count 个';
  }

  @override
  String get wtpStage => '暂存';

  @override
  String get wtpUnstage => '取消暂存';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '暂存 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '取消暂存 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '放弃 $count 个文件…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '储藏 $count 个文件…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => '清除选择';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '要放弃对 $count 个文件的更改吗？',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      '已跟踪的文件将恢复到其已提交的状态，丢弃已暂存和未暂存的更改；未跟踪的文件将被删除。此操作可以撤销。';

  @override
  String get wtpStageFolder => '暂存文件夹';

  @override
  String get wtpUnstageFolder => '取消暂存文件夹';

  @override
  String get wtpIgnore => '忽略…';

  @override
  String get ignTitle => '添加忽略规则';

  @override
  String get ignWhat => '要忽略的内容';

  @override
  String get ignScopeFile => '此文件';

  @override
  String ignScopeExtension(String ext) {
    return '所有 $ext 文件';
  }

  @override
  String get ignScopeFolder => '整个文件夹';

  @override
  String get ignWhere => '将规则写入';

  @override
  String get ignTargetRoot => '仓库根目录下的 .gitignore';

  @override
  String ignTargetNearest(String path) {
    return '最近的 .gitignore（$path）';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => '仅限此克隆；永不提交';

  @override
  String get ignAdd => '添加规则';

  @override
  String get apcPaletteOpen => '应用补丁…';

  @override
  String get apcTitle => '应用补丁';

  @override
  String get apcPickPatch => '补丁或邮箱文件';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 封邮件',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice => '此文件中的提交信息和作者不会被应用。更改将留给您检查并提交。';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => '应用方式';

  @override
  String get apcModeWorktree => '应用到工作区';

  @override
  String get apcModeWorktreeHint => '不暂存任何内容';

  @override
  String get apcModeStage => '应用并暂存';

  @override
  String get apcModeStageHint => '更改也会进入索引';

  @override
  String get apcModeThreeWay => '三方合并';

  @override
  String get apcModeThreeWayClean => '补丁已无法直接应用；三方合并可以干净地应用它';

  @override
  String get apcModeThreeWayConflicts => '补丁已无法直接应用；三方合并后会留下需要解决的冲突';

  @override
  String get apcCannotApply => '此补丁无法应用到工作区。';

  @override
  String get apcApply => '应用';

  @override
  String get apcTooLarge => '补丁文件过大';

  @override
  String get apcReadFailed => '无法读取补丁文件';

  @override
  String get apcAllFiles => '所有文件';

  @override
  String get apcNotAPatch => '不是补丁文件';

  @override
  String get apcApplied => '已应用补丁';

  @override
  String get apcAppliedStaged => '已应用并暂存补丁';

  @override
  String get apcConflicts => '补丁已应用，但存在冲突';

  @override
  String get apcConflictsHint => '请解决有冲突的文件，然后提交。';

  @override
  String get apcApplyFailed => '无法应用补丁';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 个提交',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => '拣选';

  @override
  String get pickNoCommit => '拣选但不提交';

  @override
  String get pickClear => '清除';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '拣选 $count 个提交',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '拣选 $count 个提交但不提交',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle => '无法同时拣选合并提交';

  @override
  String pickMergeBody(String sha) {
    return '$sha 是合并提交。请单独拣选它，以便选择要对照哪个父提交进行重放。';
  }

  @override
  String get boOptions => '追溯选项';

  @override
  String get boIgnoreWhitespace => '忽略空白';

  @override
  String get boMovesOff => '不跟踪移动的行';

  @override
  String get boMovesWithinFile => '跟踪文件内移动的行';

  @override
  String get boMovesAcrossFiles => '跟踪从其他文件移来的行';

  @override
  String boSkipRevs(String file) {
    return '跳过 $file 中列出的修订';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return '无法使用 $file：错误的行“$line”';
  }

  @override
  String boRevsUnreadable(String file) {
    return '无法读取 $file';
  }

  @override
  String get cloOptions => '克隆选项';

  @override
  String get cloShallow => '浅克隆';

  @override
  String get cloDepth => '深度';

  @override
  String get cloBlobless => '无 blob：按需获取文件内容';

  @override
  String get cloBranch => '分支';

  @override
  String get cloBranchHint => '远程默认分支';

  @override
  String get cloSingleBranch => '仅此分支';

  @override
  String get cloSubmodules => '包括子模块';

  @override
  String get cloBadDepth => '深度必须为正数';

  @override
  String get cloBadBranch => '不是有效的分支名称';

  @override
  String get cloShallowBadge => '浅克隆';

  @override
  String get cloShallowTooltip => '浅克隆：此处只有最近的历史。单击以获取完整历史。';

  @override
  String get rnTabTitle => '新功能';

  @override
  String get rnCloseTab => '关闭发行说明';

  @override
  String get rnEmpty => '此版本没有发行说明。';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => '已有操作正在运行';

  @override
  String actComplete(String label) {
    return '$label完成';
  }

  @override
  String actCancelled(String label) {
    return '$label已取消';
  }

  @override
  String actFailed(String label) {
    return '$label失败';
  }

  @override
  String get actUnexpectedError => '意外错误';

  @override
  String actHookStopped(String hook, String label) {
    return '$hook 钩子中止了$label';
  }

  @override
  String get actFetch => '获取';

  @override
  String get actFetchFullHistory => '获取完整历史';

  @override
  String actPruneRemote(String remote) {
    return '清理 $remote';
  }

  @override
  String get actPull => '拉取';

  @override
  String get actPush => '推送';

  @override
  String get actForcePush => '强制推送';

  @override
  String actAddRemote(String name) {
    return '添加远程 $name';
  }

  @override
  String actRemoveRemote(String name) {
    return '移除远程 $name';
  }

  @override
  String actEditRemote(String name) {
    return '编辑远程 $name';
  }

  @override
  String get actLfsNoRemote => '此仓库没有可供下载 LFS 文件的远程。';

  @override
  String get actLfsPull => '拉取 LFS 文件';

  @override
  String get actLfsFetchAll => '获取所有 LFS 对象';

  @override
  String actLfsDownload(String file) {
    return '下载 $file';
  }

  @override
  String get actLfsPrunePreview => '预览 LFS 清理';

  @override
  String get actLfsPrune => '清理 LFS 对象';

  @override
  String actLfsTrack(String pattern) {
    return '跟踪 $pattern';
  }

  @override
  String actLfsUntrack(String pattern) {
    return '停止跟踪 $pattern';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source 位于仓库之外';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return '无法从 $source 中移除 $pattern';
  }

  @override
  String get actLfsConvert => '将文件转换为 LFS';

  @override
  String get actLfsInstallHooks => '安装 LFS 钩子';

  @override
  String actLfsLock(String path) {
    return '锁定 $path';
  }

  @override
  String actLfsUnlock(String path) {
    return '解锁 $path';
  }

  @override
  String actLfsForceUnlock(String path) {
    return '强制解锁 $path';
  }

  @override
  String get actSubmoduleUpdateAll => '更新子模块';

  @override
  String actSubmoduleUpdate(String path) {
    return '更新 $path';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return '将 $path 更新到远程版本';
  }

  @override
  String get actSubmoduleAdd => '添加子模块';

  @override
  String get actSubmoduleSync => '同步子模块';

  @override
  String actSubmoduleDeinit(String path) {
    return '取消初始化 $path';
  }

  @override
  String actSubmoduleRemove(String path) {
    return '移除 $path';
  }

  @override
  String get actBisectRunning => '二分查找运行正在进行';

  @override
  String get actApplyPatch => '应用补丁';

  @override
  String get actApplyStagePatch => '应用并暂存补丁';

  @override
  String get actApplyPatch3Way => '应用补丁（三方合并）';

  @override
  String actDiscardFile(String path) {
    return '放弃 $path';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return '从 $sha 恢复 $path';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path 在 $sha 中不是文件';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path 在 $sha 中不存在';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path 已与 $sha 一致';
  }

  @override
  String get actDiscardAll => '放弃所有更改';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '放弃 $count 个文件',
      one: '放弃 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => '放弃代码块';

  @override
  String actEditFile(String path) {
    return '编辑 $path';
  }

  @override
  String actCouldNotSave(String path) {
    return '无法保存 $path';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule 已在 $file 中';
  }

  @override
  String actIgnore(String rule) {
    return '忽略 $rule';
  }

  @override
  String actCouldNotWrite(String file) {
    return '无法写入 $file';
  }

  @override
  String get actAmendCommit => '修补提交';

  @override
  String get actMergeCommit => '合并提交';

  @override
  String get actCommit => '提交';

  @override
  String get actUndoDirty => '有未提交的更改 — 请先提交或储藏再撤销';

  @override
  String get actRedoDirty => '有未提交的更改 — 请先提交或储藏再重做';

  @override
  String get actUndo => '撤销';

  @override
  String get actRedo => '重做';

  @override
  String get actUndoFailed => '撤销失败';

  @override
  String get actRedoFailed => '重做失败';

  @override
  String get actUndoButton => '撤销';

  @override
  String actCheckout(String ref) {
    return '检出 $ref';
  }

  @override
  String get actCheckoutLabel => '检出';

  @override
  String actResetBranchTo(String branch, String target) {
    return '将 $branch 重置到 $target';
  }

  @override
  String actCreateBranch(String name) {
    return '创建分支 $name';
  }

  @override
  String actDeleteBranch(String name) {
    return '删除分支 $name';
  }

  @override
  String get actDeleteBranchesLabel => '删除分支';

  @override
  String actBranchGone(String name) {
    return '$name：已不存在';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name：已不再合并到 $target 中';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '删除 $count 个分支',
      one: '删除 $count 个分支',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => '部分分支未被删除';

  @override
  String get actRunGc => '运行 gc';

  @override
  String get actRunMaintenance => '运行 maintenance';

  @override
  String actDeleteRef(String name) {
    return '删除 $name';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '已在本地删除 $name — $upstream 仍在远程上';
  }

  @override
  String actRenameBranch(String from, String to) {
    return '重命名 $from → $to';
  }

  @override
  String get actSetUpstream => '设置上游';

  @override
  String actCreateTag(String name) {
    return '创建标签 $name';
  }

  @override
  String actDeleteTag(String name) {
    return '删除标签 $name';
  }

  @override
  String actRenameTag(String from, String to) {
    return '重命名标签 $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '“$name”不是有效的标签名称';
  }

  @override
  String actPushTag(String name) {
    return '推送标签 $name';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return '删除 $remote 上的标签 $name';
  }

  @override
  String actCherryPick(String sha) {
    return '拣选 $sha';
  }

  @override
  String actCherryPickN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '拣选 $count 个提交',
      one: '拣选 $count 个提交',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether => '无法同时拣选合并提交';

  @override
  String actMergePickAlone(String sha) {
    return '$sha 是合并提交。请单独拣选它，以便选择要对照哪个父提交进行重放。';
  }

  @override
  String get actUncommittedChanges => '有未提交的更改';

  @override
  String get actPickNoCommitDirty => '请先提交或储藏您的更改，再进行不提交的拣选。';

  @override
  String actCherryPickNoCommit(String sha) {
    return '拣选 $sha 但不提交';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '拣选 $count 个提交但不提交',
      one: '拣选 $count 个提交但不提交',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '已拣选 $sha';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已拣选 $count 个提交',
      one: '已拣选 $count 个提交',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged => '更改已暂存 — 请检查后提交。';

  @override
  String get actNothingPicked => '有冲突 — 未拣选任何内容';

  @override
  String get actPickOneByOne => '请使用带提交的拣选，逐个解决冲突，然后再压缩它们。';

  @override
  String actRevert(String sha) {
    return '还原 $sha';
  }

  @override
  String get actSequencerUnfinished => '有尚未完成的拣选或还原';

  @override
  String get actSequencerFinishFirst => '请先继续或中止它，然后再拣选。';

  @override
  String get actUnresolvedConflicts => '有未解决的冲突';

  @override
  String get actFinishResolution => '请先完成或中止冲突解决。';

  @override
  String get actResolveButton => '解决';

  @override
  String get actResolveConflicts => '解决冲突';

  @override
  String actResetTo(String target) {
    return '重置到 $target';
  }

  @override
  String actResetToMixed(String target) {
    return '重置到 $target（mixed）';
  }

  @override
  String actResetToSoft(String target) {
    return '重置到 $target（soft）';
  }

  @override
  String get actCannotResetConflicts => '存在未解决的冲突时无法重置';

  @override
  String get actFinishOpFirst => '请先完成或中止正在进行的操作';

  @override
  String get actCannotMoveCurrent => '无法移动当前分支';

  @override
  String get actResetInstead => '请改为重置它';

  @override
  String actMoveBranch(String name, String target) {
    return '将 $name 移到 $target';
  }

  @override
  String actCannotFastForward(String target) {
    return '无法快进 $target';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target 有 $to 所没有的提交';
  }

  @override
  String actFastForward(String target, String to) {
    return '将 $target 快进到 $to';
  }

  @override
  String get actStash => '储藏';

  @override
  String get actBranchFromStash => '从储藏创建分支';

  @override
  String get actRenameStash => '重命名储藏';

  @override
  String actApplyFromStash(String path) {
    return '从储藏应用 $path';
  }

  @override
  String get actApplyHunkFromStash => '从储藏应用代码块';

  @override
  String get actStashApply => '应用储藏';

  @override
  String get actStashPop => '弹出储藏';

  @override
  String get actStashedChanges => '已储藏更改';

  @override
  String get actDroppedStash => '已删除储藏';

  @override
  String get actRestoreStash => '恢复储藏';

  @override
  String get actStashDrop => '删除储藏';

  @override
  String actMerge(String branch) {
    return '合并 $branch';
  }

  @override
  String get actMergeLabel => '合并';

  @override
  String actMergedStaged(String branch) {
    return '已合并 $branch — 已暂存，未提交';
  }

  @override
  String actMerged(String branch) {
    return '已合并 $branch';
  }

  @override
  String get actSwitchFinished => '切换已经完成。';

  @override
  String actCouldNotSwitch(String branch) {
    return '无法切换到 $branch';
  }

  @override
  String get actRebase => '变基';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个合并提交被展平为线性历史。撤销可将其恢复。',
      one: '一个合并提交被展平为线性历史。撤销可将其恢复。',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Fixup 信息已就绪';

  @override
  String get actFixupHint => '暂存修复并提交；autosquash 变基会将其并入。';

  @override
  String actRebaseStoppedAt(String command) {
    return '已在 `$command` 处停止。它启动的任何进程可能仍在运行。请在不执行它的情况下继续，或者中止。';
  }

  @override
  String get actExecFailed => 'exec 步骤失败';

  @override
  String get actRewordRejected => '新的提交信息被拒绝';

  @override
  String get actRebaseBreak => '变基在 break 处暂停';

  @override
  String actExecFailedHint(String command) {
    return '`$command` 失败。请修复并提交，然后在“更改”面板中继续。';
  }

  @override
  String get actRewordRejectedHint =>
      'Git 拒绝了它 — 通常是提交钩子所致。请自行修改信息，或者继续以保留旧信息。';

  @override
  String get actBreakHint => '查看或修补，然后在“更改”面板中继续。';

  @override
  String get actSplitReady => '提交已准备好拆分';

  @override
  String get actSplitHint => '将其更改分多次暂存并提交，然后在“更改”面板中继续。';

  @override
  String get actCommitMessageEmpty => '提交信息为空';

  @override
  String get actReword => '改写提交信息';

  @override
  String get actNotOnBranch => '该提交不在当前分支上';

  @override
  String get actCannotEditMessage => '无法编辑此提交信息';

  @override
  String get actRewordWouldFlatten => '改写它将重放一个合并提交，这会展平其上方的历史。';

  @override
  String get actCannotSplit => '无法拆分此提交';

  @override
  String get actSplitRootCommit => '历史中的第一个提交没有可用于拆分对照的父提交。';

  @override
  String get actSplitMergeCommit => '合并提交无法拆分。';

  @override
  String get actSplitUnfinished => '还有剩余的更改';

  @override
  String get actSplitUnfinishedHint => '将剩余的更改作为另一部分提交，或者放弃它们，然后继续。';

  @override
  String get actRebaseInProgress => '已有变基正在进行';

  @override
  String get actRebaseFinishFirst => '请先完成或中止它，再开始新的变基。';

  @override
  String get actAbortRebase => '中止变基';

  @override
  String get actRebaseRestored => '分支已恢复到变基之前的状态。';

  @override
  String get actRebasePaused => '变基已暂停';

  @override
  String get actRebaseNothingToResolve => '没有需要解决的内容 — 请在“更改”面板中继续，或中止以返回。';

  @override
  String get actConflictsResolved => '冲突已解决';

  @override
  String get actReviewThenCommit => '请检查已暂存的结果，然后提交。';

  @override
  String get actReviewThenContinue => '请检查已暂存的结果，然后继续。';

  @override
  String get actContinueRebase => '继续变基';

  @override
  String actContinueCherryPick(String sha) {
    return '继续拣选 $sha';
  }

  @override
  String actContinueRevert(String sha) {
    return '继续还原 $sha';
  }

  @override
  String get actAbort => '中止';

  @override
  String get actBisect => '二分查找';

  @override
  String get actBisectRun => '二分查找运行';

  @override
  String get actBisectStartStep => '二分查找：开始';

  @override
  String actBisectMarkStep(String term) {
    return '二分查找：标记 $term';
  }

  @override
  String get actBisectResetStep => '二分查找：重置';

  @override
  String get actBisectRunStep => '二分查找：运行';

  @override
  String get actBisectLogStep => '二分查找：日志';

  @override
  String get actBisectDirty => '请先提交或储藏您的更改，再开始二分查找。';

  @override
  String get actBisectNeedsBad => '请标记一个坏提交以开始二分查找。';

  @override
  String get actBisectRunDirty =>
      '请先提交或储藏您的更改，再将查找交给命令：否则它会测试您未提交的编辑，并将判定结果记录到 Git 检出的提交上。';

  @override
  String get actAddWorktree => '添加工作树';

  @override
  String get actRemoveWorktree => '移除工作树';

  @override
  String get actMoveWorktree => '移动工作树';

  @override
  String get actLockWorktree => '锁定工作树';

  @override
  String get actUnlockWorktree => '解锁工作树';

  @override
  String get actPruneWorktrees => '清理工作树';

  @override
  String get bootClone => '克隆';

  @override
  String get bootCreate => '创建';

  @override
  String get bootUrlDestRequired => 'URL 和目标位置为必填项';

  @override
  String get bootBadDepth => '深度必须为正数';

  @override
  String get bootBadBranch => '分支名称无效';

  @override
  String get bootBadFolder => '文件夹名称无效';

  @override
  String get bootOutsideParent => '目标位置不在父目录内';

  @override
  String bootDestExists(String path) {
    return '目标位置已存在：$path';
  }

  @override
  String get bootNameFolderRequired => '名称和文件夹为必填项';

  @override
  String bootFolderExists(String path) {
    return '文件夹已存在：$path';
  }

  @override
  String get bootInitialCommitFailed => '初始提交失败';

  @override
  String get pfSshKeyFileName => '密钥文件名（例如 id_ed25519_work）';

  @override
  String get pfSshKeyGenerated => '已生成密钥，未设置密码短语';

  @override
  String pfSshKeyInvalidName(String name) {
    return '密钥名称无效：$name';
  }

  @override
  String pfSshKeyExists(String name) {
    return '名为 $name 的密钥已存在';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen 失败：$detail';
  }

  @override
  String get prefsTabRepository => '仓库';

  @override
  String get rcfgNoRepo => '打开一个仓库以查看其 Git 设置。';

  @override
  String get rcfgWriteTo => '写入到';

  @override
  String get rcfgScopeLocal => '此仓库';

  @override
  String get rcfgScopeGlobal => '全局';

  @override
  String get rcfgScopeSystem => '系统';

  @override
  String get rcfgScopeWorktree => '工作树';

  @override
  String get rcfgScopeCommand => '命令行';

  @override
  String get rcfgScopeOther => '其他';

  @override
  String get rcfgInherit => '继承';

  @override
  String rcfgInEffect(String value, String scope) {
    return '当前生效：$value — $scope';
  }

  @override
  String get rcfgNotSet => '当前生效：未设置 — Git 的默认值';

  @override
  String get rcfgUserName => '姓名';

  @override
  String get rcfgUserEmail => '邮箱';

  @override
  String get rcfgPullRebase => '拉取时变基';

  @override
  String get rcfgAutoSetupRemote => '首次推送时设置上游';

  @override
  String get rcfgFetchPrune => '获取时清理';

  @override
  String get rcfgAutocrlf => '行尾';

  @override
  String get rcfgGpgSign => '签名提交';

  @override
  String get rcfgRerere => '重用已记录的冲突解决方案';

  @override
  String get rcfgSave => '保存';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return '在 Mergelio 中创建的提交使用配置文件“$label”：$name <$email>。这些值适用于 Mergelio 之外的 Git。';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Mergelio 的拉取策略为“变基”，因此无论此处如何设置，Mergelio 都会使用 --rebase 拉取。';

  @override
  String get rcfgPullMergeApp => 'Mergelio 的拉取策略为“合并”，这会交由 Git 决定：以此设置为准。';

  @override
  String get rcfgPruneNote => 'Mergelio 在获取时总会进行清理；此设置适用于 Mergelio 之外的 Git。';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio 会在分支首次推送时自行设置上游；此设置适用于 Mergelio 之外的 Git。';

  @override
  String rcfgWriteFailed(String key) {
    return '无法更改 $key';
  }

  @override
  String rcfgReadFailed(String error) {
    return '无法读取 Git 配置：$error';
  }

  @override
  String get extOpenInEditor => '在编辑器中打开';

  @override
  String get extOpenInDiffTool => '在差异工具中打开';

  @override
  String get extOpenInMergeTool => '在合并工具中打开';

  @override
  String extOpenInMergeToolNamed(String path) {
    return '在合并工具中打开 $path';
  }

  @override
  String get extMergeTool => '合并工具';

  @override
  String extFileMissing(String path) {
    return '$path 不在工作区中';
  }

  @override
  String get extBadCommand => '无法解析编辑器命令';

  @override
  String get extBadCommandHint => '请在“偏好设置 → 通用 → 打开文件方式”中检查其引号。';

  @override
  String extLaunchFailed(String program) {
    return '无法打开 $program';
  }

  @override
  String get extNoDiffTool => '未设置差异工具';

  @override
  String get extNoDiffToolHint =>
      '使用以下命令设置：git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => '未设置合并工具';

  @override
  String get extNoMergeToolHint =>
      '使用以下命令设置：git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool 在终端中运行';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio 无法显示终端工具。请在 diff.guitool 或 merge.guitool 中设置图形界面工具。';

  @override
  String extToolFailed(String tool) {
    return '$tool 报告了错误';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '已在 $tool 中解决 $path';
  }

  @override
  String extStillConflicted(String path) {
    return '$path 仍有冲突';
  }

  @override
  String get extStillConflictedHint => '合并工具未报告成功，因此 Git 将该文件保留为未解决状态。';

  @override
  String get prefsOpenFilesWith => '打开文件方式';

  @override
  String get extEditorSystem => '系统默认';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => '自定义';

  @override
  String get extEditorCommandLabel => '编辑器命令';

  @override
  String get extEditorPlaceholders => '可填入：';

  @override
  String get extOpenIn => '打开方式…';

  @override
  String extTooManyDiffTools(int count) {
    return '已打开 $count 个差异工具';
  }

  @override
  String get extTooManyDiffToolsHint => '请关闭一个后再打开另一个。';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path 在一侧已被删除';
  }

  @override
  String get extMergeToolNeedsBothHint => '合并工具无法处理这种情况。请在此处保留一侧或删除该文件。';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool 可能仍处于打开状态';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio 已停止等待它。该文件仍有冲突，工具现在保存的任何内容都不会被暂存。';

  @override
  String get menuAddNote => '添加注释…';

  @override
  String get menuEditNote => '编辑注释…';

  @override
  String get menuRemoveNote => '移除注释';

  @override
  String get cdNote => '注释';

  @override
  String get cdNoteUnreadable => '无法读取注释';

  @override
  String get cdCopyNote => '复制注释';

  @override
  String get noteAddTitle => '添加注释';

  @override
  String get noteEditTitle => '编辑注释';

  @override
  String get noteHint => '注释会附加到提交上，而不会修改提交。保存为空即可将其移除。在您从远程菜单推送之前，注释只保存在本机上。';

  @override
  String get sbPushNotes => '推送注释';

  @override
  String get sbFetchNotes => '获取注释';

  @override
  String actSetNote(String sha) {
    return '在 $sha 上保存注释';
  }

  @override
  String actRemoveNote(String sha) {
    return '移除 $sha 上的注释';
  }

  @override
  String actPushNotes(String remote) {
    return '将注释推送到 $remote';
  }

  @override
  String actFetchNotes(String remote) {
    return '从 $remote 获取注释';
  }

  @override
  String actFetchPr(int number) {
    return '获取拉取请求 #$number';
  }

  @override
  String actFetchMr(int number) {
    return '获取合并请求 !$number';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin 上没有它。它可能已被删除，或者 origin 不是打开它时所在的仓库。';

  @override
  String get actPrMovedWhileOpening => '该请求在打开过程中发生了变化。请重试。';

  @override
  String get actPrTargetUnusable => '该请求的目标分支名称无法被 Git 获取。';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin 上没有该请求的目标分支 $branch。';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch 已是最新';
  }

  @override
  String get actNoNotesToPush => '没有要推送的注释';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote 没有注释';
  }

  @override
  String get mdViewSource => '源代码';

  @override
  String get mdViewRendered => '预览';

  @override
  String get mdRemoteImageBlocked => '未加载远程图片';

  @override
  String get mdSideAbsent => '该文件在这一侧不存在';

  @override
  String get mdCouldNotOpenLink => '无法在浏览器中打开该链接';

  @override
  String ntfOpFinished(String op) {
    return '$op已完成';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op失败：$error';
  }

  @override
  String get ntfCloneFinished => '克隆已完成';

  @override
  String ntfCloneFailed(String error) {
    return '克隆失败：$error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref 已创建：$title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref 已创建：$title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref 已合并';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref 已合并';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref 已关闭';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref 已关闭';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref 已不再处于打开状态';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref 已不再处于打开状态';
  }

  @override
  String ntfCiPassed(String branch) {
    return '$branch 上的 CI 已通过';
  }

  @override
  String ntfCiFailed(String branch) {
    return '$branch 上的 CI 失败';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return '$branch（$ref）上的 CI 已通过';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return '$branch（$ref）上的 CI 失败';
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
      other: '$n 个 PR 已创建',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个 MR 已创建',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个 PR 已关闭',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个 MR 已关闭',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个提交的 CI 失败',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个提交的 CI 已通过',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => '通知';

  @override
  String get ntfMaster => '桌面通知';

  @override
  String get ntfEventLongOps => '长时间运行的操作完成';

  @override
  String get ntfEventCi => 'CI 结果';

  @override
  String get ntfEventPullRequests => '拉取请求变化';

  @override
  String get ntfLongOpThreshold => '操作时长超过以下值时通知';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n 秒';
  }

  @override
  String get ntfForgeHelp =>
      'CI 和拉取请求通知涵盖仓库中所有打开的拉取请求以及当前分支。它们会在 Mergelio 未处于焦点时在后台检查 GitHub/GitLab，且仅针对已开启通知的已打开仓库。';

  @override
  String get ntfRepoSection => '此仓库的通知';

  @override
  String get ntfRepoMasterOff => '全局设置中的桌面通知已关闭，因此在开启之前不会显示任何通知。';

  @override
  String ntfUseGlobal(String state) {
    return '使用全局设置（$state）';
  }

  @override
  String get ntfOn => '开';

  @override
  String get ntfOff => '关';

  @override
  String get ntfNoForge => '此仓库没有代码托管平台账户 — 无法运行 CI 和拉取请求通知。';

  @override
  String get prefsTabNetwork => '网络';

  @override
  String get proxyTitle => '用于拉取请求和更新检查的代理';

  @override
  String get proxyModeAuto => '与 Git 相同';

  @override
  String get proxyModeManual => '手动';

  @override
  String get proxyModeOff => '不使用代理';

  @override
  String get proxyUrlLabel => '代理 URL';

  @override
  String get proxyStatusDirect => '当前：直接连接';

  @override
  String proxyStatusDirectFrom(String setting) {
    return '当前：直接连接，由 $setting 设置';
  }

  @override
  String proxyStatusVia(String address) {
    return '当前：通过 $address';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return '当前：通过 $address，来自 $setting';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting 指定的是 SOCKS 或 https:// 代理，Mergelio 自身的请求无法使用，因此将直接连接。';
  }

  @override
  String get proxyAutoNote =>
      '依次使用 Git 全局或系统配置中的 http.proxy，然后是 HTTPS_PROXY、http_proxy 和 ALL_PROXY 环境变量，并跳过 NO_PROXY 中列出的主机。在某个仓库配置中设置的代理只适用于该仓库中的 Git 命令。';

  @override
  String get proxyGuiEnvNote =>
      '从访达或程序坞打开的应用看不到在 shell 配置文件中导出的变量。设置 Git 的 http.proxy 可覆盖所有启动方式。';

  @override
  String get proxyGitNote => 'Git 自身的命令（fetch、pull、push、clone）始终遵循 Git 的配置。';

  @override
  String get proxyManualNote => '所有请求都会通过此代理，包括 NO_PROXY 中列出的主机。';

  @override
  String proxyCredentialsDropped(String setting) {
    return '无法发送 $setting 中的用户名和密码：Mergelio 需要两者同时提供，且两者都不能包含“;”，用户名中不能包含“:”。需要它们的代理将拒绝这些请求。';
  }

  @override
  String get proxyForGit => 'Git 命令也使用此设置';

  @override
  String get proxyForGitNote =>
      '通过 https 进行的 fetch、pull、push 和 clone 将使用此设置，而不是 Git 自身的代理配置。Git 为某个特定 URL 配置的代理仍然优先，且 ssh 远程不受影响。';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version 无法使用此设置；需要 Git 2.31 或更高版本，因此 Git 命令将保留其自身的代理配置。';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '通过 ssh 连接',
    );
    return '在 $repo 中，$remotes $_temp0，此设置不涵盖这种情况：Git 会将 ssh 流量直接发送到服务器。';
  }

  @override
  String get convTitle => '对话';

  @override
  String convTitleCount(int count) {
    return '对话（$count）';
  }

  @override
  String get convCommentsTitle => '评论';

  @override
  String convCommentsTitleCount(int count) {
    return '评论（$count）';
  }

  @override
  String get convEmpty => '暂无评论。';

  @override
  String get convApproved => '已批准';

  @override
  String get convChangesRequested => '已请求更改';

  @override
  String get convCommented => '已评论';

  @override
  String get convDismissed => '已驳回';

  @override
  String convApprovedBy(String names) {
    return '已批准：$names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return '已请求更改：$names';
  }

  @override
  String get convOutdated => '已过时';

  @override
  String get convResolved => '已解决';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '讨论显示截至 $dateString。其余内容请在浏览器中打开查看。';
  }

  @override
  String get convTruncatedUndated => '仅显示部分讨论。其余内容请在浏览器中打开查看。';

  @override
  String get convRefresh => '刷新对话';

  @override
  String get fwComposerHint => '发表评论';

  @override
  String get fwComment => '评论';

  @override
  String get fwApprove => '批准';

  @override
  String get fwRequestChanges => '请求更改';

  @override
  String get fwReply => '回复';

  @override
  String get fwReplyHint => '撰写回复';

  @override
  String get fwSend => '发送';

  @override
  String get fwPosted => '评论已发布';

  @override
  String get fwReplied => '回复已发布';

  @override
  String get fwApprovedDone => '已批准';

  @override
  String get fwChangesRequestedDone => '已请求更改';

  @override
  String fwFailed(String forge) {
    return '无法发布到 $forge';
  }

  @override
  String get fwBlockedOff => '代码托管平台上的操作已关闭。请在“偏好设置 → 凭据”中开启，以便在此处评论和审查。';

  @override
  String fwBlockedNoToken(String forge) {
    return '请在“偏好设置 → 凭据”中添加 $forge 令牌，以便在此处评论和审查。';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return '此令牌只有读取权限。评论和审查需要“$scope”范围。';
  }

  @override
  String get fwBlockedNoForge => '此仓库不在 Mergelio 可写入的代码托管平台上。';

  @override
  String get fwCheckingAccess => '正在检查此令牌的权限…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge 拒绝了请求：此令牌或账户无权在此执行该操作。';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge 拒绝了：$reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge 拒绝了该更改。';
  }

  @override
  String get pfForgeWrites => '允许在代码托管平台上执行操作';

  @override
  String get pfForgeWritesBody =>
      '允许 Mergelio 使用您的令牌创建拉取请求和合并请求，进行评论、回复、提交审查，合并、关闭或重新打开它们，重新运行失败的 CI，以及创建、评论、关闭、重新打开议题并为其添加标签，且每项操作仅在您点击时执行。关闭时：Mergelio 仅从代码托管平台读取数据。';

  @override
  String get fwMaybeSent => '未及时收到响应 — 它可能已经发布。请先查看对话再重新发送。';

  @override
  String fwApprovedCommentFailed(String reason) {
    return '评论未发布：$reason';
  }

  @override
  String get fwMerge => '合并…';

  @override
  String fwMergeTitle(String label, String target) {
    return '要将 $label 合并到 $target 吗？';
  }

  @override
  String get fwMergeMethodMerge => '创建合并提交';

  @override
  String get fwMergeMethodSquash => '压缩并合并';

  @override
  String get fwMergeMethodRebase => '变基并合并';

  @override
  String get fwMergeConfirm => '合并';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge 会在其服务端执行合并 — Mergelio 不会在本地提交任何内容。之后获取即可在此处看到结果。此操作无法在 Mergelio 中撤销。';
  }

  @override
  String get fwMergedDone => '已合并';

  @override
  String get fwMergeHeadMoved => '自打开此审查以来，有新的提交被推送。请重新打开审查，以合并您已查看过的内容。';

  @override
  String get fwMergeNoMethod => '此仓库不允许任何 Mergelio 可用的合并方式。';

  @override
  String get fwClose => '关闭';

  @override
  String get fwReopen => '重新打开';

  @override
  String get fwClosedDone => '已关闭';

  @override
  String get fwReopenedDone => '已重新打开';

  @override
  String get fwRerun => '重新运行失败项';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在重新运行 $count 个失败的运行',
      one: '正在重新运行 1 个失败的运行',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return '此处没有 $forge 可以重新运行的失败运行';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个无法重新运行',
      one: '1 个无法重新运行',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge 现在为此请求显示了不同的差异。请重新打开审查，对当前内容进行评论。';
  }

  @override
  String rcCommentOnLine(int line) {
    return '评论第 $line 行';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return '评论第 $start–$end 行';
  }

  @override
  String get rcCommentThisLine => '评论此行';

  @override
  String get rcCommentHint => '评论这些行';

  @override
  String get rcAddToReview => '添加到审查';

  @override
  String get rcSave => '保存';

  @override
  String get rcEdit => '编辑';

  @override
  String get rcDelete => '删除';

  @override
  String get rcPending => '待提交';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条评论待提交',
      one: '1 条评论待提交',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => '提交审查…';

  @override
  String get rcDiscard => '放弃';

  @override
  String get rcDiscardTitle => '要放弃待提交的评论吗？';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '您撰写的 $count 条评论将会丢失。',
      one: '您撰写的评论将会丢失。',
    );
    return '$_temp0';
  }

  @override
  String get rcStale => '这些评论是针对此请求的另一个版本撰写的，因此已无法发送。请复制所需内容，然后将其放弃。';

  @override
  String rcSubmitTitle(String label) {
    return '审查 $label';
  }

  @override
  String get rcSummaryHint => '摘要（可选）';

  @override
  String get rcSummaryNeeded => '请求更改需要填写摘要。';

  @override
  String get rcSubmit => '提交';

  @override
  String get rcSubmitted => '审查已提交';

  @override
  String get rcDropTitle => '要放弃正在撰写的评论吗？';

  @override
  String get rcDropBody => '您在其中撰写的内容将会丢失。';

  @override
  String fwErrDraftsPending(String forge) {
    return '您在 $forge 上有此请求的未发布草稿评论。请先在那里发布或删除它们 — 发送此审查也会将它们一并发布。';
  }

  @override
  String get rcSubmitDropTitle => '要在不包含正在撰写的评论的情况下提交吗？';

  @override
  String get rcSubmitDropBody => '它尚未加入审查，将会丢失。请先添加或保存，以便与其他评论一起发送。';

  @override
  String get rcSubmitDropConfirm => '不包含它直接提交';

  @override
  String rcWhyTwoDot(String mode) {
    return '行评论需在“$mode”视图中撰写 — 该视图显示请求本身的差异。';
  }

  @override
  String get cprTitlePr => '创建拉取请求';

  @override
  String get cprTitleMr => '创建合并请求';

  @override
  String get cprTitleLabel => '标题';

  @override
  String get cprDescriptionLabel => '描述';

  @override
  String get cprTargetHint => '目标分支';

  @override
  String get cprDraft => '创建为草稿';

  @override
  String cprPublishNote(String branch) {
    return '$branch 尚未在 origin 上。它将先被推送到 origin，并设置为跟踪该远程分支。';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '先推送 $count 个新提交',
      one: '先推送 1 个新提交',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => '创建';

  @override
  String get cprPushAndCreate => '推送并创建';

  @override
  String get cprOpenInBrowser => '在浏览器中打开';

  @override
  String cprCreatedPr(int number) {
    return '已创建拉取请求 #$number';
  }

  @override
  String cprCreatedMr(int number) {
    return '已创建合并请求 !$number';
  }

  @override
  String get cprOpenReview => '审查';

  @override
  String get cprMaybeCreatedPr => '未及时收到响应 — 它可能已经创建。请先查看拉取请求再重新创建。';

  @override
  String get cprMaybeCreatedMr => '未及时收到响应 — 它可能已经创建。请先查看合并请求再重新创建。';

  @override
  String actPushBranch(String branch) {
    return '推送 $branch';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'origin 尚未包含 $branch 的 $count 个提交 — 请求页面只显示 origin 上已有的内容',
      one: 'origin 尚未包含 $branch 的 1 个提交 — 请求页面只显示 origin 上已有的内容',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => '推送';

  @override
  String cprAccessUnknown(String forge) {
    return '无法检查 $forge 令牌的权限，因此改为打开了请求页面';
  }

  @override
  String get cprOpenedInBrowser => '已在浏览器中打开';

  @override
  String get cprHintOffPr =>
      '要在 Mergelio 中创建拉取请求，请在“偏好设置 → 凭据”中开启“允许在代码托管平台上执行操作”。';

  @override
  String get cprHintOffMr =>
      '要在 Mergelio 中创建合并请求，请在“偏好设置 → 凭据”中开启“允许在代码托管平台上执行操作”。';

  @override
  String cprHintNoTokenPr(String forge) {
    return '要在 Mergelio 中创建拉取请求，请在“偏好设置 → 凭据”中添加 $forge 令牌。';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return '要在 Mergelio 中创建合并请求，请在“偏好设置 → 凭据”中添加 $forge 令牌。';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return '此令牌只有读取权限。在 Mergelio 中创建拉取请求需要“$scope”范围。';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return '此令牌只有读取权限。在 Mergelio 中创建合并请求需要“$scope”范围。';
  }

  @override
  String get ixClose => '关闭议题';

  @override
  String get ixReopen => '重新打开议题';

  @override
  String get ixClosedDone => '议题已关闭';

  @override
  String get ixReopenedDone => '议题已重新打开';

  @override
  String get ixLabels => '标签…';

  @override
  String ixLabelsTitle(int number) {
    return '#$number 的标签';
  }

  @override
  String get ixLabelsNone => '此仓库尚无标签。标签需在代码托管平台上创建。';

  @override
  String get ixLabelsSave => '保存';

  @override
  String get ixLabelsDone => '标签已更新';

  @override
  String get ixNew => '新建议题';

  @override
  String ixCreated(int number) {
    return '已创建议题 #$number';
  }

  @override
  String get ixOpenIssue => '打开';

  @override
  String get ixMaybeCreated => '未及时收到响应 — 它可能已经创建。请先查看议题再重新创建。';

  @override
  String ixAccessUnknown(String forge) {
    return '无法检查 $forge 令牌的权限，因此改为打开了新建议题页面';
  }

  @override
  String get ixHintOff => '要在 Mergelio 中创建议题，请在“偏好设置 → 凭据”中开启“允许在代码托管平台上执行操作”。';

  @override
  String ixHintNoToken(String forge) {
    return '要在 Mergelio 中创建议题，请在“偏好设置 → 凭据”中添加 $forge 令牌。';
  }

  @override
  String ixHintReadOnly(String scope) {
    return '此令牌只有读取权限。在 Mergelio 中创建议题需要“$scope”范围。';
  }

  @override
  String get forgeCouldNotOpenNewIssue => '无法在浏览器中打开新建议题页面';

  @override
  String get prefsTabAi => 'AI';

  @override
  String get aiOllamaTitle => '本地模型（Ollama）';

  @override
  String get aiOllamaEnable => '使用本地 Ollama 模型';

  @override
  String get aiOllamaEnableHint => 'Mergelio 只与下方地址的 Ollama 服务器通信。关闭时不会连接任何服务。';

  @override
  String get aiOllamaAddress => '服务器地址';

  @override
  String get aiOllamaAddressInvalid =>
      '请输入不含用户名或密码的 http:// 或 https:// 地址，例如 http://localhost:11434';

  @override
  String get aiOllamaChecking => '正在检查…';

  @override
  String aiOllamaConnected(String version) {
    return '已连接 — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return 'Ollama 未在 $address 上运行';
  }

  @override
  String get aiOllamaNotOllama => '此地址有服务响应，但它不是 Ollama';

  @override
  String aiOllamaHttpError(int code) {
    return '服务器返回了 HTTP $code。如果 Ollama 位于代理之后，请检查代理是否放行请求。';
  }

  @override
  String get aiOllamaRefresh => '重新检查';

  @override
  String get aiOllamaModel => '模型';

  @override
  String get aiOllamaNoModels =>
      '尚未下载任何模型。请在终端中运行“ollama pull <model>”，然后重新检查。';

  @override
  String get aiOllamaModelsFailed => '无法列出已下载的模型';

  @override
  String get aiOllamaModelNone => '选择模型';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model 已不再下载于此服务器上';
  }

  @override
  String get aiGenButton => '使用 AI 撰写信息';

  @override
  String get aiGenTitle => '正在撰写提交信息';

  @override
  String aiGenWorking(String model) {
    return '$model 正在撰写信息…';
  }

  @override
  String aiGenRemote(String host) {
    return '为此，您的更改将被发送到 $host。';
  }

  @override
  String aiGenFailed(String reason) {
    return '未能撰写信息：$reason';
  }

  @override
  String get aiGenNothing => '模型的回答中没有包含信息';

  @override
  String get aiGenOwnTitle => '自行撰写信息';

  @override
  String get aiGenOwnHint => '这是 Git 将被压缩的提交合并后生成的信息。您可以修改它，或保持原样。';

  @override
  String get aiGenKeep => '保留 Git 的信息';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return '压缩提交 $index / $count：$subject';
  }

  @override
  String get rbAiSquash => '使用 AI 撰写压缩后的提交信息';

  @override
  String rbAiSquashHint(String model) {
    return '变基完成后，$model 会为每个通过 squash 生成的提交撰写新信息。您可以取消它并自行撰写。';
  }

  @override
  String get aiMergeButton => '使用 AI 建议合并结果';

  @override
  String get aiMergeAll => '全部使用 AI 建议';

  @override
  String get aiMergeTitle => '正在合并冲突';

  @override
  String aiMergeWorking(String model) {
    return '$model 正在合并冲突…';
  }

  @override
  String get aiMergeSuggestion => 'AI 建议 — 请检查后使用或修改。在您操作之前，不会解决任何冲突。';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return '$path 中的冲突 $index / $count';
  }

  @override
  String get mergeLineByLine => '每一行都只在一侧被更改，因此这是基于共同祖先逐行合并的结果。请检查后使用。';

  @override
  String get aiMergeReplaceTitle => '要替换您的编辑吗？';

  @override
  String get aiMergeReplaceBody => '此冲突的结果中包含您的更改。新的建议会替换这些更改。';

  @override
  String get aiMergeReplace => '替换';

  @override
  String get insTitle => '仓库统计';

  @override
  String get insPaletteOpen => '仓库统计…';

  @override
  String get insPeriodAll => '全部历史';

  @override
  String get insPeriodYear => '最近 12 个月';

  @override
  String get insPeriodQuarter => '最近 90 天';

  @override
  String get insPeriodMonth => '最近 30 天';

  @override
  String get insStatCommits => '提交';

  @override
  String get insStatContributors => '贡献者';

  @override
  String get insStatLines => '变更行数';

  @override
  String get insStatFiles => '变更文件';

  @override
  String get insActivity => '提交活动';

  @override
  String get insPerWeek => '每周';

  @override
  String get insPerMonth => '每月';

  @override
  String get insPerYear => '每年';

  @override
  String get insLoadFailed => '无法读取历史。';

  @override
  String get insRetry => '重试';

  @override
  String insWeekOf(String date) {
    return '$date 起的一周';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个提交',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => '贡献者';

  @override
  String get insFiles => '变更最多的文件';

  @override
  String insShowAll(int count) {
    return '显示全部（$count）';
  }

  @override
  String get insShowFewer => '收起';

  @override
  String get insOnlyAuthor => '只显示此人的工作';

  @override
  String get insShowEveryone => '显示所有人';

  @override
  String get insEmpty => '此期间没有提交。';

  @override
  String get insFootnote => '不计算合并提交。日期为每项更改的编写时间（作者日期）。名字以仓库的 .mailmap 为准。';

  @override
  String insTruncated(String count) {
    return '只统计最近的 $count 个提交。';
  }
}
