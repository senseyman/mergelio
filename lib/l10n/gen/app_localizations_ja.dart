// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get close => '閉じる';

  @override
  String get apply => '適用';

  @override
  String get import => 'インポート';

  @override
  String get export => 'エクスポート';

  @override
  String get tooltipTerminal => 'ターミナル (⌘`)';

  @override
  String get tooltipSearch => '検索 (⌘F)';

  @override
  String get tooltipPalette => 'コマンドパレット (⌘K)';

  @override
  String get tooltipPreferences => '設定 (⌘,)';

  @override
  String get tooltipProfiles => 'プロファイル';

  @override
  String get tooltipProjectFiles => 'プロジェクトファイル';

  @override
  String get tooltipHistory => '履歴';

  @override
  String get opFetch => 'フェッチ';

  @override
  String get opPull => 'プル';

  @override
  String get opPullRebase => 'プル (リベース)';

  @override
  String get opPush => 'プッシュ';

  @override
  String get opPushOrigin => 'origin にプッシュ';

  @override
  String get opForcePush => '強制プッシュ (with lease)';

  @override
  String get opPushOptions => 'プッシュ…';

  @override
  String get welcomeOpen => '開く';

  @override
  String get welcomeRecents => '最近使ったリポジトリ';

  @override
  String get welcomeNoRecents => '最近使ったリポジトリはまだありません';

  @override
  String get prefsTitle => '設定';

  @override
  String get prefsTabGeneral => '一般';

  @override
  String get prefsTabAppearance => '外観';

  @override
  String get prefsTabShortcuts => 'ショートカット';

  @override
  String get prefsTabCredentials => '認証情報';

  @override
  String get prefsAutoFetch => '自動フェッチ';

  @override
  String get prefsFetchNotesWithFetch => 'フェッチのたびにノートもフェッチ';

  @override
  String get prefsAutoFetchInterval => '自動フェッチの間隔';

  @override
  String get prefsConfirmDestructive => '破壊的な操作の前に確認';

  @override
  String get prefsRestoreTabs => '起動時にタブを復元';

  @override
  String get prefsZoom => 'ズーム';

  @override
  String get prefsGroupStyle => 'グループ切り替え';

  @override
  String get prefsPullStrategy => 'プルの方法';

  @override
  String get prefsPullAutostash => 'プル時に自動スタッシュ';

  @override
  String get prefsDateFormat => '日付の形式';

  @override
  String get prefsGraphColumns => 'グラフの列';

  @override
  String get prefsCompactRows => '行をコンパクトに表示';

  @override
  String get prefsLanguage => '言語';

  @override
  String get prefsTheme => 'テーマ';

  @override
  String get prefsAccent => 'アクセント';

  @override
  String get prefsBranchColours => 'ブランチの色';

  @override
  String get prefsResetColours => '色をリセット';

  @override
  String get prefsSavedThemes => '保存したテーマ';

  @override
  String get prefsSaveCurrent => '現在のテーマを保存…';

  @override
  String get strategyMerge => 'マージ';

  @override
  String get strategyRebase => 'リベース';

  @override
  String get dateMedium => '標準';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => '短縮';

  @override
  String get prefsClockFormat => '時刻';

  @override
  String get clock24 => '24 時間制';

  @override
  String get clock12 => '12 時間制';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeSystem => 'システム';

  @override
  String get languageSystem => 'システム';

  @override
  String get graphHistory => '履歴';

  @override
  String get graphLoadingOlder => '古いコミットを読み込み中…';

  @override
  String get graphCompact => 'コンパクト';

  @override
  String get filterHideMerges => 'マージを非表示';

  @override
  String get filterHideTags => 'タグを非表示';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => '差分内を検索…';

  @override
  String get searchContentHelp => 'このテキストを追加または削除したコミット';

  @override
  String get searchContentRegexHelp => 'この正規表現に一致する行を追加または削除したコミット';

  @override
  String get searchRunning => '検索中…';

  @override
  String get searchNoMatches => '一致なし';

  @override
  String get searchAuthorHelp => '名前またはメールアドレス。履歴全体から検索します';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '古い履歴に最大 $count 件の一致があります — さらに読み込む',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => '日付';

  @override
  String get filterDateHelp => 'コミットの作成日でフィルター';

  @override
  String get filterDateAny => 'すべての期間';

  @override
  String get filterDateWeek => '過去 7 日間';

  @override
  String get filterDateMonth => '過去 30 日間';

  @override
  String get filterDateYear => '過去 12 か月';

  @override
  String get filterDateCustom => '期間を指定…';

  @override
  String filterDateSince(String date) {
    return '$date 以降';
  }

  @override
  String filterDateUntil(String date) {
    return '$date まで';
  }

  @override
  String get menuCheckout => 'このコミットをチェックアウト';

  @override
  String get menuCreateBranch => 'ここにブランチを作成';

  @override
  String get menuCreateTag => 'ここにタグを作成';

  @override
  String get menuCherryPick => 'チェリーピック';

  @override
  String get menuRevert => 'リバート';

  @override
  String get menuRebaseHere => 'ここにリベース…';

  @override
  String get menuCreateFixup => 'このコミットの fixup を準備';

  @override
  String get menuResetMixed => 'ここにリセット (--mixed)';

  @override
  String get menuResetHard => 'ここにリセット (--hard)';

  @override
  String get menuEditMessage => 'メッセージを編集…';

  @override
  String get menuSplitCommit => 'コミットを分割…';

  @override
  String get menuCopySummary => '概要をコピー';

  @override
  String get menuCopyDescription => '説明をコピー';

  @override
  String get menuCopyMessage => 'メッセージをコピー';

  @override
  String get menuCopySha => 'SHA をコピー';

  @override
  String get menuMarkCompare => '比較対象としてマーク';

  @override
  String get menuClearCompareMark => '比較対象のマークを解除';

  @override
  String menuCompareWith(String ref) {
    return '$ref と比較';
  }

  @override
  String get rewordTitle => 'コミットメッセージを編集';

  @override
  String get commitMessageUnreadable => 'このコミットのメッセージを読み込めませんでした';

  @override
  String get rewordPushedTitle => 'プッシュ済みのコミットを書き換えますか？';

  @override
  String rewordPushedBody(String branches) {
    return 'このコミットはすでに $branches にあります。メッセージを変更すると履歴が書き換わるため、ブランチの強制プッシュが必要になり、このブランチをプルした人は全員リセットが必要になります。';
  }

  @override
  String get rewordPushedConfirm => '書き換える';

  @override
  String splitPushedBody(String branches) {
    return 'このコミットはすでに $branches にあります。分割すると履歴が書き換わるため、ブランチの強制プッシュが必要になり、このブランチをプルした人は全員リセットが必要になります。';
  }

  @override
  String get mergeResolveConflicts => '競合を解決';

  @override
  String get mergeRebase => 'リベース';

  @override
  String mergeCherryPick(String sha) {
    return 'チェリーピック $sha';
  }

  @override
  String mergeRevert(String sha) {
    return '$sha をリバート';
  }

  @override
  String mergeInto(String branch, String into) {
    return '$branch をマージ → $into';
  }

  @override
  String mergeBranch(String branch) {
    return '$branch をマージ';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total 解決済み';
  }

  @override
  String get mergeNextUnresolved => '次の未解決';

  @override
  String get mergeAbort => '中止';

  @override
  String get mergeResolve => '解決';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return 'コミット $sha、作成者 $author: $message';
  }

  @override
  String get a11yWorkingChanges => 'ワーキングツリーの変更';

  @override
  String get a11yCommitGraph => 'コミット履歴グラフ';

  @override
  String get shellAddRepository => 'リポジトリを追加';

  @override
  String get shellOpenRepoMenu => '開く…';

  @override
  String get shellCloneRepoMenu => 'クローン…';

  @override
  String get shellCreateRepoMenu => '作成…';

  @override
  String get shellOpenRecentMenu => '最近使った項目を開く';

  @override
  String get shellRepoGroup => 'リポジトリグループ';

  @override
  String get shellAllGroups => 'すべて';

  @override
  String get shellNewGroup => '新規グループ';

  @override
  String get shellNewGroupMenu => '新規グループ…';

  @override
  String get shellGroupName => 'グループ名';

  @override
  String get shellRenameGroup => 'グループ名を変更';

  @override
  String get shellRenameMenu => '名前を変更…';

  @override
  String get shellRenameGroupMenu => 'グループ名を変更…';

  @override
  String get shellDeleteGroupTitle => 'グループを削除しますか？';

  @override
  String get shellDeleteGroupMenu => 'グループを削除…';

  @override
  String shellDeleteGroupBody(String name) {
    return '「$name」は切り替えメニューから削除されます。グループ内のリポジトリはグループなしで開いたままになります。';
  }

  @override
  String get shellCloseTab => 'タブを閉じる';

  @override
  String get shellCloseOthers => '他のタブを閉じる';

  @override
  String shellRemoveFromGroup(String name) {
    return '$name から削除';
  }

  @override
  String shellMoveToGroup(String name) {
    return '$name に移動';
  }

  @override
  String get tabWorktree => 'ワークツリー';

  @override
  String tabWorktreeOf(String parent) {
    return '$parent のワークツリー';
  }

  @override
  String get wtAdd => 'ワークツリーを追加';

  @override
  String get wtLocation => '場所';

  @override
  String get wtBrowse => '参照…';

  @override
  String get wtNewBranch => '新規ブランチ';

  @override
  String get wtFrom => '作成元';

  @override
  String get wtExistingBranch => '既存のブランチ';

  @override
  String get wtDetachedAt => 'デタッチ先';

  @override
  String wtHeldBy(String name) {
    return '— $name 内';
  }

  @override
  String get wtBranchExists => 'そのブランチはすでに存在します';

  @override
  String get wtDirNotEmpty => 'そのディレクトリは空ではありません';

  @override
  String get wtSubmodulesNote =>
      '新しいワークツリーではサブモジュールはチェックアウトされません。ワークツリー内でご自身で初期化してください。';

  @override
  String get wtOpenInNewTab => '新しいタブで開く';

  @override
  String get wtRemoveTitle => 'ワークツリーを削除しますか？';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'チェックアウト中: $branch';
  }

  @override
  String get wtDirDeleted => 'ディレクトリは削除されます。';

  @override
  String get wtRemove => '削除';

  @override
  String get wtHasChangesTitle => 'ワークツリーに変更があります';

  @override
  String get wtForcingDiscards => '強制するとそれらの変更は破棄されます。';

  @override
  String get wtForceRemove => '強制削除';

  @override
  String get wtMoveTitle => 'ワークツリーを移動';

  @override
  String get wtAlreadyThere => 'すでにその場所にあります';

  @override
  String wtNewLocationFor(String name) {
    return '$name の新しい場所';
  }

  @override
  String get wtMove => '移動';

  @override
  String get wtAlreadyCheckedOut => 'すでにチェックアウトされています';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch は次の場所のワークツリーでチェックアウトされています';
  }

  @override
  String get wtTwoPlacesWarning =>
      'それでもチェックアウトすると、ブランチが同時に 2 か所に存在することになります。一方で作成したコミットは、もう一方には反映されません。';

  @override
  String get wtCheckoutAnyway => 'チェックアウトする';

  @override
  String get wtOpenWorktree => 'ワークツリーを開く';

  @override
  String get wtPruneTitle => '古いワークツリーをプルーン';

  @override
  String get wtNothingToPrune => 'プルーンするものはありません。';

  @override
  String get wtEntriesWillBeRemoved => '次のエントリが削除されます:';

  @override
  String get wtPrune => 'プルーン';

  @override
  String get sbRepository => 'リポジトリ';

  @override
  String get sbCollapse => '折りたたむ';

  @override
  String get sbCouldNotRead => 'リポジトリを読み込めませんでした';

  @override
  String get sbRetry => '再試行';

  @override
  String get sbBranches => 'ブランチ';

  @override
  String get sbNoBranches => 'ブランチなし';

  @override
  String get sbRemotes => 'リモート';

  @override
  String get sbNoRemotes => 'リモートなし';

  @override
  String get sbTags => 'タグ';

  @override
  String get sbNoTags => 'タグなし';

  @override
  String get sbStashes => 'スタッシュ';

  @override
  String get sbNoStashes => 'スタッシュなし';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'reflog エントリなし';

  @override
  String get sbCopySha => 'SHA をコピー';

  @override
  String get sbReflogFailed => 'reflog を読み込めませんでした';

  @override
  String sbReflogTruncated(int count) {
    return '最初の $count 件のエントリを表示しています';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return '$sha をチェックアウトしますか？';
  }

  @override
  String get sbReflogDetachBody =>
      'このコミットで HEAD がデタッチされた状態になります。ブランチは移動しないため、いつでも元のブランチに戻れます。';

  @override
  String get sbReflogDetach => 'チェックアウト';

  @override
  String get sbReflogFilter => 'エントリをフィルター';

  @override
  String get sbReflogNoMatches => '一致するエントリなし';

  @override
  String get sbBranchFilter => 'ブランチをフィルター';

  @override
  String get sbBranchNoMatches => '一致するブランチなし';

  @override
  String get sbClearFilter => 'フィルターをクリア';

  @override
  String get grfHide => 'グラフで非表示';

  @override
  String get grfShow => 'グラフに表示';

  @override
  String get grfSolo => 'グラフで単独表示';

  @override
  String get grfUnsolo => '単独表示を解除';

  @override
  String get grfHiddenMark => 'グラフで非表示';

  @override
  String get grfSoloMark => 'グラフで単独表示中';

  @override
  String grfBarSolo(String names) {
    return 'グラフには $names のみ表示されています';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のブランチがグラフで非表示になっています',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'すべて表示';

  @override
  String get sbSubmodules => 'サブモジュール';

  @override
  String get sbNoSubmodules => 'サブモジュールなし';

  @override
  String get sbAddRemoteRow => 'リモートを追加…';

  @override
  String get sbAddRemoteTitle => 'リモートを追加';

  @override
  String get sbAdd => '追加';

  @override
  String get sbAddSubmoduleRow => 'サブモジュールを追加…';

  @override
  String get sbPop => 'ポップ';

  @override
  String get sbInit => '初期化';

  @override
  String get sbUpdate => '更新';

  @override
  String get sbUpdateToRemote => 'リモートに合わせて更新';

  @override
  String get sbSync => '同期';

  @override
  String get sbDeinit => '初期化解除';

  @override
  String get sbReset => 'リセット';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return '$branch を $upstream にリセットしますか？';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$branch の未プッシュのコミット $count 件が削除されます。この操作は元に戻せます。',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch は $upstream に移動されます。この操作は元に戻せます。';
  }

  @override
  String get sbCheckout => 'チェックアウト';

  @override
  String get sbMergeIntoCurrent => '現在のブランチにマージ';

  @override
  String get sbRebaseOntoCurrent => '現在のブランチにリベース';

  @override
  String get sbCompareWithCurrent => '現在のブランチと比較';

  @override
  String get sbSetUpstreamItem => 'アップストリームを設定…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return '$branch のアップストリームを設定';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return '例: origin/$branch';
  }

  @override
  String get sbResetToRemote => 'リモートにリセット…';

  @override
  String get sbRenameItem => '名前を変更…';

  @override
  String get sbRenameBranchTitle => 'ブランチ名を変更';

  @override
  String get sbDeleteBranch => 'ブランチを削除';

  @override
  String sbDeleteBranchTitle(String branch) {
    return '$branch を削除しますか？';
  }

  @override
  String get sbDeleteBranchBody => 'ブランチの参照が削除されます。この操作は元に戻せます。';

  @override
  String get sbDeleteBranchAndRemote => 'ブランチとリモートを削除…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return '$branch と $upstream を削除しますか？';
  }

  @override
  String get sbDeleteBothBody => 'ブランチはローカルとリモートの両方から削除されます。元に戻せるのはローカル側のみです。';

  @override
  String get sbDeleteBoth => '両方を削除';

  @override
  String sbCheckedOutIn(String name) {
    return '$name でチェックアウト中';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return '「$source」を「$target」にマージ';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return '「$source」を「$target」にリベース';
  }

  @override
  String bdFastForward(String source, String target) {
    return '「$target」を「$source」に早送り';
  }

  @override
  String bdMoveHere(String source, String target) {
    return '「$source」を「$target」に移動';
  }

  @override
  String bdResetSoft(String source, String target) {
    return '「$source」を「$target」にリセット (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return '「$source」を「$target」にリセット (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return '「$source」を「$target」にリセット (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return '「$target」を「$source」にチェリーピック';
  }

  @override
  String bdMergeBody(String source, String target) {
    return '「$target」に切り替えて、「$source」をマージします。';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return '「$source」に切り替えて、そのコミットを「$target」の上に再適用します。';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return '「$target」を「$source」まで進めます。新しいコミットは作成されません。';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return '切り替えずに「$source」が「$target」を指すようにします。「$source」にしかなかったコミットは到達不能になる場合があります。元に戻すと復元されます。';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return '「$source」を「$target」に移動します。取り残されるコミットの変更はステージ済みのまま残ります。';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return '「$source」を「$target」に移動します。取り残されるコミットの変更は未ステージのままワーキングツリーに残ります。';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return '「$source」を「$target」に移動し、取り残されるコミットを破棄します。コミットされていない作業は先にスタッシュされます。';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return '「$source」に切り替えて、その上にコミット「$target」を適用します。';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'クリックで先端を表示 · ダブルクリックで $branch に切り替え';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'クリックで先端を表示 · ダブルクリックで $name をチェックアウト';
  }

  @override
  String get sbHasLocalBranch => 'ローカルブランチあり';

  @override
  String sbSwitchTo(String branch) {
    return '$branch に切り替え';
  }

  @override
  String sbCheckOutNamed(String name) {
    return '$name をチェックアウト';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return '$name を現在のブランチにマージ';
  }

  @override
  String sbResetToThis(String branch) {
    return '$branch をここにリセット';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return '$name を削除しますか？';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'ブランチは $remote 上で削除されます。同じ名前のローカルブランチは残ります。この操作は元に戻せません。';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return '$name を削除…';
  }

  @override
  String sbFetchRemote(String remote) {
    return '$remote をフェッチ';
  }

  @override
  String get sbPrune => 'プルーン';

  @override
  String get sbCopyUrl => 'URL をコピー';

  @override
  String get sbEditRemoteTitle => 'リモートを編集';

  @override
  String get sbEditRemoteItem => 'リモートを編集…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'リモート $remote を削除しますか？';
  }

  @override
  String get sbRemoveRemoteBody =>
      'リモート追跡ブランチも一緒に削除されます。元に戻すとリモートは復元されます。ブランチを戻すにはフェッチしてください。';

  @override
  String get sbRemove => '削除';

  @override
  String get sbRemoveRemoteItem => 'リモートを削除…';

  @override
  String get sbPushTag => 'タグをプッシュ';

  @override
  String get sbDeleteRemoteTag => 'リモートのタグを削除…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return '$remote のタグ $tag を削除しますか？';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'タグはリモートから削除されます。ローカルのタグは残ります。この操作は元に戻せません。';

  @override
  String get sbCopyName => '名前をコピー';

  @override
  String sbCopyNamed(String name) {
    return '「$name」をコピー';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'タグ $tag を削除しますか？';
  }

  @override
  String get sbDeleteTagBody => 'タグはローカルから削除されます。この操作は元に戻せます。';

  @override
  String get sbDeleteTag => 'タグを削除';

  @override
  String get sbRenameTagTitle => 'タグ名を変更';

  @override
  String get sbCheckoutDetached => 'チェックアウト (デタッチされた HEAD)';

  @override
  String get sbCreateBranchFromTag => 'タグからブランチを作成…';

  @override
  String sbDropStashTitle(String ref) {
    return '$ref を削除しますか？';
  }

  @override
  String get sbDropStashBody => 'スタッシュは削除されます。「元に戻す」通知から復元できます。';

  @override
  String get sbDrop => '削除';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return '$name を削除しますか？';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return '$path のサブモジュールは初期化解除され、.gitmodules から削除されます。この操作は元に戻せません。';
  }

  @override
  String get discard => '破棄';

  @override
  String get create => '作成';

  @override
  String get edit => '編集';

  @override
  String get rename => '名前を変更';

  @override
  String get commonUnsavedChanges => '未保存の変更';

  @override
  String get commonFileChangedOnDisk => 'ディスク上のファイルが変更されました';

  @override
  String get commonOverwrite => '上書き';

  @override
  String get diffDiscardEditsTitle => '編集内容を破棄しますか？';

  @override
  String diffDiscardEditsBody(String path) {
    return 'ここで入力した内容はまだ $path に書き込まれていません。';
  }

  @override
  String get diffSelectAll => 'すべて選択';

  @override
  String diffDiscardFileTitle(String path) {
    return '$path を破棄しますか？';
  }

  @override
  String get diffDiscardFileBody => '未追跡のファイルが削除されます。この操作は元に戻せます。';

  @override
  String get filesEditor => 'エディター';

  @override
  String filesClosePath(String path) {
    return '$path を閉じる';
  }

  @override
  String get filesName => '名前';

  @override
  String get filesRenameTitle => '名前を変更';

  @override
  String get filesNewName => '新しい名前';

  @override
  String filesDeleteTitle(String name) {
    return '$name を削除しますか？';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return '$name の変更を破棄しますか？';
  }

  @override
  String get filesRefresh => '更新';

  @override
  String get filesCollapse => '折りたたむ';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未追跡ファイル $count 件も削除',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'ハンクを破棄しますか？';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行を破棄しますか？',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody => '選択した変更をワーキングツリーから削除します。元に戻すことができます。';

  @override
  String get bbOpenRepoFirst => '先にリポジトリを開いてください';

  @override
  String get bbOperationRunning => 'すでに操作を実行中です';

  @override
  String get bbNoRemote => 'リモートが設定されていません';

  @override
  String bbUndoLabelled(String label) {
    return '$label を元に戻す (⌘Z)';
  }

  @override
  String get bbUndo => '元に戻す (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return '$label をやり直す (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'やり直す (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'origin をフェッチ';

  @override
  String get bbFetchAllRemotes => 'すべてのリモートをフェッチ';

  @override
  String get bbPullAllRemotes => 'プル (すべてのリモート)';

  @override
  String get bbPullFfOnly => 'プル (早送りのみ)';

  @override
  String get bbPullMerge => 'プル (マージ)';

  @override
  String get bbForcePushTitle => '強制プッシュしますか？';

  @override
  String get bbForcePushBody =>
      'リモートブランチをローカルの履歴で上書きします (--force-with-lease を使用するため、リモートが予期せず変更されていた場合は拒否されます)。';

  @override
  String get bbForcePush => '強制プッシュ';

  @override
  String get bbBranch => 'ブランチ';

  @override
  String get bbMerge => 'マージ';

  @override
  String get bbStash => 'スタッシュ';

  @override
  String get sbarNoProfile => 'プロファイルなし';

  @override
  String get sbarNoRepository => 'リポジトリなし';

  @override
  String get sbarDark => 'ダーク';

  @override
  String get sbarLight => 'ライト';

  @override
  String sbarCancelBusy(String label) {
    return '$label をキャンセル';
  }

  @override
  String get tbComingLater => '今後のバージョンで対応予定';

  @override
  String get tbTerminal => 'ターミナル';

  @override
  String get tbGlobalSearch => '全体検索';

  @override
  String get tbCommandPalette => 'コマンドパレット';

  @override
  String get railExpand => '展開';

  @override
  String gaCheckoutBranch(String name) {
    return 'チェックアウト: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return '移動: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'たった今';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes 分前';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours 時間前';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days 日前';
  }

  @override
  String get rmcNotFetched => 'このリポジトリはまだフェッチされていません。';

  @override
  String rmcLastFetched(String age) {
    return '最終フェッチ: $age。';
  }

  @override
  String rmcMergeFrom(String remote) {
    return '$remote からマージしますか？';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source はリモート追跡ブランチです。内容は $remote から最後にフェッチした時点のものです。';
  }

  @override
  String get rmcMergeAsIs => 'このままマージ';

  @override
  String get rmcFetchAndMerge => 'フェッチしてマージ';

  @override
  String get ropCreateBranchTitle => 'ブランチを作成';

  @override
  String get ropCurrentBranch => '現在のブランチ';

  @override
  String ropMergeIntoTitle(String branch) {
    return '$branch にマージ';
  }

  @override
  String get ropCreateTagTitle => 'タグを作成';

  @override
  String get ropTagName => 'タグ名';

  @override
  String get ropType => '種類';

  @override
  String get ropTagMessage => 'タグメッセージ';

  @override
  String get ropTagLightweight => '軽量';

  @override
  String get ropTagAnnotated => '注釈付き';

  @override
  String get ropTagSign => 'タグに署名';

  @override
  String get ropTagSigningKey => '署名鍵';

  @override
  String get ropTagDefaultKey => 'デフォルトの鍵';

  @override
  String get ropPushTitle => 'プッシュ';

  @override
  String get ropPushRemote => 'リモート';

  @override
  String get ropPushTags => 'すべてのタグもプッシュ';

  @override
  String get ropPushNotes => 'ノートもプッシュ';

  @override
  String get ropPushForce => '強制 (with lease)';

  @override
  String get ropPushNoRemotes => 'このリポジトリにはリモートがありません。プッシュする前にリモートを追加してください。';

  @override
  String get ropStashChangesTitle => '変更をスタッシュ';

  @override
  String get ropBranchName => 'ブランチ名';

  @override
  String get ropStartFrom => '開始位置';

  @override
  String get ropCheckoutAfterCreating => '作成後にチェックアウト';

  @override
  String get ropNoOtherBranches => 'マージできる他のブランチがありません。';

  @override
  String get ropBranchToMerge => 'マージするブランチ';

  @override
  String get ropMerge => 'マージ';

  @override
  String get ropSquash => 'スカッシュ (ステージのみ、コミットしない)';

  @override
  String get ropNoCommit => 'マージをステージし、コミットしない';

  @override
  String get ropFavorLabel => '両側で同じ行が変更されている場合';

  @override
  String get ropFavorAsk => '確認する';

  @override
  String get ropFavorOurs => '自分側 (ours)';

  @override
  String get ropFavorTheirs => '相手側 (theirs)';

  @override
  String get ropMessageOptional => 'メッセージ (任意)';

  @override
  String get ropOnlyStaged => 'ステージ済みの変更のみ';

  @override
  String get ropStash => 'スタッシュ';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'マージ $sha をリバート';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'マージ $sha をチェリーピック';
  }

  @override
  String get ropMainlineRevertBody =>
      'マージは 2 つの履歴を結合したものなので、どちらを残すかを git に指定する必要があります。もう一方の親から取り込まれた変更が取り消されます。';

  @override
  String get ropMainlineCherryPickBody =>
      'マージには再適用できる単一の変更セットがないため、比較対象となる親を git に指定する必要があります。もう一方の親から取り込まれた変更が適用されます。';

  @override
  String ropMainlineParent(int n) {
    return '親 $n';
  }

  @override
  String get ropMainlineParentFirst => 'マージ先のブランチ';

  @override
  String get ropMainlineParentOther => 'マージされたブランチ';

  @override
  String get shellPrevOpUnfinished => '前回の操作が完了していない可能性があります';

  @override
  String get wtpChanges => '変更';

  @override
  String get wtpDiscardAll => 'すべての変更を破棄';

  @override
  String get repoRefresh => '更新';

  @override
  String get repoRefreshTooltip => '更新 (⌘R)';

  @override
  String get wtpUnstaged => '未ステージ';

  @override
  String get wtpStageAll => 'すべてステージ';

  @override
  String get wtpStaged => 'ステージ済み';

  @override
  String get wtpUnstageAll => 'すべてステージ解除';

  @override
  String wtpAbortTitle(String name) {
    return '$name を中止しますか？';
  }

  @override
  String wtpAbortBody(String name) {
    return 'ステージ済みの解決内容は破棄され、リポジトリは $name を開始した時点に戻ります。';
  }

  @override
  String get wtpAbort => '中止';

  @override
  String wtpOpPausedBody(String name) {
    return '$name が一時停止しています。ステージ済みのファイルを確認してから続行してください。';
  }

  @override
  String get wtpMergeOpenBody => 'マージが進行中です。ステージ済みのファイルを確認してからコミットしてください。';

  @override
  String get wtpBreakPausedBody =>
      'リベースが break で一時停止しています。必要に応じて確認、コミット、修正を行ってから続行してください。';

  @override
  String get wtpRewordRejectedBody =>
      'リベースが一時停止しています。コミットの新しいメッセージが拒否されました (通常はコミットフックによるものです)。メッセージを自分で修正するか、続行して元のメッセージを維持してください。';

  @override
  String get wtpSplitPausedBody =>
      'リベースが編集対象のコミットで一時停止しています。分割する場合、その変更は未ステージの状態でワーキングツリーに戻っています。好きなだけ分けてステージ・コミットしてから続行してください。';

  @override
  String wtpExecFailedBody(String command) {
    return 'exec ステップ `$command` が失敗しました。問題を修正して修正内容をコミットしてから続行してください — コマンドは再実行されません。';
  }

  @override
  String get wtpShowOutput => '出力を表示';

  @override
  String get wtpHideOutput => '出力を非表示';

  @override
  String wtpContinueOp(String name) {
    return '$name を続行';
  }

  @override
  String get wtpTreeClean => 'ワーキングツリーはクリーンです';

  @override
  String get wtpNothingToCommit => 'コミットするものはありません';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'ファイルの履歴';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'このバージョンを復元';

  @override
  String get rfvRestoreParentVersion => 'このコミット以前のバージョンを復元';

  @override
  String get wtpDiscardChanges => '変更を破棄';

  @override
  String get wtpFinishOpFirst => '先に操作を完了してください';

  @override
  String get wtpFinishOpBody => '上で続行または中止してください。ここでコミットすると、残りのシーケンスが取り残されます。';

  @override
  String get wtpMessageEmpty => 'コミットメッセージが空です';

  @override
  String get wtpNothingStaged => 'コミットするステージ済みの変更がありません';

  @override
  String get wtpCommitted => 'コミットしました';

  @override
  String get wtpCommitFailed => 'コミットに失敗しました';

  @override
  String get wtpSummary => '概要';

  @override
  String get wtpDescription => '説明';

  @override
  String get wtpCoauthorsHint => '共同作成者: Name <email>, Name2 <email2>';

  @override
  String get wtpAmend => '修正';

  @override
  String get wtpSign => '署名';

  @override
  String get wtpTrailers => 'トレーラー';

  @override
  String get wtpSignoff => 'Sign off';

  @override
  String get wtpSignoffTip => 'コミットする ID の Signed-off-by トレーラーを追加します';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => '作成オプション';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return '件名の上限: $limit';
  }

  @override
  String get wtpEditTemplate => 'メッセージテンプレート…';

  @override
  String wtpWrapDescription(int width) {
    return '説明を $width 桁で折り返す';
  }

  @override
  String get wtpRecentMessages => '最近のメッセージ';

  @override
  String get wtpNoRecent => '最近のメッセージはありません';

  @override
  String get wtpScopeHint => 'スコープ';

  @override
  String get wtpTypeNone => '種類なし';

  @override
  String get wtpBreaking => '破壊的変更';

  @override
  String get wtpBreakingTip => '件名に ! を付けて破壊的変更として示します';

  @override
  String get wtpTemplateUntouched => '先にテンプレートを編集してください';

  @override
  String get wtpTemplateUntouchedBody => 'メッセージがテンプレートのままです。';

  @override
  String get wtpTemplateTitle => 'メッセージテンプレート';

  @override
  String wtpTemplateBody(String char) {
    return 'このリポジトリでの新しいコミットメッセージはすべてこの内容から始まります。$char で始まる行はガイド用で、コミットには含まれません。空にすると git の commit.template、またはリポジトリのルートにある .gitmessage が使用されます。';
  }

  @override
  String get wtpTemplateClear => 'クリア';

  @override
  String get wtpCommit => 'コミット';

  @override
  String get wtpDiscardAllTitle => 'すべての変更を破棄しますか？';

  @override
  String get wtpDiscardAllBody =>
      'すべての追跡対象ファイルをコミット済みの状態に戻し、ステージ済みと未ステージの変更を破棄します。元に戻すことができます。';

  @override
  String wtpDiscardFileTitle(String path) {
    return '$path の変更を破棄しますか？';
  }

  @override
  String get wtpDiscardFileBody =>
      'ファイルをコミット済みの状態に戻し、ステージ済みと未ステージの変更を破棄します。元に戻すことができます。';

  @override
  String get wtsWorktrees => 'ワークツリー';

  @override
  String get wtsNoWorktrees => 'ワークツリーはありません';

  @override
  String get wtsPruneMenu => '古いワークツリーをプルーン…';

  @override
  String wtsLockTitle(String name) {
    return '$name をロック';
  }

  @override
  String get wtsReasonOptional => '理由 (任意)';

  @override
  String get wtsLock => 'ロック';

  @override
  String get wtsLocked => 'ロック中';

  @override
  String get wtsPrunable => 'プルーン可能';

  @override
  String get wtsOpenInTab => 'タブで開く';

  @override
  String get wtsRevealInFinder => 'Finder で表示';

  @override
  String get wtsMoveMenu => '移動…';

  @override
  String get wtsUnlock => 'ロック解除';

  @override
  String get wtsLockMenu => 'ロック…';

  @override
  String get wtsRemoveMenu => '削除…';

  @override
  String get cdCommit => 'コミット';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => '作成者';

  @override
  String get cdDate => '日付';

  @override
  String get cdTagger => 'タグ作成者';

  @override
  String get cdTagUnreadable => 'このタグを読み取れませんでした';

  @override
  String get cdParent => '親';

  @override
  String get cdCoauthored => '共同作成';

  @override
  String get cdChangedFiles => '変更されたファイル';

  @override
  String get cdCouldNotRead => '変更を読み取れませんでした';

  @override
  String get cdNoChanges => '変更なし';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => '比較';

  @override
  String get cmpSwap => '左右を入れ替え';

  @override
  String get cmpNoDifferences => '差分はありません';

  @override
  String get cmpCouldNotRead => '比較結果を読み取れませんでした';

  @override
  String get asdTitle => 'サブモジュールを追加';

  @override
  String get asdRepoUrl => 'リポジトリ URL';

  @override
  String get asdPath => 'パス';

  @override
  String get asdPathHint => 'このリポジトリ内のフォルダー';

  @override
  String get asdBranchOptional => 'ブランチ (任意)';

  @override
  String get asdBranchHint => '追跡するブランチ';

  @override
  String get rdName => '名前';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return '$branch を $target にリセットしますか？';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'ローカルの $branch を $target に移動し、リモートにないコミットを破棄します。コミットされていない変更はスタッシュされます (元に戻せます)。';
  }

  @override
  String get bsResetAndSwitch => 'リセットして切り替え';

  @override
  String get wvChanges => '変更';

  @override
  String get wvChangesSub => 'ワーキングツリー · ステージ · コミット';

  @override
  String get rdlgCloneTitle => 'リポジトリをクローン';

  @override
  String get rdlgCreateTitle => 'リポジトリを作成';

  @override
  String get rdlgFolderName => 'フォルダー名';

  @override
  String get rdlgFolderHint => 'URL から自動設定';

  @override
  String get rdlgDestFolder => '保存先フォルダー';

  @override
  String get rdlgCloning => 'クローン中…';

  @override
  String get rdlgClone => 'クローン';

  @override
  String get rdlgRepoName => 'リポジトリ名';

  @override
  String get rdlgParentFolder => '親フォルダー';

  @override
  String get rdlgDefaultBranch => 'デフォルトブランチ';

  @override
  String get rdlgInitReadme => 'README.md で初期化';

  @override
  String get rdlgAddGitignore => '空の .gitignore を追加';

  @override
  String get rdlgCreating => '作成中…';

  @override
  String get rdlgChooseFolder => 'フォルダーを選択…';

  @override
  String get rdlgBrowse => '参照';

  @override
  String get welTitle => 'Mergelio へようこそ';

  @override
  String get welSubtitle => '無料のビジュアル Git クライアント。始めましょう:';

  @override
  String get welCloneSub => 'URL (HTTPS/SSH) からフォルダーへ';

  @override
  String get welCreateSub => 'README/.gitignore 付きの新しいローカルリポジトリ';

  @override
  String get welOpenTitle => 'リポジトリを開く';

  @override
  String get welOpenSub => '.git を含む既存のフォルダーを選択';

  @override
  String get welUnpin => 'ピン留めを解除';

  @override
  String get welPin => 'ピン留め';

  @override
  String get welRemoveRecent => '最近の項目から削除';

  @override
  String get welNotARepo => 'Git リポジトリではありません';

  @override
  String get welGitUnavailable => 'Git を実行できません';

  @override
  String get gvSearchCommits => 'コミットを検索…';

  @override
  String get gvAuthorFilter => '作成者…';

  @override
  String get gvPrevMatch => '前へ (⇧N)';

  @override
  String get gvNextMatch => '次へ (N)';

  @override
  String get gvCloseSearch => '閉じる (Esc)';

  @override
  String get gvColumns => '列';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コミットされていない変更 · $count 件のファイル',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => 'このコミットにはリベースできません';

  @override
  String gvCannotRebaseBody(String sha) {
    return '$sha より上のコミットにマージが含まれており、リベースするとマージが平坦化されます。';
  }

  @override
  String get gvNothingToRebaseTitle => 'リベースするものがありません';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha はすでにこのブランチに含まれており、プランによる変更はありません。';
  }

  @override
  String gvResetTitle(String sha) {
    return '$sha にリセットしますか？';
  }

  @override
  String get gvResetBody =>
      '現在のブランチをこのコミットに移動し、コミットされていない変更をすべて破棄します。ディスク上の変更は元に戻せません。';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return '$sha にリセットしますか？';
  }

  @override
  String get gvResetMixedBody =>
      '現在のブランチをこのコミットに移動し、変更は未ステージの編集としてワーキングツリーに残します。元に戻すことができます。';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'ブランチ';

  @override
  String get cpTypeCommand => 'コマンドを入力…';

  @override
  String get termClose => 'ターミナルを閉じる (⌘`)';

  @override
  String get fiHistory => '履歴';

  @override
  String get fiCouldNotLoad => '履歴を読み込めませんでした';

  @override
  String get fiCouldNotBlame => 'このファイルの Blame を取得できませんでした';

  @override
  String get forgePullRequests => 'プルリクエスト';

  @override
  String get forgeNoPullRequests => 'オープンなプルリクエストはありません';

  @override
  String get forgeMergeRequests => 'マージリクエスト';

  @override
  String get forgeNoMergeRequests => 'オープンなマージリクエストはありません';

  @override
  String get forgeIssues => 'Issue';

  @override
  String get forgeNoIssues => 'オープンな Issue はありません';

  @override
  String get forgeRefresh => '更新';

  @override
  String get forgeCouldNotOpenPr => 'プルリクエストをブラウザーで開けませんでした';

  @override
  String get forgeCouldNotOpenMr => 'マージリクエストをブラウザーで開けませんでした';

  @override
  String get forgeCouldNotOpenIssue => 'Issue をブラウザーで開けませんでした';

  @override
  String get forgeOpenInBrowser => 'ブラウザーで開く';

  @override
  String forgeCheckoutLocally(String branch) {
    return '$branch としてローカルにチェックアウト';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return '$branch を更新';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return '$branch を置き換えますか？';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch には、リクエストにはもう存在しないコミットが $count 件あります。強制プッシュやリベースが行われたか、それらのコミットがここで作成されたためです。置き換えると $branch はリクエストの先頭に移動します。元に戻すと復元されます。',
      one:
          '$branch には、リクエストにはもう存在しないコミットが 1 件あります。強制プッシュやリベースが行われたか、そのコミットがここで作成されたためです。置き換えると $branch はリクエストの先頭に移動します。元に戻すと復元されます。',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => '置き換え';

  @override
  String get forgeCreatePr => 'プルリクエストを作成…';

  @override
  String get forgeCreateMr => 'マージリクエストを作成…';

  @override
  String get forgeCouldNotOpenNewPr => '新しいプルリクエストのページをブラウザーで開けませんでした';

  @override
  String get forgeCouldNotOpenNewMr => '新しいマージリクエストのページをブラウザーで開けませんでした';

  @override
  String forgePushBeforePr(String branch) {
    return '先に $branch を origin にプッシュしてから、プルリクエストを作成してください。';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return '先に $branch を origin にプッシュしてから、マージリクエストを作成してください。';
  }

  @override
  String get forgeConnectHint =>
      'トークンなし: 自動更新なし、1 時間あたり 60 リクエストまで。設定 → 認証情報 で接続してください。';

  @override
  String get forgeConnectHintGitlab =>
      'トークンなし: 自動更新なし、共有のレート制限も低くなります。設定 → 認証情報 で接続してください。';

  @override
  String get forgeConnectHintSelfHosted =>
      'トークンなし: 自動更新なし、このサーバーが匿名の呼び出しに許可する範囲のみ。設定 → 認証情報 で接続してください。';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge が保存済みのトークンを拒否しました。設定で再接続してください。';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return '$forge のリクエスト上限に達しました。$time にリセットされます。';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return '$forge のリクエスト上限に達しました。しばらくしてからもう一度お試しください。';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'このリポジトリは現在の $forge トークンからは参照できません。';
  }

  @override
  String forgeErrOffline(String forge) {
    return '$forge に接続できませんでした。';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge がエラーを返しました ($status)。';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge から、このバージョンでは読み取れない応答が返されました。';
  }

  @override
  String forgeAccountTitle(String forge) {
    return '$forge アカウント';
  }

  @override
  String get forgeAccountConnected => '接続済み';

  @override
  String get forgeAccountNotConnected => '未接続';

  @override
  String get forgeTokenLabel => '個人用アクセストークン';

  @override
  String get forgeConnect => '接続';

  @override
  String get forgeDisconnect => '切断';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge がそのトークンを拒否しました。';
  }

  @override
  String forgeTokenSaved(String forge) {
    return '$forge に接続しました。';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge はトークンを受け入れましたが、このシステムにトークンを保存できるものがありませんでした。git の認証情報ヘルパーを設定してから、もう一度お試しください。';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return '$forge のトークンを削除しました。';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return '$forge のトークンを削除できませんでした。git の認証情報ヘルパーにまだ保存されている可能性があります。';
  }

  @override
  String get forgeRateBenefit =>
      'トークンなしの場合、GitHub は 1 時間あたり 60 リクエストまでですが、トークンありなら 5,000 リクエストです。リポジトリを開くと約 23 リクエストを消費します。各一覧に 1 回、各プルリクエストのチェックに 2 回、リポジトリ自体に 1 回です。';

  @override
  String get forgeRateBenefitGitlab =>
      'トークンなしの場合、GitLab へのリクエストは他のすべての匿名の呼び出しと低いレート制限を共有します。接続すると、自分のアカウントの上限が適用されます。';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return 'この 1 時間の残りリクエスト: $remaining / $limit。';
  }

  @override
  String get forgeRefreshInterval => 'プルリクエスト / マージリクエストの更新間隔';

  @override
  String get forgeAccountsHeading => 'フォージアカウント';

  @override
  String get forgeAddAccount => 'アカウントを追加…';

  @override
  String get forgeNoAccounts =>
      'アカウントはまだありません。トークンを使うとフォージのリクエスト上限が上がり、自動更新が有効になります。セルフホストの GitHub Enterprise または GitLab サーバーは、ここで追加しないとそのリポジトリが認識されません。';

  @override
  String get forgeAddAccountTitle => 'フォージアカウントを追加';

  @override
  String forgeTokenForTitle(String server) {
    return '$server のトークン';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'セルフマネージド GitLab';

  @override
  String get forgeServerUrlLabel => 'サーバー URL';

  @override
  String get forgeUrlInvalid =>
      'サーバーのアドレスを入力してください (例: https://git.example.com)。';

  @override
  String get forgeUrlNotHttps => 'https のみサポートしています。http ではトークンが暗号化されずに送信されます。';

  @override
  String get forgeUrlHasPath =>
      'サブパス配下のサーバーにはまだ対応していません。ホスト名 (およびポートがある場合はポート) のみを入力してください。';

  @override
  String get forgeUrlIsCloud => 'これは公開サービスです。上の選択肢から選んでください。';

  @override
  String get forgeConnectAccount => '接続…';

  @override
  String get forgeReplaceToken => 'トークンを置き換え…';

  @override
  String get forgeRemoveServer => '削除';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return '$server に保存されているトークンを削除できなかったため、何も変更していません。もう一度試すか、先に $server を削除してください。';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return '$server を削除しますか？';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio は Git の認証情報ヘルパーから $server のトークンを削除できませんでした。今サーバーを削除すると、トークンがヘルパーに残る可能性があり、その場合はヘルパー自身のツールで削除する必要があります。';
  }

  @override
  String get forgeRemoveAnyway => 'それでも削除';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server を削除しました。トークンは認証情報ヘルパーに残っている可能性があります。';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server を削除しました。';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · $line 行目';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · $range 行目';
  }

  @override
  String get lhLineHistory => '行の履歴';

  @override
  String get lhCouldNotLoad => '行の履歴を読み込めませんでした';

  @override
  String get lhNoChanges => 'これらの行を変更したコミットはありません';

  @override
  String get ftvFlatList => 'フラットリストで表示';

  @override
  String get ftvGroupByFolder => 'フォルダーごとにグループ化';

  @override
  String get confirmAction => '確認';

  @override
  String get pfScCommandPalette => 'コマンドパレット';

  @override
  String get pfScSearchCommits => 'コミットを検索';

  @override
  String get pfScNextPrevMatch => '次 / 前の検索結果';

  @override
  String get pfScPrevNextConflict => '前 / 次の競合 (マージツール)';

  @override
  String get pfScCommit => 'コミット (コンポーザー内)';

  @override
  String get pfScCreateBranch => 'ブランチを作成';

  @override
  String get pfScRefresh => 'リポジトリを更新';

  @override
  String get pfScCollapsePanel => '左パネルを折りたたむ';

  @override
  String get pfScToggleTerminal => 'ターミナルの表示切り替え';

  @override
  String get pfScZoom => '拡大 / 縮小';

  @override
  String get pfScResetZoom => 'ズームをリセット';

  @override
  String get pfScUndo => '直前の操作を元に戻す';

  @override
  String get pfScRedo => 'やり直す';

  @override
  String get pfScPreferences => '設定';

  @override
  String get pfScCloseDialog => 'ダイアログを閉じる / キャンセル';

  @override
  String get pfGenerateSshKey => 'SSH 鍵を生成';

  @override
  String pfAddPassphraseHint(String name) {
    return 'パスフレーズを追加するには ssh-keygen -p -f ~/.ssh/$name を実行してください。';
  }

  @override
  String get pfGenerateFailed => '生成に失敗しました';

  @override
  String get pfAuthentication => '認証';

  @override
  String get pfAuthBody =>
      'HTTPS リモートはシステムの Git 認証情報ヘルパーを、SSH リモートは SSH エージェントと鍵を使用します。Mergelio がパスワードや秘密鍵を保存したり読み取ったりすることはありません。ここには公開鍵のみが表示されます。';

  @override
  String get pfSshKeys => 'SSH 鍵';

  @override
  String get pfGenerateKeyMenu => '鍵を生成…';

  @override
  String get pfNoSshKeys => '~/.ssh に SSH 鍵が見つかりません';

  @override
  String get pfCopyPublicKey => '公開鍵をコピー';

  @override
  String get pfPublicKeyCopied => '公開鍵をコピーしました';

  @override
  String get pfThemeJsonCopied => 'テーマの JSON をコピーしました';

  @override
  String get pfImportTheme => 'テーマをインポート';

  @override
  String get pfPasteThemeJson => 'テーマの JSON を貼り付け';

  @override
  String get pfInvalidThemeJson => 'テーマの JSON が無効です';

  @override
  String pfThemeApplied(String name) {
    return '「$name」を適用しました';
  }

  @override
  String get pfSaveTheme => 'テーマを保存';

  @override
  String get pfThemeName => 'テーマ名';

  @override
  String pfThemeSaved(String name) {
    return '「$name」を保存しました';
  }

  @override
  String get pfCustomColour => 'カスタムカラー';

  @override
  String get pfHexHint => '16 進数 (例: #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'ログフォルダーを開けませんでした: $error';
  }

  @override
  String get lgDiagnosticLogs => '診断ログ';

  @override
  String get lgNotActive => 'ファイルへのログ記録は有効になっていません';

  @override
  String get lgReveal => '表示';

  @override
  String get pdEmpty => 'プロファイルはまだありません。追加してコミット時の ID を設定してください。';

  @override
  String get pdUse => '使用';

  @override
  String pdDeleteTitle(String label) {
    return 'プロファイル $label を削除しますか？';
  }

  @override
  String get pdDeleteBody => 'プロファイルを削除します。プロファイルが参照するキーチェーン内の鍵はそのまま残ります。';

  @override
  String get pdAddProfile => 'プロファイルを追加';

  @override
  String get pfmNew => '新規プロファイル';

  @override
  String get pfmEdit => 'プロファイルを編集';

  @override
  String get pfmProfileName => 'プロファイル名';

  @override
  String get pfmProfileNameHint => '仕事、個人、…';

  @override
  String get pfmDeveloperName => '開発者名';

  @override
  String get pfmDeveloperNameHint => 'コミットに表示される名前';

  @override
  String get pfmEmail => 'Email';

  @override
  String get fpTitle => '最初のプロファイルを作成';

  @override
  String get fpBody =>
      'すべてのグループとリポジトリはいずれかのプロファイルに属します。後でプロファイルを切り替えると、そのプロファイルの作業だけが表示されます。';

  @override
  String get fpCreateProfile => 'プロファイルを作成';

  @override
  String get mtCurrent => '現在';

  @override
  String mtCurrentNamed(String into) {
    return '現在 — $into';
  }

  @override
  String get mtIncoming => '取り込む側';

  @override
  String mtIncomingNamed(String branch) {
    return '取り込む側 — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ 要確認';

  @override
  String get mtResolved => '✓ 解決済み';

  @override
  String get mtBothAccepted => '両方を採用 ⚠ 要確認';

  @override
  String get mtAcceptBoth => '両方を採用';

  @override
  String get mtResult => '結果';

  @override
  String get mtUseEdit => '編集内容を使用';

  @override
  String get mtAccept => '採用';

  @override
  String get mtKeepMine => '自分の変更を保持';

  @override
  String get mtKeepTheirs => '相手の変更を保持';

  @override
  String get mtDeleteFile => 'ファイルを削除';

  @override
  String get mtBinaryConflict =>
      'バイナリファイルです。Git は内容をマージできません。どちらか一方のバージョンを保持してください。';

  @override
  String get mtSubmoduleConflict =>
      'サブモジュールです。ブランチごとに異なるコミットを指しています。どちらか一方を保持してください。';

  @override
  String get mtDeletedByUs => 'このブランチで削除され、取り込む側のブランチで変更されています。';

  @override
  String get mtDeletedByThem => 'このブランチで変更され、取り込む側のブランチで削除されています。';

  @override
  String get mtAddedByUs => 'このブランチでのみ追加されています。';

  @override
  String get mtAddedByThem => '取り込む側のブランチでのみ追加されています。';

  @override
  String get mtBothDeleted => '両方のブランチで削除されています。';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の競合',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return '競合 $current / $total';
  }

  @override
  String get mtPrevConflict => '前の競合 (⌥↑)';

  @override
  String get mtNextConflict => '次の競合 (⌥↓)';

  @override
  String get rbPick => 'このコミットをそのまま残す';

  @override
  String get rbReword => 'このコミットを残し、メッセージを変更する';

  @override
  String get rbSquash => '上のコミットに統合し、両方のメッセージを残す';

  @override
  String get rbFixup => '上のコミットに統合し、このメッセージは破棄する';

  @override
  String get rbDrop => 'このコミットを完全に削除する';

  @override
  String get rbExec => 'ここでシェルコマンドを実行する。失敗するとリベースは一時停止する';

  @override
  String get rbBreak => 'ここで一時停止し、確認や修正をしてから続行する';

  @override
  String get rbEdit => 'このコミットで停止し、複数のコミットに分割できるようにする';

  @override
  String get rbPresetAsIs => 'コミットをそのまま移動';

  @override
  String get rbPresetSquashAll => '1 つのコミットにスカッシュ';

  @override
  String get rbPresetSquashKeepFirst => 'スカッシュして最初のメッセージを保持';

  @override
  String rbSummaryAsIs(int count) {
    return '$count 件のコミットすべてを新しいベースの上で再適用します。履歴の形は保たれます。';
  }

  @override
  String rbSummarySquashAll(int count) {
    return '$count 件すべてを 1 つのコミットにまとめます。すべてのメッセージが順に保持されます。';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return '$count 件すべてを 1 つのコミットにまとめます。最初のメッセージのみが保持されます。';
  }

  @override
  String get rbTitle => '対話型リベース';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミット',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットを $onto の上へ',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'リベースを開始';

  @override
  String get rbNeedsTwo => '2 件以上のコミットが必要です。';

  @override
  String get rbCustomize => 'コミットごとにカスタマイズ';

  @override
  String get rbCustomizeHint => 'コミットごとにアクションを選択するか、ドラッグして並べ替えてください。';

  @override
  String get rbAutosquash => 'fixup コミットを対象のコミットに統合';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fixup!/squash! コミットが $count 件見つかりました。それぞれ名前で指定されたコミットの下に移動します。',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ $target へ';
  }

  @override
  String get rbUpdateRefs => 'スタックされたブランチも移動';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches はこれらのコミットを指しているため、一緒に移動します。';
  }

  @override
  String get rbAddExec => 'exec ステップを追加';

  @override
  String get rbAddBreak => 'break を追加';

  @override
  String get rbExecFieldHint => 'シェルコマンド (例: flutter test)';

  @override
  String get rbRemoveStep => 'ステップを削除';

  @override
  String get rbExecConfirmTitle => 'これらのコマンドを実行しますか？';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'これら $count 件のコマンドは、コミットの間にリポジトリ内で記述どおりに実行されます。いずれかが失敗すると、リベースはそこで一時停止します。',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'リベースを実行';

  @override
  String get dlgEditCommitMessage => 'コミットメッセージを編集';

  @override
  String dlgUnsavedOne(String path) {
    return '$path にはディスクに保存されていない変更があります。';
  }

  @override
  String get dlgUnsavedMany => '次のファイルにはディスクに保存されていない変更があります:';

  @override
  String fteConflictBody(String name) {
    return 'ここで開いている間に、別のプロセスが $name に書き込みました。保存すると、その変更はこのテキストで置き換えられます。';
  }

  @override
  String get fteCouldNotOpen => 'このファイルを開けませんでした';

  @override
  String get fteNoResults => '結果なし';

  @override
  String get fteFind => '検索';

  @override
  String get fteReplaceWith => '置換後の文字列';

  @override
  String get fteMatchCase => '大文字と小文字を区別';

  @override
  String get ftePreviousMatch => '前の一致';

  @override
  String get fteNextMatch => '次の一致';

  @override
  String get fteReplaceThis => 'この一致を置換';

  @override
  String get fteReplaceAll => 'すべて置換';

  @override
  String get diffEditingWorkingTree => 'ワーキングツリーを編集中 — 保存した変更は未ステージのままです';

  @override
  String get diffStageSelectedLines => '選択した行をステージ';

  @override
  String get diffUnstageSelectedLines => '選択した行のステージを解除';

  @override
  String get diffDiscardSelectedLines => '選択した行を破棄';

  @override
  String diffUnsavedBody(String path) {
    return '$path に入力した内容はワーキングツリーに書き込まれていません。';
  }

  @override
  String get diffUncommittedWorkingTree => '未コミットの変更 · ワーキングツリー';

  @override
  String get diffStageFile => 'ファイルをステージ';

  @override
  String get diffUnstageFile => 'ファイルのステージを解除';

  @override
  String get diffShowWholeFile => 'ファイル全体を表示';

  @override
  String get diffOptions => '差分のオプション';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行',
    );
    return 'コンテキスト: $_temp0';
  }

  @override
  String get diffWhitespaceShow => '空白を表示';

  @override
  String get diffWhitespaceIgnoreChange => '空白の変更を無視';

  @override
  String get diffWhitespaceIgnoreAll => 'すべての空白を無視';

  @override
  String get diffWhitespaceNotice =>
      '空白が非表示のため、ここではハンクや行をステージまたは破棄できません。使用するには空白を表示してください。';

  @override
  String get diffWhitespaceOnly => '空白のみが変更されています';

  @override
  String get diffMoreActions => 'その他のアクション';

  @override
  String get diffViewInline => 'インライン';

  @override
  String get diffViewSplit => '分割';

  @override
  String get diffCouldNotLoad => '差分を読み込めませんでした';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Git LFS で保存';

  @override
  String get lfsCardModified => 'LFS オブジェクト';

  @override
  String get lfsCardAdded => '追加された LFS オブジェクト';

  @override
  String get lfsCardDeleted => '削除された LFS オブジェクト';

  @override
  String get lfsCardMovedIn => 'LFS に移動';

  @override
  String get lfsCardMovedOut => 'LFS から移動';

  @override
  String get lfsDownloaded => 'ダウンロード済み';

  @override
  String get lfsNotDownloaded => '未ダウンロード';

  @override
  String get lfsToolMissing => 'git-lfs がインストールされていません — ファイルはポインターとして表示されます';

  @override
  String get lfsMismatch => 'LFS の追跡対象ですが、通常の blob として保存されています';

  @override
  String get lfsShowTextDiff => 'テキストの差分を表示';

  @override
  String get lfsBannerText =>
      'このリポジトリは Git LFS でファイルを保存していますが、git-lfs がインストールされていません。インストールするまでファイルはポインターとして表示されます。';

  @override
  String get lfsBannerDismiss => '閉じる';

  @override
  String get lfsInstallHomebrew =>
      '`brew install git-lfs` でインストールしてから、`git lfs install` を実行してください。';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows に含まれています。Git LFS を選択して再インストールしてから、`git lfs install` を実行してください。';

  @override
  String get lfsInstallPackageManager =>
      'パッケージマネージャーで git-lfs をインストールしてから、`git lfs install` を実行してください。';

  @override
  String get lfsOpPull => 'LFS ファイルをプル';

  @override
  String get lfsOpFetchAll => 'すべての LFS オブジェクトをフェッチ';

  @override
  String get lfsOpPrune => 'LFS オブジェクトをプルーン…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個の LFS ファイルがダウンロードされていません',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'ダウンロード';

  @override
  String get lfsNoRemote => 'ダウンロード元のリモートがありません';

  @override
  String get lfsDownloadUnsafePath =>
      'このファイル名では単独でダウンロードできません。「LFS ファイルをプル」を使用してください。';

  @override
  String get lfsPruneNothing => 'プルーンする対象はありません';

  @override
  String get lfsPruneUnreadable => 'プルーンのプレビューを取得できませんでした';

  @override
  String get lfsPruneTitle => 'LFS オブジェクトをプルーン';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ダウンロード済みの LFS オブジェクト $count 個を削除しますか？',
    );
    return '$_temp0最近のコミットでは不要なもので、再度ダウンロードできます。';
  }

  @override
  String get lfsPruneConfirm => 'プルーン';

  @override
  String lfsTrackExtension(String pattern) {
    return '$pattern を LFS で追跡';
  }

  @override
  String get lfsTrackFile => 'このファイルを LFS で追跡';

  @override
  String get lfsUntrack => 'LFS での追跡を停止…';

  @override
  String get lfsUntrackTitle => 'LFS での追跡を停止';

  @override
  String get lfsUntrackBody =>
      '.gitattributes から削除するパターンを選択してください。すでに LFS に保存されているファイルはそのまま残ります。';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のコミット済みファイルがパターンに一致しますが、LFS に入っていません',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => '変換…';

  @override
  String get lfsConvertTitle => 'ファイルを LFS に変換';

  @override
  String get lfsConvertBody =>
      'これらのファイルを LFS ポインターとしてステージします。そのための .gitattributes の変更と、ファイルに加えた編集もあわせてステージされます。コミットは行いません。';

  @override
  String lfsConvertMore(int count) {
    return 'ほか $count 個';
  }

  @override
  String get lfsConvertConfirm => 'LFS としてステージ';

  @override
  String get lfsPushHookTitle => 'LFS フックがインストールされていません';

  @override
  String get lfsPushHookBody =>
      'このリポジトリは Git LFS でファイルを保存していますが、ここからプッシュするとポインターだけがアップロードされます。LFS フックがインストールされていません。';

  @override
  String get lfsPushInstallAndPush => 'LFS フックをインストールしてプッシュ';

  @override
  String get lfsPushHookNotRunnable =>
      'pre-push フックは存在しますが、ファイルが実行可能でないため Git はこれを実行しません。何もプッシュされていません。';

  @override
  String get lfsLockChipYou => '自分';

  @override
  String lfsLockTooltip(String owner, String age) {
    return '$owner がロック · $age';
  }

  @override
  String get lfsLockFile => 'ファイルをロック';

  @override
  String get lfsUnlockFile => 'ファイルのロックを解除';

  @override
  String get lfsForceUnlock => '強制的にロック解除…';

  @override
  String get lfsForceUnlockTitle => '他のユーザーのロックを解除';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return '$owner がロックしています ($age)。ロックを解除しても相手は変更をプッシュでき、相手の作業が失われる可能性があります。';
  }

  @override
  String get lfsForceUnlockConfirm => 'ロックを解除';

  @override
  String get lfsLocksSection => 'ロック';

  @override
  String get lfsLocksYours => '自分';

  @override
  String get lfsLocksOthers => '他のユーザー';

  @override
  String get lfsLocksRefresh => '更新';

  @override
  String get lfsLocksStale => 'ロックを更新できませんでした — 最後に取得した一覧を表示しています';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほか $count 件',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほか $count 件以上',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return '$owner がロック';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return '$owner がロックしています。ロックを解除しても相手は変更をプッシュでき、相手の作業が失われる可能性があります。';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return '最終更新: $age';
  }

  @override
  String get lfsLocksUnsupported => 'このリポジトリのサーバーはファイルロックをサポートしていません。';

  @override
  String get lfsPushLockedTitle => '他のユーザーがロックしているファイル';

  @override
  String get lfsPushLockedBody =>
      'これらのファイルは他のユーザーがロックしています。変更をプッシュすると、相手の作業を上書きする可能性があります。';

  @override
  String get lfsPushAnyway => 'それでもプッシュ';

  @override
  String get lfsPushToolTitle => 'git-lfs がインストールされていません';

  @override
  String get lfsPushToolBody =>
      'このリポジトリは Git LFS でファイルを保存しています。git-lfs なしでプッシュすると、内容を含まないポインターがアップロードされます。';

  @override
  String get diffCouldNotStage => 'ステージできませんでした';

  @override
  String get diffCouldNotUnstage => 'ステージを解除できませんでした';

  @override
  String get diffCouldNotDiscard => '破棄できませんでした';

  @override
  String get diffStageHunk => 'ハンクをステージ';

  @override
  String get diffUnstageHunk => 'ハンクのステージを解除';

  @override
  String get diffDiscardHunk => 'ハンクを破棄';

  @override
  String get diffUnstagedLabel => '未ステージ';

  @override
  String get diffStagedLabel => 'ステージ済み';

  @override
  String get fepOpenAFile => '編集するファイルを開いてください';

  @override
  String get fepDeletedOnDisk => 'ディスク上で削除されました — 保存は無効です';

  @override
  String get pnpNewFileMenu => '新規ファイル…';

  @override
  String get pnpNewFolderMenu => '新規フォルダー…';

  @override
  String get pnpRenameMenu => '名前を変更…';

  @override
  String get pnpDeleteMenu => '削除…';

  @override
  String get pnpStage => 'ステージ';

  @override
  String get pnpUnstage => 'ステージ解除';

  @override
  String get pnpDiscardMenu => '変更を破棄…';

  @override
  String get pnpShowHistory => '履歴を表示';

  @override
  String get pnpRevealInFinder => 'Finder で表示';

  @override
  String get pnpShowInExplorer => 'エクスプローラーで表示';

  @override
  String get pnpOpenContainingFolder => '格納フォルダーを開く';

  @override
  String get pnpNewFile => '新規ファイル';

  @override
  String get pnpNewFolder => '新規フォルダー';

  @override
  String get pnpDeleteFolderBody => 'フォルダーとその中身すべてが、Git からだけでなくディスクからも削除されます。';

  @override
  String get pnpDeleteFileBody => 'ファイルは Git からだけでなくディスクからも削除されます。';

  @override
  String get pnpDiscardUntrackedBody => 'このファイルは未追跡のため、破棄すると削除されます。';

  @override
  String get pnpDiscardTrackedBody => 'ファイルは最後のコミット時点の状態に戻ります。';

  @override
  String get pnpCouldNotOpenFileManager => 'ファイルマネージャーを開けませんでした';

  @override
  String get pnpOperationFailed => '操作に失敗しました';

  @override
  String pnpMore(int count) {
    return '…ほか $count 件';
  }

  @override
  String get pnpProject => 'プロジェクト';

  @override
  String get pnpShowIgnored => '無視されたファイルを表示';

  @override
  String get pnpHideIgnored => '無視されたファイルを非表示';

  @override
  String get prefsTabUpdates => 'アップデート';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version が利用可能です';
  }

  @override
  String get updateBannerDownloading => 'アップデートをダウンロード中…';

  @override
  String get updateBannerReady => 'アップデートをインストールする準備ができました';

  @override
  String get updateActionDownload => 'ダウンロード';

  @override
  String get updateActionInstall => 'インストールして再起動';

  @override
  String get updateActionNotes => 'リリースノート';

  @override
  String get updateActionSkip => 'このバージョンをスキップ';

  @override
  String get updateActionLater => '後で';

  @override
  String get updateBlockedBusy => '現在の操作の完了を待っています';

  @override
  String get updateManualNone => 'Mergelio は最新です';

  @override
  String get updateManualFailed => 'アップデートを確認できませんでした';

  @override
  String get updateLinuxHint => 'パッケージマネージャーからインストールしてください';

  @override
  String get updateConsentTitle => 'アップデートを確認しますか？';

  @override
  String get updateConsentBody =>
      'Mergelio は 1 日に 1 回 GitHub で新しいリリースを確認できます。アカウントや識別子、リポジトリに関する情報は一切送信されません。';

  @override
  String get updateConsentYes => 'アップデートを確認';

  @override
  String get updateConsentNo => '確認しない';

  @override
  String updatePrefsCurrent(String version) {
    return '現在のバージョン: $version';
  }

  @override
  String get updatePrefsAuto => 'アップデートを自動的に確認';

  @override
  String get updatePrefsCheckNow => '今すぐ確認';

  @override
  String updatePrefsLastCheck(String when) {
    return '最終確認: $when';
  }

  @override
  String get updatePrefsNever => 'なし';

  @override
  String get askpassTitle => '認証が必要です';

  @override
  String get askpassFallback => '認証情報を入力してください';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'はい';

  @override
  String get askpassNo => 'いいえ';

  @override
  String get forgeAgoNow => 'たった今';

  @override
  String forgeAgoMinutes(int n) {
    return '$n 分';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n 時間';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n 日';
  }

  @override
  String get bisectAwaitingGood =>
      'bisect 中です。正常 (good) だとわかっているコミットをマークしてください。';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り $count リビジョン',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '約 $count ステップ',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return '$sha をテスト中';
  }

  @override
  String get bisectGood => 'Good';

  @override
  String get bisectBad => 'Bad';

  @override
  String get bisectSkip => 'スキップ';

  @override
  String get bisectReset => 'bisect をリセット';

  @override
  String get bisectLog => 'ログ';

  @override
  String get bisectLogFailed => 'bisect のログを読み取れませんでした。';

  @override
  String get bisectLogEmpty => 'まだ判定が記録されていません。';

  @override
  String get bisectFirstBadTitle => '最初の bad コミット';

  @override
  String get bisectJumpToCommit => 'コミットへ移動';

  @override
  String get bisectCopySha => 'SHA をコピー';

  @override
  String get bisectCopyFixup => 'fixup! をコピー';

  @override
  String get bisectRevertCommit => 'このコミットをリバート';

  @override
  String get bisectRevertNotLoaded =>
      'このコミットは読み込まれた履歴の範囲外です。グラフをスクロールして読み込んでから、その行からリバートしてください。';

  @override
  String get bisectPillGood => 'good';

  @override
  String get bisectPillBad => 'bad';

  @override
  String get bisectPillSkip => 'skip';

  @override
  String get bisectMenuStart => 'ここから bisect を開始';

  @override
  String get bisectMenuGood => 'good としてマーク';

  @override
  String get bisectMenuBad => 'bad としてマーク';

  @override
  String get bisectMenuSkip => 'このコミットをスキップ';

  @override
  String get bisectQuitTitle => 'bisect の実行中';

  @override
  String get bisectQuitBody =>
      '終了するか、このリポジトリを閉じると、デタッチされた HEAD のままになります。先に bisect をリセットしますか？';

  @override
  String get bisectQuitAnyway => 'このまま続行';

  @override
  String get bisectNoMarks => 'bisect 中です。開始するには bad コミットをマークしてください。';

  @override
  String get bisectUnreadable => 'bisect の状態を読み取れませんでした';

  @override
  String get bisectRun => 'コマンドを実行…';

  @override
  String get bisectRunTitle => 'コマンドを実行して bisect';

  @override
  String get bisectRunHint => '各コミットをテストするコマンド';

  @override
  String get bisectRunWillExecute => '実行内容:';

  @override
  String get bisectRunTreeWarning => '追跡対象のファイルを変更するコマンドは、実行を中断させます。';

  @override
  String get bisectRunStart => '実行';

  @override
  String bisectRunning(String command) {
    return '$command を実行中';
  }

  @override
  String get bisectRunExhausted => '残りのコミットがすべてスキップされたため、Git はこれ以上絞り込めません。';

  @override
  String get bisectRunUnrunnable =>
      'コマンドを実行できませんでした。コマンドが存在し、実行可能であることを確認してください。';

  @override
  String get bisectRunTreeDirtied =>
      'コマンドが追跡対象のファイルを変更したため、Git は次のコミットをチェックアウトできませんでした。';

  @override
  String get bisectRunCancelled => '実行をキャンセルしました。これまでに記録したマークは保持されます。';

  @override
  String get mntTitle => 'リポジトリのメンテナンス';

  @override
  String get mntPaletteOpen => 'リポジトリのメンテナンス…';

  @override
  String get bcTitle => 'ブランチの整理';

  @override
  String get bcOpen => 'ブランチを整理…';

  @override
  String get mntStorage => 'ストレージ';

  @override
  String mntStorageTotal(String size) {
    return 'Git データ: $size';
  }

  @override
  String get mntPacks => 'パック';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のパック',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'ルーズオブジェクト';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のオブジェクト',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'LFS オブジェクト';

  @override
  String get mntOther => 'その他の Git データ';

  @override
  String get mntStorageNote => 'ワーキングツリー内のファイルは含まれません。';

  @override
  String mntReadFailed(String error) {
    return '読み取れませんでした: $error';
  }

  @override
  String get mntBlobs => '履歴内で最も大きいファイル';

  @override
  String get mntBlobsIntro =>
      'リポジトリの履歴にあるすべてのオブジェクトをスキャンします。大きなリポジトリでは数分かかることがあります。';

  @override
  String get mntScan => 'スキャン';

  @override
  String get mntRescan => '再スキャン';

  @override
  String get mntScanning => '履歴をスキャン中…';

  @override
  String mntScannedAt(String when) {
    return '$when にスキャン';
  }

  @override
  String get mntScanStale => '古い結果: このスキャン後にブランチまたはタグが移動しました';

  @override
  String mntScanFailed(String error) {
    return 'スキャンに失敗しました: $error';
  }

  @override
  String get mntNoBlobs => '履歴にファイルがありません。';

  @override
  String get mntNoPath => '(パスなし)';

  @override
  String get mntNoCommit => 'どのブランチやタグの履歴にも含まれていません';

  @override
  String get mntBranches => 'ブランチ';

  @override
  String mntMergedInto(String trunk, int days) {
    return '$trunk にマージ済み、$days 日間更新なし、またはアップストリームが消えたブランチです。';
  }

  @override
  String get mntNoBranches => 'マージ済みまたは古いブランチはありません。';

  @override
  String get mntTagMerged => 'マージ済み';

  @override
  String get mntTagStale => '古い';

  @override
  String get mntTagGone => 'アップストリームなし';

  @override
  String mntHeldBy(String path) {
    return '$path でチェックアウト中';
  }

  @override
  String get mntSelectAll => 'すべて選択';

  @override
  String get mntSelectMerged => 'マージ済みを選択';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のブランチを削除',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'ブランチを削除';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のブランチを削除しますか？',
    );
    return '$_temp0「元に戻す」で復元できます。';
  }

  @override
  String get mntDeleteForce =>
      'これらはマージされていないため、強制削除されます。そのコミットには reflog からしかたどれなくなります:';

  @override
  String get mntDeleteConfirm => '削除';

  @override
  String get mntWorktrees => 'ワークツリー';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のワークツリーが存在しないディレクトリを指しています',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'プルーンするものはありません。';

  @override
  String get mntPrune => 'プルーン…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '次回の gc で $count 件の reflog エントリーが期限切れになります。',
      zero: '次回の gc で期限切れになる reflog エントリーはありません。',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'ハウスキーピング';

  @override
  String get mntHousekeepingHint =>
      'オブジェクトを再パックし、Git が期限切れと判断した到達不能なオブジェクトを削除します。Mergelio がこれを自動で実行することはありません。';

  @override
  String get mntRunGc => 'gc を実行';

  @override
  String get mntRunMaintenance => 'メンテナンスを実行';

  @override
  String get mntGcTitle => 'git gc を実行しますか？';

  @override
  String get mntGcBody =>
      'git gc はリポジトリを再パックし、有効期限の設定より古い到達不能なオブジェクトを削除します。時間がかかることがあり、ステータスバーからキャンセルできます。';

  @override
  String get mntMaintenanceTitle => 'git maintenance を実行しますか？';

  @override
  String get mntMaintenanceBody =>
      'このリポジトリの設定で有効になっているメンテナンスタスクを実行します (何も設定されていない場合は gc)。時間がかかることがあり、ステータスバーからキャンセルできます。';

  @override
  String get mntRun => '実行';

  @override
  String mntSizeChange(String before, String after) {
    return 'Git データ: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return '$path でチェックアウト中ですが、このパスはもう存在しません。先にワークツリーをプルーンしてください。';
  }

  @override
  String get mntShowCommit => 'このコミットをグラフに表示';

  @override
  String get bdSideBySide => '並べて表示';

  @override
  String get bdSwipe => 'スワイプ';

  @override
  String get bdOnionSkin => 'オニオンスキン';

  @override
  String get bdDifference => '差分';

  @override
  String get bdBefore => '変更前';

  @override
  String get bdAfter => '変更後';

  @override
  String get bdTooLarge => '大きすぎてプレビューできません';

  @override
  String get bdUnavailable => 'プレビューを利用できません';

  @override
  String get bdNothingToShow => 'どちらの側にも表示する内容がありません';

  @override
  String bdHexPreview(int count) {
    return '先頭 $count バイト';
  }

  @override
  String get stTitle => 'スタッシュ';

  @override
  String stBase(String sha) {
    return '$sha 上で作成';
  }

  @override
  String get stUntrackedFiles => '未追跡のファイル';

  @override
  String get stNoChanges => 'このスタッシュには変更が含まれていません';

  @override
  String get stCouldNotRead => 'スタッシュを読み取れませんでした';

  @override
  String get stRename => '名前を変更';

  @override
  String get stRenameMenu => '名前を変更…';

  @override
  String stRenameTitle(String ref) {
    return '$ref の名前を変更';
  }

  @override
  String get stRenameLabel => 'メッセージ';

  @override
  String get stBranch => 'ブランチ…';

  @override
  String get stBranchMenu => 'スタッシュからブランチを作成…';

  @override
  String stBranchTitle(String ref) {
    return '$ref からブランチを作成';
  }

  @override
  String get stBranchLabel => '新しいブランチ名';

  @override
  String get stBranchConfirm => 'ブランチを作成';

  @override
  String get stApplyFile => 'ワーキングツリーに適用';

  @override
  String get stApplyHunk => 'ハンクを適用';

  @override
  String get ropKeepIndex => 'ステージ済みの変更をそのまま残す';

  @override
  String get ropIncludeUntracked => '未追跡のファイルを含める';

  @override
  String get ropStashFiles => 'スタッシュするファイル';

  @override
  String get ropNothingToStash => 'スタッシュするものがありません';

  @override
  String get rvTitle => 'レビュー';

  @override
  String get rvPickTitle => 'ブランチをレビュー';

  @override
  String get rvBase => 'ベース';

  @override
  String get rvHead => 'ヘッド';

  @override
  String get rvSideHint => 'ブランチ、タグ、リモートブランチ、またはコミット';

  @override
  String get rvWorktreeNote =>
      'ワークツリーは最後のコミットの時点で読み取られます。コミットされていない編集はレビューに含まれません。';

  @override
  String rvNotACommit(String ref) {
    return '「$ref」はこのリポジトリのコミットではありません';
  }

  @override
  String get rvOpen => 'レビューを開く';

  @override
  String get rvSwap => 'ベースとヘッドを入れ替え';

  @override
  String get rvModeThreeDot => '分岐点から';

  @override
  String get rvModeTwoDot => '先端同士';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: $head が $base から分岐して以降に変更した内容 (プルリクエストと同じ表示)。';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: $base と $head の先端間のすべての差分 ($base のみで行われた変更を含む)。';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head は $base より $ahead 件先行、$behind 件遅れ';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のファイル',
      one: '1 個のファイル',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$total 件中 $viewed 件を確認済み';
  }

  @override
  String get rvViewed => '確認済み';

  @override
  String rvCommits(int count) {
    return 'コミット ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return '最新の $count 件を表示中';
  }

  @override
  String get rvNoCommits => 'ヘッドにはベースにないコミットがありません';

  @override
  String get rvFiles => 'ファイル';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base と $head には共通の履歴がないため、基準となる分岐点がありません。「先端同士」では違いを確認できます。';
  }

  @override
  String get rvUseTwoDot => '先端同士で表示';

  @override
  String get rvNoChanges => 'ファイルの変更はありません';

  @override
  String get rvCouldNotRead => 'レビューを読み取れませんでした';

  @override
  String get rvCouldNotReadFile => 'このファイルの差分を読み取れませんでした';

  @override
  String get rvCollapseAll => 'すべて折りたたむ';

  @override
  String get rvExpandAll => 'すべて展開';

  @override
  String rvLargeDiff(int count) {
    return '大きな差分 ($count 行)。展開すると表示されます。';
  }

  @override
  String get rvBinary => 'バイナリまたは LFS ファイルです。比較するには差分ビューアーで開いてください。';

  @override
  String get rvNoContentChange => '内容の変更なしで名前を変更';

  @override
  String get rvOpenInDiff => '差分ビューアーで開く';

  @override
  String get rvPrDescription => '説明';

  @override
  String get rvPrNoDescription => '説明はありません。';

  @override
  String get rvPrChecksTitle => 'チェック';

  @override
  String get ciRefresh => 'チェックを更新';

  @override
  String get ciShowLog => 'ログを表示';

  @override
  String get ciLogLive => 'ライブ';

  @override
  String get ciLogNoOutput => 'まだ出力はありません';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge はジョブのログを接続済みのアカウントにのみ表示します。設定 → 認証情報 で接続してください。';
  }

  @override
  String get ciLogAfterFinish => 'ジョブが終了すると、ここにログが表示されます。';

  @override
  String get ciLogTruncated => '長いログの末尾を表示しています。';

  @override
  String get ciOpenFullLog => 'ログ全体を開く';

  @override
  String cpBranchConflicts(String into, int count) {
    return '$into へのマージで競合するファイル: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'プルで競合するファイル: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return '$target へのマージで競合するファイル: $count（ローカルで確認）';
  }

  @override
  String cpReviewClean(String target) {
    return '$target へ競合なくマージできます（ローカルで確認）';
  }

  @override
  String cpMoreFiles(int count) {
    return 'ほか $count 件';
  }

  @override
  String get ciBadgeFailed => 'CI 失敗';

  @override
  String get ciBadgePassed => 'CI 成功';

  @override
  String get ciBadgeRunning => 'CI 実行中';

  @override
  String get ciBadgeMixed => 'CI は混在した結果で終了しました';

  @override
  String get ciStatusesRun => 'コミットステータス';

  @override
  String get ciRerunJob => 'ジョブを再実行';

  @override
  String ciRerunJobDone(String job) {
    return '$job を再実行しています';
  }

  @override
  String get ciCouldNotOpen => 'ページを開けませんでした';

  @override
  String rvPrChecks(int count) {
    return 'チェック ($count)';
  }

  @override
  String get rvPrNoChecks => 'このコミットについて報告されたチェックはありません';

  @override
  String get rvPrHeadMoved =>
      'このレビューを開いた後、リクエストに新しいコミットが追加されました。表示するにはもう一度開いてください。';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'リクエストのターゲットが $now に変わりました。このレビューは $was と比較しています。$now と比較するにはもう一度開いてください。';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio はこのリクエストを読み取れませんでした: origin が認識できるフォージ上にありません。';

  @override
  String get issueViewNoForge =>
      'Mergelio はこの Issue を読み取れませんでした: origin が認識できるフォージ上にありません。';

  @override
  String get rvPrStateOpen => 'オープン';

  @override
  String get rvPrStateDraft => 'ドラフト';

  @override
  String get rvPrStateMerged => 'マージ済み';

  @override
  String get rvPrStateClosed => 'クローズ';

  @override
  String get rvCheckQueued => '待機中';

  @override
  String get rvCheckRunning => '実行中';

  @override
  String get rvCheckSuccess => '成功';

  @override
  String get rvCheckFailure => '失敗';

  @override
  String get rvCheckCancelled => 'キャンセル済み';

  @override
  String get rvCheckSkipped => 'スキップ';

  @override
  String get rvCheckUnknown => '不明な状態';

  @override
  String get rvFileHistoryAtHead => 'ヘッド時点のファイル履歴';

  @override
  String get rvBlameAtHead => 'ヘッド時点の Blame';

  @override
  String get rvExport => 'パッチをエクスポート';

  @override
  String get rvSavePatches => 'パッチファイルとして保存…';

  @override
  String get rvCopyPatch => 'パッチとしてコピー';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のパッチを $dir に保存しました',
      one: '1 個のパッチを $dir に保存しました',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'パッチをコピーしました';

  @override
  String get rvExportFailed => 'パッチをエクスポートできませんでした';

  @override
  String get rvOpenPr => 'プルリクエストを開く';

  @override
  String get rvOpenMr => 'マージリクエストを開く';

  @override
  String get rvKindBranch => 'ブランチ';

  @override
  String get rvKindRemote => 'リモート';

  @override
  String get rvKindTag => 'タグ';

  @override
  String get rvKindWorktree => 'ワークツリー';

  @override
  String get rvReviewAgainstCurrent => '現在のブランチと比較してレビュー';

  @override
  String get rvPaletteReview => 'ブランチをレビュー…';

  @override
  String rvNoOpenPr(String branch) {
    return '$branch に対応するオープンなプルリクエストが 1 つに定まりません';
  }

  @override
  String rvNoOpenMr(String branch) {
    return '$branch に対応するオープンなマージリクエストが 1 つに定まりません';
  }

  @override
  String get rvPrLookupFailed => 'プルリクエストを検索できませんでした';

  @override
  String get rvMrLookupFailed => 'マージリクエストを検索できませんでした';

  @override
  String get sigGood => '検証済みの署名';

  @override
  String get sigUntrusted => '有効 (信頼されていない鍵)';

  @override
  String get sigExpired => '期限切れの署名';

  @override
  String get sigExpiredKey => '期限切れの鍵';

  @override
  String get sigRevoked => '失効した鍵';

  @override
  String get sigBad => '不正な署名';

  @override
  String get sigUnverifiable => '署名を検証できません';

  @override
  String get sigNone => '署名なし';

  @override
  String get sigShowDetails => '署名の詳細を表示';

  @override
  String get sigHideDetails => '署名の詳細を非表示';

  @override
  String get sigSigner => '署名者';

  @override
  String get sigKey => '鍵';

  @override
  String get sigFingerprint => 'フィンガープリント';

  @override
  String get sigPrimaryKey => '主鍵';

  @override
  String get sigTrust => '信頼';

  @override
  String get sigFormat => '形式';

  @override
  String get sigUnknownSigner => '不明な署名者';

  @override
  String get sigHintNoAllowedSigners =>
      '署名は鍵と一致しますが、Git が SSH 署名者の名前を示すのは gpg.ssh.allowedSignersFile が設定されている場合のみです。';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'この SSH 鍵は許可された署名者のファイル ($path) に記載されていません。';
  }

  @override
  String get sigHintMissingKey => '署名者の公開鍵がこのマシンにないため、署名を確認できませんでした。';

  @override
  String sigTag(String name) {
    return 'タグ $name';
  }

  @override
  String get sigPaletteAudit => '署名をチェック…';

  @override
  String get sigAuditTitle => '署名のチェック';

  @override
  String get sigAuditBase => '起点';

  @override
  String get sigAuditBaseHint => 'ブランチ、タグ、またはコミット';

  @override
  String get sigAuditRun => 'チェック';

  @override
  String sigAuditRange(String range) {
    return '$range をチェックします: HEAD から到達可能で、ベースからは到達できないコミットです。';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットすべてに検証済みの署名があります',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$count 件中 $unverified 件のコミットに検証済みの署名がありません',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'この範囲にコミットはありません';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最新の $count 件のコミットのみチェックしました。',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => '署名をチェックできませんでした';

  @override
  String sigHintSignersUnreadable(String path) {
    return '許可された署名者のファイル ($path) を開けなかったため、Git は署名者の名前を示せません。';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'Git が $program を起動できなかったため、何もチェックされませんでした。インストールするか、Git にその場所を指定してください (gpg.program、gpg.ssh.program)。';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'さらに $count 個のタグを検証',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'Git が SSH 署名を検証するのは、gpg.ssh.allowedSignersFile が許可された署名者のファイルを指している場合のみです。SSH で署名されたコミットをチェックするには設定してください。';

  @override
  String get hkTitle => 'Git フック';

  @override
  String get hkPaletteOpen => 'Git フック…';

  @override
  String get hkDir => 'フックのディレクトリ';

  @override
  String hkCustomPath(String path) {
    return 'core.hooksPath で設定: $path';
  }

  @override
  String hkManaged(String tool) {
    return '$tool が管理 — フックを再インストールする際に、ここでの変更が上書きされる可能性があります。';
  }

  @override
  String get hkEmpty => 'このリポジトリにフックはありません。';

  @override
  String get hkStateActive => '有効';

  @override
  String get hkStateDisabled => '無効';

  @override
  String get hkStateSample => 'サンプル';

  @override
  String get hkEdit => '編集';

  @override
  String get hkUseSample => 'サンプルを使用';

  @override
  String get hkEnable => '有効にする — Git がこのフックを実行します';

  @override
  String get hkDisable => '無効にする — Git はこのフックをスキップします';

  @override
  String hkEditorTitle(String hook) {
    return '$hook フックを編集';
  }

  @override
  String get hkSkipHooks => 'フックをスキップ';

  @override
  String get hkSkipArmed => '次のコミットでフックをスキップ (--no-verify)';

  @override
  String get hkSkipDisarm => 'フックを再び実行';

  @override
  String hkRejectedTitle(String hook) {
    return '$hook フックがコミットを拒否しました';
  }

  @override
  String hkOutputFrom(String hook) {
    return '$hook の出力';
  }

  @override
  String get hkNoOutput => 'フックは何も出力しませんでした。';

  @override
  String get hkMessageKept => 'メッセージは保持されています。';

  @override
  String get hkManage => 'フックを管理…';

  @override
  String get hkSkipNext => '次のコミットでフックをスキップ';

  @override
  String get hkLinkedNoToggle =>
      '別の場所のファイルにリンクされています — 知らないうちに変更されることがないよう、モードはリンク先で変更してください。';

  @override
  String hkChangeFailed(String hook) {
    return '$hook フックを変更できませんでした';
  }

  @override
  String get hkFailNotFound => 'フックファイルがもう存在しません。';

  @override
  String get hkFailExists => 'この名前のフックはすでに存在します。';

  @override
  String get hkFailOutside => 'フックはリポジトリ外のファイルにリンクされているため、ここからは変更しません。';

  @override
  String get hkFailLinked => 'フックは別の場所のファイルにリンクされています。そのファイルのモードを変更してください。';

  @override
  String get hkRewordSkip => 'フックなしでメッセージを変更';

  @override
  String get dashTitle => 'ダッシュボード';

  @override
  String get dashToolbarTooltip => 'このグループのすべてのリポジトリを一覧表示 (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のリポジトリ',
      one: '1 個のリポジトリ',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'すべてフェッチ';

  @override
  String get dashFetchAllTooltip => 'このグループのすべてのリポジトリを、数個ずつフェッチします';

  @override
  String get dashPullAll => '早送り可能なものをプル';

  @override
  String get dashPullAllTooltip =>
      'アップストリームより遅れているだけのクリーンなブランチを早送りします。マージやコミットは一切行いません。それ以外は理由とともに一覧表示されます。';

  @override
  String get dashRefresh => '更新';

  @override
  String get dashEmpty => 'このグループにリポジトリはありません。';

  @override
  String get dashDetached => 'デタッチされた HEAD';

  @override
  String get dashUnborn => 'コミットなし';

  @override
  String get dashNoUpstream => 'アップストリームなし';

  @override
  String get dashUpstreamGone => 'アップストリームが消失';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream はリモートに存在しなくなりました';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$upstream より $ahead 件先行、$behind 件遅れ';
  }

  @override
  String dashChanged(int count) {
    return '$count 件変更';
  }

  @override
  String dashConflicted(int count) {
    return '$count 件競合';
  }

  @override
  String dashUntracked(int count) {
    return '$count 件未追跡';
  }

  @override
  String dashStashes(int count) {
    return '$count 件スタッシュ';
  }

  @override
  String get dashClean => 'クリーン';

  @override
  String dashFetchedAgo(String age) {
    return '$age にフェッチ';
  }

  @override
  String get dashNeverFetched => '未フェッチ';

  @override
  String get dashUnreadable => 'このリポジトリを読み取れませんでした';

  @override
  String get dashOpMerge => 'マージ中';

  @override
  String get dashOpRebase => 'リベース中';

  @override
  String get dashOpAm => 'パッチを適用中';

  @override
  String get dashOpCherryPick => 'チェリーピック中';

  @override
  String get dashOpRevert => 'リバート中';

  @override
  String get dashOpBisect => 'bisect 中';

  @override
  String get dashRunQueued => '待機中';

  @override
  String get dashRunFetched => 'フェッチ済み';

  @override
  String get dashRunPulled => 'プル済み';

  @override
  String get dashRunFailed => '失敗';

  @override
  String get dashRunCancelled => 'キャンセル済み';

  @override
  String get dashSkipNoRemote => 'スキップ: リモートなし';

  @override
  String get dashSkipUnreadable => 'スキップ: 読み取り不可';

  @override
  String get dashSkipOperation => 'スキップ: 操作の実行中';

  @override
  String get dashSkipDetached => 'スキップ: デタッチされた HEAD';

  @override
  String get dashSkipNoUpstream => 'スキップ: アップストリームなし';

  @override
  String get dashSkipUpstreamGone => 'スキップ: アップストリームが消失';

  @override
  String get dashSkipDirty => 'スキップ: コミットされていない変更あり';

  @override
  String get dashSkipDiverged => 'スキップ: 分岐しているため、マージまたはリベースが必要';

  @override
  String get dashSkipUpToDate => 'スキップ: 最新';

  @override
  String get dashFetchBusy => 'すべてのリポジトリをフェッチ中';

  @override
  String get dashPullBusy => '早送り可能なリポジトリをプル中';

  @override
  String get dashFetchDone => 'すべてのフェッチが完了しました';

  @override
  String get dashPullDone => 'プルが完了しました';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '完了 $done、失敗 $failed、スキップ $skipped、キャンセル $cancelled';
  }

  @override
  String get dashPaletteOpen => 'ダッシュボードを開く';

  @override
  String dashPaletteGoTo(String name) {
    return '$name へ移動';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count 件を選択中';
  }

  @override
  String get wtpStage => 'ステージ';

  @override
  String get wtpUnstage => 'ステージ解除';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルをステージ',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルをステージ解除',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルを破棄…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルをスタッシュ…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => '選択を解除';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルの変更を破棄しますか？',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      '追跡対象のファイルはコミット済みの状態に戻り、ステージ済みと未ステージの変更は破棄されます。未追跡のファイルは削除されます。この操作は元に戻せます。';

  @override
  String get wtpStageFolder => 'フォルダーをステージ';

  @override
  String get wtpUnstageFolder => 'フォルダーをステージ解除';

  @override
  String get wtpIgnore => '無視…';

  @override
  String get ignTitle => '無視ルールを追加';

  @override
  String get ignWhat => '無視する対象';

  @override
  String get ignScopeFile => 'このファイル';

  @override
  String ignScopeExtension(String ext) {
    return 'すべての $ext ファイル';
  }

  @override
  String get ignScopeFolder => 'フォルダー全体';

  @override
  String get ignWhere => 'ルールの書き込み先';

  @override
  String get ignTargetRoot => 'リポジトリのルートの .gitignore';

  @override
  String ignTargetNearest(String path) {
    return '最も近い .gitignore ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'このクローンのみ。コミットされません';

  @override
  String get ignAdd => 'ルールを追加';

  @override
  String get apcPaletteOpen => 'パッチを適用…';

  @override
  String get apcTitle => 'パッチを適用';

  @override
  String get apcPickPatch => 'パッチまたはメールボックス';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のメッセージ',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'このファイル内のコミットメッセージと作成者は適用されません。変更は確認してコミットできるようにそのまま残されます。';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイル',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => '適用方法';

  @override
  String get apcModeWorktree => 'ワーキングツリーに適用';

  @override
  String get apcModeWorktreeHint => '何もステージされません';

  @override
  String get apcModeStage => '適用してステージ';

  @override
  String get apcModeStageHint => '変更はインデックスにも反映されます';

  @override
  String get apcModeThreeWay => '3-way マージ';

  @override
  String get apcModeThreeWayClean =>
      'パッチはそのままでは適用できなくなっていますが、3-way マージで問題なく適用できます';

  @override
  String get apcModeThreeWayConflicts =>
      'パッチはそのままでは適用できなくなっています。3-way マージでは解決が必要な競合が残ります';

  @override
  String get apcCannotApply => 'このパッチはワーキングツリーに適用できません。';

  @override
  String get apcApply => '適用';

  @override
  String get apcTooLarge => 'パッチファイルが大きすぎます';

  @override
  String get apcReadFailed => 'パッチファイルを読み込めませんでした';

  @override
  String get apcAllFiles => 'すべてのファイル';

  @override
  String get apcNotAPatch => 'パッチファイルではありません';

  @override
  String get apcApplied => 'パッチを適用しました';

  @override
  String get apcAppliedStaged => 'パッチを適用してステージしました';

  @override
  String get apcConflicts => 'パッチを適用しましたが競合があります';

  @override
  String get apcConflictsHint => '競合しているファイルを解決してから、コミットしてください。';

  @override
  String get apcApplyFailed => 'パッチを適用できませんでした';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットを選択中',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'チェリーピック';

  @override
  String get pickNoCommit => 'コミットせずにチェリーピック';

  @override
  String get pickClear => 'クリア';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットをチェリーピック',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットをコミットせずにチェリーピック',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle => 'マージコミットはまとめてピックできません';

  @override
  String pickMergeBody(String sha) {
    return '$sha はマージです。単独でチェリーピックして、どの親を基準に再適用するかを選んでください。';
  }

  @override
  String get boOptions => 'Blame のオプション';

  @override
  String get boIgnoreWhitespace => '空白を無視';

  @override
  String get boMovesOff => '移動された行を追跡しない';

  @override
  String get boMovesWithinFile => 'ファイル内で移動された行を追跡';

  @override
  String get boMovesAcrossFiles => '他のファイルから移動された行を追跡';

  @override
  String boSkipRevs(String file) {
    return '$file に記載されたリビジョンをスキップ';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return '$file を使用できません: 不正な行「$line」';
  }

  @override
  String boRevsUnreadable(String file) {
    return '$file を読み込めません';
  }

  @override
  String get cloOptions => 'クローンのオプション';

  @override
  String get cloShallow => 'シャロークローン';

  @override
  String get cloDepth => '深さ';

  @override
  String get cloBlobless => 'Blobless: ファイルの内容を必要に応じてフェッチ';

  @override
  String get cloBranch => 'ブランチ';

  @override
  String get cloBranchHint => 'リモートの既定';

  @override
  String get cloSingleBranch => 'このブランチのみ';

  @override
  String get cloSubmodules => 'サブモジュールを含める';

  @override
  String get cloBadDepth => '深さには正の数を指定してください';

  @override
  String get cloBadBranch => '有効なブランチ名ではありません';

  @override
  String get cloShallowBadge => 'シャロー';

  @override
  String get cloShallowTooltip =>
      'シャロークローン: 最近の履歴のみが含まれています。クリックすると完全な履歴をフェッチします。';

  @override
  String get rnTabTitle => '新機能';

  @override
  String get rnCloseTab => 'リリースノートを閉じる';

  @override
  String get rnEmpty => 'このバージョンのリリースノートはありません。';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'すでに操作を実行中です';

  @override
  String actComplete(String label) {
    return '$label が完了しました';
  }

  @override
  String actCancelled(String label) {
    return '$label をキャンセルしました';
  }

  @override
  String actFailed(String label) {
    return '$label に失敗しました';
  }

  @override
  String get actUnexpectedError => '予期しないエラー';

  @override
  String actHookStopped(String hook, String label) {
    return '$hook フックが $label を停止しました';
  }

  @override
  String get actFetch => 'フェッチ';

  @override
  String get actFetchFullHistory => '完全な履歴をフェッチ';

  @override
  String actPruneRemote(String remote) {
    return '$remote をプルーン';
  }

  @override
  String get actPull => 'プル';

  @override
  String get actPush => 'プッシュ';

  @override
  String get actForcePush => '強制プッシュ';

  @override
  String actAddRemote(String name) {
    return 'リモート $name を追加';
  }

  @override
  String actRemoveRemote(String name) {
    return 'リモート $name を削除';
  }

  @override
  String actEditRemote(String name) {
    return 'リモート $name を編集';
  }

  @override
  String get actLfsNoRemote => 'このリポジトリには LFS ファイルのダウンロード元となるリモートがありません。';

  @override
  String get actLfsPull => 'LFS ファイルをプル';

  @override
  String get actLfsFetchAll => 'すべての LFS オブジェクトをフェッチ';

  @override
  String actLfsDownload(String file) {
    return '$file をダウンロード';
  }

  @override
  String get actLfsPrunePreview => 'LFS プルーンをプレビュー';

  @override
  String get actLfsPrune => 'LFS オブジェクトをプルーン';

  @override
  String actLfsTrack(String pattern) {
    return '$pattern を追跡';
  }

  @override
  String actLfsUntrack(String pattern) {
    return '$pattern の追跡を停止';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source はリポジトリの外にあります';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return '$pattern を $source から削除できませんでした';
  }

  @override
  String get actLfsConvert => 'ファイルを LFS に変換';

  @override
  String get actLfsInstallHooks => 'LFS フックをインストール';

  @override
  String actLfsLock(String path) {
    return '$path をロック';
  }

  @override
  String actLfsUnlock(String path) {
    return '$path のロックを解除';
  }

  @override
  String actLfsForceUnlock(String path) {
    return '$path のロックを強制解除';
  }

  @override
  String get actSubmoduleUpdateAll => 'サブモジュールを更新';

  @override
  String actSubmoduleUpdate(String path) {
    return '$path を更新';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return '$path をリモートに合わせて更新';
  }

  @override
  String get actSubmoduleAdd => 'サブモジュールを追加';

  @override
  String get actSubmoduleSync => 'サブモジュールを同期';

  @override
  String actSubmoduleDeinit(String path) {
    return '$path を deinit';
  }

  @override
  String actSubmoduleRemove(String path) {
    return '$path を削除';
  }

  @override
  String get actBisectRunning => 'bisect の自動実行が進行中です';

  @override
  String get actApplyPatch => 'パッチを適用';

  @override
  String get actApplyStagePatch => 'パッチを適用してステージ';

  @override
  String get actApplyPatch3Way => 'パッチを適用 (3-way)';

  @override
  String actDiscardFile(String path) {
    return '$path を破棄';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return '$path を $sha から復元';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path は $sha ではファイルではありません';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path は $sha に存在しません';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path はすでに $sha と一致しています';
  }

  @override
  String get actDiscardAll => 'すべての変更を破棄';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のファイルを破棄',
      one: '$count 件のファイルを破棄',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'ハンクを破棄';

  @override
  String actEditFile(String path) {
    return '$path を編集';
  }

  @override
  String actCouldNotSave(String path) {
    return '$path を保存できませんでした';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule はすでに $file にあります';
  }

  @override
  String actIgnore(String rule) {
    return '$rule を無視';
  }

  @override
  String actCouldNotWrite(String file) {
    return '$file に書き込めませんでした';
  }

  @override
  String get actAmendCommit => 'コミットを修正';

  @override
  String get actMergeCommit => 'マージコミット';

  @override
  String get actCommit => 'コミット';

  @override
  String get actUndoDirty => 'コミットされていない変更があります — 元に戻す前にコミットまたはスタッシュしてください';

  @override
  String get actRedoDirty => 'コミットされていない変更があります — やり直す前にコミットまたはスタッシュしてください';

  @override
  String get actUndo => '元に戻す';

  @override
  String get actRedo => 'やり直す';

  @override
  String get actUndoFailed => '元に戻せませんでした';

  @override
  String get actRedoFailed => 'やり直せませんでした';

  @override
  String get actUndoButton => '元に戻す';

  @override
  String actCheckout(String ref) {
    return '$ref をチェックアウト';
  }

  @override
  String get actCheckoutLabel => 'チェックアウト';

  @override
  String actResetBranchTo(String branch, String target) {
    return '$branch を $target にリセット';
  }

  @override
  String actCreateBranch(String name) {
    return 'ブランチ $name を作成';
  }

  @override
  String actDeleteBranch(String name) {
    return 'ブランチ $name を削除';
  }

  @override
  String get actDeleteBranchesLabel => 'ブランチを削除';

  @override
  String actBranchGone(String name) {
    return '$name: すでに存在しません';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: $target にマージされた状態ではなくなりました';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のブランチを削除',
      one: '$count 個のブランチを削除',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => '一部のブランチは削除されませんでした';

  @override
  String get actRunGc => 'gc を実行';

  @override
  String get actRunMaintenance => 'メンテナンスを実行';

  @override
  String actDeleteRef(String name) {
    return '$name を削除';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name をローカルで削除しました — $upstream はリモートに残っています';
  }

  @override
  String actRenameBranch(String from, String to) {
    return '名前を変更 $from → $to';
  }

  @override
  String get actSetUpstream => 'アップストリームを設定';

  @override
  String actCreateTag(String name) {
    return 'タグ $name を作成';
  }

  @override
  String actDeleteTag(String name) {
    return 'タグ $name を削除';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'タグの名前を変更 $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '「$name」は有効なタグ名ではありません';
  }

  @override
  String actPushTag(String name) {
    return 'タグ $name をプッシュ';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return '$remote のタグ $name を削除';
  }

  @override
  String actCherryPick(String sha) {
    return 'チェリーピック $sha';
  }

  @override
  String actCherryPickN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットをチェリーピック',
      one: '$count 件のコミットをチェリーピック',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether => 'マージコミットはまとめてピックできません';

  @override
  String actMergePickAlone(String sha) {
    return '$sha はマージです。単独でチェリーピックして、どの親を基準に再適用するかを選んでください。';
  }

  @override
  String get actUncommittedChanges => 'コミットされていない変更';

  @override
  String get actPickNoCommitDirty => 'コミットせずにピックする前に、変更をコミットまたはスタッシュしてください。';

  @override
  String actCherryPickNoCommit(String sha) {
    return '$sha をコミットせずにチェリーピック';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットをコミットせずにチェリーピック',
      one: '$count 件のコミットをコミットせずにチェリーピック',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '$sha をピックしました';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミットをピックしました',
      one: '$count 件のコミットをピックしました',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged => '変更はステージされています — 確認してコミットしてください。';

  @override
  String get actNothingPicked => '競合が発生しました — 何もピックされていません';

  @override
  String get actPickOneByOne => 'コミットありでピックして競合を 1 件ずつ解決し、その後スカッシュしてください。';

  @override
  String actRevert(String sha) {
    return '$sha をリバート';
  }

  @override
  String get actSequencerUnfinished => 'チェリーピックまたはリバートが完了していません';

  @override
  String get actSequencerFinishFirst => '再度ピックする前に、続行または中止してください。';

  @override
  String get actUnresolvedConflicts => '未解決の競合';

  @override
  String get actFinishResolution => '先に競合の解決を完了するか中止してください。';

  @override
  String get actResolveButton => '解決';

  @override
  String get actResolveConflicts => '競合を解決';

  @override
  String actResetTo(String target) {
    return '$target にリセット';
  }

  @override
  String actResetToMixed(String target) {
    return '$target にリセット (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return '$target にリセット (soft)';
  }

  @override
  String get actCannotResetConflicts => '未解決の競合があるためリセットできません';

  @override
  String get actFinishOpFirst => '先に進行中の操作を完了するか中止してください';

  @override
  String get actCannotMoveCurrent => '現在のブランチは移動できません';

  @override
  String get actResetInstead => '代わりにリセットしてください';

  @override
  String actMoveBranch(String name, String target) {
    return '$name を $target に移動';
  }

  @override
  String actCannotFastForward(String target) {
    return '$target を早送りできません';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target には $to にないコミットがあります';
  }

  @override
  String actFastForward(String target, String to) {
    return '$target を $to に早送り';
  }

  @override
  String get actStash => 'スタッシュ';

  @override
  String get actBranchFromStash => 'スタッシュからブランチを作成';

  @override
  String get actRenameStash => 'スタッシュの名前を変更';

  @override
  String actApplyFromStash(String path) {
    return 'スタッシュから $path を適用';
  }

  @override
  String get actApplyHunkFromStash => 'スタッシュからハンクを適用';

  @override
  String get actStashApply => 'スタッシュを適用';

  @override
  String get actStashPop => 'スタッシュをポップ';

  @override
  String get actStashedChanges => '変更をスタッシュしました';

  @override
  String get actDroppedStash => 'スタッシュを削除しました';

  @override
  String get actRestoreStash => 'スタッシュを復元';

  @override
  String get actStashDrop => 'スタッシュを削除';

  @override
  String actMerge(String branch) {
    return '$branch をマージ';
  }

  @override
  String get actMergeLabel => 'マージ';

  @override
  String actMergedStaged(String branch) {
    return '$branch をマージしました — ステージ済み、未コミット';
  }

  @override
  String actMerged(String branch) {
    return '$branch をマージしました';
  }

  @override
  String get actSwitchFinished => '切り替えはすでに完了していました。';

  @override
  String actCouldNotSwitch(String branch) {
    return '$branch に切り替えられませんでした';
  }

  @override
  String get actRebase => 'リベース';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のマージコミットが直線的な履歴に平坦化されました。元に戻すと復元されます。',
      one: 'マージコミットが直線的な履歴に平坦化されました。元に戻すと復元されます。',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'fixup メッセージの準備ができました';

  @override
  String get actFixupHint => '修正をステージしてコミットしてください。autosquash リベースで取り込まれます。';

  @override
  String actRebaseStoppedAt(String command) {
    return '`$command` で停止しました。それが開始した処理がまだ実行中の可能性があります。それを待たずに続行するか、中止してください。';
  }

  @override
  String get actExecFailed => 'exec ステップが失敗しました';

  @override
  String get actRewordRejected => '新しいコミットメッセージが拒否されました';

  @override
  String get actRebaseBreak => 'リベースが break で一時停止しました';

  @override
  String actExecFailedHint(String command) {
    return '`$command` が失敗しました。修正してコミットし、変更パネルから続行してください。';
  }

  @override
  String get actRewordRejectedHint =>
      'git に拒否されました — 通常はコミットフックが原因です。メッセージを自分で修正するか、続行して元のメッセージを残してください。';

  @override
  String get actBreakHint => '状態を確認または修正してから、変更パネルから続行してください。';

  @override
  String get actSplitReady => 'コミットを分割する準備ができました';

  @override
  String get actSplitHint => '変更を分けてステージしてコミットし、変更パネルから続行してください。';

  @override
  String get actCommitMessageEmpty => 'コミットメッセージが空です';

  @override
  String get actReword => 'コミットメッセージを変更';

  @override
  String get actNotOnBranch => 'コミットが現在のブランチ上にありません';

  @override
  String get actCannotEditMessage => 'このメッセージは編集できません';

  @override
  String get actRewordWouldFlatten => '書き換えるとマージコミットが再適用され、その上の履歴が平坦化されます。';

  @override
  String get actCannotSplit => 'このコミットは分割できません';

  @override
  String get actSplitRootCommit => '履歴の最初のコミットには分割の基準となる親がありません。';

  @override
  String get actSplitMergeCommit => 'マージコミットは分割できません。';

  @override
  String get actSplitUnfinished => '変更が残っています';

  @override
  String get actSplitUnfinishedHint => '残りの変更を別のパートとしてコミットするか破棄してから、続行してください。';

  @override
  String get actRebaseInProgress => 'すでにリベースが進行中です';

  @override
  String get actRebaseFinishFirst => '別のリベースを開始する前に、完了するか中止してください。';

  @override
  String get actAbortRebase => 'リベースを中止';

  @override
  String get actRebaseRestored => 'ブランチはリベース前の状態に戻りました。';

  @override
  String get actRebasePaused => 'リベースを一時停止しました';

  @override
  String get actRebaseNothingToResolve =>
      '解決するものはありません — 変更パネルから続行するか、中止して元に戻してください。';

  @override
  String get actConflictsResolved => '競合を解決しました';

  @override
  String get actReviewThenCommit => 'ステージされた結果を確認してから、コミットしてください。';

  @override
  String get actReviewThenContinue => 'ステージされた結果を確認してから、続行してください。';

  @override
  String get actContinueRebase => 'リベースを続行';

  @override
  String actContinueCherryPick(String sha) {
    return 'チェリーピック $sha を続行';
  }

  @override
  String actContinueRevert(String sha) {
    return 'リバート $sha を続行';
  }

  @override
  String get actAbort => '中止';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Bisect の自動実行';

  @override
  String get actBisectStartStep => 'Bisect: 開始';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: $term をマーク';
  }

  @override
  String get actBisectResetStep => 'Bisect: リセット';

  @override
  String get actBisectRunStep => 'Bisect: 自動実行';

  @override
  String get actBisectLogStep => 'Bisect: ログ';

  @override
  String get actBisectDirty => 'bisect を開始する前に、変更をコミットまたはスタッシュしてください。';

  @override
  String get actBisectNeedsBad => 'bisect を開始するには bad のコミットをマークしてください。';

  @override
  String get actBisectRunDirty =>
      '探索をコマンドに任せる前に、変更をコミットまたはスタッシュしてください。そのままでは未コミットの編集がテストされ、その判定が git のチェックアウトしたコミットに対して記録されてしまいます。';

  @override
  String get actAddWorktree => 'ワークツリーを追加';

  @override
  String get actRemoveWorktree => 'ワークツリーを削除';

  @override
  String get actMoveWorktree => 'ワークツリーを移動';

  @override
  String get actLockWorktree => 'ワークツリーをロック';

  @override
  String get actUnlockWorktree => 'ワークツリーのロックを解除';

  @override
  String get actPruneWorktrees => 'ワークツリーをプルーン';

  @override
  String get bootClone => 'クローン';

  @override
  String get bootCreate => '作成';

  @override
  String get bootUrlDestRequired => 'URL と保存先は必須です';

  @override
  String get bootBadDepth => '深さには正の数を指定してください';

  @override
  String get bootBadBranch => '無効なブランチ名です';

  @override
  String get bootBadFolder => '無効なフォルダー名です';

  @override
  String get bootOutsideParent => '保存先が親ディレクトリの外にあります';

  @override
  String bootDestExists(String path) {
    return '保存先はすでに存在します: $path';
  }

  @override
  String get bootNameFolderRequired => '名前とフォルダーは必須です';

  @override
  String bootFolderExists(String path) {
    return 'フォルダーはすでに存在します: $path';
  }

  @override
  String get bootInitialCommitFailed => '初回コミットに失敗しました';

  @override
  String get pfSshKeyFileName => '鍵ファイル名 (例: id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'パスフレーズなしで鍵を生成しました';

  @override
  String pfSshKeyInvalidName(String name) {
    return '無効な鍵の名前: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return '$name という名前の鍵はすでに存在します';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen に失敗しました: $detail';
  }

  @override
  String get prefsTabRepository => 'リポジトリ';

  @override
  String get rcfgNoRepo => 'Git の設定を表示するにはリポジトリを開いてください。';

  @override
  String get rcfgWriteTo => '書き込み先';

  @override
  String get rcfgScopeLocal => 'このリポジトリ';

  @override
  String get rcfgScopeGlobal => 'グローバル';

  @override
  String get rcfgScopeSystem => 'システム';

  @override
  String get rcfgScopeWorktree => 'ワークツリー';

  @override
  String get rcfgScopeCommand => 'コマンドライン';

  @override
  String get rcfgScopeOther => 'その他';

  @override
  String get rcfgInherit => '継承';

  @override
  String rcfgInEffect(String value, String scope) {
    return '有効な値: $value — $scope';
  }

  @override
  String get rcfgNotSet => '有効な値: 未設定 — git の既定値';

  @override
  String get rcfgUserName => '名前';

  @override
  String get rcfgUserEmail => 'メール';

  @override
  String get rcfgPullRebase => 'リベースでプル';

  @override
  String get rcfgAutoSetupRemote => '初回プッシュ時にアップストリームを設定';

  @override
  String get rcfgFetchPrune => 'フェッチ時にプルーン';

  @override
  String get rcfgAutocrlf => '改行コード';

  @override
  String get rcfgGpgSign => 'コミットに署名';

  @override
  String get rcfgRerere => '記録済みの解決を再利用';

  @override
  String get rcfgSave => '保存';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Mergelio で作成するコミットはプロファイル「$label」を使用します: $name <$email>。以下の値は Mergelio 以外での git に適用されます。';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Mergelio のプル方法はリベースのため、この設定に関係なく Mergelio は --rebase でプルします。';

  @override
  String get rcfgPullMergeApp =>
      'Mergelio のプル方法はマージで、判断を git に任せます。この設定によって決まります。';

  @override
  String get rcfgPruneNote =>
      'Mergelio はフェッチ時に常にプルーンします。この設定は Mergelio 以外での git に適用されます。';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio はブランチの初回プッシュ時に自らアップストリームを設定します。この設定は Mergelio 以外での git に適用されます。';

  @override
  String rcfgWriteFailed(String key) {
    return '$key を変更できませんでした';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'git config を読み込めませんでした: $error';
  }

  @override
  String get extOpenInEditor => 'エディターで開く';

  @override
  String get extOpenInDiffTool => '差分ツールで開く';

  @override
  String get extOpenInMergeTool => 'マージツールで開く';

  @override
  String extOpenInMergeToolNamed(String path) {
    return '$path をマージツールで開く';
  }

  @override
  String get extMergeTool => 'マージツール';

  @override
  String extFileMissing(String path) {
    return '$path はワーキングツリーにありません';
  }

  @override
  String get extBadCommand => 'エディターのコマンドを解釈できません';

  @override
  String get extBadCommandHint => '設定 → 一般 → ファイルを開くアプリ で引用符を確認してください。';

  @override
  String extLaunchFailed(String program) {
    return '$program を開けませんでした';
  }

  @override
  String get extNoDiffTool => '差分ツールが設定されていません';

  @override
  String get extNoDiffToolHint =>
      '次のコマンドで設定してください: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'マージツールが設定されていません';

  @override
  String get extNoMergeToolHint =>
      '次のコマンドで設定してください: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool はターミナルで動作します';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio はターミナル用ツールを表示できません。diff.guitool または merge.guitool に GUI ツールを設定してください。';

  @override
  String extToolFailed(String tool) {
    return '$tool がエラーを報告しました';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path を $tool で解決しました';
  }

  @override
  String extStillConflicted(String path) {
    return '$path にはまだ競合があります';
  }

  @override
  String get extStillConflictedHint =>
      'マージツールが成功を報告しなかったため、git はファイルを未解決のままにしました。';

  @override
  String get prefsOpenFilesWith => 'ファイルを開くアプリ';

  @override
  String get extEditorSystem => 'システムのデフォルト';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'カスタム';

  @override
  String get extEditorCommandLabel => 'エディターのコマンド';

  @override
  String get extEditorPlaceholders => '置換される値:';

  @override
  String get extOpenIn => 'アプリで開く…';

  @override
  String extTooManyDiffTools(int count) {
    return '差分ツールがすでに $count 個開いています';
  }

  @override
  String get extTooManyDiffToolsHint => '別のツールを開くには、いずれかを閉じてください。';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path は片側で削除されています';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'マージツールでは解決できません。ここでどちらかの側を残すか、ファイルを削除してください。';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool がまだ開いている可能性があります';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio は待機を終了しました。ファイルは競合したままで、ツールでこれから保存した内容はステージされません。';

  @override
  String get menuAddNote => 'ノートを追加…';

  @override
  String get menuEditNote => 'ノートを編集…';

  @override
  String get menuRemoveNote => 'ノートを削除';

  @override
  String get cdNote => 'ノート';

  @override
  String get cdNoteUnreadable => 'ノートを読み込めませんでした';

  @override
  String get cdCopyNote => 'ノートをコピー';

  @override
  String get noteAddTitle => 'ノートを追加';

  @override
  String get noteEditTitle => 'ノートを編集';

  @override
  String get noteHint =>
      'ノートはコミットを変更せずに添付されます。空のまま保存すると削除されます。ノートはリモートのメニューからプッシュするまで、このマシンにのみ保存されます。';

  @override
  String get sbPushNotes => 'ノートをプッシュ';

  @override
  String get sbFetchNotes => 'ノートをフェッチ';

  @override
  String actSetNote(String sha) {
    return '$sha のノートを保存';
  }

  @override
  String actRemoveNote(String sha) {
    return '$sha のノートを削除';
  }

  @override
  String actPushNotes(String remote) {
    return 'ノートを $remote にプッシュ';
  }

  @override
  String actFetchNotes(String remote) {
    return 'ノートを $remote からフェッチ';
  }

  @override
  String actFetchPr(int number) {
    return 'プルリクエスト #$number をフェッチ';
  }

  @override
  String actFetchMr(int number) {
    return 'マージリクエスト !$number をフェッチ';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin に存在しません。削除されたか、origin が作成元のリポジトリではない可能性があります。';

  @override
  String get actPrMovedWhileOpening => '開いている間にリクエストが変更されました。もう一度お試しください。';

  @override
  String get actPrTargetUnusable => 'リクエストの対象ブランチ名は git でフェッチできません。';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'リクエストの対象であるブランチ $branch が origin にありません。';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch はすでに最新です';
  }

  @override
  String get actNoNotesToPush => 'プッシュするノートはありません';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote にノートはありません';
  }

  @override
  String get mdViewSource => 'ソース';

  @override
  String get mdViewRendered => 'プレビュー';

  @override
  String get mdRemoteImageBlocked => 'リモートの画像は読み込まれません';

  @override
  String get mdSideAbsent => 'この側にファイルは存在しません';

  @override
  String get mdCouldNotOpenLink => 'ブラウザーでリンクを開けませんでした';

  @override
  String ntfOpFinished(String op) {
    return '$op が完了しました';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op に失敗しました: $error';
  }

  @override
  String get ntfCloneFinished => 'クローンが完了しました';

  @override
  String ntfCloneFailed(String error) {
    return 'クローンに失敗しました: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref が作成されました: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref が作成されました: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref がマージされました';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref がマージされました';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref がクローズされました';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref がクローズされました';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref はオープンではなくなりました';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref はオープンではなくなりました';
  }

  @override
  String ntfCiPassed(String branch) {
    return '$branch で CI が成功しました';
  }

  @override
  String ntfCiFailed(String branch) {
    return '$branch で CI が失敗しました';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return '$branch ($ref) で CI が成功しました';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return '$branch ($ref) で CI が失敗しました';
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
      other: '$n 件の PR が作成されました',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 件の MR が作成されました',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 件の PR がクローズされました',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 件の MR がクローズされました',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 件のコミットで CI が失敗しました',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 件のコミットで CI が成功しました',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => '通知';

  @override
  String get ntfMaster => 'デスクトップ通知';

  @override
  String get ntfEventLongOps => '時間のかかる操作の完了';

  @override
  String get ntfEventCi => 'CI の結果';

  @override
  String get ntfEventPullRequests => 'プルリクエストの変更';

  @override
  String get ntfLongOpThreshold => '次より長い操作を通知';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n 秒';
  }

  @override
  String get ntfForgeHelp =>
      'CI とプルリクエストの通知は、リポジトリ内のすべてのオープンなプルリクエストと現在のブランチが対象です。Mergelio がフォーカスされていない間にバックグラウンドで GitHub/GitLab を確認します。対象は、通知をオンにしている開いているリポジトリのみです。';

  @override
  String get ntfRepoSection => 'このリポジトリの通知';

  @override
  String get ntfRepoMasterOff =>
      'グローバル設定でデスクトップ通知がオフになっているため、オンにするまで何も表示されません。';

  @override
  String ntfUseGlobal(String state) {
    return 'グローバル設定を使用 ($state)';
  }

  @override
  String get ntfOn => 'オン';

  @override
  String get ntfOff => 'オフ';

  @override
  String get ntfNoForge => 'このリポジトリにはフォージのアカウントがありません — CI とプルリクエストの通知は動作しません。';

  @override
  String get prefsTabNetwork => 'ネットワーク';

  @override
  String get proxyTitle => 'プルリクエストとアップデート確認のプロキシ';

  @override
  String get proxyModeAuto => 'git と同じ';

  @override
  String get proxyModeManual => '手動';

  @override
  String get proxyModeOff => 'プロキシなし';

  @override
  String get proxyUrlLabel => 'プロキシ URL';

  @override
  String get proxyStatusDirect => '現在: 直接接続';

  @override
  String proxyStatusDirectFrom(String setting) {
    return '現在: 直接接続 ($setting による設定)';
  }

  @override
  String proxyStatusVia(String address) {
    return '現在: $address 経由';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return '現在: $address 経由 ($setting から)';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting は SOCKS または https:// のプロキシを指定していますが、Mergelio 自身のリクエストでは使用できないため、直接接続します。';
  }

  @override
  String get proxyAutoNote =>
      'git のグローバルまたはシステムの設定にある http.proxy を使用し、次に環境変数 HTTPS_PROXY、http_proxy、ALL_PROXY を使用します。NO_PROXY に記載されたホストは除外されます。特定のリポジトリの設定にあるプロキシは、そのリポジトリでの git コマンドにのみ適用されます。';

  @override
  String get proxyGuiEnvNote =>
      'Finder や Dock から起動したアプリには、シェルのプロファイルでエクスポートした変数が渡されません。すべての起動方法に適用するには git の http.proxy を設定してください。';

  @override
  String get proxyGitNote =>
      'git 自身のコマンド (fetch、pull、push、clone) は常に git の設定に従います。';

  @override
  String get proxyManualNote => 'NO_PROXY に記載されたホストを含め、すべてのリクエストがこのプロキシを経由します。';

  @override
  String proxyCredentialsDropped(String setting) {
    return '$setting のユーザー名とパスワードは送信できません。Mergelio では両方が必要で、どちらにも「;」を含めず、ユーザー名に「:」を含めないでください。認証が必要なプロキシはこれらのリクエストを拒否します。';
  }

  @override
  String get proxyForGit => 'この設定を git コマンドにも使用';

  @override
  String get proxyForGitNote =>
      'https 経由の fetch、pull、push、clone で、git 自身のプロキシ設定の代わりにこの設定を使用します。git で特定の URL 用に設定されたプロキシは引き続き優先され、ssh のリモートには影響しません。';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version ではこの設定を使用できません。git 2.31 以降が必要なため、git コマンドは独自のプロキシ設定を使用し続けます。';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '');
    return '$repo では、$remotes は ssh で接続します$_temp0。この設定は ssh には適用されず、git は ssh の通信をサーバーに直接送信します。';
  }

  @override
  String get convTitle => '会話';

  @override
  String convTitleCount(int count) {
    return '会話 ($count)';
  }

  @override
  String get convCommentsTitle => 'コメント';

  @override
  String convCommentsTitleCount(int count) {
    return 'コメント ($count)';
  }

  @override
  String get convEmpty => 'コメントはまだありません。';

  @override
  String get convApproved => '承認済み';

  @override
  String get convChangesRequested => '変更をリクエスト';

  @override
  String get convCommented => 'コメント済み';

  @override
  String get convDismissed => '却下';

  @override
  String convApprovedBy(String names) {
    return '承認: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return '変更をリクエスト: $names';
  }

  @override
  String get convOutdated => '古い';

  @override
  String get convResolved => '解決済み';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString までのディスカッションを表示しています。残りはブラウザーで開いてください。';
  }

  @override
  String get convTruncatedUndated => 'ディスカッションの一部のみを表示しています。残りはブラウザーで開いてください。';

  @override
  String get convRefresh => '会話を更新';

  @override
  String get fwComposerHint => 'コメントを残す';

  @override
  String get fwComment => 'コメント';

  @override
  String get fwApprove => '承認';

  @override
  String get fwRequestChanges => '変更をリクエスト';

  @override
  String get fwReply => '返信';

  @override
  String get fwReplyHint => '返信を入力';

  @override
  String get fwSend => '送信';

  @override
  String get fwPosted => 'コメントを投稿しました';

  @override
  String get fwReplied => '返信を投稿しました';

  @override
  String get fwApprovedDone => '承認しました';

  @override
  String get fwChangesRequestedDone => '変更をリクエストしました';

  @override
  String fwFailed(String forge) {
    return '$forge に投稿できませんでした';
  }

  @override
  String get fwBlockedOff =>
      'フォージでの操作はオフになっています。ここでコメントやレビューを行うには、設定 → 認証情報 でオンにしてください。';

  @override
  String fwBlockedNoToken(String forge) {
    return 'ここでコメントやレビューを行うには、設定 → 認証情報 で $forge のトークンを追加してください。';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'このトークンは読み取り専用です。コメントとレビューには「$scope」スコープが必要です。';
  }

  @override
  String get fwBlockedNoForge => 'このリポジトリは Mergelio が書き込めるフォージ上にありません。';

  @override
  String get fwCheckingAccess => 'このトークンの権限を確認しています…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge に拒否されました: このトークンまたはアカウントには、ここでその操作を行う権限がありません。';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge に却下されました: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge が変更を却下しました。';
  }

  @override
  String get pfForgeWrites => 'フォージでの操作を許可';

  @override
  String get pfForgeWritesBody =>
      'Mergelio がトークンを使って、プルリクエストやマージリクエストの作成、コメント、返信、レビューの送信、マージ、クローズ、再オープン、失敗した CI の再実行、Issue の作成、コメント、クローズ、再オープン、ラベル付けを行えるようにします。いずれもクリックしたときにのみ実行されます。オフ: Mergelio はフォージから読み取りのみを行います。';

  @override
  String get fwMaybeSent =>
      '時間内に応答がありませんでした — 投稿されている可能性があります。再送信する前に会話を確認してください。';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'コメントは投稿されませんでした: $reason';
  }

  @override
  String get fwMerge => 'マージ…';

  @override
  String fwMergeTitle(String label, String target) {
    return '$label を $target にマージしますか？';
  }

  @override
  String get fwMergeMethodMerge => 'マージコミットを作成';

  @override
  String get fwMergeMethodSquash => 'スカッシュしてマージ';

  @override
  String get fwMergeMethodRebase => 'リベースしてマージ';

  @override
  String get fwMergeConfirm => 'マージ';

  @override
  String fwMergeForgeCommits(String forge) {
    return 'マージは $forge 側で行われます — Mergelio はローカルに何もコミットしません。ここで確認するには、後でフェッチしてください。この操作は Mergelio から元に戻せません。';
  }

  @override
  String get fwMergedDone => 'マージしました';

  @override
  String get fwMergeHeadMoved =>
      'このレビューを開いた後に新しいコミットがプッシュされました。確認した内容をマージするには、レビューを開き直してください。';

  @override
  String get fwMergeNoMethod => 'このリポジトリでは、Mergelio が使用できるマージ方法が許可されていません。';

  @override
  String get fwClose => 'クローズ';

  @override
  String get fwReopen => '再オープン';

  @override
  String get fwClosedDone => 'クローズしました';

  @override
  String get fwReopenedDone => '再オープンしました';

  @override
  String get fwRerun => '失敗したものを再実行';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '失敗した $count 件の実行を再実行しています',
      one: '失敗した 1 件の実行を再実行しています',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return '$forge で再実行できる失敗した実行はありません';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を再実行できませんでした',
      one: '1 件を再実行できませんでした',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge では現在このリクエストの差分が変わっています。現在の内容にコメントするには、レビューを開き直してください。';
  }

  @override
  String rcCommentOnLine(int line) {
    return '$line 行目にコメント';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return '$start–$end 行目にコメント';
  }

  @override
  String get rcCommentThisLine => 'この行にコメント';

  @override
  String get rcCommentHint => 'これらの行にコメント';

  @override
  String get rcAddToReview => 'レビューに追加';

  @override
  String get rcSave => '保存';

  @override
  String get rcEdit => '編集';

  @override
  String get rcDelete => '削除';

  @override
  String get rcPending => '保留中';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保留中のコメント $count 件',
      one: '保留中のコメント 1 件',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'レビューを送信…';

  @override
  String get rcDiscard => '破棄';

  @override
  String get rcDiscardTitle => '保留中のコメントを破棄しますか？';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '作成した $count 件のコメントは失われます。',
      one: '作成したコメントは失われます。',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'このリクエストの別のバージョンで作成されたため、送信できなくなりました。必要な内容をコピーしてから破棄してください。';

  @override
  String rcSubmitTitle(String label) {
    return '$label をレビュー';
  }

  @override
  String get rcSummaryHint => '概要 (任意)';

  @override
  String get rcSummaryNeeded => '変更をリクエストするには概要が必要です。';

  @override
  String get rcSubmit => '送信';

  @override
  String get rcSubmitted => 'レビューを送信しました';

  @override
  String get rcDropTitle => '作成中のコメントを破棄しますか？';

  @override
  String get rcDropBody => '入力した内容は失われます。';

  @override
  String fwErrDraftsPending(String forge) {
    return '$forge にこのリクエストの未公開の下書きコメントがあります。先にそちらで公開または削除してください — このレビューを送信すると、それらも公開されます。';
  }

  @override
  String get rcSubmitDropTitle => '作成中のコメントを含めずに送信しますか？';

  @override
  String get rcSubmitDropBody =>
      'このコメントはまだレビューに含まれておらず、失われます。ほかのコメントと一緒に送信するには、先に追加または保存してください。';

  @override
  String get rcSubmitDropConfirm => '含めずに送信';

  @override
  String rcWhyTwoDot(String mode) {
    return '行コメントは「$mode」ビュー (リクエスト自体の差分を表示するビュー) で作成します。';
  }

  @override
  String get cprTitlePr => 'プルリクエストを作成';

  @override
  String get cprTitleMr => 'マージリクエストを作成';

  @override
  String get cprTitleLabel => 'タイトル';

  @override
  String get cprDescriptionLabel => '説明';

  @override
  String get cprTargetHint => '対象ブランチ';

  @override
  String get cprDraft => 'ドラフトとして作成';

  @override
  String cprPublishNote(String branch) {
    return '$branch はまだ origin にありません。先に origin にプッシュし、追跡するように設定します。';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '先に新しいコミット $count 件をプッシュ',
      one: '先に新しいコミット 1 件をプッシュ',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => '作成';

  @override
  String get cprPushAndCreate => 'プッシュして作成';

  @override
  String get cprOpenInBrowser => 'ブラウザーで開く';

  @override
  String cprCreatedPr(int number) {
    return 'プルリクエスト #$number を作成しました';
  }

  @override
  String cprCreatedMr(int number) {
    return 'マージリクエスト !$number を作成しました';
  }

  @override
  String get cprOpenReview => 'レビュー';

  @override
  String get cprMaybeCreatedPr =>
      '時間内に応答がありませんでした — 作成されている可能性があります。再度作成する前にプルリクエストを確認してください。';

  @override
  String get cprMaybeCreatedMr =>
      '時間内に応答がありませんでした — 作成されている可能性があります。再度作成する前にマージリクエストを確認してください。';

  @override
  String actPushBranch(String branch) {
    return '$branch をプッシュ';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'origin には $branch のコミットのうち $count 件がまだありません — リクエストのページには origin にある内容のみが表示されます',
      one:
          'origin には $branch のコミットのうち 1 件がまだありません — リクエストのページには origin にある内容のみが表示されます',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'プッシュ';

  @override
  String cprAccessUnknown(String forge) {
    return '$forge のトークンの権限を確認できなかったため、代わりにリクエストのページを開きました';
  }

  @override
  String get cprOpenedInBrowser => 'ブラウザーで開きました';

  @override
  String get cprHintOffPr =>
      'Mergelio でプルリクエストを作成するには、設定 → 認証情報 で「フォージでの操作を許可」をオンにしてください。';

  @override
  String get cprHintOffMr =>
      'Mergelio でマージリクエストを作成するには、設定 → 認証情報 で「フォージでの操作を許可」をオンにしてください。';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Mergelio でプルリクエストを作成するには、設定 → 認証情報 で $forge のトークンを追加してください。';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Mergelio でマージリクエストを作成するには、設定 → 認証情報 で $forge のトークンを追加してください。';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'このトークンは読み取り専用です。Mergelio でプルリクエストを作成するには「$scope」スコープが必要です。';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'このトークンは読み取り専用です。Mergelio でマージリクエストを作成するには「$scope」スコープが必要です。';
  }

  @override
  String get ixClose => 'Issue をクローズ';

  @override
  String get ixReopen => 'Issue を再オープン';

  @override
  String get ixClosedDone => 'Issue をクローズしました';

  @override
  String get ixReopenedDone => 'Issue を再オープンしました';

  @override
  String get ixLabels => 'ラベル…';

  @override
  String ixLabelsTitle(int number) {
    return '#$number のラベル';
  }

  @override
  String get ixLabelsNone => 'このリポジトリにはまだラベルがありません。ラベルはフォージ上で作成します。';

  @override
  String get ixLabelsSave => '保存';

  @override
  String get ixLabelsDone => 'ラベルを更新しました';

  @override
  String get ixNew => '新しい Issue';

  @override
  String ixCreated(int number) {
    return 'Issue #$number を作成しました';
  }

  @override
  String get ixOpenIssue => '開く';

  @override
  String get ixMaybeCreated =>
      '時間内に応答がありませんでした — 作成されている可能性があります。再度作成する前に Issue を確認してください。';

  @override
  String ixAccessUnknown(String forge) {
    return '$forge のトークンの権限を確認できなかったため、代わりに新しい Issue のページを開きました';
  }

  @override
  String get ixHintOff =>
      'Mergelio で Issue を作成するには、設定 → 認証情報 で「フォージでの操作を許可」をオンにしてください。';

  @override
  String ixHintNoToken(String forge) {
    return 'Mergelio で Issue を作成するには、設定 → 認証情報 で $forge のトークンを追加してください。';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'このトークンは読み取り専用です。Mergelio で Issue を作成するには「$scope」スコープが必要です。';
  }

  @override
  String get forgeCouldNotOpenNewIssue => 'ブラウザーで新しい Issue のページを開けませんでした';

  @override
  String get prefsTabAi => 'AI';

  @override
  String get aiOllamaTitle => 'ローカルモデル (Ollama)';

  @override
  String get aiOllamaEnable => 'ローカルの Ollama モデルを使用';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio は下記のアドレスの Ollama サーバーとのみ通信します。オフの間はどこにも接続しません。';

  @override
  String get aiOllamaAddress => 'サーバーのアドレス';

  @override
  String get aiOllamaAddressInvalid =>
      'ユーザー名やパスワードを含まない http:// または https:// のアドレスを入力してください (例: http://localhost:11434)';

  @override
  String get aiOllamaChecking => '確認しています…';

  @override
  String aiOllamaConnected(String version) {
    return '接続済み — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return '$address で Ollama が実行されていません';
  }

  @override
  String get aiOllamaNotOllama => 'このアドレスで応答がありましたが、Ollama ではありません';

  @override
  String aiOllamaHttpError(int code) {
    return 'サーバーが HTTP $code を返しました。Ollama がプロキシの背後にある場合は、プロキシがリクエストを通過させているか確認してください。';
  }

  @override
  String get aiOllamaRefresh => '再確認';

  @override
  String get aiOllamaModel => 'モデル';

  @override
  String get aiOllamaNoModels =>
      'ダウンロード済みのモデルがまだありません。ターミナルで「ollama pull <model>」を実行してから、再確認してください。';

  @override
  String get aiOllamaModelsFailed => 'ダウンロード済みのモデルを一覧表示できませんでした';

  @override
  String get aiOllamaModelNone => 'モデルを選択';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model はこのサーバーにダウンロードされていません';
  }

  @override
  String get aiGenButton => 'AI でメッセージを作成';

  @override
  String get aiGenTitle => 'コミットメッセージを作成中';

  @override
  String aiGenWorking(String model) {
    return '$model がメッセージを作成しています…';
  }

  @override
  String aiGenRemote(String host) {
    return 'このために変更内容が $host に送信されます。';
  }

  @override
  String aiGenFailed(String reason) {
    return 'メッセージは作成されませんでした: $reason';
  }

  @override
  String get aiGenNothing => 'モデルの応答にメッセージが含まれていませんでした';

  @override
  String get aiGenOwnTitle => 'メッセージを自分で作成';

  @override
  String get aiGenOwnHint =>
      'これは、スカッシュしたコミットを git が結合して作成したメッセージです。変更するか、そのまま使用してください。';

  @override
  String get aiGenKeep => 'git のメッセージを使用';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'スカッシュしたコミット $index/$count: $subject';
  }

  @override
  String get rbAiSquash => 'スカッシュしたコミットのメッセージを AI で作成';

  @override
  String rbAiSquashHint(String model) {
    return 'リベースの完了後、$model がスカッシュで作成された各コミットの新しいメッセージを作成します。キャンセルして自分で作成することもできます。';
  }

  @override
  String get aiMergeButton => 'AI でマージを提案';

  @override
  String get aiMergeAll => 'すべてを AI で提案';

  @override
  String get aiMergeTitle => '競合をマージ中';

  @override
  String aiMergeWorking(String model) {
    return '$model が競合をマージしています…';
  }

  @override
  String get aiMergeSuggestion =>
      'AI による提案です — 内容を確認してから、使用または変更してください。それまでは何も解決されません。';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return '$path の競合 $index/$count';
  }

  @override
  String get mergeLineByLine =>
      '各行は片側でのみ変更されているため、ベースから行ごとにマージしました。内容を確認してから使用してください。';

  @override
  String get aiMergeReplaceTitle => '編集内容を置き換えますか？';

  @override
  String get aiMergeReplaceBody => 'この競合の結果にはあなたの変更が含まれています。新しい提案で置き換えられます。';

  @override
  String get aiMergeReplace => '置換';

  @override
  String get insTitle => 'リポジトリの統計';

  @override
  String get insPaletteOpen => 'リポジトリの統計…';

  @override
  String get insPeriodAll => '全履歴';

  @override
  String get insPeriodYear => '過去 12 か月';

  @override
  String get insPeriodQuarter => '過去 90 日';

  @override
  String get insPeriodMonth => '過去 30 日';

  @override
  String get insStatCommits => 'コミット';

  @override
  String get insStatContributors => 'コントリビューター';

  @override
  String get insStatLines => '変更行数';

  @override
  String get insStatFiles => '変更ファイル数';

  @override
  String get insActivity => 'コミットアクティビティ';

  @override
  String get insPerWeek => '週ごと';

  @override
  String get insPerMonth => '月ごと';

  @override
  String get insPerYear => '年ごと';

  @override
  String get insLoadFailed => '履歴を読み込めませんでした。';

  @override
  String get insRetry => '再試行';

  @override
  String insWeekOf(String date) {
    return '$date からの週';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のコミット',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'コントリビューター';

  @override
  String get insFiles => '変更の多いファイル';

  @override
  String insShowAll(int count) {
    return 'すべて表示（$count）';
  }

  @override
  String get insShowFewer => '表示を減らす';

  @override
  String get insOnlyAuthor => 'この人の作業だけを表示';

  @override
  String get insShowEveryone => '全員を表示';

  @override
  String get insEmpty => 'この期間のコミットはありません。';

  @override
  String get insFootnote =>
      'マージコミットは数えません。日付は各変更が書かれた日時（作成者の日付）です。名前はリポジトリの .mailmap に従います。';

  @override
  String insTruncated(String count) {
    return '最新の $count 件のコミットだけを数えています。';
  }
}
