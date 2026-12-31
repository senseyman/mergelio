// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String get delete => '삭제';

  @override
  String get close => '닫기';

  @override
  String get apply => '적용';

  @override
  String get import => '가져오기';

  @override
  String get export => '내보내기';

  @override
  String get tooltipTerminal => '터미널 (⌘`)';

  @override
  String get tooltipSearch => '검색 (⌘F)';

  @override
  String get tooltipPalette => '명령 팔레트 (⌘K)';

  @override
  String get tooltipPreferences => '환경설정 (⌘,)';

  @override
  String get tooltipProfiles => '프로필';

  @override
  String get tooltipProjectFiles => '프로젝트 파일';

  @override
  String get tooltipHistory => '기록';

  @override
  String get opFetch => '페치';

  @override
  String get opPull => '풀';

  @override
  String get opPullRebase => '풀 (리베이스)';

  @override
  String get opPush => '푸시';

  @override
  String get opPushOrigin => 'origin에 푸시';

  @override
  String get opForcePush => '강제 푸시 (with lease)';

  @override
  String get opPushOptions => '푸시…';

  @override
  String get welcomeOpen => '열기';

  @override
  String get welcomeRecents => '최근 리포지토리';

  @override
  String get welcomeNoRecents => '최근 리포지토리가 아직 없습니다';

  @override
  String get prefsTitle => '환경설정';

  @override
  String get prefsTabGeneral => '일반';

  @override
  String get prefsTabAppearance => '모양';

  @override
  String get prefsTabShortcuts => '단축키';

  @override
  String get prefsTabCredentials => '자격 증명';

  @override
  String get prefsAutoFetch => '자동 페치';

  @override
  String get prefsFetchNotesWithFetch => '페치할 때마다 노트도 페치';

  @override
  String get prefsAutoFetchInterval => '자동 페치 간격';

  @override
  String get prefsConfirmDestructive => '되돌릴 수 없는 작업 확인';

  @override
  String get prefsRestoreTabs => '시작 시 탭 복원';

  @override
  String get prefsZoom => '확대/축소';

  @override
  String get prefsGroupStyle => '그룹 전환기';

  @override
  String get prefsPullStrategy => '풀 전략';

  @override
  String get prefsPullAutostash => '풀 시 자동 스태시';

  @override
  String get prefsDateFormat => '날짜 형식';

  @override
  String get prefsGraphColumns => '그래프 열';

  @override
  String get prefsCompactRows => '간결한 행';

  @override
  String get prefsLanguage => '언어';

  @override
  String get prefsTheme => '테마';

  @override
  String get prefsAccent => '강조 색';

  @override
  String get prefsBranchColours => '브랜치 색상';

  @override
  String get prefsResetColours => '색상 초기화';

  @override
  String get prefsSavedThemes => '저장된 테마';

  @override
  String get prefsSaveCurrent => '현재 테마 저장…';

  @override
  String get strategyMerge => '병합';

  @override
  String get strategyRebase => '리베이스';

  @override
  String get dateMedium => '보통';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => '짧게';

  @override
  String get prefsClockFormat => '시계';

  @override
  String get clock24 => '24시간';

  @override
  String get clock12 => '12시간';

  @override
  String get themeDark => '어둡게';

  @override
  String get themeLight => '밝게';

  @override
  String get themeSystem => '시스템';

  @override
  String get languageSystem => '시스템';

  @override
  String get graphHistory => '기록';

  @override
  String get graphLoadingOlder => '이전 커밋 불러오는 중…';

  @override
  String get graphCompact => '간결하게';

  @override
  String get filterHideMerges => '병합 숨기기';

  @override
  String get filterHideTags => '태그 숨기기';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'Diff에서…';

  @override
  String get searchContentHelp => '이 텍스트를 추가하거나 제거한 커밋';

  @override
  String get searchContentRegexHelp => '이 정규식과 일치하는 줄을 추가하거나 제거한 커밋';

  @override
  String get searchRunning => '검색 중…';

  @override
  String get searchNoMatches => '일치 항목 없음';

  @override
  String get searchAuthorHelp => '이름 또는 이메일로 전체 기록에서 검색합니다';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이전 기록에 최대 $count개의 일치 항목이 더 있습니다 — 더 불러오기',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => '날짜';

  @override
  String get filterDateHelp => '커밋이 작성된 날짜로 필터링';

  @override
  String get filterDateAny => '전체 기간';

  @override
  String get filterDateWeek => '최근 7일';

  @override
  String get filterDateMonth => '최근 30일';

  @override
  String get filterDateYear => '최근 12개월';

  @override
  String get filterDateCustom => '사용자 지정 기간…';

  @override
  String filterDateSince(String date) {
    return '$date 이후';
  }

  @override
  String filterDateUntil(String date) {
    return '$date까지';
  }

  @override
  String get menuCheckout => '이 커밋 체크아웃';

  @override
  String get menuCreateBranch => '여기에 브랜치 만들기';

  @override
  String get menuCreateTag => '여기에 태그 만들기';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => '되돌리기';

  @override
  String get menuRebaseHere => '여기로 리베이스…';

  @override
  String get menuCreateFixup => '이 커밋의 fixup 준비';

  @override
  String get menuResetMixed => '여기로 리셋 (--mixed)';

  @override
  String get menuResetHard => '여기로 리셋 (--hard)';

  @override
  String get menuEditMessage => '메시지 편집…';

  @override
  String get menuSplitCommit => '커밋 분할…';

  @override
  String get menuCopySummary => '요약 복사';

  @override
  String get menuCopyDescription => '설명 복사';

  @override
  String get menuCopyMessage => '메시지 복사';

  @override
  String get menuCopySha => 'SHA 복사';

  @override
  String get menuMarkCompare => '비교 대상으로 표시';

  @override
  String get menuClearCompareMark => '비교 표시 지우기';

  @override
  String menuCompareWith(String ref) {
    return '$ref과(와) 비교';
  }

  @override
  String get rewordTitle => '커밋 메시지 편집';

  @override
  String get commitMessageUnreadable => '이 커밋의 메시지를 읽을 수 없습니다';

  @override
  String get rewordPushedTitle => '푸시된 커밋을 다시 작성하시겠습니까?';

  @override
  String rewordPushedBody(String branches) {
    return '이 커밋은 이미 $branches에 있습니다. 메시지를 변경하면 기록이 다시 작성되므로 브랜치를 강제 푸시해야 하며, 이를 풀한 사람은 모두 리셋해야 합니다.';
  }

  @override
  String get rewordPushedConfirm => '그래도 다시 작성';

  @override
  String splitPushedBody(String branches) {
    return '이 커밋은 이미 $branches에 있습니다. 분할하면 기록이 다시 작성되므로 브랜치를 강제 푸시해야 하며, 이를 풀한 사람은 모두 리셋해야 합니다.';
  }

  @override
  String get mergeResolveConflicts => '충돌 해결';

  @override
  String get mergeRebase => '리베이스';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return '$sha 되돌리기';
  }

  @override
  String mergeInto(String branch, String into) {
    return '$branch → $into 병합';
  }

  @override
  String mergeBranch(String branch) {
    return '$branch 병합';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total 해결됨';
  }

  @override
  String get mergeNextUnresolved => '다음 미해결 항목';

  @override
  String get mergeAbort => '중단';

  @override
  String get mergeResolve => '해결';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return '커밋 $sha, 작성자 $author: $message';
  }

  @override
  String get a11yWorkingChanges => '작업 트리 변경 사항';

  @override
  String get a11yCommitGraph => '커밋 기록 그래프';

  @override
  String get shellAddRepository => '리포지토리 추가';

  @override
  String get shellOpenRepoMenu => '열기…';

  @override
  String get shellCloneRepoMenu => '복제…';

  @override
  String get shellCreateRepoMenu => '만들기…';

  @override
  String get shellOpenRecentMenu => '최근 항목 열기';

  @override
  String get shellRepoGroup => '리포지토리 그룹';

  @override
  String get shellAllGroups => '전체';

  @override
  String get shellNewGroup => '새 그룹';

  @override
  String get shellNewGroupMenu => '새 그룹…';

  @override
  String get shellGroupName => '그룹 이름';

  @override
  String get shellRenameGroup => '그룹 이름 바꾸기';

  @override
  String get shellRenameMenu => '이름 바꾸기…';

  @override
  String get shellRenameGroupMenu => '그룹 이름 바꾸기…';

  @override
  String get shellDeleteGroupTitle => '그룹을 삭제하시겠습니까?';

  @override
  String get shellDeleteGroupMenu => '그룹 삭제…';

  @override
  String shellDeleteGroupBody(String name) {
    return '\"$name\" 그룹이 전환기에서 제거됩니다. 그룹에 있던 리포지토리는 그룹 없이 열린 상태로 유지됩니다.';
  }

  @override
  String get shellCloseTab => '탭 닫기';

  @override
  String get shellCloseOthers => '다른 탭 닫기';

  @override
  String shellRemoveFromGroup(String name) {
    return '$name에서 제거';
  }

  @override
  String shellMoveToGroup(String name) {
    return '$name(으)로 이동';
  }

  @override
  String get tabWorktree => '워크트리';

  @override
  String tabWorktreeOf(String parent) {
    return '$parent의 워크트리';
  }

  @override
  String get wtAdd => '워크트리 추가';

  @override
  String get wtLocation => '위치';

  @override
  String get wtBrowse => '찾아보기…';

  @override
  String get wtNewBranch => '새 브랜치';

  @override
  String get wtFrom => '기준';

  @override
  String get wtExistingBranch => '기존 브랜치';

  @override
  String get wtDetachedAt => '분리된 위치';

  @override
  String wtHeldBy(String name) {
    return '— $name에서 사용 중';
  }

  @override
  String get wtBranchExists => '해당 브랜치가 이미 있습니다';

  @override
  String get wtDirNotEmpty => '해당 디렉터리가 비어 있지 않습니다';

  @override
  String get wtSubmodulesNote =>
      '새 워크트리에서는 하위 모듈이 체크아웃되지 않습니다. 해당 위치에서 직접 초기화하세요.';

  @override
  String get wtOpenInNewTab => '새 탭에서 열기';

  @override
  String get wtRemoveTitle => '워크트리를 제거하시겠습니까?';

  @override
  String wtCheckedOutBranch(String branch) {
    return '체크아웃됨: $branch';
  }

  @override
  String get wtDirDeleted => '디렉터리가 삭제됩니다.';

  @override
  String get wtRemove => '제거';

  @override
  String get wtHasChangesTitle => '워크트리에 변경 사항이 있습니다';

  @override
  String get wtForcingDiscards => '강제로 진행하면 해당 변경 사항이 버려집니다.';

  @override
  String get wtForceRemove => '강제 제거';

  @override
  String get wtMoveTitle => '워크트리 이동';

  @override
  String get wtAlreadyThere => '이미 해당 위치에 있습니다';

  @override
  String wtNewLocationFor(String name) {
    return '$name의 새 위치';
  }

  @override
  String get wtMove => '이동';

  @override
  String get wtAlreadyCheckedOut => '이미 체크아웃됨';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch 브랜치가 다음 위치의 워크트리에 체크아웃되어 있습니다';
  }

  @override
  String get wtTwoPlacesWarning =>
      '그래도 체크아웃하면 브랜치가 두 곳에 동시에 존재하게 되며, 한쪽에서 만든 커밋이 다른 쪽에 반영되지 않습니다.';

  @override
  String get wtCheckoutAnyway => '그래도 체크아웃';

  @override
  String get wtOpenWorktree => '워크트리 열기';

  @override
  String get wtPruneTitle => '오래된 워크트리 정리';

  @override
  String get wtNothingToPrune => '정리할 항목이 없습니다.';

  @override
  String get wtEntriesWillBeRemoved => '다음 항목이 제거됩니다:';

  @override
  String get wtPrune => '정리';

  @override
  String get sbRepository => '리포지토리';

  @override
  String get sbCollapse => '접기';

  @override
  String get sbCouldNotRead => '리포지토리를 읽을 수 없습니다';

  @override
  String get sbRetry => '다시 시도';

  @override
  String get sbBranches => '브랜치';

  @override
  String get sbNoBranches => '브랜치 없음';

  @override
  String get sbRemotes => '원격';

  @override
  String get sbNoRemotes => '원격 없음';

  @override
  String get sbTags => '태그';

  @override
  String get sbNoTags => '태그 없음';

  @override
  String get sbStashes => '스태시';

  @override
  String get sbNoStashes => '스태시 없음';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'reflog 항목 없음';

  @override
  String get sbCopySha => 'SHA 복사';

  @override
  String get sbReflogFailed => 'reflog를 읽을 수 없습니다';

  @override
  String sbReflogTruncated(int count) {
    return '처음 $count개 항목 표시 중';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return '$sha을(를) 체크아웃하시겠습니까?';
  }

  @override
  String get sbReflogDetachBody =>
      '이 커밋에서 HEAD가 분리된 상태가 됩니다. 브랜치는 이동하지 않으므로 언제든 원래 브랜치로 돌아갈 수 있습니다.';

  @override
  String get sbReflogDetach => '체크아웃';

  @override
  String get sbReflogFilter => '항목 필터';

  @override
  String get sbReflogNoMatches => '일치하는 항목 없음';

  @override
  String get sbBranchFilter => '브랜치 필터';

  @override
  String get sbBranchNoMatches => '일치하는 브랜치 없음';

  @override
  String get sbClearFilter => '필터 지우기';

  @override
  String get grfHide => '그래프에서 숨기기';

  @override
  String get grfShow => '그래프에 표시';

  @override
  String get grfSolo => '그래프에서 단독 표시';

  @override
  String get grfUnsolo => '단독 표시 중지';

  @override
  String get grfHiddenMark => '그래프에서 숨겨짐';

  @override
  String get grfSoloMark => '그래프에서 단독 표시됨';

  @override
  String grfBarSolo(String names) {
    return '그래프에 $names만 표시됩니다';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 브랜치가 그래프에서 숨겨짐',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => '모두 표시';

  @override
  String get sbSubmodules => '하위 모듈';

  @override
  String get sbNoSubmodules => '하위 모듈 없음';

  @override
  String get sbAddRemoteRow => '원격 추가…';

  @override
  String get sbAddRemoteTitle => '원격 추가';

  @override
  String get sbAdd => '추가';

  @override
  String get sbAddSubmoduleRow => '하위 모듈 추가…';

  @override
  String get sbPop => 'Pop';

  @override
  String get sbInit => '초기화';

  @override
  String get sbUpdate => '업데이트';

  @override
  String get sbUpdateToRemote => '원격으로 업데이트';

  @override
  String get sbSync => '동기화';

  @override
  String get sbDeinit => '초기화 해제';

  @override
  String get sbReset => '리셋';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return '$branch을(를) $upstream(으)로 리셋하시겠습니까?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$branch에서 푸시되지 않은 커밋 $count개가 제거됩니다. 실행 취소할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch이(가) $upstream(으)로 이동합니다. 실행 취소할 수 있습니다.';
  }

  @override
  String get sbCheckout => '체크아웃';

  @override
  String get sbMergeIntoCurrent => '현재 브랜치에 병합';

  @override
  String get sbRebaseOntoCurrent => '현재 브랜치로 리베이스';

  @override
  String get sbCompareWithCurrent => '현재 브랜치와 비교';

  @override
  String get sbSetUpstreamItem => '업스트림 설정…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return '$branch의 업스트림 설정';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return '예: origin/$branch';
  }

  @override
  String get sbResetToRemote => '원격으로 리셋…';

  @override
  String get sbRenameItem => '이름 바꾸기…';

  @override
  String get sbRenameBranchTitle => '브랜치 이름 바꾸기';

  @override
  String get sbDeleteBranch => '브랜치 삭제';

  @override
  String sbDeleteBranchTitle(String branch) {
    return '$branch을(를) 삭제하시겠습니까?';
  }

  @override
  String get sbDeleteBranchBody => '브랜치 ref가 제거됩니다. 실행 취소할 수 있습니다.';

  @override
  String get sbDeleteBranchAndRemote => '브랜치 및 원격 브랜치 삭제…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return '$branch 및 $upstream을(를) 삭제하시겠습니까?';
  }

  @override
  String get sbDeleteBothBody => '브랜치가 로컬과 원격에서 모두 제거됩니다. 로컬 쪽만 실행 취소할 수 있습니다.';

  @override
  String get sbDeleteBoth => '모두 삭제';

  @override
  String sbCheckedOutIn(String name) {
    return '$name에 체크아웃됨';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return '«$source»을(를) «$target»에 병합';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return '«$source»을(를) «$target»(으)로 리베이스';
  }

  @override
  String bdFastForward(String source, String target) {
    return '«$target»을(를) «$source»(으)로 fast-forward';
  }

  @override
  String bdMoveHere(String source, String target) {
    return '«$source»을(를) «$target»(으)로 이동';
  }

  @override
  String bdResetSoft(String source, String target) {
    return '«$source»을(를) «$target»(으)로 리셋 (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return '«$source»을(를) «$target»(으)로 리셋 (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return '«$source»을(를) «$target»(으)로 리셋 (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return '«$target»을(를) «$source»에 cherry-pick';
  }

  @override
  String bdMergeBody(String source, String target) {
    return '«$target»(으)로 전환한 후 «$source»을(를) 병합합니다.';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return '«$source»(으)로 전환한 후 해당 커밋을 «$target» 위에 다시 적용합니다.';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return '«$target»을(를) «$source»까지 앞으로 이동합니다. 새 커밋은 만들어지지 않습니다.';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return '전환하지 않고 «$source»이(가) «$target»을(를) 가리키게 합니다. «$source»에만 있던 커밋은 도달할 수 없게 될 수 있으며, 실행 취소하면 원래대로 돌아갑니다.';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return '«$source»을(를) «$target»(으)로 이동합니다. 남겨진 커밋의 변경 사항은 스테이징된 상태로 유지됩니다.';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return '«$source»을(를) «$target»(으)로 이동합니다. 남겨진 커밋의 변경 사항은 스테이징되지 않은 상태로 작업 트리에 유지됩니다.';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return '«$source»을(를) «$target»(으)로 이동하고 남겨진 커밋을 버립니다. 커밋되지 않은 작업은 먼저 스태시됩니다.';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return '«$source»(으)로 전환한 후 그 위에 커밋 «$target»을(를) 적용합니다.';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return '클릭하면 끝 커밋 표시 · 더블클릭하면 $branch(으)로 전환';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return '클릭하면 끝 커밋 표시 · 더블클릭하면 $name 체크아웃';
  }

  @override
  String get sbHasLocalBranch => '로컬 브랜치 있음';

  @override
  String sbSwitchTo(String branch) {
    return '$branch(으)로 전환';
  }

  @override
  String sbCheckOutNamed(String name) {
    return '$name 체크아웃';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return '$name을(를) 현재 브랜치에 병합';
  }

  @override
  String sbResetToThis(String branch) {
    return '$branch을(를) 여기로 리셋';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return '$name을(를) 삭제하시겠습니까?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return '$remote에서 브랜치가 삭제됩니다. 같은 이름의 로컬 브랜치는 유지됩니다. 이 작업은 실행 취소할 수 없습니다.';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return '$name 삭제…';
  }

  @override
  String sbFetchRemote(String remote) {
    return '$remote 페치';
  }

  @override
  String get sbPrune => '정리';

  @override
  String get sbCopyUrl => 'URL 복사';

  @override
  String get sbEditRemoteTitle => '원격 편집';

  @override
  String get sbEditRemoteItem => '원격 편집…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return '원격 $remote을(를) 제거하시겠습니까?';
  }

  @override
  String get sbRemoveRemoteBody =>
      '원격 추적 브랜치도 함께 제거됩니다. 실행 취소하면 원격이 복원되며, 페치하면 브랜치를 다시 가져옵니다.';

  @override
  String get sbRemove => '제거';

  @override
  String get sbRemoveRemoteItem => '원격 제거…';

  @override
  String get sbPushTag => '태그 푸시';

  @override
  String get sbDeleteRemoteTag => '원격에서 태그 삭제…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return '$remote에서 태그 $tag을(를) 삭제하시겠습니까?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      '원격에서 태그가 제거됩니다. 로컬 태그는 유지되며, 이 작업은 실행 취소할 수 없습니다.';

  @override
  String get sbCopyName => '이름 복사';

  @override
  String sbCopyNamed(String name) {
    return '«$name» 복사';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return '태그 $tag을(를) 삭제하시겠습니까?';
  }

  @override
  String get sbDeleteTagBody => '로컬에서 태그가 제거됩니다. 실행 취소할 수 있습니다.';

  @override
  String get sbDeleteTag => '태그 삭제';

  @override
  String get sbRenameTagTitle => '태그 이름 바꾸기';

  @override
  String get sbCheckoutDetached => '체크아웃 (분리된 HEAD)';

  @override
  String get sbCreateBranchFromTag => '태그에서 브랜치 만들기…';

  @override
  String sbDropStashTitle(String ref) {
    return '$ref을(를) 삭제하시겠습니까?';
  }

  @override
  String get sbDropStashBody => '스태시가 삭제됩니다. 실행 취소 알림에서 복원할 수 있습니다.';

  @override
  String get sbDrop => '삭제';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return '$name을(를) 제거하시겠습니까?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return '$path의 하위 모듈이 초기화 해제되고 .gitmodules에서 제거됩니다. 이 작업은 실행 취소할 수 없습니다.';
  }

  @override
  String get discard => '버리기';

  @override
  String get create => '만들기';

  @override
  String get edit => '편집';

  @override
  String get rename => '이름 바꾸기';

  @override
  String get commonUnsavedChanges => '저장되지 않은 변경 사항';

  @override
  String get commonFileChangedOnDisk => '디스크의 파일이 변경됨';

  @override
  String get commonOverwrite => '덮어쓰기';

  @override
  String get diffDiscardEditsTitle => '편집 내용을 버리시겠습니까?';

  @override
  String diffDiscardEditsBody(String path) {
    return '여기에 입력한 내용이 $path에 기록되지 않았습니다.';
  }

  @override
  String get diffSelectAll => '모두 선택';

  @override
  String diffDiscardFileTitle(String path) {
    return '$path을(를) 버리시겠습니까?';
  }

  @override
  String get diffDiscardFileBody => '추적되지 않는 파일이 삭제됩니다. 실행 취소할 수 있습니다.';

  @override
  String get filesEditor => '편집기';

  @override
  String filesClosePath(String path) {
    return '$path 닫기';
  }

  @override
  String get filesName => '이름';

  @override
  String get filesRenameTitle => '이름 바꾸기';

  @override
  String get filesNewName => '새 이름';

  @override
  String filesDeleteTitle(String name) {
    return '$name을(를) 삭제하시겠습니까?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return '$name의 변경 사항을 버리시겠습니까?';
  }

  @override
  String get filesRefresh => '새로 고침';

  @override
  String get filesCollapse => '접기';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '추적되지 않는 파일 $count개도 삭제',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => '헝크를 버리시겠습니까?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄을 버리시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody => '선택한 변경 사항이 작업 트리에서 제거됩니다. 실행 취소할 수 있습니다.';

  @override
  String get bbOpenRepoFirst => '먼저 리포지토리를 여세요';

  @override
  String get bbOperationRunning => '이미 작업이 실행 중입니다';

  @override
  String get bbNoRemote => '구성된 원격 없음';

  @override
  String bbUndoLabelled(String label) {
    return '$label 실행 취소 (⌘Z)';
  }

  @override
  String get bbUndo => '실행 취소 (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return '$label 다시 실행 (⌘⇧Z)';
  }

  @override
  String get bbRedo => '다시 실행 (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'origin 페치';

  @override
  String get bbFetchAllRemotes => '모든 원격 페치';

  @override
  String get bbPullAllRemotes => '풀 (모든 원격)';

  @override
  String get bbPullFfOnly => '풀 (fast-forward만)';

  @override
  String get bbPullMerge => '풀 (병합)';

  @override
  String get bbForcePushTitle => '강제 푸시하시겠습니까?';

  @override
  String get bbForcePushBody =>
      '원격 브랜치를 로컬 기록으로 덮어씁니다(--force-with-lease를 사용하므로 원격이 예기치 않게 이동한 경우에는 거부됩니다).';

  @override
  String get bbForcePush => '강제 푸시';

  @override
  String get bbBranch => '브랜치';

  @override
  String get bbMerge => '병합';

  @override
  String get bbStash => '스태시';

  @override
  String get sbarNoProfile => '프로필 없음';

  @override
  String get sbarNoRepository => '리포지토리 없음';

  @override
  String get sbarDark => '어둡게';

  @override
  String get sbarLight => '밝게';

  @override
  String sbarCancelBusy(String label) {
    return '$label 취소';
  }

  @override
  String get tbComingLater => '이후 단계에서 제공 예정';

  @override
  String get tbTerminal => '터미널';

  @override
  String get tbGlobalSearch => '전체 검색';

  @override
  String get tbCommandPalette => '명령 팔레트';

  @override
  String get railExpand => '펼치기';

  @override
  String gaCheckoutBranch(String name) {
    return '체크아웃: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return '이동: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => '방금 전';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days일 전';
  }

  @override
  String get rmcNotFetched => '이 리포지토리는 아직 페치되지 않았습니다.';

  @override
  String rmcLastFetched(String age) {
    return '마지막 페치: $age.';
  }

  @override
  String rmcMergeFrom(String remote) {
    return '$remote에서 병합하시겠습니까?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source은(는) 원격 추적 브랜치입니다. $remote에서 마지막으로 페치한 시점의 상태만 반영합니다.';
  }

  @override
  String get rmcMergeAsIs => '그대로 병합';

  @override
  String get rmcFetchAndMerge => '페치 후 병합';

  @override
  String get ropCreateBranchTitle => '브랜치 만들기';

  @override
  String get ropCurrentBranch => '현재 브랜치';

  @override
  String ropMergeIntoTitle(String branch) {
    return '$branch에 병합';
  }

  @override
  String get ropCreateTagTitle => '태그 만들기';

  @override
  String get ropTagName => '태그 이름';

  @override
  String get ropType => '유형';

  @override
  String get ropTagMessage => '태그 메시지';

  @override
  String get ropTagLightweight => '경량';

  @override
  String get ropTagAnnotated => '주석';

  @override
  String get ropTagSign => '태그 서명';

  @override
  String get ropTagSigningKey => '서명 키';

  @override
  String get ropTagDefaultKey => '기본 키';

  @override
  String get ropPushTitle => '푸시';

  @override
  String get ropPushRemote => '원격';

  @override
  String get ropPushTags => '모든 태그도 푸시';

  @override
  String get ropPushNotes => '노트도 푸시';

  @override
  String get ropPushForce => '강제 (with lease)';

  @override
  String get ropPushNoRemotes => '이 리포지토리에는 원격이 없습니다. 푸시하기 전에 원격을 추가하세요.';

  @override
  String get ropStashChangesTitle => '변경 사항 스태시';

  @override
  String get ropBranchName => '브랜치 이름';

  @override
  String get ropStartFrom => '시작 위치';

  @override
  String get ropCheckoutAfterCreating => '만든 후 체크아웃';

  @override
  String get ropNoOtherBranches => '병합할 다른 브랜치가 없습니다.';

  @override
  String get ropBranchToMerge => '병합할 브랜치';

  @override
  String get ropMerge => '병합';

  @override
  String get ropSquash => '스쿼시 (스테이징만, 커밋 안 함)';

  @override
  String get ropNoCommit => '병합을 스테이징만 하고 커밋하지 않음';

  @override
  String get ropFavorLabel => '양쪽에서 같은 줄을 변경한 경우';

  @override
  String get ropFavorAsk => '묻기';

  @override
  String get ropFavorOurs => '현재 쪽(Ours)';

  @override
  String get ropFavorTheirs => '상대 쪽(Theirs)';

  @override
  String get ropMessageOptional => '메시지 (선택 사항)';

  @override
  String get ropOnlyStaged => '스테이징된 변경 사항만';

  @override
  String get ropStash => '스태시';

  @override
  String ropMainlineRevertTitle(String sha) {
    return '병합 $sha 되돌리기';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return '병합 $sha cherry-pick';
  }

  @override
  String get ropMainlineRevertBody =>
      '병합은 두 갈래의 기록을 합친 것이므로 git이 어느 쪽을 유지할지 알아야 합니다. 다른 부모에서 들어온 변경 사항이 취소됩니다.';

  @override
  String get ropMainlineCherryPickBody =>
      '병합에는 다시 적용할 단일 변경 집합이 없으므로 git이 비교할 부모를 알아야 합니다. 다른 부모에서 들어온 변경 사항이 적용됩니다.';

  @override
  String ropMainlineParent(int n) {
    return '부모 $n';
  }

  @override
  String get ropMainlineParentFirst => '병합 대상 브랜치';

  @override
  String get ropMainlineParentOther => '병합된 브랜치';

  @override
  String get shellPrevOpUnfinished => '이전 작업이 완료되지 않았을 수 있습니다';

  @override
  String get wtpChanges => '변경 사항';

  @override
  String get wtpDiscardAll => '모든 변경 사항 버리기';

  @override
  String get repoRefresh => '새로 고침';

  @override
  String get repoRefreshTooltip => '새로 고침 (⌘R)';

  @override
  String get wtpUnstaged => '스테이징 안 됨';

  @override
  String get wtpStageAll => '모두 스테이징';

  @override
  String get wtpStaged => '스테이징됨';

  @override
  String get wtpUnstageAll => '모두 스테이징 취소';

  @override
  String wtpAbortTitle(String name) {
    return '$name을(를) 중단하시겠습니까?';
  }

  @override
  String wtpAbortBody(String name) {
    return '스테이징된 해결 내용이 버려지고 리포지토리가 $name 시작 전 상태로 돌아갑니다.';
  }

  @override
  String get wtpAbort => '중단';

  @override
  String wtpOpPausedBody(String name) {
    return '$name 작업이 일시 중지되었습니다. 스테이징된 파일을 검토한 후 계속하세요.';
  }

  @override
  String get wtpMergeOpenBody => '병합이 진행 중입니다. 스테이징된 파일을 검토한 후 커밋하세요.';

  @override
  String get wtpBreakPausedBody =>
      '리베이스가 break에서 일시 중지되었습니다. 필요하면 둘러보고 커밋하거나 amend한 후 계속하세요.';

  @override
  String get wtpRewordRejectedBody =>
      '리베이스가 일시 중지되었습니다. 커밋의 새 메시지가 거부되었으며, 대개 커밋 훅 때문입니다. 메시지를 직접 amend하거나, 계속하여 이전 메시지를 유지하세요.';

  @override
  String get wtpSplitPausedBody =>
      '리베이스가 편집할 커밋에서 일시 중지되었습니다. 분할하는 경우 해당 변경 사항이 스테이징되지 않은 상태로 작업 트리에 돌아와 있습니다. 원하는 만큼 나누어 스테이징하고 커밋한 후 계속하세요.';

  @override
  String wtpExecFailedBody(String command) {
    return 'exec 단계 `$command`이(가) 실패했습니다. 문제를 해결하고 수정 사항을 커밋한 후 계속하세요 — 명령은 다시 실행되지 않습니다.';
  }

  @override
  String get wtpShowOutput => '출력 표시';

  @override
  String get wtpHideOutput => '출력 숨기기';

  @override
  String wtpContinueOp(String name) {
    return '$name 계속';
  }

  @override
  String get wtpTreeClean => '작업 트리가 깨끗합니다';

  @override
  String get wtpNothingToCommit => '커밋할 항목 없음';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => '파일 기록';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => '이 버전 복원';

  @override
  String get rfvRestoreParentVersion => '이 커밋 이전 버전 복원';

  @override
  String get wtpDiscardChanges => '변경 사항 버리기';

  @override
  String get wtpFinishOpFirst => '먼저 작업을 완료하세요';

  @override
  String get wtpFinishOpBody => '위에서 계속하거나 중단하세요. 여기서 커밋하면 나머지 시퀀스가 진행되지 못합니다.';

  @override
  String get wtpMessageEmpty => '커밋 메시지가 비어 있습니다';

  @override
  String get wtpNothingStaged => '커밋할 스테이징된 항목이 없습니다';

  @override
  String get wtpCommitted => '커밋됨';

  @override
  String get wtpCommitFailed => '커밋 실패';

  @override
  String get wtpSummary => '요약';

  @override
  String get wtpDescription => '설명';

  @override
  String get wtpCoauthorsHint => '공동 작성자: 이름 <email>, 이름2 <email2>';

  @override
  String get wtpAmend => 'Amend';

  @override
  String get wtpSign => '서명';

  @override
  String get wtpTrailers => '트레일러';

  @override
  String get wtpSignoff => 'Sign off';

  @override
  String get wtpSignoffTip => '커밋하는 사용자의 Signed-off-by 트레일러 추가';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => '작성기 옵션';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return '제목 길이 제한: $limit';
  }

  @override
  String get wtpEditTemplate => '메시지 템플릿…';

  @override
  String wtpWrapDescription(int width) {
    return '설명을 $width열에서 줄 바꿈';
  }

  @override
  String get wtpRecentMessages => '최근 메시지';

  @override
  String get wtpNoRecent => '최근 메시지 없음';

  @override
  String get wtpScopeHint => '범위';

  @override
  String get wtpTypeNone => '유형 없음';

  @override
  String get wtpBreaking => '호환성 깨짐';

  @override
  String get wtpBreakingTip => '제목에 !를 붙여 호환성을 깨는 변경으로 표시합니다';

  @override
  String get wtpTemplateUntouched => '먼저 템플릿을 편집하세요';

  @override
  String get wtpTemplateUntouchedBody => '메시지가 아직 템플릿과 똑같습니다.';

  @override
  String get wtpTemplateTitle => '메시지 템플릿';

  @override
  String wtpTemplateBody(String char) {
    return '이 리포지토리의 모든 새 커밋 메시지가 이 내용으로 시작됩니다. $char(으)로 시작하는 줄은 안내 문구이며 커밋에서 제외됩니다. 비워 두면 git의 commit.template 또는 리포지토리 루트의 .gitmessage를 사용합니다.';
  }

  @override
  String get wtpTemplateClear => '지우기';

  @override
  String get wtpCommit => '커밋';

  @override
  String get wtpDiscardAllTitle => '모든 변경 사항을 버리시겠습니까?';

  @override
  String get wtpDiscardAllBody =>
      '추적되는 모든 파일을 커밋된 상태로 되돌리며, 스테이징된 변경 사항과 스테이징되지 않은 변경 사항이 모두 버려집니다. 실행 취소할 수 있습니다.';

  @override
  String wtpDiscardFileTitle(String path) {
    return '$path의 변경 사항을 버리시겠습니까?';
  }

  @override
  String get wtpDiscardFileBody =>
      '파일을 커밋된 상태로 되돌리며, 스테이징된 변경 사항과 스테이징되지 않은 변경 사항이 모두 버려집니다. 실행 취소할 수 있습니다.';

  @override
  String get wtsWorktrees => '워크트리';

  @override
  String get wtsNoWorktrees => '워크트리 없음';

  @override
  String get wtsPruneMenu => '오래된 워크트리 정리…';

  @override
  String wtsLockTitle(String name) {
    return '$name 잠금';
  }

  @override
  String get wtsReasonOptional => '사유 (선택 사항)';

  @override
  String get wtsLock => '잠금';

  @override
  String get wtsLocked => '잠김';

  @override
  String get wtsPrunable => '정리 가능';

  @override
  String get wtsOpenInTab => '탭에서 열기';

  @override
  String get wtsRevealInFinder => 'Finder에서 보기';

  @override
  String get wtsMoveMenu => '이동…';

  @override
  String get wtsUnlock => '잠금 해제';

  @override
  String get wtsLockMenu => '잠금…';

  @override
  String get wtsRemoveMenu => '제거…';

  @override
  String get cdCommit => '커밋';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => '작성자';

  @override
  String get cdDate => '날짜';

  @override
  String get cdTagger => '태그 작성자';

  @override
  String get cdTagUnreadable => '이 태그를 읽을 수 없습니다';

  @override
  String get cdParent => '부모';

  @override
  String get cdCoauthored => '공동 작성';

  @override
  String get cdChangedFiles => '변경된 파일';

  @override
  String get cdCouldNotRead => '변경 사항을 읽을 수 없습니다';

  @override
  String get cdNoChanges => '변경 사항 없음';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => '비교';

  @override
  String get cmpSwap => '양쪽 바꾸기';

  @override
  String get cmpNoDifferences => '차이 없음';

  @override
  String get cmpCouldNotRead => '비교 결과를 읽을 수 없습니다';

  @override
  String get asdTitle => '하위 모듈 추가';

  @override
  String get asdRepoUrl => '리포지토리 URL';

  @override
  String get asdPath => '경로';

  @override
  String get asdPathHint => '이 리포지토리 안의 폴더';

  @override
  String get asdBranchOptional => '브랜치 (선택 사항)';

  @override
  String get asdBranchHint => '추적할 브랜치';

  @override
  String get rdName => '이름';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return '$branch을(를) $target(으)로 리셋하시겠습니까?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return '로컬 $branch을(를) $target(으)로 이동하며, 원격에 없는 커밋은 모두 버려집니다. 커밋되지 않은 변경 사항은 스태시됩니다(실행 취소 가능).';
  }

  @override
  String get bsResetAndSwitch => '리셋 후 전환';

  @override
  String get wvChanges => '변경 사항';

  @override
  String get wvChangesSub => '작업 트리 · 스테이징 · 커밋';

  @override
  String get rdlgCloneTitle => '리포지토리 복제';

  @override
  String get rdlgCreateTitle => '리포지토리 만들기';

  @override
  String get rdlgFolderName => '폴더 이름';

  @override
  String get rdlgFolderHint => 'URL에서 자동 생성';

  @override
  String get rdlgDestFolder => '대상 폴더';

  @override
  String get rdlgCloning => '복제 중…';

  @override
  String get rdlgClone => '복제';

  @override
  String get rdlgRepoName => '리포지토리 이름';

  @override
  String get rdlgParentFolder => '상위 폴더';

  @override
  String get rdlgDefaultBranch => '기본 브랜치';

  @override
  String get rdlgInitReadme => 'README.md로 초기화';

  @override
  String get rdlgAddGitignore => '빈 .gitignore 추가';

  @override
  String get rdlgCreating => '만드는 중…';

  @override
  String get rdlgChooseFolder => '폴더 선택…';

  @override
  String get rdlgBrowse => '찾아보기';

  @override
  String get welTitle => 'Mergelio에 오신 것을 환영합니다';

  @override
  String get welSubtitle => '무료 시각적 Git 클라이언트입니다. 시작하기:';

  @override
  String get welCloneSub => 'URL(HTTPS/SSH)에서 폴더로';

  @override
  String get welCreateSub => 'README/.gitignore가 포함된 새 로컬 리포지토리';

  @override
  String get welOpenTitle => '리포지토리 열기';

  @override
  String get welOpenSub => '.git이 있는 기존 폴더 선택';

  @override
  String get welUnpin => '고정 해제';

  @override
  String get welPin => '고정';

  @override
  String get welRemoveRecent => '최근 항목에서 제거';

  @override
  String get welNotARepo => 'git 리포지토리가 아닙니다';

  @override
  String get welGitUnavailable => 'Git을 실행할 수 없습니다';

  @override
  String get gvSearchCommits => '커밋 검색…';

  @override
  String get gvAuthorFilter => '작성자…';

  @override
  String get gvPrevMatch => '이전 (⇧N)';

  @override
  String get gvNextMatch => '다음 (N)';

  @override
  String get gvCloseSearch => '닫기 (Esc)';

  @override
  String get gvColumns => '열';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋되지 않은 변경 사항 · 파일 $count개',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => '이 커밋으로 리베이스할 수 없습니다';

  @override
  String gvCannotRebaseBody(String sha) {
    return '$sha 위의 커밋에 병합이 포함되어 있어 리베이스하면 평탄화됩니다.';
  }

  @override
  String get gvNothingToRebaseTitle => '리베이스할 항목 없음';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha은(는) 이미 이 브랜치에 포함되어 있으며 계획에 변경 사항이 없습니다.';
  }

  @override
  String gvResetTitle(String sha) {
    return '$sha(으)로 리셋하시겠습니까?';
  }

  @override
  String get gvResetBody =>
      '현재 브랜치를 이 커밋으로 이동하고 커밋되지 않은 모든 변경 사항을 버립니다. 디스크에서 실행 취소할 수 없습니다.';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return '$sha(으)로 리셋하시겠습니까?';
  }

  @override
  String get gvResetMixedBody =>
      '현재 브랜치를 이 커밋으로 이동하고 변경 사항은 스테이징되지 않은 편집으로 작업 트리에 유지합니다. 실행 취소할 수 있습니다.';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => '브랜치';

  @override
  String get cpTypeCommand => '명령 입력…';

  @override
  String get termClose => '터미널 닫기 (⌘`)';

  @override
  String get fiHistory => '기록';

  @override
  String get fiCouldNotLoad => '기록을 불러올 수 없습니다';

  @override
  String get fiCouldNotBlame => '이 파일의 blame을 가져올 수 없습니다';

  @override
  String get forgePullRequests => '풀 리퀘스트';

  @override
  String get forgeNoPullRequests => '열린 풀 리퀘스트 없음';

  @override
  String get forgeMergeRequests => '머지 리퀘스트';

  @override
  String get forgeNoMergeRequests => '열린 머지 리퀘스트 없음';

  @override
  String get forgeIssues => '이슈';

  @override
  String get forgeNoIssues => '열린 이슈 없음';

  @override
  String get forgeRefresh => '새로 고침';

  @override
  String get forgeCouldNotOpenPr => '브라우저에서 풀 리퀘스트를 열 수 없습니다';

  @override
  String get forgeCouldNotOpenMr => '브라우저에서 머지 리퀘스트를 열 수 없습니다';

  @override
  String get forgeCouldNotOpenIssue => '브라우저에서 이슈를 열 수 없습니다';

  @override
  String get forgeOpenInBrowser => '브라우저에서 열기';

  @override
  String forgeCheckoutLocally(String branch) {
    return '$branch(으)로 로컬에 체크아웃';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return '$branch 업데이트';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return '$branch을(를) 교체하시겠습니까?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch에 요청에 더 이상 없는 커밋이 $count개 있습니다 — 요청이 강제 푸시 또는 리베이스되었거나, 해당 커밋이 여기서 만들어졌습니다. 교체하면 $branch이(가) 요청의 head로 이동합니다. 실행 취소하면 원래대로 돌아갑니다.',
      one:
          '$branch에 요청에 더 이상 없는 커밋이 1개 있습니다 — 요청이 강제 푸시 또는 리베이스되었거나, 해당 커밋이 여기서 만들어졌습니다. 교체하면 $branch이(가) 요청의 head로 이동합니다. 실행 취소하면 원래대로 돌아갑니다.',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => '교체';

  @override
  String get forgeCreatePr => '풀 리퀘스트 만들기…';

  @override
  String get forgeCreateMr => '머지 리퀘스트 만들기…';

  @override
  String get forgeCouldNotOpenNewPr => '브라우저에서 새 풀 리퀘스트 페이지를 열 수 없습니다';

  @override
  String get forgeCouldNotOpenNewMr => '브라우저에서 새 머지 리퀘스트 페이지를 열 수 없습니다';

  @override
  String forgePushBeforePr(String branch) {
    return '먼저 $branch을(를) origin에 푸시한 후 풀 리퀘스트를 만드세요.';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return '먼저 $branch을(를) origin에 푸시한 후 머지 리퀘스트를 만드세요.';
  }

  @override
  String get forgeConnectHint =>
      '토큰이 없으면 자동 새로 고침이 되지 않으며 시간당 60회 요청으로 제한됩니다. 환경설정 → 자격 증명에서 연결하세요.';

  @override
  String get forgeConnectHintGitlab =>
      '토큰이 없으면 자동 새로 고침이 되지 않으며 공유 요청 한도가 더 낮습니다. 환경설정 → 자격 증명에서 연결하세요.';

  @override
  String get forgeConnectHintSelfHosted =>
      '토큰이 없으면 자동 새로 고침이 되지 않으며 이 서버가 익명 호출자에게 허용하는 범위로 제한됩니다. 환경설정 → 자격 증명에서 연결하세요.';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge에서 저장된 토큰을 거부했습니다. 환경설정에서 다시 연결하세요.';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return '$forge 요청 한도에 도달했습니다. $time에 초기화됩니다.';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return '$forge 요청 한도에 도달했습니다. 잠시 후 다시 시도하세요.';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return '현재 $forge 토큰으로는 이 리포지토리를 볼 수 없습니다.';
  }

  @override
  String forgeErrOffline(String forge) {
    return '$forge에 연결할 수 없습니다.';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge에서 오류를 반환했습니다($status).';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge에서 이 버전이 읽을 수 없는 응답을 보냈습니다.';
  }

  @override
  String forgeAccountTitle(String forge) {
    return '$forge 계정';
  }

  @override
  String get forgeAccountConnected => '연결됨';

  @override
  String get forgeAccountNotConnected => '연결 안 됨';

  @override
  String get forgeTokenLabel => '개인 액세스 토큰';

  @override
  String get forgeConnect => '연결';

  @override
  String get forgeDisconnect => '연결 해제';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge에서 해당 토큰을 거부했습니다.';
  }

  @override
  String forgeTokenSaved(String forge) {
    return '$forge에 연결되었습니다.';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge에서 토큰을 수락했지만 이 시스템에 저장되지 않았습니다. git 자격 증명 도우미를 설정한 후 다시 시도하세요.';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return '$forge 토큰이 제거되었습니다.';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return '$forge 토큰을 제거할 수 없습니다. git 자격 증명 도우미에 아직 저장되어 있을 수 있습니다.';
  }

  @override
  String get forgeRateBenefit =>
      '토큰이 없으면 GitHub는 시간당 60회 요청을 허용하고, 토큰이 있으면 5,000회를 허용합니다. 리포지토리 하나를 열면 약 23회가 사용됩니다. 목록마다 1회, 풀 리퀘스트마다 검사에 2회, 리포지토리 자체에 1회입니다.';

  @override
  String get forgeRateBenefitGitlab =>
      '토큰이 없으면 GitLab 요청은 다른 모든 익명 호출자와 낮은 요청 한도를 공유합니다. 연결하면 본인 계정의 한도로 늘어납니다.';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return '이번 시간에 $limit회 중 $remaining회 요청 남음.';
  }

  @override
  String get forgeRefreshInterval => '풀 리퀘스트 및 머지 리퀘스트 새로 고침 간격';

  @override
  String get forgeAccountsHeading => '포지 계정';

  @override
  String get forgeAddAccount => '계정 추가…';

  @override
  String get forgeNoAccounts =>
      '아직 계정이 없습니다. 토큰을 사용하면 포지의 요청 한도가 늘어나고 자동 새로 고침이 켜집니다. 자체 호스팅 GitHub Enterprise 또는 GitLab 서버는 여기에 추가해야 해당 리포지토리가 인식됩니다.';

  @override
  String get forgeAddAccountTitle => '포지 계정 추가';

  @override
  String forgeTokenForTitle(String server) {
    return '$server용 토큰';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => '자체 관리형 GitLab';

  @override
  String get forgeServerUrlLabel => '서버 URL';

  @override
  String get forgeUrlInvalid => '서버 주소를 입력하세요(예: https://git.example.com).';

  @override
  String get forgeUrlNotHttps =>
      'https만 지원됩니다. http를 사용하면 토큰이 암호화되지 않은 채 전송됩니다.';

  @override
  String get forgeUrlHasPath =>
      '하위 경로에 있는 서버는 아직 지원되지 않습니다. 호스트와 포트(있는 경우)만 입력하세요.';

  @override
  String get forgeUrlIsCloud => '공개 서비스 주소입니다. 위에서 해당 서비스를 선택하세요.';

  @override
  String get forgeConnectAccount => '연결…';

  @override
  String get forgeReplaceToken => '토큰 교체…';

  @override
  String get forgeRemoveServer => '제거';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return '$server에 저장된 토큰을 제거할 수 없어 아무것도 변경하지 않았습니다. 다시 시도하거나 먼저 $server을(를) 제거하세요.';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return '그래도 $server을(를) 제거하시겠습니까?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio가 git 자격 증명 도우미에서 $server의 토큰을 제거하지 못했습니다. 지금 서버를 제거하면 토큰이 그대로 남을 수 있으며, 도우미 자체 도구로 직접 삭제해야 합니다.';
  }

  @override
  String get forgeRemoveAnyway => '그래도 제거';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server을(를) 제거했습니다. 토큰이 자격 증명 도우미에 아직 남아 있을 수 있습니다.';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server을(를) 제거했습니다.';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · $line행';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · $range행';
  }

  @override
  String get lhLineHistory => '줄 기록';

  @override
  String get lhCouldNotLoad => '줄 기록을 불러올 수 없습니다';

  @override
  String get lhNoChanges => '이 줄을 변경한 커밋이 없습니다';

  @override
  String get ftvFlatList => '평면 목록으로 표시';

  @override
  String get ftvGroupByFolder => '폴더별로 그룹화';

  @override
  String get confirmAction => '확인';

  @override
  String get pfScCommandPalette => '명령 팔레트';

  @override
  String get pfScSearchCommits => '커밋 검색';

  @override
  String get pfScNextPrevMatch => '다음 / 이전 검색 결과';

  @override
  String get pfScPrevNextConflict => '이전 / 다음 충돌 (병합 도구)';

  @override
  String get pfScCommit => '커밋 (작성기에서)';

  @override
  String get pfScCreateBranch => '브랜치 만들기';

  @override
  String get pfScRefresh => '리포지토리 새로 고침';

  @override
  String get pfScCollapsePanel => '왼쪽 패널 접기';

  @override
  String get pfScToggleTerminal => '터미널 전환';

  @override
  String get pfScZoom => '확대 / 축소';

  @override
  String get pfScResetZoom => '확대/축소 초기화';

  @override
  String get pfScUndo => '마지막 작업 실행 취소';

  @override
  String get pfScRedo => '다시 실행';

  @override
  String get pfScPreferences => '환경설정';

  @override
  String get pfScCloseDialog => '대화 상자 닫기 / 취소';

  @override
  String get pfGenerateSshKey => 'SSH 키 생성';

  @override
  String pfAddPassphraseHint(String name) {
    return '암호를 추가하려면 ssh-keygen -p -f ~/.ssh/$name을(를) 실행하세요.';
  }

  @override
  String get pfGenerateFailed => '생성 실패';

  @override
  String get pfAuthentication => '인증';

  @override
  String get pfAuthBody =>
      'HTTPS 원격은 시스템의 git 자격 증명 도우미를 사용하고, SSH 원격은 SSH 에이전트와 키를 사용합니다. Mergelio는 암호나 개인 키를 저장하거나 읽지 않으며, 여기에는 공개 키만 표시됩니다.';

  @override
  String get pfSshKeys => 'SSH 키';

  @override
  String get pfGenerateKeyMenu => '키 생성…';

  @override
  String get pfNoSshKeys => '~/.ssh에 SSH 키가 없습니다';

  @override
  String get pfCopyPublicKey => '공개 키 복사';

  @override
  String get pfPublicKeyCopied => '공개 키가 복사되었습니다';

  @override
  String get pfThemeJsonCopied => '테마 JSON이 복사되었습니다';

  @override
  String get pfImportTheme => '테마 가져오기';

  @override
  String get pfPasteThemeJson => '테마 JSON 붙여넣기';

  @override
  String get pfInvalidThemeJson => '잘못된 테마 JSON';

  @override
  String pfThemeApplied(String name) {
    return '\"$name\" 적용됨';
  }

  @override
  String get pfSaveTheme => '테마 저장';

  @override
  String get pfThemeName => '테마 이름';

  @override
  String pfThemeSaved(String name) {
    return '\"$name\" 저장됨';
  }

  @override
  String get pfCustomColour => '사용자 지정 색상';

  @override
  String get pfHexHint => '16진수 (예: #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return '로그 폴더를 열 수 없습니다: $error';
  }

  @override
  String get lgDiagnosticLogs => '진단 로그';

  @override
  String get lgNotActive => '파일 로깅이 활성화되어 있지 않습니다';

  @override
  String get lgReveal => '표시';

  @override
  String get pdEmpty => '아직 프로필이 없습니다. 프로필을 추가하여 커밋 ID를 설정하세요.';

  @override
  String get pdUse => '사용';

  @override
  String pdDeleteTitle(String label) {
    return '프로필 $label을(를) 삭제하시겠습니까?';
  }

  @override
  String get pdDeleteBody => '프로필이 제거됩니다. 프로필이 참조하는 키체인의 키는 그대로 유지됩니다.';

  @override
  String get pdAddProfile => '프로필 추가';

  @override
  String get pfmNew => '새 프로필';

  @override
  String get pfmEdit => '프로필 편집';

  @override
  String get pfmProfileName => '프로필 이름';

  @override
  String get pfmProfileNameHint => '회사, 개인, …';

  @override
  String get pfmDeveloperName => '개발자 이름';

  @override
  String get pfmDeveloperNameHint => '커밋에 표시될 이름';

  @override
  String get pfmEmail => '이메일';

  @override
  String get fpTitle => '첫 번째 프로필 만들기';

  @override
  String get fpBody =>
      '모든 그룹과 리포지토리는 프로필에 속합니다. 나중에 프로필을 전환하면 해당 프로필의 작업만 표시됩니다.';

  @override
  String get fpCreateProfile => '프로필 만들기';

  @override
  String get mtCurrent => '현재';

  @override
  String mtCurrentNamed(String into) {
    return '현재 — $into';
  }

  @override
  String get mtIncoming => '들어오는 변경';

  @override
  String mtIncomingNamed(String branch) {
    return '들어오는 변경 — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ 검토 필요';

  @override
  String get mtResolved => '✓ 해결됨';

  @override
  String get mtBothAccepted => '양쪽 모두 수락됨 ⚠ 검토 필요';

  @override
  String get mtAcceptBoth => '양쪽 모두 수락';

  @override
  String get mtResult => '결과';

  @override
  String get mtUseEdit => '편집 내용 사용';

  @override
  String get mtAccept => '수락';

  @override
  String get mtKeepMine => '내 버전 유지';

  @override
  String get mtKeepTheirs => '상대 버전 유지';

  @override
  String get mtDeleteFile => '파일 삭제';

  @override
  String get mtBinaryConflict => '바이너리 파일 — git이 내용을 병합할 수 없습니다. 한 버전을 유지하세요.';

  @override
  String get mtSubmoduleConflict => '하위 모듈 — 브랜치마다 다른 커밋을 가리킵니다. 하나를 유지하세요.';

  @override
  String get mtDeletedByUs => '이 브랜치에서 삭제되었고, 들어오는 브랜치에서 변경되었습니다.';

  @override
  String get mtDeletedByThem => '이 브랜치에서 변경되었고, 들어오는 브랜치에서 삭제되었습니다.';

  @override
  String get mtAddedByUs => '이 브랜치에서만 추가되었습니다.';

  @override
  String get mtAddedByThem => '들어오는 브랜치에서만 추가되었습니다.';

  @override
  String get mtBothDeleted => '양쪽 브랜치에서 모두 삭제되었습니다.';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '충돌 $count개',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return '충돌 $current/$total';
  }

  @override
  String get mtPrevConflict => '이전 충돌 (⌥↑)';

  @override
  String get mtNextConflict => '다음 충돌 (⌥↓)';

  @override
  String get rbPick => '이 커밋을 그대로 유지';

  @override
  String get rbReword => '이 커밋을 유지하고 메시지만 변경';

  @override
  String get rbSquash => '위 커밋에 합치고 두 메시지 모두 유지';

  @override
  String get rbFixup => '위 커밋에 합치고 이 메시지는 버림';

  @override
  String get rbDrop => '이 커밋을 완전히 제거';

  @override
  String get rbExec => '여기서 셸 명령 실행. 실패하면 리베이스가 일시 중지됨';

  @override
  String get rbBreak => '여기서 일시 중지하여 둘러보거나 amend한 후 계속';

  @override
  String get rbEdit => '이 커밋에서 멈춰 여러 개로 분할할 수 있게 함';

  @override
  String get rbPresetAsIs => '커밋을 그대로 이동';

  @override
  String get rbPresetSquashAll => '하나의 커밋으로 스쿼시';

  @override
  String get rbPresetSquashKeepFirst => '스쿼시하고 첫 메시지 유지';

  @override
  String rbSummaryAsIs(int count) {
    return '커밋 $count개를 모두 새 베이스 위에 다시 적용합니다. 기록의 형태는 유지됩니다.';
  }

  @override
  String rbSummarySquashAll(int count) {
    return '$count개를 모두 하나의 커밋으로 합칩니다. 모든 메시지가 순서대로 유지됩니다.';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return '$count개를 모두 하나의 커밋으로 합칩니다. 첫 번째 메시지만 유지됩니다.';
  }

  @override
  String get rbTitle => '대화형 리베이스';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개를 $onto(으)로',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => '리베이스 시작';

  @override
  String get rbNeedsTwo => '커밋이 2개 이상 필요합니다.';

  @override
  String get rbCustomize => '커밋별로 사용자 지정';

  @override
  String get rbCustomizeHint => '각 커밋의 작업을 선택하거나 드래그하여 순서를 바꾸세요.';

  @override
  String get rbAutosquash => 'fixup 커밋을 대상 커밋에 합치기';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fixup!/squash! 커밋 $count개를 찾았습니다 — 각각 지정된 커밋 아래로 이동합니다.',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ $target(으)로';
  }

  @override
  String get rbUpdateRefs => '쌓인 브랜치도 함께 이동';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches이(가) 이 커밋들을 가리키며 함께 이동합니다.';
  }

  @override
  String get rbAddExec => 'exec 단계 추가';

  @override
  String get rbAddBreak => 'break 추가';

  @override
  String get rbExecFieldHint => '셸 명령 (예: flutter test)';

  @override
  String get rbRemoveStep => '단계 제거';

  @override
  String get rbExecConfirmTitle => '이 명령을 실행하시겠습니까?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '이 명령 $count개는 커밋 사이에 리포지토리에서 작성된 그대로 실행됩니다. 하나라도 실패하면 리베이스가 그 지점에서 일시 중지됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => '리베이스 실행';

  @override
  String get dlgEditCommitMessage => '커밋 메시지 편집';

  @override
  String dlgUnsavedOne(String path) {
    return '$path에 디스크에 저장되지 않은 변경 사항이 있습니다.';
  }

  @override
  String get dlgUnsavedMany => '다음 파일에 디스크에 저장되지 않은 변경 사항이 있습니다:';

  @override
  String fteConflictBody(String name) {
    return '여기서 $name을(를) 연 동안 다른 프로그램이 파일을 수정했습니다. 저장하면 해당 변경 사항이 이 텍스트로 대체됩니다.';
  }

  @override
  String get fteCouldNotOpen => '이 파일을 열 수 없습니다';

  @override
  String get fteNoResults => '결과 없음';

  @override
  String get fteFind => '찾기';

  @override
  String get fteReplaceWith => '바꿀 내용';

  @override
  String get fteMatchCase => '대/소문자 구분';

  @override
  String get ftePreviousMatch => '이전 결과';

  @override
  String get fteNextMatch => '다음 결과';

  @override
  String get fteReplaceThis => '이 항목 바꾸기';

  @override
  String get fteReplaceAll => '모두 바꾸기';

  @override
  String get diffEditingWorkingTree =>
      '작업 트리 편집 중 — 저장한 변경 사항은 스테이징되지 않은 상태로 유지됩니다';

  @override
  String get diffStageSelectedLines => '선택한 줄 스테이징';

  @override
  String get diffUnstageSelectedLines => '선택한 줄 스테이징 취소';

  @override
  String get diffDiscardSelectedLines => '선택한 줄 버리기';

  @override
  String diffUnsavedBody(String path) {
    return '$path에 입력한 내용이 작업 트리에 기록되지 않았습니다.';
  }

  @override
  String get diffUncommittedWorkingTree => '커밋되지 않은 변경 사항 · 작업 트리';

  @override
  String get diffStageFile => '파일 스테이징';

  @override
  String get diffUnstageFile => '파일 스테이징 취소';

  @override
  String get diffShowWholeFile => '전체 파일 표시';

  @override
  String get diffOptions => 'Diff 옵션';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄',
    );
    return '컨텍스트: $_temp0';
  }

  @override
  String get diffWhitespaceShow => '공백 표시';

  @override
  String get diffWhitespaceIgnoreChange => '공백 변경 무시';

  @override
  String get diffWhitespaceIgnoreAll => '모든 공백 무시';

  @override
  String get diffWhitespaceNotice =>
      '공백이 숨겨져 있어 여기서 헝크와 줄을 스테이징하거나 버릴 수 없습니다. 사용하려면 공백을 표시하세요.';

  @override
  String get diffWhitespaceOnly => '공백만 변경됨';

  @override
  String get diffMoreActions => '추가 작업';

  @override
  String get diffViewInline => '인라인';

  @override
  String get diffViewSplit => '분할';

  @override
  String get diffCouldNotLoad => 'Diff를 불러올 수 없습니다';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Git LFS로 저장됨';

  @override
  String get lfsCardModified => 'LFS 객체';

  @override
  String get lfsCardAdded => '추가된 LFS 객체';

  @override
  String get lfsCardDeleted => '삭제된 LFS 객체';

  @override
  String get lfsCardMovedIn => 'LFS로 이동됨';

  @override
  String get lfsCardMovedOut => 'LFS에서 이동됨';

  @override
  String get lfsDownloaded => '다운로드됨';

  @override
  String get lfsNotDownloaded => '다운로드 안 됨';

  @override
  String get lfsToolMissing => 'git-lfs가 설치되어 있지 않아 파일이 포인터로 표시됩니다';

  @override
  String get lfsMismatch => 'LFS로 추적되지만 일반 blob으로 저장됨';

  @override
  String get lfsShowTextDiff => '텍스트 diff 표시';

  @override
  String get lfsBannerText =>
      '이 리포지토리는 Git LFS로 파일을 저장하지만 git-lfs가 설치되어 있지 않습니다. 설치하기 전까지 파일이 포인터로 표시됩니다.';

  @override
  String get lfsBannerDismiss => '닫기';

  @override
  String get lfsInstallHomebrew =>
      '`brew install git-lfs`로 설치한 후 `git lfs install`을 실행하세요.';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows에 포함되어 있습니다 — Git LFS를 선택하여 다시 설치한 후 `git lfs install`을 실행하세요.';

  @override
  String get lfsInstallPackageManager =>
      '패키지 관리자로 git-lfs를 설치한 후 `git lfs install`을 실행하세요.';

  @override
  String get lfsOpPull => 'LFS 파일 풀';

  @override
  String get lfsOpFetchAll => '모든 LFS 객체 페치';

  @override
  String get lfsOpPrune => 'LFS 객체 정리…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'LFS 파일 $count개가 다운로드되지 않았습니다',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => '다운로드';

  @override
  String get lfsNoRemote => '다운로드할 원격이 없습니다';

  @override
  String get lfsDownloadUnsafePath =>
      '이 파일 이름은 단독으로 다운로드할 수 없습니다 — LFS 파일 풀을 사용하세요.';

  @override
  String get lfsPruneNothing => '정리할 항목 없음';

  @override
  String get lfsPruneUnreadable => '정리 미리 보기를 할 수 없습니다';

  @override
  String get lfsPruneTitle => 'LFS 객체 정리';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다운로드된 LFS 객체 $count개를 제거하시겠습니까?',
    );
    return '$_temp0 최근 커밋에 필요하지 않으며 다시 다운로드할 수 있습니다.';
  }

  @override
  String get lfsPruneConfirm => '정리';

  @override
  String lfsTrackExtension(String pattern) {
    return 'LFS로 $pattern 추적';
  }

  @override
  String get lfsTrackFile => 'LFS로 이 파일 추적';

  @override
  String get lfsUntrack => 'LFS 추적 중지…';

  @override
  String get lfsUntrackTitle => 'LFS 추적 중지';

  @override
  String get lfsUntrackBody =>
      '.gitattributes에서 제거할 패턴을 선택하세요. 이미 LFS에 저장된 파일은 그대로 유지됩니다.';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋된 파일 $count개가 일치하지만 LFS에 없습니다',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => '변환…';

  @override
  String get lfsConvertTitle => '파일을 LFS로 변환';

  @override
  String get lfsConvertBody =>
      '이 파일들을 LFS 포인터로 스테이징하며, 이를 가능하게 하는 .gitattributes 변경 사항과 파일의 편집 내용도 함께 스테이징합니다. 커밋은 하지 않습니다.';

  @override
  String lfsConvertMore(int count) {
    return '외 $count개';
  }

  @override
  String get lfsConvertConfirm => 'LFS로 스테이징';

  @override
  String get lfsPushHookTitle => 'LFS 훅이 설치되어 있지 않습니다';

  @override
  String get lfsPushHookBody =>
      '이 리포지토리는 Git LFS로 파일을 저장하지만, LFS 훅이 설치되어 있지 않아 여기서 푸시하면 포인터만 업로드됩니다.';

  @override
  String get lfsPushInstallAndPush => 'LFS 훅 설치 후 푸시';

  @override
  String get lfsPushHookNotRunnable =>
      'pre-push 훅이 있지만 파일이 실행 가능하지 않아 git이 실행하지 않습니다. 아무것도 푸시되지 않았습니다.';

  @override
  String get lfsLockChipYou => '나';

  @override
  String lfsLockTooltip(String owner, String age) {
    return '$owner이(가) 잠금 · $age';
  }

  @override
  String get lfsLockFile => '파일 잠금';

  @override
  String get lfsUnlockFile => '파일 잠금 해제';

  @override
  String get lfsForceUnlock => '강제 잠금 해제…';

  @override
  String get lfsForceUnlockTitle => '다른 사람의 잠금 해제';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return '$owner이(가) 잠금($age). 잠금을 해제해도 상대방의 변경 사항 푸시를 막을 수 없으며, 상대방이 작업을 잃을 수 있습니다.';
  }

  @override
  String get lfsForceUnlockConfirm => '잠금 해제';

  @override
  String get lfsLocksSection => '잠금';

  @override
  String get lfsLocksYours => '내 잠금';

  @override
  String get lfsLocksOthers => '다른 사람';

  @override
  String get lfsLocksRefresh => '새로 고침';

  @override
  String get lfsLocksStale => '잠금을 새로 고칠 수 없습니다 — 마지막으로 확인된 목록을 표시합니다';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '외 $count개',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '외 $count개 이상',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return '$owner이(가) 잠금';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return '$owner이(가) 잠금. 잠금을 해제해도 상대방의 변경 사항 푸시를 막을 수 없으며, 상대방이 작업을 잃을 수 있습니다.';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return '마지막 새로 고침: $age';
  }

  @override
  String get lfsLocksUnsupported => '이 리포지토리의 서버는 파일 잠금을 지원하지 않습니다.';

  @override
  String get lfsPushLockedTitle => '다른 사람이 잠근 파일';

  @override
  String get lfsPushLockedBody =>
      '이 파일들은 다른 사람이 잠갔습니다. 변경 사항을 푸시하면 상대방의 작업을 덮어쓸 수 있습니다.';

  @override
  String get lfsPushAnyway => '그래도 푸시';

  @override
  String get lfsPushToolTitle => 'git-lfs가 설치되어 있지 않습니다';

  @override
  String get lfsPushToolBody =>
      '이 리포지토리는 Git LFS로 파일을 저장합니다. git-lfs 없이 푸시하면 내용 없이 포인터만 업로드됩니다.';

  @override
  String get diffCouldNotStage => '스테이징할 수 없습니다';

  @override
  String get diffCouldNotUnstage => '스테이징을 취소할 수 없습니다';

  @override
  String get diffCouldNotDiscard => '버릴 수 없습니다';

  @override
  String get diffStageHunk => '헝크 스테이징';

  @override
  String get diffUnstageHunk => '헝크 스테이징 취소';

  @override
  String get diffDiscardHunk => '헝크 버리기';

  @override
  String get diffUnstagedLabel => '스테이징 안 됨';

  @override
  String get diffStagedLabel => '스테이징됨';

  @override
  String get fepOpenAFile => '편집할 파일을 여세요';

  @override
  String get fepDeletedOnDisk => '디스크에서 삭제됨 — 저장할 수 없습니다';

  @override
  String get pnpNewFileMenu => '새 파일…';

  @override
  String get pnpNewFolderMenu => '새 폴더…';

  @override
  String get pnpRenameMenu => '이름 바꾸기…';

  @override
  String get pnpDeleteMenu => '삭제…';

  @override
  String get pnpStage => '스테이징';

  @override
  String get pnpUnstage => '스테이징 취소';

  @override
  String get pnpDiscardMenu => '변경 사항 버리기…';

  @override
  String get pnpShowHistory => '기록 표시';

  @override
  String get pnpRevealInFinder => 'Finder에서 보기';

  @override
  String get pnpShowInExplorer => '탐색기에서 표시';

  @override
  String get pnpOpenContainingFolder => '포함 폴더 열기';

  @override
  String get pnpNewFile => '새 파일';

  @override
  String get pnpNewFolder => '새 폴더';

  @override
  String get pnpDeleteFolderBody => '폴더와 그 안의 모든 항목이 git뿐 아니라 디스크에서도 제거됩니다.';

  @override
  String get pnpDeleteFileBody => '파일이 git뿐 아니라 디스크에서도 제거됩니다.';

  @override
  String get pnpDiscardUntrackedBody => '추적되지 않는 파일이므로 버리면 삭제됩니다.';

  @override
  String get pnpDiscardTrackedBody => '파일이 마지막 커밋 시점의 상태로 돌아갑니다.';

  @override
  String get pnpCouldNotOpenFileManager => '파일 관리자를 열 수 없습니다';

  @override
  String get pnpOperationFailed => '작업 실패';

  @override
  String pnpMore(int count) {
    return '…외 $count개';
  }

  @override
  String get pnpProject => '프로젝트';

  @override
  String get pnpShowIgnored => '무시된 파일 표시';

  @override
  String get pnpHideIgnored => '무시된 파일 숨기기';

  @override
  String get prefsTabUpdates => '업데이트';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version을(를) 사용할 수 있습니다';
  }

  @override
  String get updateBannerDownloading => '업데이트 다운로드 중…';

  @override
  String get updateBannerReady => '업데이트를 설치할 준비가 되었습니다';

  @override
  String get updateActionDownload => '다운로드';

  @override
  String get updateActionInstall => '설치 후 다시 시작';

  @override
  String get updateActionNotes => '릴리스 노트';

  @override
  String get updateActionSkip => '이 버전 건너뛰기';

  @override
  String get updateActionLater => '나중에';

  @override
  String get updateBlockedBusy => '현재 작업이 끝나기를 기다리는 중';

  @override
  String get updateManualNone => 'Mergelio가 최신 버전입니다';

  @override
  String get updateManualFailed => '업데이트를 확인할 수 없습니다';

  @override
  String get updateLinuxHint => '패키지 관리자를 통해 설치하세요';

  @override
  String get updateConsentTitle => '업데이트를 확인하시겠습니까?';

  @override
  String get updateConsentBody =>
      'Mergelio는 하루에 한 번 GitHub에서 새 릴리스를 확인할 수 있습니다. 계정, 식별자, 리포지토리에 관한 정보는 전송되지 않습니다.';

  @override
  String get updateConsentYes => '업데이트 확인';

  @override
  String get updateConsentNo => '확인 안 함';

  @override
  String updatePrefsCurrent(String version) {
    return '현재 버전: $version';
  }

  @override
  String get updatePrefsAuto => '자동으로 업데이트 확인';

  @override
  String get updatePrefsCheckNow => '지금 확인';

  @override
  String updatePrefsLastCheck(String when) {
    return '마지막 확인: $when';
  }

  @override
  String get updatePrefsNever => '없음';

  @override
  String get askpassTitle => '인증 필요';

  @override
  String get askpassFallback => '자격 증명을 입력하세요';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => '예';

  @override
  String get askpassNo => '아니요';

  @override
  String get forgeAgoNow => '지금';

  @override
  String forgeAgoMinutes(int n) {
    return '$n분';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n시간';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n일';
  }

  @override
  String get bisectAwaitingGood => 'Bisect 진행 중입니다. 정상으로 확인된 커밋을 표시하세요.';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리비전 $count개 남음',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '약 $count단계',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return '$sha 테스트 중';
  }

  @override
  String get bisectGood => '정상';

  @override
  String get bisectBad => '문제';

  @override
  String get bisectSkip => '건너뛰기';

  @override
  String get bisectReset => 'Bisect 초기화';

  @override
  String get bisectLog => '로그';

  @override
  String get bisectLogFailed => 'bisect 로그를 읽을 수 없습니다.';

  @override
  String get bisectLogEmpty => '아직 기록된 판정이 없습니다.';

  @override
  String get bisectFirstBadTitle => '첫 번째 문제 커밋';

  @override
  String get bisectJumpToCommit => '커밋으로 이동';

  @override
  String get bisectCopySha => 'SHA 복사';

  @override
  String get bisectCopyFixup => 'fixup! 복사';

  @override
  String get bisectRevertCommit => '이 커밋 되돌리기';

  @override
  String get bisectRevertNotLoaded =>
      '이 커밋은 불러온 기록 밖에 있습니다. 그래프를 스크롤하여 불러온 후 해당 행에서 되돌리세요.';

  @override
  String get bisectPillGood => '정상';

  @override
  String get bisectPillBad => '문제';

  @override
  String get bisectPillSkip => '건너뜀';

  @override
  String get bisectMenuStart => '여기서 bisect 시작';

  @override
  String get bisectMenuGood => '정상으로 표시';

  @override
  String get bisectMenuBad => '문제로 표시';

  @override
  String get bisectMenuSkip => '이 커밋 건너뛰기';

  @override
  String get bisectQuitTitle => 'Bisect 진행 중';

  @override
  String get bisectQuitBody =>
      '종료하거나 이 리포지토리를 닫으면 HEAD가 분리된 상태로 남습니다. 먼저 bisect를 초기화하시겠습니까?';

  @override
  String get bisectQuitAnyway => '그래도 계속';

  @override
  String get bisectNoMarks => 'Bisect 진행 중입니다. 시작하려면 문제 커밋을 표시하세요.';

  @override
  String get bisectUnreadable => 'Bisect 상태를 읽을 수 없습니다';

  @override
  String get bisectRun => '명령 실행…';

  @override
  String get bisectRunTitle => '명령을 실행하여 bisect';

  @override
  String get bisectRunHint => '각 커밋을 테스트할 명령';

  @override
  String get bisectRunWillExecute => '실행할 명령:';

  @override
  String get bisectRunTreeWarning => '추적되는 파일을 수정하는 명령은 실행을 중단시킵니다.';

  @override
  String get bisectRunStart => '실행';

  @override
  String bisectRunning(String command) {
    return '$command 실행 중';
  }

  @override
  String get bisectRunExhausted => '남은 커밋이 모두 건너뛰어져 git이 범위를 더 좁힐 수 없습니다.';

  @override
  String get bisectRunUnrunnable => '명령을 실행할 수 없습니다. 명령이 존재하고 실행 가능한지 확인하세요.';

  @override
  String get bisectRunTreeDirtied =>
      '명령이 추적되는 파일을 수정하여 git이 다음 커밋을 체크아웃할 수 없습니다.';

  @override
  String get bisectRunCancelled => '실행이 취소되었습니다. 지금까지 기록된 표시는 유지됩니다.';

  @override
  String get mntTitle => '리포지토리 유지 관리';

  @override
  String get mntPaletteOpen => '리포지토리 유지 관리…';

  @override
  String get bcTitle => '브랜치 정리';

  @override
  String get bcOpen => '브랜치 정리…';

  @override
  String get mntStorage => '저장 공간';

  @override
  String mntStorageTotal(String size) {
    return 'Git 데이터: $size';
  }

  @override
  String get mntPacks => '팩';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '팩 $count개',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => '느슨한 객체';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '객체 $count개',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'LFS 객체';

  @override
  String get mntOther => '기타 git 데이터';

  @override
  String get mntStorageNote => '작업 트리의 파일은 포함되지 않습니다.';

  @override
  String mntReadFailed(String error) {
    return '읽을 수 없습니다: $error';
  }

  @override
  String get mntBlobs => '기록에서 가장 큰 파일';

  @override
  String get mntBlobsIntro =>
      '리포지토리 기록의 모든 객체를 검사합니다. 큰 리포지토리에서는 몇 분이 걸릴 수 있습니다.';

  @override
  String get mntScan => '검사';

  @override
  String get mntRescan => '다시 검사';

  @override
  String get mntScanning => '기록 검사 중…';

  @override
  String mntScannedAt(String when) {
    return '$when 검사함';
  }

  @override
  String get mntScanStale => '오래됨: 이 검사 이후 브랜치나 태그가 이동했습니다';

  @override
  String mntScanFailed(String error) {
    return '검사 실패: $error';
  }

  @override
  String get mntNoBlobs => '기록에 파일이 없습니다.';

  @override
  String get mntNoPath => '(경로 없음)';

  @override
  String get mntNoCommit => '어떤 브랜치나 태그의 기록에도 없음';

  @override
  String get mntBranches => '브랜치';

  @override
  String mntMergedInto(String trunk, int days) {
    return '$trunk에 병합되었거나, $days일 동안 변경이 없었거나, 업스트림이 사라진 브랜치입니다.';
  }

  @override
  String get mntNoBranches => '병합되었거나 오래된 브랜치가 없습니다.';

  @override
  String get mntTagMerged => '병합됨';

  @override
  String get mntTagStale => '오래됨';

  @override
  String get mntTagGone => '업스트림 없음';

  @override
  String mntHeldBy(String path) {
    return '$path에 체크아웃됨';
  }

  @override
  String get mntSelectAll => '모두 선택';

  @override
  String get mntSelectMerged => '병합된 브랜치 선택';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '브랜치 $count개 삭제',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => '브랜치 삭제';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '브랜치 $count개를 삭제하시겠습니까?',
    );
    return '$_temp0 실행 취소하면 복원됩니다.';
  }

  @override
  String get mntDeleteForce =>
      '다음 브랜치는 병합되지 않았으므로 강제로 삭제됩니다. 해당 커밋은 reflog를 통해서만 도달할 수 있습니다:';

  @override
  String get mntDeleteConfirm => '삭제';

  @override
  String get mntWorktrees => '워크트리';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '워크트리 $count개가 없는 디렉터리를 가리킵니다',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => '정리할 항목이 없습니다.';

  @override
  String get mntPrune => '정리…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다음 gc에서 reflog 항목 $count개가 만료됩니다.',
      zero: '다음 gc에서 만료될 reflog 항목이 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => '정리 작업';

  @override
  String get mntHousekeepingHint =>
      '객체를 다시 압축하고 git이 만료된 것으로 간주하는 도달할 수 없는 객체를 제거합니다. Mergelio는 이 작업을 자동으로 실행하지 않습니다.';

  @override
  String get mntRunGc => 'gc 실행';

  @override
  String get mntRunMaintenance => 'maintenance 실행';

  @override
  String get mntGcTitle => 'git gc를 실행하시겠습니까?';

  @override
  String get mntGcBody =>
      'git gc는 리포지토리를 다시 압축하고 만료 설정보다 오래된 도달할 수 없는 객체를 삭제합니다. 시간이 걸릴 수 있으며 상태 표시줄에서 취소할 수 있습니다.';

  @override
  String get mntMaintenanceTitle => 'git maintenance를 실행하시겠습니까?';

  @override
  String get mntMaintenanceBody =>
      '이 리포지토리의 구성에서 활성화된 유지 관리 작업을 실행합니다(설정된 작업이 없으면 gc). 시간이 걸릴 수 있으며 상태 표시줄에서 취소할 수 있습니다.';

  @override
  String get mntRun => '실행';

  @override
  String mntSizeChange(String before, String after) {
    return 'Git 데이터: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return '더 이상 존재하지 않는 $path에 체크아웃됨. 먼저 워크트리를 정리하세요.';
  }

  @override
  String get mntShowCommit => '그래프에서 이 커밋 표시';

  @override
  String get bdSideBySide => '나란히';

  @override
  String get bdSwipe => '스와이프';

  @override
  String get bdOnionSkin => '어니언 스킨';

  @override
  String get bdDifference => '차이';

  @override
  String get bdBefore => '이전';

  @override
  String get bdAfter => '이후';

  @override
  String get bdTooLarge => '너무 커서 미리 볼 수 없음';

  @override
  String get bdUnavailable => '미리 보기를 사용할 수 없음';

  @override
  String get bdNothingToShow => '양쪽 모두 표시할 내용 없음';

  @override
  String bdHexPreview(int count) {
    return '처음 $count바이트';
  }

  @override
  String get stTitle => '스태시';

  @override
  String stBase(String sha) {
    return '$sha에서 만듦';
  }

  @override
  String get stUntrackedFiles => '추적되지 않는 파일';

  @override
  String get stNoChanges => '이 스태시에는 변경 사항이 없습니다';

  @override
  String get stCouldNotRead => '스태시를 읽을 수 없습니다';

  @override
  String get stRename => '이름 바꾸기';

  @override
  String get stRenameMenu => '이름 바꾸기…';

  @override
  String stRenameTitle(String ref) {
    return '$ref 이름 바꾸기';
  }

  @override
  String get stRenameLabel => '메시지';

  @override
  String get stBranch => '브랜치…';

  @override
  String get stBranchMenu => '스태시에서 브랜치 만들기…';

  @override
  String stBranchTitle(String ref) {
    return '$ref에서 브랜치 만들기';
  }

  @override
  String get stBranchLabel => '새 브랜치 이름';

  @override
  String get stBranchConfirm => '브랜치 만들기';

  @override
  String get stApplyFile => '작업 트리에 적용';

  @override
  String get stApplyHunk => '헝크 적용';

  @override
  String get ropKeepIndex => '스테이징된 변경 사항 유지';

  @override
  String get ropIncludeUntracked => '추적되지 않는 파일 포함';

  @override
  String get ropStashFiles => '스태시할 파일';

  @override
  String get ropNothingToStash => '스태시할 항목 없음';

  @override
  String get rvTitle => '리뷰';

  @override
  String get rvPickTitle => '브랜치 리뷰';

  @override
  String get rvBase => '베이스';

  @override
  String get rvHead => '헤드';

  @override
  String get rvSideHint => '브랜치, 태그, 원격 브랜치 또는 커밋';

  @override
  String get rvWorktreeNote =>
      '워크트리는 마지막 커밋 기준으로 읽으며, 커밋되지 않은 편집 내용은 리뷰에 포함되지 않습니다.';

  @override
  String rvNotACommit(String ref) {
    return '\"$ref\"은(는) 이 리포지토리의 커밋이 아닙니다';
  }

  @override
  String get rvOpen => '리뷰 열기';

  @override
  String get rvSwap => '베이스와 헤드 바꾸기';

  @override
  String get rvModeThreeDot => '분기 지점 이후';

  @override
  String get rvModeTwoDot => '끝과 끝 비교';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: $head이(가) $base에서 분기한 이후 변경한 내용으로, 풀 리퀘스트에 표시되는 방식과 같습니다.';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: $base와(과) $head의 끝 커밋 사이의 모든 차이로, $base에서만 만든 변경 사항도 포함합니다.';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head이(가) $base보다 $ahead개 앞서고 $behind개 뒤처짐';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$total개 중 $viewed개 확인함';
  }

  @override
  String get rvViewed => '확인함';

  @override
  String rvCommits(int count) {
    return '커밋 ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return '최신 $count개 표시 중';
  }

  @override
  String get rvNoCommits => '헤드에 베이스에 없는 커밋이 없습니다';

  @override
  String get rvFiles => '파일';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base와(과) $head은(는) 공유하는 기록이 없어 읽을 분기 지점이 없습니다. 끝과 끝 비교로 차이를 확인할 수 있습니다.';
  }

  @override
  String get rvUseTwoDot => '끝과 끝 비교 표시';

  @override
  String get rvNoChanges => '파일 변경 사항 없음';

  @override
  String get rvCouldNotRead => '리뷰를 읽을 수 없습니다';

  @override
  String get rvCouldNotReadFile => '이 파일의 diff를 읽을 수 없습니다';

  @override
  String get rvCollapseAll => '모두 접기';

  @override
  String get rvExpandAll => '모두 펼치기';

  @override
  String rvLargeDiff(int count) {
    return '큰 diff($count줄). 펼쳐서 표시하세요.';
  }

  @override
  String get rvBinary => '바이너리 또는 LFS 파일입니다. 비교하려면 diff 뷰어에서 여세요.';

  @override
  String get rvNoContentChange => '내용 변경 없이 이름만 바뀜';

  @override
  String get rvOpenInDiff => 'diff 뷰어에서 열기';

  @override
  String get rvPrDescription => '설명';

  @override
  String get rvPrNoDescription => '설명이 없습니다.';

  @override
  String get rvPrChecksTitle => '검사';

  @override
  String get ciRefresh => '검사 새로 고침';

  @override
  String get ciShowLog => '로그 보기';

  @override
  String get ciLogLive => '실시간';

  @override
  String get ciLogNoOutput => '아직 출력이 없습니다';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge는 연결된 계정에만 작업 로그를 보여 줍니다. 환경설정 → 자격 증명에서 연결하세요.';
  }

  @override
  String get ciLogAfterFinish => '작업이 끝나면 여기에 로그가 표시됩니다.';

  @override
  String get ciLogTruncated => '긴 로그의 끝부분을 표시합니다.';

  @override
  String get ciOpenFullLog => '전체 로그 열기';

  @override
  String cpBranchConflicts(String into, int count) {
    return '$into(으)로 병합하면 충돌하는 파일: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return '풀하면 충돌하는 파일: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return '$target(으)로 병합하면 충돌하는 파일: $count (로컬에서 확인)';
  }

  @override
  String cpReviewClean(String target) {
    return '$target(으)로 충돌 없이 병합됩니다 (로컬에서 확인)';
  }

  @override
  String cpMoreFiles(int count) {
    return '외 $count개';
  }

  @override
  String get ciBadgeFailed => 'CI 실패';

  @override
  String get ciBadgePassed => 'CI 통과';

  @override
  String get ciBadgeRunning => 'CI 실행 중';

  @override
  String get ciBadgeMixed => 'CI가 혼합된 결과로 끝났습니다';

  @override
  String get ciStatusesRun => '커밋 상태';

  @override
  String get ciRerunJob => '작업 다시 실행';

  @override
  String ciRerunJobDone(String job) {
    return '$job 다시 실행 중';
  }

  @override
  String get ciCouldNotOpen => '페이지를 열 수 없습니다';

  @override
  String rvPrChecks(int count) {
    return '검사 ($count)';
  }

  @override
  String get rvPrNoChecks => '이 커밋에 대해 보고된 검사가 없습니다';

  @override
  String get rvPrHeadMoved => '이 리뷰를 연 이후 요청에 새 커밋이 추가되었습니다. 확인하려면 다시 여세요.';

  @override
  String rvPrRetargeted(String now, String was) {
    return '요청의 대상이 이제 $now입니다. 이 리뷰는 $was 기준으로 읽었습니다. $now와(과) 비교하려면 다시 여세요.';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio가 이 요청을 읽을 수 없습니다: origin이 더 이상 인식할 수 있는 포지에 있지 않습니다.';

  @override
  String get issueViewNoForge =>
      'Mergelio가 이 이슈를 읽을 수 없습니다: origin이 더 이상 인식할 수 있는 포지에 있지 않습니다.';

  @override
  String get rvPrStateOpen => '열림';

  @override
  String get rvPrStateDraft => '초안';

  @override
  String get rvPrStateMerged => '병합됨';

  @override
  String get rvPrStateClosed => '닫힘';

  @override
  String get rvCheckQueued => '대기 중';

  @override
  String get rvCheckRunning => '실행 중';

  @override
  String get rvCheckSuccess => '통과';

  @override
  String get rvCheckFailure => '실패';

  @override
  String get rvCheckCancelled => '취소됨';

  @override
  String get rvCheckSkipped => '건너뜀';

  @override
  String get rvCheckUnknown => '알 수 없는 상태';

  @override
  String get rvFileHistoryAtHead => '헤드 기준 파일 기록';

  @override
  String get rvBlameAtHead => '헤드 기준 Blame';

  @override
  String get rvExport => '패치 내보내기';

  @override
  String get rvSavePatches => '패치 파일로 저장…';

  @override
  String get rvCopyPatch => '패치로 복사';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패치 $count개를 $dir에 저장했습니다',
      one: '패치 1개를 $dir에 저장했습니다',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => '패치가 복사되었습니다';

  @override
  String get rvExportFailed => '패치를 내보낼 수 없습니다';

  @override
  String get rvOpenPr => '풀 리퀘스트 열기';

  @override
  String get rvOpenMr => '머지 리퀘스트 열기';

  @override
  String get rvKindBranch => '브랜치';

  @override
  String get rvKindRemote => '원격';

  @override
  String get rvKindTag => '태그';

  @override
  String get rvKindWorktree => '워크트리';

  @override
  String get rvReviewAgainstCurrent => '현재 브랜치 기준으로 리뷰';

  @override
  String get rvPaletteReview => '브랜치 리뷰…';

  @override
  String rvNoOpenPr(String branch) {
    return '$branch에 대한 단일 열린 풀 리퀘스트가 없습니다';
  }

  @override
  String rvNoOpenMr(String branch) {
    return '$branch에 대한 단일 열린 머지 리퀘스트가 없습니다';
  }

  @override
  String get rvPrLookupFailed => '풀 리퀘스트를 조회할 수 없습니다';

  @override
  String get rvMrLookupFailed => '머지 리퀘스트를 조회할 수 없습니다';

  @override
  String get sigGood => '확인된 서명';

  @override
  String get sigUntrusted => '유효함, 신뢰하지 않는 키';

  @override
  String get sigExpired => '만료된 서명';

  @override
  String get sigExpiredKey => '만료된 키';

  @override
  String get sigRevoked => '폐기된 키';

  @override
  String get sigBad => '잘못된 서명';

  @override
  String get sigUnverifiable => '서명을 확인할 수 없음';

  @override
  String get sigNone => '서명 안 됨';

  @override
  String get sigShowDetails => '서명 세부 정보 표시';

  @override
  String get sigHideDetails => '서명 세부 정보 숨기기';

  @override
  String get sigSigner => '서명자';

  @override
  String get sigKey => '키';

  @override
  String get sigFingerprint => '지문';

  @override
  String get sigPrimaryKey => '기본 키';

  @override
  String get sigTrust => '신뢰';

  @override
  String get sigFormat => '형식';

  @override
  String get sigUnknownSigner => '알 수 없는 서명자';

  @override
  String get sigHintNoAllowedSigners =>
      '서명이 키와 일치하지만, git은 gpg.ssh.allowedSignersFile이 설정된 경우에만 SSH 서명자 이름을 표시합니다.';

  @override
  String sigHintKeyNotAllowed(String path) {
    return '이 SSH 키는 허용된 서명자 파일($path)에 없습니다.';
  }

  @override
  String get sigHintMissingKey => '이 컴퓨터에 서명자의 공개 키가 없어 서명을 확인할 수 없습니다.';

  @override
  String sigTag(String name) {
    return '태그 $name';
  }

  @override
  String get sigPaletteAudit => '서명 확인…';

  @override
  String get sigAuditTitle => '서명 확인';

  @override
  String get sigAuditBase => '기준';

  @override
  String get sigAuditBaseHint => '브랜치, 태그 또는 커밋';

  @override
  String get sigAuditRun => '확인';

  @override
  String sigAuditRange(String range) {
    return '$range 확인: HEAD에서는 도달할 수 있지만 기준에서는 도달할 수 없는 커밋입니다.';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개 모두 확인된 서명이 있습니다',
      one: '커밋에 확인된 서명이 있습니다',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '커밋 $count개 중 $unverified개에 확인된 서명이 없습니다',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => '이 범위에 커밋이 없습니다';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최신 커밋 $count개만 확인했습니다.',
      one: '최신 커밋만 확인했습니다.',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => '서명을 확인할 수 없습니다';

  @override
  String sigHintSignersUnreadable(String path) {
    return '허용된 서명자 파일($path)을 열 수 없어 git이 서명자 이름을 표시할 수 없습니다.';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git이 $program을(를) 시작할 수 없어 아무것도 확인하지 못했습니다. 설치하거나 git에 경로를 지정하세요(gpg.program, gpg.ssh.program).';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '태그 $count개 더 확인',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git은 gpg.ssh.allowedSignersFile이 허용된 서명자 파일을 가리킬 때만 SSH 서명을 확인합니다. SSH로 서명된 커밋을 확인하려면 설정하세요.';

  @override
  String get hkTitle => 'Git 훅';

  @override
  String get hkPaletteOpen => 'Git 훅…';

  @override
  String get hkDir => '훅 디렉터리';

  @override
  String hkCustomPath(String path) {
    return 'core.hooksPath로 설정됨: $path';
  }

  @override
  String hkManaged(String tool) {
    return '$tool에서 관리 — 훅을 다시 설치할 때 여기서 변경한 내용을 덮어쓸 수 있습니다.';
  }

  @override
  String get hkEmpty => '이 리포지토리에 훅이 없습니다.';

  @override
  String get hkStateActive => '활성';

  @override
  String get hkStateDisabled => '비활성';

  @override
  String get hkStateSample => '샘플';

  @override
  String get hkEdit => '편집';

  @override
  String get hkUseSample => '샘플 사용';

  @override
  String get hkEnable => '활성화 — git이 이 훅을 실행합니다';

  @override
  String get hkDisable => '비활성화 — git이 이 훅을 건너뜁니다';

  @override
  String hkEditorTitle(String hook) {
    return '$hook 훅 편집';
  }

  @override
  String get hkSkipHooks => '훅 건너뛰기';

  @override
  String get hkSkipArmed => '다음 커밋에서 훅을 건너뜁니다 (--no-verify)';

  @override
  String get hkSkipDisarm => '훅 다시 실행';

  @override
  String hkRejectedTitle(String hook) {
    return '$hook 훅이 커밋을 거부했습니다';
  }

  @override
  String hkOutputFrom(String hook) {
    return '$hook의 출력';
  }

  @override
  String get hkNoOutput => '훅이 아무것도 출력하지 않았습니다.';

  @override
  String get hkMessageKept => '메시지는 유지되었습니다.';

  @override
  String get hkManage => '훅 관리…';

  @override
  String get hkSkipNext => '다음 커밋에서 훅 건너뛰기';

  @override
  String get hkLinkedNoToggle =>
      '다른 위치의 파일에 연결되어 있습니다 — 모르는 사이에 변경되지 않도록 해당 위치에서 모드를 변경하세요.';

  @override
  String hkChangeFailed(String hook) {
    return '$hook 훅을 변경할 수 없습니다';
  }

  @override
  String get hkFailNotFound => '훅 파일이 더 이상 없습니다.';

  @override
  String get hkFailExists => '같은 이름의 훅이 이미 있습니다.';

  @override
  String get hkFailOutside => '훅이 리포지토리 외부 파일에 연결되어 있어 여기서 변경하지 않습니다.';

  @override
  String get hkFailLinked => '훅이 다른 위치의 파일에 연결되어 있습니다. 해당 파일의 모드를 변경하세요.';

  @override
  String get hkRewordSkip => '훅 없이 메시지 변경';

  @override
  String get dashTitle => '대시보드';

  @override
  String get dashToolbarTooltip => '이 그룹의 모든 리포지토리를 한눈에 (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포지토리 $count개',
      one: '리포지토리 1개',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => '모두 페치';

  @override
  String get dashFetchAllTooltip => '이 그룹의 모든 리포지토리를 몇 개씩 페치합니다';

  @override
  String get dashPullAll => 'fast-forward 가능한 항목 풀';

  @override
  String get dashPullAllTooltip =>
      '업스트림보다 뒤처지기만 한 깨끗한 브랜치를 각각 fast-forward합니다. 병합이나 커밋은 하지 않으며, 나머지는 이유와 함께 표시됩니다.';

  @override
  String get dashRefresh => '새로 고침';

  @override
  String get dashEmpty => '이 그룹에 리포지토리가 없습니다.';

  @override
  String get dashDetached => '분리된 HEAD';

  @override
  String get dashUnborn => '아직 커밋 없음';

  @override
  String get dashNoUpstream => '업스트림 없음';

  @override
  String get dashUpstreamGone => '업스트림 없어짐';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream이(가) 원격에 더 이상 없습니다';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$upstream보다 $ahead개 앞섬, $behind개 뒤처짐';
  }

  @override
  String dashChanged(int count) {
    return '$count개 변경됨';
  }

  @override
  String dashConflicted(int count) {
    return '$count개 충돌';
  }

  @override
  String dashUntracked(int count) {
    return '$count개 추적 안 됨';
  }

  @override
  String dashStashes(int count) {
    return '$count개 스태시됨';
  }

  @override
  String get dashClean => '깨끗함';

  @override
  String dashFetchedAgo(String age) {
    return '$age 페치함';
  }

  @override
  String get dashNeverFetched => '페치한 적 없음';

  @override
  String get dashUnreadable => '이 리포지토리를 읽을 수 없습니다';

  @override
  String get dashOpMerge => '병합 중';

  @override
  String get dashOpRebase => '리베이스 중';

  @override
  String get dashOpAm => '패치 적용 중';

  @override
  String get dashOpCherryPick => 'cherry-pick 중';

  @override
  String get dashOpRevert => '되돌리는 중';

  @override
  String get dashOpBisect => 'bisect 중';

  @override
  String get dashRunQueued => '대기 중';

  @override
  String get dashRunFetched => '페치됨';

  @override
  String get dashRunPulled => '풀됨';

  @override
  String get dashRunFailed => '실패';

  @override
  String get dashRunCancelled => '취소됨';

  @override
  String get dashSkipNoRemote => '건너뜀: 원격 없음';

  @override
  String get dashSkipUnreadable => '건너뜀: 읽을 수 없음';

  @override
  String get dashSkipOperation => '건너뜀: 작업 진행 중';

  @override
  String get dashSkipDetached => '건너뜀: 분리된 HEAD';

  @override
  String get dashSkipNoUpstream => '건너뜀: 업스트림 없음';

  @override
  String get dashSkipUpstreamGone => '건너뜀: 업스트림 없어짐';

  @override
  String get dashSkipDirty => '건너뜀: 커밋되지 않은 변경 사항';

  @override
  String get dashSkipDiverged => '건너뜀: 갈라짐, 병합 또는 리베이스 필요';

  @override
  String get dashSkipUpToDate => '건너뜀: 최신 상태';

  @override
  String get dashFetchBusy => '모든 리포지토리 페치 중';

  @override
  String get dashPullBusy => 'fast-forward 가능한 리포지토리 풀 중';

  @override
  String get dashFetchDone => '모두 페치 완료';

  @override
  String get dashPullDone => '풀 완료';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done개 완료, $failed개 실패, $skipped개 건너뜀, $cancelled개 취소됨';
  }

  @override
  String get dashPaletteOpen => '대시보드 열기';

  @override
  String dashPaletteGoTo(String name) {
    return '$name(으)로 이동';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String get wtpStage => '스테이징';

  @override
  String get wtpUnstage => '스테이징 취소';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 스테이징',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 스테이징 취소',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 버리기…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 스태시…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => '선택 해제';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개의 변경 사항을 버리시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      '추적되는 파일은 커밋된 상태로 돌아가며 스테이징된 변경 사항과 스테이징되지 않은 변경 사항이 모두 버려집니다. 추적되지 않는 파일은 삭제됩니다. 실행 취소할 수 있습니다.';

  @override
  String get wtpStageFolder => '폴더 스테이징';

  @override
  String get wtpUnstageFolder => '폴더 스테이징 취소';

  @override
  String get wtpIgnore => '무시…';

  @override
  String get ignTitle => '무시 규칙 추가';

  @override
  String get ignWhat => '무시할 대상';

  @override
  String get ignScopeFile => '이 파일';

  @override
  String ignScopeExtension(String ext) {
    return '모든 $ext 파일';
  }

  @override
  String get ignScopeFolder => '폴더 전체';

  @override
  String get ignWhere => '규칙을 기록할 위치';

  @override
  String get ignTargetRoot => '리포지토리 루트의 .gitignore';

  @override
  String ignTargetNearest(String path) {
    return '가장 가까운 .gitignore ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => '이 복제본에만 적용되며 커밋되지 않음';

  @override
  String get ignAdd => '규칙 추가';

  @override
  String get apcPaletteOpen => '패치 적용…';

  @override
  String get apcTitle => '패치 적용';

  @override
  String get apcPickPatch => '패치 또는 메일박스';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      '이 파일의 커밋 메시지와 작성자는 적용되지 않습니다. 변경 사항은 직접 검토하고 커밋할 수 있도록 남겨 둡니다.';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => '적용 방법';

  @override
  String get apcModeWorktree => '작업 트리에 적용';

  @override
  String get apcModeWorktreeHint => '아무것도 스테이징하지 않음';

  @override
  String get apcModeStage => '적용 후 스테이징';

  @override
  String get apcModeStageHint => '변경 사항이 인덱스에도 반영됨';

  @override
  String get apcModeThreeWay => '3-way 병합';

  @override
  String get apcModeThreeWayClean =>
      '패치가 더 이상 바로 맞지 않지만, 3-way 병합으로 깔끔하게 적용됩니다';

  @override
  String get apcModeThreeWayConflicts =>
      '패치가 더 이상 맞지 않습니다. 3-way 병합을 하면 해결해야 할 충돌이 남습니다';

  @override
  String get apcCannotApply => '이 패치는 작업 트리에 적용되지 않습니다.';

  @override
  String get apcApply => '적용';

  @override
  String get apcTooLarge => '패치 파일이 너무 큽니다';

  @override
  String get apcReadFailed => '패치 파일을 읽을 수 없습니다';

  @override
  String get apcAllFiles => '모든 파일';

  @override
  String get apcNotAPatch => '패치 파일이 아닙니다';

  @override
  String get apcApplied => '패치가 적용되었습니다';

  @override
  String get apcAppliedStaged => '패치가 적용되고 스테이징되었습니다';

  @override
  String get apcConflicts => '패치가 충돌과 함께 적용되었습니다';

  @override
  String get apcConflictsHint => '충돌한 파일을 해결한 후 커밋하세요.';

  @override
  String get apcApplyFailed => '패치를 적용할 수 없습니다';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => '커밋하지 않고 cherry-pick';

  @override
  String get pickClear => '지우기';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개 cherry-pick',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개를 커밋하지 않고 cherry-pick',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle => '병합 커밋은 함께 cherry-pick할 수 없습니다';

  @override
  String pickMergeBody(String sha) {
    return '$sha은(는) 병합 커밋입니다. 기준이 될 부모를 선택하려면 단독으로 cherry-pick하세요.';
  }

  @override
  String get boOptions => 'Blame 옵션';

  @override
  String get boIgnoreWhitespace => '공백 무시';

  @override
  String get boMovesOff => '이동된 줄 추적 안 함';

  @override
  String get boMovesWithinFile => '파일 내에서 이동된 줄 추적';

  @override
  String get boMovesAcrossFiles => '다른 파일에서 이동된 줄 추적';

  @override
  String boSkipRevs(String file) {
    return '$file에 나열된 리비전 건너뛰기';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return '$file을(를) 사용할 수 없음: 잘못된 줄 «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return '$file을(를) 읽을 수 없음';
  }

  @override
  String get cloOptions => '복제 옵션';

  @override
  String get cloShallow => '얕은 복제';

  @override
  String get cloDepth => '깊이';

  @override
  String get cloBlobless => 'Blobless: 파일 내용을 필요할 때 페치';

  @override
  String get cloBranch => '브랜치';

  @override
  String get cloBranchHint => '원격 기본값';

  @override
  String get cloSingleBranch => '이 브랜치만';

  @override
  String get cloSubmodules => '하위 모듈 포함';

  @override
  String get cloBadDepth => '깊이는 양수여야 합니다';

  @override
  String get cloBadBranch => '올바른 브랜치 이름이 아닙니다';

  @override
  String get cloShallowBadge => '얕은 복제';

  @override
  String get cloShallowTooltip => '얕은 복제: 최근 기록만 있습니다. 전체 기록을 페치하려면 클릭하세요.';

  @override
  String get rnTabTitle => '새로운 기능';

  @override
  String get rnCloseTab => '릴리스 노트 닫기';

  @override
  String get rnEmpty => '이 버전에 대한 릴리스 노트가 없습니다.';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => '이미 작업이 실행 중입니다';

  @override
  String actComplete(String label) {
    return '$label 완료';
  }

  @override
  String actCancelled(String label) {
    return '$label 취소됨';
  }

  @override
  String actFailed(String label) {
    return '$label 실패';
  }

  @override
  String get actUnexpectedError => '예기치 않은 오류';

  @override
  String actHookStopped(String hook, String label) {
    return '$hook 훅이 $label을(를) 중단했습니다';
  }

  @override
  String get actFetch => '페치';

  @override
  String get actFetchFullHistory => '전체 기록 페치';

  @override
  String actPruneRemote(String remote) {
    return '$remote 정리';
  }

  @override
  String get actPull => '풀';

  @override
  String get actPush => '푸시';

  @override
  String get actForcePush => '강제 푸시';

  @override
  String actAddRemote(String name) {
    return '원격 $name 추가';
  }

  @override
  String actRemoveRemote(String name) {
    return '원격 $name 제거';
  }

  @override
  String actEditRemote(String name) {
    return '원격 $name 편집';
  }

  @override
  String get actLfsNoRemote => '이 리포지토리에는 LFS 파일을 다운로드할 원격이 없습니다.';

  @override
  String get actLfsPull => 'LFS 파일 풀';

  @override
  String get actLfsFetchAll => '모든 LFS 객체 페치';

  @override
  String actLfsDownload(String file) {
    return '$file 다운로드';
  }

  @override
  String get actLfsPrunePreview => 'LFS 정리 미리 보기';

  @override
  String get actLfsPrune => 'LFS 객체 정리';

  @override
  String actLfsTrack(String pattern) {
    return '$pattern 추적';
  }

  @override
  String actLfsUntrack(String pattern) {
    return '$pattern 추적 중지';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source이(가) 리포지토리 외부에 있습니다';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return '$source에서 $pattern을(를) 제거할 수 없습니다';
  }

  @override
  String get actLfsConvert => '파일을 LFS로 변환';

  @override
  String get actLfsInstallHooks => 'LFS 훅 설치';

  @override
  String actLfsLock(String path) {
    return '$path 잠금';
  }

  @override
  String actLfsUnlock(String path) {
    return '$path 잠금 해제';
  }

  @override
  String actLfsForceUnlock(String path) {
    return '$path 강제 잠금 해제';
  }

  @override
  String get actSubmoduleUpdateAll => '하위 모듈 업데이트';

  @override
  String actSubmoduleUpdate(String path) {
    return '$path 업데이트';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return '$path을(를) 원격으로 업데이트';
  }

  @override
  String get actSubmoduleAdd => '하위 모듈 추가';

  @override
  String get actSubmoduleSync => '하위 모듈 동기화';

  @override
  String actSubmoduleDeinit(String path) {
    return '$path 초기화 해제';
  }

  @override
  String actSubmoduleRemove(String path) {
    return '$path 제거';
  }

  @override
  String get actBisectRunning => 'bisect 실행이 진행 중입니다';

  @override
  String get actApplyPatch => '패치 적용';

  @override
  String get actApplyStagePatch => '패치 적용 및 스테이징';

  @override
  String get actApplyPatch3Way => '패치 적용 (3-way)';

  @override
  String actDiscardFile(String path) {
    return '$path 버리기';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return '$sha에서 $path 복원';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path은(는) $sha의 파일이 아닙니다';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path이(가) $sha에 없습니다';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path이(가) 이미 $sha와(과) 일치합니다';
  }

  @override
  String get actDiscardAll => '모든 변경 사항 버리기';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 버리기',
      one: '파일 $count개 버리기',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => '헝크 버리기';

  @override
  String actEditFile(String path) {
    return '$path 편집';
  }

  @override
  String actCouldNotSave(String path) {
    return '$path을(를) 저장할 수 없습니다';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule이(가) 이미 $file에 있습니다';
  }

  @override
  String actIgnore(String rule) {
    return '$rule 무시';
  }

  @override
  String actCouldNotWrite(String file) {
    return '$file에 쓸 수 없습니다';
  }

  @override
  String get actAmendCommit => '커밋 amend';

  @override
  String get actMergeCommit => '병합 커밋';

  @override
  String get actCommit => '커밋';

  @override
  String get actUndoDirty => '커밋되지 않은 변경 사항 — 실행 취소하기 전에 커밋하거나 스태시하세요';

  @override
  String get actRedoDirty => '커밋되지 않은 변경 사항 — 다시 실행하기 전에 커밋하거나 스태시하세요';

  @override
  String get actUndo => '실행 취소';

  @override
  String get actRedo => '다시 실행';

  @override
  String get actUndoFailed => '실행 취소 실패';

  @override
  String get actRedoFailed => '다시 실행 실패';

  @override
  String get actUndoButton => '실행 취소';

  @override
  String actCheckout(String ref) {
    return '$ref 체크아웃';
  }

  @override
  String get actCheckoutLabel => '체크아웃';

  @override
  String actResetBranchTo(String branch, String target) {
    return '$branch을(를) $target(으)로 리셋';
  }

  @override
  String actCreateBranch(String name) {
    return '브랜치 $name 만들기';
  }

  @override
  String actDeleteBranch(String name) {
    return '브랜치 $name 삭제';
  }

  @override
  String get actDeleteBranchesLabel => '브랜치 삭제';

  @override
  String actBranchGone(String name) {
    return '$name: 더 이상 존재하지 않음';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: 더 이상 $target에 병합된 상태가 아님';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '브랜치 $count개 삭제',
      one: '브랜치 $count개 삭제',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => '일부 브랜치가 삭제되지 않았습니다';

  @override
  String get actRunGc => 'gc 실행';

  @override
  String get actRunMaintenance => 'maintenance 실행';

  @override
  String actDeleteRef(String name) {
    return '$name 삭제';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '여기서 $name을(를) 삭제했습니다 — $upstream은(는) 원격에 아직 있습니다';
  }

  @override
  String actRenameBranch(String from, String to) {
    return '이름 바꾸기 $from → $to';
  }

  @override
  String get actSetUpstream => '업스트림 설정';

  @override
  String actCreateTag(String name) {
    return '태그 $name 만들기';
  }

  @override
  String actDeleteTag(String name) {
    return '태그 $name 삭제';
  }

  @override
  String actRenameTag(String from, String to) {
    return '태그 이름 바꾸기 $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '\"$name\"은(는) 올바른 태그 이름이 아닙니다';
  }

  @override
  String actPushTag(String name) {
    return '태그 $name 푸시';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return '$remote에서 태그 $name 삭제';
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
      other: '커밋 $count개 cherry-pick',
      one: '커밋 $count개 cherry-pick',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether => '병합 커밋은 함께 cherry-pick할 수 없습니다';

  @override
  String actMergePickAlone(String sha) {
    return '$sha은(는) 병합 커밋입니다. 기준이 될 부모를 선택하려면 단독으로 cherry-pick하세요.';
  }

  @override
  String get actUncommittedChanges => '커밋되지 않은 변경 사항';

  @override
  String get actPickNoCommitDirty =>
      '커밋하지 않고 cherry-pick하기 전에 변경 사항을 커밋하거나 스태시하세요.';

  @override
  String actCherryPickNoCommit(String sha) {
    return '커밋하지 않고 $sha cherry-pick';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개를 커밋하지 않고 cherry-pick',
      one: '커밋 $count개를 커밋하지 않고 cherry-pick',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '$sha cherry-pick 완료';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개 cherry-pick 완료',
      one: '커밋 $count개 cherry-pick 완료',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged => '변경 사항이 스테이징되었습니다 — 검토한 후 커밋하세요.';

  @override
  String get actNothingPicked => '충돌 — 아무것도 cherry-pick되지 않았습니다';

  @override
  String get actPickOneByOne => '커밋하는 방식으로 cherry-pick하여 충돌을 하나씩 해결한 후 스쿼시하세요.';

  @override
  String actRevert(String sha) {
    return '$sha 되돌리기';
  }

  @override
  String get actSequencerUnfinished => 'cherry-pick 또는 되돌리기가 완료되지 않았습니다';

  @override
  String get actSequencerFinishFirst => '다시 cherry-pick하기 전에 계속하거나 중단하세요.';

  @override
  String get actUnresolvedConflicts => '해결되지 않은 충돌';

  @override
  String get actFinishResolution => '먼저 충돌 해결을 완료하거나 중단하세요.';

  @override
  String get actResolveButton => '해결';

  @override
  String get actResolveConflicts => '충돌 해결';

  @override
  String actResetTo(String target) {
    return '$target(으)로 리셋';
  }

  @override
  String actResetToMixed(String target) {
    return '$target(으)로 리셋 (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return '$target(으)로 리셋 (soft)';
  }

  @override
  String get actCannotResetConflicts => '해결되지 않은 충돌이 있어 리셋할 수 없습니다';

  @override
  String get actFinishOpFirst => '먼저 진행 중인 작업을 완료하거나 중단하세요';

  @override
  String get actCannotMoveCurrent => '현재 브랜치는 이동할 수 없습니다';

  @override
  String get actResetInstead => '대신 리셋하세요';

  @override
  String actMoveBranch(String name, String target) {
    return '$name을(를) $target(으)로 이동';
  }

  @override
  String actCannotFastForward(String target) {
    return '$target을(를) fast-forward할 수 없습니다';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target에 $to에 없는 커밋이 있습니다';
  }

  @override
  String actFastForward(String target, String to) {
    return '$target을(를) $to(으)로 fast-forward';
  }

  @override
  String get actStash => '스태시';

  @override
  String get actBranchFromStash => '스태시에서 브랜치 만들기';

  @override
  String get actRenameStash => '스태시 이름 바꾸기';

  @override
  String actApplyFromStash(String path) {
    return '스태시에서 $path 적용';
  }

  @override
  String get actApplyHunkFromStash => '스태시에서 헝크 적용';

  @override
  String get actStashApply => '스태시 적용';

  @override
  String get actStashPop => '스태시 pop';

  @override
  String get actStashedChanges => '스태시된 변경 사항';

  @override
  String get actDroppedStash => '스태시 삭제됨';

  @override
  String get actRestoreStash => '스태시 복원';

  @override
  String get actStashDrop => '스태시 삭제';

  @override
  String actMerge(String branch) {
    return '$branch 병합';
  }

  @override
  String get actMergeLabel => '병합';

  @override
  String actMergedStaged(String branch) {
    return '$branch 병합됨 — 스테이징됨, 커밋 안 됨';
  }

  @override
  String actMerged(String branch) {
    return '$branch 병합됨';
  }

  @override
  String get actSwitchFinished => '전환이 이미 완료되었습니다.';

  @override
  String actCouldNotSwitch(String branch) {
    return '$branch(으)로 전환할 수 없습니다';
  }

  @override
  String get actRebase => '리베이스';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '병합 커밋 $count개가 선형 기록으로 평탄화되었습니다. 실행 취소하면 복원됩니다.',
      one: '병합 커밋 하나가 선형 기록으로 평탄화되었습니다. 실행 취소하면 복원됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Fixup 메시지 준비됨';

  @override
  String get actFixupHint => '수정 사항을 스테이징하고 커밋하세요. autosquash 리베이스에서 합쳐집니다.';

  @override
  String actRebaseStoppedAt(String command) {
    return '`$command`에서 중지되었습니다. 이 명령이 시작한 작업이 아직 실행 중일 수 있습니다. 해당 명령 없이 계속하거나 중단하세요.';
  }

  @override
  String get actExecFailed => 'exec 단계 실패';

  @override
  String get actRewordRejected => '새 커밋 메시지가 거부되었습니다';

  @override
  String get actRebaseBreak => '리베이스가 break에서 일시 중지됨';

  @override
  String actExecFailedHint(String command) {
    return '`$command`이(가) 실패했습니다. 수정하고 커밋한 후 변경 사항 패널에서 계속하세요.';
  }

  @override
  String get actRewordRejectedHint =>
      'git이 거부했습니다 — 대개 커밋 훅 때문입니다. 메시지를 직접 amend하거나, 계속하여 이전 메시지를 유지하세요.';

  @override
  String get actBreakHint => '둘러보거나 amend한 후 변경 사항 패널에서 계속하세요.';

  @override
  String get actSplitReady => '분할할 커밋 준비됨';

  @override
  String get actSplitHint => '변경 사항을 나누어 스테이징하고 커밋한 후 변경 사항 패널에서 계속하세요.';

  @override
  String get actCommitMessageEmpty => '커밋 메시지가 비어 있습니다';

  @override
  String get actReword => '커밋 메시지 변경';

  @override
  String get actNotOnBranch => '커밋이 현재 브랜치에 없습니다';

  @override
  String get actCannotEditMessage => '이 메시지를 편집할 수 없습니다';

  @override
  String get actRewordWouldFlatten =>
      '다시 작성하면 병합 커밋을 다시 적용하게 되어 그 위의 기록이 평탄화됩니다.';

  @override
  String get actCannotSplit => '이 커밋을 분할할 수 없습니다';

  @override
  String get actSplitRootCommit => '기록의 첫 번째 커밋에는 분할 기준이 될 부모가 없습니다.';

  @override
  String get actSplitMergeCommit => '병합 커밋은 분할할 수 없습니다.';

  @override
  String get actSplitUnfinished => '남은 변경 사항';

  @override
  String get actSplitUnfinishedHint => '남은 변경 사항을 다른 부분으로 커밋하거나 버린 후 계속하세요.';

  @override
  String get actRebaseInProgress => '이미 리베이스가 진행 중입니다';

  @override
  String get actRebaseFinishFirst => '다른 리베이스를 시작하기 전에 완료하거나 중단하세요.';

  @override
  String get actAbortRebase => '리베이스 중단';

  @override
  String get actRebaseRestored => '브랜치가 리베이스 이전 상태로 돌아갔습니다.';

  @override
  String get actRebasePaused => '리베이스 일시 중지됨';

  @override
  String get actRebaseNothingToResolve =>
      '해결할 항목이 없습니다 — 변경 사항 패널에서 계속하거나, 중단하여 되돌아가세요.';

  @override
  String get actConflictsResolved => '충돌 해결됨';

  @override
  String get actReviewThenCommit => '스테이징된 결과를 검토한 후 커밋하세요.';

  @override
  String get actReviewThenContinue => '스테이징된 결과를 검토한 후 계속하세요.';

  @override
  String get actContinueRebase => '리베이스 계속';

  @override
  String actContinueCherryPick(String sha) {
    return 'cherry-pick $sha 계속';
  }

  @override
  String actContinueRevert(String sha) {
    return '되돌리기 $sha 계속';
  }

  @override
  String get actAbort => '중단';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Bisect 실행';

  @override
  String get actBisectStartStep => 'Bisect: 시작';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: $term(으)로 표시';
  }

  @override
  String get actBisectResetStep => 'Bisect: 초기화';

  @override
  String get actBisectRunStep => 'Bisect: 실행';

  @override
  String get actBisectLogStep => 'Bisect: 로그';

  @override
  String get actBisectDirty => 'bisect를 시작하기 전에 변경 사항을 커밋하거나 스태시하세요.';

  @override
  String get actBisectNeedsBad => 'bisect를 시작하려면 문제 커밋을 표시하세요.';

  @override
  String get actBisectRunDirty =>
      '탐색을 명령에 맡기기 전에 변경 사항을 커밋하거나 스태시하세요. 그렇지 않으면 커밋되지 않은 편집 내용을 테스트하고 그 판정을 git이 체크아웃한 커밋에 기록하게 됩니다.';

  @override
  String get actAddWorktree => '워크트리 추가';

  @override
  String get actRemoveWorktree => '워크트리 제거';

  @override
  String get actMoveWorktree => '워크트리 이동';

  @override
  String get actLockWorktree => '워크트리 잠금';

  @override
  String get actUnlockWorktree => '워크트리 잠금 해제';

  @override
  String get actPruneWorktrees => '워크트리 정리';

  @override
  String get bootClone => '복제';

  @override
  String get bootCreate => '만들기';

  @override
  String get bootUrlDestRequired => 'URL과 대상이 필요합니다';

  @override
  String get bootBadDepth => '깊이는 양수여야 합니다';

  @override
  String get bootBadBranch => '잘못된 브랜치 이름';

  @override
  String get bootBadFolder => '잘못된 폴더 이름';

  @override
  String get bootOutsideParent => '대상이 상위 디렉터리 외부에 있습니다';

  @override
  String bootDestExists(String path) {
    return '대상이 이미 있습니다: $path';
  }

  @override
  String get bootNameFolderRequired => '이름과 폴더가 필요합니다';

  @override
  String bootFolderExists(String path) {
    return '폴더가 이미 있습니다: $path';
  }

  @override
  String get bootInitialCommitFailed => '초기 커밋 실패';

  @override
  String get pfSshKeyFileName => '키 파일 이름 (예: id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => '암호 없이 키가 생성되었습니다';

  @override
  String pfSshKeyInvalidName(String name) {
    return '잘못된 키 이름: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return '$name 키가 이미 있습니다';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen 실패: $detail';
  }

  @override
  String get prefsTabRepository => '리포지토리';

  @override
  String get rcfgNoRepo => 'git 설정을 보려면 리포지토리를 여세요.';

  @override
  String get rcfgWriteTo => '기록 위치';

  @override
  String get rcfgScopeLocal => '이 리포지토리';

  @override
  String get rcfgScopeGlobal => '전역';

  @override
  String get rcfgScopeSystem => '시스템';

  @override
  String get rcfgScopeWorktree => '워크트리';

  @override
  String get rcfgScopeCommand => '명령줄';

  @override
  String get rcfgScopeOther => '기타';

  @override
  String get rcfgInherit => '상속';

  @override
  String rcfgInEffect(String value, String scope) {
    return '적용 중: $value — $scope';
  }

  @override
  String get rcfgNotSet => '적용 중: 설정 안 됨 — git 기본값';

  @override
  String get rcfgUserName => '이름';

  @override
  String get rcfgUserEmail => '이메일';

  @override
  String get rcfgPullRebase => '리베이스로 풀';

  @override
  String get rcfgAutoSetupRemote => '처음 푸시할 때 업스트림 설정';

  @override
  String get rcfgFetchPrune => '페치 시 정리';

  @override
  String get rcfgAutocrlf => '줄 끝';

  @override
  String get rcfgGpgSign => '커밋 서명';

  @override
  String get rcfgRerere => '기록된 해결 방법 재사용';

  @override
  String get rcfgSave => '저장';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Mergelio에서 만든 커밋은 프로필 «$label»을(를) 사용합니다: $name <$email>. 이 값은 Mergelio 외부의 git에 적용됩니다.';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Mergelio의 풀 전략이 리베이스이므로, 이 설정과 관계없이 Mergelio는 --rebase로 풀합니다.';

  @override
  String get rcfgPullMergeApp =>
      'Mergelio의 풀 전략이 병합이므로 git에 맡깁니다. 이 설정에 따라 결정됩니다.';

  @override
  String get rcfgPruneNote =>
      'Mergelio는 페치할 때 항상 정리합니다. 이 설정은 Mergelio 외부의 git에 적용됩니다.';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio는 브랜치를 처음 푸시할 때 직접 업스트림을 설정합니다. 이 설정은 Mergelio 외부의 git에 적용됩니다.';

  @override
  String rcfgWriteFailed(String key) {
    return '$key을(를) 변경할 수 없습니다';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'git 구성을 읽을 수 없습니다: $error';
  }

  @override
  String get extOpenInEditor => '편집기에서 열기';

  @override
  String get extOpenInDiffTool => 'diff 도구에서 열기';

  @override
  String get extOpenInMergeTool => '병합 도구에서 열기';

  @override
  String extOpenInMergeToolNamed(String path) {
    return '병합 도구에서 $path 열기';
  }

  @override
  String get extMergeTool => '병합 도구';

  @override
  String extFileMissing(String path) {
    return '$path이(가) 작업 트리에 없습니다';
  }

  @override
  String get extBadCommand => '편집기 명령을 읽을 수 없습니다';

  @override
  String get extBadCommandHint => '환경설정 → 일반 → 파일 열기 프로그램에서 따옴표를 확인하세요.';

  @override
  String extLaunchFailed(String program) {
    return '$program을(를) 열 수 없습니다';
  }

  @override
  String get extNoDiffTool => '설정된 diff 도구가 없습니다';

  @override
  String get extNoDiffToolHint =>
      '다음 명령으로 설정하세요: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => '설정된 병합 도구가 없습니다';

  @override
  String get extNoMergeToolHint =>
      '다음 명령으로 설정하세요: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool은(는) 터미널에서 실행됩니다';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio는 터미널 도구를 표시할 수 없습니다. diff.guitool 또는 merge.guitool에 그래픽 도구를 설정하세요.';

  @override
  String extToolFailed(String tool) {
    return '$tool에서 오류를 보고했습니다';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$tool에서 $path 해결됨';
  }

  @override
  String extStillConflicted(String path) {
    return '$path에 아직 충돌이 있습니다';
  }

  @override
  String get extStillConflictedHint =>
      '병합 도구가 성공을 보고하지 않아 git이 파일을 미해결 상태로 두었습니다.';

  @override
  String get prefsOpenFilesWith => '파일 열기 프로그램';

  @override
  String get extEditorSystem => '시스템 기본값';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => '사용자 지정';

  @override
  String get extEditorCommandLabel => '편집기 명령';

  @override
  String get extEditorPlaceholders => '자동 입력:';

  @override
  String get extOpenIn => '다음에서 열기…';

  @override
  String extTooManyDiffTools(int count) {
    return 'diff 도구가 이미 $count개 열려 있습니다';
  }

  @override
  String get extTooManyDiffToolsHint => '다른 도구를 열려면 하나를 닫으세요.';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path이(가) 한쪽에서 삭제되었습니다';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      '병합 도구로는 해결할 수 없습니다. 여기서 한쪽을 유지하거나 파일을 삭제하세요.';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool이(가) 아직 열려 있을 수 있습니다';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio가 대기를 중단했습니다. 파일은 충돌 상태로 유지되며, 지금 도구에서 저장하는 내용은 스테이징되지 않습니다.';

  @override
  String get menuAddNote => '노트 추가…';

  @override
  String get menuEditNote => '노트 편집…';

  @override
  String get menuRemoveNote => '노트 제거';

  @override
  String get cdNote => '노트';

  @override
  String get cdNoteUnreadable => '노트를 읽을 수 없습니다';

  @override
  String get cdCopyNote => '노트 복사';

  @override
  String get noteAddTitle => '노트 추가';

  @override
  String get noteEditTitle => '노트 편집';

  @override
  String get noteHint =>
      '노트는 커밋을 변경하지 않고 커밋에 첨부됩니다. 비워서 저장하면 제거됩니다. 원격 메뉴에서 푸시하기 전까지 노트는 이 컴퓨터에만 있습니다.';

  @override
  String get sbPushNotes => '노트 푸시';

  @override
  String get sbFetchNotes => '노트 페치';

  @override
  String actSetNote(String sha) {
    return '$sha에 노트 저장';
  }

  @override
  String actRemoveNote(String sha) {
    return '$sha의 노트 제거';
  }

  @override
  String actPushNotes(String remote) {
    return '$remote에 노트 푸시';
  }

  @override
  String actFetchNotes(String remote) {
    return '$remote에서 노트 페치';
  }

  @override
  String actFetchPr(int number) {
    return '풀 리퀘스트 #$number 페치';
  }

  @override
  String actFetchMr(int number) {
    return '머지 리퀘스트 !$number 페치';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin에 없습니다. 삭제되었거나, origin이 요청을 연 리포지토리가 아닐 수 있습니다.';

  @override
  String get actPrMovedWhileOpening => '여는 동안 요청이 변경되었습니다. 다시 시도하세요.';

  @override
  String get actPrTargetUnusable => '요청의 대상 브랜치 이름을 git이 페치할 수 없습니다.';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return '요청의 대상인 $branch 브랜치가 origin에 없습니다.';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch이(가) 이미 최신 상태입니다';
  }

  @override
  String get actNoNotesToPush => '푸시할 노트 없음';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote에 노트가 없습니다';
  }

  @override
  String get mdViewSource => '소스';

  @override
  String get mdViewRendered => '미리 보기';

  @override
  String get mdRemoteImageBlocked => '원격 이미지는 불러오지 않습니다';

  @override
  String get mdSideAbsent => '이쪽에는 파일이 없습니다';

  @override
  String get mdCouldNotOpenLink => '브라우저에서 링크를 열 수 없습니다';

  @override
  String ntfOpFinished(String op) {
    return '$op 완료';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op 실패: $error';
  }

  @override
  String get ntfCloneFinished => '복제 완료';

  @override
  String ntfCloneFailed(String error) {
    return '복제 실패: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref 열림: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref 열림: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref 병합됨';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref 병합됨';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref 닫힘';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref 닫힘';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref이(가) 더 이상 열려 있지 않음';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref이(가) 더 이상 열려 있지 않음';
  }

  @override
  String ntfCiPassed(String branch) {
    return '$branch에서 CI 통과';
  }

  @override
  String ntfCiFailed(String branch) {
    return '$branch에서 CI 실패';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return '$branch에서 CI 통과 ($ref)';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return '$branch에서 CI 실패 ($ref)';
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
      other: 'PR $n개 열림',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'MR $n개 열림',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'PR $n개 닫힘',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'MR $n개 닫힘',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '커밋 $n개에서 CI 실패',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '커밋 $n개에서 CI 통과',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => '알림';

  @override
  String get ntfMaster => '데스크톱 알림';

  @override
  String get ntfEventLongOps => '오래 걸리는 작업 완료';

  @override
  String get ntfEventCi => 'CI 결과';

  @override
  String get ntfEventPullRequests => '풀 리퀘스트 변경';

  @override
  String get ntfLongOpThreshold => '다음 시간보다 오래 걸리는 작업 알림';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n초';
  }

  @override
  String get ntfForgeHelp =>
      'CI 및 풀 리퀘스트 알림은 리포지토리의 모든 열린 풀 리퀘스트와 현재 브랜치를 대상으로 합니다. Mergelio에 포커스가 없을 때 백그라운드에서 GitHub/GitLab을 확인하며, 알림이 켜진 열린 리포지토리에만 적용됩니다.';

  @override
  String get ntfRepoSection => '이 리포지토리의 알림';

  @override
  String get ntfRepoMasterOff =>
      '전역 설정에서 데스크톱 알림이 꺼져 있어, 켜기 전까지는 아무것도 표시되지 않습니다.';

  @override
  String ntfUseGlobal(String state) {
    return '전역 설정 사용 ($state)';
  }

  @override
  String get ntfOn => '켬';

  @override
  String get ntfOff => '끔';

  @override
  String get ntfNoForge => '이 리포지토리에 대한 포지 계정이 없어 CI 및 풀 리퀘스트 알림을 실행할 수 없습니다.';

  @override
  String get prefsTabNetwork => '네트워크';

  @override
  String get proxyTitle => '풀 리퀘스트 및 업데이트 확인용 프록시';

  @override
  String get proxyModeAuto => 'git과 동일';

  @override
  String get proxyModeManual => '수동';

  @override
  String get proxyModeOff => '프록시 없음';

  @override
  String get proxyUrlLabel => '프록시 URL';

  @override
  String get proxyStatusDirect => '현재: 직접 연결';

  @override
  String proxyStatusDirectFrom(String setting) {
    return '현재: 직접 연결, $setting에서 설정됨';
  }

  @override
  String proxyStatusVia(String address) {
    return '현재: $address 경유';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return '현재: $address 경유, $setting에서 설정됨';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting에 지정된 SOCKS 또는 https:// 프록시는 Mergelio 자체 요청에서 사용할 수 없으므로 직접 연결합니다.';
  }

  @override
  String get proxyAutoNote =>
      'git의 전역 또는 시스템 구성에 있는 http.proxy를 사용하고, 그다음 HTTPS_PROXY, http_proxy, ALL_PROXY 환경 변수를 사용하며, NO_PROXY에 나열된 호스트는 건너뜁니다. 한 리포지토리의 구성에 설정된 프록시는 해당 리포지토리의 git 명령에만 적용됩니다.';

  @override
  String get proxyGuiEnvNote =>
      'Finder나 Dock에서 연 앱은 셸 프로필에서 export한 변수를 볼 수 없습니다. 모든 실행 방식에 적용하려면 git의 http.proxy를 설정하세요.';

  @override
  String get proxyGitNote =>
      'git 자체 명령(fetch, pull, push, clone)은 항상 git의 구성을 따릅니다.';

  @override
  String get proxyManualNote => 'NO_PROXY에 나열된 호스트를 포함하여 모든 요청이 이 프록시를 거칩니다.';

  @override
  String proxyCredentialsDropped(String setting) {
    return '$setting의 사용자 이름과 암호를 보낼 수 없습니다. Mergelio에는 둘 다 필요하며, 둘 다 \';\'를 포함하지 않고 사용자 이름에 \':\'가 없어야 합니다. 이를 요구하는 프록시는 이 요청을 거부합니다.';
  }

  @override
  String get proxyForGit => 'git 명령에도 이 설정 사용';

  @override
  String get proxyForGitNote =>
      'https를 통한 fetch, pull, push, clone이 git 자체 프록시 구성 대신 이 설정을 사용합니다. git이 특정 URL에 대해 구성한 프록시는 여전히 우선하며, ssh 원격에는 영향을 주지 않습니다.';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version에서는 이 설정을 사용할 수 없습니다. git 2.31 이상이 필요하므로 git 명령은 자체 프록시 구성을 유지합니다.';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연결되며',
    );
    return '$repo에서 $remotes은(는) ssh로 $_temp0, 이 설정의 적용을 받지 않습니다. git은 ssh 트래픽을 서버로 직접 보냅니다.';
  }

  @override
  String get convTitle => '대화';

  @override
  String convTitleCount(int count) {
    return '대화 ($count)';
  }

  @override
  String get convCommentsTitle => '댓글';

  @override
  String convCommentsTitleCount(int count) {
    return '댓글 ($count)';
  }

  @override
  String get convEmpty => '아직 댓글이 없습니다.';

  @override
  String get convApproved => '승인함';

  @override
  String get convChangesRequested => '변경 요청함';

  @override
  String get convCommented => '댓글 작성함';

  @override
  String get convDismissed => '해제됨';

  @override
  String convApprovedBy(String names) {
    return '승인: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return '변경 요청: $names';
  }

  @override
  String get convOutdated => '오래됨';

  @override
  String get convResolved => '해결됨';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString까지의 토론이 표시됩니다. 나머지는 브라우저에서 여세요.';
  }

  @override
  String get convTruncatedUndated => '토론의 일부만 표시됩니다. 나머지는 브라우저에서 여세요.';

  @override
  String get convRefresh => '대화 새로 고침';

  @override
  String get fwComposerHint => '댓글 남기기';

  @override
  String get fwComment => '댓글';

  @override
  String get fwApprove => '승인';

  @override
  String get fwRequestChanges => '변경 요청';

  @override
  String get fwReply => '답글';

  @override
  String get fwReplyHint => '답글 작성';

  @override
  String get fwSend => '보내기';

  @override
  String get fwPosted => '댓글이 게시되었습니다';

  @override
  String get fwReplied => '답글이 게시되었습니다';

  @override
  String get fwApprovedDone => '승인됨';

  @override
  String get fwChangesRequestedDone => '변경 요청됨';

  @override
  String fwFailed(String forge) {
    return '$forge에 게시할 수 없습니다';
  }

  @override
  String get fwBlockedOff =>
      '포지 작업이 꺼져 있습니다. 여기서 댓글을 달고 리뷰하려면 환경설정 → 자격 증명에서 켜세요.';

  @override
  String fwBlockedNoToken(String forge) {
    return '여기서 댓글을 달고 리뷰하려면 환경설정 → 자격 증명에서 $forge 토큰을 추가하세요.';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return '이 토큰은 읽기만 가능합니다. 댓글과 리뷰에는 “$scope” 범위가 필요합니다.';
  }

  @override
  String get fwBlockedNoForge => '이 리포지토리는 Mergelio가 쓸 수 있는 포지에 있지 않습니다.';

  @override
  String get fwCheckingAccess => '이 토큰의 권한 확인 중…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge에서 거부했습니다: 이 토큰 또는 계정은 여기서 해당 작업을 할 수 없습니다.';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge에서 거절했습니다: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge에서 변경을 거절했습니다.';
  }

  @override
  String get pfForgeWrites => '포지 작업 허용';

  @override
  String get pfForgeWritesBody =>
      'Mergelio가 토큰으로 풀 리퀘스트와 머지 리퀘스트를 만들고, 댓글과 답글을 달고, 리뷰를 제출하고, 병합하거나 닫거나 다시 열고, 실패한 CI를 다시 실행하고, 이슈를 만들고 댓글을 달고 닫고 다시 열고 레이블을 지정할 수 있게 합니다. 모두 직접 클릭할 때만 실행됩니다. 끄면 Mergelio는 포지에서 읽기만 합니다.';

  @override
  String get fwMaybeSent =>
      '제때 응답이 없습니다 — 그래도 게시되었을 수 있습니다. 다시 보내기 전에 대화를 확인하세요.';

  @override
  String fwApprovedCommentFailed(String reason) {
    return '댓글이 게시되지 않았습니다: $reason';
  }

  @override
  String get fwMerge => '병합…';

  @override
  String fwMergeTitle(String label, String target) {
    return '$label을(를) $target에 병합하시겠습니까?';
  }

  @override
  String get fwMergeMethodMerge => '병합 커밋 만들기';

  @override
  String get fwMergeMethodSquash => '스쿼시 후 병합';

  @override
  String get fwMergeMethodRebase => '리베이스 후 병합';

  @override
  String get fwMergeConfirm => '병합';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge에서 병합을 수행합니다 — Mergelio는 로컬에서 아무것도 커밋하지 않습니다. 여기서 확인하려면 이후에 페치하세요. Mergelio에서는 실행 취소할 수 없습니다.';
  }

  @override
  String get fwMergedDone => '병합됨';

  @override
  String get fwMergeHeadMoved =>
      '이 리뷰를 연 이후 새 커밋이 푸시되었습니다. 확인한 내용을 병합하려면 리뷰를 다시 여세요.';

  @override
  String get fwMergeNoMethod => '이 리포지토리는 Mergelio가 사용할 수 있는 병합 방식을 허용하지 않습니다.';

  @override
  String get fwClose => '닫기';

  @override
  String get fwReopen => '다시 열기';

  @override
  String get fwClosedDone => '닫힘';

  @override
  String get fwReopenedDone => '다시 열림';

  @override
  String get fwRerun => '실패한 항목 다시 실행';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실패한 실행 $count개를 다시 실행 중',
      one: '실패한 실행 1개를 다시 실행 중',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return '$forge에서 다시 실행할 수 있는 실패한 실행이 없습니다';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개를 다시 실행할 수 없습니다',
      one: '1개를 다시 실행할 수 없습니다',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge에서 이 요청의 diff가 달라졌습니다. 현재 내용에 댓글을 달려면 리뷰를 다시 여세요.';
  }

  @override
  String rcCommentOnLine(int line) {
    return '$line행에 댓글';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return '$start–$end행에 댓글';
  }

  @override
  String get rcCommentThisLine => '이 줄에 댓글';

  @override
  String get rcCommentHint => '이 줄에 댓글 달기';

  @override
  String get rcAddToReview => '리뷰에 추가';

  @override
  String get rcSave => '저장';

  @override
  String get rcEdit => '편집';

  @override
  String get rcDelete => '삭제';

  @override
  String get rcPending => '대기 중';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대기 중인 댓글 $count개',
      one: '대기 중인 댓글 1개',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => '리뷰 제출…';

  @override
  String get rcDiscard => '버리기';

  @override
  String get rcDiscardTitle => '대기 중인 댓글을 버리시겠습니까?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작성한 댓글 $count개가 사라집니다.',
      one: '작성한 댓글이 사라집니다.',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      '이 요청의 다른 버전에서 작성되어 더 이상 보낼 수 없습니다. 필요한 내용을 복사한 후 버리세요.';

  @override
  String rcSubmitTitle(String label) {
    return '$label 리뷰';
  }

  @override
  String get rcSummaryHint => '요약 (선택 사항)';

  @override
  String get rcSummaryNeeded => '변경을 요청하려면 요약이 필요합니다.';

  @override
  String get rcSubmit => '제출';

  @override
  String get rcSubmitted => '리뷰가 제출되었습니다';

  @override
  String get rcDropTitle => '작성 중인 댓글을 버리시겠습니까?';

  @override
  String get rcDropBody => '작성한 내용이 사라집니다.';

  @override
  String fwErrDraftsPending(String forge) {
    return '$forge에 이 요청에 대한 게시되지 않은 초안 댓글이 있습니다. 먼저 해당 위치에서 게시하거나 삭제하세요 — 이 리뷰를 보내면 함께 게시됩니다.';
  }

  @override
  String get rcSubmitDropTitle => '작성 중인 댓글 없이 제출하시겠습니까?';

  @override
  String get rcSubmitDropBody =>
      '아직 리뷰에 포함되지 않아 사라집니다. 다른 댓글과 함께 보내려면 먼저 추가하거나 저장하세요.';

  @override
  String get rcSubmitDropConfirm => '댓글 없이 제출';

  @override
  String rcWhyTwoDot(String mode) {
    return '줄 댓글은 요청 자체의 diff를 보여 주는 “$mode” 보기에서 작성합니다.';
  }

  @override
  String get cprTitlePr => '풀 리퀘스트 만들기';

  @override
  String get cprTitleMr => '머지 리퀘스트 만들기';

  @override
  String get cprTitleLabel => '제목';

  @override
  String get cprDescriptionLabel => '설명';

  @override
  String get cprTargetHint => '대상 브랜치';

  @override
  String get cprDraft => '초안으로 만들기';

  @override
  String cprPublishNote(String branch) {
    return '$branch이(가) 아직 origin에 없습니다. 먼저 푸시되고 이를 추적하도록 설정됩니다.';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '먼저 새 커밋 $count개 푸시',
      one: '먼저 새 커밋 1개 푸시',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => '만들기';

  @override
  String get cprPushAndCreate => '푸시 후 만들기';

  @override
  String get cprOpenInBrowser => '브라우저에서 열기';

  @override
  String cprCreatedPr(int number) {
    return '풀 리퀘스트 #$number이(가) 생성되었습니다';
  }

  @override
  String cprCreatedMr(int number) {
    return '머지 리퀘스트 !$number이(가) 생성되었습니다';
  }

  @override
  String get cprOpenReview => '리뷰';

  @override
  String get cprMaybeCreatedPr =>
      '제때 응답이 없습니다 — 그래도 생성되었을 수 있습니다. 다시 만들기 전에 풀 리퀘스트를 확인하세요.';

  @override
  String get cprMaybeCreatedMr =>
      '제때 응답이 없습니다 — 그래도 생성되었을 수 있습니다. 다시 만들기 전에 머지 리퀘스트를 확인하세요.';

  @override
  String actPushBranch(String branch) {
    return '$branch 푸시';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'origin에 아직 $branch의 커밋 $count개가 없습니다 — 요청 페이지에는 origin에 있는 내용만 표시됩니다',
      one: 'origin에 아직 $branch의 커밋 1개가 없습니다 — 요청 페이지에는 origin에 있는 내용만 표시됩니다',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => '푸시';

  @override
  String cprAccessUnknown(String forge) {
    return '$forge 토큰의 권한을 확인할 수 없어 대신 요청 페이지를 열었습니다';
  }

  @override
  String get cprOpenedInBrowser => '브라우저에서 열었습니다';

  @override
  String get cprHintOffPr =>
      'Mergelio에서 풀 리퀘스트를 만들려면 환경설정 → 자격 증명에서 “포지 작업 허용”을 켜세요.';

  @override
  String get cprHintOffMr =>
      'Mergelio에서 머지 리퀘스트를 만들려면 환경설정 → 자격 증명에서 “포지 작업 허용”을 켜세요.';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Mergelio에서 풀 리퀘스트를 만들려면 환경설정 → 자격 증명에서 $forge 토큰을 추가하세요.';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Mergelio에서 머지 리퀘스트를 만들려면 환경설정 → 자격 증명에서 $forge 토큰을 추가하세요.';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return '이 토큰은 읽기만 가능합니다. Mergelio에서 풀 리퀘스트를 만들려면 “$scope” 범위가 필요합니다.';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return '이 토큰은 읽기만 가능합니다. Mergelio에서 머지 리퀘스트를 만들려면 “$scope” 범위가 필요합니다.';
  }

  @override
  String get ixClose => '이슈 닫기';

  @override
  String get ixReopen => '이슈 다시 열기';

  @override
  String get ixClosedDone => '이슈가 닫혔습니다';

  @override
  String get ixReopenedDone => '이슈가 다시 열렸습니다';

  @override
  String get ixLabels => '레이블…';

  @override
  String ixLabelsTitle(int number) {
    return '#$number의 레이블';
  }

  @override
  String get ixLabelsNone => '이 리포지토리에는 아직 레이블이 없습니다. 레이블은 포지에서 만듭니다.';

  @override
  String get ixLabelsSave => '저장';

  @override
  String get ixLabelsDone => '레이블이 업데이트되었습니다';

  @override
  String get ixNew => '새 이슈';

  @override
  String ixCreated(int number) {
    return '이슈 #$number이(가) 생성되었습니다';
  }

  @override
  String get ixOpenIssue => '열기';

  @override
  String get ixMaybeCreated =>
      '제때 응답이 없습니다 — 그래도 생성되었을 수 있습니다. 다시 만들기 전에 이슈를 확인하세요.';

  @override
  String ixAccessUnknown(String forge) {
    return '$forge 토큰의 권한을 확인할 수 없어 대신 새 이슈 페이지를 열었습니다';
  }

  @override
  String get ixHintOff => 'Mergelio에서 이슈를 만들려면 환경설정 → 자격 증명에서 “포지 작업 허용”을 켜세요.';

  @override
  String ixHintNoToken(String forge) {
    return 'Mergelio에서 이슈를 만들려면 환경설정 → 자격 증명에서 $forge 토큰을 추가하세요.';
  }

  @override
  String ixHintReadOnly(String scope) {
    return '이 토큰은 읽기만 가능합니다. Mergelio에서 이슈를 만들려면 “$scope” 범위가 필요합니다.';
  }

  @override
  String get forgeCouldNotOpenNewIssue => '브라우저에서 새 이슈 페이지를 열 수 없습니다';

  @override
  String get prefsTabAi => 'AI';

  @override
  String get aiOllamaTitle => '로컬 모델 (Ollama)';

  @override
  String get aiOllamaEnable => '로컬 Ollama 모델 사용';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio는 아래 주소의 Ollama 서버와만 통신합니다. 이 옵션이 꺼져 있으면 아무 곳에도 연결하지 않습니다.';

  @override
  String get aiOllamaAddress => '서버 주소';

  @override
  String get aiOllamaAddressInvalid =>
      '사용자 이름이나 암호 없이 http:// 또는 https:// 주소를 입력하세요(예: http://localhost:11434)';

  @override
  String get aiOllamaChecking => '확인 중…';

  @override
  String aiOllamaConnected(String version) {
    return '연결됨 — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return '$address에서 Ollama가 실행되고 있지 않습니다';
  }

  @override
  String get aiOllamaNotOllama => '이 주소에서 응답이 있었지만 Ollama가 아닙니다';

  @override
  String aiOllamaHttpError(int code) {
    return '서버가 HTTP $code(으)로 응답했습니다. Ollama가 프록시 뒤에 있다면 요청을 통과시키는지 확인하세요.';
  }

  @override
  String get aiOllamaRefresh => '다시 확인';

  @override
  String get aiOllamaModel => '모델';

  @override
  String get aiOllamaNoModels =>
      '아직 다운로드한 모델이 없습니다. 터미널에서 “ollama pull <model>”을 실행한 후 다시 확인하세요.';

  @override
  String get aiOllamaModelsFailed => '다운로드한 모델 목록을 가져올 수 없습니다';

  @override
  String get aiOllamaModelNone => '모델 선택';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model이(가) 더 이상 이 서버에 다운로드되어 있지 않습니다';
  }

  @override
  String get aiGenButton => 'AI로 메시지 작성';

  @override
  String get aiGenTitle => '커밋 메시지 작성 중';

  @override
  String aiGenWorking(String model) {
    return '$model이(가) 메시지를 작성하는 중…';
  }

  @override
  String aiGenRemote(String host) {
    return '이를 위해 변경 사항이 $host(으)로 전송됩니다.';
  }

  @override
  String aiGenFailed(String reason) {
    return '메시지가 작성되지 않았습니다: $reason';
  }

  @override
  String get aiGenNothing => '모델의 응답에 메시지가 없었습니다';

  @override
  String get aiGenOwnTitle => '직접 메시지 작성';

  @override
  String get aiGenOwnHint => '스쿼시된 커밋을 합쳐 git이 만든 메시지입니다. 변경하거나 그대로 유지하세요.';

  @override
  String get aiGenKeep => 'git 메시지 유지';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return '스쿼시된 커밋 $count개 중 $index번째: $subject';
  }

  @override
  String get rbAiSquash => 'AI로 스쿼시된 커밋 메시지 작성';

  @override
  String rbAiSquashHint(String model) {
    return '리베이스가 끝나면 $model이(가) 스쿼시로 만들어진 각 커밋의 새 메시지를 작성합니다. 취소하고 직접 작성할 수도 있습니다.';
  }

  @override
  String get aiMergeButton => 'AI로 병합 제안';

  @override
  String get aiMergeAll => 'AI로 모두 제안';

  @override
  String get aiMergeTitle => '충돌 병합 중';

  @override
  String aiMergeWorking(String model) {
    return '$model이(가) 충돌을 병합하는 중…';
  }

  @override
  String get aiMergeSuggestion =>
      'AI 제안 — 확인한 후 사용하거나 수정하세요. 직접 적용하기 전까지는 아무것도 해결되지 않습니다.';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return '$path의 충돌 $count개 중 $index번째';
  }

  @override
  String get mergeLineByLine =>
      '각 줄이 한쪽에서만 변경되었으므로 베이스에서 줄 단위로 병합했습니다. 확인한 후 사용하세요.';

  @override
  String get aiMergeReplaceTitle => '편집 내용을 교체하시겠습니까?';

  @override
  String get aiMergeReplaceBody => '이 충돌의 결과에 직접 변경한 내용이 있습니다. 새 제안으로 교체됩니다.';

  @override
  String get aiMergeReplace => '교체';

  @override
  String get insTitle => '저장소 통계';

  @override
  String get insPaletteOpen => '저장소 통계…';

  @override
  String get insPeriodAll => '전체 기록';

  @override
  String get insPeriodYear => '최근 12개월';

  @override
  String get insPeriodQuarter => '최근 90일';

  @override
  String get insPeriodMonth => '최근 30일';

  @override
  String get insStatCommits => '커밋';

  @override
  String get insStatContributors => '기여자';

  @override
  String get insStatLines => '변경된 줄';

  @override
  String get insStatFiles => '변경된 파일';

  @override
  String get insActivity => '커밋 활동';

  @override
  String get insPerWeek => '주별';

  @override
  String get insPerMonth => '월별';

  @override
  String get insPerYear => '연별';

  @override
  String get insLoadFailed => '기록을 읽을 수 없습니다.';

  @override
  String get insRetry => '다시 시도';

  @override
  String insWeekOf(String date) {
    return '$date 주';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => '기여자';

  @override
  String get insFiles => '가장 많이 변경된 파일';

  @override
  String insShowAll(int count) {
    return '모두 보기 ($count)';
  }

  @override
  String get insShowFewer => '간단히 보기';

  @override
  String get insOnlyAuthor => '이 사람의 작업만 보기';

  @override
  String get insShowEveryone => '모두 보기';

  @override
  String get insEmpty => '이 기간에는 커밋이 없습니다.';

  @override
  String get insFootnote =>
      '병합 커밋은 세지 않습니다. 날짜는 각 변경이 작성된 시점(작성자 날짜)입니다. 이름은 저장소의 .mailmap을 따릅니다.';

  @override
  String insTruncated(String count) {
    return '최근 커밋 $count개만 셉니다.';
  }
}
