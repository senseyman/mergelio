// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Mergelio';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get close => 'बंद करें';

  @override
  String get apply => 'लागू करें';

  @override
  String get import => 'इम्पोर्ट करें';

  @override
  String get export => 'एक्सपोर्ट करें';

  @override
  String get tooltipTerminal => 'टर्मिनल (⌘`)';

  @override
  String get tooltipSearch => 'खोजें (⌘F)';

  @override
  String get tooltipPalette => 'कमांड पैलेट (⌘K)';

  @override
  String get tooltipPreferences => 'प्राथमिकताएँ (⌘,)';

  @override
  String get tooltipProfiles => 'प्रोफ़ाइलें';

  @override
  String get tooltipProjectFiles => 'प्रोजेक्ट फ़ाइलें';

  @override
  String get tooltipHistory => 'इतिहास';

  @override
  String get opFetch => 'फ़ेच';

  @override
  String get opPull => 'पुल';

  @override
  String get opPullRebase => 'पुल (रीबेस)';

  @override
  String get opPush => 'पुश';

  @override
  String get opPushOrigin => 'origin पर पुश करें';

  @override
  String get opForcePush => 'फ़ोर्स-पुश (with lease)';

  @override
  String get opPushOptions => 'पुश…';

  @override
  String get welcomeOpen => 'खोलें';

  @override
  String get welcomeRecents => 'हाल की रिपॉज़िटरी';

  @override
  String get welcomeNoRecents => 'अभी तक कोई हाल की रिपॉज़िटरी नहीं';

  @override
  String get prefsTitle => 'प्राथमिकताएँ';

  @override
  String get prefsTabGeneral => 'सामान्य';

  @override
  String get prefsTabAppearance => 'रूप-रंग';

  @override
  String get prefsTabShortcuts => 'शॉर्टकट';

  @override
  String get prefsTabCredentials => 'क्रेडेंशियल';

  @override
  String get prefsAutoFetch => 'ऑटो-फ़ेच';

  @override
  String get prefsFetchNotesWithFetch => 'हर फ़ेच के साथ नोट्स भी फ़ेच करें';

  @override
  String get prefsAutoFetchInterval => 'ऑटो-फ़ेच अंतराल';

  @override
  String get prefsConfirmDestructive => 'विनाशकारी कार्यों की पुष्टि करें';

  @override
  String get prefsRestoreTabs => 'लॉन्च पर टैब पुनर्स्थापित करें';

  @override
  String get prefsZoom => 'ज़ूम';

  @override
  String get prefsGroupStyle => 'ग्रुप स्विचर';

  @override
  String get prefsPullStrategy => 'पुल रणनीति';

  @override
  String get prefsPullAutostash => 'पुल पर ऑटो-स्टैश';

  @override
  String get prefsDateFormat => 'तारीख़ का फ़ॉर्मेट';

  @override
  String get prefsGraphColumns => 'ग्राफ़ कॉलम';

  @override
  String get prefsCompactRows => 'कॉम्पैक्ट पंक्तियाँ';

  @override
  String get prefsLanguage => 'भाषा';

  @override
  String get prefsTheme => 'थीम';

  @override
  String get prefsAccent => 'एक्सेंट';

  @override
  String get prefsBranchColours => 'ब्रांच के रंग';

  @override
  String get prefsResetColours => 'रंग रीसेट करें';

  @override
  String get prefsSavedThemes => 'सहेजी गई थीम';

  @override
  String get prefsSaveCurrent => 'मौजूदा सहेजें…';

  @override
  String get strategyMerge => 'मर्ज';

  @override
  String get strategyRebase => 'रीबेस';

  @override
  String get dateMedium => 'मध्यम';

  @override
  String get dateIso => 'ISO';

  @override
  String get dateShort => 'छोटा';

  @override
  String get prefsClockFormat => 'घड़ी';

  @override
  String get clock24 => '24-घंटे';

  @override
  String get clock12 => '12-घंटे';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get languageSystem => 'सिस्टम';

  @override
  String get graphHistory => 'इतिहास';

  @override
  String get graphLoadingOlder => 'पुराने कमिट लोड हो रहे हैं…';

  @override
  String get graphCompact => 'कॉम्पैक्ट';

  @override
  String get filterHideMerges => 'मर्ज छिपाएँ';

  @override
  String get filterHideTags => 'टैग छिपाएँ';

  @override
  String get filterContentRegex => 'Regex';

  @override
  String get searchContentHint => 'डिफ़ में…';

  @override
  String get searchContentHelp => 'वे कमिट जिन्होंने यह टेक्स्ट जोड़ा या हटाया';

  @override
  String get searchContentRegexHelp =>
      'वे कमिट जिनमें जोड़ी या हटाई गई कोई पंक्ति इस रेगुलर एक्सप्रेशन से मेल खाती है';

  @override
  String get searchRunning => 'खोज जारी है…';

  @override
  String get searchNoMatches => 'कोई मिलान नहीं';

  @override
  String get searchAuthorHelp => 'नाम या ईमेल, पूरे इतिहास में खोजा जाता है';

  @override
  String searchOlderMatchesHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पुराने इतिहास में $count और मिलान तक — और लोड करें',
      one: 'पुराने इतिहास में $count और मिलान तक — और लोड करें',
    );
    return '$_temp0';
  }

  @override
  String get filterDate => 'तारीख़';

  @override
  String get filterDateHelp => 'कमिट लिखे जाने की तारीख़ से फ़िल्टर करें';

  @override
  String get filterDateAny => 'कोई भी समय';

  @override
  String get filterDateWeek => 'पिछले 7 दिन';

  @override
  String get filterDateMonth => 'पिछले 30 दिन';

  @override
  String get filterDateYear => 'पिछले 12 महीने';

  @override
  String get filterDateCustom => 'कस्टम अवधि…';

  @override
  String filterDateSince(String date) {
    return '$date से';
  }

  @override
  String filterDateUntil(String date) {
    return '$date तक';
  }

  @override
  String get menuCheckout => 'यह कमिट चेकआउट करें';

  @override
  String get menuCreateBranch => 'यहाँ ब्रांच बनाएँ';

  @override
  String get menuCreateTag => 'यहाँ टैग बनाएँ';

  @override
  String get menuCherryPick => 'Cherry-pick';

  @override
  String get menuRevert => 'रिवर्ट करें';

  @override
  String get menuRebaseHere => 'यहाँ तक रीबेस करें…';

  @override
  String get menuCreateFixup => 'इस कमिट के लिए fixup तैयार करें';

  @override
  String get menuResetMixed => 'यहाँ रीसेट करें (--mixed)';

  @override
  String get menuResetHard => 'यहाँ रीसेट करें (--hard)';

  @override
  String get menuEditMessage => 'मैसेज संपादित करें…';

  @override
  String get menuSplitCommit => 'कमिट विभाजित करें…';

  @override
  String get menuCopySummary => 'सारांश कॉपी करें';

  @override
  String get menuCopyDescription => 'विवरण कॉपी करें';

  @override
  String get menuCopyMessage => 'मैसेज कॉपी करें';

  @override
  String get menuCopySha => 'SHA कॉपी करें';

  @override
  String get menuMarkCompare => 'तुलना के लिए चिह्नित करें';

  @override
  String get menuClearCompareMark => 'तुलना का चिह्न हटाएँ';

  @override
  String menuCompareWith(String ref) {
    return '$ref से तुलना करें';
  }

  @override
  String get rewordTitle => 'कमिट मैसेज संपादित करें';

  @override
  String get commitMessageUnreadable => 'इस कमिट का मैसेज पढ़ा नहीं जा सका';

  @override
  String get rewordPushedTitle => 'पुश किया गया कमिट दोबारा लिखें?';

  @override
  String rewordPushedBody(String branches) {
    return 'यह कमिट पहले से $branches पर है। इसका मैसेज बदलने से इतिहास दोबारा लिखा जाता है, इसलिए ब्रांच को फ़ोर्स पुश की ज़रूरत होगी और जिसने भी इसे पुल किया है उसे रीसेट करना होगा।';
  }

  @override
  String get rewordPushedConfirm => 'फिर भी दोबारा लिखें';

  @override
  String splitPushedBody(String branches) {
    return 'यह कमिट पहले से $branches पर है। इसे विभाजित करने से इतिहास दोबारा लिखा जाता है, इसलिए ब्रांच को फ़ोर्स पुश की ज़रूरत होगी और जिसने भी इसे पुल किया है उसे रीसेट करना होगा।';
  }

  @override
  String get mergeResolveConflicts => 'कॉन्फ़्लिक्ट सुलझाएँ';

  @override
  String get mergeRebase => 'रीबेस';

  @override
  String mergeCherryPick(String sha) {
    return 'Cherry-pick $sha';
  }

  @override
  String mergeRevert(String sha) {
    return '$sha रिवर्ट करें';
  }

  @override
  String mergeInto(String branch, String into) {
    return '$branch → $into मर्ज करें';
  }

  @override
  String mergeBranch(String branch) {
    return '$branch मर्ज करें';
  }

  @override
  String mergeResolvedCount(int resolved, int total) {
    return '$resolved / $total सुलझाए गए';
  }

  @override
  String get mergeNextUnresolved => 'अगला अनसुलझा';

  @override
  String get mergeAbort => 'निरस्त करें';

  @override
  String get mergeResolve => 'सुलझाएँ';

  @override
  String a11yCommitRow(String sha, String author, String message) {
    return '$author द्वारा कमिट $sha: $message';
  }

  @override
  String get a11yWorkingChanges => 'वर्किंग ट्री के बदलाव';

  @override
  String get a11yCommitGraph => 'कमिट इतिहास ग्राफ़';

  @override
  String get shellAddRepository => 'रिपॉज़िटरी जोड़ें';

  @override
  String get shellOpenRepoMenu => 'खोलें…';

  @override
  String get shellCloneRepoMenu => 'क्लोन करें…';

  @override
  String get shellCreateRepoMenu => 'बनाएँ…';

  @override
  String get shellOpenRecentMenu => 'हाल का खोलें';

  @override
  String get shellRepoGroup => 'रिपॉज़िटरी ग्रुप';

  @override
  String get shellAllGroups => 'सभी';

  @override
  String get shellNewGroup => 'नया ग्रुप';

  @override
  String get shellNewGroupMenu => 'नया ग्रुप…';

  @override
  String get shellGroupName => 'ग्रुप का नाम';

  @override
  String get shellRenameGroup => 'ग्रुप का नाम बदलें';

  @override
  String get shellRenameMenu => 'नाम बदलें…';

  @override
  String get shellRenameGroupMenu => 'ग्रुप का नाम बदलें…';

  @override
  String get shellDeleteGroupTitle => 'ग्रुप हटाएँ?';

  @override
  String get shellDeleteGroupMenu => 'ग्रुप हटाएँ…';

  @override
  String shellDeleteGroupBody(String name) {
    return '\"$name\" स्विचर से हटा दिया जाएगा। इसमें मौजूद रिपॉज़िटरी बिना ग्रुप के खुली रहेंगी।';
  }

  @override
  String get shellCloseTab => 'टैब बंद करें';

  @override
  String get shellCloseOthers => 'अन्य बंद करें';

  @override
  String shellRemoveFromGroup(String name) {
    return '$name से निकालें';
  }

  @override
  String shellMoveToGroup(String name) {
    return '$name में ले जाएँ';
  }

  @override
  String get tabWorktree => 'वर्कट्री';

  @override
  String tabWorktreeOf(String parent) {
    return '$parent का वर्कट्री';
  }

  @override
  String get wtAdd => 'वर्कट्री जोड़ें';

  @override
  String get wtLocation => 'स्थान';

  @override
  String get wtBrowse => 'ब्राउज़ करें…';

  @override
  String get wtNewBranch => 'नई ब्रांच';

  @override
  String get wtFrom => 'से';

  @override
  String get wtExistingBranch => 'मौजूदा ब्रांच';

  @override
  String get wtDetachedAt => 'यहाँ डिटैच्ड';

  @override
  String wtHeldBy(String name) {
    return '— $name में';
  }

  @override
  String get wtBranchExists => 'यह ब्रांच पहले से मौजूद है';

  @override
  String get wtDirNotEmpty => 'यह डायरेक्टरी खाली नहीं है';

  @override
  String get wtSubmodulesNote =>
      'नए वर्कट्री में सबमॉड्यूल चेकआउट नहीं होते; उन्हें वहाँ ख़ुद इनिशियलाइज़ करें।';

  @override
  String get wtOpenInNewTab => 'नए टैब में खोलें';

  @override
  String get wtRemoveTitle => 'वर्कट्री निकालें?';

  @override
  String wtCheckedOutBranch(String branch) {
    return 'चेकआउट: $branch';
  }

  @override
  String get wtDirDeleted => 'डायरेक्टरी हटा दी जाएगी।';

  @override
  String get wtRemove => 'निकालें';

  @override
  String get wtHasChangesTitle => 'वर्कट्री में बदलाव हैं';

  @override
  String get wtForcingDiscards => 'फ़ोर्स करने से वे बदलाव त्याग दिए जाएँगे।';

  @override
  String get wtForceRemove => 'फ़ोर्स से निकालें';

  @override
  String get wtMoveTitle => 'वर्कट्री ले जाएँ';

  @override
  String get wtAlreadyThere => 'यह पहले से वहीं है';

  @override
  String wtNewLocationFor(String name) {
    return '$name के लिए नया स्थान';
  }

  @override
  String get wtMove => 'ले जाएँ';

  @override
  String get wtAlreadyCheckedOut => 'पहले से चेकआउट है';

  @override
  String wtCheckedOutInWorktreeAt(String branch) {
    return '$branch इस स्थान के वर्कट्री में चेकआउट है';
  }

  @override
  String get wtTwoPlacesWarning =>
      'फिर भी चेकआउट करने से ब्रांच एक साथ दो जगह होगी; एक में किए गए कमिट दूसरे को पीछे छोड़ देंगे।';

  @override
  String get wtCheckoutAnyway => 'फिर भी चेकआउट करें';

  @override
  String get wtOpenWorktree => 'वर्कट्री खोलें';

  @override
  String get wtPruneTitle => 'पुराने वर्कट्री प्रून करें';

  @override
  String get wtNothingToPrune => 'प्रून करने को कुछ नहीं।';

  @override
  String get wtEntriesWillBeRemoved => 'ये एंट्री निकाल दी जाएँगी:';

  @override
  String get wtPrune => 'प्रून करें';

  @override
  String get sbRepository => 'रिपॉज़िटरी';

  @override
  String get sbCollapse => 'संक्षिप्त करें';

  @override
  String get sbCouldNotRead => 'रिपॉज़िटरी पढ़ी नहीं जा सकी';

  @override
  String get sbRetry => 'फिर से कोशिश करें';

  @override
  String get sbBranches => 'ब्रांच';

  @override
  String get sbNoBranches => 'कोई ब्रांच नहीं';

  @override
  String get sbRemotes => 'रिमोट';

  @override
  String get sbNoRemotes => 'कोई रिमोट नहीं';

  @override
  String get sbTags => 'टैग';

  @override
  String get sbNoTags => 'कोई टैग नहीं';

  @override
  String get sbStashes => 'स्टैश';

  @override
  String get sbNoStashes => 'कोई स्टैश नहीं';

  @override
  String get sbReflog => 'Reflog';

  @override
  String get sbNoReflog => 'कोई reflog एंट्री नहीं';

  @override
  String get sbCopySha => 'SHA कॉपी करें';

  @override
  String get sbReflogFailed => 'reflog पढ़ा नहीं जा सका';

  @override
  String sbReflogTruncated(int count) {
    return 'पहली $count एंट्री दिखाई जा रही हैं';
  }

  @override
  String sbReflogDetachTitle(String sha) {
    return '$sha चेकआउट करें?';
  }

  @override
  String get sbReflogDetachBody =>
      'HEAD इस कमिट पर डिटैच्ड रहेगा। कोई ब्रांच नहीं हिलती, इसलिए आप कभी भी उस ब्रांच पर लौट सकते हैं जिस पर आप थे।';

  @override
  String get sbReflogDetach => 'चेकआउट करें';

  @override
  String get sbReflogFilter => 'एंट्री फ़िल्टर करें';

  @override
  String get sbReflogNoMatches => 'कोई मेल खाती एंट्री नहीं';

  @override
  String get sbBranchFilter => 'ब्रांच फ़िल्टर करें';

  @override
  String get sbBranchNoMatches => 'कोई मेल खाती ब्रांच नहीं';

  @override
  String get sbClearFilter => 'फ़िल्टर साफ़ करें';

  @override
  String get grfHide => 'ग्राफ़ में छिपाएँ';

  @override
  String get grfShow => 'ग्राफ़ में दिखाएँ';

  @override
  String get grfSolo => 'ग्राफ़ में सिर्फ़ यही';

  @override
  String get grfUnsolo => 'सिर्फ़ यही दिखाना बंद करें';

  @override
  String get grfHiddenMark => 'ग्राफ़ में छिपी हुई';

  @override
  String get grfSoloMark => 'ग्राफ़ में सिर्फ़ यही दिख रही है';

  @override
  String grfBarSolo(String names) {
    return 'ग्राफ़ में सिर्फ़ $names दिख रही हैं';
  }

  @override
  String grfBarHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ब्रांच ग्राफ़ से छिपी हैं',
      one: '$count ब्रांच ग्राफ़ से छिपी है',
    );
    return '$_temp0';
  }

  @override
  String get grfShowAll => 'सभी दिखाएँ';

  @override
  String get sbSubmodules => 'सबमॉड्यूल';

  @override
  String get sbNoSubmodules => 'कोई सबमॉड्यूल नहीं';

  @override
  String get sbAddRemoteRow => 'रिमोट जोड़ें…';

  @override
  String get sbAddRemoteTitle => 'रिमोट जोड़ें';

  @override
  String get sbAdd => 'जोड़ें';

  @override
  String get sbAddSubmoduleRow => 'सबमॉड्यूल जोड़ें…';

  @override
  String get sbPop => 'पॉप करें';

  @override
  String get sbInit => 'इनिट';

  @override
  String get sbUpdate => 'अपडेट करें';

  @override
  String get sbUpdateToRemote => 'रिमोट तक अपडेट करें';

  @override
  String get sbSync => 'सिंक करें';

  @override
  String get sbDeinit => 'डीइनिट';

  @override
  String get sbReset => 'रीसेट करें';

  @override
  String sbResetToUpstreamTitle(String branch, String upstream) {
    return '$branch को $upstream पर रीसेट करें?';
  }

  @override
  String sbResetUnpushedBody(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch पर $count अनपुश्ड कमिट हटा दिए जाएँगे। इसे पूर्ववत किया जा सकता है।',
      one:
          '$branch पर $count अनपुश्ड कमिट हटा दिया जाएगा। इसे पूर्ववत किया जा सकता है।',
    );
    return '$_temp0';
  }

  @override
  String sbResetMovedBody(String branch, String upstream) {
    return '$branch को $upstream पर ले जाया जाएगा। इसे पूर्ववत किया जा सकता है।';
  }

  @override
  String get sbCheckout => 'चेकआउट करें';

  @override
  String get sbMergeIntoCurrent => 'मौजूदा में मर्ज करें';

  @override
  String get sbRebaseOntoCurrent => 'मौजूदा पर रीबेस करें';

  @override
  String get sbCompareWithCurrent => 'मौजूदा से तुलना करें';

  @override
  String get sbSetUpstreamItem => 'अपस्ट्रीम सेट करें…';

  @override
  String sbSetUpstreamTitle(String branch) {
    return '$branch के लिए अपस्ट्रीम सेट करें';
  }

  @override
  String sbSetUpstreamHint(String branch) {
    return 'जैसे origin/$branch';
  }

  @override
  String get sbResetToRemote => 'रिमोट पर रीसेट करें…';

  @override
  String get sbRenameItem => 'नाम बदलें…';

  @override
  String get sbRenameBranchTitle => 'ब्रांच का नाम बदलें';

  @override
  String get sbDeleteBranch => 'ब्रांच हटाएँ';

  @override
  String sbDeleteBranchTitle(String branch) {
    return '$branch हटाएँ?';
  }

  @override
  String get sbDeleteBranchBody =>
      'ब्रांच का ref हटा दिया जाएगा। इसे पूर्ववत किया जा सकता है।';

  @override
  String get sbDeleteBranchAndRemote => 'ब्रांच और रिमोट हटाएँ…';

  @override
  String sbDeleteBothTitle(String branch, String upstream) {
    return '$branch और $upstream हटाएँ?';
  }

  @override
  String get sbDeleteBothBody =>
      'ब्रांच यहाँ और रिमोट पर, दोनों जगह से हटा दी जाएगी। सिर्फ़ लोकल हिस्सा पूर्ववत किया जा सकता है।';

  @override
  String get sbDeleteBoth => 'दोनों हटाएँ';

  @override
  String sbCheckedOutIn(String name) {
    return '$name में चेकआउट है';
  }

  @override
  String sbMergeSourceInto(String source, String target) {
    return '«$source» को «$target» में मर्ज करें';
  }

  @override
  String sbRebaseSourceOnto(String source, String target) {
    return '«$source» को «$target» पर रीबेस करें';
  }

  @override
  String bdFastForward(String source, String target) {
    return '«$target» को «$source» तक फ़ास्ट-फ़ॉरवर्ड करें';
  }

  @override
  String bdMoveHere(String source, String target) {
    return '«$source» को «$target» पर ले जाएँ';
  }

  @override
  String bdResetSoft(String source, String target) {
    return '«$source» को «$target» पर रीसेट करें (--soft)';
  }

  @override
  String bdResetMixed(String source, String target) {
    return '«$source» को «$target» पर रीसेट करें (--mixed)';
  }

  @override
  String bdResetHard(String source, String target) {
    return '«$source» को «$target» पर रीसेट करें (--hard)';
  }

  @override
  String bdCherryPick(String source, String target) {
    return '«$target» को «$source» पर cherry-pick करें';
  }

  @override
  String bdMergeBody(String source, String target) {
    return '«$target» पर स्विच करता है और उसमें «$source» मर्ज करता है।';
  }

  @override
  String bdRebaseBody(String source, String target) {
    return '«$source» पर स्विच करता है और उसके कमिट «$target» पर दोबारा लागू करता है।';
  }

  @override
  String bdFastForwardBody(String source, String target) {
    return '«$target» को आगे «$source» तक ले जाता है। कोई नया कमिट नहीं बनता।';
  }

  @override
  String bdMoveHereBody(String source, String target) {
    return '«$source» को बिना स्विच किए «$target» पर पॉइंट करता है। जो कमिट सिर्फ़ «$source» में थे वे पहुँच से बाहर हो सकते हैं; पूर्ववत करने से यह वापस आ जाता है।';
  }

  @override
  String bdResetSoftBody(String source, String target) {
    return '«$source» को «$target» पर ले जाता है। पीछे छूटे कमिट के बदलाव स्टेज्ड रहते हैं।';
  }

  @override
  String bdResetMixedBody(String source, String target) {
    return '«$source» को «$target» पर ले जाता है। पीछे छूटे कमिट के बदलाव वर्किंग ट्री में अनस्टेज्ड रहते हैं।';
  }

  @override
  String bdResetHardBody(String source, String target) {
    return '«$source» को «$target» पर ले जाता है और पीछे छूटे कमिट त्याग देता है। बिना कमिट किया काम पहले स्टैश कर लिया जाता है।';
  }

  @override
  String bdCherryPickBody(String source, String target) {
    return '«$source» पर स्विच करता है और उसके ऊपर कमिट «$target» लागू करता है।';
  }

  @override
  String sbTipSwitchHint(String branch) {
    return 'इसका टिप दिखाने के लिए क्लिक करें · $branch पर स्विच करने के लिए डबल-क्लिक करें';
  }

  @override
  String sbTipCheckoutHint(String name) {
    return 'इसका टिप दिखाने के लिए क्लिक करें · $name चेकआउट करने के लिए डबल-क्लिक करें';
  }

  @override
  String get sbHasLocalBranch => 'लोकल ब्रांच मौजूद है';

  @override
  String sbSwitchTo(String branch) {
    return '$branch पर स्विच करें';
  }

  @override
  String sbCheckOutNamed(String name) {
    return '$name चेकआउट करें';
  }

  @override
  String sbMergeNamedIntoCurrent(String name) {
    return '$name को मौजूदा में मर्ज करें';
  }

  @override
  String sbResetToThis(String branch) {
    return '$branch को इस पर रीसेट करें';
  }

  @override
  String sbDeleteRemoteBranchTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String sbDeleteRemoteBranchBody(String remote) {
    return 'ब्रांच $remote पर हटा दी जाएगी। इसी नाम की कोई भी लोकल ब्रांच बनी रहेगी। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String sbDeleteNamedItem(String name) {
    return '$name हटाएँ…';
  }

  @override
  String sbFetchRemote(String remote) {
    return '$remote फ़ेच करें';
  }

  @override
  String get sbPrune => 'प्रून करें';

  @override
  String get sbCopyUrl => 'URL कॉपी करें';

  @override
  String get sbEditRemoteTitle => 'रिमोट संपादित करें';

  @override
  String get sbEditRemoteItem => 'रिमोट संपादित करें…';

  @override
  String sbRemoveRemoteTitle(String remote) {
    return 'रिमोट $remote निकालें?';
  }

  @override
  String get sbRemoveRemoteBody =>
      'इसकी रिमोट-ट्रैकिंग ब्रांच भी साथ में निकल जाएँगी। पूर्ववत करने से रिमोट वापस आता है; ब्रांच वापस लाने के लिए फ़ेच करें।';

  @override
  String get sbRemove => 'निकालें';

  @override
  String get sbRemoveRemoteItem => 'रिमोट निकालें…';

  @override
  String get sbPushTag => 'टैग पुश करें';

  @override
  String get sbDeleteRemoteTag => 'रिमोट पर टैग हटाएँ…';

  @override
  String sbDeleteRemoteTagTitle(String tag, String remote) {
    return '$remote पर टैग $tag हटाएँ?';
  }

  @override
  String get sbDeleteRemoteTagBody =>
      'टैग रिमोट से हटा दिया जाएगा। लोकल टैग बना रहेगा, और इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get sbCopyName => 'नाम कॉपी करें';

  @override
  String sbCopyNamed(String name) {
    return '«$name» कॉपी करें';
  }

  @override
  String sbDeleteTagTitle(String tag) {
    return 'टैग $tag हटाएँ?';
  }

  @override
  String get sbDeleteTagBody =>
      'टैग लोकल रूप से हटा दिया जाएगा। इसे पूर्ववत किया जा सकता है।';

  @override
  String get sbDeleteTag => 'टैग हटाएँ';

  @override
  String get sbRenameTagTitle => 'टैग का नाम बदलें';

  @override
  String get sbCheckoutDetached => 'चेकआउट करें (डिटैच्ड HEAD)';

  @override
  String get sbCreateBranchFromTag => 'टैग से ब्रांच बनाएँ…';

  @override
  String sbDropStashTitle(String ref) {
    return '$ref ड्रॉप करें?';
  }

  @override
  String get sbDropStashBody =>
      'स्टैश हटा दिया जाएगा। पूर्ववत (Undo) सूचना से आप इसे वापस ला सकते हैं।';

  @override
  String get sbDrop => 'ड्रॉप करें';

  @override
  String sbRemoveSubmoduleTitle(String name) {
    return '$name निकालें?';
  }

  @override
  String sbRemoveSubmoduleBody(String path) {
    return '$path पर मौजूद सबमॉड्यूल डीइनिशियलाइज़ करके .gitmodules से निकाल दिया जाएगा। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get discard => 'त्यागें';

  @override
  String get create => 'बनाएँ';

  @override
  String get edit => 'संपादित करें';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get commonUnsavedChanges => 'बिना सहेजे बदलाव';

  @override
  String get commonFileChangedOnDisk => 'डिस्क पर फ़ाइल बदल गई';

  @override
  String get commonOverwrite => 'ओवरराइट करें';

  @override
  String get diffDiscardEditsTitle => 'संपादन त्यागें?';

  @override
  String diffDiscardEditsBody(String path) {
    return 'आपने यहाँ जो टाइप किया है वह $path में नहीं लिखा गया है।';
  }

  @override
  String get diffSelectAll => 'सभी चुनें';

  @override
  String diffDiscardFileTitle(String path) {
    return '$path त्यागें?';
  }

  @override
  String get diffDiscardFileBody =>
      'इससे अनट्रैक्ड फ़ाइल हट जाती है। आप इसे पूर्ववत कर सकते हैं।';

  @override
  String get filesEditor => 'एडिटर';

  @override
  String filesClosePath(String path) {
    return '$path बंद करें';
  }

  @override
  String get filesName => 'नाम';

  @override
  String get filesRenameTitle => 'नाम बदलें';

  @override
  String get filesNewName => 'नया नाम';

  @override
  String filesDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String filesDiscardChangesTitle(String name) {
    return '$name के बदलाव त्यागें?';
  }

  @override
  String get filesRefresh => 'रीफ़्रेश करें';

  @override
  String get filesCollapse => 'संक्षिप्त करें';

  @override
  String wtpAlsoDeleteUntracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अनट्रैक्ड फ़ाइलें भी हटाएँ',
      one: '$count अनट्रैक्ड फ़ाइल भी हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardHunkTitle => 'हंक त्यागें?';

  @override
  String diffDiscardLinesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियाँ त्यागें?',
      one: '$count पंक्ति त्यागें?',
    );
    return '$_temp0';
  }

  @override
  String get diffDiscardLinesBody =>
      'इससे चुने गए बदलाव वर्किंग ट्री से हट जाते हैं। आप इसे पूर्ववत कर सकते हैं।';

  @override
  String get bbOpenRepoFirst => 'पहले कोई रिपॉज़िटरी खोलें';

  @override
  String get bbOperationRunning => 'एक ऑपरेशन पहले से चल रहा है';

  @override
  String get bbNoRemote => 'कोई रिमोट कॉन्फ़िगर नहीं है';

  @override
  String bbUndoLabelled(String label) {
    return '$label पूर्ववत करें (⌘Z)';
  }

  @override
  String get bbUndo => 'पूर्ववत करें (⌘Z)';

  @override
  String bbRedoLabelled(String label) {
    return '$label फिर से करें (⌘⇧Z)';
  }

  @override
  String get bbRedo => 'फिर से करें (⌘⇧Z)';

  @override
  String get bbFetchOrigin => 'origin फ़ेच करें';

  @override
  String get bbFetchAllRemotes => 'सभी रिमोट फ़ेच करें';

  @override
  String get bbPullAllRemotes => 'पुल (सभी रिमोट)';

  @override
  String get bbPullFfOnly => 'पुल (सिर्फ़ फ़ास्ट-फ़ॉरवर्ड)';

  @override
  String get bbPullMerge => 'पुल (मर्ज)';

  @override
  String get bbForcePushTitle => 'फ़ोर्स-पुश करें?';

  @override
  String get bbForcePushBody =>
      'यह रिमोट ब्रांच को आपके लोकल इतिहास से ओवरराइट कर देता है (--force-with-lease का उपयोग करके, जो रिमोट के अप्रत्याशित रूप से बदलने पर फिर भी मना कर देता है)।';

  @override
  String get bbForcePush => 'फ़ोर्स-पुश';

  @override
  String get bbBranch => 'ब्रांच';

  @override
  String get bbMerge => 'मर्ज';

  @override
  String get bbStash => 'स्टैश';

  @override
  String get sbarNoProfile => 'कोई प्रोफ़ाइल नहीं';

  @override
  String get sbarNoRepository => 'कोई रिपॉज़िटरी नहीं';

  @override
  String get sbarDark => 'डार्क';

  @override
  String get sbarLight => 'लाइट';

  @override
  String sbarCancelBusy(String label) {
    return '$label रद्द करें';
  }

  @override
  String get tbComingLater => 'बाद के चरण में आ रहा है';

  @override
  String get tbTerminal => 'टर्मिनल';

  @override
  String get tbGlobalSearch => 'ग्लोबल खोज';

  @override
  String get tbCommandPalette => 'कमांड पैलेट';

  @override
  String get railExpand => 'विस्तृत करें';

  @override
  String gaCheckoutBranch(String name) {
    return 'चेकआउट: $name';
  }

  @override
  String gaFlyToCommit(String sha, String message) {
    return 'यहाँ जाएँ: $sha  $message';
  }

  @override
  String get rmcMomentsAgo => 'अभी-अभी';

  @override
  String rmcMinutesAgo(int minutes) {
    return '$minutes मि. पहले';
  }

  @override
  String rmcHoursAgo(int hours) {
    return '$hours घं. पहले';
  }

  @override
  String rmcDaysAgo(int days) {
    return '$days दिन पहले';
  }

  @override
  String get rmcNotFetched => 'इस रिपॉज़िटरी में अभी तक फ़ेच नहीं हुआ है।';

  @override
  String rmcLastFetched(String age) {
    return 'आख़िरी फ़ेच $age।';
  }

  @override
  String rmcMergeFrom(String remote) {
    return '$remote से मर्ज करें?';
  }

  @override
  String rmcStaleWarning(String source, String remote) {
    return '$source एक रिमोट-ट्रैकिंग ब्रांच है। यह सिर्फ़ $remote से हुए आख़िरी फ़ेच जितनी ही नई है।';
  }

  @override
  String get rmcMergeAsIs => 'जैसा है वैसा मर्ज करें';

  @override
  String get rmcFetchAndMerge => 'फ़ेच करके मर्ज करें';

  @override
  String get ropCreateBranchTitle => 'ब्रांच बनाएँ';

  @override
  String get ropCurrentBranch => 'मौजूदा ब्रांच';

  @override
  String ropMergeIntoTitle(String branch) {
    return '$branch में मर्ज करें';
  }

  @override
  String get ropCreateTagTitle => 'टैग बनाएँ';

  @override
  String get ropTagName => 'टैग का नाम';

  @override
  String get ropType => 'प्रकार';

  @override
  String get ropTagMessage => 'टैग मैसेज';

  @override
  String get ropTagLightweight => 'लाइटवेट';

  @override
  String get ropTagAnnotated => 'एनोटेटेड';

  @override
  String get ropTagSign => 'टैग साइन करें';

  @override
  String get ropTagSigningKey => 'साइनिंग की';

  @override
  String get ropTagDefaultKey => 'डिफ़ॉल्ट की';

  @override
  String get ropPushTitle => 'पुश';

  @override
  String get ropPushRemote => 'रिमोट';

  @override
  String get ropPushTags => 'सभी टैग भी पुश करें';

  @override
  String get ropPushNotes => 'नोट्स भी पुश करें';

  @override
  String get ropPushForce => 'फ़ोर्स (with lease)';

  @override
  String get ropPushNoRemotes =>
      'इस रिपॉज़िटरी में कोई रिमोट नहीं है। पुश करने से पहले एक जोड़ें।';

  @override
  String get ropStashChangesTitle => 'बदलाव स्टैश करें';

  @override
  String get ropBranchName => 'ब्रांच का नाम';

  @override
  String get ropStartFrom => 'यहाँ से शुरू करें';

  @override
  String get ropCheckoutAfterCreating => 'बनाने के बाद चेकआउट करें';

  @override
  String get ropNoOtherBranches => 'मर्ज करने के लिए कोई अन्य ब्रांच नहीं।';

  @override
  String get ropBranchToMerge => 'मर्ज करने वाली ब्रांच';

  @override
  String get ropMerge => 'मर्ज करें';

  @override
  String get ropSquash => 'स्क्वैश (स्टेज करें, कमिट न करें)';

  @override
  String get ropNoCommit => 'मर्ज स्टेज करें, कमिट न करें';

  @override
  String get ropFavorLabel => 'अगर दोनों तरफ़ एक ही पंक्तियाँ बदली हों';

  @override
  String get ropFavorAsk => 'पूछें';

  @override
  String get ropFavorOurs => 'हमारा (Ours)';

  @override
  String get ropFavorTheirs => 'उनका (Theirs)';

  @override
  String get ropMessageOptional => 'मैसेज (वैकल्पिक)';

  @override
  String get ropOnlyStaged => 'सिर्फ़ स्टेज किए गए बदलाव';

  @override
  String get ropStash => 'स्टैश करें';

  @override
  String ropMainlineRevertTitle(String sha) {
    return 'मर्ज $sha रिवर्ट करें';
  }

  @override
  String ropMainlineCherryPickTitle(String sha) {
    return 'मर्ज $sha cherry-pick करें';
  }

  @override
  String get ropMainlineRevertBody =>
      'मर्ज ने इतिहास की दो धाराओं को जोड़ा था, इसलिए git को जानना होगा कि किसे रखना है। दूसरे पैरेंट से आए बदलाव पूर्ववत कर दिए जाते हैं।';

  @override
  String get ropMainlineCherryPickBody =>
      'मर्ज में दोबारा लागू करने के लिए बदलावों का कोई एक सेट नहीं होता, इसलिए git को तुलना के लिए एक पैरेंट चाहिए। दूसरे पैरेंट से आए बदलाव लागू किए जाते हैं।';

  @override
  String ropMainlineParent(int n) {
    return 'पैरेंट $n';
  }

  @override
  String get ropMainlineParentFirst => 'वह ब्रांच जिसमें मर्ज किया गया';

  @override
  String get ropMainlineParentOther => 'मर्ज की गई ब्रांच';

  @override
  String get shellPrevOpUnfinished => 'हो सकता है पिछला ऑपरेशन पूरा न हुआ हो';

  @override
  String get wtpChanges => 'बदलाव';

  @override
  String get wtpDiscardAll => 'सभी बदलाव त्यागें';

  @override
  String get repoRefresh => 'रीफ़्रेश करें';

  @override
  String get repoRefreshTooltip => 'रीफ़्रेश करें (⌘R)';

  @override
  String get wtpUnstaged => 'अनस्टेज्ड';

  @override
  String get wtpStageAll => 'सभी स्टेज करें';

  @override
  String get wtpStaged => 'स्टेज्ड';

  @override
  String get wtpUnstageAll => 'सभी अनस्टेज करें';

  @override
  String wtpAbortTitle(String name) {
    return '$name निरस्त करें?';
  }

  @override
  String wtpAbortBody(String name) {
    return 'स्टेज किया गया समाधान त्याग दिया जाता है और रिपॉज़िटरी वहीं लौट जाती है जहाँ से $name शुरू हुआ था।';
  }

  @override
  String get wtpAbort => 'निरस्त करें';

  @override
  String wtpOpPausedBody(String name) {
    return 'एक $name रुका हुआ है। स्टेज की गई फ़ाइलें देखें, फिर इसे जारी रखें।';
  }

  @override
  String get wtpMergeOpenBody =>
      'एक मर्ज खुला है। स्टेज की गई फ़ाइलें देखें, फिर इसे कमिट करें।';

  @override
  String get wtpBreakPausedBody =>
      'रीबेस एक break पर रुका है। देख लें, चाहें तो कमिट या amend करें, फिर इसे जारी रखें।';

  @override
  String get wtpRewordRejectedBody =>
      'रीबेस रुका हुआ है: किसी कमिट का नया मैसेज अस्वीकार कर दिया गया, आमतौर पर किसी कमिट हुक द्वारा। मैसेज ख़ुद amend करें, या पुराना रखने के लिए जारी रखें।';

  @override
  String get wtpSplitPausedBody =>
      'रीबेस संपादन के लिए एक कमिट पर रुका है। उसे विभाजित करते समय उसके बदलाव वर्किंग ट्री में अनस्टेज्ड रूप में वापस आ जाते हैं: उन्हें जितने चाहें उतने हिस्सों में स्टेज और कमिट करें, फिर जारी रखें।';

  @override
  String wtpExecFailedBody(String command) {
    return 'exec चरण `$command` विफल रहा। समस्या ठीक करें और सुधार कमिट करें, फिर जारी रखें — कमांड दोबारा नहीं चलाया जाता।';
  }

  @override
  String get wtpShowOutput => 'आउटपुट दिखाएँ';

  @override
  String get wtpHideOutput => 'आउटपुट छिपाएँ';

  @override
  String wtpContinueOp(String name) {
    return '$name जारी रखें';
  }

  @override
  String get wtpTreeClean => 'वर्किंग ट्री साफ़ है';

  @override
  String get wtpNothingToCommit => 'कमिट करने को कुछ नहीं';

  @override
  String wtpSectionCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get wtpFileHistory => 'फ़ाइल इतिहास';

  @override
  String get wtpBlame => 'Blame';

  @override
  String get rfvRestoreThisVersion => 'यह वर्ज़न पुनर्स्थापित करें';

  @override
  String get rfvRestoreParentVersion =>
      'इस कमिट से पहले का वर्ज़न पुनर्स्थापित करें';

  @override
  String get wtpDiscardChanges => 'बदलाव त्यागें';

  @override
  String get wtpFinishOpFirst => 'पहले ऑपरेशन पूरा करें';

  @override
  String get wtpFinishOpBody =>
      'ऊपर इसे जारी रखें या निरस्त करें; यहाँ कमिट करने से बाक़ी क्रम अधूरा छूट जाएगा।';

  @override
  String get wtpMessageEmpty => 'कमिट मैसेज खाली है';

  @override
  String get wtpNothingStaged => 'कमिट के लिए कुछ भी स्टेज नहीं है';

  @override
  String get wtpCommitted => 'कमिट हो गया';

  @override
  String get wtpCommitFailed => 'कमिट विफल रहा';

  @override
  String get wtpSummary => 'सारांश';

  @override
  String get wtpDescription => 'विवरण';

  @override
  String get wtpCoauthorsHint => 'सह-लेखक: Name <email>, Name2 <email2>';

  @override
  String get wtpAmend => 'Amend';

  @override
  String get wtpSign => 'साइन करें';

  @override
  String get wtpTrailers => 'ट्रेलर';

  @override
  String get wtpSignoff => 'Sign off';

  @override
  String get wtpSignoffTip =>
      'कमिट करने वाली पहचान के लिए Signed-off-by ट्रेलर जोड़ें';

  @override
  String get wtpRefsHint => 'Refs: #12, #34';

  @override
  String get wtpFixesHint => 'Fixes: #12';

  @override
  String get wtpComposerMenu => 'कंपोज़र विकल्प';

  @override
  String get wtpConventional => 'Conventional Commits';

  @override
  String wtpSubjectLimit(int limit) {
    return 'विषय की सीमा: $limit';
  }

  @override
  String get wtpEditTemplate => 'मैसेज टेम्पलेट…';

  @override
  String wtpWrapDescription(int width) {
    return 'विवरण को $width कॉलम पर रैप करें';
  }

  @override
  String get wtpRecentMessages => 'हाल के मैसेज';

  @override
  String get wtpNoRecent => 'कोई हाल का मैसेज नहीं';

  @override
  String get wtpScopeHint => 'scope';

  @override
  String get wtpTypeNone => 'कोई type नहीं';

  @override
  String get wtpBreaking => 'Breaking';

  @override
  String get wtpBreakingTip =>
      'विषय को ! से breaking change के रूप में चिह्नित करता है';

  @override
  String get wtpTemplateUntouched => 'पहले टेम्पलेट संपादित करें';

  @override
  String get wtpTemplateUntouchedBody => 'मैसेज अभी भी हूबहू टेम्पलेट ही है।';

  @override
  String get wtpTemplateTitle => 'मैसेज टेम्पलेट';

  @override
  String wtpTemplateBody(String char) {
    return 'इस रिपॉज़िटरी में हर नया कमिट मैसेज इसी से शुरू होता है। $char से शुरू होने वाली पंक्तियाँ मार्गदर्शन हैं और कमिट में शामिल नहीं होतीं। git का commit.template, या रिपॉज़िटरी रूट में मौजूद .gitmessage इस्तेमाल करने के लिए इसे खाली छोड़ें।';
  }

  @override
  String get wtpTemplateClear => 'साफ़ करें';

  @override
  String get wtpCommit => 'कमिट करें';

  @override
  String get wtpDiscardAllTitle => 'सभी बदलाव त्यागें?';

  @override
  String get wtpDiscardAllBody =>
      'इससे हर ट्रैक की गई फ़ाइल अपनी कमिट की गई स्थिति में लौट जाती है, और स्टेज्ड व अनस्टेज्ड बदलाव हट जाते हैं। आप इसे पूर्ववत कर सकते हैं।';

  @override
  String wtpDiscardFileTitle(String path) {
    return '$path के बदलाव त्यागें?';
  }

  @override
  String get wtpDiscardFileBody =>
      'इससे फ़ाइल अपनी कमिट की गई स्थिति में लौट जाती है, और स्टेज्ड व अनस्टेज्ड बदलाव हट जाते हैं। आप इसे पूर्ववत कर सकते हैं।';

  @override
  String get wtsWorktrees => 'वर्कट्री';

  @override
  String get wtsNoWorktrees => 'कोई वर्कट्री नहीं';

  @override
  String get wtsPruneMenu => 'पुराने वर्कट्री प्रून करें…';

  @override
  String wtsLockTitle(String name) {
    return '$name लॉक करें';
  }

  @override
  String get wtsReasonOptional => 'कारण (वैकल्पिक)';

  @override
  String get wtsLock => 'लॉक करें';

  @override
  String get wtsLocked => 'लॉक है';

  @override
  String get wtsPrunable => 'प्रून योग्य';

  @override
  String get wtsOpenInTab => 'टैब में खोलें';

  @override
  String get wtsRevealInFinder => 'Finder में दिखाएँ';

  @override
  String get wtsMoveMenu => 'ले जाएँ…';

  @override
  String get wtsUnlock => 'अनलॉक करें';

  @override
  String get wtsLockMenu => 'लॉक करें…';

  @override
  String get wtsRemoveMenu => 'निकालें…';

  @override
  String get cdCommit => 'कमिट';

  @override
  String get cdWip => '‹ WIP';

  @override
  String get cdAuthor => 'लेखक';

  @override
  String get cdDate => 'तारीख़';

  @override
  String get cdTagger => 'टैगर';

  @override
  String get cdTagUnreadable => 'यह टैग पढ़ा नहीं जा सका';

  @override
  String get cdParent => 'पैरेंट';

  @override
  String get cdCoauthored => 'सह-लेखक';

  @override
  String get cdChangedFiles => 'बदली गई फ़ाइलें';

  @override
  String get cdCouldNotRead => 'बदलाव पढ़े नहीं जा सके';

  @override
  String get cdNoChanges => 'कोई बदलाव नहीं';

  @override
  String get cdSha => 'SHA';

  @override
  String get cmpTitle => 'तुलना';

  @override
  String get cmpSwap => 'पक्ष बदलें';

  @override
  String get cmpNoDifferences => 'कोई अंतर नहीं';

  @override
  String get cmpCouldNotRead => 'तुलना पढ़ी नहीं जा सकी';

  @override
  String get asdTitle => 'सबमॉड्यूल जोड़ें';

  @override
  String get asdRepoUrl => 'रिपॉज़िटरी URL';

  @override
  String get asdPath => 'पाथ';

  @override
  String get asdPathHint => 'इस रिपॉज़िटरी में फ़ोल्डर';

  @override
  String get asdBranchOptional => 'ब्रांच (वैकल्पिक)';

  @override
  String get asdBranchHint => 'एक ब्रांच ट्रैक करें';

  @override
  String get rdName => 'नाम';

  @override
  String get rdUrl => 'URL';

  @override
  String bsResetTitle(String branch, String target) {
    return '$branch को $target पर रीसेट करें?';
  }

  @override
  String bsResetBody(String branch, String target) {
    return 'इससे लोकल $branch को $target पर ले जाया जाता है, और जो कमिट रिमोट पर नहीं हैं वे त्याग दिए जाते हैं। बिना कमिट किए बदलाव स्टैश कर दिए जाते हैं (पूर्ववत किया जा सकता है)।';
  }

  @override
  String get bsResetAndSwitch => 'रीसेट करें और स्विच करें';

  @override
  String get wvChanges => 'बदलाव';

  @override
  String get wvChangesSub => 'वर्किंग ट्री · स्टेजिंग · कमिट';

  @override
  String get rdlgCloneTitle => 'रिपॉज़िटरी क्लोन करें';

  @override
  String get rdlgCreateTitle => 'रिपॉज़िटरी बनाएँ';

  @override
  String get rdlgFolderName => 'फ़ोल्डर का नाम';

  @override
  String get rdlgFolderHint => 'URL से लिया गया';

  @override
  String get rdlgDestFolder => 'गंतव्य फ़ोल्डर';

  @override
  String get rdlgCloning => 'क्लोन हो रहा है…';

  @override
  String get rdlgClone => 'क्लोन करें';

  @override
  String get rdlgRepoName => 'रिपॉज़िटरी का नाम';

  @override
  String get rdlgParentFolder => 'पैरेंट फ़ोल्डर';

  @override
  String get rdlgDefaultBranch => 'डिफ़ॉल्ट ब्रांच';

  @override
  String get rdlgInitReadme => 'README.md के साथ इनिशियलाइज़ करें';

  @override
  String get rdlgAddGitignore => 'एक खाली .gitignore जोड़ें';

  @override
  String get rdlgCreating => 'बनाया जा रहा है…';

  @override
  String get rdlgChooseFolder => 'फ़ोल्डर चुनें…';

  @override
  String get rdlgBrowse => 'ब्राउज़ करें';

  @override
  String get welTitle => 'Mergelio में आपका स्वागत है';

  @override
  String get welSubtitle => 'मुफ़्त विज़ुअल Git क्लाइंट। शुरू करें:';

  @override
  String get welCloneSub => 'किसी URL (HTTPS/SSH) से एक फ़ोल्डर में';

  @override
  String get welCreateSub => 'README/.gitignore के साथ नई लोकल रिपॉज़िटरी';

  @override
  String get welOpenTitle => 'रिपॉज़िटरी खोलें';

  @override
  String get welOpenSub => '.git वाला कोई मौजूदा फ़ोल्डर चुनें';

  @override
  String get welUnpin => 'अनपिन करें';

  @override
  String get welPin => 'पिन करें';

  @override
  String get welRemoveRecent => 'हाल की सूची से निकालें';

  @override
  String get welNotARepo => 'यह git रिपॉज़िटरी नहीं है';

  @override
  String get welGitUnavailable => 'Git नहीं चल पा रहा';

  @override
  String get gvSearchCommits => 'कमिट खोजें…';

  @override
  String get gvAuthorFilter => 'लेखक…';

  @override
  String get gvPrevMatch => 'पिछला (⇧N)';

  @override
  String get gvNextMatch => 'अगला (N)';

  @override
  String get gvCloseSearch => 'बंद करें (Esc)';

  @override
  String get gvColumns => 'कॉलम';

  @override
  String gvUncommittedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बिना कमिट किए बदलाव · $count फ़ाइलें',
      one: 'बिना कमिट किए बदलाव · $count फ़ाइल',
    );
    return '$_temp0';
  }

  @override
  String get gvCannotRebaseTitle => 'इस कमिट पर रीबेस नहीं किया जा सकता';

  @override
  String gvCannotRebaseBody(String sha) {
    return '$sha के ऊपर के कमिट में एक मर्ज शामिल है, जिसे रीबेस समतल कर देगा।';
  }

  @override
  String get gvNothingToRebaseTitle => 'रीबेस करने को कुछ नहीं';

  @override
  String gvNothingToRebaseBody(String sha) {
    return '$sha पहले से इस ब्रांच का हिस्सा है और प्लान से कुछ नहीं बदलता।';
  }

  @override
  String gvResetTitle(String sha) {
    return '$sha पर रीसेट करें?';
  }

  @override
  String get gvResetBody =>
      'मौजूदा ब्रांच को इस कमिट पर ले जाता है और बिना कमिट किए सभी बदलाव त्याग देता है। इसे डिस्क से पूर्ववत नहीं किया जा सकता।';

  @override
  String get gvResetHard => 'Reset --hard';

  @override
  String gvResetMixedTitle(String sha) {
    return '$sha पर रीसेट करें?';
  }

  @override
  String get gvResetMixedBody =>
      'मौजूदा ब्रांच को इस कमिट पर ले जाता है और बदलावों को वर्किंग ट्री में अनस्टेज्ड संपादनों के रूप में रखता है। इसे पूर्ववत किया जा सकता है।';

  @override
  String get gvResetMixed => 'Reset --mixed';

  @override
  String get ccBranch => 'ब्रांच';

  @override
  String get cpTypeCommand => 'कमांड टाइप करें…';

  @override
  String get termClose => 'टर्मिनल बंद करें (⌘`)';

  @override
  String get fiHistory => 'इतिहास';

  @override
  String get fiCouldNotLoad => 'इतिहास लोड नहीं हो सका';

  @override
  String get fiCouldNotBlame => 'इस फ़ाइल का blame नहीं हो सका';

  @override
  String get forgePullRequests => 'पुल रिक्वेस्ट';

  @override
  String get forgeNoPullRequests => 'कोई खुली पुल रिक्वेस्ट नहीं';

  @override
  String get forgeMergeRequests => 'मर्ज रिक्वेस्ट';

  @override
  String get forgeNoMergeRequests => 'कोई खुली मर्ज रिक्वेस्ट नहीं';

  @override
  String get forgeIssues => 'इशू';

  @override
  String get forgeNoIssues => 'कोई खुला इशू नहीं';

  @override
  String get forgeRefresh => 'रीफ़्रेश करें';

  @override
  String get forgeCouldNotOpenPr =>
      'पुल रिक्वेस्ट आपके ब्राउज़र में नहीं खुल सकी';

  @override
  String get forgeCouldNotOpenMr =>
      'मर्ज रिक्वेस्ट आपके ब्राउज़र में नहीं खुल सकी';

  @override
  String get forgeCouldNotOpenIssue => 'इशू ब्राउज़र में नहीं खुल सका';

  @override
  String get forgeOpenInBrowser => 'ब्राउज़र में खोलें';

  @override
  String forgeCheckoutLocally(String branch) {
    return '$branch के रूप में लोकल चेकआउट करें';
  }

  @override
  String forgeUpdateLocal(String branch) {
    return '$branch अपडेट करें';
  }

  @override
  String forgeReplaceLocalTitle(String branch) {
    return '$branch बदलें?';
  }

  @override
  String forgeReplaceLocalBody(String branch, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$branch में $count ऐसे कमिट हैं जो अब रिक्वेस्ट में नहीं हैं — उसे फ़ोर्स-पुश या रीबेस किया गया, या कमिट यहीं बनाए गए थे। बदलने से $branch रिक्वेस्ट के हेड पर चली जाएगी। पूर्ववत करने से यह वापस आ जाती है।',
      one:
          '$branch में 1 ऐसा कमिट है जो अब रिक्वेस्ट में नहीं है — उसे फ़ोर्स-पुश या रीबेस किया गया, या कमिट यहीं बनाया गया था। बदलने से $branch रिक्वेस्ट के हेड पर चली जाएगी। पूर्ववत करने से यह वापस आ जाती है।',
    );
    return '$_temp0';
  }

  @override
  String get forgeReplaceLocal => 'बदलें';

  @override
  String get forgeCreatePr => 'पुल रिक्वेस्ट बनाएँ…';

  @override
  String get forgeCreateMr => 'मर्ज रिक्वेस्ट बनाएँ…';

  @override
  String get forgeCouldNotOpenNewPr =>
      'नई पुल रिक्वेस्ट का पेज आपके ब्राउज़र में नहीं खुल सका';

  @override
  String get forgeCouldNotOpenNewMr =>
      'नई मर्ज रिक्वेस्ट का पेज आपके ब्राउज़र में नहीं खुल सका';

  @override
  String forgePushBeforePr(String branch) {
    return 'पहले $branch को origin पर पुश करें, फिर पुल रिक्वेस्ट बनाएँ।';
  }

  @override
  String forgePushBeforeMr(String branch) {
    return 'पहले $branch को origin पर पुश करें, फिर मर्ज रिक्वेस्ट बनाएँ।';
  }

  @override
  String get forgeConnectHint =>
      'टोकन के बिना: कोई ऑटो-रीफ़्रेश नहीं, प्रति घंटे 60 रिक्वेस्ट। प्राथमिकताएँ → क्रेडेंशियल में कनेक्ट करें।';

  @override
  String get forgeConnectHintGitlab =>
      'टोकन के बिना: कोई ऑटो-रीफ़्रेश नहीं, और कम साझा रेट लिमिट। प्राथमिकताएँ → क्रेडेंशियल में कनेक्ट करें।';

  @override
  String get forgeConnectHintSelfHosted =>
      'टोकन के बिना: कोई ऑटो-रीफ़्रेश नहीं, और सिर्फ़ उतना ही जितना यह सर्वर गुमनाम कॉलर्स को अनुमति देता है। प्राथमिकताएँ → क्रेडेंशियल में कनेक्ट करें।';

  @override
  String forgeErrUnauthenticated(String forge) {
    return '$forge ने सहेजा गया टोकन अस्वीकार कर दिया। प्राथमिकताओं में फिर से कनेक्ट करें।';
  }

  @override
  String forgeErrRateLimited(String forge, String time) {
    return '$forge रिक्वेस्ट सीमा पूरी हो गई। यह $time पर रीसेट होगी।';
  }

  @override
  String forgeErrRateLimitedSoon(String forge) {
    return '$forge रिक्वेस्ट सीमा पूरी हो गई। थोड़ी देर में फिर कोशिश करें।';
  }

  @override
  String forgeErrNotVisible(String forge) {
    return 'यह रिपॉज़िटरी मौजूदा $forge टोकन को दिखाई नहीं देती।';
  }

  @override
  String forgeErrOffline(String forge) {
    return '$forge तक नहीं पहुँचा जा सका।';
  }

  @override
  String forgeErrServer(String forge, int status) {
    return '$forge ने त्रुटि के साथ जवाब दिया ($status)।';
  }

  @override
  String forgeErrMalformed(String forge) {
    return '$forge ने ऐसा जवाब भेजा जिसे यह वर्ज़न पढ़ नहीं सका।';
  }

  @override
  String forgeAccountTitle(String forge) {
    return '$forge खाता';
  }

  @override
  String get forgeAccountConnected => 'कनेक्ट है';

  @override
  String get forgeAccountNotConnected => 'कनेक्ट नहीं है';

  @override
  String get forgeTokenLabel => 'पर्सनल एक्सेस टोकन';

  @override
  String get forgeConnect => 'कनेक्ट करें';

  @override
  String get forgeDisconnect => 'डिस्कनेक्ट करें';

  @override
  String forgeTokenRejected(String forge) {
    return '$forge ने वह टोकन अस्वीकार कर दिया।';
  }

  @override
  String forgeTokenSaved(String forge) {
    return '$forge से कनेक्ट हो गया।';
  }

  @override
  String forgeTokenNotKept(String forge) {
    return '$forge ने टोकन स्वीकार कर लिया, लेकिन इस सिस्टम पर किसी ने उसे सहेजा नहीं। एक git credential helper सेट करें और फिर कोशिश करें।';
  }

  @override
  String forgeTokenForgotten(String forge) {
    return '$forge टोकन हटा दिया गया।';
  }

  @override
  String forgeTokenNotForgotten(String forge) {
    return '$forge टोकन हटाया नहीं जा सका। हो सकता है यह अभी भी git के credential helper में सहेजा हो।';
  }

  @override
  String get forgeRateBenefit =>
      'टोकन के बिना GitHub प्रति घंटे 60 रिक्वेस्ट की अनुमति देता है; टोकन के साथ 5,000। एक रिपॉज़िटरी खोलने में लगभग 23 लगती हैं: हर सूची के लिए एक रिक्वेस्ट, हर पुल रिक्वेस्ट के चेक के लिए दो, और रिपॉज़िटरी के लिए एक।';

  @override
  String get forgeRateBenefitGitlab =>
      'टोकन के बिना, GitLab को भेजी गई रिक्वेस्ट बाक़ी सभी गुमनाम कॉलर्स के साथ एक कम रेट लिमिट साझा करती हैं। कनेक्ट करने से सीमा आपके अपने खाते जितनी हो जाती है।';

  @override
  String forgeRateRemaining(int remaining, int limit) {
    return 'इस घंटे $limit में से $remaining रिक्वेस्ट बाक़ी।';
  }

  @override
  String get forgeRefreshInterval => 'पुल और मर्ज रिक्वेस्ट रीफ़्रेश अंतराल';

  @override
  String get forgeAccountsHeading => 'Forge खाते';

  @override
  String get forgeAddAccount => 'खाता जोड़ें…';

  @override
  String get forgeNoAccounts =>
      'अभी तक कोई खाता नहीं। टोकन से forge की रिक्वेस्ट सीमा बढ़ती है और ऑटो-रीफ़्रेश चालू होता है। सेल्फ़-होस्टेड GitHub Enterprise या GitLab सर्वर की रिपॉज़िटरी पहचानी जाएँ, इसके लिए पहले उसे यहाँ जोड़ना होगा।';

  @override
  String get forgeAddAccountTitle => 'Forge खाता जोड़ें';

  @override
  String forgeTokenForTitle(String server) {
    return '$server के लिए टोकन';
  }

  @override
  String get forgeWhereCloudGithub => 'GitHub.com';

  @override
  String get forgeWhereSelfGithub => 'GitHub Enterprise Server';

  @override
  String get forgeWhereCloudGitlab => 'GitLab.com';

  @override
  String get forgeWhereSelfGitlab => 'सेल्फ़-मैनेज्ड GitLab';

  @override
  String get forgeServerUrlLabel => 'सर्वर URL';

  @override
  String get forgeUrlInvalid =>
      'सर्वर का पता दर्ज करें, जैसे https://git.example.com।';

  @override
  String get forgeUrlNotHttps =>
      'सिर्फ़ https समर्थित है: http पर टोकन बिना एन्क्रिप्शन के भेजा जाएगा।';

  @override
  String get forgeUrlHasPath =>
      'सब-पाथ के अंतर्गत सर्वर अभी समर्थित नहीं है। सिर्फ़ होस्ट दर्ज करें, और पोर्ट हो तो वह भी।';

  @override
  String get forgeUrlIsCloud =>
      'यह सार्वजनिक सेवा है। इसके बजाय इसे ऊपर चुनें।';

  @override
  String get forgeConnectAccount => 'कनेक्ट करें…';

  @override
  String get forgeReplaceToken => 'टोकन बदलें…';

  @override
  String get forgeRemoveServer => 'निकालें';

  @override
  String forgeOldTokenNotForgotten(String server) {
    return '$server के लिए सहेजा गया टोकन हटाया नहीं जा सका, इसलिए कुछ भी नहीं बदला गया। फिर कोशिश करें, या पहले $server निकालें।';
  }

  @override
  String forgeRemoveAnywayTitle(String server) {
    return 'फिर भी $server निकालें?';
  }

  @override
  String forgeRemoveAnywayBody(String server) {
    return 'Mergelio आपके git credential helper से $server का टोकन हटा नहीं सका। अगर आप अभी सर्वर निकालते हैं, तो टोकन वहाँ रह सकता है, और आपको उसे helper के अपने टूल से हटाना होगा।';
  }

  @override
  String get forgeRemoveAnyway => 'फिर भी निकालें';

  @override
  String forgeServerRemovedTokenKept(String server) {
    return '$server निकाल दिया गया। इसका टोकन अभी भी आपके credential helper में हो सकता है।';
  }

  @override
  String forgeServerRemoved(String server) {
    return '$server निकाल दिया गया।';
  }

  @override
  String lhTitleLine(String path, String line) {
    return '$path · पंक्ति $line';
  }

  @override
  String lhTitleRange(String path, String range) {
    return '$path · पंक्तियाँ $range';
  }

  @override
  String get lhLineHistory => 'पंक्ति का इतिहास';

  @override
  String get lhCouldNotLoad => 'पंक्ति का इतिहास लोड नहीं हो सका';

  @override
  String get lhNoChanges => 'किसी भी कमिट ने इन पंक्तियों को नहीं बदला';

  @override
  String get ftvFlatList => 'सपाट सूची के रूप में दिखाएँ';

  @override
  String get ftvGroupByFolder => 'फ़ोल्डर के अनुसार समूहित करें';

  @override
  String get confirmAction => 'पुष्टि करें';

  @override
  String get pfScCommandPalette => 'कमांड पैलेट';

  @override
  String get pfScSearchCommits => 'कमिट खोजें';

  @override
  String get pfScNextPrevMatch => 'अगला / पिछला खोज मिलान';

  @override
  String get pfScPrevNextConflict => 'पिछला / अगला कॉन्फ़्लिक्ट (मर्ज टूल)';

  @override
  String get pfScCommit => 'कमिट करें (कंपोज़र में)';

  @override
  String get pfScCreateBranch => 'ब्रांच बनाएँ';

  @override
  String get pfScRefresh => 'रिपॉज़िटरी रीफ़्रेश करें';

  @override
  String get pfScCollapsePanel => 'बायाँ पैनल संक्षिप्त करें';

  @override
  String get pfScToggleTerminal => 'टर्मिनल दिखाएँ/छिपाएँ';

  @override
  String get pfScZoom => 'ज़ूम इन / आउट';

  @override
  String get pfScResetZoom => 'ज़ूम रीसेट करें';

  @override
  String get pfScUndo => 'पिछला कार्य पूर्ववत करें';

  @override
  String get pfScRedo => 'फिर से करें';

  @override
  String get pfScPreferences => 'प्राथमिकताएँ';

  @override
  String get pfScCloseDialog => 'डायलॉग बंद करें / रद्द करें';

  @override
  String get pfGenerateSshKey => 'SSH की बनाएँ';

  @override
  String pfAddPassphraseHint(String name) {
    return 'पासफ़्रेज़ जोड़ने के लिए ssh-keygen -p -f ~/.ssh/$name चलाएँ।';
  }

  @override
  String get pfGenerateFailed => 'बनाना विफल रहा';

  @override
  String get pfAuthentication => 'ऑथेंटिकेशन';

  @override
  String get pfAuthBody =>
      'HTTPS रिमोट आपके सिस्टम के git credential helper का उपयोग करते हैं; SSH रिमोट आपके SSH एजेंट और की का उपयोग करते हैं। Mergelio आपके पासवर्ड या प्राइवेट की कभी सहेजता या पढ़ता नहीं है — यहाँ सिर्फ़ पब्लिक की सूचीबद्ध हैं।';

  @override
  String get pfSshKeys => 'SSH की';

  @override
  String get pfGenerateKeyMenu => 'की बनाएँ…';

  @override
  String get pfNoSshKeys => '~/.ssh में कोई SSH की नहीं मिली';

  @override
  String get pfCopyPublicKey => 'पब्लिक की कॉपी करें';

  @override
  String get pfPublicKeyCopied => 'पब्लिक की कॉपी हो गई';

  @override
  String get pfThemeJsonCopied => 'थीम JSON कॉपी हो गया';

  @override
  String get pfImportTheme => 'थीम इम्पोर्ट करें';

  @override
  String get pfPasteThemeJson => 'थीम JSON पेस्ट करें';

  @override
  String get pfInvalidThemeJson => 'अमान्य थीम JSON';

  @override
  String pfThemeApplied(String name) {
    return '\"$name\" लागू किया गया';
  }

  @override
  String get pfSaveTheme => 'थीम सहेजें';

  @override
  String get pfThemeName => 'थीम का नाम';

  @override
  String pfThemeSaved(String name) {
    return '\"$name\" सहेजा गया';
  }

  @override
  String get pfCustomColour => 'कस्टम रंग';

  @override
  String get pfHexHint => 'Hex (जैसे #6E7BFF)';

  @override
  String lgCouldNotOpen(String error) {
    return 'लॉग फ़ोल्डर नहीं खुल सका: $error';
  }

  @override
  String get lgDiagnosticLogs => 'डायग्नोस्टिक लॉग';

  @override
  String get lgNotActive => 'फ़ाइल लॉगिंग सक्रिय नहीं है';

  @override
  String get lgReveal => 'दिखाएँ';

  @override
  String get pdEmpty =>
      'अभी तक कोई प्रोफ़ाइल नहीं। अपनी कमिट पहचान सेट करने के लिए एक जोड़ें।';

  @override
  String get pdUse => 'उपयोग करें';

  @override
  String pdDeleteTitle(String label) {
    return 'प्रोफ़ाइल $label हटाएँ?';
  }

  @override
  String get pdDeleteBody =>
      'प्रोफ़ाइल हटा दी जाती है। कीचेन में जिन की का यह संदर्भ देती है, उन्हें छुआ नहीं जाता।';

  @override
  String get pdAddProfile => 'प्रोफ़ाइल जोड़ें';

  @override
  String get pfmNew => 'नई प्रोफ़ाइल';

  @override
  String get pfmEdit => 'प्रोफ़ाइल संपादित करें';

  @override
  String get pfmProfileName => 'प्रोफ़ाइल का नाम';

  @override
  String get pfmProfileNameHint => 'काम, निजी, …';

  @override
  String get pfmDeveloperName => 'डेवलपर का नाम';

  @override
  String get pfmDeveloperNameHint => 'कमिट में आपका नाम';

  @override
  String get pfmEmail => 'ईमेल';

  @override
  String get fpTitle => 'अपनी पहली प्रोफ़ाइल बनाएँ';

  @override
  String get fpBody =>
      'हर ग्रुप और रिपॉज़िटरी किसी प्रोफ़ाइल से जुड़ी होती है। बाद में प्रोफ़ाइल बदलने पर सिर्फ़ उसी प्रोफ़ाइल का काम दिखता है।';

  @override
  String get fpCreateProfile => 'प्रोफ़ाइल बनाएँ';

  @override
  String get mtCurrent => 'मौजूदा';

  @override
  String mtCurrentNamed(String into) {
    return 'मौजूदा — $into';
  }

  @override
  String get mtIncoming => 'आने वाला';

  @override
  String mtIncomingNamed(String branch) {
    return 'आने वाला — $branch';
  }

  @override
  String get mtNeedsReview => '⚠ समीक्षा ज़रूरी';

  @override
  String get mtResolved => '✓ सुलझा हुआ';

  @override
  String get mtBothAccepted => 'दोनों स्वीकार ⚠ समीक्षा ज़रूरी';

  @override
  String get mtAcceptBoth => 'दोनों स्वीकार करें';

  @override
  String get mtResult => 'परिणाम';

  @override
  String get mtUseEdit => 'संपादन उपयोग करें';

  @override
  String get mtAccept => 'स्वीकार करें';

  @override
  String get mtKeepMine => 'मेरा रखें';

  @override
  String get mtKeepTheirs => 'उनका रखें';

  @override
  String get mtDeleteFile => 'फ़ाइल हटाएँ';

  @override
  String get mtBinaryConflict =>
      'बाइनरी फ़ाइल — git इसकी सामग्री मर्ज नहीं कर सकता। एक वर्ज़न रखें।';

  @override
  String get mtSubmoduleConflict =>
      'सबमॉड्यूल — ब्रांचें इसे अलग-अलग कमिट पर पॉइंट करती हैं। एक रखें।';

  @override
  String get mtDeletedByUs =>
      'इस ब्रांच पर हटाई गई, आने वाली ब्रांच में बदली गई।';

  @override
  String get mtDeletedByThem =>
      'इस ब्रांच पर बदली गई, आने वाली ब्रांच में हटाई गई।';

  @override
  String get mtAddedByUs => 'सिर्फ़ इस ब्रांच पर जोड़ी गई।';

  @override
  String get mtAddedByThem => 'सिर्फ़ आने वाली ब्रांच द्वारा जोड़ी गई।';

  @override
  String get mtBothDeleted => 'दोनों ब्रांचों पर हटाई गई।';

  @override
  String mtConflictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कॉन्फ़्लिक्ट',
      one: '$count कॉन्फ़्लिक्ट',
    );
    return '$_temp0';
  }

  @override
  String mtConflictPosition(int current, int total) {
    return 'कॉन्फ़्लिक्ट $total में से $current';
  }

  @override
  String get mtPrevConflict => 'पिछला कॉन्फ़्लिक्ट (⌥↑)';

  @override
  String get mtNextConflict => 'अगला कॉन्फ़्लिक्ट (⌥↓)';

  @override
  String get rbPick => 'इस कमिट को जैसा है वैसा रखें';

  @override
  String get rbReword => 'इस कमिट को रखें, इसका मैसेज बदलें';

  @override
  String get rbSquash => 'ऊपर वाले कमिट में मिलाएँ, दोनों मैसेज रखें';

  @override
  String get rbFixup => 'ऊपर वाले कमिट में मिलाएँ, इसका मैसेज हटाएँ';

  @override
  String get rbDrop => 'इस कमिट को पूरी तरह हटाएँ';

  @override
  String get rbExec =>
      'यहाँ एक शेल कमांड चलाएँ; विफल होने पर रीबेस रुक जाता है';

  @override
  String get rbBreak =>
      'यहाँ रुकें ताकि आप देख सकें या amend कर सकें, फिर जारी रखें';

  @override
  String get rbEdit =>
      'इस कमिट पर रुकें ताकि इसे कई हिस्सों में विभाजित किया जा सके';

  @override
  String get rbPresetAsIs => 'कमिट जैसे हैं वैसे ले जाएँ';

  @override
  String get rbPresetSquashAll => 'एक कमिट में स्क्वैश करें';

  @override
  String get rbPresetSquashKeepFirst => 'स्क्वैश करें, पहला मैसेज रखें';

  @override
  String rbSummaryAsIs(int count) {
    return 'सभी $count कमिट नए बेस पर दोबारा लागू करें। इतिहास का स्वरूप वही रहता है।';
  }

  @override
  String rbSummarySquashAll(int count) {
    return 'सभी $count को एक कमिट में मिलाएँ; सभी मैसेज एक के बाद एक रखे जाते हैं।';
  }

  @override
  String rbSummarySquashKeepFirst(int count) {
    return 'सभी $count को एक कमिट में मिलाएँ; सिर्फ़ पहला मैसेज रखा जाता है।';
  }

  @override
  String get rbTitle => 'इंटरैक्टिव रीबेस';

  @override
  String rbCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट',
      one: '$count कमिट',
    );
    return '$_temp0';
  }

  @override
  String rbCommitCountOnto(int count, String onto) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$onto पर $count कमिट',
      one: '$onto पर $count कमिट',
    );
    return '$_temp0';
  }

  @override
  String get rbStart => 'रीबेस शुरू करें';

  @override
  String get rbNeedsTwo => 'कम से कम 2 कमिट चाहिए।';

  @override
  String get rbCustomize => 'हर कमिट के लिए अनुकूलित करें';

  @override
  String get rbCustomizeHint =>
      'हर कमिट के लिए एक कार्य चुनें, या उनका क्रम बदलने के लिए खींचें।';

  @override
  String get rbAutosquash => 'fixup कमिट को उनके लक्ष्य में मिलाएँ';

  @override
  String rbAutosquashHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fixup!/squash! कमिट मिले — हर एक उस कमिट के नीचे चला जाता है जिसका वह नाम लेता है।',
      one:
          '$count fixup!/squash! कमिट मिला — यह उस कमिट के नीचे चला जाता है जिसका यह नाम लेता है।',
    );
    return '$_temp0';
  }

  @override
  String rbFoldsInto(String target) {
    return '↳ $target में';
  }

  @override
  String get rbUpdateRefs => 'स्टैक्ड ब्रांचों को भी ले जाएँ';

  @override
  String rbUpdateRefsHint(String branches) {
    return '$branches इन कमिट पर पॉइंट करती हैं और इनके साथ जाएँगी।';
  }

  @override
  String get rbAddExec => 'exec चरण जोड़ें';

  @override
  String get rbAddBreak => 'break जोड़ें';

  @override
  String get rbExecFieldHint => 'शेल कमांड, जैसे flutter test';

  @override
  String get rbRemoveStep => 'चरण हटाएँ';

  @override
  String get rbExecConfirmTitle => 'ये कमांड चलाएँ?';

  @override
  String rbExecConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ये $count कमांड कमिट के बीच रिपॉज़िटरी में ठीक वैसे ही चलते हैं जैसे लिखे हैं। किसी के विफल होने पर रीबेस वहीं रुक जाता है।',
      one:
          'यह $count कमांड कमिट के बीच रिपॉज़िटरी में ठीक वैसे ही चलता है जैसा लिखा है। विफल होने पर रीबेस वहीं रुक जाता है।',
    );
    return '$_temp0';
  }

  @override
  String get rbExecConfirmRun => 'रीबेस चलाएँ';

  @override
  String get dlgEditCommitMessage => 'कमिट मैसेज संपादित करें';

  @override
  String dlgUnsavedOne(String path) {
    return '$path में ऐसे बदलाव हैं जो डिस्क पर नहीं हैं।';
  }

  @override
  String get dlgUnsavedMany =>
      'इन फ़ाइलों में ऐसे बदलाव हैं जो डिस्क पर नहीं हैं:';

  @override
  String fteConflictBody(String name) {
    return 'जब $name यहाँ खुली थी, तब किसी और ने उसमें लिखा। सहेजने से वे बदलाव इस टेक्स्ट से बदल जाएँगे।';
  }

  @override
  String get fteCouldNotOpen => 'यह फ़ाइल नहीं खुल सकी';

  @override
  String get fteNoResults => 'कोई परिणाम नहीं';

  @override
  String get fteFind => 'ढूँढें';

  @override
  String get fteReplaceWith => 'इससे बदलें';

  @override
  String get fteMatchCase => 'केस मिलाएँ';

  @override
  String get ftePreviousMatch => 'पिछला मिलान';

  @override
  String get fteNextMatch => 'अगला मिलान';

  @override
  String get fteReplaceThis => 'यह मिलान बदलें';

  @override
  String get fteReplaceAll => 'सभी बदलें';

  @override
  String get diffEditingWorkingTree =>
      'वर्किंग ट्री का संपादन — सहेजे गए बदलाव अनस्टेज्ड रहते हैं';

  @override
  String get diffStageSelectedLines => 'चुनी गई पंक्तियाँ स्टेज करें';

  @override
  String get diffUnstageSelectedLines => 'चुनी गई पंक्तियाँ अनस्टेज करें';

  @override
  String get diffDiscardSelectedLines => 'चुनी गई पंक्तियाँ त्यागें';

  @override
  String diffUnsavedBody(String path) {
    return 'आपने $path में जो टाइप किया है वह वर्किंग ट्री में नहीं लिखा गया है।';
  }

  @override
  String get diffUncommittedWorkingTree => 'बिना कमिट किए बदलाव · वर्किंग ट्री';

  @override
  String get diffStageFile => 'फ़ाइल स्टेज करें';

  @override
  String get diffUnstageFile => 'फ़ाइल अनस्टेज करें';

  @override
  String get diffShowWholeFile => 'पूरी फ़ाइल दिखाएँ';

  @override
  String get diffOptions => 'डिफ़ विकल्प';

  @override
  String diffContextLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियाँ',
      one: '$count पंक्ति',
    );
    return 'संदर्भ: $_temp0';
  }

  @override
  String get diffWhitespaceShow => 'व्हाइटस्पेस दिखाएँ';

  @override
  String get diffWhitespaceIgnoreChange => 'व्हाइटस्पेस बदलाव अनदेखा करें';

  @override
  String get diffWhitespaceIgnoreAll => 'सभी व्हाइटस्पेस अनदेखा करें';

  @override
  String get diffWhitespaceNotice =>
      'व्हाइटस्पेस छिपा है, इसलिए यहाँ हंक और पंक्तियाँ स्टेज या त्यागी नहीं जा सकतीं। उनका उपयोग करने के लिए व्हाइटस्पेस दिखाएँ।';

  @override
  String get diffWhitespaceOnly => 'सिर्फ़ व्हाइटस्पेस बदला है';

  @override
  String get diffMoreActions => 'और कार्य';

  @override
  String get diffViewInline => 'इनलाइन';

  @override
  String get diffViewSplit => 'स्प्लिट';

  @override
  String get diffCouldNotLoad => 'डिफ़ लोड नहीं हो सका';

  @override
  String get lfsBadge => 'LFS';

  @override
  String get lfsBadgeTooltip => 'Git LFS के साथ सहेजी गई';

  @override
  String get lfsCardModified => 'LFS ऑब्जेक्ट';

  @override
  String get lfsCardAdded => 'जोड़ा गया LFS ऑब्जेक्ट';

  @override
  String get lfsCardDeleted => 'हटाया गया LFS ऑब्जेक्ट';

  @override
  String get lfsCardMovedIn => 'LFS में ले जाया गया';

  @override
  String get lfsCardMovedOut => 'LFS से बाहर ले जाया गया';

  @override
  String get lfsDownloaded => 'डाउनलोड हो चुका';

  @override
  String get lfsNotDownloaded => 'डाउनलोड नहीं हुआ';

  @override
  String get lfsToolMissing =>
      'git-lfs इंस्टॉल नहीं है — फ़ाइलें पॉइंटर के रूप में दिखती हैं';

  @override
  String get lfsMismatch =>
      'LFS द्वारा ट्रैक की गई, लेकिन सामान्य blob के रूप में सहेजी गई';

  @override
  String get lfsShowTextDiff => 'टेक्स्ट डिफ़ दिखाएँ';

  @override
  String get lfsBannerText =>
      'यह रिपॉज़िटरी फ़ाइलें Git LFS के साथ सहेजती है, लेकिन git-lfs इंस्टॉल नहीं है। इसे इंस्टॉल करने तक फ़ाइलें पॉइंटर के रूप में दिखेंगी।';

  @override
  String get lfsBannerDismiss => 'ख़ारिज करें';

  @override
  String get lfsInstallHomebrew =>
      'इसे `brew install git-lfs` से इंस्टॉल करें, फिर `git lfs install` चलाएँ।';

  @override
  String get lfsInstallGitForWindows =>
      'Git for Windows में यह शामिल है — Git LFS चुनकर दोबारा इंस्टॉल करें, फिर `git lfs install` चलाएँ।';

  @override
  String get lfsInstallPackageManager =>
      'अपने पैकेज मैनेजर से git-lfs इंस्टॉल करें, फिर `git lfs install` चलाएँ।';

  @override
  String get lfsOpPull => 'LFS फ़ाइलें पुल करें';

  @override
  String get lfsOpFetchAll => 'सभी LFS ऑब्जेक्ट फ़ेच करें';

  @override
  String get lfsOpPrune => 'LFS ऑब्जेक्ट प्रून करें…';

  @override
  String lfsPointerStrip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count LFS फ़ाइलें डाउनलोड नहीं हुई हैं',
      one: '$count LFS फ़ाइल डाउनलोड नहीं हुई है',
    );
    return '$_temp0';
  }

  @override
  String get lfsDownload => 'डाउनलोड करें';

  @override
  String get lfsNoRemote => 'डाउनलोड करने के लिए कोई रिमोट नहीं';

  @override
  String get lfsDownloadUnsafePath =>
      'इस फ़ाइल के नाम के कारण इसे अकेले डाउनलोड नहीं किया जा सकता — LFS फ़ाइलें पुल करें का उपयोग करें।';

  @override
  String get lfsPruneNothing => 'प्रून करने को कुछ नहीं';

  @override
  String get lfsPruneUnreadable => 'प्रून का पूर्वावलोकन नहीं हो सका';

  @override
  String get lfsPruneTitle => 'LFS ऑब्जेक्ट प्रून करें';

  @override
  String lfsPruneBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डाउनलोड किए गए LFS ऑब्जेक्ट हटाएँ?',
      one: '$count डाउनलोड किया गया LFS ऑब्जेक्ट हटाएँ?',
    );
    return '$_temp0 हाल के कमिट को इनकी ज़रूरत नहीं है और इन्हें फिर से डाउनलोड किया जा सकता है।';
  }

  @override
  String get lfsPruneConfirm => 'प्रून करें';

  @override
  String lfsTrackExtension(String pattern) {
    return '$pattern को LFS से ट्रैक करें';
  }

  @override
  String get lfsTrackFile => 'इस फ़ाइल को LFS से ट्रैक करें';

  @override
  String get lfsUntrack => 'LFS से ट्रैक करना बंद करें…';

  @override
  String get lfsUntrackTitle => 'LFS से ट्रैक करना बंद करें';

  @override
  String get lfsUntrackBody =>
      '.gitattributes से हटाने के लिए पैटर्न चुनें। जो फ़ाइलें पहले से LFS में सहेजी हैं, वे वहीं रहेंगी।';

  @override
  String lfsConvertOffer(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट की गई फ़ाइलें मेल खाती हैं लेकिन LFS में नहीं हैं',
      one: '$count कमिट की गई फ़ाइल मेल खाती है लेकिन LFS में नहीं है',
    );
    return '$_temp0';
  }

  @override
  String get lfsConvertAction => 'बदलें…';

  @override
  String get lfsConvertTitle => 'फ़ाइलों को LFS में बदलें';

  @override
  String get lfsConvertBody =>
      'इससे ये फ़ाइलें LFS पॉइंटर के रूप में स्टेज होती हैं, साथ में .gitattributes का वह बदलाव भी जो इन्हें ऐसा बनाता है, और इनमें आपके किए गए संपादन भी। कुछ भी कमिट नहीं होता।';

  @override
  String lfsConvertMore(int count) {
    return 'और $count अन्य';
  }

  @override
  String get lfsConvertConfirm => 'LFS के रूप में स्टेज करें';

  @override
  String get lfsPushHookTitle => 'LFS हुक इंस्टॉल नहीं हैं';

  @override
  String get lfsPushHookBody =>
      'यह रिपॉज़िटरी फ़ाइलें Git LFS के साथ सहेजती है, लेकिन यहाँ से पुश करने पर सिर्फ़ पॉइंटर अपलोड होंगे — LFS हुक इंस्टॉल नहीं हैं।';

  @override
  String get lfsPushInstallAndPush => 'LFS हुक इंस्टॉल करें और पुश करें';

  @override
  String get lfsPushHookNotRunnable =>
      'pre-push हुक मौजूद है, लेकिन git इसे नहीं चलाएगा क्योंकि फ़ाइल एक्ज़ीक्यूटेबल नहीं है। कुछ भी पुश नहीं हुआ।';

  @override
  String get lfsLockChipYou => 'आप';

  @override
  String lfsLockTooltip(String owner, String age) {
    return '$owner द्वारा लॉक · $age';
  }

  @override
  String get lfsLockFile => 'फ़ाइल लॉक करें';

  @override
  String get lfsUnlockFile => 'फ़ाइल अनलॉक करें';

  @override
  String get lfsForceUnlock => 'फ़ोर्स से अनलॉक करें…';

  @override
  String get lfsForceUnlockTitle => 'किसी और का लॉक तोड़ें';

  @override
  String lfsForceUnlockBody(String owner, String age) {
    return '$owner द्वारा लॉक ($age)। लॉक तोड़ने से वे अपने बदलाव पुश करने से नहीं रुकते, और उनका काम खो सकता है।';
  }

  @override
  String get lfsForceUnlockConfirm => 'लॉक तोड़ें';

  @override
  String get lfsLocksSection => 'लॉक';

  @override
  String get lfsLocksYours => 'आपके';

  @override
  String get lfsLocksOthers => 'अन्य';

  @override
  String get lfsLocksRefresh => 'रीफ़्रेश करें';

  @override
  String get lfsLocksStale =>
      'लॉक रीफ़्रेश नहीं हो सके — आख़िरी ज्ञात सूची दिखाई जा रही है';

  @override
  String lfsLocksMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'और $count अन्य',
      one: 'और $count अन्य',
    );
    return '$_temp0';
  }

  @override
  String lfsLocksMoreAtLeast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'और $count+ अन्य',
      one: 'और $count+ अन्य',
    );
    return '$_temp0';
  }

  @override
  String lfsLockTooltipNoAge(String owner) {
    return '$owner द्वारा लॉक';
  }

  @override
  String lfsForceUnlockBodyNoAge(String owner) {
    return '$owner द्वारा लॉक। लॉक तोड़ने से वे अपने बदलाव पुश करने से नहीं रुकते, और उनका काम खो सकता है।';
  }

  @override
  String lfsLocksRefreshedAt(String age) {
    return 'आख़िरी रीफ़्रेश: $age';
  }

  @override
  String get lfsLocksUnsupported =>
      'इस रिपॉज़िटरी का सर्वर फ़ाइल लॉक का समर्थन नहीं करता।';

  @override
  String get lfsPushLockedTitle => 'फ़ाइलें किसी और ने लॉक की हैं';

  @override
  String get lfsPushLockedBody =>
      'ये फ़ाइलें किसी और ने लॉक की हैं। इनमें बदलाव पुश करने से उनका काम ओवरराइट हो सकता है।';

  @override
  String get lfsPushAnyway => 'फिर भी पुश करें';

  @override
  String get lfsPushToolTitle => 'git-lfs इंस्टॉल नहीं है';

  @override
  String get lfsPushToolBody =>
      'यह रिपॉज़िटरी फ़ाइलें Git LFS के साथ सहेजती है। git-lfs के बिना पुश करने पर पॉइंटर बिना सामग्री के अपलोड होते हैं।';

  @override
  String get diffCouldNotStage => 'स्टेज नहीं हो सका';

  @override
  String get diffCouldNotUnstage => 'अनस्टेज नहीं हो सका';

  @override
  String get diffCouldNotDiscard => 'त्यागा नहीं जा सका';

  @override
  String get diffStageHunk => 'हंक स्टेज करें';

  @override
  String get diffUnstageHunk => 'हंक अनस्टेज करें';

  @override
  String get diffDiscardHunk => 'हंक त्यागें';

  @override
  String get diffUnstagedLabel => 'अनस्टेज्ड';

  @override
  String get diffStagedLabel => 'स्टेज्ड';

  @override
  String get fepOpenAFile => 'संपादित करने के लिए कोई फ़ाइल खोलें';

  @override
  String get fepDeletedOnDisk => 'डिस्क पर हटाई गई — सहेजना अक्षम है';

  @override
  String get pnpNewFileMenu => 'नई फ़ाइल…';

  @override
  String get pnpNewFolderMenu => 'नया फ़ोल्डर…';

  @override
  String get pnpRenameMenu => 'नाम बदलें…';

  @override
  String get pnpDeleteMenu => 'हटाएँ…';

  @override
  String get pnpStage => 'स्टेज करें';

  @override
  String get pnpUnstage => 'अनस्टेज करें';

  @override
  String get pnpDiscardMenu => 'बदलाव त्यागें…';

  @override
  String get pnpShowHistory => 'इतिहास दिखाएँ';

  @override
  String get pnpRevealInFinder => 'Finder में दिखाएँ';

  @override
  String get pnpShowInExplorer => 'Explorer में दिखाएँ';

  @override
  String get pnpOpenContainingFolder => 'संबंधित फ़ोल्डर खोलें';

  @override
  String get pnpNewFile => 'नई फ़ाइल';

  @override
  String get pnpNewFolder => 'नया फ़ोल्डर';

  @override
  String get pnpDeleteFolderBody =>
      'फ़ोल्डर और उसमें मौजूद सब कुछ डिस्क से हटा दिया जाता है, सिर्फ़ git से नहीं।';

  @override
  String get pnpDeleteFileBody =>
      'फ़ाइल डिस्क से हटा दी जाती है, सिर्फ़ git से नहीं।';

  @override
  String get pnpDiscardUntrackedBody =>
      'फ़ाइल अनट्रैक्ड है, इसलिए त्यागने से यह हट जाएगी।';

  @override
  String get pnpDiscardTrackedBody =>
      'फ़ाइल आख़िरी कमिट वाली स्थिति में लौट जाती है।';

  @override
  String get pnpCouldNotOpenFileManager => 'फ़ाइल मैनेजर नहीं खुल सका';

  @override
  String get pnpOperationFailed => 'ऑपरेशन विफल रहा';

  @override
  String pnpMore(int count) {
    return '…$count और';
  }

  @override
  String get pnpProject => 'प्रोजेक्ट';

  @override
  String get pnpShowIgnored => 'अनदेखी फ़ाइलें दिखाएँ';

  @override
  String get pnpHideIgnored => 'अनदेखी फ़ाइलें छिपाएँ';

  @override
  String get prefsTabUpdates => 'अपडेट';

  @override
  String updateBannerAvailable(String version) {
    return 'Mergelio $version उपलब्ध है';
  }

  @override
  String get updateBannerDownloading => 'अपडेट डाउनलोड हो रहा है…';

  @override
  String get updateBannerReady => 'अपडेट इंस्टॉल के लिए तैयार है';

  @override
  String get updateActionDownload => 'डाउनलोड करें';

  @override
  String get updateActionInstall => 'इंस्टॉल करें और रीस्टार्ट करें';

  @override
  String get updateActionNotes => 'रिलीज़ नोट्स';

  @override
  String get updateActionSkip => 'यह वर्ज़न छोड़ें';

  @override
  String get updateActionLater => 'बाद में';

  @override
  String get updateBlockedBusy => 'मौजूदा ऑपरेशन पूरा होने की प्रतीक्षा है';

  @override
  String get updateManualNone => 'Mergelio अप टू डेट है';

  @override
  String get updateManualFailed => 'अपडेट की जाँच नहीं हो सकी';

  @override
  String get updateLinuxHint => 'इसे अपने पैकेज मैनेजर से इंस्टॉल करें';

  @override
  String get updateConsentTitle => 'अपडेट की जाँच करें?';

  @override
  String get updateConsentBody =>
      'Mergelio दिन में एक बार GitHub पर नई रिलीज़ की जाँच कर सकता है। कोई खाता नहीं, कोई पहचानकर्ता नहीं, आपकी रिपॉज़िटरी के बारे में कुछ भी नहीं भेजा जाता।';

  @override
  String get updateConsentYes => 'अपडेट की जाँच करें';

  @override
  String get updateConsentNo => 'जाँच न करें';

  @override
  String updatePrefsCurrent(String version) {
    return 'मौजूदा वर्ज़न: $version';
  }

  @override
  String get updatePrefsAuto => 'अपडेट की अपने-आप जाँच करें';

  @override
  String get updatePrefsCheckNow => 'अभी जाँचें';

  @override
  String updatePrefsLastCheck(String when) {
    return 'आख़िरी जाँच: $when';
  }

  @override
  String get updatePrefsNever => 'कभी नहीं';

  @override
  String get askpassTitle => 'ऑथेंटिकेशन आवश्यक है';

  @override
  String get askpassFallback => 'अपने क्रेडेंशियल दर्ज करें';

  @override
  String get askpassSubmit => 'OK';

  @override
  String get askpassYes => 'हाँ';

  @override
  String get askpassNo => 'नहीं';

  @override
  String get forgeAgoNow => 'अभी';

  @override
  String forgeAgoMinutes(int n) {
    return '$n मि.';
  }

  @override
  String forgeAgoHours(int n) {
    return '$n घं.';
  }

  @override
  String forgeAgoDays(int n) {
    return '$n दिन';
  }

  @override
  String get bisectAwaitingGood =>
      'Bisect जारी है। कोई ऐसा कमिट चिह्नित करें जो आपको पता है कि सही है।';

  @override
  String bisectRevisionsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिविज़न बाक़ी',
      one: '$count रिविज़न बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String bisectStepsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count चरण',
      one: 'लगभग $count चरण',
    );
    return '$_temp0';
  }

  @override
  String bisectTesting(String sha) {
    return '$sha की जाँच हो रही है';
  }

  @override
  String get bisectGood => 'सही';

  @override
  String get bisectBad => 'ख़राब';

  @override
  String get bisectSkip => 'छोड़ें';

  @override
  String get bisectReset => 'Bisect रीसेट करें';

  @override
  String get bisectLog => 'लॉग';

  @override
  String get bisectLogFailed => 'bisect लॉग पढ़ा नहीं जा सका।';

  @override
  String get bisectLogEmpty => 'अभी तक कोई निर्णय दर्ज नहीं हुआ।';

  @override
  String get bisectFirstBadTitle => 'पहला ख़राब कमिट';

  @override
  String get bisectJumpToCommit => 'कमिट पर जाएँ';

  @override
  String get bisectCopySha => 'SHA कॉपी करें';

  @override
  String get bisectCopyFixup => 'fixup! कॉपी करें';

  @override
  String get bisectRevertCommit => 'यह कमिट रिवर्ट करें';

  @override
  String get bisectRevertNotLoaded =>
      'यह कमिट लोड किए गए इतिहास से बाहर है। इसे लोड करने के लिए ग्राफ़ स्क्रॉल करें, फिर इसकी पंक्ति से इसे रिवर्ट करें।';

  @override
  String get bisectPillGood => 'सही';

  @override
  String get bisectPillBad => 'ख़राब';

  @override
  String get bisectPillSkip => 'छोड़ा';

  @override
  String get bisectMenuStart => 'यहाँ से bisect शुरू करें';

  @override
  String get bisectMenuGood => 'सही के रूप में चिह्नित करें';

  @override
  String get bisectMenuBad => 'ख़राब के रूप में चिह्नित करें';

  @override
  String get bisectMenuSkip => 'यह कमिट छोड़ें';

  @override
  String get bisectQuitTitle => 'Bisect जारी है';

  @override
  String get bisectQuitBody =>
      'बाहर निकलने या इस रिपॉज़िटरी को बंद करने पर यह डिटैच्ड HEAD पर रह जाएगी। पहले bisect रीसेट करें?';

  @override
  String get bisectQuitAnyway => 'फिर भी जारी रखें';

  @override
  String get bisectNoMarks =>
      'Bisect जारी है। शुरू करने के लिए एक ख़राब कमिट चिह्नित करें।';

  @override
  String get bisectUnreadable => 'Bisect की स्थिति पढ़ी नहीं जा सकी';

  @override
  String get bisectRun => 'कमांड चलाएँ…';

  @override
  String get bisectRunTitle => 'bisect के लिए कमांड चलाएँ';

  @override
  String get bisectRunHint => 'हर कमिट की जाँच के लिए कमांड';

  @override
  String get bisectRunWillExecute => 'यह चलेगा:';

  @override
  String get bisectRunTreeWarning =>
      'ट्रैक की गई फ़ाइलों को बदलने वाला कमांड रन को बिगाड़ देगा।';

  @override
  String get bisectRunStart => 'चलाएँ';

  @override
  String bisectRunning(String command) {
    return '$command चल रहा है';
  }

  @override
  String get bisectRunExhausted =>
      'बाक़ी सभी कमिट छोड़ दिए गए, इसलिए git इसे और सीमित नहीं कर सकता।';

  @override
  String get bisectRunUnrunnable =>
      'आपका कमांड चलाया नहीं जा सका। जाँचें कि वह मौजूद है और एक्ज़ीक्यूटेबल है।';

  @override
  String get bisectRunTreeDirtied =>
      'आपके कमांड ने ट्रैक की गई फ़ाइलें बदल दीं, इसलिए git अगला कमिट चेकआउट नहीं कर सका।';

  @override
  String get bisectRunCancelled =>
      'रन रद्द किया गया। अब तक दर्ज किए गए चिह्न रखे गए हैं।';

  @override
  String get mntTitle => 'रिपॉज़िटरी रखरखाव';

  @override
  String get mntPaletteOpen => 'रिपॉज़िटरी रखरखाव…';

  @override
  String get bcTitle => 'ब्रांचें साफ़ करें';

  @override
  String get bcOpen => 'ब्रांचें साफ़ करें…';

  @override
  String get mntStorage => 'स्टोरेज';

  @override
  String mntStorageTotal(String size) {
    return 'Git डेटा: $size';
  }

  @override
  String get mntPacks => 'पैक';

  @override
  String mntPackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पैक',
      one: '$count पैक',
    );
    return '$_temp0';
  }

  @override
  String get mntLoose => 'लूज़ ऑब्जेक्ट';

  @override
  String mntLooseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऑब्जेक्ट',
      one: '$count ऑब्जेक्ट',
    );
    return '$_temp0';
  }

  @override
  String get mntLfs => 'LFS ऑब्जेक्ट';

  @override
  String get mntOther => 'अन्य git डेटा';

  @override
  String get mntStorageNote => 'वर्किंग ट्री की फ़ाइलें नहीं गिनी जातीं।';

  @override
  String mntReadFailed(String error) {
    return 'इसे पढ़ा नहीं जा सका: $error';
  }

  @override
  String get mntBlobs => 'इतिहास की सबसे बड़ी फ़ाइलें';

  @override
  String get mntBlobsIntro =>
      'रिपॉज़िटरी के इतिहास के हर ऑब्जेक्ट को स्कैन करता है। बड़ी रिपॉज़िटरी पर इसमें कई मिनट लग सकते हैं।';

  @override
  String get mntScan => 'स्कैन करें';

  @override
  String get mntRescan => 'फिर से स्कैन करें';

  @override
  String get mntScanning => 'इतिहास स्कैन हो रहा है…';

  @override
  String mntScannedAt(String when) {
    return '$when स्कैन किया गया';
  }

  @override
  String get mntScanStale =>
      'पुराना: इस स्कैन के बाद ब्रांचें या टैग बदल गए हैं';

  @override
  String mntScanFailed(String error) {
    return 'स्कैन विफल रहा: $error';
  }

  @override
  String get mntNoBlobs => 'इतिहास में कोई फ़ाइल नहीं।';

  @override
  String get mntNoPath => '(कोई पाथ नहीं)';

  @override
  String get mntNoCommit => 'किसी भी ब्रांच या टैग के इतिहास में नहीं';

  @override
  String get mntBranches => 'ब्रांचें';

  @override
  String mntMergedInto(String trunk, int days) {
    return '$trunk में मर्ज हो चुकी हैं, या $days दिनों से छुई नहीं गईं, या उनका अपस्ट्रीम अब नहीं है।';
  }

  @override
  String get mntNoBranches => 'कोई मर्ज की गई या पुरानी ब्रांच नहीं।';

  @override
  String get mntTagMerged => 'मर्ज हो चुकी';

  @override
  String get mntTagStale => 'पुरानी';

  @override
  String get mntTagGone => 'अपस्ट्रीम नहीं है';

  @override
  String mntHeldBy(String path) {
    return '$path में चेकआउट है';
  }

  @override
  String get mntSelectAll => 'सभी चुनें';

  @override
  String get mntSelectMerged => 'मर्ज की गई चुनें';

  @override
  String mntDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ब्रांचें हटाएँ',
      one: '$count ब्रांच हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String get mntDeleteTitle => 'ब्रांचें हटाएँ';

  @override
  String mntDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ब्रांचें हटाएँ?',
      one: '$count ब्रांच हटाएँ?',
    );
    return '$_temp0 पूर्ववत करने से वे वापस आ जाती हैं।';
  }

  @override
  String get mntDeleteForce =>
      'ये मर्ज नहीं हुई हैं और फ़ोर्स से हटा दी जाएँगी। इनके कमिट सिर्फ़ reflog के ज़रिए पहुँच में रहेंगे:';

  @override
  String get mntDeleteConfirm => 'हटाएँ';

  @override
  String get mntWorktrees => 'वर्कट्री';

  @override
  String mntPrunable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्कट्री ग़ायब डायरेक्टरी पर पॉइंट करते हैं',
      one: '$count वर्कट्री एक ग़ायब डायरेक्टरी पर पॉइंट करता है',
    );
    return '$_temp0';
  }

  @override
  String get mntNoPrunable => 'प्रून करने को कुछ नहीं।';

  @override
  String get mntPrune => 'प्रून करें…';

  @override
  String get mntReflog => 'Reflog';

  @override
  String mntReflogExpiry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अगला gc $count reflog एंट्री एक्सपायर करेगा।',
      one: 'अगला gc $count reflog एंट्री एक्सपायर करेगा।',
      zero: 'अगला gc कोई भी reflog एंट्री एक्सपायर नहीं करेगा।',
    );
    return '$_temp0';
  }

  @override
  String get mntHousekeeping => 'साफ़-सफ़ाई';

  @override
  String get mntHousekeepingHint =>
      'ऑब्जेक्ट को रीपैक करता है और उन अप्राप्य ऑब्जेक्ट को हटाता है जिन्हें git एक्सपायर मानता है। Mergelio इसे कभी अपने-आप नहीं चलाता।';

  @override
  String get mntRunGc => 'gc चलाएँ';

  @override
  String get mntRunMaintenance => 'maintenance चलाएँ';

  @override
  String get mntGcTitle => 'git gc चलाएँ?';

  @override
  String get mntGcBody =>
      'git gc रिपॉज़िटरी को रीपैक करता है और अपनी expiry सेटिंग्स से पुराने अप्राप्य ऑब्जेक्ट हटा देता है। इसमें कुछ समय लग सकता है और इसे स्टेटस बार से रद्द किया जा सकता है।';

  @override
  String get mntMaintenanceTitle => 'git maintenance चलाएँ?';

  @override
  String get mntMaintenanceBody =>
      'इस रिपॉज़िटरी के config में सक्षम रखरखाव कार्य चलाता है (कोई सेट न हो तो gc)। इसमें कुछ समय लग सकता है और इसे स्टेटस बार से रद्द किया जा सकता है।';

  @override
  String get mntRun => 'चलाएँ';

  @override
  String mntSizeChange(String before, String after) {
    return 'Git डेटा: $before → $after';
  }

  @override
  String mntHeldByPrunable(String path) {
    return '$path में चेकआउट है, जो अब मौजूद नहीं है। पहले वर्कट्री प्रून करें।';
  }

  @override
  String get mntShowCommit => 'इस कमिट को ग्राफ़ में दिखाएँ';

  @override
  String get bdSideBySide => 'साथ-साथ';

  @override
  String get bdSwipe => 'स्वाइप';

  @override
  String get bdOnionSkin => 'ओनियन स्किन';

  @override
  String get bdDifference => 'अंतर';

  @override
  String get bdBefore => 'पहले';

  @override
  String get bdAfter => 'बाद में';

  @override
  String get bdTooLarge => 'पूर्वावलोकन के लिए बहुत बड़ी';

  @override
  String get bdUnavailable => 'पूर्वावलोकन उपलब्ध नहीं';

  @override
  String get bdNothingToShow => 'किसी भी तरफ़ दिखाने को कुछ नहीं';

  @override
  String bdHexPreview(int count) {
    return 'पहले $count बाइट';
  }

  @override
  String get stTitle => 'स्टैश';

  @override
  String stBase(String sha) {
    return '$sha पर बनाया गया';
  }

  @override
  String get stUntrackedFiles => 'अनट्रैक्ड फ़ाइलें';

  @override
  String get stNoChanges => 'इस स्टैश में कोई बदलाव नहीं है';

  @override
  String get stCouldNotRead => 'स्टैश पढ़ा नहीं जा सका';

  @override
  String get stRename => 'नाम बदलें';

  @override
  String get stRenameMenu => 'नाम बदलें…';

  @override
  String stRenameTitle(String ref) {
    return '$ref का नाम बदलें';
  }

  @override
  String get stRenameLabel => 'मैसेज';

  @override
  String get stBranch => 'ब्रांच…';

  @override
  String get stBranchMenu => 'स्टैश से ब्रांच बनाएँ…';

  @override
  String stBranchTitle(String ref) {
    return '$ref से ब्रांच बनाएँ';
  }

  @override
  String get stBranchLabel => 'नई ब्रांच का नाम';

  @override
  String get stBranchConfirm => 'ब्रांच बनाएँ';

  @override
  String get stApplyFile => 'वर्किंग ट्री पर लागू करें';

  @override
  String get stApplyHunk => 'हंक लागू करें';

  @override
  String get ropKeepIndex => 'स्टेज किए गए बदलाव जगह पर रखें';

  @override
  String get ropIncludeUntracked => 'अनट्रैक्ड फ़ाइलें शामिल करें';

  @override
  String get ropStashFiles => 'स्टैश करने के लिए फ़ाइलें';

  @override
  String get ropNothingToStash => 'स्टैश करने को कुछ नहीं';

  @override
  String get rvTitle => 'समीक्षा';

  @override
  String get rvPickTitle => 'ब्रांचों की समीक्षा करें';

  @override
  String get rvBase => 'Base';

  @override
  String get rvHead => 'Head';

  @override
  String get rvSideHint => 'ब्रांच, टैग, रिमोट ब्रांच या कमिट';

  @override
  String get rvWorktreeNote =>
      'वर्कट्री को उसके आख़िरी कमिट पर पढ़ा जाता है; उसके बिना कमिट किए संपादन समीक्षा का हिस्सा नहीं होते।';

  @override
  String rvNotACommit(String ref) {
    return '\"$ref\" इस रिपॉज़िटरी में कोई कमिट नहीं है';
  }

  @override
  String get rvOpen => 'समीक्षा खोलें';

  @override
  String get rvSwap => 'base और head अदला-बदली करें';

  @override
  String get rvModeThreeDot => 'ब्रांच पॉइंट से';

  @override
  String get rvModeTwoDot => 'टिप से टिप';

  @override
  String rvThreeDotCaption(String range, String head, String base) {
    return '$range: $head ने $base से अलग होने के बाद क्या बदला, जैसा पुल रिक्वेस्ट दिखाती है।';
  }

  @override
  String rvTwoDotCaption(String range, String base, String head) {
    return '$range: $base और $head के टिप के बीच हर अंतर, जिनमें सिर्फ़ $base पर किए गए बदलाव भी शामिल हैं।';
  }

  @override
  String rvAheadBehind(String head, int ahead, int behind, String base) {
    return '$head, $base से $ahead आगे, $behind पीछे है';
  }

  @override
  String rvFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें',
      one: '1 फ़ाइल',
    );
    return '$_temp0';
  }

  @override
  String rvViewedCount(int viewed, int total) {
    return '$total में से $viewed देखी गईं';
  }

  @override
  String get rvViewed => 'देखी गई';

  @override
  String rvCommits(int count) {
    return 'कमिट ($count)';
  }

  @override
  String rvCommitsTruncated(int count) {
    return 'सबसे नए $count दिखाए जा रहे हैं';
  }

  @override
  String get rvNoCommits => 'head में ऐसा कोई कमिट नहीं जो base में न हो';

  @override
  String get rvFiles => 'फ़ाइलें';

  @override
  String rvNoMergeBase(String base, String head) {
    return '$base और $head का कोई साझा इतिहास नहीं है, इसलिए पढ़ने के लिए कोई ब्रांच पॉइंट नहीं है। टिप से टिप अब भी दिखाता है कि वे कैसे अलग हैं।';
  }

  @override
  String get rvUseTwoDot => 'टिप से टिप दिखाएँ';

  @override
  String get rvNoChanges => 'कोई फ़ाइल बदलाव नहीं';

  @override
  String get rvCouldNotRead => 'समीक्षा पढ़ी नहीं जा सकी';

  @override
  String get rvCouldNotReadFile => 'इस फ़ाइल का डिफ़ पढ़ा नहीं जा सका';

  @override
  String get rvCollapseAll => 'सभी संक्षिप्त करें';

  @override
  String get rvExpandAll => 'सभी विस्तृत करें';

  @override
  String rvLargeDiff(int count) {
    return 'बड़ा डिफ़ ($count पंक्तियाँ)। देखने के लिए विस्तृत करें।';
  }

  @override
  String get rvBinary =>
      'बाइनरी या LFS फ़ाइल। तुलना करने के लिए इसे डिफ़ व्यूअर में खोलें।';

  @override
  String get rvNoContentChange => 'सामग्री बदले बिना नाम बदला गया';

  @override
  String get rvOpenInDiff => 'डिफ़ व्यूअर में खोलें';

  @override
  String get rvPrDescription => 'विवरण';

  @override
  String get rvPrNoDescription => 'कोई विवरण नहीं दिया गया।';

  @override
  String get rvPrChecksTitle => 'चेक';

  @override
  String get ciRefresh => 'जाँचें रीफ़्रेश करें';

  @override
  String get ciShowLog => 'लॉग दिखाएँ';

  @override
  String get ciLogLive => 'लाइव';

  @override
  String get ciLogNoOutput => 'अभी कोई आउटपुट नहीं';

  @override
  String ciLogNeedsToken(String forge) {
    return '$forge जॉब लॉग केवल कनेक्ट किए गए खाते को दिखाता है। प्राथमिकताएँ → क्रेडेंशियल में कनेक्ट करें।';
  }

  @override
  String get ciLogAfterFinish => 'जॉब पूरा होते ही लॉग यहाँ दिखेगा।';

  @override
  String get ciLogTruncated => 'लंबे लॉग का अंत दिखाया जा रहा है।';

  @override
  String get ciOpenFullLog => 'पूरा लॉग खोलें';

  @override
  String cpBranchConflicts(String into, int count) {
    return '$into में मर्ज करने पर इतनी फ़ाइलों में टकराव होगा: $count';
  }

  @override
  String cpPullConflicts(int count) {
    return 'पुल करने पर इतनी फ़ाइलों में टकराव होगा: $count';
  }

  @override
  String cpReviewConflicts(String target, int count) {
    return '$target में मर्ज करने पर इतनी फ़ाइलों में टकराव होगा: $count (स्थानीय रूप से जाँचा गया)';
  }

  @override
  String cpReviewClean(String target) {
    return '$target में बिना टकराव के मर्ज होता है (स्थानीय रूप से जाँचा गया)';
  }

  @override
  String cpMoreFiles(int count) {
    return 'और $count';
  }

  @override
  String get ciBadgeFailed => 'CI विफल';

  @override
  String get ciBadgePassed => 'CI सफल';

  @override
  String get ciBadgeRunning => 'CI चल रहा है';

  @override
  String get ciBadgeMixed => 'CI मिले-जुले परिणामों के साथ पूरा हुआ';

  @override
  String get ciStatusesRun => 'कमिट स्थितियाँ';

  @override
  String get ciRerunJob => 'जॉब फिर से चलाएँ';

  @override
  String ciRerunJobDone(String job) {
    return '$job फिर से चल रहा है';
  }

  @override
  String get ciCouldNotOpen => 'पेज नहीं खुल सका';

  @override
  String rvPrChecks(int count) {
    return 'चेक ($count)';
  }

  @override
  String get rvPrNoChecks => 'इस कमिट के लिए कोई चेक रिपोर्ट नहीं हुआ';

  @override
  String get rvPrHeadMoved =>
      'इस समीक्षा के खुलने के बाद रिक्वेस्ट में नए कमिट आए हैं। उन्हें देखने के लिए इसे फिर से खोलें।';

  @override
  String rvPrRetargeted(String now, String was) {
    return 'रिक्वेस्ट अब $now को लक्षित करती है; यह समीक्षा इसे $was के सापेक्ष पढ़ती है। $now से तुलना के लिए इसे फिर से खोलें।';
  }

  @override
  String get rvPrNoForge =>
      'Mergelio यह रिक्वेस्ट पढ़ नहीं सका: origin अब किसी पहचाने गए forge पर नहीं है।';

  @override
  String get issueViewNoForge =>
      'Mergelio यह इशू पढ़ नहीं सका: origin अब किसी पहचाने गए forge पर नहीं है।';

  @override
  String get rvPrStateOpen => 'खुली';

  @override
  String get rvPrStateDraft => 'ड्राफ़्ट';

  @override
  String get rvPrStateMerged => 'मर्ज हुई';

  @override
  String get rvPrStateClosed => 'बंद';

  @override
  String get rvCheckQueued => 'कतार में';

  @override
  String get rvCheckRunning => 'चल रहा है';

  @override
  String get rvCheckSuccess => 'सफल';

  @override
  String get rvCheckFailure => 'विफल';

  @override
  String get rvCheckCancelled => 'रद्द';

  @override
  String get rvCheckSkipped => 'छोड़ा गया';

  @override
  String get rvCheckUnknown => 'अज्ञात स्थिति';

  @override
  String get rvFileHistoryAtHead => 'head पर फ़ाइल इतिहास';

  @override
  String get rvBlameAtHead => 'head पर blame';

  @override
  String get rvExport => 'पैच एक्सपोर्ट करें';

  @override
  String get rvSavePatches => 'पैच फ़ाइलों के रूप में सहेजें…';

  @override
  String get rvCopyPatch => 'पैच के रूप में कॉपी करें';

  @override
  String rvPatchesSaved(int count, String dir) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पैच $dir में सहेजे गए',
      one: '1 पैच $dir में सहेजा गया',
    );
    return '$_temp0';
  }

  @override
  String get rvPatchCopied => 'पैच कॉपी हो गया';

  @override
  String get rvExportFailed => 'पैच एक्सपोर्ट नहीं हो सके';

  @override
  String get rvOpenPr => 'पुल रिक्वेस्ट खोलें';

  @override
  String get rvOpenMr => 'मर्ज रिक्वेस्ट खोलें';

  @override
  String get rvKindBranch => 'ब्रांच';

  @override
  String get rvKindRemote => 'रिमोट';

  @override
  String get rvKindTag => 'टैग';

  @override
  String get rvKindWorktree => 'वर्कट्री';

  @override
  String get rvReviewAgainstCurrent => 'मौजूदा के सापेक्ष समीक्षा करें';

  @override
  String get rvPaletteReview => 'ब्रांचों की समीक्षा करें…';

  @override
  String rvNoOpenPr(String branch) {
    return '$branch के लिए कोई एक खुली पुल रिक्वेस्ट नहीं';
  }

  @override
  String rvNoOpenMr(String branch) {
    return '$branch के लिए कोई एक खुली मर्ज रिक्वेस्ट नहीं';
  }

  @override
  String get rvPrLookupFailed => 'पुल रिक्वेस्ट खोजी नहीं जा सकी';

  @override
  String get rvMrLookupFailed => 'मर्ज रिक्वेस्ट खोजी नहीं जा सकी';

  @override
  String get sigGood => 'सत्यापित सिग्नेचर';

  @override
  String get sigUntrusted => 'मान्य, अविश्वसनीय की';

  @override
  String get sigExpired => 'एक्सपायर्ड सिग्नेचर';

  @override
  String get sigExpiredKey => 'एक्सपायर्ड की';

  @override
  String get sigRevoked => 'रद्द की गई की';

  @override
  String get sigBad => 'ख़राब सिग्नेचर';

  @override
  String get sigUnverifiable => 'सिग्नेचर सत्यापित नहीं किया जा सकता';

  @override
  String get sigNone => 'साइन नहीं किया गया';

  @override
  String get sigShowDetails => 'सिग्नेचर का विवरण दिखाएँ';

  @override
  String get sigHideDetails => 'सिग्नेचर का विवरण छिपाएँ';

  @override
  String get sigSigner => 'साइन करने वाला';

  @override
  String get sigKey => 'की';

  @override
  String get sigFingerprint => 'फ़िंगरप्रिंट';

  @override
  String get sigPrimaryKey => 'प्राइमरी की';

  @override
  String get sigTrust => 'विश्वास';

  @override
  String get sigFormat => 'फ़ॉर्मेट';

  @override
  String get sigUnknownSigner => 'अज्ञात साइन करने वाला';

  @override
  String get sigHintNoAllowedSigners =>
      'सिग्नेचर की से मेल खाता है, लेकिन git SSH साइन करने वाले का नाम तभी बताता है जब gpg.ssh.allowedSignersFile सेट हो।';

  @override
  String sigHintKeyNotAllowed(String path) {
    return 'यह SSH की allowed signers फ़ाइल ($path) में सूचीबद्ध नहीं है।';
  }

  @override
  String get sigHintMissingKey =>
      'साइन करने वाले की पब्लिक की इस मशीन पर उपलब्ध नहीं है, इसलिए सिग्नेचर की जाँच नहीं हो सकी।';

  @override
  String sigTag(String name) {
    return 'टैग $name';
  }

  @override
  String get sigPaletteAudit => 'सिग्नेचर जाँचें…';

  @override
  String get sigAuditTitle => 'सिग्नेचर जाँच';

  @override
  String get sigAuditBase => 'से';

  @override
  String get sigAuditBaseHint => 'ब्रांच, टैग या कमिट';

  @override
  String get sigAuditRun => 'जाँचें';

  @override
  String sigAuditRange(String range) {
    return '$range की जाँच करता है: वे कमिट जो HEAD से पहुँच योग्य हैं लेकिन base से नहीं।';
  }

  @override
  String sigAuditAllVerified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count कमिट के सिग्नेचर सत्यापित हैं',
      one: '$count कमिट का सिग्नेचर सत्यापित है',
    );
    return '$_temp0';
  }

  @override
  String sigAuditSummary(int count, int unverified) {
    String _temp0 = intl.Intl.pluralLogic(
      unverified,
      locale: localeName,
      other: '$count में से $unverified कमिट में सत्यापित सिग्नेचर नहीं है',
      one: '$count में से $unverified कमिट में सत्यापित सिग्नेचर नहीं है',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditEmpty => 'इस रेंज में कोई कमिट नहीं';

  @override
  String sigAuditTruncated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सिर्फ़ नवीनतम $count कमिट की जाँच की गई।',
      one: 'सिर्फ़ नवीनतम $count कमिट की जाँच की गई।',
    );
    return '$_temp0';
  }

  @override
  String get sigAuditFailed => 'सिग्नेचर की जाँच नहीं हो सकी';

  @override
  String sigHintSignersUnreadable(String path) {
    return 'allowed signers फ़ाइल ($path) खोली नहीं जा सकी, इसलिए git साइन करने वाले का नाम नहीं बता सकता।';
  }

  @override
  String sigHintVerifierMissing(String program) {
    return 'git $program शुरू नहीं कर सका, इसलिए कुछ भी जाँचा नहीं गया। इसे इंस्टॉल करें या git को इसकी ओर पॉइंट करें (gpg.program, gpg.ssh.program)।';
  }

  @override
  String sigMoreTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और टैग सत्यापित करें',
      one: '$count और टैग सत्यापित करें',
    );
    return '$_temp0';
  }

  @override
  String get sigHintSshUnconfigured =>
      'git SSH सिग्नेचर तभी सत्यापित करता है जब gpg.ssh.allowedSignersFile किसी allowed signers फ़ाइल की ओर पॉइंट करे। SSH से साइन किए गए कमिट जाँचने के लिए इसे सेट करें।';

  @override
  String get hkTitle => 'Git हुक';

  @override
  String get hkPaletteOpen => 'Git हुक…';

  @override
  String get hkDir => 'हुक डायरेक्टरी';

  @override
  String hkCustomPath(String path) {
    return 'core.hooksPath द्वारा सेट: $path';
  }

  @override
  String hkManaged(String tool) {
    return '$tool द्वारा प्रबंधित — अपने हुक दोबारा इंस्टॉल करते समय यह यहाँ किए गए बदलावों को ओवरराइट कर सकता है।';
  }

  @override
  String get hkEmpty => 'इस रिपॉज़िटरी में कोई हुक नहीं।';

  @override
  String get hkStateActive => 'सक्रिय';

  @override
  String get hkStateDisabled => 'अक्षम';

  @override
  String get hkStateSample => 'सैंपल';

  @override
  String get hkEdit => 'संपादित करें';

  @override
  String get hkUseSample => 'सैंपल उपयोग करें';

  @override
  String get hkEnable => 'सक्षम करें — git यह हुक चलाएगा';

  @override
  String get hkDisable => 'अक्षम करें — git यह हुक छोड़ देगा';

  @override
  String hkEditorTitle(String hook) {
    return '$hook हुक संपादित करें';
  }

  @override
  String get hkSkipHooks => 'हुक छोड़ें';

  @override
  String get hkSkipArmed => 'अगला कमिट हुक छोड़ेगा (--no-verify)';

  @override
  String get hkSkipDisarm => 'हुक फिर से चलाएँ';

  @override
  String hkRejectedTitle(String hook) {
    return '$hook हुक ने कमिट अस्वीकार कर दिया';
  }

  @override
  String hkOutputFrom(String hook) {
    return '$hook का आउटपुट';
  }

  @override
  String get hkNoOutput => 'हुक ने कुछ भी प्रिंट नहीं किया।';

  @override
  String get hkMessageKept => 'आपका मैसेज रखा गया।';

  @override
  String get hkManage => 'हुक प्रबंधित करें…';

  @override
  String get hkSkipNext => 'अगले कमिट के लिए हुक छोड़ें';

  @override
  String get hkLinkedNoToggle =>
      'किसी और जगह की फ़ाइल से लिंक है — उसका मोड वहीं बदलें, ताकि बदलाव आपकी जानकारी के बिना न हो।';

  @override
  String hkChangeFailed(String hook) {
    return '$hook हुक बदला नहीं जा सका';
  }

  @override
  String get hkFailNotFound => 'हुक फ़ाइल अब वहाँ नहीं है।';

  @override
  String get hkFailExists => 'इस नाम का हुक पहले से मौजूद है।';

  @override
  String get hkFailOutside =>
      'हुक रिपॉज़िटरी के बाहर की फ़ाइल से लिंक है, इसलिए इसे यहाँ से नहीं बदला जाता।';

  @override
  String get hkFailLinked =>
      'हुक किसी और जगह की फ़ाइल से लिंक है; इसके बजाय उस फ़ाइल का मोड बदलें।';

  @override
  String get hkRewordSkip => 'हुक के बिना reword करें';

  @override
  String get dashTitle => 'डैशबोर्ड';

  @override
  String get dashToolbarTooltip =>
      'इस ग्रुप की हर रिपॉज़िटरी एक नज़र में (⌘⇧D)';

  @override
  String dashRepoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिपॉज़िटरी',
      one: '1 रिपॉज़िटरी',
    );
    return '$_temp0';
  }

  @override
  String get dashFetchAll => 'सभी फ़ेच करें';

  @override
  String get dashFetchAllTooltip =>
      'इस ग्रुप की हर रिपॉज़िटरी फ़ेच करें, एक बार में कुछ';

  @override
  String get dashPullAll => 'फ़ास्ट-फ़ॉरवर्ड योग्य पुल करें';

  @override
  String get dashPullAllTooltip =>
      'हर उस साफ़ ब्रांच को फ़ास्ट-फ़ॉरवर्ड करें जो सिर्फ़ अपने अपस्ट्रीम से पीछे है। कुछ भी मर्ज या कमिट नहीं होता; बाक़ी कारण के साथ सूचीबद्ध होती हैं।';

  @override
  String get dashRefresh => 'रीफ़्रेश करें';

  @override
  String get dashEmpty => 'इस ग्रुप में कोई रिपॉज़िटरी नहीं।';

  @override
  String get dashDetached => 'डिटैच्ड HEAD';

  @override
  String get dashUnborn => 'अभी कोई कमिट नहीं';

  @override
  String get dashNoUpstream => 'कोई अपस्ट्रीम नहीं';

  @override
  String get dashUpstreamGone => 'अपस्ट्रीम नहीं है';

  @override
  String dashUpstreamGoneTooltip(String upstream) {
    return '$upstream अब रिमोट पर मौजूद नहीं है';
  }

  @override
  String dashAheadBehindTooltip(int ahead, int behind, String upstream) {
    return '$upstream से $ahead आगे, $behind पीछे';
  }

  @override
  String dashChanged(int count) {
    return '$count बदली गईं';
  }

  @override
  String dashConflicted(int count) {
    return '$count में कॉन्फ़्लिक्ट';
  }

  @override
  String dashUntracked(int count) {
    return '$count अनट्रैक्ड';
  }

  @override
  String dashStashes(int count) {
    return '$count स्टैश';
  }

  @override
  String get dashClean => 'साफ़';

  @override
  String dashFetchedAgo(String age) {
    return 'फ़ेच: $age';
  }

  @override
  String get dashNeverFetched => 'कभी फ़ेच नहीं हुआ';

  @override
  String get dashUnreadable => 'यह रिपॉज़िटरी पढ़ी नहीं जा सकी';

  @override
  String get dashOpMerge => 'मर्ज जारी';

  @override
  String get dashOpRebase => 'रीबेस जारी';

  @override
  String get dashOpAm => 'पैच लागू हो रहे हैं';

  @override
  String get dashOpCherryPick => 'cherry-pick जारी';

  @override
  String get dashOpRevert => 'रिवर्ट जारी';

  @override
  String get dashOpBisect => 'bisect जारी';

  @override
  String get dashRunQueued => 'कतार में';

  @override
  String get dashRunFetched => 'फ़ेच हुआ';

  @override
  String get dashRunPulled => 'पुल हुआ';

  @override
  String get dashRunFailed => 'विफल';

  @override
  String get dashRunCancelled => 'रद्द';

  @override
  String get dashSkipNoRemote => 'छोड़ा गया: कोई रिमोट नहीं';

  @override
  String get dashSkipUnreadable => 'छोड़ा गया: पढ़ा नहीं जा सका';

  @override
  String get dashSkipOperation => 'छोड़ा गया: ऑपरेशन जारी है';

  @override
  String get dashSkipDetached => 'छोड़ा गया: डिटैच्ड HEAD';

  @override
  String get dashSkipNoUpstream => 'छोड़ा गया: कोई अपस्ट्रीम नहीं';

  @override
  String get dashSkipUpstreamGone => 'छोड़ा गया: अपस्ट्रीम नहीं है';

  @override
  String get dashSkipDirty => 'छोड़ा गया: बिना कमिट किए बदलाव';

  @override
  String get dashSkipDiverged => 'छोड़ा गया: अलग हो गई है, मर्ज या रीबेस चाहिए';

  @override
  String get dashSkipUpToDate => 'छोड़ा गया: अप टू डेट';

  @override
  String get dashFetchBusy => 'सभी रिपॉज़िटरी फ़ेच हो रही हैं';

  @override
  String get dashPullBusy => 'फ़ास्ट-फ़ॉरवर्ड योग्य रिपॉज़िटरी पुल हो रही हैं';

  @override
  String get dashFetchDone => 'सभी फ़ेच पूरा हुआ';

  @override
  String get dashPullDone => 'पुल पूरा हुआ';

  @override
  String dashBatchSummary(int done, int failed, int skipped, int cancelled) {
    return '$done पूरे, $failed विफल, $skipped छोड़े गए, $cancelled रद्द';
  }

  @override
  String get dashPaletteOpen => 'डैशबोर्ड खोलें';

  @override
  String dashPaletteGoTo(String name) {
    return '$name पर जाएँ';
  }

  @override
  String wtpSelectedCount(int count) {
    return '$count चुने गए';
  }

  @override
  String get wtpStage => 'स्टेज करें';

  @override
  String get wtpUnstage => 'अनस्टेज करें';

  @override
  String wtpStageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें स्टेज करें',
      one: '$count फ़ाइल स्टेज करें',
    );
    return '$_temp0';
  }

  @override
  String wtpUnstageSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें अनस्टेज करें',
      one: '$count फ़ाइल अनस्टेज करें',
    );
    return '$_temp0';
  }

  @override
  String wtpDiscardSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें त्यागें…',
      one: '$count फ़ाइल त्यागें…',
    );
    return '$_temp0';
  }

  @override
  String wtpStashSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें स्टैश करें…',
      one: '$count फ़ाइल स्टैश करें…',
    );
    return '$_temp0';
  }

  @override
  String get wtpClearSelection => 'चयन साफ़ करें';

  @override
  String wtpDiscardSelectedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलों के बदलाव त्यागें?',
      one: '$count फ़ाइल के बदलाव त्यागें?',
    );
    return '$_temp0';
  }

  @override
  String get wtpDiscardSelectedBody =>
      'ट्रैक की गई फ़ाइलें अपनी कमिट की गई स्थिति में लौट जाती हैं, और स्टेज्ड व अनस्टेज्ड बदलाव हट जाते हैं; अनट्रैक्ड फ़ाइलें हटा दी जाती हैं। आप इसे पूर्ववत कर सकते हैं।';

  @override
  String get wtpStageFolder => 'फ़ोल्डर स्टेज करें';

  @override
  String get wtpUnstageFolder => 'फ़ोल्डर अनस्टेज करें';

  @override
  String get wtpIgnore => 'अनदेखा करें…';

  @override
  String get ignTitle => 'ignore नियम जोड़ें';

  @override
  String get ignWhat => 'क्या अनदेखा करना है';

  @override
  String get ignScopeFile => 'यह फ़ाइल';

  @override
  String ignScopeExtension(String ext) {
    return 'हर $ext फ़ाइल';
  }

  @override
  String get ignScopeFolder => 'पूरा फ़ोल्डर';

  @override
  String get ignWhere => 'नियम यहाँ लिखें';

  @override
  String get ignTargetRoot => 'रिपॉज़िटरी रूट में .gitignore';

  @override
  String ignTargetNearest(String path) {
    return 'सबसे नज़दीकी .gitignore ($path)';
  }

  @override
  String get ignTargetExclude => '.git/info/exclude';

  @override
  String get ignTargetExcludeHint => 'सिर्फ़ यह क्लोन; कभी कमिट नहीं होता';

  @override
  String get ignAdd => 'नियम जोड़ें';

  @override
  String get apcPaletteOpen => 'पैच लागू करें…';

  @override
  String get apcTitle => 'पैच लागू करें';

  @override
  String get apcPickPatch => 'पैच या मेलबॉक्स';

  @override
  String apcMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मैसेज',
      one: '$count मैसेज',
    );
    return '$_temp0';
  }

  @override
  String get apcNoCommitNotice =>
      'इस फ़ाइल के कमिट मैसेज और लेखक लागू नहीं किए जाते। बदलाव आपकी समीक्षा और कमिट के लिए छोड़ दिए जाते हैं।';

  @override
  String apcFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें',
      one: '$count फ़ाइल',
    );
    return '$_temp0';
  }

  @override
  String get apcBinary => 'bin';

  @override
  String get apcHow => 'कैसे लागू करें';

  @override
  String get apcModeWorktree => 'वर्किंग ट्री पर लागू करें';

  @override
  String get apcModeWorktreeHint => 'कुछ भी स्टेज नहीं होता';

  @override
  String get apcModeStage => 'लागू करें और स्टेज करें';

  @override
  String get apcModeStageHint => 'बदलाव इंडेक्स में भी आ जाते हैं';

  @override
  String get apcModeThreeWay => '3-way मर्ज';

  @override
  String get apcModeThreeWayClean =>
      'पैच अब सीधे फ़िट नहीं होता; 3-way मर्ज इसे बिना कॉन्फ़्लिक्ट लागू करता है';

  @override
  String get apcModeThreeWayConflicts =>
      'पैच अब फ़िट नहीं होता; 3-way मर्ज सुलझाने के लिए कॉन्फ़्लिक्ट छोड़ेगा';

  @override
  String get apcCannotApply => 'यह पैच वर्किंग ट्री पर लागू नहीं होता।';

  @override
  String get apcApply => 'लागू करें';

  @override
  String get apcTooLarge => 'पैच फ़ाइल बहुत बड़ी है';

  @override
  String get apcReadFailed => 'पैच फ़ाइल पढ़ी नहीं जा सकी';

  @override
  String get apcAllFiles => 'सभी फ़ाइलें';

  @override
  String get apcNotAPatch => 'यह पैच फ़ाइल नहीं है';

  @override
  String get apcApplied => 'पैच लागू हो गया';

  @override
  String get apcAppliedStaged => 'पैच लागू और स्टेज हो गया';

  @override
  String get apcConflicts => 'पैच कॉन्फ़्लिक्ट के साथ लागू हुआ';

  @override
  String get apcConflictsHint =>
      'कॉन्फ़्लिक्ट वाली फ़ाइलें सुलझाएँ, फिर कमिट करें।';

  @override
  String get apcApplyFailed => 'पैच लागू नहीं हो सका';

  @override
  String pickSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट चुने गए',
      one: '$count कमिट चुना गया',
    );
    return '$_temp0';
  }

  @override
  String get pickCherryPick => 'Cherry-pick';

  @override
  String get pickNoCommit => 'कमिट किए बिना cherry-pick करें';

  @override
  String get pickClear => 'साफ़ करें';

  @override
  String pickMenuCherryPick(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट cherry-pick करें',
      one: '$count कमिट cherry-pick करें',
    );
    return '$_temp0';
  }

  @override
  String pickMenuNoCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट बिना कमिट किए cherry-pick करें',
      one: '$count कमिट बिना कमिट किए cherry-pick करें',
    );
    return '$_temp0';
  }

  @override
  String get pickMergeTitle => 'मर्ज कमिट एक साथ pick नहीं किए जा सकते';

  @override
  String pickMergeBody(String sha) {
    return '$sha एक मर्ज है। इसे अलग से cherry-pick करें ताकि आप चुन सकें कि इसे किस पैरेंट के सापेक्ष दोबारा लागू करना है।';
  }

  @override
  String get boOptions => 'Blame विकल्प';

  @override
  String get boIgnoreWhitespace => 'व्हाइटस्पेस अनदेखा करें';

  @override
  String get boMovesOff => 'ले जाई गई पंक्तियों का पीछा न करें';

  @override
  String get boMovesWithinFile =>
      'फ़ाइल के भीतर ले जाई गई पंक्तियों का पीछा करें';

  @override
  String get boMovesAcrossFiles =>
      'दूसरी फ़ाइलों से लाई गई पंक्तियों का पीछा करें';

  @override
  String boSkipRevs(String file) {
    return '$file में सूचीबद्ध रिविज़न छोड़ें';
  }

  @override
  String boRevsInvalid(String file, String line) {
    return '$file का उपयोग नहीं हो सकता: ग़लत पंक्ति «$line»';
  }

  @override
  String boRevsUnreadable(String file) {
    return '$file पढ़ी नहीं जा सकी';
  }

  @override
  String get cloOptions => 'क्लोन विकल्प';

  @override
  String get cloShallow => 'शैलो क्लोन';

  @override
  String get cloDepth => 'गहराई';

  @override
  String get cloBlobless =>
      'Blobless: फ़ाइल की सामग्री ज़रूरत पड़ने पर फ़ेच करें';

  @override
  String get cloBranch => 'ब्रांच';

  @override
  String get cloBranchHint => 'रिमोट डिफ़ॉल्ट';

  @override
  String get cloSingleBranch => 'सिर्फ़ यह ब्रांच';

  @override
  String get cloSubmodules => 'सबमॉड्यूल शामिल करें';

  @override
  String get cloBadDepth => 'गहराई एक धनात्मक संख्या होनी चाहिए';

  @override
  String get cloBadBranch => 'मान्य ब्रांच नाम नहीं है';

  @override
  String get cloShallowBadge => 'शैलो';

  @override
  String get cloShallowTooltip =>
      'शैलो क्लोन: यहाँ सिर्फ़ हाल का इतिहास है। पूरा इतिहास फ़ेच करने के लिए क्लिक करें।';

  @override
  String get rnTabTitle => 'नया क्या है';

  @override
  String get rnCloseTab => 'रिलीज़ नोट्स बंद करें';

  @override
  String get rnEmpty => 'इस वर्ज़न के लिए कोई रिलीज़ नोट्स नहीं।';

  @override
  String rnVersionHeading(String version) {
    return 'Mergelio $version';
  }

  @override
  String get actBusy => 'एक ऑपरेशन पहले से चल रहा है';

  @override
  String actComplete(String label) {
    return '$label पूरा हुआ';
  }

  @override
  String actCancelled(String label) {
    return '$label रद्द हुआ';
  }

  @override
  String actFailed(String label) {
    return '$label विफल रहा';
  }

  @override
  String get actUnexpectedError => 'अप्रत्याशित त्रुटि';

  @override
  String actHookStopped(String hook, String label) {
    return '$hook हुक ने $label रोक दिया';
  }

  @override
  String get actFetch => 'फ़ेच';

  @override
  String get actFetchFullHistory => 'पूरा इतिहास फ़ेच करें';

  @override
  String actPruneRemote(String remote) {
    return '$remote प्रून करें';
  }

  @override
  String get actPull => 'पुल';

  @override
  String get actPush => 'पुश';

  @override
  String get actForcePush => 'फ़ोर्स पुश';

  @override
  String actAddRemote(String name) {
    return 'रिमोट $name जोड़ें';
  }

  @override
  String actRemoveRemote(String name) {
    return 'रिमोट $name निकालें';
  }

  @override
  String actEditRemote(String name) {
    return 'रिमोट $name संपादित करें';
  }

  @override
  String get actLfsNoRemote =>
      'इस रिपॉज़िटरी में LFS फ़ाइलें डाउनलोड करने के लिए कोई रिमोट नहीं है।';

  @override
  String get actLfsPull => 'LFS फ़ाइलें पुल करें';

  @override
  String get actLfsFetchAll => 'सभी LFS ऑब्जेक्ट फ़ेच करें';

  @override
  String actLfsDownload(String file) {
    return '$file डाउनलोड करें';
  }

  @override
  String get actLfsPrunePreview => 'LFS प्रून का पूर्वावलोकन';

  @override
  String get actLfsPrune => 'LFS ऑब्जेक्ट प्रून करें';

  @override
  String actLfsTrack(String pattern) {
    return '$pattern ट्रैक करें';
  }

  @override
  String actLfsUntrack(String pattern) {
    return '$pattern ट्रैक करना बंद करें';
  }

  @override
  String actOutsideRepo(String source) {
    return '$source रिपॉज़िटरी के बाहर है';
  }

  @override
  String actPatternNotRemoved(String pattern, String source) {
    return '$pattern को $source से हटाया नहीं जा सका';
  }

  @override
  String get actLfsConvert => 'फ़ाइलों को LFS में बदलें';

  @override
  String get actLfsInstallHooks => 'LFS हुक इंस्टॉल करें';

  @override
  String actLfsLock(String path) {
    return '$path लॉक करें';
  }

  @override
  String actLfsUnlock(String path) {
    return '$path अनलॉक करें';
  }

  @override
  String actLfsForceUnlock(String path) {
    return '$path फ़ोर्स से अनलॉक करें';
  }

  @override
  String get actSubmoduleUpdateAll => 'सबमॉड्यूल अपडेट करें';

  @override
  String actSubmoduleUpdate(String path) {
    return '$path अपडेट करें';
  }

  @override
  String actSubmoduleUpdateRemote(String path) {
    return '$path को रिमोट तक अपडेट करें';
  }

  @override
  String get actSubmoduleAdd => 'सबमॉड्यूल जोड़ें';

  @override
  String get actSubmoduleSync => 'सबमॉड्यूल सिंक करें';

  @override
  String actSubmoduleDeinit(String path) {
    return '$path डीइनिट करें';
  }

  @override
  String actSubmoduleRemove(String path) {
    return '$path निकालें';
  }

  @override
  String get actBisectRunning => 'एक bisect रन जारी है';

  @override
  String get actApplyPatch => 'पैच लागू करें';

  @override
  String get actApplyStagePatch => 'पैच लागू और स्टेज करें';

  @override
  String get actApplyPatch3Way => 'पैच लागू करें (3-way)';

  @override
  String actDiscardFile(String path) {
    return '$path त्यागें';
  }

  @override
  String actRestoreFileVersion(String path, String sha) {
    return '$path को $sha से पुनर्स्थापित करें';
  }

  @override
  String actRestoreNotAFile(String path, String sha) {
    return '$path, $sha में फ़ाइल नहीं है';
  }

  @override
  String actRestoreMissing(String path, String sha) {
    return '$path, $sha में मौजूद नहीं है';
  }

  @override
  String actRestoreAlreadyMatches(String path, String sha) {
    return '$path पहले से $sha से मेल खाती है';
  }

  @override
  String get actDiscardAll => 'सभी बदलाव त्यागें';

  @override
  String actDiscardFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें त्यागें',
      one: '$count फ़ाइल त्यागें',
    );
    return '$_temp0';
  }

  @override
  String get actDiscardHunk => 'हंक त्यागें';

  @override
  String actEditFile(String path) {
    return '$path संपादित करें';
  }

  @override
  String actCouldNotSave(String path) {
    return '$path सहेजी नहीं जा सकी';
  }

  @override
  String actAlreadyIgnored(String rule, String file) {
    return '$rule पहले से $file में है';
  }

  @override
  String actIgnore(String rule) {
    return '$rule अनदेखा करें';
  }

  @override
  String actCouldNotWrite(String file) {
    return '$file में लिखा नहीं जा सका';
  }

  @override
  String get actAmendCommit => 'कमिट amend करें';

  @override
  String get actMergeCommit => 'मर्ज कमिट';

  @override
  String get actCommit => 'कमिट';

  @override
  String get actUndoDirty =>
      'बिना कमिट किए बदलाव — पूर्ववत करने से पहले कमिट या स्टैश करें';

  @override
  String get actRedoDirty =>
      'बिना कमिट किए बदलाव — फिर से करने से पहले कमिट या स्टैश करें';

  @override
  String get actUndo => 'पूर्ववत करें';

  @override
  String get actRedo => 'फिर से करें';

  @override
  String get actUndoFailed => 'पूर्ववत करना विफल रहा';

  @override
  String get actRedoFailed => 'फिर से करना विफल रहा';

  @override
  String get actUndoButton => 'पूर्ववत करें';

  @override
  String actCheckout(String ref) {
    return '$ref चेकआउट करें';
  }

  @override
  String get actCheckoutLabel => 'चेकआउट';

  @override
  String actResetBranchTo(String branch, String target) {
    return '$branch को $target पर रीसेट करें';
  }

  @override
  String actCreateBranch(String name) {
    return 'ब्रांच $name बनाएँ';
  }

  @override
  String actDeleteBranch(String name) {
    return 'ब्रांच $name हटाएँ';
  }

  @override
  String get actDeleteBranchesLabel => 'ब्रांचें हटाएँ';

  @override
  String actBranchGone(String name) {
    return '$name: अब मौजूद नहीं है';
  }

  @override
  String actBranchNotMerged(String name, String target) {
    return '$name: अब $target में मर्ज नहीं है';
  }

  @override
  String actDeleteBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ब्रांचें हटाएँ',
      one: '$count ब्रांच हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String get actSomeNotDeleted => 'कुछ ब्रांचें नहीं हटाई गईं';

  @override
  String get actRunGc => 'gc चलाएँ';

  @override
  String get actRunMaintenance => 'maintenance चलाएँ';

  @override
  String actDeleteRef(String name) {
    return '$name हटाएँ';
  }

  @override
  String actDeletedLocalOnly(String name, String upstream) {
    return '$name यहाँ हटा दी गई — $upstream अभी भी रिमोट पर है';
  }

  @override
  String actRenameBranch(String from, String to) {
    return 'नाम बदलें $from → $to';
  }

  @override
  String get actSetUpstream => 'अपस्ट्रीम सेट करें';

  @override
  String actCreateTag(String name) {
    return 'टैग $name बनाएँ';
  }

  @override
  String actDeleteTag(String name) {
    return 'टैग $name हटाएँ';
  }

  @override
  String actRenameTag(String from, String to) {
    return 'टैग का नाम बदलें $from → $to';
  }

  @override
  String actInvalidTagName(String name) {
    return '\"$name\" मान्य टैग नाम नहीं है';
  }

  @override
  String actPushTag(String name) {
    return 'टैग $name पुश करें';
  }

  @override
  String actDeleteRemoteTag(String name, String remote) {
    return '$remote पर टैग $name हटाएँ';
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
      other: '$count कमिट cherry-pick करें',
      one: '$count कमिट cherry-pick करें',
    );
    return '$_temp0';
  }

  @override
  String get actMergesNotTogether => 'मर्ज कमिट एक साथ pick नहीं किए जा सकते';

  @override
  String actMergePickAlone(String sha) {
    return '$sha एक मर्ज है। इसे अलग से cherry-pick करें ताकि आप चुन सकें कि इसे किस पैरेंट के सापेक्ष दोबारा लागू करना है।';
  }

  @override
  String get actUncommittedChanges => 'बिना कमिट किए बदलाव';

  @override
  String get actPickNoCommitDirty =>
      'कमिट किए बिना pick करने से पहले अपने बदलाव कमिट या स्टैश करें।';

  @override
  String actCherryPickNoCommit(String sha) {
    return '$sha को कमिट किए बिना cherry-pick करें';
  }

  @override
  String actCherryPickNoCommitN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट बिना कमिट किए cherry-pick करें',
      one: '$count कमिट बिना कमिट किए cherry-pick करें',
    );
    return '$_temp0';
  }

  @override
  String actPicked(String sha) {
    return '$sha pick किया गया';
  }

  @override
  String actPickedN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट pick किए गए',
      one: '$count कमिट pick किया गया',
    );
    return '$_temp0';
  }

  @override
  String get actPickedStaged =>
      'बदलाव स्टेज हो गए हैं — समीक्षा करके उन्हें कमिट करें।';

  @override
  String get actNothingPicked => 'कॉन्फ़्लिक्ट — कुछ भी pick नहीं हुआ';

  @override
  String get actPickOneByOne =>
      'कॉन्फ़्लिक्ट एक-एक करके सुलझाने के लिए कमिट के साथ pick करें, फिर उन्हें स्क्वैश करें।';

  @override
  String actRevert(String sha) {
    return '$sha रिवर्ट करें';
  }

  @override
  String get actSequencerUnfinished => 'एक cherry-pick या रिवर्ट अधूरा है';

  @override
  String get actSequencerFinishFirst =>
      'फिर से pick करने से पहले इसे जारी रखें या निरस्त करें।';

  @override
  String get actUnresolvedConflicts => 'अनसुलझे कॉन्फ़्लिक्ट';

  @override
  String get actFinishResolution =>
      'पहले कॉन्फ़्लिक्ट सुलझाना पूरा करें या निरस्त करें।';

  @override
  String get actResolveButton => 'सुलझाएँ';

  @override
  String get actResolveConflicts => 'कॉन्फ़्लिक्ट सुलझाएँ';

  @override
  String actResetTo(String target) {
    return '$target पर रीसेट करें';
  }

  @override
  String actResetToMixed(String target) {
    return '$target पर रीसेट करें (mixed)';
  }

  @override
  String actResetToSoft(String target) {
    return '$target पर रीसेट करें (soft)';
  }

  @override
  String get actCannotResetConflicts =>
      'अनसुलझे कॉन्फ़्लिक्ट रहते रीसेट नहीं किया जा सकता';

  @override
  String get actFinishOpFirst => 'पहले जारी ऑपरेशन पूरा करें या निरस्त करें';

  @override
  String get actCannotMoveCurrent => 'मौजूदा ब्रांच को नहीं ले जाया जा सकता';

  @override
  String get actResetInstead => 'इसके बजाय इसे रीसेट करें';

  @override
  String actMoveBranch(String name, String target) {
    return '$name को $target पर ले जाएँ';
  }

  @override
  String actCannotFastForward(String target) {
    return '$target को फ़ास्ट-फ़ॉरवर्ड नहीं किया जा सकता';
  }

  @override
  String actHasCommitsNotIn(String target, String to) {
    return '$target में ऐसे कमिट हैं जो $to में नहीं हैं';
  }

  @override
  String actFastForward(String target, String to) {
    return '$target को $to तक फ़ास्ट-फ़ॉरवर्ड करें';
  }

  @override
  String get actStash => 'स्टैश';

  @override
  String get actBranchFromStash => 'स्टैश से ब्रांच';

  @override
  String get actRenameStash => 'स्टैश का नाम बदलें';

  @override
  String actApplyFromStash(String path) {
    return 'स्टैश से $path लागू करें';
  }

  @override
  String get actApplyHunkFromStash => 'स्टैश से हंक लागू करें';

  @override
  String get actStashApply => 'स्टैश apply';

  @override
  String get actStashPop => 'स्टैश pop';

  @override
  String get actStashedChanges => 'बदलाव स्टैश किए गए';

  @override
  String get actDroppedStash => 'स्टैश ड्रॉप किया गया';

  @override
  String get actRestoreStash => 'स्टैश पुनर्स्थापित करें';

  @override
  String get actStashDrop => 'स्टैश drop';

  @override
  String actMerge(String branch) {
    return '$branch मर्ज करें';
  }

  @override
  String get actMergeLabel => 'मर्ज';

  @override
  String actMergedStaged(String branch) {
    return '$branch मर्ज किया गया — स्टेज किया गया, कमिट नहीं';
  }

  @override
  String actMerged(String branch) {
    return '$branch मर्ज किया गया';
  }

  @override
  String get actSwitchFinished => 'स्विच पहले ही पूरा हो चुका था।';

  @override
  String actCouldNotSwitch(String branch) {
    return '$branch पर स्विच नहीं हो सका';
  }

  @override
  String get actRebase => 'रीबेस';

  @override
  String actMergesFlattened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count मर्ज कमिट को रैखिक इतिहास में समतल कर दिया गया। पूर्ववत करने से वे वापस आ जाते हैं।',
      one: 'एक मर्ज कमिट को रैखिक इतिहास में समतल कर दिया गया। पूर्ववत करने से यह वापस आ जाता है।',
    );
    return '$_temp0';
  }

  @override
  String get actFixupReady => 'Fixup मैसेज तैयार है';

  @override
  String get actFixupHint =>
      'सुधार को स्टेज करके कमिट करें; autosquash रीबेस इसे मिला देगा।';

  @override
  String actRebaseStoppedAt(String command) {
    return '`$command` पर रुका। इसके द्वारा शुरू किया गया कुछ अभी भी चल रहा हो सकता है। इसके बिना जारी रखें, या निरस्त करें।';
  }

  @override
  String get actExecFailed => 'exec चरण विफल रहा';

  @override
  String get actRewordRejected => 'नया कमिट मैसेज अस्वीकार कर दिया गया';

  @override
  String get actRebaseBreak => 'रीबेस एक break पर रुका है';

  @override
  String actExecFailedHint(String command) {
    return '`$command` विफल रहा। इसे ठीक करें, कमिट करें, फिर बदलाव पैनल से जारी रखें।';
  }

  @override
  String get actRewordRejectedHint =>
      'git ने इसे अस्वीकार कर दिया — आमतौर पर किसी कमिट हुक ने। मैसेज ख़ुद amend करें, या पुराना रखने के लिए जारी रखें।';

  @override
  String get actBreakHint =>
      'देख लें या amend करें, फिर बदलाव पैनल से जारी रखें।';

  @override
  String get actSplitReady => 'कमिट विभाजन के लिए तैयार है';

  @override
  String get actSplitHint =>
      'इसके बदलावों को हिस्सों में स्टेज और कमिट करें, फिर बदलाव पैनल से जारी रखें।';

  @override
  String get actCommitMessageEmpty => 'कमिट मैसेज खाली है';

  @override
  String get actReword => 'कमिट reword करें';

  @override
  String get actNotOnBranch => 'कमिट मौजूदा ब्रांच पर नहीं है';

  @override
  String get actCannotEditMessage => 'यह मैसेज संपादित नहीं किया जा सकता';

  @override
  String get actRewordWouldFlatten =>
      'इसे दोबारा लिखने से एक मर्ज कमिट दोबारा लागू होगा, जिससे उसके ऊपर का इतिहास समतल हो जाएगा।';

  @override
  String get actCannotSplit => 'यह कमिट विभाजित नहीं किया जा सकता';

  @override
  String get actSplitRootCommit =>
      'इतिहास के पहले कमिट का कोई पैरेंट नहीं है जिसके सापेक्ष इसे विभाजित किया जा सके।';

  @override
  String get actSplitMergeCommit => 'मर्ज कमिट विभाजित नहीं किया जा सकता।';

  @override
  String get actSplitUnfinished => 'बदलाव बाक़ी हैं';

  @override
  String get actSplitUnfinishedHint =>
      'बाक़ी बदलावों को एक और हिस्से के रूप में कमिट करें, या उन्हें त्यागें, फिर जारी रखें।';

  @override
  String get actRebaseInProgress => 'एक रीबेस पहले से जारी है';

  @override
  String get actRebaseFinishFirst =>
      'दूसरा शुरू करने से पहले इसे पूरा करें या निरस्त करें।';

  @override
  String get actAbortRebase => 'रीबेस निरस्त करें';

  @override
  String get actRebaseRestored => 'ब्रांच वैसी ही है जैसी रीबेस से पहले थी।';

  @override
  String get actRebasePaused => 'रीबेस रुका हुआ है';

  @override
  String get actRebaseNothingToResolve =>
      'सुलझाने को कुछ नहीं — बदलाव पैनल से इसे जारी रखें, या वापस जाने के लिए निरस्त करें।';

  @override
  String get actConflictsResolved => 'कॉन्फ़्लिक्ट सुलझ गए';

  @override
  String get actReviewThenCommit =>
      'स्टेज किए गए परिणाम की समीक्षा करें, फिर इसे कमिट करें।';

  @override
  String get actReviewThenContinue =>
      'स्टेज किए गए परिणाम की समीक्षा करें, फिर जारी रखें।';

  @override
  String get actContinueRebase => 'रीबेस जारी रखें';

  @override
  String actContinueCherryPick(String sha) {
    return 'cherry-pick $sha जारी रखें';
  }

  @override
  String actContinueRevert(String sha) {
    return 'रिवर्ट $sha जारी रखें';
  }

  @override
  String get actAbort => 'निरस्त करें';

  @override
  String get actBisect => 'Bisect';

  @override
  String get actBisectRun => 'Bisect रन';

  @override
  String get actBisectStartStep => 'Bisect: शुरू';

  @override
  String actBisectMarkStep(String term) {
    return 'Bisect: $term चिह्नित करें';
  }

  @override
  String get actBisectResetStep => 'Bisect: रीसेट';

  @override
  String get actBisectRunStep => 'Bisect: रन';

  @override
  String get actBisectLogStep => 'Bisect: लॉग';

  @override
  String get actBisectDirty =>
      'bisect शुरू करने से पहले अपने बदलाव कमिट या स्टैश करें।';

  @override
  String get actBisectNeedsBad =>
      'bisect शुरू करने के लिए एक ख़राब कमिट चिह्नित करें।';

  @override
  String get actBisectRunDirty =>
      'खोज किसी कमांड को सौंपने से पहले अपने बदलाव कमिट या स्टैश करें: वह आपके बिना कमिट किए संपादनों की जाँच करेगा और निर्णय उस कमिट के नाम दर्ज करेगा जिसे git ने चेकआउट किया था।';

  @override
  String get actAddWorktree => 'वर्कट्री जोड़ें';

  @override
  String get actRemoveWorktree => 'वर्कट्री निकालें';

  @override
  String get actMoveWorktree => 'वर्कट्री ले जाएँ';

  @override
  String get actLockWorktree => 'वर्कट्री लॉक करें';

  @override
  String get actUnlockWorktree => 'वर्कट्री अनलॉक करें';

  @override
  String get actPruneWorktrees => 'वर्कट्री प्रून करें';

  @override
  String get bootClone => 'क्लोन';

  @override
  String get bootCreate => 'बनाएँ';

  @override
  String get bootUrlDestRequired => 'URL और गंतव्य आवश्यक हैं';

  @override
  String get bootBadDepth => 'गहराई एक धनात्मक संख्या होनी चाहिए';

  @override
  String get bootBadBranch => 'अमान्य ब्रांच नाम';

  @override
  String get bootBadFolder => 'अमान्य फ़ोल्डर नाम';

  @override
  String get bootOutsideParent => 'गंतव्य पैरेंट डायरेक्टरी के बाहर है';

  @override
  String bootDestExists(String path) {
    return 'गंतव्य पहले से मौजूद है: $path';
  }

  @override
  String get bootNameFolderRequired => 'नाम और फ़ोल्डर आवश्यक हैं';

  @override
  String bootFolderExists(String path) {
    return 'फ़ोल्डर पहले से मौजूद है: $path';
  }

  @override
  String get bootInitialCommitFailed => 'प्रारंभिक कमिट विफल रहा';

  @override
  String get pfSshKeyFileName => 'की फ़ाइल का नाम (जैसे id_ed25519_work)';

  @override
  String get pfSshKeyGenerated => 'की बिना पासफ़्रेज़ के बनाई गई';

  @override
  String pfSshKeyInvalidName(String name) {
    return 'अमान्य की नाम: $name';
  }

  @override
  String pfSshKeyExists(String name) {
    return '$name नाम की की पहले से मौजूद है';
  }

  @override
  String pfSshKeygenFailed(String detail) {
    return 'ssh-keygen विफल रहा: $detail';
  }

  @override
  String get prefsTabRepository => 'रिपॉज़िटरी';

  @override
  String get rcfgNoRepo => 'git सेटिंग्स देखने के लिए कोई रिपॉज़िटरी खोलें।';

  @override
  String get rcfgWriteTo => 'यहाँ लिखें';

  @override
  String get rcfgScopeLocal => 'यह रिपॉज़िटरी';

  @override
  String get rcfgScopeGlobal => 'ग्लोबल';

  @override
  String get rcfgScopeSystem => 'सिस्टम';

  @override
  String get rcfgScopeWorktree => 'वर्कट्री';

  @override
  String get rcfgScopeCommand => 'कमांड लाइन';

  @override
  String get rcfgScopeOther => 'अन्य';

  @override
  String get rcfgInherit => 'इनहेरिट करें';

  @override
  String rcfgInEffect(String value, String scope) {
    return 'प्रभावी: $value — $scope';
  }

  @override
  String get rcfgNotSet => 'प्रभावी: सेट नहीं — git का डिफ़ॉल्ट';

  @override
  String get rcfgUserName => 'नाम';

  @override
  String get rcfgUserEmail => 'ईमेल';

  @override
  String get rcfgPullRebase => 'रीबेस के साथ पुल करें';

  @override
  String get rcfgAutoSetupRemote => 'पहले पुश पर अपस्ट्रीम सेट करें';

  @override
  String get rcfgFetchPrune => 'फ़ेच पर प्रून करें';

  @override
  String get rcfgAutocrlf => 'लाइन एंडिंग';

  @override
  String get rcfgGpgSign => 'कमिट साइन करें';

  @override
  String get rcfgRerere => 'दर्ज किए गए समाधान दोबारा उपयोग करें';

  @override
  String get rcfgSave => 'सहेजें';

  @override
  String rcfgProfileNote(String label, String name, String email) {
    return 'Mergelio में किए गए कमिट प्रोफ़ाइल «$label» का उपयोग करते हैं: $name <$email>। ये मान Mergelio के बाहर git पर लागू होते हैं।';
  }

  @override
  String get rcfgPullRebaseApp =>
      'Mergelio की पुल रणनीति रीबेस है, इसलिए यहाँ चाहे जो लिखा हो, Mergelio --rebase के साथ पुल करता है।';

  @override
  String get rcfgPullMergeApp =>
      'Mergelio की पुल रणनीति मर्ज है, जो फ़ैसला git पर छोड़ती है: यह सेटिंग तय करती है।';

  @override
  String get rcfgPruneNote =>
      'Mergelio फ़ेच करते समय हमेशा प्रून करता है; यह Mergelio के बाहर git पर लागू होता है।';

  @override
  String get rcfgAutoSetupNote =>
      'Mergelio किसी ब्रांच के पहले पुश पर अपस्ट्रीम ख़ुद सेट करता है; यह Mergelio के बाहर git पर लागू होता है।';

  @override
  String rcfgWriteFailed(String key) {
    return '$key बदला नहीं जा सका';
  }

  @override
  String rcfgReadFailed(String error) {
    return 'git config पढ़ा नहीं जा सका: $error';
  }

  @override
  String get extOpenInEditor => 'एडिटर में खोलें';

  @override
  String get extOpenInDiffTool => 'डिफ़ टूल में खोलें';

  @override
  String get extOpenInMergeTool => 'मर्ज टूल में खोलें';

  @override
  String extOpenInMergeToolNamed(String path) {
    return '$path को मर्ज टूल में खोलें';
  }

  @override
  String get extMergeTool => 'मर्ज टूल';

  @override
  String extFileMissing(String path) {
    return '$path वर्किंग ट्री में नहीं है';
  }

  @override
  String get extBadCommand => 'एडिटर कमांड पढ़ा नहीं जा सकता';

  @override
  String get extBadCommandHint =>
      'प्राथमिकताएँ → सामान्य → फ़ाइलें इससे खोलें में इसके उद्धरण चिह्न जाँचें।';

  @override
  String extLaunchFailed(String program) {
    return '$program नहीं खुल सका';
  }

  @override
  String get extNoDiffTool => 'कोई डिफ़ टूल सेट नहीं है';

  @override
  String get extNoDiffToolHint =>
      'इससे सेट करें: git config --global diff.tool <name>';

  @override
  String get extNoMergeTool => 'कोई मर्ज टूल सेट नहीं है';

  @override
  String get extNoMergeToolHint =>
      'इससे सेट करें: git config --global merge.tool <name>';

  @override
  String extTerminalTool(String tool) {
    return '$tool टर्मिनल में चलता है';
  }

  @override
  String get extTerminalToolHint =>
      'Mergelio टर्मिनल टूल नहीं दिखा सकता। diff.guitool या merge.guitool में कोई ग्राफ़िकल टूल सेट करें।';

  @override
  String extToolFailed(String tool) {
    return '$tool ने त्रुटि रिपोर्ट की';
  }

  @override
  String extResolvedInTool(String path, String tool) {
    return '$path, $tool में सुलझाई गई';
  }

  @override
  String extStillConflicted(String path) {
    return '$path में अभी भी कॉन्फ़्लिक्ट हैं';
  }

  @override
  String get extStillConflictedHint =>
      'मर्ज टूल ने सफलता रिपोर्ट नहीं की, इसलिए git ने फ़ाइल को अनसुलझा छोड़ दिया।';

  @override
  String get prefsOpenFilesWith => 'फ़ाइलें इससे खोलें';

  @override
  String get extEditorSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get extEditorVsCode => 'VS Code';

  @override
  String get extEditorIdea => 'IntelliJ IDEA';

  @override
  String get extEditorCustom => 'कस्टम';

  @override
  String get extEditorCommandLabel => 'एडिटर कमांड';

  @override
  String get extEditorPlaceholders => 'भरे जाने वाले मान:';

  @override
  String get extOpenIn => 'इसमें खोलें…';

  @override
  String extTooManyDiffTools(int count) {
    return '$count डिफ़ टूल पहले से खुले हैं';
  }

  @override
  String get extTooManyDiffToolsHint => 'दूसरा खोलने के लिए एक बंद करें।';

  @override
  String extMergeToolNeedsBoth(String path) {
    return '$path एक तरफ़ हटा दी गई थी';
  }

  @override
  String get extMergeToolNeedsBothHint =>
      'मर्ज टूल इसे तय नहीं कर सकता। यहाँ एक तरफ़ रखें या फ़ाइल हटाएँ।';

  @override
  String extMergeToolLeftOpen(String tool) {
    return '$tool शायद अभी भी खुला है';
  }

  @override
  String get extMergeToolLeftOpenHint =>
      'Mergelio ने इसकी प्रतीक्षा बंद कर दी। फ़ाइल में कॉन्फ़्लिक्ट बना रहता है, और टूल अब जो भी सहेजेगा वह स्टेज नहीं होगा।';

  @override
  String get menuAddNote => 'नोट जोड़ें…';

  @override
  String get menuEditNote => 'नोट संपादित करें…';

  @override
  String get menuRemoveNote => 'नोट हटाएँ';

  @override
  String get cdNote => 'नोट';

  @override
  String get cdNoteUnreadable => 'नोट पढ़ा नहीं जा सका';

  @override
  String get cdCopyNote => 'नोट कॉपी करें';

  @override
  String get noteAddTitle => 'नोट जोड़ें';

  @override
  String get noteEditTitle => 'नोट संपादित करें';

  @override
  String get noteHint =>
      'नोट कमिट को बदले बिना उससे जोड़ा जाता है। इसे हटाने के लिए खाली सहेजें। नोट्स इस मशीन पर ही रहते हैं जब तक आप उन्हें किसी रिमोट के मेनू से पुश नहीं करते।';

  @override
  String get sbPushNotes => 'नोट्स पुश करें';

  @override
  String get sbFetchNotes => 'नोट्स फ़ेच करें';

  @override
  String actSetNote(String sha) {
    return '$sha पर नोट सहेजें';
  }

  @override
  String actRemoveNote(String sha) {
    return '$sha पर नोट हटाएँ';
  }

  @override
  String actPushNotes(String remote) {
    return '$remote पर नोट्स पुश करें';
  }

  @override
  String actFetchNotes(String remote) {
    return '$remote से नोट्स फ़ेच करें';
  }

  @override
  String actFetchPr(int number) {
    return 'पुल रिक्वेस्ट #$number फ़ेच करें';
  }

  @override
  String actFetchMr(int number) {
    return 'मर्ज रिक्वेस्ट !$number फ़ेच करें';
  }

  @override
  String get actRequestNotOnOrigin =>
      'origin में यह नहीं है। हो सकता है इसे हटा दिया गया हो, या origin वह रिपॉज़िटरी नहीं है जिस पर इसे खोला गया था।';

  @override
  String get actPrMovedWhileOpening =>
      'खुलते समय रिक्वेस्ट बदल गई। फिर कोशिश करें।';

  @override
  String get actPrTargetUnusable =>
      'रिक्वेस्ट ऐसे ब्रांच नाम को लक्षित करती है जिसे git फ़ेच नहीं कर सकता।';

  @override
  String actPrTargetNotOnOrigin(String branch) {
    return 'origin में ब्रांच $branch नहीं है, जिसे रिक्वेस्ट लक्षित करती है।';
  }

  @override
  String actPrUpToDate(String branch) {
    return '$branch पहले से अप टू डेट है';
  }

  @override
  String get actNoNotesToPush => 'पुश करने के लिए कोई नोट नहीं';

  @override
  String actRemoteHasNoNotes(String remote) {
    return '$remote में कोई नोट नहीं है';
  }

  @override
  String get mdViewSource => 'सोर्स';

  @override
  String get mdViewRendered => 'पूर्वावलोकन';

  @override
  String get mdRemoteImageBlocked => 'रिमोट इमेज लोड नहीं की जातीं';

  @override
  String get mdSideAbsent => 'इस तरफ़ फ़ाइल मौजूद नहीं है';

  @override
  String get mdCouldNotOpenLink => 'लिंक आपके ब्राउज़र में नहीं खुल सका';

  @override
  String ntfOpFinished(String op) {
    return '$op पूरा हुआ';
  }

  @override
  String ntfOpFailed(String op, String error) {
    return '$op विफल रहा: $error';
  }

  @override
  String get ntfCloneFinished => 'क्लोन पूरा हुआ';

  @override
  String ntfCloneFailed(String error) {
    return 'क्लोन विफल रहा: $error';
  }

  @override
  String ntfPrOpened(String ref, String title) {
    return 'PR $ref खोली गई: $title';
  }

  @override
  String ntfMrOpened(String ref, String title) {
    return 'MR $ref खोली गई: $title';
  }

  @override
  String ntfPrMerged(String ref) {
    return 'PR $ref मर्ज हुई';
  }

  @override
  String ntfMrMerged(String ref) {
    return 'MR $ref मर्ज हुई';
  }

  @override
  String ntfPrClosed(String ref) {
    return 'PR $ref बंद हुई';
  }

  @override
  String ntfMrClosed(String ref) {
    return 'MR $ref बंद हुई';
  }

  @override
  String ntfPrGone(String ref) {
    return 'PR $ref अब खुली नहीं है';
  }

  @override
  String ntfMrGone(String ref) {
    return 'MR $ref अब खुली नहीं है';
  }

  @override
  String ntfCiPassed(String branch) {
    return '$branch पर CI सफल';
  }

  @override
  String ntfCiFailed(String branch) {
    return '$branch पर CI विफल';
  }

  @override
  String ntfCiPassedPr(String branch, String ref) {
    return '$branch ($ref) पर CI सफल';
  }

  @override
  String ntfCiFailedPr(String branch, String ref) {
    return '$branch ($ref) पर CI विफल';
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
      other: '$n PR खोली गईं',
      one: '$n PR खोली गई',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchOpenedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR खोली गईं',
      one: '$n MR खोली गई',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PR बंद हुईं',
      one: '$n PR बंद हुई',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchClosedMr(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MR बंद हुईं',
      one: '$n MR बंद हुई',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiFailed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कमिट पर CI विफल',
      one: '$n कमिट पर CI विफल',
    );
    return '$_temp0';
  }

  @override
  String ntfBatchCiPassed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कमिट पर CI सफल',
      one: '$n कमिट पर CI सफल',
    );
    return '$_temp0';
  }

  @override
  String get prefsTabNotifications => 'सूचनाएँ';

  @override
  String get ntfMaster => 'डेस्कटॉप सूचनाएँ';

  @override
  String get ntfEventLongOps => 'लंबे ऑपरेशन पूरे होने पर';

  @override
  String get ntfEventCi => 'CI परिणाम';

  @override
  String get ntfEventPullRequests => 'पुल रिक्वेस्ट में बदलाव';

  @override
  String get ntfLongOpThreshold => 'इससे लंबे ऑपरेशन के लिए सूचित करें';

  @override
  String ntfLongOpSeconds(int n) {
    return '$n से.';
  }

  @override
  String get ntfForgeHelp =>
      'CI और पुल रिक्वेस्ट सूचनाएँ रिपॉज़िटरी की हर खुली पुल रिक्वेस्ट और मौजूदा ब्रांच को कवर करती हैं। जब Mergelio फ़ोकस में नहीं होता, तब ये बैकग्राउंड में GitHub/GitLab जाँचती हैं, और सिर्फ़ उन खुली रिपॉज़िटरी के लिए जिनमें ये चालू हैं।';

  @override
  String get ntfRepoSection => 'इस रिपॉज़िटरी के लिए सूचनाएँ';

  @override
  String get ntfRepoMasterOff =>
      'ग्लोबल सेटिंग्स में डेस्कटॉप सूचनाएँ बंद हैं, इसलिए उन्हें चालू करने तक कुछ नहीं दिखाया जाएगा।';

  @override
  String ntfUseGlobal(String state) {
    return 'ग्लोबल उपयोग करें ($state)';
  }

  @override
  String get ntfOn => 'चालू';

  @override
  String get ntfOff => 'बंद';

  @override
  String get ntfNoForge =>
      'इस रिपॉज़िटरी के लिए कोई forge खाता नहीं — CI और पुल रिक्वेस्ट सूचनाएँ नहीं चल सकतीं।';

  @override
  String get prefsTabNetwork => 'नेटवर्क';

  @override
  String get proxyTitle => 'पुल रिक्वेस्ट और अपडेट जाँच के लिए प्रॉक्सी';

  @override
  String get proxyModeAuto => 'git के समान';

  @override
  String get proxyModeManual => 'मैन्युअल';

  @override
  String get proxyModeOff => 'कोई प्रॉक्सी नहीं';

  @override
  String get proxyUrlLabel => 'प्रॉक्सी URL';

  @override
  String get proxyStatusDirect => 'अभी: सीधा कनेक्शन';

  @override
  String proxyStatusDirectFrom(String setting) {
    return 'अभी: सीधा कनेक्शन, $setting द्वारा सेट';
  }

  @override
  String proxyStatusVia(String address) {
    return 'अभी: $address के ज़रिए';
  }

  @override
  String proxyStatusViaFrom(String address, String setting) {
    return 'अभी: $address के ज़रिए, $setting से';
  }

  @override
  String proxyStatusUnsupported(String setting) {
    return '$setting में SOCKS या https:// प्रॉक्सी दी गई है, जिसका Mergelio की अपनी रिक्वेस्ट उपयोग नहीं कर सकतीं, इसलिए वे सीधे जाती हैं।';
  }

  @override
  String get proxyAutoNote =>
      'git के ग्लोबल या सिस्टम config से http.proxy का उपयोग करता है, फिर HTTPS_PROXY, http_proxy और ALL_PROXY एनवायरनमेंट वेरिएबल का, और NO_PROXY में सूचीबद्ध होस्ट छोड़ देता है। किसी एक रिपॉज़िटरी के config में सेट प्रॉक्सी सिर्फ़ उसी रिपॉज़िटरी के git कमांड पर लागू होती है।';

  @override
  String get proxyGuiEnvNote =>
      'Finder या Dock से खोले गए ऐप्स को शेल प्रोफ़ाइल में export किए गए वेरिएबल नहीं दिखते। हर लॉन्च को कवर करने के लिए git का http.proxy सेट करें।';

  @override
  String get proxyGitNote =>
      'Git के अपने कमांड — fetch, pull, push, clone — हमेशा git के कॉन्फ़िगरेशन का पालन करते हैं।';

  @override
  String get proxyManualNote =>
      'हर रिक्वेस्ट इसी प्रॉक्सी से जाती है, NO_PROXY में सूचीबद्ध होस्ट सहित।';

  @override
  String proxyCredentialsDropped(String setting) {
    return '$setting में दिए गए यूज़र नाम और पासवर्ड नहीं भेजे जा सकते: Mergelio को दोनों चाहिए, किसी में भी \';\' न हो और यूज़र नाम में \':\' न हो। जिस प्रॉक्सी को इनकी ज़रूरत है वह ये रिक्वेस्ट अस्वीकार कर देगी।';
  }

  @override
  String get proxyForGit => 'git कमांड के लिए भी यही सेटिंग उपयोग करें';

  @override
  String get proxyForGitNote =>
      'https पर fetch, pull, push और clone, git के अपने प्रॉक्सी कॉन्फ़िगरेशन के बजाय यह सेटिंग उपयोग करते हैं। git में किसी ख़ास URL के लिए कॉन्फ़िगर की गई प्रॉक्सी को फिर भी प्राथमिकता मिलती है, और ssh रिमोट पर कोई असर नहीं पड़ता।';

  @override
  String proxyForGitTooOld(String version) {
    return 'Git $version यह सेटिंग नहीं ले सकता; git 2.31 या बाद का वर्ज़न चाहिए, इसलिए git कमांड अपना प्रॉक्सी कॉन्फ़िगरेशन ही रखते हैं।';
  }

  @override
  String proxySshRemotes(int count, String repo, String remotes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कनेक्ट होते हैं',
      one: 'कनेक्ट होता है',
    );
    return '$repo में, $remotes ssh पर $_temp0, जिसे यह सेटिंग कवर नहीं करती: git ssh ट्रैफ़िक सीधे सर्वर पर भेजता है।';
  }

  @override
  String get convTitle => 'बातचीत';

  @override
  String convTitleCount(int count) {
    return 'बातचीत ($count)';
  }

  @override
  String get convCommentsTitle => 'टिप्पणियाँ';

  @override
  String convCommentsTitleCount(int count) {
    return 'टिप्पणियाँ ($count)';
  }

  @override
  String get convEmpty => 'अभी तक कोई टिप्पणी नहीं।';

  @override
  String get convApproved => 'स्वीकृत';

  @override
  String get convChangesRequested => 'बदलाव का अनुरोध';

  @override
  String get convCommented => 'टिप्पणी की';

  @override
  String get convDismissed => 'ख़ारिज';

  @override
  String convApprovedBy(String names) {
    return 'स्वीकृत: $names';
  }

  @override
  String convChangesRequestedBy(String names) {
    return 'बदलाव का अनुरोध: $names';
  }

  @override
  String get convOutdated => 'पुराना';

  @override
  String get convResolved => 'सुलझा हुआ';

  @override
  String convTruncated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'चर्चा $dateString तक दिखाई गई है। बाक़ी के लिए ब्राउज़र में खोलें।';
  }

  @override
  String get convTruncatedUndated =>
      'चर्चा का सिर्फ़ एक हिस्सा दिखाया गया है। बाक़ी के लिए ब्राउज़र में खोलें।';

  @override
  String get convRefresh => 'बातचीत रीफ़्रेश करें';

  @override
  String get fwComposerHint => 'टिप्पणी लिखें';

  @override
  String get fwComment => 'टिप्पणी करें';

  @override
  String get fwApprove => 'स्वीकृत करें';

  @override
  String get fwRequestChanges => 'बदलाव का अनुरोध करें';

  @override
  String get fwReply => 'जवाब दें';

  @override
  String get fwReplyHint => 'जवाब लिखें';

  @override
  String get fwSend => 'भेजें';

  @override
  String get fwPosted => 'टिप्पणी पोस्ट हो गई';

  @override
  String get fwReplied => 'जवाब पोस्ट हो गया';

  @override
  String get fwApprovedDone => 'स्वीकृत';

  @override
  String get fwChangesRequestedDone => 'बदलाव का अनुरोध किया गया';

  @override
  String fwFailed(String forge) {
    return '$forge पर पोस्ट नहीं हो सका';
  }

  @override
  String get fwBlockedOff =>
      'forge पर कार्य बंद हैं। यहाँ टिप्पणी और समीक्षा करने के लिए उन्हें प्राथमिकताएँ → क्रेडेंशियल में चालू करें।';

  @override
  String fwBlockedNoToken(String forge) {
    return 'यहाँ टिप्पणी और समीक्षा करने के लिए प्राथमिकताएँ → क्रेडेंशियल में $forge टोकन जोड़ें।';
  }

  @override
  String fwBlockedReadOnly(String scope) {
    return 'यह टोकन सिर्फ़ पढ़ सकता है। टिप्पणी और समीक्षा के लिए “$scope” स्कोप चाहिए।';
  }

  @override
  String get fwBlockedNoForge =>
      'यह रिपॉज़िटरी ऐसे forge पर नहीं है जिस पर Mergelio लिख सके।';

  @override
  String get fwCheckingAccess => 'जाँच हो रही है कि यह टोकन क्या कर सकता है…';

  @override
  String fwErrForbidden(String forge) {
    return '$forge ने मना कर दिया: यह टोकन या खाता यहाँ ऐसा नहीं कर सकता।';
  }

  @override
  String fwErrRejected(String forge, String reason) {
    return '$forge ने अस्वीकार किया: $reason';
  }

  @override
  String fwErrRejectedNoReason(String forge) {
    return '$forge ने बदलाव अस्वीकार कर दिया।';
  }

  @override
  String get pfForgeWrites => 'forge पर कार्यों की अनुमति दें';

  @override
  String get pfForgeWritesBody =>
      'Mergelio को आपके टोकन से पुल और मर्ज रिक्वेस्ट बनाने, टिप्पणी करने, जवाब देने, समीक्षा सबमिट करने, उन्हें मर्ज करने, बंद करने या फिर से खोलने, विफल CI दोबारा चलाने, और इशू बनाने, उन पर टिप्पणी करने, बंद करने, फिर से खोलने और लेबल लगाने देता है — हर कार्य सिर्फ़ तब जब आप उस पर क्लिक करें। बंद: Mergelio forge से सिर्फ़ पढ़ता है।';

  @override
  String get fwMaybeSent =>
      'समय पर कोई जवाब नहीं मिला — हो सकता है यह फिर भी पोस्ट हो गया हो। दोबारा भेजने से पहले बातचीत जाँच लें।';

  @override
  String fwApprovedCommentFailed(String reason) {
    return 'टिप्पणी पोस्ट नहीं हुई: $reason';
  }

  @override
  String get fwMerge => 'मर्ज करें…';

  @override
  String fwMergeTitle(String label, String target) {
    return '$label को $target में मर्ज करें?';
  }

  @override
  String get fwMergeMethodMerge => 'मर्ज कमिट बनाएँ';

  @override
  String get fwMergeMethodSquash => 'स्क्वैश करके मर्ज करें';

  @override
  String get fwMergeMethodRebase => 'रीबेस करके मर्ज करें';

  @override
  String get fwMergeConfirm => 'मर्ज करें';

  @override
  String fwMergeForgeCommits(String forge) {
    return '$forge मर्ज अपनी तरफ़ करता है — Mergelio लोकल रूप से कुछ भी कमिट नहीं करता। इसे यहाँ देखने के लिए बाद में फ़ेच करें। इसे Mergelio से पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get fwMergedDone => 'मर्ज हो गया';

  @override
  String get fwMergeHeadMoved =>
      'इस समीक्षा के खुलने के बाद नए कमिट पुश किए गए। आपने जो देखा है उसे मर्ज करने के लिए समीक्षा फिर से खोलें।';

  @override
  String get fwMergeNoMethod =>
      'यह रिपॉज़िटरी ऐसी कोई मर्ज विधि अनुमति नहीं देती जिसका Mergelio उपयोग कर सके।';

  @override
  String get fwClose => 'बंद करें';

  @override
  String get fwReopen => 'फिर से खोलें';

  @override
  String get fwClosedDone => 'बंद किया गया';

  @override
  String get fwReopenedDone => 'फिर से खोला गया';

  @override
  String get fwRerun => 'विफल दोबारा चलाएँ';

  @override
  String fwRerunDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विफल रन दोबारा चलाए जा रहे हैं',
      one: '1 विफल रन दोबारा चलाया जा रहा है',
    );
    return '$_temp0';
  }

  @override
  String fwRerunNothing(String forge) {
    return 'यहाँ ऐसा कोई विफल रन नहीं जिसे $forge दोबारा चला सके';
  }

  @override
  String fwRerunRefused(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दोबारा नहीं चलाए जा सके',
      one: '1 दोबारा नहीं चलाया जा सका',
    );
    return '$_temp0';
  }

  @override
  String fwErrDiffMoved(String forge) {
    return '$forge अब इस रिक्वेस्ट के लिए अलग डिफ़ दिखाता है। अभी जो है उस पर टिप्पणी करने के लिए समीक्षा फिर से खोलें।';
  }

  @override
  String rcCommentOnLine(int line) {
    return 'पंक्ति $line पर टिप्पणी करें';
  }

  @override
  String rcCommentOnLines(int start, int end) {
    return 'पंक्तियों $start–$end पर टिप्पणी करें';
  }

  @override
  String get rcCommentThisLine => 'इस पंक्ति पर टिप्पणी करें';

  @override
  String get rcCommentHint => 'इन पंक्तियों पर टिप्पणी करें';

  @override
  String get rcAddToReview => 'समीक्षा में जोड़ें';

  @override
  String get rcSave => 'सहेजें';

  @override
  String get rcEdit => 'संपादित करें';

  @override
  String get rcDelete => 'हटाएँ';

  @override
  String get rcPending => 'लंबित';

  @override
  String rcPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टिप्पणियाँ लंबित',
      one: '1 टिप्पणी लंबित',
    );
    return '$_temp0';
  }

  @override
  String get rcSubmitReview => 'समीक्षा सबमिट करें…';

  @override
  String get rcDiscard => 'त्यागें';

  @override
  String get rcDiscardTitle => 'लंबित टिप्पणियाँ त्यागें?';

  @override
  String rcDiscardBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी लिखी $count टिप्पणियाँ खो जाएँगी।',
      one: 'आपकी लिखी टिप्पणी खो जाएगी।',
    );
    return '$_temp0';
  }

  @override
  String get rcStale =>
      'इस रिक्वेस्ट के किसी दूसरे वर्ज़न पर लिखी गई हैं, इसलिए अब भेजी नहीं जा सकतीं। जो चाहिए उसे कॉपी करें, फिर इन्हें त्याग दें।';

  @override
  String rcSubmitTitle(String label) {
    return '$label की समीक्षा';
  }

  @override
  String get rcSummaryHint => 'सारांश (वैकल्पिक)';

  @override
  String get rcSummaryNeeded => 'बदलाव का अनुरोध करने के लिए सारांश ज़रूरी है।';

  @override
  String get rcSubmit => 'सबमिट करें';

  @override
  String get rcSubmitted => 'समीक्षा सबमिट हो गई';

  @override
  String get rcDropTitle => 'जो टिप्पणी आप लिख रहे हैं उसे त्यागें?';

  @override
  String get rcDropBody => 'आपने इसमें जो लिखा है वह खो जाएगा।';

  @override
  String fwErrDraftsPending(String forge) {
    return '$forge में इस रिक्वेस्ट पर आपकी अप्रकाशित ड्राफ़्ट टिप्पणियाँ हैं। पहले उन्हें वहाँ प्रकाशित करें या हटाएँ — यह समीक्षा भेजने से वे भी प्रकाशित हो जाएँगी।';
  }

  @override
  String get rcSubmitDropTitle =>
      'जो टिप्पणी आप लिख रहे हैं उसके बिना सबमिट करें?';

  @override
  String get rcSubmitDropBody =>
      'यह अभी समीक्षा का हिस्सा नहीं है और खो जाएगी। इसे बाक़ी के साथ भेजने के लिए पहले जोड़ें या सहेजें।';

  @override
  String get rcSubmitDropConfirm => 'इसके बिना सबमिट करें';

  @override
  String rcWhyTwoDot(String mode) {
    return 'पंक्ति टिप्पणियाँ “$mode” व्यू में लिखी जाती हैं — वह व्यू जो रिक्वेस्ट का अपना डिफ़ दिखाता है।';
  }

  @override
  String get cprTitlePr => 'पुल रिक्वेस्ट बनाएँ';

  @override
  String get cprTitleMr => 'मर्ज रिक्वेस्ट बनाएँ';

  @override
  String get cprTitleLabel => 'शीर्षक';

  @override
  String get cprDescriptionLabel => 'विवरण';

  @override
  String get cprTargetHint => 'लक्ष्य ब्रांच';

  @override
  String get cprDraft => 'ड्राफ़्ट के रूप में बनाएँ';

  @override
  String cprPublishNote(String branch) {
    return '$branch अभी origin पर नहीं है। इसे पहले वहाँ पुश किया जाएगा, और उसे ट्रैक करने के लिए सेट किया जाएगा।';
  }

  @override
  String cprPushAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पहले $count नए कमिट पुश करें',
      one: 'पहले 1 नया कमिट पुश करें',
    );
    return '$_temp0';
  }

  @override
  String get cprCreate => 'बनाएँ';

  @override
  String get cprPushAndCreate => 'पुश करें और बनाएँ';

  @override
  String get cprOpenInBrowser => 'ब्राउज़र में खोलें';

  @override
  String cprCreatedPr(int number) {
    return 'पुल रिक्वेस्ट #$number बनाई गई';
  }

  @override
  String cprCreatedMr(int number) {
    return 'मर्ज रिक्वेस्ट !$number बनाई गई';
  }

  @override
  String get cprOpenReview => 'समीक्षा';

  @override
  String get cprMaybeCreatedPr =>
      'समय पर कोई जवाब नहीं मिला — हो सकता है यह फिर भी बन गई हो। दोबारा बनाने से पहले पुल रिक्वेस्ट जाँच लें।';

  @override
  String get cprMaybeCreatedMr =>
      'समय पर कोई जवाब नहीं मिला — हो सकता है यह फिर भी बन गई हो। दोबारा बनाने से पहले मर्ज रिक्वेस्ट जाँच लें।';

  @override
  String actPushBranch(String branch) {
    return '$branch पुश करें';
  }

  @override
  String cprOriginLacks(int count, String branch) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'origin में अभी $branch के $count कमिट नहीं हैं — रिक्वेस्ट पेज सिर्फ़ वही दिखाता है जो origin में है',
      one:
          'origin में अभी $branch का 1 कमिट नहीं है — रिक्वेस्ट पेज सिर्फ़ वही दिखाता है जो origin में है',
    );
    return '$_temp0';
  }

  @override
  String get cprPush => 'पुश करें';

  @override
  String cprAccessUnknown(String forge) {
    return 'यह जाँचा नहीं जा सका कि $forge टोकन क्या कर सकता है, इसलिए इसके बजाय रिक्वेस्ट पेज खोला गया';
  }

  @override
  String get cprOpenedInBrowser => 'आपके ब्राउज़र में खोला गया';

  @override
  String get cprHintOffPr =>
      'Mergelio में पुल रिक्वेस्ट बनाने के लिए, प्राथमिकताएँ → क्रेडेंशियल में “forge पर कार्यों की अनुमति दें” चालू करें।';

  @override
  String get cprHintOffMr =>
      'Mergelio में मर्ज रिक्वेस्ट बनाने के लिए, प्राथमिकताएँ → क्रेडेंशियल में “forge पर कार्यों की अनुमति दें” चालू करें।';

  @override
  String cprHintNoTokenPr(String forge) {
    return 'Mergelio में पुल रिक्वेस्ट बनाने के लिए, प्राथमिकताएँ → क्रेडेंशियल में $forge टोकन जोड़ें।';
  }

  @override
  String cprHintNoTokenMr(String forge) {
    return 'Mergelio में मर्ज रिक्वेस्ट बनाने के लिए, प्राथमिकताएँ → क्रेडेंशियल में $forge टोकन जोड़ें।';
  }

  @override
  String cprHintReadOnlyPr(String scope) {
    return 'यह टोकन सिर्फ़ पढ़ सकता है। Mergelio में पुल रिक्वेस्ट बनाने के लिए “$scope” स्कोप चाहिए।';
  }

  @override
  String cprHintReadOnlyMr(String scope) {
    return 'यह टोकन सिर्फ़ पढ़ सकता है। Mergelio में मर्ज रिक्वेस्ट बनाने के लिए “$scope” स्कोप चाहिए।';
  }

  @override
  String get ixClose => 'इशू बंद करें';

  @override
  String get ixReopen => 'इशू फिर से खोलें';

  @override
  String get ixClosedDone => 'इशू बंद किया गया';

  @override
  String get ixReopenedDone => 'इशू फिर से खोला गया';

  @override
  String get ixLabels => 'लेबल…';

  @override
  String ixLabelsTitle(int number) {
    return '#$number पर लेबल';
  }

  @override
  String get ixLabelsNone =>
      'इस रिपॉज़िटरी में अभी कोई लेबल नहीं है। लेबल forge पर बनाए जाते हैं।';

  @override
  String get ixLabelsSave => 'सहेजें';

  @override
  String get ixLabelsDone => 'लेबल अपडेट हो गए';

  @override
  String get ixNew => 'नया इशू';

  @override
  String ixCreated(int number) {
    return 'इशू #$number बनाया गया';
  }

  @override
  String get ixOpenIssue => 'खोलें';

  @override
  String get ixMaybeCreated =>
      'समय पर कोई जवाब नहीं मिला — हो सकता है यह फिर भी बन गया हो। दोबारा बनाने से पहले इशू जाँच लें।';

  @override
  String ixAccessUnknown(String forge) {
    return 'यह जाँचा नहीं जा सका कि $forge टोकन क्या कर सकता है, इसलिए इसके बजाय नए इशू का पेज खोला गया';
  }

  @override
  String get ixHintOff =>
      'Mergelio में इशू बनाने के लिए, प्राथमिकताएँ → क्रेडेंशियल में “forge पर कार्यों की अनुमति दें” चालू करें।';

  @override
  String ixHintNoToken(String forge) {
    return 'Mergelio में इशू बनाने के लिए, प्राथमिकताएँ → क्रेडेंशियल में $forge टोकन जोड़ें।';
  }

  @override
  String ixHintReadOnly(String scope) {
    return 'यह टोकन सिर्फ़ पढ़ सकता है। Mergelio में इशू बनाने के लिए “$scope” स्कोप चाहिए।';
  }

  @override
  String get forgeCouldNotOpenNewIssue =>
      'नए इशू का पेज आपके ब्राउज़र में नहीं खुल सका';

  @override
  String get prefsTabAi => 'AI';

  @override
  String get aiOllamaTitle => 'लोकल मॉडल (Ollama)';

  @override
  String get aiOllamaEnable => 'लोकल Ollama मॉडल उपयोग करें';

  @override
  String get aiOllamaEnableHint =>
      'Mergelio सिर्फ़ नीचे दिए पते वाले Ollama सर्वर से बात करता है। यह बंद होने पर किसी से संपर्क नहीं किया जाता।';

  @override
  String get aiOllamaAddress => 'सर्वर का पता';

  @override
  String get aiOllamaAddressInvalid =>
      'यूज़र नाम या पासवर्ड के बिना एक http:// या https:// पता दर्ज करें, जैसे http://localhost:11434';

  @override
  String get aiOllamaChecking => 'जाँच हो रही है…';

  @override
  String aiOllamaConnected(String version) {
    return 'कनेक्ट है — Ollama $version';
  }

  @override
  String aiOllamaUnreachable(String address) {
    return '$address पर Ollama नहीं चल रहा';
  }

  @override
  String get aiOllamaNotOllama =>
      'इस पते पर किसी ने जवाब दिया, लेकिन वह Ollama नहीं है';

  @override
  String aiOllamaHttpError(int code) {
    return 'सर्वर ने HTTP $code के साथ जवाब दिया। अगर Ollama किसी प्रॉक्सी के पीछे है, तो जाँचें कि वह रिक्वेस्ट को आगे जाने देती है।';
  }

  @override
  String get aiOllamaRefresh => 'फिर से जाँचें';

  @override
  String get aiOllamaModel => 'मॉडल';

  @override
  String get aiOllamaNoModels =>
      'अभी तक कोई मॉडल डाउनलोड नहीं हुआ। टर्मिनल में “ollama pull <model>” चलाएँ, फिर दोबारा जाँचें।';

  @override
  String get aiOllamaModelsFailed => 'डाउनलोड किए गए मॉडल सूचीबद्ध नहीं हो सके';

  @override
  String get aiOllamaModelNone => 'मॉडल चुनें';

  @override
  String aiOllamaModelMissing(String model) {
    return '$model अब इस सर्वर पर डाउनलोड नहीं है';
  }

  @override
  String get aiGenButton => 'AI से मैसेज लिखें';

  @override
  String get aiGenTitle => 'कमिट मैसेज लिखा जा रहा है';

  @override
  String aiGenWorking(String model) {
    return '$model मैसेज लिख रहा है…';
  }

  @override
  String aiGenRemote(String host) {
    return 'इसके लिए आपके बदलाव $host को भेजे जाते हैं।';
  }

  @override
  String aiGenFailed(String reason) {
    return 'कोई मैसेज नहीं लिखा गया: $reason';
  }

  @override
  String get aiGenNothing => 'मॉडल के जवाब में कोई मैसेज नहीं था';

  @override
  String get aiGenOwnTitle => 'मैसेज ख़ुद लिखें';

  @override
  String get aiGenOwnHint =>
      'यह वह मैसेज है जो git ने स्क्वैश किए गए कमिट को जोड़कर बनाया। इसे बदलें, या जैसा है वैसा रखें।';

  @override
  String get aiGenKeep => 'git का मैसेज रखें';

  @override
  String aiGenProgress(int index, int count, String subject) {
    return 'स्क्वैश किया गया कमिट $count में से $index: $subject';
  }

  @override
  String get rbAiSquash => 'स्क्वैश किए गए कमिट मैसेज AI से लिखें';

  @override
  String rbAiSquashHint(String model) {
    return 'रीबेस पूरा होने पर, $model स्क्वैश से बने हर कमिट के लिए नया मैसेज लिखता है। आप इसे रद्द करके अपना लिख सकते हैं।';
  }

  @override
  String get aiMergeButton => 'AI से मर्ज का सुझाव लें';

  @override
  String get aiMergeAll => 'सभी के लिए AI से सुझाव लें';

  @override
  String get aiMergeTitle => 'कॉन्फ़्लिक्ट मर्ज हो रहा है';

  @override
  String aiMergeWorking(String model) {
    return '$model कॉन्फ़्लिक्ट मर्ज कर रहा है…';
  }

  @override
  String get aiMergeSuggestion =>
      'AI सुझाव — इसे जाँचें, फिर उपयोग करें या बदलें। जब तक आप ऐसा नहीं करते, कुछ भी सुलझा नहीं माना जाता।';

  @override
  String aiMergeProgress(int index, int count, String path) {
    return '$path में कॉन्फ़्लिक्ट $count में से $index';
  }

  @override
  String get mergeLineByLine =>
      'हर पंक्ति सिर्फ़ एक तरफ़ बदली गई थी, इसलिए इसे base से पंक्ति-दर-पंक्ति मर्ज किया गया है। इसे जाँचें, फिर उपयोग करें।';

  @override
  String get aiMergeReplaceTitle => 'अपना संपादन बदलें?';

  @override
  String get aiMergeReplaceBody =>
      'इस कॉन्फ़्लिक्ट के परिणाम में आपके बदलाव हैं। नया सुझाव उन्हें बदल देगा।';

  @override
  String get aiMergeReplace => 'बदलें';

  @override
  String get insTitle => 'रिपॉज़िटरी आँकड़े';

  @override
  String get insPaletteOpen => 'रिपॉज़िटरी आँकड़े…';

  @override
  String get insPeriodAll => 'पूरा इतिहास';

  @override
  String get insPeriodYear => 'पिछले 12 महीने';

  @override
  String get insPeriodQuarter => 'पिछले 90 दिन';

  @override
  String get insPeriodMonth => 'पिछले 30 दिन';

  @override
  String get insStatCommits => 'कमिट';

  @override
  String get insStatContributors => 'योगदानकर्ता';

  @override
  String get insStatLines => 'बदली गई पंक्तियाँ';

  @override
  String get insStatFiles => 'बदली गई फ़ाइलें';

  @override
  String get insActivity => 'कमिट गतिविधि';

  @override
  String get insPerWeek => 'प्रति सप्ताह';

  @override
  String get insPerMonth => 'प्रति माह';

  @override
  String get insPerYear => 'प्रति वर्ष';

  @override
  String get insLoadFailed => 'इतिहास पढ़ा नहीं जा सका।';

  @override
  String get insRetry => 'फिर से कोशिश करें';

  @override
  String insWeekOf(String date) {
    return '$date से शुरू सप्ताह';
  }

  @override
  String insCommitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कमिट',
      one: '$count कमिट',
    );
    return '$_temp0';
  }

  @override
  String get insContributors => 'योगदानकर्ता';

  @override
  String get insFiles => 'सबसे ज़्यादा बदली गई फ़ाइलें';

  @override
  String insShowAll(int count) {
    return 'सभी दिखाएँ ($count)';
  }

  @override
  String get insShowFewer => 'कम दिखाएँ';

  @override
  String get insOnlyAuthor => 'केवल इस व्यक्ति का काम दिखाएँ';

  @override
  String get insShowEveryone => 'सभी को दिखाएँ';

  @override
  String get insEmpty => 'इस अवधि में कोई कमिट नहीं।';

  @override
  String get insFootnote =>
      'मर्ज कमिट नहीं गिने जाते। तारीखें बताती हैं कि हर बदलाव कब लिखा गया (लेखक की तारीख)। नाम रिपॉज़िटरी की .mailmap के अनुसार हैं।';

  @override
  String insTruncated(String count) {
    return 'केवल नवीनतम $count कमिट गिने गए हैं।';
  }
}
