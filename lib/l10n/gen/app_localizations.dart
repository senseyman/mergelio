import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pl'),
    Locale('pt'),
    Locale('uk'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Mergelio'**
  String get appTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @tooltipTerminal.
  ///
  /// In en, this message translates to:
  /// **'Terminal (⌘`)'**
  String get tooltipTerminal;

  /// No description provided for @tooltipSearch.
  ///
  /// In en, this message translates to:
  /// **'Search (⌘F)'**
  String get tooltipSearch;

  /// No description provided for @tooltipPalette.
  ///
  /// In en, this message translates to:
  /// **'Command palette (⌘K)'**
  String get tooltipPalette;

  /// No description provided for @tooltipPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences (⌘,)'**
  String get tooltipPreferences;

  /// No description provided for @tooltipProfiles.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get tooltipProfiles;

  /// No description provided for @tooltipProjectFiles.
  ///
  /// In en, this message translates to:
  /// **'Project files'**
  String get tooltipProjectFiles;

  /// No description provided for @tooltipHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tooltipHistory;

  /// No description provided for @opFetch.
  ///
  /// In en, this message translates to:
  /// **'Fetch'**
  String get opFetch;

  /// No description provided for @opPull.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get opPull;

  /// No description provided for @opPullRebase.
  ///
  /// In en, this message translates to:
  /// **'Pull (rebase)'**
  String get opPullRebase;

  /// No description provided for @opPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get opPush;

  /// No description provided for @opPushOrigin.
  ///
  /// In en, this message translates to:
  /// **'Push origin'**
  String get opPushOrigin;

  /// No description provided for @opForcePush.
  ///
  /// In en, this message translates to:
  /// **'Force-push (with lease)'**
  String get opForcePush;

  /// No description provided for @opPushOptions.
  ///
  /// In en, this message translates to:
  /// **'Push…'**
  String get opPushOptions;

  /// No description provided for @welcomeOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get welcomeOpen;

  /// No description provided for @welcomeRecents.
  ///
  /// In en, this message translates to:
  /// **'Recent repositories'**
  String get welcomeRecents;

  /// No description provided for @welcomeNoRecents.
  ///
  /// In en, this message translates to:
  /// **'No recent repositories yet'**
  String get welcomeNoRecents;

  /// No description provided for @prefsTitle.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get prefsTitle;

  /// No description provided for @prefsTabGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get prefsTabGeneral;

  /// No description provided for @prefsTabAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get prefsTabAppearance;

  /// No description provided for @prefsTabShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get prefsTabShortcuts;

  /// No description provided for @prefsTabCredentials.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get prefsTabCredentials;

  /// No description provided for @prefsAutoFetch.
  ///
  /// In en, this message translates to:
  /// **'Auto-fetch'**
  String get prefsAutoFetch;

  /// No description provided for @prefsFetchNotesWithFetch.
  ///
  /// In en, this message translates to:
  /// **'Fetch notes with every fetch'**
  String get prefsFetchNotesWithFetch;

  /// No description provided for @prefsAutoFetchInterval.
  ///
  /// In en, this message translates to:
  /// **'Auto-fetch interval'**
  String get prefsAutoFetchInterval;

  /// No description provided for @prefsConfirmDestructive.
  ///
  /// In en, this message translates to:
  /// **'Confirm destructive actions'**
  String get prefsConfirmDestructive;

  /// No description provided for @prefsRestoreTabs.
  ///
  /// In en, this message translates to:
  /// **'Restore tabs on launch'**
  String get prefsRestoreTabs;

  /// No description provided for @prefsZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get prefsZoom;

  /// No description provided for @prefsGroupStyle.
  ///
  /// In en, this message translates to:
  /// **'Group switcher'**
  String get prefsGroupStyle;

  /// No description provided for @prefsPullStrategy.
  ///
  /// In en, this message translates to:
  /// **'Pull strategy'**
  String get prefsPullStrategy;

  /// No description provided for @prefsPullAutostash.
  ///
  /// In en, this message translates to:
  /// **'Autostash on pull'**
  String get prefsPullAutostash;

  /// No description provided for @prefsDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get prefsDateFormat;

  /// No description provided for @prefsGraphColumns.
  ///
  /// In en, this message translates to:
  /// **'Graph columns'**
  String get prefsGraphColumns;

  /// No description provided for @prefsCompactRows.
  ///
  /// In en, this message translates to:
  /// **'Compact rows'**
  String get prefsCompactRows;

  /// No description provided for @prefsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get prefsLanguage;

  /// No description provided for @prefsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get prefsTheme;

  /// No description provided for @prefsAccent.
  ///
  /// In en, this message translates to:
  /// **'Accent'**
  String get prefsAccent;

  /// No description provided for @prefsBranchColours.
  ///
  /// In en, this message translates to:
  /// **'Branch colours'**
  String get prefsBranchColours;

  /// No description provided for @prefsResetColours.
  ///
  /// In en, this message translates to:
  /// **'Reset colours'**
  String get prefsResetColours;

  /// No description provided for @prefsSavedThemes.
  ///
  /// In en, this message translates to:
  /// **'Saved themes'**
  String get prefsSavedThemes;

  /// No description provided for @prefsSaveCurrent.
  ///
  /// In en, this message translates to:
  /// **'Save current…'**
  String get prefsSaveCurrent;

  /// No description provided for @strategyMerge.
  ///
  /// In en, this message translates to:
  /// **'merge'**
  String get strategyMerge;

  /// No description provided for @strategyRebase.
  ///
  /// In en, this message translates to:
  /// **'rebase'**
  String get strategyRebase;

  /// No description provided for @dateMedium.
  ///
  /// In en, this message translates to:
  /// **'medium'**
  String get dateMedium;

  /// No description provided for @dateIso.
  ///
  /// In en, this message translates to:
  /// **'ISO'**
  String get dateIso;

  /// No description provided for @dateShort.
  ///
  /// In en, this message translates to:
  /// **'short'**
  String get dateShort;

  /// No description provided for @prefsClockFormat.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get prefsClockFormat;

  /// No description provided for @clock24.
  ///
  /// In en, this message translates to:
  /// **'24-hour'**
  String get clock24;

  /// No description provided for @clock12.
  ///
  /// In en, this message translates to:
  /// **'12-hour'**
  String get clock12;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'system'**
  String get themeSystem;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @graphHistory.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get graphHistory;

  /// No description provided for @graphLoadingOlder.
  ///
  /// In en, this message translates to:
  /// **'Loading older commits…'**
  String get graphLoadingOlder;

  /// No description provided for @graphCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get graphCompact;

  /// No description provided for @filterHideMerges.
  ///
  /// In en, this message translates to:
  /// **'Hide merges'**
  String get filterHideMerges;

  /// No description provided for @filterHideTags.
  ///
  /// In en, this message translates to:
  /// **'Hide tags'**
  String get filterHideTags;

  /// No description provided for @filterContentRegex.
  ///
  /// In en, this message translates to:
  /// **'Regex'**
  String get filterContentRegex;

  /// No description provided for @searchContentHint.
  ///
  /// In en, this message translates to:
  /// **'In diffs…'**
  String get searchContentHint;

  /// No description provided for @searchContentHelp.
  ///
  /// In en, this message translates to:
  /// **'Commits that added or removed this text'**
  String get searchContentHelp;

  /// No description provided for @searchContentRegexHelp.
  ///
  /// In en, this message translates to:
  /// **'Commits with an added or removed line matching this regular expression'**
  String get searchContentRegexHelp;

  /// No description provided for @searchRunning.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get searchRunning;

  /// No description provided for @searchNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get searchNoMatches;

  /// No description provided for @searchAuthorHelp.
  ///
  /// In en, this message translates to:
  /// **'Name or email, searched across the whole history'**
  String get searchAuthorHelp;

  /// No description provided for @searchOlderMatchesHelp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Up to {count} more match in older history — load more} other{Up to {count} more matches in older history — load more}}'**
  String searchOlderMatchesHelp(int count);

  /// No description provided for @filterDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get filterDate;

  /// No description provided for @filterDateHelp.
  ///
  /// In en, this message translates to:
  /// **'Filter by the date the commit was authored'**
  String get filterDateHelp;

  /// No description provided for @filterDateAny.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get filterDateAny;

  /// No description provided for @filterDateWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get filterDateWeek;

  /// No description provided for @filterDateMonth.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get filterDateMonth;

  /// No description provided for @filterDateYear.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get filterDateYear;

  /// No description provided for @filterDateCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom range…'**
  String get filterDateCustom;

  /// No description provided for @filterDateSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String filterDateSince(String date);

  /// No description provided for @filterDateUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String filterDateUntil(String date);

  /// No description provided for @menuCheckout.
  ///
  /// In en, this message translates to:
  /// **'Checkout this commit'**
  String get menuCheckout;

  /// No description provided for @menuCreateBranch.
  ///
  /// In en, this message translates to:
  /// **'Create branch here'**
  String get menuCreateBranch;

  /// No description provided for @menuCreateTag.
  ///
  /// In en, this message translates to:
  /// **'Create tag here'**
  String get menuCreateTag;

  /// No description provided for @menuCherryPick.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick'**
  String get menuCherryPick;

  /// No description provided for @menuRevert.
  ///
  /// In en, this message translates to:
  /// **'Revert'**
  String get menuRevert;

  /// No description provided for @menuRebaseHere.
  ///
  /// In en, this message translates to:
  /// **'Rebase to here…'**
  String get menuRebaseHere;

  /// No description provided for @menuCreateFixup.
  ///
  /// In en, this message translates to:
  /// **'Prepare fixup for this commit'**
  String get menuCreateFixup;

  /// No description provided for @menuResetMixed.
  ///
  /// In en, this message translates to:
  /// **'Reset here (--mixed)'**
  String get menuResetMixed;

  /// No description provided for @menuResetHard.
  ///
  /// In en, this message translates to:
  /// **'Reset here (--hard)'**
  String get menuResetHard;

  /// No description provided for @menuEditMessage.
  ///
  /// In en, this message translates to:
  /// **'Edit message…'**
  String get menuEditMessage;

  /// No description provided for @menuSplitCommit.
  ///
  /// In en, this message translates to:
  /// **'Split commit…'**
  String get menuSplitCommit;

  /// No description provided for @menuCopySummary.
  ///
  /// In en, this message translates to:
  /// **'Copy summary'**
  String get menuCopySummary;

  /// No description provided for @menuCopyDescription.
  ///
  /// In en, this message translates to:
  /// **'Copy description'**
  String get menuCopyDescription;

  /// No description provided for @menuCopyMessage.
  ///
  /// In en, this message translates to:
  /// **'Copy message'**
  String get menuCopyMessage;

  /// No description provided for @menuCopySha.
  ///
  /// In en, this message translates to:
  /// **'Copy SHA'**
  String get menuCopySha;

  /// No description provided for @menuMarkCompare.
  ///
  /// In en, this message translates to:
  /// **'Mark for comparison'**
  String get menuMarkCompare;

  /// No description provided for @menuClearCompareMark.
  ///
  /// In en, this message translates to:
  /// **'Clear comparison mark'**
  String get menuClearCompareMark;

  /// No description provided for @menuCompareWith.
  ///
  /// In en, this message translates to:
  /// **'Compare with {ref}'**
  String menuCompareWith(String ref);

  /// No description provided for @rewordTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit commit message'**
  String get rewordTitle;

  /// No description provided for @commitMessageUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read this commit\'s message'**
  String get commitMessageUnreadable;

  /// No description provided for @rewordPushedTitle.
  ///
  /// In en, this message translates to:
  /// **'Rewrite a pushed commit?'**
  String get rewordPushedTitle;

  /// No description provided for @rewordPushedBody.
  ///
  /// In en, this message translates to:
  /// **'This commit is already on {branches}. Changing its message rewrites history, so the branch will need a force push and anyone who pulled it will have to reset.'**
  String rewordPushedBody(String branches);

  /// No description provided for @rewordPushedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Rewrite anyway'**
  String get rewordPushedConfirm;

  /// No description provided for @splitPushedBody.
  ///
  /// In en, this message translates to:
  /// **'This commit is already on {branches}. Splitting it rewrites history, so the branch will need a force push and anyone who pulled it will have to reset.'**
  String splitPushedBody(String branches);

  /// No description provided for @mergeResolveConflicts.
  ///
  /// In en, this message translates to:
  /// **'Resolve conflicts'**
  String get mergeResolveConflicts;

  /// No description provided for @mergeRebase.
  ///
  /// In en, this message translates to:
  /// **'Rebase'**
  String get mergeRebase;

  /// No description provided for @mergeCherryPick.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick {sha}'**
  String mergeCherryPick(String sha);

  /// No description provided for @mergeRevert.
  ///
  /// In en, this message translates to:
  /// **'Revert {sha}'**
  String mergeRevert(String sha);

  /// No description provided for @mergeInto.
  ///
  /// In en, this message translates to:
  /// **'Merge {branch} → {into}'**
  String mergeInto(String branch, String into);

  /// No description provided for @mergeBranch.
  ///
  /// In en, this message translates to:
  /// **'Merge {branch}'**
  String mergeBranch(String branch);

  /// No description provided for @mergeResolvedCount.
  ///
  /// In en, this message translates to:
  /// **'{resolved} / {total} resolved'**
  String mergeResolvedCount(int resolved, int total);

  /// No description provided for @mergeNextUnresolved.
  ///
  /// In en, this message translates to:
  /// **'Next unresolved'**
  String get mergeNextUnresolved;

  /// No description provided for @mergeAbort.
  ///
  /// In en, this message translates to:
  /// **'Abort'**
  String get mergeAbort;

  /// No description provided for @mergeResolve.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get mergeResolve;

  /// No description provided for @a11yCommitRow.
  ///
  /// In en, this message translates to:
  /// **'Commit {sha} by {author}: {message}'**
  String a11yCommitRow(String sha, String author, String message);

  /// No description provided for @a11yWorkingChanges.
  ///
  /// In en, this message translates to:
  /// **'Working tree changes'**
  String get a11yWorkingChanges;

  /// No description provided for @a11yCommitGraph.
  ///
  /// In en, this message translates to:
  /// **'Commit history graph'**
  String get a11yCommitGraph;

  /// No description provided for @shellAddRepository.
  ///
  /// In en, this message translates to:
  /// **'Add repository'**
  String get shellAddRepository;

  /// No description provided for @shellOpenRepoMenu.
  ///
  /// In en, this message translates to:
  /// **'Open…'**
  String get shellOpenRepoMenu;

  /// No description provided for @shellCloneRepoMenu.
  ///
  /// In en, this message translates to:
  /// **'Clone…'**
  String get shellCloneRepoMenu;

  /// No description provided for @shellCreateRepoMenu.
  ///
  /// In en, this message translates to:
  /// **'Create…'**
  String get shellCreateRepoMenu;

  /// No description provided for @shellOpenRecentMenu.
  ///
  /// In en, this message translates to:
  /// **'Open recent'**
  String get shellOpenRecentMenu;

  /// No description provided for @shellRepoGroup.
  ///
  /// In en, this message translates to:
  /// **'Repo group'**
  String get shellRepoGroup;

  /// No description provided for @shellAllGroups.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get shellAllGroups;

  /// No description provided for @shellNewGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get shellNewGroup;

  /// No description provided for @shellNewGroupMenu.
  ///
  /// In en, this message translates to:
  /// **'New group…'**
  String get shellNewGroupMenu;

  /// No description provided for @shellGroupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get shellGroupName;

  /// No description provided for @shellRenameGroup.
  ///
  /// In en, this message translates to:
  /// **'Rename group'**
  String get shellRenameGroup;

  /// No description provided for @shellRenameMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename…'**
  String get shellRenameMenu;

  /// No description provided for @shellRenameGroupMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename group…'**
  String get shellRenameGroupMenu;

  /// No description provided for @shellDeleteGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete group?'**
  String get shellDeleteGroupTitle;

  /// No description provided for @shellDeleteGroupMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete group…'**
  String get shellDeleteGroupMenu;

  /// No description provided for @shellDeleteGroupBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is removed from the switcher. Repositories in it stay open, without a group.'**
  String shellDeleteGroupBody(String name);

  /// No description provided for @shellCloseTab.
  ///
  /// In en, this message translates to:
  /// **'Close tab'**
  String get shellCloseTab;

  /// No description provided for @shellCloseOthers.
  ///
  /// In en, this message translates to:
  /// **'Close others'**
  String get shellCloseOthers;

  /// No description provided for @shellRemoveFromGroup.
  ///
  /// In en, this message translates to:
  /// **'Remove from {name}'**
  String shellRemoveFromGroup(String name);

  /// No description provided for @shellMoveToGroup.
  ///
  /// In en, this message translates to:
  /// **'Move to {name}'**
  String shellMoveToGroup(String name);

  /// No description provided for @tabWorktree.
  ///
  /// In en, this message translates to:
  /// **'Worktree'**
  String get tabWorktree;

  /// No description provided for @tabWorktreeOf.
  ///
  /// In en, this message translates to:
  /// **'Worktree of {parent}'**
  String tabWorktreeOf(String parent);

  /// No description provided for @wtAdd.
  ///
  /// In en, this message translates to:
  /// **'Add worktree'**
  String get wtAdd;

  /// No description provided for @wtLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get wtLocation;

  /// No description provided for @wtBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse…'**
  String get wtBrowse;

  /// No description provided for @wtNewBranch.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get wtNewBranch;

  /// No description provided for @wtFrom.
  ///
  /// In en, this message translates to:
  /// **'from'**
  String get wtFrom;

  /// No description provided for @wtExistingBranch.
  ///
  /// In en, this message translates to:
  /// **'Existing branch'**
  String get wtExistingBranch;

  /// No description provided for @wtDetachedAt.
  ///
  /// In en, this message translates to:
  /// **'Detached at'**
  String get wtDetachedAt;

  /// No description provided for @wtHeldBy.
  ///
  /// In en, this message translates to:
  /// **'— in {name}'**
  String wtHeldBy(String name);

  /// No description provided for @wtBranchExists.
  ///
  /// In en, this message translates to:
  /// **'That branch already exists'**
  String get wtBranchExists;

  /// No description provided for @wtDirNotEmpty.
  ///
  /// In en, this message translates to:
  /// **'That directory is not empty'**
  String get wtDirNotEmpty;

  /// No description provided for @wtSubmodulesNote.
  ///
  /// In en, this message translates to:
  /// **'Submodules are not checked out in a new worktree; initialise them there yourself.'**
  String get wtSubmodulesNote;

  /// No description provided for @wtOpenInNewTab.
  ///
  /// In en, this message translates to:
  /// **'Open in a new tab'**
  String get wtOpenInNewTab;

  /// No description provided for @wtRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove worktree?'**
  String get wtRemoveTitle;

  /// No description provided for @wtCheckedOutBranch.
  ///
  /// In en, this message translates to:
  /// **'Checked out: {branch}'**
  String wtCheckedOutBranch(String branch);

  /// No description provided for @wtDirDeleted.
  ///
  /// In en, this message translates to:
  /// **'The directory will be deleted.'**
  String get wtDirDeleted;

  /// No description provided for @wtRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get wtRemove;

  /// No description provided for @wtHasChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Worktree has changes'**
  String get wtHasChangesTitle;

  /// No description provided for @wtForcingDiscards.
  ///
  /// In en, this message translates to:
  /// **'Forcing discards those changes.'**
  String get wtForcingDiscards;

  /// No description provided for @wtForceRemove.
  ///
  /// In en, this message translates to:
  /// **'Force remove'**
  String get wtForceRemove;

  /// No description provided for @wtMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move worktree'**
  String get wtMoveTitle;

  /// No description provided for @wtAlreadyThere.
  ///
  /// In en, this message translates to:
  /// **'That is where it already is'**
  String get wtAlreadyThere;

  /// No description provided for @wtNewLocationFor.
  ///
  /// In en, this message translates to:
  /// **'New location for {name}'**
  String wtNewLocationFor(String name);

  /// No description provided for @wtMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get wtMove;

  /// No description provided for @wtAlreadyCheckedOut.
  ///
  /// In en, this message translates to:
  /// **'Already checked out'**
  String get wtAlreadyCheckedOut;

  /// No description provided for @wtCheckedOutInWorktreeAt.
  ///
  /// In en, this message translates to:
  /// **'{branch} is checked out in the worktree at'**
  String wtCheckedOutInWorktreeAt(String branch);

  /// No description provided for @wtTwoPlacesWarning.
  ///
  /// In en, this message translates to:
  /// **'Checking out anyway puts the branch in two places at once; commits made in one leave the other behind.'**
  String get wtTwoPlacesWarning;

  /// No description provided for @wtCheckoutAnyway.
  ///
  /// In en, this message translates to:
  /// **'Checkout anyway'**
  String get wtCheckoutAnyway;

  /// No description provided for @wtOpenWorktree.
  ///
  /// In en, this message translates to:
  /// **'Open worktree'**
  String get wtOpenWorktree;

  /// No description provided for @wtPruneTitle.
  ///
  /// In en, this message translates to:
  /// **'Prune stale worktrees'**
  String get wtPruneTitle;

  /// No description provided for @wtNothingToPrune.
  ///
  /// In en, this message translates to:
  /// **'Nothing to prune.'**
  String get wtNothingToPrune;

  /// No description provided for @wtEntriesWillBeRemoved.
  ///
  /// In en, this message translates to:
  /// **'These entries will be removed:'**
  String get wtEntriesWillBeRemoved;

  /// No description provided for @wtPrune.
  ///
  /// In en, this message translates to:
  /// **'Prune'**
  String get wtPrune;

  /// No description provided for @sbRepository.
  ///
  /// In en, this message translates to:
  /// **'Repository'**
  String get sbRepository;

  /// No description provided for @sbCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get sbCollapse;

  /// No description provided for @sbCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not read repository'**
  String get sbCouldNotRead;

  /// No description provided for @sbRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get sbRetry;

  /// No description provided for @sbBranches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get sbBranches;

  /// No description provided for @sbNoBranches.
  ///
  /// In en, this message translates to:
  /// **'No branches'**
  String get sbNoBranches;

  /// No description provided for @sbRemotes.
  ///
  /// In en, this message translates to:
  /// **'Remotes'**
  String get sbRemotes;

  /// No description provided for @sbNoRemotes.
  ///
  /// In en, this message translates to:
  /// **'No remotes'**
  String get sbNoRemotes;

  /// No description provided for @sbTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get sbTags;

  /// No description provided for @sbNoTags.
  ///
  /// In en, this message translates to:
  /// **'No tags'**
  String get sbNoTags;

  /// No description provided for @sbStashes.
  ///
  /// In en, this message translates to:
  /// **'Stashes'**
  String get sbStashes;

  /// No description provided for @sbNoStashes.
  ///
  /// In en, this message translates to:
  /// **'No stashes'**
  String get sbNoStashes;

  /// No description provided for @sbReflog.
  ///
  /// In en, this message translates to:
  /// **'Reflog'**
  String get sbReflog;

  /// No description provided for @sbNoReflog.
  ///
  /// In en, this message translates to:
  /// **'No reflog entries'**
  String get sbNoReflog;

  /// No description provided for @sbCopySha.
  ///
  /// In en, this message translates to:
  /// **'Copy SHA'**
  String get sbCopySha;

  /// No description provided for @sbReflogFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the reflog'**
  String get sbReflogFailed;

  /// No description provided for @sbReflogTruncated.
  ///
  /// In en, this message translates to:
  /// **'Showing the first {count} entries'**
  String sbReflogTruncated(int count);

  /// No description provided for @sbReflogDetachTitle.
  ///
  /// In en, this message translates to:
  /// **'Check out {sha}?'**
  String sbReflogDetachTitle(String sha);

  /// No description provided for @sbReflogDetachBody.
  ///
  /// In en, this message translates to:
  /// **'Leaves HEAD detached at this commit. No branch moves, so you can return to the branch you were on at any time.'**
  String get sbReflogDetachBody;

  /// No description provided for @sbReflogDetach.
  ///
  /// In en, this message translates to:
  /// **'Check out'**
  String get sbReflogDetach;

  /// No description provided for @sbReflogFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter entries'**
  String get sbReflogFilter;

  /// No description provided for @sbReflogNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching entries'**
  String get sbReflogNoMatches;

  /// No description provided for @sbBranchFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter branches'**
  String get sbBranchFilter;

  /// No description provided for @sbBranchNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching branches'**
  String get sbBranchNoMatches;

  /// No description provided for @sbClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get sbClearFilter;

  /// No description provided for @grfHide.
  ///
  /// In en, this message translates to:
  /// **'Hide in graph'**
  String get grfHide;

  /// No description provided for @grfShow.
  ///
  /// In en, this message translates to:
  /// **'Show in graph'**
  String get grfShow;

  /// No description provided for @grfSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo in graph'**
  String get grfSolo;

  /// No description provided for @grfUnsolo.
  ///
  /// In en, this message translates to:
  /// **'Stop soloing'**
  String get grfUnsolo;

  /// No description provided for @grfHiddenMark.
  ///
  /// In en, this message translates to:
  /// **'Hidden in the graph'**
  String get grfHiddenMark;

  /// No description provided for @grfSoloMark.
  ///
  /// In en, this message translates to:
  /// **'Soloed in the graph'**
  String get grfSoloMark;

  /// No description provided for @grfBarSolo.
  ///
  /// In en, this message translates to:
  /// **'Graph shows only {names}'**
  String grfBarSolo(String names);

  /// No description provided for @grfBarHidden.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 branch hidden from the graph} other{{count} branches hidden from the graph}}'**
  String grfBarHidden(int count);

  /// No description provided for @grfShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get grfShowAll;

  /// No description provided for @sbSubmodules.
  ///
  /// In en, this message translates to:
  /// **'Submodules'**
  String get sbSubmodules;

  /// No description provided for @sbNoSubmodules.
  ///
  /// In en, this message translates to:
  /// **'No submodules'**
  String get sbNoSubmodules;

  /// No description provided for @sbAddRemoteRow.
  ///
  /// In en, this message translates to:
  /// **'Add remote…'**
  String get sbAddRemoteRow;

  /// No description provided for @sbAddRemoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Add remote'**
  String get sbAddRemoteTitle;

  /// No description provided for @sbAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get sbAdd;

  /// No description provided for @sbAddSubmoduleRow.
  ///
  /// In en, this message translates to:
  /// **'Add submodule…'**
  String get sbAddSubmoduleRow;

  /// No description provided for @sbPop.
  ///
  /// In en, this message translates to:
  /// **'Pop'**
  String get sbPop;

  /// No description provided for @sbInit.
  ///
  /// In en, this message translates to:
  /// **'Init'**
  String get sbInit;

  /// No description provided for @sbUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get sbUpdate;

  /// No description provided for @sbUpdateToRemote.
  ///
  /// In en, this message translates to:
  /// **'Update to remote'**
  String get sbUpdateToRemote;

  /// No description provided for @sbSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sbSync;

  /// No description provided for @sbDeinit.
  ///
  /// In en, this message translates to:
  /// **'Deinit'**
  String get sbDeinit;

  /// No description provided for @sbReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get sbReset;

  /// No description provided for @sbResetToUpstreamTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset {branch} to {upstream}?'**
  String sbResetToUpstreamTitle(String branch, String upstream);

  /// No description provided for @sbResetUnpushedBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} unpushed commit on {branch} will be removed. This can be undone.} other{{count} unpushed commits on {branch} will be removed. This can be undone.}}'**
  String sbResetUnpushedBody(int count, String branch);

  /// No description provided for @sbResetMovedBody.
  ///
  /// In en, this message translates to:
  /// **'{branch} will be moved to {upstream}. This can be undone.'**
  String sbResetMovedBody(String branch, String upstream);

  /// No description provided for @sbCheckout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get sbCheckout;

  /// No description provided for @sbMergeIntoCurrent.
  ///
  /// In en, this message translates to:
  /// **'Merge into current'**
  String get sbMergeIntoCurrent;

  /// No description provided for @sbRebaseOntoCurrent.
  ///
  /// In en, this message translates to:
  /// **'Rebase onto current'**
  String get sbRebaseOntoCurrent;

  /// No description provided for @sbCompareWithCurrent.
  ///
  /// In en, this message translates to:
  /// **'Compare with current'**
  String get sbCompareWithCurrent;

  /// No description provided for @sbSetUpstreamItem.
  ///
  /// In en, this message translates to:
  /// **'Set upstream…'**
  String get sbSetUpstreamItem;

  /// No description provided for @sbSetUpstreamTitle.
  ///
  /// In en, this message translates to:
  /// **'Set upstream for {branch}'**
  String sbSetUpstreamTitle(String branch);

  /// No description provided for @sbSetUpstreamHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. origin/{branch}'**
  String sbSetUpstreamHint(String branch);

  /// No description provided for @sbResetToRemote.
  ///
  /// In en, this message translates to:
  /// **'Reset to remote…'**
  String get sbResetToRemote;

  /// No description provided for @sbRenameItem.
  ///
  /// In en, this message translates to:
  /// **'Rename…'**
  String get sbRenameItem;

  /// No description provided for @sbRenameBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename branch'**
  String get sbRenameBranchTitle;

  /// No description provided for @sbDeleteBranch.
  ///
  /// In en, this message translates to:
  /// **'Delete branch'**
  String get sbDeleteBranch;

  /// No description provided for @sbDeleteBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {branch}?'**
  String sbDeleteBranchTitle(String branch);

  /// No description provided for @sbDeleteBranchBody.
  ///
  /// In en, this message translates to:
  /// **'The branch ref will be removed. This can be undone.'**
  String get sbDeleteBranchBody;

  /// No description provided for @sbDeleteBranchAndRemote.
  ///
  /// In en, this message translates to:
  /// **'Delete branch and remote…'**
  String get sbDeleteBranchAndRemote;

  /// No description provided for @sbDeleteBothTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {branch} and {upstream}?'**
  String sbDeleteBothTitle(String branch, String upstream);

  /// No description provided for @sbDeleteBothBody.
  ///
  /// In en, this message translates to:
  /// **'The branch will be removed here and on the remote. Only the local half can be undone.'**
  String get sbDeleteBothBody;

  /// No description provided for @sbDeleteBoth.
  ///
  /// In en, this message translates to:
  /// **'Delete both'**
  String get sbDeleteBoth;

  /// No description provided for @sbCheckedOutIn.
  ///
  /// In en, this message translates to:
  /// **'Checked out in {name}'**
  String sbCheckedOutIn(String name);

  /// No description provided for @sbMergeSourceInto.
  ///
  /// In en, this message translates to:
  /// **'Merge «{source}» into «{target}»'**
  String sbMergeSourceInto(String source, String target);

  /// No description provided for @sbRebaseSourceOnto.
  ///
  /// In en, this message translates to:
  /// **'Rebase «{source}» onto «{target}»'**
  String sbRebaseSourceOnto(String source, String target);

  /// No description provided for @bdFastForward.
  ///
  /// In en, this message translates to:
  /// **'Fast-forward «{target}» to «{source}»'**
  String bdFastForward(String source, String target);

  /// No description provided for @bdMoveHere.
  ///
  /// In en, this message translates to:
  /// **'Move «{source}» to «{target}»'**
  String bdMoveHere(String source, String target);

  /// No description provided for @bdResetSoft.
  ///
  /// In en, this message translates to:
  /// **'Reset «{source}» to «{target}» (--soft)'**
  String bdResetSoft(String source, String target);

  /// No description provided for @bdResetMixed.
  ///
  /// In en, this message translates to:
  /// **'Reset «{source}» to «{target}» (--mixed)'**
  String bdResetMixed(String source, String target);

  /// No description provided for @bdResetHard.
  ///
  /// In en, this message translates to:
  /// **'Reset «{source}» to «{target}» (--hard)'**
  String bdResetHard(String source, String target);

  /// No description provided for @bdCherryPick.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick «{target}» onto «{source}»'**
  String bdCherryPick(String source, String target);

  /// No description provided for @bdMergeBody.
  ///
  /// In en, this message translates to:
  /// **'Switches to «{target}» and merges «{source}» into it.'**
  String bdMergeBody(String source, String target);

  /// No description provided for @bdRebaseBody.
  ///
  /// In en, this message translates to:
  /// **'Switches to «{source}» and replays its commits onto «{target}».'**
  String bdRebaseBody(String source, String target);

  /// No description provided for @bdFastForwardBody.
  ///
  /// In en, this message translates to:
  /// **'Moves «{target}» forward to «{source}». No new commit is made.'**
  String bdFastForwardBody(String source, String target);

  /// No description provided for @bdMoveHereBody.
  ///
  /// In en, this message translates to:
  /// **'Points «{source}» at «{target}» without switching to it. Commits only «{source}» had may become unreachable; undo puts it back.'**
  String bdMoveHereBody(String source, String target);

  /// No description provided for @bdResetSoftBody.
  ///
  /// In en, this message translates to:
  /// **'Moves «{source}» to «{target}». Changes from the commits it leaves behind stay staged.'**
  String bdResetSoftBody(String source, String target);

  /// No description provided for @bdResetMixedBody.
  ///
  /// In en, this message translates to:
  /// **'Moves «{source}» to «{target}». Changes from the commits it leaves behind stay in the working tree, unstaged.'**
  String bdResetMixedBody(String source, String target);

  /// No description provided for @bdResetHardBody.
  ///
  /// In en, this message translates to:
  /// **'Moves «{source}» to «{target}» and discards the commits it leaves behind. Uncommitted work is stashed first.'**
  String bdResetHardBody(String source, String target);

  /// No description provided for @bdCherryPickBody.
  ///
  /// In en, this message translates to:
  /// **'Switches to «{source}» and applies commit «{target}» on top of it.'**
  String bdCherryPickBody(String source, String target);

  /// No description provided for @sbTipSwitchHint.
  ///
  /// In en, this message translates to:
  /// **'Click to show its tip · double-click to switch to {branch}'**
  String sbTipSwitchHint(String branch);

  /// No description provided for @sbTipCheckoutHint.
  ///
  /// In en, this message translates to:
  /// **'Click to show its tip · double-click to check out {name}'**
  String sbTipCheckoutHint(String name);

  /// No description provided for @sbHasLocalBranch.
  ///
  /// In en, this message translates to:
  /// **'Has a local branch'**
  String get sbHasLocalBranch;

  /// No description provided for @sbSwitchTo.
  ///
  /// In en, this message translates to:
  /// **'Switch to {branch}'**
  String sbSwitchTo(String branch);

  /// No description provided for @sbCheckOutNamed.
  ///
  /// In en, this message translates to:
  /// **'Check out {name}'**
  String sbCheckOutNamed(String name);

  /// No description provided for @sbMergeNamedIntoCurrent.
  ///
  /// In en, this message translates to:
  /// **'Merge {name} into current'**
  String sbMergeNamedIntoCurrent(String name);

  /// No description provided for @sbResetToThis.
  ///
  /// In en, this message translates to:
  /// **'Reset {branch} to this'**
  String sbResetToThis(String branch);

  /// No description provided for @sbDeleteRemoteBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String sbDeleteRemoteBranchTitle(String name);

  /// No description provided for @sbDeleteRemoteBranchBody.
  ///
  /// In en, this message translates to:
  /// **'The branch will be deleted on {remote}. Any local branch of the same name stays. This cannot be undone.'**
  String sbDeleteRemoteBranchBody(String remote);

  /// No description provided for @sbDeleteNamedItem.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}…'**
  String sbDeleteNamedItem(String name);

  /// No description provided for @sbFetchRemote.
  ///
  /// In en, this message translates to:
  /// **'Fetch {remote}'**
  String sbFetchRemote(String remote);

  /// No description provided for @sbPrune.
  ///
  /// In en, this message translates to:
  /// **'Prune'**
  String get sbPrune;

  /// No description provided for @sbCopyUrl.
  ///
  /// In en, this message translates to:
  /// **'Copy URL'**
  String get sbCopyUrl;

  /// No description provided for @sbEditRemoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit remote'**
  String get sbEditRemoteTitle;

  /// No description provided for @sbEditRemoteItem.
  ///
  /// In en, this message translates to:
  /// **'Edit remote…'**
  String get sbEditRemoteItem;

  /// No description provided for @sbRemoveRemoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove remote {remote}?'**
  String sbRemoveRemoteTitle(String remote);

  /// No description provided for @sbRemoveRemoteBody.
  ///
  /// In en, this message translates to:
  /// **'Its remote-tracking branches go with it. Undo restores the remote; fetch to bring the branches back.'**
  String get sbRemoveRemoteBody;

  /// No description provided for @sbRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sbRemove;

  /// No description provided for @sbRemoveRemoteItem.
  ///
  /// In en, this message translates to:
  /// **'Remove remote…'**
  String get sbRemoveRemoteItem;

  /// No description provided for @sbPushTag.
  ///
  /// In en, this message translates to:
  /// **'Push tag'**
  String get sbPushTag;

  /// No description provided for @sbDeleteRemoteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete tag on remote…'**
  String get sbDeleteRemoteTag;

  /// No description provided for @sbDeleteRemoteTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete tag {tag} on {remote}?'**
  String sbDeleteRemoteTagTitle(String tag, String remote);

  /// No description provided for @sbDeleteRemoteTagBody.
  ///
  /// In en, this message translates to:
  /// **'The tag is removed from the remote. The local tag is kept, and this cannot be undone.'**
  String get sbDeleteRemoteTagBody;

  /// No description provided for @sbCopyName.
  ///
  /// In en, this message translates to:
  /// **'Copy name'**
  String get sbCopyName;

  /// No description provided for @sbCopyNamed.
  ///
  /// In en, this message translates to:
  /// **'Copy «{name}»'**
  String sbCopyNamed(String name);

  /// No description provided for @sbDeleteTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete tag {tag}?'**
  String sbDeleteTagTitle(String tag);

  /// No description provided for @sbDeleteTagBody.
  ///
  /// In en, this message translates to:
  /// **'The tag will be removed locally. This can be undone.'**
  String get sbDeleteTagBody;

  /// No description provided for @sbDeleteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete tag'**
  String get sbDeleteTag;

  /// No description provided for @sbRenameTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename tag'**
  String get sbRenameTagTitle;

  /// No description provided for @sbCheckoutDetached.
  ///
  /// In en, this message translates to:
  /// **'Checkout (detached HEAD)'**
  String get sbCheckoutDetached;

  /// No description provided for @sbCreateBranchFromTag.
  ///
  /// In en, this message translates to:
  /// **'Create branch from tag…'**
  String get sbCreateBranchFromTag;

  /// No description provided for @sbDropStashTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop {ref}?'**
  String sbDropStashTitle(String ref);

  /// No description provided for @sbDropStashBody.
  ///
  /// In en, this message translates to:
  /// **'The stash will be deleted. An Undo toast lets you restore it.'**
  String get sbDropStashBody;

  /// No description provided for @sbDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop'**
  String get sbDrop;

  /// No description provided for @sbRemoveSubmoduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String sbRemoveSubmoduleTitle(String name);

  /// No description provided for @sbRemoveSubmoduleBody.
  ///
  /// In en, this message translates to:
  /// **'The submodule at {path} will be deinitialized and removed from .gitmodules. This cannot be undone.'**
  String sbRemoveSubmoduleBody(String path);

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @commonUnsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get commonUnsavedChanges;

  /// No description provided for @commonFileChangedOnDisk.
  ///
  /// In en, this message translates to:
  /// **'File changed on disk'**
  String get commonFileChangedOnDisk;

  /// No description provided for @commonOverwrite.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get commonOverwrite;

  /// No description provided for @diffDiscardEditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard edits?'**
  String get diffDiscardEditsTitle;

  /// No description provided for @diffDiscardEditsBody.
  ///
  /// In en, this message translates to:
  /// **'What you typed here has not been written to {path}.'**
  String diffDiscardEditsBody(String path);

  /// No description provided for @diffSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get diffSelectAll;

  /// No description provided for @diffDiscardFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard {path}?'**
  String diffDiscardFileTitle(String path);

  /// No description provided for @diffDiscardFileBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes the untracked file. You can undo it.'**
  String get diffDiscardFileBody;

  /// No description provided for @filesEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get filesEditor;

  /// No description provided for @filesClosePath.
  ///
  /// In en, this message translates to:
  /// **'Close {path}'**
  String filesClosePath(String path);

  /// No description provided for @filesName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get filesName;

  /// No description provided for @filesRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get filesRenameTitle;

  /// No description provided for @filesNewName.
  ///
  /// In en, this message translates to:
  /// **'New name'**
  String get filesNewName;

  /// No description provided for @filesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String filesDeleteTitle(String name);

  /// No description provided for @filesDiscardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes to {name}?'**
  String filesDiscardChangesTitle(String name);

  /// No description provided for @filesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get filesRefresh;

  /// No description provided for @filesCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get filesCollapse;

  /// No description provided for @wtpAlsoDeleteUntracked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Also delete {count} untracked file} other{Also delete {count} untracked files}}'**
  String wtpAlsoDeleteUntracked(int count);

  /// No description provided for @diffDiscardHunkTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard hunk?'**
  String get diffDiscardHunkTitle;

  /// No description provided for @diffDiscardLinesTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Discard {count} line?} other{Discard {count} lines?}}'**
  String diffDiscardLinesTitle(int count);

  /// No description provided for @diffDiscardLinesBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the selected changes from the working tree. You can undo it.'**
  String get diffDiscardLinesBody;

  /// No description provided for @bbOpenRepoFirst.
  ///
  /// In en, this message translates to:
  /// **'Open a repository first'**
  String get bbOpenRepoFirst;

  /// No description provided for @bbOperationRunning.
  ///
  /// In en, this message translates to:
  /// **'An operation is already running'**
  String get bbOperationRunning;

  /// No description provided for @bbNoRemote.
  ///
  /// In en, this message translates to:
  /// **'No remote configured'**
  String get bbNoRemote;

  /// No description provided for @bbUndoLabelled.
  ///
  /// In en, this message translates to:
  /// **'Undo {label} (⌘Z)'**
  String bbUndoLabelled(String label);

  /// No description provided for @bbUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo (⌘Z)'**
  String get bbUndo;

  /// No description provided for @bbRedoLabelled.
  ///
  /// In en, this message translates to:
  /// **'Redo {label} (⌘⇧Z)'**
  String bbRedoLabelled(String label);

  /// No description provided for @bbRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo (⌘⇧Z)'**
  String get bbRedo;

  /// No description provided for @bbFetchOrigin.
  ///
  /// In en, this message translates to:
  /// **'Fetch origin'**
  String get bbFetchOrigin;

  /// No description provided for @bbFetchAllRemotes.
  ///
  /// In en, this message translates to:
  /// **'Fetch all remotes'**
  String get bbFetchAllRemotes;

  /// No description provided for @bbPullAllRemotes.
  ///
  /// In en, this message translates to:
  /// **'Pull (all remotes)'**
  String get bbPullAllRemotes;

  /// No description provided for @bbPullFfOnly.
  ///
  /// In en, this message translates to:
  /// **'Pull (fast-forward only)'**
  String get bbPullFfOnly;

  /// No description provided for @bbPullMerge.
  ///
  /// In en, this message translates to:
  /// **'Pull (merge)'**
  String get bbPullMerge;

  /// No description provided for @bbForcePushTitle.
  ///
  /// In en, this message translates to:
  /// **'Force-push?'**
  String get bbForcePushTitle;

  /// No description provided for @bbForcePushBody.
  ///
  /// In en, this message translates to:
  /// **'This overwrites the remote branch with your local history (using --force-with-lease, which still refuses if the remote moved unexpectedly).'**
  String get bbForcePushBody;

  /// No description provided for @bbForcePush.
  ///
  /// In en, this message translates to:
  /// **'Force-push'**
  String get bbForcePush;

  /// No description provided for @bbBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get bbBranch;

  /// No description provided for @bbMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get bbMerge;

  /// No description provided for @bbStash.
  ///
  /// In en, this message translates to:
  /// **'Stash'**
  String get bbStash;

  /// No description provided for @sbarNoProfile.
  ///
  /// In en, this message translates to:
  /// **'No profile'**
  String get sbarNoProfile;

  /// No description provided for @sbarNoRepository.
  ///
  /// In en, this message translates to:
  /// **'No repository'**
  String get sbarNoRepository;

  /// No description provided for @sbarDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get sbarDark;

  /// No description provided for @sbarLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get sbarLight;

  /// No description provided for @sbarCancelBusy.
  ///
  /// In en, this message translates to:
  /// **'Cancel {label}'**
  String sbarCancelBusy(String label);

  /// No description provided for @tbComingLater.
  ///
  /// In en, this message translates to:
  /// **'Coming in a later stage'**
  String get tbComingLater;

  /// No description provided for @tbTerminal.
  ///
  /// In en, this message translates to:
  /// **'Terminal'**
  String get tbTerminal;

  /// No description provided for @tbGlobalSearch.
  ///
  /// In en, this message translates to:
  /// **'Global search'**
  String get tbGlobalSearch;

  /// No description provided for @tbCommandPalette.
  ///
  /// In en, this message translates to:
  /// **'Command palette'**
  String get tbCommandPalette;

  /// No description provided for @railExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get railExpand;

  /// No description provided for @gaCheckoutBranch.
  ///
  /// In en, this message translates to:
  /// **'Checkout: {name}'**
  String gaCheckoutBranch(String name);

  /// No description provided for @gaFlyToCommit.
  ///
  /// In en, this message translates to:
  /// **'Fly to: {sha}  {message}'**
  String gaFlyToCommit(String sha, String message);

  /// No description provided for @rmcMomentsAgo.
  ///
  /// In en, this message translates to:
  /// **'moments ago'**
  String get rmcMomentsAgo;

  /// No description provided for @rmcMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String rmcMinutesAgo(int minutes);

  /// No description provided for @rmcHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String rmcHoursAgo(int hours);

  /// No description provided for @rmcDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String rmcDaysAgo(int days);

  /// No description provided for @rmcNotFetched.
  ///
  /// In en, this message translates to:
  /// **'This repository has not fetched yet.'**
  String get rmcNotFetched;

  /// No description provided for @rmcLastFetched.
  ///
  /// In en, this message translates to:
  /// **'Last fetched {age}.'**
  String rmcLastFetched(String age);

  /// No description provided for @rmcMergeFrom.
  ///
  /// In en, this message translates to:
  /// **'Merge from {remote}?'**
  String rmcMergeFrom(String remote);

  /// No description provided for @rmcStaleWarning.
  ///
  /// In en, this message translates to:
  /// **'{source} is a remote-tracking branch. It is only as current as the last fetch from {remote}.'**
  String rmcStaleWarning(String source, String remote);

  /// No description provided for @rmcMergeAsIs.
  ///
  /// In en, this message translates to:
  /// **'Merge as-is'**
  String get rmcMergeAsIs;

  /// No description provided for @rmcFetchAndMerge.
  ///
  /// In en, this message translates to:
  /// **'Fetch and merge'**
  String get rmcFetchAndMerge;

  /// No description provided for @ropCreateBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Create branch'**
  String get ropCreateBranchTitle;

  /// No description provided for @ropCurrentBranch.
  ///
  /// In en, this message translates to:
  /// **'current branch'**
  String get ropCurrentBranch;

  /// No description provided for @ropMergeIntoTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge into {branch}'**
  String ropMergeIntoTitle(String branch);

  /// No description provided for @ropCreateTagTitle.
  ///
  /// In en, this message translates to:
  /// **'Create tag'**
  String get ropCreateTagTitle;

  /// No description provided for @ropTagName.
  ///
  /// In en, this message translates to:
  /// **'Tag name'**
  String get ropTagName;

  /// No description provided for @ropType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ropType;

  /// No description provided for @ropTagMessage.
  ///
  /// In en, this message translates to:
  /// **'Tag message'**
  String get ropTagMessage;

  /// No description provided for @ropTagLightweight.
  ///
  /// In en, this message translates to:
  /// **'lightweight'**
  String get ropTagLightweight;

  /// No description provided for @ropTagAnnotated.
  ///
  /// In en, this message translates to:
  /// **'annotated'**
  String get ropTagAnnotated;

  /// No description provided for @ropTagSign.
  ///
  /// In en, this message translates to:
  /// **'Sign tag'**
  String get ropTagSign;

  /// No description provided for @ropTagSigningKey.
  ///
  /// In en, this message translates to:
  /// **'Signing key'**
  String get ropTagSigningKey;

  /// No description provided for @ropTagDefaultKey.
  ///
  /// In en, this message translates to:
  /// **'Default key'**
  String get ropTagDefaultKey;

  /// No description provided for @ropPushTitle.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get ropPushTitle;

  /// No description provided for @ropPushRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get ropPushRemote;

  /// No description provided for @ropPushTags.
  ///
  /// In en, this message translates to:
  /// **'Also push all tags'**
  String get ropPushTags;

  /// No description provided for @ropPushNotes.
  ///
  /// In en, this message translates to:
  /// **'Also push notes'**
  String get ropPushNotes;

  /// No description provided for @ropPushForce.
  ///
  /// In en, this message translates to:
  /// **'Force (with lease)'**
  String get ropPushForce;

  /// No description provided for @ropPushNoRemotes.
  ///
  /// In en, this message translates to:
  /// **'This repository has no remotes. Add one before pushing.'**
  String get ropPushNoRemotes;

  /// No description provided for @ropStashChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Stash changes'**
  String get ropStashChangesTitle;

  /// No description provided for @ropBranchName.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get ropBranchName;

  /// No description provided for @ropStartFrom.
  ///
  /// In en, this message translates to:
  /// **'Start from'**
  String get ropStartFrom;

  /// No description provided for @ropCheckoutAfterCreating.
  ///
  /// In en, this message translates to:
  /// **'Check out after creating'**
  String get ropCheckoutAfterCreating;

  /// No description provided for @ropNoOtherBranches.
  ///
  /// In en, this message translates to:
  /// **'No other branches to merge.'**
  String get ropNoOtherBranches;

  /// No description provided for @ropBranchToMerge.
  ///
  /// In en, this message translates to:
  /// **'Branch to merge'**
  String get ropBranchToMerge;

  /// No description provided for @ropMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get ropMerge;

  /// No description provided for @ropSquash.
  ///
  /// In en, this message translates to:
  /// **'Squash (stage, do not commit)'**
  String get ropSquash;

  /// No description provided for @ropNoCommit.
  ///
  /// In en, this message translates to:
  /// **'Stage the merge, do not commit'**
  String get ropNoCommit;

  /// No description provided for @ropFavorLabel.
  ///
  /// In en, this message translates to:
  /// **'If both sides changed the same lines'**
  String get ropFavorLabel;

  /// No description provided for @ropFavorAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get ropFavorAsk;

  /// No description provided for @ropFavorOurs.
  ///
  /// In en, this message translates to:
  /// **'Ours'**
  String get ropFavorOurs;

  /// No description provided for @ropFavorTheirs.
  ///
  /// In en, this message translates to:
  /// **'Theirs'**
  String get ropFavorTheirs;

  /// No description provided for @ropMessageOptional.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get ropMessageOptional;

  /// No description provided for @ropOnlyStaged.
  ///
  /// In en, this message translates to:
  /// **'Only staged changes'**
  String get ropOnlyStaged;

  /// No description provided for @ropStash.
  ///
  /// In en, this message translates to:
  /// **'Stash'**
  String get ropStash;

  /// No description provided for @ropMainlineRevertTitle.
  ///
  /// In en, this message translates to:
  /// **'Revert merge {sha}'**
  String ropMainlineRevertTitle(String sha);

  /// No description provided for @ropMainlineCherryPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick merge {sha}'**
  String ropMainlineCherryPickTitle(String sha);

  /// No description provided for @ropMainlineRevertBody.
  ///
  /// In en, this message translates to:
  /// **'A merge joined two lines of history, so git needs to know which one to keep. The changes that came in from the other parent are undone.'**
  String get ropMainlineRevertBody;

  /// No description provided for @ropMainlineCherryPickBody.
  ///
  /// In en, this message translates to:
  /// **'A merge has no single set of changes to replay, so git needs a parent to compare it against. The changes that came in from the other parent are applied.'**
  String get ropMainlineCherryPickBody;

  /// No description provided for @ropMainlineParent.
  ///
  /// In en, this message translates to:
  /// **'Parent {n}'**
  String ropMainlineParent(int n);

  /// No description provided for @ropMainlineParentFirst.
  ///
  /// In en, this message translates to:
  /// **'the branch merged into'**
  String get ropMainlineParentFirst;

  /// No description provided for @ropMainlineParentOther.
  ///
  /// In en, this message translates to:
  /// **'the merged branch'**
  String get ropMainlineParentOther;

  /// No description provided for @shellPrevOpUnfinished.
  ///
  /// In en, this message translates to:
  /// **'A previous operation may not have finished'**
  String get shellPrevOpUnfinished;

  /// No description provided for @wtpChanges.
  ///
  /// In en, this message translates to:
  /// **'CHANGES'**
  String get wtpChanges;

  /// No description provided for @wtpDiscardAll.
  ///
  /// In en, this message translates to:
  /// **'Discard all changes'**
  String get wtpDiscardAll;

  /// Re-reads the repository: status, history and branches.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get repoRefresh;

  /// No description provided for @repoRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh (⌘R)'**
  String get repoRefreshTooltip;

  /// No description provided for @wtpUnstaged.
  ///
  /// In en, this message translates to:
  /// **'UNSTAGED'**
  String get wtpUnstaged;

  /// No description provided for @wtpStageAll.
  ///
  /// In en, this message translates to:
  /// **'Stage all'**
  String get wtpStageAll;

  /// No description provided for @wtpStaged.
  ///
  /// In en, this message translates to:
  /// **'STAGED'**
  String get wtpStaged;

  /// No description provided for @wtpUnstageAll.
  ///
  /// In en, this message translates to:
  /// **'Unstage all'**
  String get wtpUnstageAll;

  /// No description provided for @wtpAbortTitle.
  ///
  /// In en, this message translates to:
  /// **'Abort {name}?'**
  String wtpAbortTitle(String name);

  /// No description provided for @wtpAbortBody.
  ///
  /// In en, this message translates to:
  /// **'The staged resolution is discarded and the repository goes back to where the {name} started.'**
  String wtpAbortBody(String name);

  /// No description provided for @wtpAbort.
  ///
  /// In en, this message translates to:
  /// **'Abort'**
  String get wtpAbort;

  /// No description provided for @wtpOpPausedBody.
  ///
  /// In en, this message translates to:
  /// **'A {name} is paused. Review the staged files, then continue it.'**
  String wtpOpPausedBody(String name);

  /// No description provided for @wtpMergeOpenBody.
  ///
  /// In en, this message translates to:
  /// **'A merge is open. Review the staged files, then commit it.'**
  String get wtpMergeOpenBody;

  /// No description provided for @wtpBreakPausedBody.
  ///
  /// In en, this message translates to:
  /// **'The rebase is paused at a break. Look around, commit or amend if you like, then continue it.'**
  String get wtpBreakPausedBody;

  /// No description provided for @wtpRewordRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'The rebase is paused: the new message for a commit was rejected, usually by a commit hook. Amend the message yourself, or continue to keep the old one.'**
  String get wtpRewordRejectedBody;

  /// No description provided for @wtpSplitPausedBody.
  ///
  /// In en, this message translates to:
  /// **'The rebase is paused on a commit to edit. When splitting it, its changes are back in the working tree, unstaged: stage and commit them in as many parts as you like, then continue.'**
  String get wtpSplitPausedBody;

  /// No description provided for @wtpExecFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The exec step `{command}` failed. Fix the problem and commit the fix, then continue — the command is not run again.'**
  String wtpExecFailedBody(String command);

  /// No description provided for @wtpShowOutput.
  ///
  /// In en, this message translates to:
  /// **'Show output'**
  String get wtpShowOutput;

  /// No description provided for @wtpHideOutput.
  ///
  /// In en, this message translates to:
  /// **'Hide output'**
  String get wtpHideOutput;

  /// No description provided for @wtpContinueOp.
  ///
  /// In en, this message translates to:
  /// **'Continue {name}'**
  String wtpContinueOp(String name);

  /// No description provided for @wtpTreeClean.
  ///
  /// In en, this message translates to:
  /// **'Working tree clean'**
  String get wtpTreeClean;

  /// No description provided for @wtpNothingToCommit.
  ///
  /// In en, this message translates to:
  /// **'Nothing to commit'**
  String get wtpNothingToCommit;

  /// No description provided for @wtpSectionCount.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String wtpSectionCount(String label, int count);

  /// No description provided for @wtpFileHistory.
  ///
  /// In en, this message translates to:
  /// **'File history'**
  String get wtpFileHistory;

  /// No description provided for @wtpBlame.
  ///
  /// In en, this message translates to:
  /// **'Blame'**
  String get wtpBlame;

  /// No description provided for @rfvRestoreThisVersion.
  ///
  /// In en, this message translates to:
  /// **'Restore this version'**
  String get rfvRestoreThisVersion;

  /// No description provided for @rfvRestoreParentVersion.
  ///
  /// In en, this message translates to:
  /// **'Restore version before this commit'**
  String get rfvRestoreParentVersion;

  /// No description provided for @wtpDiscardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get wtpDiscardChanges;

  /// No description provided for @wtpFinishOpFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish the operation first'**
  String get wtpFinishOpFirst;

  /// No description provided for @wtpFinishOpBody.
  ///
  /// In en, this message translates to:
  /// **'Continue or abort it above; committing here would strand the rest of the sequence.'**
  String get wtpFinishOpBody;

  /// No description provided for @wtpMessageEmpty.
  ///
  /// In en, this message translates to:
  /// **'Commit message is empty'**
  String get wtpMessageEmpty;

  /// No description provided for @wtpNothingStaged.
  ///
  /// In en, this message translates to:
  /// **'Nothing staged to commit'**
  String get wtpNothingStaged;

  /// No description provided for @wtpCommitted.
  ///
  /// In en, this message translates to:
  /// **'Committed'**
  String get wtpCommitted;

  /// No description provided for @wtpCommitFailed.
  ///
  /// In en, this message translates to:
  /// **'Commit failed'**
  String get wtpCommitFailed;

  /// No description provided for @wtpSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get wtpSummary;

  /// No description provided for @wtpDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get wtpDescription;

  /// No description provided for @wtpCoauthorsHint.
  ///
  /// In en, this message translates to:
  /// **'Co-authors: Name <email>, Name2 <email2>'**
  String get wtpCoauthorsHint;

  /// No description provided for @wtpAmend.
  ///
  /// In en, this message translates to:
  /// **'Amend'**
  String get wtpAmend;

  /// No description provided for @wtpSign.
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get wtpSign;

  /// No description provided for @wtpTrailers.
  ///
  /// In en, this message translates to:
  /// **'Trailers'**
  String get wtpTrailers;

  /// No description provided for @wtpSignoff.
  ///
  /// In en, this message translates to:
  /// **'Sign off'**
  String get wtpSignoff;

  /// No description provided for @wtpSignoffTip.
  ///
  /// In en, this message translates to:
  /// **'Add a Signed-off-by trailer for the committing identity'**
  String get wtpSignoffTip;

  /// No description provided for @wtpRefsHint.
  ///
  /// In en, this message translates to:
  /// **'Refs: #12, #34'**
  String get wtpRefsHint;

  /// No description provided for @wtpFixesHint.
  ///
  /// In en, this message translates to:
  /// **'Fixes: #12'**
  String get wtpFixesHint;

  /// No description provided for @wtpComposerMenu.
  ///
  /// In en, this message translates to:
  /// **'Composer options'**
  String get wtpComposerMenu;

  /// No description provided for @wtpConventional.
  ///
  /// In en, this message translates to:
  /// **'Conventional Commits'**
  String get wtpConventional;

  /// No description provided for @wtpSubjectLimit.
  ///
  /// In en, this message translates to:
  /// **'Subject limit: {limit}'**
  String wtpSubjectLimit(int limit);

  /// No description provided for @wtpEditTemplate.
  ///
  /// In en, this message translates to:
  /// **'Message template…'**
  String get wtpEditTemplate;

  /// No description provided for @wtpWrapDescription.
  ///
  /// In en, this message translates to:
  /// **'Wrap description to {width} columns'**
  String wtpWrapDescription(int width);

  /// No description provided for @wtpRecentMessages.
  ///
  /// In en, this message translates to:
  /// **'Recent messages'**
  String get wtpRecentMessages;

  /// No description provided for @wtpNoRecent.
  ///
  /// In en, this message translates to:
  /// **'No recent messages'**
  String get wtpNoRecent;

  /// No description provided for @wtpScopeHint.
  ///
  /// In en, this message translates to:
  /// **'scope'**
  String get wtpScopeHint;

  /// No description provided for @wtpTypeNone.
  ///
  /// In en, this message translates to:
  /// **'no type'**
  String get wtpTypeNone;

  /// No description provided for @wtpBreaking.
  ///
  /// In en, this message translates to:
  /// **'Breaking'**
  String get wtpBreaking;

  /// No description provided for @wtpBreakingTip.
  ///
  /// In en, this message translates to:
  /// **'Marks the subject with ! as a breaking change'**
  String get wtpBreakingTip;

  /// No description provided for @wtpTemplateUntouched.
  ///
  /// In en, this message translates to:
  /// **'Edit the template first'**
  String get wtpTemplateUntouched;

  /// No description provided for @wtpTemplateUntouchedBody.
  ///
  /// In en, this message translates to:
  /// **'The message is still exactly the template.'**
  String get wtpTemplateUntouchedBody;

  /// No description provided for @wtpTemplateTitle.
  ///
  /// In en, this message translates to:
  /// **'Message template'**
  String get wtpTemplateTitle;

  /// No description provided for @wtpTemplateBody.
  ///
  /// In en, this message translates to:
  /// **'Starts every new commit message in this repository. Lines beginning with {char} are guidance and are left out of the commit. Leave it empty to use git\'s commit.template, or a .gitmessage at the repository root.'**
  String wtpTemplateBody(String char);

  /// No description provided for @wtpTemplateClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get wtpTemplateClear;

  /// No description provided for @wtpCommit.
  ///
  /// In en, this message translates to:
  /// **'Commit'**
  String get wtpCommit;

  /// No description provided for @wtpDiscardAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard all changes?'**
  String get wtpDiscardAllTitle;

  /// No description provided for @wtpDiscardAllBody.
  ///
  /// In en, this message translates to:
  /// **'This reverts every tracked file to its committed state, dropping staged and unstaged changes. You can undo it.'**
  String get wtpDiscardAllBody;

  /// No description provided for @wtpDiscardFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes to {path}?'**
  String wtpDiscardFileTitle(String path);

  /// No description provided for @wtpDiscardFileBody.
  ///
  /// In en, this message translates to:
  /// **'This reverts the file to its committed state, dropping staged and unstaged changes. You can undo it.'**
  String get wtpDiscardFileBody;

  /// No description provided for @wtsWorktrees.
  ///
  /// In en, this message translates to:
  /// **'Worktrees'**
  String get wtsWorktrees;

  /// No description provided for @wtsNoWorktrees.
  ///
  /// In en, this message translates to:
  /// **'No worktrees'**
  String get wtsNoWorktrees;

  /// No description provided for @wtsPruneMenu.
  ///
  /// In en, this message translates to:
  /// **'Prune stale worktrees…'**
  String get wtsPruneMenu;

  /// No description provided for @wtsLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock {name}'**
  String wtsLockTitle(String name);

  /// No description provided for @wtsReasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get wtsReasonOptional;

  /// No description provided for @wtsLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get wtsLock;

  /// No description provided for @wtsLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get wtsLocked;

  /// No description provided for @wtsPrunable.
  ///
  /// In en, this message translates to:
  /// **'Prunable'**
  String get wtsPrunable;

  /// No description provided for @wtsOpenInTab.
  ///
  /// In en, this message translates to:
  /// **'Open in tab'**
  String get wtsOpenInTab;

  /// No description provided for @wtsRevealInFinder.
  ///
  /// In en, this message translates to:
  /// **'Reveal in Finder'**
  String get wtsRevealInFinder;

  /// No description provided for @wtsMoveMenu.
  ///
  /// In en, this message translates to:
  /// **'Move…'**
  String get wtsMoveMenu;

  /// No description provided for @wtsUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get wtsUnlock;

  /// No description provided for @wtsLockMenu.
  ///
  /// In en, this message translates to:
  /// **'Lock…'**
  String get wtsLockMenu;

  /// No description provided for @wtsRemoveMenu.
  ///
  /// In en, this message translates to:
  /// **'Remove…'**
  String get wtsRemoveMenu;

  /// No description provided for @cdCommit.
  ///
  /// In en, this message translates to:
  /// **'COMMIT'**
  String get cdCommit;

  /// No description provided for @cdWip.
  ///
  /// In en, this message translates to:
  /// **'‹ WIP'**
  String get cdWip;

  /// No description provided for @cdAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get cdAuthor;

  /// No description provided for @cdDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get cdDate;

  /// No description provided for @cdTagger.
  ///
  /// In en, this message translates to:
  /// **'Tagger'**
  String get cdTagger;

  /// No description provided for @cdTagUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read this tag'**
  String get cdTagUnreadable;

  /// No description provided for @cdParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get cdParent;

  /// No description provided for @cdCoauthored.
  ///
  /// In en, this message translates to:
  /// **'Co-authored'**
  String get cdCoauthored;

  /// No description provided for @cdChangedFiles.
  ///
  /// In en, this message translates to:
  /// **'CHANGED FILES'**
  String get cdChangedFiles;

  /// No description provided for @cdCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not read changes'**
  String get cdCouldNotRead;

  /// No description provided for @cdNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No changes'**
  String get cdNoChanges;

  /// No description provided for @cdSha.
  ///
  /// In en, this message translates to:
  /// **'SHA'**
  String get cdSha;

  /// No description provided for @cmpTitle.
  ///
  /// In en, this message translates to:
  /// **'COMPARE'**
  String get cmpTitle;

  /// No description provided for @cmpSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap sides'**
  String get cmpSwap;

  /// No description provided for @cmpNoDifferences.
  ///
  /// In en, this message translates to:
  /// **'No differences'**
  String get cmpNoDifferences;

  /// No description provided for @cmpCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not read the comparison'**
  String get cmpCouldNotRead;

  /// No description provided for @asdTitle.
  ///
  /// In en, this message translates to:
  /// **'Add submodule'**
  String get asdTitle;

  /// No description provided for @asdRepoUrl.
  ///
  /// In en, this message translates to:
  /// **'Repository URL'**
  String get asdRepoUrl;

  /// No description provided for @asdPath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get asdPath;

  /// No description provided for @asdPathHint.
  ///
  /// In en, this message translates to:
  /// **'folder in this repo'**
  String get asdPathHint;

  /// No description provided for @asdBranchOptional.
  ///
  /// In en, this message translates to:
  /// **'Branch (optional)'**
  String get asdBranchOptional;

  /// No description provided for @asdBranchHint.
  ///
  /// In en, this message translates to:
  /// **'track a branch'**
  String get asdBranchHint;

  /// No description provided for @rdName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get rdName;

  /// No description provided for @rdUrl.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get rdUrl;

  /// No description provided for @bsResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset {branch} to {target}?'**
  String bsResetTitle(String branch, String target);

  /// No description provided for @bsResetBody.
  ///
  /// In en, this message translates to:
  /// **'This moves local {branch} to {target}, discarding any commits not on the remote. Uncommitted changes are stashed (undoable).'**
  String bsResetBody(String branch, String target);

  /// No description provided for @bsResetAndSwitch.
  ///
  /// In en, this message translates to:
  /// **'Reset & switch'**
  String get bsResetAndSwitch;

  /// No description provided for @wvChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get wvChanges;

  /// No description provided for @wvChangesSub.
  ///
  /// In en, this message translates to:
  /// **'Working tree · staging · commit'**
  String get wvChangesSub;

  /// No description provided for @rdlgCloneTitle.
  ///
  /// In en, this message translates to:
  /// **'Clone repository'**
  String get rdlgCloneTitle;

  /// No description provided for @rdlgCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create repository'**
  String get rdlgCreateTitle;

  /// No description provided for @rdlgFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get rdlgFolderName;

  /// No description provided for @rdlgFolderHint.
  ///
  /// In en, this message translates to:
  /// **'derived from the URL'**
  String get rdlgFolderHint;

  /// No description provided for @rdlgDestFolder.
  ///
  /// In en, this message translates to:
  /// **'Destination folder'**
  String get rdlgDestFolder;

  /// No description provided for @rdlgCloning.
  ///
  /// In en, this message translates to:
  /// **'Cloning…'**
  String get rdlgCloning;

  /// No description provided for @rdlgClone.
  ///
  /// In en, this message translates to:
  /// **'Clone'**
  String get rdlgClone;

  /// No description provided for @rdlgRepoName.
  ///
  /// In en, this message translates to:
  /// **'Repository name'**
  String get rdlgRepoName;

  /// No description provided for @rdlgParentFolder.
  ///
  /// In en, this message translates to:
  /// **'Parent folder'**
  String get rdlgParentFolder;

  /// No description provided for @rdlgDefaultBranch.
  ///
  /// In en, this message translates to:
  /// **'Default branch'**
  String get rdlgDefaultBranch;

  /// No description provided for @rdlgInitReadme.
  ///
  /// In en, this message translates to:
  /// **'Initialise with README.md'**
  String get rdlgInitReadme;

  /// No description provided for @rdlgAddGitignore.
  ///
  /// In en, this message translates to:
  /// **'Add an empty .gitignore'**
  String get rdlgAddGitignore;

  /// No description provided for @rdlgCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get rdlgCreating;

  /// No description provided for @rdlgChooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder…'**
  String get rdlgChooseFolder;

  /// No description provided for @rdlgBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get rdlgBrowse;

  /// No description provided for @welTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Mergelio'**
  String get welTitle;

  /// No description provided for @welSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Free visual Git client. Get started:'**
  String get welSubtitle;

  /// No description provided for @welCloneSub.
  ///
  /// In en, this message translates to:
  /// **'From a URL (HTTPS/SSH) into a folder'**
  String get welCloneSub;

  /// No description provided for @welCreateSub.
  ///
  /// In en, this message translates to:
  /// **'New local repository with README/.gitignore'**
  String get welCreateSub;

  /// No description provided for @welOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open repository'**
  String get welOpenTitle;

  /// No description provided for @welOpenSub.
  ///
  /// In en, this message translates to:
  /// **'Choose an existing folder with .git'**
  String get welOpenSub;

  /// No description provided for @welUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get welUnpin;

  /// No description provided for @welPin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get welPin;

  /// No description provided for @welRemoveRecent.
  ///
  /// In en, this message translates to:
  /// **'Remove from recents'**
  String get welRemoveRecent;

  /// No description provided for @welNotARepo.
  ///
  /// In en, this message translates to:
  /// **'Not a git repository'**
  String get welNotARepo;

  /// No description provided for @welGitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Git cannot run'**
  String get welGitUnavailable;

  /// No description provided for @gvSearchCommits.
  ///
  /// In en, this message translates to:
  /// **'Search commits…'**
  String get gvSearchCommits;

  /// No description provided for @gvAuthorFilter.
  ///
  /// In en, this message translates to:
  /// **'Author…'**
  String get gvAuthorFilter;

  /// No description provided for @gvPrevMatch.
  ///
  /// In en, this message translates to:
  /// **'Previous (⇧N)'**
  String get gvPrevMatch;

  /// No description provided for @gvNextMatch.
  ///
  /// In en, this message translates to:
  /// **'Next (N)'**
  String get gvNextMatch;

  /// No description provided for @gvCloseSearch.
  ///
  /// In en, this message translates to:
  /// **'Close (Esc)'**
  String get gvCloseSearch;

  /// No description provided for @gvColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get gvColumns;

  /// No description provided for @gvUncommittedFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Uncommitted changes · {count} file} other{Uncommitted changes · {count} files}}'**
  String gvUncommittedFiles(int count);

  /// No description provided for @gvCannotRebaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Cannot rebase onto this commit'**
  String get gvCannotRebaseTitle;

  /// No description provided for @gvCannotRebaseBody.
  ///
  /// In en, this message translates to:
  /// **'The commits above {sha} include a merge, which a rebase would flatten.'**
  String gvCannotRebaseBody(String sha);

  /// No description provided for @gvNothingToRebaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to rebase'**
  String get gvNothingToRebaseTitle;

  /// No description provided for @gvNothingToRebaseBody.
  ///
  /// In en, this message translates to:
  /// **'{sha} is already part of this branch and the plan changes nothing.'**
  String gvNothingToRebaseBody(String sha);

  /// No description provided for @gvResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset to {sha}?'**
  String gvResetTitle(String sha);

  /// No description provided for @gvResetBody.
  ///
  /// In en, this message translates to:
  /// **'Moves the current branch to this commit and discards all uncommitted changes. This cannot be undone from disk.'**
  String get gvResetBody;

  /// No description provided for @gvResetHard.
  ///
  /// In en, this message translates to:
  /// **'Reset --hard'**
  String get gvResetHard;

  /// No description provided for @gvResetMixedTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset to {sha}?'**
  String gvResetMixedTitle(String sha);

  /// No description provided for @gvResetMixedBody.
  ///
  /// In en, this message translates to:
  /// **'Moves the current branch to this commit and keeps the changes as unstaged edits in the working tree. This can be undone.'**
  String get gvResetMixedBody;

  /// No description provided for @gvResetMixed.
  ///
  /// In en, this message translates to:
  /// **'Reset --mixed'**
  String get gvResetMixed;

  /// No description provided for @ccBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get ccBranch;

  /// No description provided for @cpTypeCommand.
  ///
  /// In en, this message translates to:
  /// **'Type a command…'**
  String get cpTypeCommand;

  /// No description provided for @termClose.
  ///
  /// In en, this message translates to:
  /// **'Close terminal (⌘`)'**
  String get termClose;

  /// No description provided for @fiHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get fiHistory;

  /// No description provided for @fiCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load history'**
  String get fiCouldNotLoad;

  /// No description provided for @fiCouldNotBlame.
  ///
  /// In en, this message translates to:
  /// **'Could not blame this file'**
  String get fiCouldNotBlame;

  /// No description provided for @forgePullRequests.
  ///
  /// In en, this message translates to:
  /// **'Pull requests'**
  String get forgePullRequests;

  /// No description provided for @forgeNoPullRequests.
  ///
  /// In en, this message translates to:
  /// **'No open pull requests'**
  String get forgeNoPullRequests;

  /// No description provided for @forgeMergeRequests.
  ///
  /// In en, this message translates to:
  /// **'Merge requests'**
  String get forgeMergeRequests;

  /// No description provided for @forgeNoMergeRequests.
  ///
  /// In en, this message translates to:
  /// **'No open merge requests'**
  String get forgeNoMergeRequests;

  /// No description provided for @forgeIssues.
  ///
  /// In en, this message translates to:
  /// **'Issues'**
  String get forgeIssues;

  /// No description provided for @forgeNoIssues.
  ///
  /// In en, this message translates to:
  /// **'No open issues'**
  String get forgeNoIssues;

  /// No description provided for @forgeRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get forgeRefresh;

  /// No description provided for @forgeCouldNotOpenPr.
  ///
  /// In en, this message translates to:
  /// **'Could not open the pull request in your browser'**
  String get forgeCouldNotOpenPr;

  /// No description provided for @forgeCouldNotOpenMr.
  ///
  /// In en, this message translates to:
  /// **'Could not open the merge request in your browser'**
  String get forgeCouldNotOpenMr;

  /// No description provided for @forgeCouldNotOpenIssue.
  ///
  /// In en, this message translates to:
  /// **'Could not open issue in browser'**
  String get forgeCouldNotOpenIssue;

  /// No description provided for @forgeOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get forgeOpenInBrowser;

  /// No description provided for @forgeCheckoutLocally.
  ///
  /// In en, this message translates to:
  /// **'Check out locally as {branch}'**
  String forgeCheckoutLocally(String branch);

  /// No description provided for @forgeUpdateLocal.
  ///
  /// In en, this message translates to:
  /// **'Update {branch}'**
  String forgeUpdateLocal(String branch);

  /// No description provided for @forgeReplaceLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace {branch}?'**
  String forgeReplaceLocalTitle(String branch);

  /// No description provided for @forgeReplaceLocalBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{branch} has 1 commit the request no longer has — it was force-pushed or rebased, or the commit was made here. Replacing moves {branch} to the request\'s head. Undo puts it back.} other{{branch} has {count} commits the request no longer has — it was force-pushed or rebased, or the commits were made here. Replacing moves {branch} to the request\'s head. Undo puts it back.}}'**
  String forgeReplaceLocalBody(String branch, int count);

  /// No description provided for @forgeReplaceLocal.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get forgeReplaceLocal;

  /// No description provided for @forgeCreatePr.
  ///
  /// In en, this message translates to:
  /// **'Create pull request…'**
  String get forgeCreatePr;

  /// No description provided for @forgeCreateMr.
  ///
  /// In en, this message translates to:
  /// **'Create merge request…'**
  String get forgeCreateMr;

  /// No description provided for @forgeCouldNotOpenNewPr.
  ///
  /// In en, this message translates to:
  /// **'Could not open the new pull request page in your browser'**
  String get forgeCouldNotOpenNewPr;

  /// No description provided for @forgeCouldNotOpenNewMr.
  ///
  /// In en, this message translates to:
  /// **'Could not open the new merge request page in your browser'**
  String get forgeCouldNotOpenNewMr;

  /// No description provided for @forgePushBeforePr.
  ///
  /// In en, this message translates to:
  /// **'Push {branch} to origin first, then create the pull request.'**
  String forgePushBeforePr(String branch);

  /// No description provided for @forgePushBeforeMr.
  ///
  /// In en, this message translates to:
  /// **'Push {branch} to origin first, then create the merge request.'**
  String forgePushBeforeMr(String branch);

  /// No description provided for @forgeConnectHint.
  ///
  /// In en, this message translates to:
  /// **'Without a token: no auto-refresh, 60 requests an hour. Connect in Preferences → Credentials.'**
  String get forgeConnectHint;

  /// No description provided for @forgeConnectHintGitlab.
  ///
  /// In en, this message translates to:
  /// **'Without a token: no auto-refresh, and a lower shared rate limit. Connect in Preferences → Credentials.'**
  String get forgeConnectHintGitlab;

  /// No description provided for @forgeConnectHintSelfHosted.
  ///
  /// In en, this message translates to:
  /// **'Without a token: no auto-refresh, and only what this server allows anonymous callers. Connect in Preferences → Credentials.'**
  String get forgeConnectHintSelfHosted;

  /// No description provided for @forgeErrUnauthenticated.
  ///
  /// In en, this message translates to:
  /// **'{forge} rejected the saved token. Reconnect in Preferences.'**
  String forgeErrUnauthenticated(String forge);

  /// No description provided for @forgeErrRateLimited.
  ///
  /// In en, this message translates to:
  /// **'{forge} request limit reached. It resets at {time}.'**
  String forgeErrRateLimited(String forge, String time);

  /// No description provided for @forgeErrRateLimitedSoon.
  ///
  /// In en, this message translates to:
  /// **'{forge} request limit reached. Try again shortly.'**
  String forgeErrRateLimitedSoon(String forge);

  /// No description provided for @forgeErrNotVisible.
  ///
  /// In en, this message translates to:
  /// **'This repository is not visible to the current {forge} token.'**
  String forgeErrNotVisible(String forge);

  /// No description provided for @forgeErrOffline.
  ///
  /// In en, this message translates to:
  /// **'Could not reach {forge}.'**
  String forgeErrOffline(String forge);

  /// No description provided for @forgeErrServer.
  ///
  /// In en, this message translates to:
  /// **'{forge} answered with an error ({status}).'**
  String forgeErrServer(String forge, int status);

  /// No description provided for @forgeErrMalformed.
  ///
  /// In en, this message translates to:
  /// **'{forge} sent a response this version could not read.'**
  String forgeErrMalformed(String forge);

  /// No description provided for @forgeAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'{forge} account'**
  String forgeAccountTitle(String forge);

  /// No description provided for @forgeAccountConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get forgeAccountConnected;

  /// No description provided for @forgeAccountNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get forgeAccountNotConnected;

  /// No description provided for @forgeTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Personal access token'**
  String get forgeTokenLabel;

  /// No description provided for @forgeConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get forgeConnect;

  /// No description provided for @forgeDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get forgeDisconnect;

  /// No description provided for @forgeTokenRejected.
  ///
  /// In en, this message translates to:
  /// **'{forge} rejected that token.'**
  String forgeTokenRejected(String forge);

  /// No description provided for @forgeTokenSaved.
  ///
  /// In en, this message translates to:
  /// **'Connected to {forge}.'**
  String forgeTokenSaved(String forge);

  /// No description provided for @forgeTokenNotKept.
  ///
  /// In en, this message translates to:
  /// **'{forge} accepted the token, but nothing on this system kept it. Set up a git credential helper and try again.'**
  String forgeTokenNotKept(String forge);

  /// No description provided for @forgeTokenForgotten.
  ///
  /// In en, this message translates to:
  /// **'{forge} token removed.'**
  String forgeTokenForgotten(String forge);

  /// No description provided for @forgeTokenNotForgotten.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the {forge} token. It may still be stored by git\'s credential helper.'**
  String forgeTokenNotForgotten(String forge);

  /// No description provided for @forgeRateBenefit.
  ///
  /// In en, this message translates to:
  /// **'Without a token GitHub allows 60 requests an hour; with one, 5,000. Opening a repository costs about 23: one request for each list, two for every pull request\'s checks, and one for the repository itself.'**
  String get forgeRateBenefit;

  /// No description provided for @forgeRateBenefitGitlab.
  ///
  /// In en, this message translates to:
  /// **'Without a token, requests to GitLab share a low rate limit with every other anonymous caller. Connecting raises the limit to your own account\'s.'**
  String get forgeRateBenefitGitlab;

  /// No description provided for @forgeRateRemaining.
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {limit} requests left this hour.'**
  String forgeRateRemaining(int remaining, int limit);

  /// No description provided for @forgeRefreshInterval.
  ///
  /// In en, this message translates to:
  /// **'Pull and merge request refresh interval'**
  String get forgeRefreshInterval;

  /// No description provided for @forgeAccountsHeading.
  ///
  /// In en, this message translates to:
  /// **'Forge accounts'**
  String get forgeAccountsHeading;

  /// No description provided for @forgeAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account…'**
  String get forgeAddAccount;

  /// No description provided for @forgeNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet. A token raises the forge\'s request limit and turns on auto-refresh. A self-hosted GitHub Enterprise or GitLab server must be added here before its repositories are recognised.'**
  String get forgeNoAccounts;

  /// No description provided for @forgeAddAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Add forge account'**
  String get forgeAddAccountTitle;

  /// No description provided for @forgeTokenForTitle.
  ///
  /// In en, this message translates to:
  /// **'Token for {server}'**
  String forgeTokenForTitle(String server);

  /// No description provided for @forgeWhereCloudGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub.com'**
  String get forgeWhereCloudGithub;

  /// No description provided for @forgeWhereSelfGithub.
  ///
  /// In en, this message translates to:
  /// **'GitHub Enterprise Server'**
  String get forgeWhereSelfGithub;

  /// No description provided for @forgeWhereCloudGitlab.
  ///
  /// In en, this message translates to:
  /// **'GitLab.com'**
  String get forgeWhereCloudGitlab;

  /// No description provided for @forgeWhereSelfGitlab.
  ///
  /// In en, this message translates to:
  /// **'Self-managed GitLab'**
  String get forgeWhereSelfGitlab;

  /// No description provided for @forgeServerUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get forgeServerUrlLabel;

  /// No description provided for @forgeUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the server\'s address, like https://git.example.com.'**
  String get forgeUrlInvalid;

  /// No description provided for @forgeUrlNotHttps.
  ///
  /// In en, this message translates to:
  /// **'Only https is supported: over http the token would travel unencrypted.'**
  String get forgeUrlNotHttps;

  /// No description provided for @forgeUrlHasPath.
  ///
  /// In en, this message translates to:
  /// **'A server under a sub-path is not supported yet. Enter only the host, and the port if it has one.'**
  String get forgeUrlHasPath;

  /// No description provided for @forgeUrlIsCloud.
  ///
  /// In en, this message translates to:
  /// **'That is the public service. Choose it above instead.'**
  String get forgeUrlIsCloud;

  /// No description provided for @forgeConnectAccount.
  ///
  /// In en, this message translates to:
  /// **'Connect…'**
  String get forgeConnectAccount;

  /// No description provided for @forgeReplaceToken.
  ///
  /// In en, this message translates to:
  /// **'Replace token…'**
  String get forgeReplaceToken;

  /// No description provided for @forgeRemoveServer.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get forgeRemoveServer;

  /// No description provided for @forgeOldTokenNotForgotten.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the token stored for {server}, so nothing was changed. Try again, or remove {server} first.'**
  String forgeOldTokenNotForgotten(String server);

  /// No description provided for @forgeRemoveAnywayTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {server} anyway?'**
  String forgeRemoveAnywayTitle(String server);

  /// No description provided for @forgeRemoveAnywayBody.
  ///
  /// In en, this message translates to:
  /// **'Mergelio could not remove its token for {server} from your git credential helper. If you remove the server now, the token may stay there, and you would have to delete it with the helper\'s own tool.'**
  String forgeRemoveAnywayBody(String server);

  /// No description provided for @forgeRemoveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Remove anyway'**
  String get forgeRemoveAnyway;

  /// No description provided for @forgeServerRemovedTokenKept.
  ///
  /// In en, this message translates to:
  /// **'Removed {server}. Its token may still be in your credential helper.'**
  String forgeServerRemovedTokenKept(String server);

  /// No description provided for @forgeServerRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed {server}.'**
  String forgeServerRemoved(String server);

  /// No description provided for @lhTitleLine.
  ///
  /// In en, this message translates to:
  /// **'{path} · line {line}'**
  String lhTitleLine(String path, String line);

  /// No description provided for @lhTitleRange.
  ///
  /// In en, this message translates to:
  /// **'{path} · lines {range}'**
  String lhTitleRange(String path, String range);

  /// No description provided for @lhLineHistory.
  ///
  /// In en, this message translates to:
  /// **'Line history'**
  String get lhLineHistory;

  /// No description provided for @lhCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load line history'**
  String get lhCouldNotLoad;

  /// No description provided for @lhNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No commit changed these lines'**
  String get lhNoChanges;

  /// No description provided for @ftvFlatList.
  ///
  /// In en, this message translates to:
  /// **'Show as flat list'**
  String get ftvFlatList;

  /// No description provided for @ftvGroupByFolder.
  ///
  /// In en, this message translates to:
  /// **'Group by folder'**
  String get ftvGroupByFolder;

  /// No description provided for @confirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmAction;

  /// No description provided for @pfScCommandPalette.
  ///
  /// In en, this message translates to:
  /// **'Command palette'**
  String get pfScCommandPalette;

  /// No description provided for @pfScSearchCommits.
  ///
  /// In en, this message translates to:
  /// **'Search commits'**
  String get pfScSearchCommits;

  /// No description provided for @pfScNextPrevMatch.
  ///
  /// In en, this message translates to:
  /// **'Next / previous search match'**
  String get pfScNextPrevMatch;

  /// No description provided for @pfScPrevNextConflict.
  ///
  /// In en, this message translates to:
  /// **'Previous / next conflict (merge tool)'**
  String get pfScPrevNextConflict;

  /// No description provided for @pfScCommit.
  ///
  /// In en, this message translates to:
  /// **'Commit (in composer)'**
  String get pfScCommit;

  /// No description provided for @pfScCreateBranch.
  ///
  /// In en, this message translates to:
  /// **'Create branch'**
  String get pfScCreateBranch;

  /// No description provided for @pfScRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh the repository'**
  String get pfScRefresh;

  /// No description provided for @pfScCollapsePanel.
  ///
  /// In en, this message translates to:
  /// **'Collapse left panel'**
  String get pfScCollapsePanel;

  /// No description provided for @pfScToggleTerminal.
  ///
  /// In en, this message translates to:
  /// **'Toggle terminal'**
  String get pfScToggleTerminal;

  /// No description provided for @pfScZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom in / out'**
  String get pfScZoom;

  /// No description provided for @pfScResetZoom.
  ///
  /// In en, this message translates to:
  /// **'Reset zoom'**
  String get pfScResetZoom;

  /// No description provided for @pfScUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo last action'**
  String get pfScUndo;

  /// No description provided for @pfScRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get pfScRedo;

  /// No description provided for @pfScPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get pfScPreferences;

  /// No description provided for @pfScCloseDialog.
  ///
  /// In en, this message translates to:
  /// **'Close dialog / cancel'**
  String get pfScCloseDialog;

  /// No description provided for @pfGenerateSshKey.
  ///
  /// In en, this message translates to:
  /// **'Generate SSH key'**
  String get pfGenerateSshKey;

  /// No description provided for @pfAddPassphraseHint.
  ///
  /// In en, this message translates to:
  /// **'Run ssh-keygen -p -f ~/.ssh/{name} to add one.'**
  String pfAddPassphraseHint(String name);

  /// No description provided for @pfGenerateFailed.
  ///
  /// In en, this message translates to:
  /// **'Generate failed'**
  String get pfGenerateFailed;

  /// No description provided for @pfAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get pfAuthentication;

  /// No description provided for @pfAuthBody.
  ///
  /// In en, this message translates to:
  /// **'HTTPS remotes use your system git credential helper; SSH remotes use your SSH agent and keys. Mergelio never stores or reads your passwords or private keys — only public keys are listed here.'**
  String get pfAuthBody;

  /// No description provided for @pfSshKeys.
  ///
  /// In en, this message translates to:
  /// **'SSH KEYS'**
  String get pfSshKeys;

  /// No description provided for @pfGenerateKeyMenu.
  ///
  /// In en, this message translates to:
  /// **'Generate key…'**
  String get pfGenerateKeyMenu;

  /// No description provided for @pfNoSshKeys.
  ///
  /// In en, this message translates to:
  /// **'No SSH keys found in ~/.ssh'**
  String get pfNoSshKeys;

  /// No description provided for @pfCopyPublicKey.
  ///
  /// In en, this message translates to:
  /// **'Copy public key'**
  String get pfCopyPublicKey;

  /// No description provided for @pfPublicKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Public key copied'**
  String get pfPublicKeyCopied;

  /// No description provided for @pfThemeJsonCopied.
  ///
  /// In en, this message translates to:
  /// **'Theme JSON copied'**
  String get pfThemeJsonCopied;

  /// No description provided for @pfImportTheme.
  ///
  /// In en, this message translates to:
  /// **'Import theme'**
  String get pfImportTheme;

  /// No description provided for @pfPasteThemeJson.
  ///
  /// In en, this message translates to:
  /// **'Paste theme JSON'**
  String get pfPasteThemeJson;

  /// No description provided for @pfInvalidThemeJson.
  ///
  /// In en, this message translates to:
  /// **'Invalid theme JSON'**
  String get pfInvalidThemeJson;

  /// No description provided for @pfThemeApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied \"{name}\"'**
  String pfThemeApplied(String name);

  /// No description provided for @pfSaveTheme.
  ///
  /// In en, this message translates to:
  /// **'Save theme'**
  String get pfSaveTheme;

  /// No description provided for @pfThemeName.
  ///
  /// In en, this message translates to:
  /// **'Theme name'**
  String get pfThemeName;

  /// No description provided for @pfThemeSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved \"{name}\"'**
  String pfThemeSaved(String name);

  /// No description provided for @pfCustomColour.
  ///
  /// In en, this message translates to:
  /// **'Custom colour'**
  String get pfCustomColour;

  /// No description provided for @pfHexHint.
  ///
  /// In en, this message translates to:
  /// **'Hex (e.g. #6E7BFF)'**
  String get pfHexHint;

  /// No description provided for @lgCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open the log folder: {error}'**
  String lgCouldNotOpen(String error);

  /// No description provided for @lgDiagnosticLogs.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic logs'**
  String get lgDiagnosticLogs;

  /// No description provided for @lgNotActive.
  ///
  /// In en, this message translates to:
  /// **'File logging is not active'**
  String get lgNotActive;

  /// No description provided for @lgReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get lgReveal;

  /// No description provided for @pdEmpty.
  ///
  /// In en, this message translates to:
  /// **'No profiles yet. Add one to set your commit identity.'**
  String get pdEmpty;

  /// No description provided for @pdUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get pdUse;

  /// No description provided for @pdDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete profile {label}?'**
  String pdDeleteTitle(String label);

  /// No description provided for @pdDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The profile is removed. Any keys it references in the keychain are left untouched.'**
  String get pdDeleteBody;

  /// No description provided for @pdAddProfile.
  ///
  /// In en, this message translates to:
  /// **'Add profile'**
  String get pdAddProfile;

  /// No description provided for @pfmNew.
  ///
  /// In en, this message translates to:
  /// **'New profile'**
  String get pfmNew;

  /// No description provided for @pfmEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get pfmEdit;

  /// No description provided for @pfmProfileName.
  ///
  /// In en, this message translates to:
  /// **'Profile name'**
  String get pfmProfileName;

  /// No description provided for @pfmProfileNameHint.
  ///
  /// In en, this message translates to:
  /// **'Work, Personal, …'**
  String get pfmProfileNameHint;

  /// No description provided for @pfmDeveloperName.
  ///
  /// In en, this message translates to:
  /// **'Developer name'**
  String get pfmDeveloperName;

  /// No description provided for @pfmDeveloperNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name in commits'**
  String get pfmDeveloperNameHint;

  /// No description provided for @pfmEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get pfmEmail;

  /// No description provided for @fpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your first profile'**
  String get fpTitle;

  /// No description provided for @fpBody.
  ///
  /// In en, this message translates to:
  /// **'Every group and repository belongs to a profile. Switching profiles later shows only that profile’s work.'**
  String get fpBody;

  /// No description provided for @fpCreateProfile.
  ///
  /// In en, this message translates to:
  /// **'Create profile'**
  String get fpCreateProfile;

  /// No description provided for @mtCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get mtCurrent;

  /// No description provided for @mtCurrentNamed.
  ///
  /// In en, this message translates to:
  /// **'Current — {into}'**
  String mtCurrentNamed(String into);

  /// No description provided for @mtIncoming.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get mtIncoming;

  /// No description provided for @mtIncomingNamed.
  ///
  /// In en, this message translates to:
  /// **'Incoming — {branch}'**
  String mtIncomingNamed(String branch);

  /// No description provided for @mtNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'⚠ needs review'**
  String get mtNeedsReview;

  /// No description provided for @mtResolved.
  ///
  /// In en, this message translates to:
  /// **'✓ resolved'**
  String get mtResolved;

  /// No description provided for @mtBothAccepted.
  ///
  /// In en, this message translates to:
  /// **'Both accepted ⚠ needs review'**
  String get mtBothAccepted;

  /// No description provided for @mtAcceptBoth.
  ///
  /// In en, this message translates to:
  /// **'Accept both'**
  String get mtAcceptBoth;

  /// No description provided for @mtResult.
  ///
  /// In en, this message translates to:
  /// **'RESULT'**
  String get mtResult;

  /// No description provided for @mtUseEdit.
  ///
  /// In en, this message translates to:
  /// **'Use edit'**
  String get mtUseEdit;

  /// No description provided for @mtAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get mtAccept;

  /// No description provided for @mtKeepMine.
  ///
  /// In en, this message translates to:
  /// **'Keep mine'**
  String get mtKeepMine;

  /// No description provided for @mtKeepTheirs.
  ///
  /// In en, this message translates to:
  /// **'Keep theirs'**
  String get mtKeepTheirs;

  /// No description provided for @mtDeleteFile.
  ///
  /// In en, this message translates to:
  /// **'Delete file'**
  String get mtDeleteFile;

  /// No description provided for @mtBinaryConflict.
  ///
  /// In en, this message translates to:
  /// **'Binary file — git cannot merge its contents. Keep one version.'**
  String get mtBinaryConflict;

  /// No description provided for @mtSubmoduleConflict.
  ///
  /// In en, this message translates to:
  /// **'Submodule — the branches point it at different commits. Keep one.'**
  String get mtSubmoduleConflict;

  /// No description provided for @mtDeletedByUs.
  ///
  /// In en, this message translates to:
  /// **'Deleted on this branch, changed by the incoming one.'**
  String get mtDeletedByUs;

  /// No description provided for @mtDeletedByThem.
  ///
  /// In en, this message translates to:
  /// **'Changed on this branch, deleted by the incoming one.'**
  String get mtDeletedByThem;

  /// No description provided for @mtAddedByUs.
  ///
  /// In en, this message translates to:
  /// **'Added on this branch only.'**
  String get mtAddedByUs;

  /// No description provided for @mtAddedByThem.
  ///
  /// In en, this message translates to:
  /// **'Added by the incoming branch only.'**
  String get mtAddedByThem;

  /// No description provided for @mtBothDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted on both branches.'**
  String get mtBothDeleted;

  /// No description provided for @mtConflictCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} conflict} other{{count} conflicts}}'**
  String mtConflictCount(int count);

  /// No description provided for @mtConflictPosition.
  ///
  /// In en, this message translates to:
  /// **'Conflict {current} of {total}'**
  String mtConflictPosition(int current, int total);

  /// No description provided for @mtPrevConflict.
  ///
  /// In en, this message translates to:
  /// **'Previous conflict (⌥↑)'**
  String get mtPrevConflict;

  /// No description provided for @mtNextConflict.
  ///
  /// In en, this message translates to:
  /// **'Next conflict (⌥↓)'**
  String get mtNextConflict;

  /// No description provided for @rbPick.
  ///
  /// In en, this message translates to:
  /// **'keep this commit as it is'**
  String get rbPick;

  /// No description provided for @rbReword.
  ///
  /// In en, this message translates to:
  /// **'keep this commit, change its message'**
  String get rbReword;

  /// No description provided for @rbSquash.
  ///
  /// In en, this message translates to:
  /// **'merge into the commit above, keep both messages'**
  String get rbSquash;

  /// No description provided for @rbFixup.
  ///
  /// In en, this message translates to:
  /// **'merge into the commit above, drop its message'**
  String get rbFixup;

  /// No description provided for @rbDrop.
  ///
  /// In en, this message translates to:
  /// **'remove this commit entirely'**
  String get rbDrop;

  /// No description provided for @rbExec.
  ///
  /// In en, this message translates to:
  /// **'run a shell command here; if it fails, the rebase pauses'**
  String get rbExec;

  /// No description provided for @rbBreak.
  ///
  /// In en, this message translates to:
  /// **'pause here so you can look around or amend, then continue'**
  String get rbBreak;

  /// No description provided for @rbEdit.
  ///
  /// In en, this message translates to:
  /// **'stop on this commit so it can be split into several'**
  String get rbEdit;

  /// No description provided for @rbPresetAsIs.
  ///
  /// In en, this message translates to:
  /// **'Move commits as-is'**
  String get rbPresetAsIs;

  /// No description provided for @rbPresetSquashAll.
  ///
  /// In en, this message translates to:
  /// **'Squash into one commit'**
  String get rbPresetSquashAll;

  /// No description provided for @rbPresetSquashKeepFirst.
  ///
  /// In en, this message translates to:
  /// **'Squash, keep first message'**
  String get rbPresetSquashKeepFirst;

  /// No description provided for @rbSummaryAsIs.
  ///
  /// In en, this message translates to:
  /// **'Replay all {count} commits on the new base. History keeps its shape.'**
  String rbSummaryAsIs(int count);

  /// No description provided for @rbSummarySquashAll.
  ///
  /// In en, this message translates to:
  /// **'Combine all {count} into one commit; all messages are kept, one after another.'**
  String rbSummarySquashAll(int count);

  /// No description provided for @rbSummarySquashKeepFirst.
  ///
  /// In en, this message translates to:
  /// **'Combine all {count} into one commit; only the first message is kept.'**
  String rbSummarySquashKeepFirst(int count);

  /// No description provided for @rbTitle.
  ///
  /// In en, this message translates to:
  /// **'Interactive rebase'**
  String get rbTitle;

  /// No description provided for @rbCommitCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} commit} other{{count} commits}}'**
  String rbCommitCount(int count);

  /// No description provided for @rbCommitCountOnto.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} commit onto {onto}} other{{count} commits onto {onto}}}'**
  String rbCommitCountOnto(int count, String onto);

  /// No description provided for @rbStart.
  ///
  /// In en, this message translates to:
  /// **'Start rebase'**
  String get rbStart;

  /// No description provided for @rbNeedsTwo.
  ///
  /// In en, this message translates to:
  /// **'Needs at least 2 commits.'**
  String get rbNeedsTwo;

  /// No description provided for @rbCustomize.
  ///
  /// In en, this message translates to:
  /// **'Customize per commit'**
  String get rbCustomize;

  /// No description provided for @rbCustomizeHint.
  ///
  /// In en, this message translates to:
  /// **'Pick an action for each commit, or drag to reorder them.'**
  String get rbCustomizeHint;

  /// No description provided for @rbAutosquash.
  ///
  /// In en, this message translates to:
  /// **'Fold fixup commits into their targets'**
  String get rbAutosquash;

  /// No description provided for @rbAutosquashHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 fixup!/squash! commit found — it moves under the commit it names.} other{{count} fixup!/squash! commits found — each moves under the commit it names.}}'**
  String rbAutosquashHint(int count);

  /// No description provided for @rbFoldsInto.
  ///
  /// In en, this message translates to:
  /// **'↳ into {target}'**
  String rbFoldsInto(String target);

  /// No description provided for @rbUpdateRefs.
  ///
  /// In en, this message translates to:
  /// **'Move stacked branches too'**
  String get rbUpdateRefs;

  /// No description provided for @rbUpdateRefsHint.
  ///
  /// In en, this message translates to:
  /// **'{branches} point at these commits and will follow them.'**
  String rbUpdateRefsHint(String branches);

  /// No description provided for @rbAddExec.
  ///
  /// In en, this message translates to:
  /// **'Add exec step'**
  String get rbAddExec;

  /// No description provided for @rbAddBreak.
  ///
  /// In en, this message translates to:
  /// **'Add break'**
  String get rbAddBreak;

  /// No description provided for @rbExecFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Shell command, e.g. flutter test'**
  String get rbExecFieldHint;

  /// No description provided for @rbRemoveStep.
  ///
  /// In en, this message translates to:
  /// **'Remove step'**
  String get rbRemoveStep;

  /// No description provided for @rbExecConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Run these commands?'**
  String get rbExecConfirmTitle;

  /// No description provided for @rbExecConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{This command runs in the repository between commits, exactly as written. If it fails, the rebase pauses there.} other{These {count} commands run in the repository between commits, exactly as written. If one fails, the rebase pauses there.}}'**
  String rbExecConfirmBody(int count);

  /// No description provided for @rbExecConfirmRun.
  ///
  /// In en, this message translates to:
  /// **'Run rebase'**
  String get rbExecConfirmRun;

  /// No description provided for @dlgEditCommitMessage.
  ///
  /// In en, this message translates to:
  /// **'Edit commit message'**
  String get dlgEditCommitMessage;

  /// No description provided for @dlgUnsavedOne.
  ///
  /// In en, this message translates to:
  /// **'{path} has changes that are not on disk.'**
  String dlgUnsavedOne(String path);

  /// No description provided for @dlgUnsavedMany.
  ///
  /// In en, this message translates to:
  /// **'These files have changes that are not on disk:'**
  String get dlgUnsavedMany;

  /// No description provided for @fteConflictBody.
  ///
  /// In en, this message translates to:
  /// **'Something else wrote {name} while it was open here. Saving replaces those changes with this text.'**
  String fteConflictBody(String name);

  /// No description provided for @fteCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open this file'**
  String get fteCouldNotOpen;

  /// No description provided for @fteNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get fteNoResults;

  /// No description provided for @fteFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get fteFind;

  /// No description provided for @fteReplaceWith.
  ///
  /// In en, this message translates to:
  /// **'Replace with'**
  String get fteReplaceWith;

  /// No description provided for @fteMatchCase.
  ///
  /// In en, this message translates to:
  /// **'Match case'**
  String get fteMatchCase;

  /// No description provided for @ftePreviousMatch.
  ///
  /// In en, this message translates to:
  /// **'Previous match'**
  String get ftePreviousMatch;

  /// No description provided for @fteNextMatch.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get fteNextMatch;

  /// No description provided for @fteReplaceThis.
  ///
  /// In en, this message translates to:
  /// **'Replace this match'**
  String get fteReplaceThis;

  /// No description provided for @fteReplaceAll.
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get fteReplaceAll;

  /// No description provided for @diffEditingWorkingTree.
  ///
  /// In en, this message translates to:
  /// **'Editing the working tree — saved changes stay unstaged'**
  String get diffEditingWorkingTree;

  /// No description provided for @diffStageSelectedLines.
  ///
  /// In en, this message translates to:
  /// **'Stage selected lines'**
  String get diffStageSelectedLines;

  /// No description provided for @diffUnstageSelectedLines.
  ///
  /// In en, this message translates to:
  /// **'Unstage selected lines'**
  String get diffUnstageSelectedLines;

  /// No description provided for @diffDiscardSelectedLines.
  ///
  /// In en, this message translates to:
  /// **'Discard selected lines'**
  String get diffDiscardSelectedLines;

  /// No description provided for @diffUnsavedBody.
  ///
  /// In en, this message translates to:
  /// **'What you typed in {path} has not been written to the working tree.'**
  String diffUnsavedBody(String path);

  /// No description provided for @diffUncommittedWorkingTree.
  ///
  /// In en, this message translates to:
  /// **'Uncommitted changes · working tree'**
  String get diffUncommittedWorkingTree;

  /// No description provided for @diffStageFile.
  ///
  /// In en, this message translates to:
  /// **'Stage file'**
  String get diffStageFile;

  /// No description provided for @diffUnstageFile.
  ///
  /// In en, this message translates to:
  /// **'Unstage file'**
  String get diffUnstageFile;

  /// No description provided for @diffShowWholeFile.
  ///
  /// In en, this message translates to:
  /// **'Show whole file'**
  String get diffShowWholeFile;

  /// No description provided for @diffOptions.
  ///
  /// In en, this message translates to:
  /// **'Diff options'**
  String get diffOptions;

  /// No description provided for @diffContextLines.
  ///
  /// In en, this message translates to:
  /// **'Context: {count, plural, one{{count} line} other{{count} lines}}'**
  String diffContextLines(int count);

  /// No description provided for @diffWhitespaceShow.
  ///
  /// In en, this message translates to:
  /// **'Show whitespace'**
  String get diffWhitespaceShow;

  /// No description provided for @diffWhitespaceIgnoreChange.
  ///
  /// In en, this message translates to:
  /// **'Ignore whitespace changes'**
  String get diffWhitespaceIgnoreChange;

  /// No description provided for @diffWhitespaceIgnoreAll.
  ///
  /// In en, this message translates to:
  /// **'Ignore all whitespace'**
  String get diffWhitespaceIgnoreAll;

  /// No description provided for @diffWhitespaceNotice.
  ///
  /// In en, this message translates to:
  /// **'Whitespace is hidden, so hunks and lines can\'t be staged or discarded here. Show whitespace to use them.'**
  String get diffWhitespaceNotice;

  /// No description provided for @diffWhitespaceOnly.
  ///
  /// In en, this message translates to:
  /// **'Only whitespace changed'**
  String get diffWhitespaceOnly;

  /// No description provided for @diffMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get diffMoreActions;

  /// No description provided for @diffViewInline.
  ///
  /// In en, this message translates to:
  /// **'Inline'**
  String get diffViewInline;

  /// No description provided for @diffViewSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get diffViewSplit;

  /// No description provided for @diffCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load diff'**
  String get diffCouldNotLoad;

  /// No description provided for @lfsBadge.
  ///
  /// In en, this message translates to:
  /// **'LFS'**
  String get lfsBadge;

  /// No description provided for @lfsBadgeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Stored with Git LFS'**
  String get lfsBadgeTooltip;

  /// No description provided for @lfsCardModified.
  ///
  /// In en, this message translates to:
  /// **'LFS object'**
  String get lfsCardModified;

  /// No description provided for @lfsCardAdded.
  ///
  /// In en, this message translates to:
  /// **'Added LFS object'**
  String get lfsCardAdded;

  /// No description provided for @lfsCardDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted LFS object'**
  String get lfsCardDeleted;

  /// No description provided for @lfsCardMovedIn.
  ///
  /// In en, this message translates to:
  /// **'Moved into LFS'**
  String get lfsCardMovedIn;

  /// No description provided for @lfsCardMovedOut.
  ///
  /// In en, this message translates to:
  /// **'Moved out of LFS'**
  String get lfsCardMovedOut;

  /// No description provided for @lfsDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get lfsDownloaded;

  /// No description provided for @lfsNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get lfsNotDownloaded;

  /// No description provided for @lfsToolMissing.
  ///
  /// In en, this message translates to:
  /// **'git-lfs isn\'t installed — files show as pointers'**
  String get lfsToolMissing;

  /// No description provided for @lfsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Tracked by LFS but stored as a regular blob'**
  String get lfsMismatch;

  /// No description provided for @lfsShowTextDiff.
  ///
  /// In en, this message translates to:
  /// **'Show text diff'**
  String get lfsShowTextDiff;

  /// No description provided for @lfsBannerText.
  ///
  /// In en, this message translates to:
  /// **'This repository stores files with Git LFS, but git-lfs isn\'t installed. Files show as pointers until you install it.'**
  String get lfsBannerText;

  /// No description provided for @lfsBannerDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get lfsBannerDismiss;

  /// No description provided for @lfsInstallHomebrew.
  ///
  /// In en, this message translates to:
  /// **'Install it with `brew install git-lfs`, then run `git lfs install`.'**
  String get lfsInstallHomebrew;

  /// No description provided for @lfsInstallGitForWindows.
  ///
  /// In en, this message translates to:
  /// **'Git for Windows includes it — reinstall with Git LFS selected, then run `git lfs install`.'**
  String get lfsInstallGitForWindows;

  /// No description provided for @lfsInstallPackageManager.
  ///
  /// In en, this message translates to:
  /// **'Install git-lfs with your package manager, then run `git lfs install`.'**
  String get lfsInstallPackageManager;

  /// No description provided for @lfsOpPull.
  ///
  /// In en, this message translates to:
  /// **'Pull LFS files'**
  String get lfsOpPull;

  /// No description provided for @lfsOpFetchAll.
  ///
  /// In en, this message translates to:
  /// **'Fetch all LFS objects'**
  String get lfsOpFetchAll;

  /// No description provided for @lfsOpPrune.
  ///
  /// In en, this message translates to:
  /// **'Prune LFS objects…'**
  String get lfsOpPrune;

  /// No description provided for @lfsPointerStrip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 LFS file is not downloaded} other{{count} LFS files are not downloaded}}'**
  String lfsPointerStrip(int count);

  /// No description provided for @lfsDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get lfsDownload;

  /// No description provided for @lfsNoRemote.
  ///
  /// In en, this message translates to:
  /// **'No remote to download from'**
  String get lfsNoRemote;

  /// No description provided for @lfsDownloadUnsafePath.
  ///
  /// In en, this message translates to:
  /// **'This file\'s name cannot be downloaded on its own — use Pull LFS files.'**
  String get lfsDownloadUnsafePath;

  /// No description provided for @lfsPruneNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to prune'**
  String get lfsPruneNothing;

  /// No description provided for @lfsPruneUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not preview the prune'**
  String get lfsPruneUnreadable;

  /// No description provided for @lfsPruneTitle.
  ///
  /// In en, this message translates to:
  /// **'Prune LFS objects'**
  String get lfsPruneTitle;

  /// No description provided for @lfsPruneBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Remove 1 downloaded LFS object?} other{Remove {count} downloaded LFS objects?}} They are not needed by recent commits and can be downloaded again.'**
  String lfsPruneBody(int count);

  /// No description provided for @lfsPruneConfirm.
  ///
  /// In en, this message translates to:
  /// **'Prune'**
  String get lfsPruneConfirm;

  /// No description provided for @lfsTrackExtension.
  ///
  /// In en, this message translates to:
  /// **'Track {pattern} with LFS'**
  String lfsTrackExtension(String pattern);

  /// No description provided for @lfsTrackFile.
  ///
  /// In en, this message translates to:
  /// **'Track this file with LFS'**
  String get lfsTrackFile;

  /// No description provided for @lfsUntrack.
  ///
  /// In en, this message translates to:
  /// **'Stop tracking with LFS…'**
  String get lfsUntrack;

  /// No description provided for @lfsUntrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop tracking with LFS'**
  String get lfsUntrackTitle;

  /// No description provided for @lfsUntrackBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the pattern to remove from .gitattributes. Files already stored in LFS stay there.'**
  String get lfsUntrackBody;

  /// No description provided for @lfsConvertOffer.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 committed file matches but is not in LFS} other{{count} committed files match but are not in LFS}}'**
  String lfsConvertOffer(int count);

  /// No description provided for @lfsConvertAction.
  ///
  /// In en, this message translates to:
  /// **'Convert…'**
  String get lfsConvertAction;

  /// No description provided for @lfsConvertTitle.
  ///
  /// In en, this message translates to:
  /// **'Convert files to LFS'**
  String get lfsConvertTitle;

  /// No description provided for @lfsConvertBody.
  ///
  /// In en, this message translates to:
  /// **'This stages these files as LFS pointers, together with the .gitattributes change that makes them so, including any edits you have in them. Nothing is committed.'**
  String get lfsConvertBody;

  /// No description provided for @lfsConvertMore.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String lfsConvertMore(int count);

  /// No description provided for @lfsConvertConfirm.
  ///
  /// In en, this message translates to:
  /// **'Stage as LFS'**
  String get lfsConvertConfirm;

  /// No description provided for @lfsPushHookTitle.
  ///
  /// In en, this message translates to:
  /// **'LFS hooks are not installed'**
  String get lfsPushHookTitle;

  /// No description provided for @lfsPushHookBody.
  ///
  /// In en, this message translates to:
  /// **'This repository stores files with Git LFS, but pushing from here would upload only pointers — the LFS hooks are not installed.'**
  String get lfsPushHookBody;

  /// No description provided for @lfsPushInstallAndPush.
  ///
  /// In en, this message translates to:
  /// **'Install LFS hooks and push'**
  String get lfsPushInstallAndPush;

  /// No description provided for @lfsPushHookNotRunnable.
  ///
  /// In en, this message translates to:
  /// **'The pre-push hook exists, but git will not run it because the file is not executable. Nothing was pushed.'**
  String get lfsPushHookNotRunnable;

  /// No description provided for @lfsLockChipYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get lfsLockChipYou;

  /// No description provided for @lfsLockTooltip.
  ///
  /// In en, this message translates to:
  /// **'Locked by {owner} · {age}'**
  String lfsLockTooltip(String owner, String age);

  /// No description provided for @lfsLockFile.
  ///
  /// In en, this message translates to:
  /// **'Lock file'**
  String get lfsLockFile;

  /// No description provided for @lfsUnlockFile.
  ///
  /// In en, this message translates to:
  /// **'Unlock file'**
  String get lfsUnlockFile;

  /// No description provided for @lfsForceUnlock.
  ///
  /// In en, this message translates to:
  /// **'Force unlock…'**
  String get lfsForceUnlock;

  /// No description provided for @lfsForceUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Break someone else\'s lock'**
  String get lfsForceUnlockTitle;

  /// No description provided for @lfsForceUnlockBody.
  ///
  /// In en, this message translates to:
  /// **'Locked by {owner} ({age}). Breaking the lock does not stop them from pushing their changes, and they may lose work.'**
  String lfsForceUnlockBody(String owner, String age);

  /// No description provided for @lfsForceUnlockConfirm.
  ///
  /// In en, this message translates to:
  /// **'Break lock'**
  String get lfsForceUnlockConfirm;

  /// No description provided for @lfsLocksSection.
  ///
  /// In en, this message translates to:
  /// **'Locks'**
  String get lfsLocksSection;

  /// No description provided for @lfsLocksYours.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get lfsLocksYours;

  /// No description provided for @lfsLocksOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get lfsLocksOthers;

  /// No description provided for @lfsLocksRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get lfsLocksRefresh;

  /// No description provided for @lfsLocksStale.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh locks — showing the last known list'**
  String get lfsLocksStale;

  /// No description provided for @lfsLocksMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{and {count} more} other{and {count} more}}'**
  String lfsLocksMore(int count);

  /// No description provided for @lfsLocksMoreAtLeast.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{and {count}+ more} other{and {count}+ more}}'**
  String lfsLocksMoreAtLeast(int count);

  /// No description provided for @lfsLockTooltipNoAge.
  ///
  /// In en, this message translates to:
  /// **'Locked by {owner}'**
  String lfsLockTooltipNoAge(String owner);

  /// No description provided for @lfsForceUnlockBodyNoAge.
  ///
  /// In en, this message translates to:
  /// **'Locked by {owner}. Breaking the lock does not stop them from pushing their changes, and they may lose work.'**
  String lfsForceUnlockBodyNoAge(String owner);

  /// No description provided for @lfsLocksRefreshedAt.
  ///
  /// In en, this message translates to:
  /// **'Last refreshed: {age}'**
  String lfsLocksRefreshedAt(String age);

  /// No description provided for @lfsLocksUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This repository\'s server doesn\'t support file locks.'**
  String get lfsLocksUnsupported;

  /// No description provided for @lfsPushLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Files locked by someone else'**
  String get lfsPushLockedTitle;

  /// No description provided for @lfsPushLockedBody.
  ///
  /// In en, this message translates to:
  /// **'These files are locked by someone else. Pushing changes to them may overwrite their work.'**
  String get lfsPushLockedBody;

  /// No description provided for @lfsPushAnyway.
  ///
  /// In en, this message translates to:
  /// **'Push anyway'**
  String get lfsPushAnyway;

  /// No description provided for @lfsPushToolTitle.
  ///
  /// In en, this message translates to:
  /// **'git-lfs is not installed'**
  String get lfsPushToolTitle;

  /// No description provided for @lfsPushToolBody.
  ///
  /// In en, this message translates to:
  /// **'This repository stores files with Git LFS. Pushing without git-lfs uploads pointers without their content.'**
  String get lfsPushToolBody;

  /// No description provided for @diffCouldNotStage.
  ///
  /// In en, this message translates to:
  /// **'Could not stage'**
  String get diffCouldNotStage;

  /// No description provided for @diffCouldNotUnstage.
  ///
  /// In en, this message translates to:
  /// **'Could not unstage'**
  String get diffCouldNotUnstage;

  /// No description provided for @diffCouldNotDiscard.
  ///
  /// In en, this message translates to:
  /// **'Could not discard'**
  String get diffCouldNotDiscard;

  /// No description provided for @diffStageHunk.
  ///
  /// In en, this message translates to:
  /// **'Stage hunk'**
  String get diffStageHunk;

  /// No description provided for @diffUnstageHunk.
  ///
  /// In en, this message translates to:
  /// **'Unstage hunk'**
  String get diffUnstageHunk;

  /// No description provided for @diffDiscardHunk.
  ///
  /// In en, this message translates to:
  /// **'Discard hunk'**
  String get diffDiscardHunk;

  /// No description provided for @diffUnstagedLabel.
  ///
  /// In en, this message translates to:
  /// **'Unstaged'**
  String get diffUnstagedLabel;

  /// No description provided for @diffStagedLabel.
  ///
  /// In en, this message translates to:
  /// **'Staged'**
  String get diffStagedLabel;

  /// No description provided for @fepOpenAFile.
  ///
  /// In en, this message translates to:
  /// **'Open a file to edit it'**
  String get fepOpenAFile;

  /// No description provided for @fepDeletedOnDisk.
  ///
  /// In en, this message translates to:
  /// **'Deleted on disk — saving is disabled'**
  String get fepDeletedOnDisk;

  /// No description provided for @pnpNewFileMenu.
  ///
  /// In en, this message translates to:
  /// **'New file…'**
  String get pnpNewFileMenu;

  /// No description provided for @pnpNewFolderMenu.
  ///
  /// In en, this message translates to:
  /// **'New folder…'**
  String get pnpNewFolderMenu;

  /// No description provided for @pnpRenameMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename…'**
  String get pnpRenameMenu;

  /// No description provided for @pnpDeleteMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete…'**
  String get pnpDeleteMenu;

  /// No description provided for @pnpStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get pnpStage;

  /// No description provided for @pnpUnstage.
  ///
  /// In en, this message translates to:
  /// **'Unstage'**
  String get pnpUnstage;

  /// No description provided for @pnpDiscardMenu.
  ///
  /// In en, this message translates to:
  /// **'Discard changes…'**
  String get pnpDiscardMenu;

  /// No description provided for @pnpShowHistory.
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get pnpShowHistory;

  /// No description provided for @pnpRevealInFinder.
  ///
  /// In en, this message translates to:
  /// **'Reveal in Finder'**
  String get pnpRevealInFinder;

  /// No description provided for @pnpShowInExplorer.
  ///
  /// In en, this message translates to:
  /// **'Show in Explorer'**
  String get pnpShowInExplorer;

  /// No description provided for @pnpOpenContainingFolder.
  ///
  /// In en, this message translates to:
  /// **'Open containing folder'**
  String get pnpOpenContainingFolder;

  /// No description provided for @pnpNewFile.
  ///
  /// In en, this message translates to:
  /// **'New file'**
  String get pnpNewFile;

  /// No description provided for @pnpNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get pnpNewFolder;

  /// No description provided for @pnpDeleteFolderBody.
  ///
  /// In en, this message translates to:
  /// **'The folder and everything in it is removed from disk, not just from git.'**
  String get pnpDeleteFolderBody;

  /// No description provided for @pnpDeleteFileBody.
  ///
  /// In en, this message translates to:
  /// **'The file is removed from disk, not just from git.'**
  String get pnpDeleteFileBody;

  /// No description provided for @pnpDiscardUntrackedBody.
  ///
  /// In en, this message translates to:
  /// **'The file is untracked, so discarding deletes it.'**
  String get pnpDiscardUntrackedBody;

  /// No description provided for @pnpDiscardTrackedBody.
  ///
  /// In en, this message translates to:
  /// **'The file goes back to what it was at the last commit.'**
  String get pnpDiscardTrackedBody;

  /// No description provided for @pnpCouldNotOpenFileManager.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file manager'**
  String get pnpCouldNotOpenFileManager;

  /// No description provided for @pnpOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed'**
  String get pnpOperationFailed;

  /// No description provided for @pnpMore.
  ///
  /// In en, this message translates to:
  /// **'…{count} more'**
  String pnpMore(int count);

  /// No description provided for @pnpProject.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get pnpProject;

  /// No description provided for @pnpShowIgnored.
  ///
  /// In en, this message translates to:
  /// **'Show ignored files'**
  String get pnpShowIgnored;

  /// No description provided for @pnpHideIgnored.
  ///
  /// In en, this message translates to:
  /// **'Hide ignored files'**
  String get pnpHideIgnored;

  /// No description provided for @prefsTabUpdates.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get prefsTabUpdates;

  /// No description provided for @updateBannerAvailable.
  ///
  /// In en, this message translates to:
  /// **'Mergelio {version} is available'**
  String updateBannerAvailable(String version);

  /// No description provided for @updateBannerDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading update…'**
  String get updateBannerDownloading;

  /// No description provided for @updateBannerReady.
  ///
  /// In en, this message translates to:
  /// **'Update ready to install'**
  String get updateBannerReady;

  /// No description provided for @updateActionDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get updateActionDownload;

  /// No description provided for @updateActionInstall.
  ///
  /// In en, this message translates to:
  /// **'Install and restart'**
  String get updateActionInstall;

  /// No description provided for @updateActionNotes.
  ///
  /// In en, this message translates to:
  /// **'Release notes'**
  String get updateActionNotes;

  /// No description provided for @updateActionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this version'**
  String get updateActionSkip;

  /// No description provided for @updateActionLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateActionLater;

  /// No description provided for @updateBlockedBusy.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the current operation to finish'**
  String get updateBlockedBusy;

  /// No description provided for @updateManualNone.
  ///
  /// In en, this message translates to:
  /// **'Mergelio is up to date'**
  String get updateManualNone;

  /// No description provided for @updateManualFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates'**
  String get updateManualFailed;

  /// No description provided for @updateLinuxHint.
  ///
  /// In en, this message translates to:
  /// **'Install it through your package manager'**
  String get updateLinuxHint;

  /// No description provided for @updateConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Check for updates?'**
  String get updateConsentTitle;

  /// No description provided for @updateConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Mergelio can check GitHub once a day for a new release. No account, no identifiers, nothing about your repositories is sent.'**
  String get updateConsentBody;

  /// No description provided for @updateConsentYes.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateConsentYes;

  /// No description provided for @updateConsentNo.
  ///
  /// In en, this message translates to:
  /// **'Don\'t check'**
  String get updateConsentNo;

  /// No description provided for @updatePrefsCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current version: {version}'**
  String updatePrefsCurrent(String version);

  /// No description provided for @updatePrefsAuto.
  ///
  /// In en, this message translates to:
  /// **'Check for updates automatically'**
  String get updatePrefsAuto;

  /// No description provided for @updatePrefsCheckNow.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get updatePrefsCheckNow;

  /// No description provided for @updatePrefsLastCheck.
  ///
  /// In en, this message translates to:
  /// **'Last checked: {when}'**
  String updatePrefsLastCheck(String when);

  /// No description provided for @updatePrefsNever.
  ///
  /// In en, this message translates to:
  /// **'never'**
  String get updatePrefsNever;

  /// No description provided for @askpassTitle.
  ///
  /// In en, this message translates to:
  /// **'Authentication required'**
  String get askpassTitle;

  /// No description provided for @askpassFallback.
  ///
  /// In en, this message translates to:
  /// **'Enter your credentials'**
  String get askpassFallback;

  /// No description provided for @askpassSubmit.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get askpassSubmit;

  /// No description provided for @askpassYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get askpassYes;

  /// No description provided for @askpassNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get askpassNo;

  /// No description provided for @forgeAgoNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get forgeAgoNow;

  /// No description provided for @forgeAgoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n}m'**
  String forgeAgoMinutes(int n);

  /// No description provided for @forgeAgoHours.
  ///
  /// In en, this message translates to:
  /// **'{n}h'**
  String forgeAgoHours(int n);

  /// No description provided for @forgeAgoDays.
  ///
  /// In en, this message translates to:
  /// **'{n}d'**
  String forgeAgoDays(int n);

  /// No description provided for @bisectAwaitingGood.
  ///
  /// In en, this message translates to:
  /// **'Bisecting. Mark a commit you know is good.'**
  String get bisectAwaitingGood;

  /// No description provided for @bisectRevisionsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} revision left} other{{count} revisions left}}'**
  String bisectRevisionsLeft(int count);

  /// No description provided for @bisectStepsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{about {count} step} other{about {count} steps}}'**
  String bisectStepsLeft(int count);

  /// No description provided for @bisectTesting.
  ///
  /// In en, this message translates to:
  /// **'Testing {sha}'**
  String bisectTesting(String sha);

  /// No description provided for @bisectGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get bisectGood;

  /// No description provided for @bisectBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get bisectBad;

  /// No description provided for @bisectSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get bisectSkip;

  /// No description provided for @bisectReset.
  ///
  /// In en, this message translates to:
  /// **'Reset bisect'**
  String get bisectReset;

  /// No description provided for @bisectLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get bisectLog;

  /// No description provided for @bisectLogFailed.
  ///
  /// In en, this message translates to:
  /// **'The bisect log could not be read.'**
  String get bisectLogFailed;

  /// No description provided for @bisectLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No verdicts recorded yet.'**
  String get bisectLogEmpty;

  /// No description provided for @bisectFirstBadTitle.
  ///
  /// In en, this message translates to:
  /// **'First bad commit'**
  String get bisectFirstBadTitle;

  /// No description provided for @bisectJumpToCommit.
  ///
  /// In en, this message translates to:
  /// **'Jump to commit'**
  String get bisectJumpToCommit;

  /// No description provided for @bisectCopySha.
  ///
  /// In en, this message translates to:
  /// **'Copy SHA'**
  String get bisectCopySha;

  /// No description provided for @bisectCopyFixup.
  ///
  /// In en, this message translates to:
  /// **'Copy fixup!'**
  String get bisectCopyFixup;

  /// No description provided for @bisectRevertCommit.
  ///
  /// In en, this message translates to:
  /// **'Revert this commit'**
  String get bisectRevertCommit;

  /// No description provided for @bisectRevertNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'This commit is outside the loaded history. Scroll the graph to load it, then revert it from its row.'**
  String get bisectRevertNotLoaded;

  /// No description provided for @bisectPillGood.
  ///
  /// In en, this message translates to:
  /// **'good'**
  String get bisectPillGood;

  /// No description provided for @bisectPillBad.
  ///
  /// In en, this message translates to:
  /// **'bad'**
  String get bisectPillBad;

  /// No description provided for @bisectPillSkip.
  ///
  /// In en, this message translates to:
  /// **'skip'**
  String get bisectPillSkip;

  /// No description provided for @bisectMenuStart.
  ///
  /// In en, this message translates to:
  /// **'Start bisect from here'**
  String get bisectMenuStart;

  /// No description provided for @bisectMenuGood.
  ///
  /// In en, this message translates to:
  /// **'Mark as good'**
  String get bisectMenuGood;

  /// No description provided for @bisectMenuBad.
  ///
  /// In en, this message translates to:
  /// **'Mark as bad'**
  String get bisectMenuBad;

  /// No description provided for @bisectMenuSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip this commit'**
  String get bisectMenuSkip;

  /// No description provided for @bisectQuitTitle.
  ///
  /// In en, this message translates to:
  /// **'Bisect in progress'**
  String get bisectQuitTitle;

  /// No description provided for @bisectQuitBody.
  ///
  /// In en, this message translates to:
  /// **'Quitting, or closing this repository, leaves it on a detached HEAD. Reset the bisect first?'**
  String get bisectQuitBody;

  /// No description provided for @bisectQuitAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get bisectQuitAnyway;

  /// No description provided for @bisectNoMarks.
  ///
  /// In en, this message translates to:
  /// **'Bisecting. Mark a bad commit to begin.'**
  String get bisectNoMarks;

  /// No description provided for @bisectUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Bisect state could not be read'**
  String get bisectUnreadable;

  /// No description provided for @bisectRun.
  ///
  /// In en, this message translates to:
  /// **'Run a command…'**
  String get bisectRun;

  /// No description provided for @bisectRunTitle.
  ///
  /// In en, this message translates to:
  /// **'Run a command to bisect'**
  String get bisectRunTitle;

  /// No description provided for @bisectRunHint.
  ///
  /// In en, this message translates to:
  /// **'Command to test each commit'**
  String get bisectRunHint;

  /// No description provided for @bisectRunWillExecute.
  ///
  /// In en, this message translates to:
  /// **'Will run:'**
  String get bisectRunWillExecute;

  /// No description provided for @bisectRunTreeWarning.
  ///
  /// In en, this message translates to:
  /// **'A command that modifies tracked files will break the run.'**
  String get bisectRunTreeWarning;

  /// No description provided for @bisectRunStart.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get bisectRunStart;

  /// No description provided for @bisectRunning.
  ///
  /// In en, this message translates to:
  /// **'Running {command}'**
  String bisectRunning(String command);

  /// No description provided for @bisectRunExhausted.
  ///
  /// In en, this message translates to:
  /// **'Every remaining commit was skipped, so git cannot narrow this further.'**
  String get bisectRunExhausted;

  /// No description provided for @bisectRunUnrunnable.
  ///
  /// In en, this message translates to:
  /// **'Your command could not be run. Check that it exists and is executable.'**
  String get bisectRunUnrunnable;

  /// No description provided for @bisectRunTreeDirtied.
  ///
  /// In en, this message translates to:
  /// **'Your command modified tracked files, so git could not check out the next commit.'**
  String get bisectRunTreeDirtied;

  /// No description provided for @bisectRunCancelled.
  ///
  /// In en, this message translates to:
  /// **'Run cancelled. The marks recorded so far are kept.'**
  String get bisectRunCancelled;

  /// No description provided for @mntTitle.
  ///
  /// In en, this message translates to:
  /// **'Repository maintenance'**
  String get mntTitle;

  /// No description provided for @mntPaletteOpen.
  ///
  /// In en, this message translates to:
  /// **'Repository maintenance…'**
  String get mntPaletteOpen;

  /// No description provided for @bcTitle.
  ///
  /// In en, this message translates to:
  /// **'Clean up branches'**
  String get bcTitle;

  /// No description provided for @bcOpen.
  ///
  /// In en, this message translates to:
  /// **'Clean up branches…'**
  String get bcOpen;

  /// No description provided for @mntStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get mntStorage;

  /// No description provided for @mntStorageTotal.
  ///
  /// In en, this message translates to:
  /// **'Git data: {size}'**
  String mntStorageTotal(String size);

  /// No description provided for @mntPacks.
  ///
  /// In en, this message translates to:
  /// **'Packs'**
  String get mntPacks;

  /// No description provided for @mntPackCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 pack} other{{count} packs}}'**
  String mntPackCount(int count);

  /// No description provided for @mntLoose.
  ///
  /// In en, this message translates to:
  /// **'Loose objects'**
  String get mntLoose;

  /// No description provided for @mntLooseCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 object} other{{count} objects}}'**
  String mntLooseCount(int count);

  /// No description provided for @mntLfs.
  ///
  /// In en, this message translates to:
  /// **'LFS objects'**
  String get mntLfs;

  /// No description provided for @mntOther.
  ///
  /// In en, this message translates to:
  /// **'Other git data'**
  String get mntOther;

  /// No description provided for @mntStorageNote.
  ///
  /// In en, this message translates to:
  /// **'Files in the working tree are not counted.'**
  String get mntStorageNote;

  /// No description provided for @mntReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read this: {error}'**
  String mntReadFailed(String error);

  /// No description provided for @mntBlobs.
  ///
  /// In en, this message translates to:
  /// **'Largest files in history'**
  String get mntBlobs;

  /// No description provided for @mntBlobsIntro.
  ///
  /// In en, this message translates to:
  /// **'Scans every object in the repository\'s history. On a large repository this can take several minutes.'**
  String get mntBlobsIntro;

  /// No description provided for @mntScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get mntScan;

  /// No description provided for @mntRescan.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get mntRescan;

  /// No description provided for @mntScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning history…'**
  String get mntScanning;

  /// No description provided for @mntScannedAt.
  ///
  /// In en, this message translates to:
  /// **'Scanned {when}'**
  String mntScannedAt(String when);

  /// No description provided for @mntScanStale.
  ///
  /// In en, this message translates to:
  /// **'Out of date: branches or tags have moved since this scan'**
  String get mntScanStale;

  /// No description provided for @mntScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Scan failed: {error}'**
  String mntScanFailed(String error);

  /// No description provided for @mntNoBlobs.
  ///
  /// In en, this message translates to:
  /// **'No files in history.'**
  String get mntNoBlobs;

  /// No description provided for @mntNoPath.
  ///
  /// In en, this message translates to:
  /// **'(no path)'**
  String get mntNoPath;

  /// No description provided for @mntNoCommit.
  ///
  /// In en, this message translates to:
  /// **'not in the history of any branch or tag'**
  String get mntNoCommit;

  /// No description provided for @mntBranches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get mntBranches;

  /// No description provided for @mntMergedInto.
  ///
  /// In en, this message translates to:
  /// **'Merged into {trunk}, or not touched for {days} days, or their upstream is gone.'**
  String mntMergedInto(String trunk, int days);

  /// No description provided for @mntNoBranches.
  ///
  /// In en, this message translates to:
  /// **'No merged or stale branches.'**
  String get mntNoBranches;

  /// No description provided for @mntTagMerged.
  ///
  /// In en, this message translates to:
  /// **'merged'**
  String get mntTagMerged;

  /// No description provided for @mntTagStale.
  ///
  /// In en, this message translates to:
  /// **'stale'**
  String get mntTagStale;

  /// No description provided for @mntTagGone.
  ///
  /// In en, this message translates to:
  /// **'upstream gone'**
  String get mntTagGone;

  /// No description provided for @mntHeldBy.
  ///
  /// In en, this message translates to:
  /// **'checked out in {path}'**
  String mntHeldBy(String path);

  /// No description provided for @mntSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get mntSelectAll;

  /// No description provided for @mntSelectMerged.
  ///
  /// In en, this message translates to:
  /// **'Select merged'**
  String get mntSelectMerged;

  /// No description provided for @mntDeleteSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Delete 1 branch} other{Delete {count} branches}}'**
  String mntDeleteSelected(int count);

  /// No description provided for @mntDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete branches'**
  String get mntDeleteTitle;

  /// No description provided for @mntDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Delete 1 branch?} other{Delete {count} branches?}} Undo puts them back.'**
  String mntDeleteBody(int count);

  /// No description provided for @mntDeleteForce.
  ///
  /// In en, this message translates to:
  /// **'These are not merged and will be force-deleted. Their commits stay reachable only through the reflog:'**
  String get mntDeleteForce;

  /// No description provided for @mntDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get mntDeleteConfirm;

  /// No description provided for @mntWorktrees.
  ///
  /// In en, this message translates to:
  /// **'Worktrees'**
  String get mntWorktrees;

  /// No description provided for @mntPrunable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 worktree points at a missing directory} other{{count} worktrees point at missing directories}}'**
  String mntPrunable(int count);

  /// No description provided for @mntNoPrunable.
  ///
  /// In en, this message translates to:
  /// **'Nothing to prune.'**
  String get mntNoPrunable;

  /// No description provided for @mntPrune.
  ///
  /// In en, this message translates to:
  /// **'Prune…'**
  String get mntPrune;

  /// No description provided for @mntReflog.
  ///
  /// In en, this message translates to:
  /// **'Reflog'**
  String get mntReflog;

  /// No description provided for @mntReflogExpiry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{The next gc would not expire any reflog entries.} one{The next gc would expire 1 reflog entry.} other{The next gc would expire {count} reflog entries.}}'**
  String mntReflogExpiry(int count);

  /// No description provided for @mntHousekeeping.
  ///
  /// In en, this message translates to:
  /// **'Housekeeping'**
  String get mntHousekeeping;

  /// No description provided for @mntHousekeepingHint.
  ///
  /// In en, this message translates to:
  /// **'Repacks objects and removes unreachable ones git considers expired. Mergelio never runs this on its own.'**
  String get mntHousekeepingHint;

  /// No description provided for @mntRunGc.
  ///
  /// In en, this message translates to:
  /// **'Run gc'**
  String get mntRunGc;

  /// No description provided for @mntRunMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Run maintenance'**
  String get mntRunMaintenance;

  /// No description provided for @mntGcTitle.
  ///
  /// In en, this message translates to:
  /// **'Run git gc?'**
  String get mntGcTitle;

  /// No description provided for @mntGcBody.
  ///
  /// In en, this message translates to:
  /// **'git gc repacks the repository and deletes unreachable objects older than its expiry settings. It can take a while and can be cancelled from the status bar.'**
  String get mntGcBody;

  /// No description provided for @mntMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Run git maintenance?'**
  String get mntMaintenanceTitle;

  /// No description provided for @mntMaintenanceBody.
  ///
  /// In en, this message translates to:
  /// **'Runs the maintenance tasks this repository\'s config enables (gc when none are set). It can take a while and can be cancelled from the status bar.'**
  String get mntMaintenanceBody;

  /// No description provided for @mntRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get mntRun;

  /// No description provided for @mntSizeChange.
  ///
  /// In en, this message translates to:
  /// **'Git data: {before} → {after}'**
  String mntSizeChange(String before, String after);

  /// No description provided for @mntHeldByPrunable.
  ///
  /// In en, this message translates to:
  /// **'checked out in {path}, which no longer exists. Prune worktrees first.'**
  String mntHeldByPrunable(String path);

  /// No description provided for @mntShowCommit.
  ///
  /// In en, this message translates to:
  /// **'Show this commit in the graph'**
  String get mntShowCommit;

  /// No description provided for @bdSideBySide.
  ///
  /// In en, this message translates to:
  /// **'Side by side'**
  String get bdSideBySide;

  /// No description provided for @bdSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe'**
  String get bdSwipe;

  /// No description provided for @bdOnionSkin.
  ///
  /// In en, this message translates to:
  /// **'Onion skin'**
  String get bdOnionSkin;

  /// No description provided for @bdDifference.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get bdDifference;

  /// No description provided for @bdBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get bdBefore;

  /// No description provided for @bdAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get bdAfter;

  /// No description provided for @bdTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Too large to preview'**
  String get bdTooLarge;

  /// No description provided for @bdUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Preview unavailable'**
  String get bdUnavailable;

  /// No description provided for @bdNothingToShow.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show on either side'**
  String get bdNothingToShow;

  /// No description provided for @bdHexPreview.
  ///
  /// In en, this message translates to:
  /// **'First {count} bytes'**
  String bdHexPreview(int count);

  /// No description provided for @stTitle.
  ///
  /// In en, this message translates to:
  /// **'STASH'**
  String get stTitle;

  /// No description provided for @stBase.
  ///
  /// In en, this message translates to:
  /// **'Made on {sha}'**
  String stBase(String sha);

  /// No description provided for @stUntrackedFiles.
  ///
  /// In en, this message translates to:
  /// **'UNTRACKED FILES'**
  String get stUntrackedFiles;

  /// No description provided for @stNoChanges.
  ///
  /// In en, this message translates to:
  /// **'This stash holds no changes'**
  String get stNoChanges;

  /// No description provided for @stCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not read the stash'**
  String get stCouldNotRead;

  /// No description provided for @stRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get stRename;

  /// No description provided for @stRenameMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename…'**
  String get stRenameMenu;

  /// No description provided for @stRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename {ref}'**
  String stRenameTitle(String ref);

  /// No description provided for @stRenameLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get stRenameLabel;

  /// No description provided for @stBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch…'**
  String get stBranch;

  /// No description provided for @stBranchMenu.
  ///
  /// In en, this message translates to:
  /// **'Branch from stash…'**
  String get stBranchMenu;

  /// No description provided for @stBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch from {ref}'**
  String stBranchTitle(String ref);

  /// No description provided for @stBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'New branch name'**
  String get stBranchLabel;

  /// No description provided for @stBranchConfirm.
  ///
  /// In en, this message translates to:
  /// **'Create branch'**
  String get stBranchConfirm;

  /// No description provided for @stApplyFile.
  ///
  /// In en, this message translates to:
  /// **'Apply to working tree'**
  String get stApplyFile;

  /// No description provided for @stApplyHunk.
  ///
  /// In en, this message translates to:
  /// **'Apply hunk'**
  String get stApplyHunk;

  /// No description provided for @ropKeepIndex.
  ///
  /// In en, this message translates to:
  /// **'Keep staged changes in place'**
  String get ropKeepIndex;

  /// No description provided for @ropIncludeUntracked.
  ///
  /// In en, this message translates to:
  /// **'Include untracked files'**
  String get ropIncludeUntracked;

  /// No description provided for @ropStashFiles.
  ///
  /// In en, this message translates to:
  /// **'Files to stash'**
  String get ropStashFiles;

  /// No description provided for @ropNothingToStash.
  ///
  /// In en, this message translates to:
  /// **'Nothing to stash'**
  String get ropNothingToStash;

  /// No description provided for @rvTitle.
  ///
  /// In en, this message translates to:
  /// **'REVIEW'**
  String get rvTitle;

  /// No description provided for @rvPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Review branches'**
  String get rvPickTitle;

  /// No description provided for @rvBase.
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get rvBase;

  /// No description provided for @rvHead.
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get rvHead;

  /// No description provided for @rvSideHint.
  ///
  /// In en, this message translates to:
  /// **'Branch, tag, remote branch or commit'**
  String get rvSideHint;

  /// No description provided for @rvWorktreeNote.
  ///
  /// In en, this message translates to:
  /// **'A worktree is read at its last commit; its uncommitted edits are not part of the review.'**
  String get rvWorktreeNote;

  /// No description provided for @rvNotACommit.
  ///
  /// In en, this message translates to:
  /// **'\"{ref}\" is not a commit in this repository'**
  String rvNotACommit(String ref);

  /// No description provided for @rvOpen.
  ///
  /// In en, this message translates to:
  /// **'Open review'**
  String get rvOpen;

  /// No description provided for @rvSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap base and head'**
  String get rvSwap;

  /// No description provided for @rvModeThreeDot.
  ///
  /// In en, this message translates to:
  /// **'Since branch point'**
  String get rvModeThreeDot;

  /// No description provided for @rvModeTwoDot.
  ///
  /// In en, this message translates to:
  /// **'Tip to tip'**
  String get rvModeTwoDot;

  /// No description provided for @rvThreeDotCaption.
  ///
  /// In en, this message translates to:
  /// **'{range}: what {head} changed since it branched from {base}, as a pull request shows it.'**
  String rvThreeDotCaption(String range, String head, String base);

  /// No description provided for @rvTwoDotCaption.
  ///
  /// In en, this message translates to:
  /// **'{range}: every difference between the tips of {base} and {head}, including changes made only on {base}.'**
  String rvTwoDotCaption(String range, String base, String head);

  /// No description provided for @rvAheadBehind.
  ///
  /// In en, this message translates to:
  /// **'{head} is {ahead} ahead, {behind} behind {base}'**
  String rvAheadBehind(String head, int ahead, int behind, String base);

  /// No description provided for @rvFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String rvFileCount(int count);

  /// No description provided for @rvViewedCount.
  ///
  /// In en, this message translates to:
  /// **'{viewed} of {total} viewed'**
  String rvViewedCount(int viewed, int total);

  /// No description provided for @rvViewed.
  ///
  /// In en, this message translates to:
  /// **'Viewed'**
  String get rvViewed;

  /// No description provided for @rvCommits.
  ///
  /// In en, this message translates to:
  /// **'COMMITS ({count})'**
  String rvCommits(int count);

  /// No description provided for @rvCommitsTruncated.
  ///
  /// In en, this message translates to:
  /// **'Showing the newest {count}'**
  String rvCommitsTruncated(int count);

  /// No description provided for @rvNoCommits.
  ///
  /// In en, this message translates to:
  /// **'Head has no commits that base lacks'**
  String get rvNoCommits;

  /// No description provided for @rvFiles.
  ///
  /// In en, this message translates to:
  /// **'FILES'**
  String get rvFiles;

  /// No description provided for @rvNoMergeBase.
  ///
  /// In en, this message translates to:
  /// **'{base} and {head} share no history, so there is no branch point to read from. Tip to tip still shows how they differ.'**
  String rvNoMergeBase(String base, String head);

  /// No description provided for @rvUseTwoDot.
  ///
  /// In en, this message translates to:
  /// **'Show tip to tip'**
  String get rvUseTwoDot;

  /// No description provided for @rvNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No file changes'**
  String get rvNoChanges;

  /// No description provided for @rvCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not read the review'**
  String get rvCouldNotRead;

  /// No description provided for @rvCouldNotReadFile.
  ///
  /// In en, this message translates to:
  /// **'Could not read this file\'s diff'**
  String get rvCouldNotReadFile;

  /// No description provided for @rvCollapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse all'**
  String get rvCollapseAll;

  /// No description provided for @rvExpandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand all'**
  String get rvExpandAll;

  /// No description provided for @rvLargeDiff.
  ///
  /// In en, this message translates to:
  /// **'Large diff ({count} lines). Expand to show it.'**
  String rvLargeDiff(int count);

  /// No description provided for @rvBinary.
  ///
  /// In en, this message translates to:
  /// **'Binary or LFS file. Open it in the diff viewer to compare.'**
  String get rvBinary;

  /// No description provided for @rvNoContentChange.
  ///
  /// In en, this message translates to:
  /// **'Renamed without content changes'**
  String get rvNoContentChange;

  /// No description provided for @rvOpenInDiff.
  ///
  /// In en, this message translates to:
  /// **'Open in diff viewer'**
  String get rvOpenInDiff;

  /// No description provided for @rvPrDescription.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION'**
  String get rvPrDescription;

  /// No description provided for @rvPrNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description provided.'**
  String get rvPrNoDescription;

  /// No description provided for @rvPrChecksTitle.
  ///
  /// In en, this message translates to:
  /// **'CHECKS'**
  String get rvPrChecksTitle;

  /// No description provided for @ciRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh checks'**
  String get ciRefresh;

  /// No description provided for @ciShowLog.
  ///
  /// In en, this message translates to:
  /// **'Show log'**
  String get ciShowLog;

  /// No description provided for @ciLogLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get ciLogLive;

  /// No description provided for @ciLogNoOutput.
  ///
  /// In en, this message translates to:
  /// **'No output yet'**
  String get ciLogNoOutput;

  /// No description provided for @ciLogNeedsToken.
  ///
  /// In en, this message translates to:
  /// **'{forge} shows job logs only to a connected account. Connect in Preferences → Credentials.'**
  String ciLogNeedsToken(String forge);

  /// No description provided for @ciLogAfterFinish.
  ///
  /// In en, this message translates to:
  /// **'The log appears here once the job finishes.'**
  String get ciLogAfterFinish;

  /// No description provided for @ciLogTruncated.
  ///
  /// In en, this message translates to:
  /// **'Showing the end of a long log.'**
  String get ciLogTruncated;

  /// No description provided for @ciOpenFullLog.
  ///
  /// In en, this message translates to:
  /// **'Open full log'**
  String get ciOpenFullLog;

  /// No description provided for @cpBranchConflicts.
  ///
  /// In en, this message translates to:
  /// **'Merging into {into} would conflict in {count, plural, =1{1 file} other{{count} files}}'**
  String cpBranchConflicts(String into, int count);

  /// No description provided for @cpPullConflicts.
  ///
  /// In en, this message translates to:
  /// **'Pulling would conflict in {count, plural, =1{1 file} other{{count} files}}'**
  String cpPullConflicts(int count);

  /// No description provided for @cpReviewConflicts.
  ///
  /// In en, this message translates to:
  /// **'Merging into {target} would conflict in {count, plural, =1{1 file} other{{count} files}} (checked locally)'**
  String cpReviewConflicts(String target, int count);

  /// No description provided for @cpReviewClean.
  ///
  /// In en, this message translates to:
  /// **'Merges cleanly into {target} (checked locally)'**
  String cpReviewClean(String target);

  /// No description provided for @cpMoreFiles.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String cpMoreFiles(int count);

  /// No description provided for @ciBadgeFailed.
  ///
  /// In en, this message translates to:
  /// **'CI failed'**
  String get ciBadgeFailed;

  /// No description provided for @ciBadgePassed.
  ///
  /// In en, this message translates to:
  /// **'CI passed'**
  String get ciBadgePassed;

  /// No description provided for @ciBadgeRunning.
  ///
  /// In en, this message translates to:
  /// **'CI running'**
  String get ciBadgeRunning;

  /// No description provided for @ciBadgeMixed.
  ///
  /// In en, this message translates to:
  /// **'CI finished with mixed results'**
  String get ciBadgeMixed;

  /// No description provided for @ciStatusesRun.
  ///
  /// In en, this message translates to:
  /// **'Commit statuses'**
  String get ciStatusesRun;

  /// No description provided for @ciRerunJob.
  ///
  /// In en, this message translates to:
  /// **'Re-run job'**
  String get ciRerunJob;

  /// No description provided for @ciRerunJobDone.
  ///
  /// In en, this message translates to:
  /// **'Re-running {job}'**
  String ciRerunJobDone(String job);

  /// No description provided for @ciCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Could not open the page'**
  String get ciCouldNotOpen;

  /// No description provided for @rvPrChecks.
  ///
  /// In en, this message translates to:
  /// **'CHECKS ({count})'**
  String rvPrChecks(int count);

  /// No description provided for @rvPrNoChecks.
  ///
  /// In en, this message translates to:
  /// **'No checks reported for this commit'**
  String get rvPrNoChecks;

  /// No description provided for @rvPrHeadMoved.
  ///
  /// In en, this message translates to:
  /// **'The request has new commits since this review opened. Open it again to see them.'**
  String get rvPrHeadMoved;

  /// No description provided for @rvPrRetargeted.
  ///
  /// In en, this message translates to:
  /// **'The request now targets {now}; this review reads it against {was}. Open it again to compare with {now}.'**
  String rvPrRetargeted(String now, String was);

  /// No description provided for @rvPrNoForge.
  ///
  /// In en, this message translates to:
  /// **'Mergelio could not read this request: origin is no longer on a forge it recognises.'**
  String get rvPrNoForge;

  /// No description provided for @issueViewNoForge.
  ///
  /// In en, this message translates to:
  /// **'Mergelio could not read this issue: origin is no longer on a forge it recognises.'**
  String get issueViewNoForge;

  /// No description provided for @rvPrStateOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get rvPrStateOpen;

  /// No description provided for @rvPrStateDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get rvPrStateDraft;

  /// No description provided for @rvPrStateMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged'**
  String get rvPrStateMerged;

  /// No description provided for @rvPrStateClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get rvPrStateClosed;

  /// No description provided for @rvCheckQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get rvCheckQueued;

  /// No description provided for @rvCheckRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get rvCheckRunning;

  /// No description provided for @rvCheckSuccess.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get rvCheckSuccess;

  /// No description provided for @rvCheckFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get rvCheckFailure;

  /// No description provided for @rvCheckCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get rvCheckCancelled;

  /// No description provided for @rvCheckSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get rvCheckSkipped;

  /// No description provided for @rvCheckUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown state'**
  String get rvCheckUnknown;

  /// No description provided for @rvFileHistoryAtHead.
  ///
  /// In en, this message translates to:
  /// **'File history at head'**
  String get rvFileHistoryAtHead;

  /// No description provided for @rvBlameAtHead.
  ///
  /// In en, this message translates to:
  /// **'Blame at head'**
  String get rvBlameAtHead;

  /// No description provided for @rvExport.
  ///
  /// In en, this message translates to:
  /// **'Export patches'**
  String get rvExport;

  /// No description provided for @rvSavePatches.
  ///
  /// In en, this message translates to:
  /// **'Save as patch files…'**
  String get rvSavePatches;

  /// No description provided for @rvCopyPatch.
  ///
  /// In en, this message translates to:
  /// **'Copy as patch'**
  String get rvCopyPatch;

  /// No description provided for @rvPatchesSaved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Saved 1 patch to {dir}} other{Saved {count} patches to {dir}}}'**
  String rvPatchesSaved(int count, String dir);

  /// No description provided for @rvPatchCopied.
  ///
  /// In en, this message translates to:
  /// **'Patch copied'**
  String get rvPatchCopied;

  /// No description provided for @rvExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export patches'**
  String get rvExportFailed;

  /// No description provided for @rvOpenPr.
  ///
  /// In en, this message translates to:
  /// **'Open pull request'**
  String get rvOpenPr;

  /// No description provided for @rvOpenMr.
  ///
  /// In en, this message translates to:
  /// **'Open merge request'**
  String get rvOpenMr;

  /// No description provided for @rvKindBranch.
  ///
  /// In en, this message translates to:
  /// **'branch'**
  String get rvKindBranch;

  /// No description provided for @rvKindRemote.
  ///
  /// In en, this message translates to:
  /// **'remote'**
  String get rvKindRemote;

  /// No description provided for @rvKindTag.
  ///
  /// In en, this message translates to:
  /// **'tag'**
  String get rvKindTag;

  /// No description provided for @rvKindWorktree.
  ///
  /// In en, this message translates to:
  /// **'worktree'**
  String get rvKindWorktree;

  /// No description provided for @rvReviewAgainstCurrent.
  ///
  /// In en, this message translates to:
  /// **'Review against current'**
  String get rvReviewAgainstCurrent;

  /// No description provided for @rvPaletteReview.
  ///
  /// In en, this message translates to:
  /// **'Review branches…'**
  String get rvPaletteReview;

  /// No description provided for @rvNoOpenPr.
  ///
  /// In en, this message translates to:
  /// **'No single open pull request for {branch}'**
  String rvNoOpenPr(String branch);

  /// No description provided for @rvNoOpenMr.
  ///
  /// In en, this message translates to:
  /// **'No single open merge request for {branch}'**
  String rvNoOpenMr(String branch);

  /// No description provided for @rvPrLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not look up the pull request'**
  String get rvPrLookupFailed;

  /// No description provided for @rvMrLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not look up the merge request'**
  String get rvMrLookupFailed;

  /// No description provided for @sigGood.
  ///
  /// In en, this message translates to:
  /// **'Verified signature'**
  String get sigGood;

  /// No description provided for @sigUntrusted.
  ///
  /// In en, this message translates to:
  /// **'Valid, untrusted key'**
  String get sigUntrusted;

  /// No description provided for @sigExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired signature'**
  String get sigExpired;

  /// No description provided for @sigExpiredKey.
  ///
  /// In en, this message translates to:
  /// **'Expired key'**
  String get sigExpiredKey;

  /// No description provided for @sigRevoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked key'**
  String get sigRevoked;

  /// No description provided for @sigBad.
  ///
  /// In en, this message translates to:
  /// **'Bad signature'**
  String get sigBad;

  /// No description provided for @sigUnverifiable.
  ///
  /// In en, this message translates to:
  /// **'Cannot verify signature'**
  String get sigUnverifiable;

  /// No description provided for @sigNone.
  ///
  /// In en, this message translates to:
  /// **'Not signed'**
  String get sigNone;

  /// No description provided for @sigShowDetails.
  ///
  /// In en, this message translates to:
  /// **'Show signature details'**
  String get sigShowDetails;

  /// No description provided for @sigHideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide signature details'**
  String get sigHideDetails;

  /// No description provided for @sigSigner.
  ///
  /// In en, this message translates to:
  /// **'Signer'**
  String get sigSigner;

  /// No description provided for @sigKey.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get sigKey;

  /// No description provided for @sigFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get sigFingerprint;

  /// No description provided for @sigPrimaryKey.
  ///
  /// In en, this message translates to:
  /// **'Primary key'**
  String get sigPrimaryKey;

  /// No description provided for @sigTrust.
  ///
  /// In en, this message translates to:
  /// **'Trust'**
  String get sigTrust;

  /// No description provided for @sigFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get sigFormat;

  /// No description provided for @sigUnknownSigner.
  ///
  /// In en, this message translates to:
  /// **'Unknown signer'**
  String get sigUnknownSigner;

  /// No description provided for @sigHintNoAllowedSigners.
  ///
  /// In en, this message translates to:
  /// **'The signature matches the key, but git names an SSH signer only when gpg.ssh.allowedSignersFile is set.'**
  String get sigHintNoAllowedSigners;

  /// No description provided for @sigHintKeyNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This SSH key is not listed in the allowed signers file ({path}).'**
  String sigHintKeyNotAllowed(String path);

  /// No description provided for @sigHintMissingKey.
  ///
  /// In en, this message translates to:
  /// **'The signer\'s public key is not available on this machine, so the signature could not be checked.'**
  String get sigHintMissingKey;

  /// No description provided for @sigTag.
  ///
  /// In en, this message translates to:
  /// **'Tag {name}'**
  String sigTag(String name);

  /// No description provided for @sigPaletteAudit.
  ///
  /// In en, this message translates to:
  /// **'Check signatures…'**
  String get sigPaletteAudit;

  /// No description provided for @sigAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Signature check'**
  String get sigAuditTitle;

  /// No description provided for @sigAuditBase.
  ///
  /// In en, this message translates to:
  /// **'Since'**
  String get sigAuditBase;

  /// No description provided for @sigAuditBaseHint.
  ///
  /// In en, this message translates to:
  /// **'branch, tag or commit'**
  String get sigAuditBaseHint;

  /// No description provided for @sigAuditRun.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get sigAuditRun;

  /// No description provided for @sigAuditRange.
  ///
  /// In en, this message translates to:
  /// **'Checks {range}: commits reachable from HEAD but not from the base.'**
  String sigAuditRange(String range);

  /// No description provided for @sigAuditAllVerified.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{The commit has a verified signature} other{All {count} commits have a verified signature}}'**
  String sigAuditAllVerified(int count);

  /// No description provided for @sigAuditSummary.
  ///
  /// In en, this message translates to:
  /// **'{unverified, plural, one{{unverified} commit of {count} lacks a verified signature} other{{unverified} commits of {count} lack a verified signature}}'**
  String sigAuditSummary(int count, int unverified);

  /// No description provided for @sigAuditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No commits in this range'**
  String get sigAuditEmpty;

  /// No description provided for @sigAuditTruncated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Only the latest commit was checked.} other{Only the latest {count} commits were checked.}}'**
  String sigAuditTruncated(int count);

  /// No description provided for @sigAuditFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check signatures'**
  String get sigAuditFailed;

  /// No description provided for @sigHintSignersUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The allowed signers file ({path}) could not be opened, so git cannot name the signer.'**
  String sigHintSignersUnreadable(String path);

  /// No description provided for @sigHintVerifierMissing.
  ///
  /// In en, this message translates to:
  /// **'git could not start {program}, so nothing was checked. Install it or point git at it (gpg.program, gpg.ssh.program).'**
  String sigHintVerifierMissing(String program);

  /// No description provided for @sigMoreTags.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Verify 1 more tag} other{Verify {count} more tags}}'**
  String sigMoreTags(int count);

  /// No description provided for @sigHintSshUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'git verifies SSH signatures only when gpg.ssh.allowedSignersFile points at an allowed signers file. Set it to check SSH-signed commits.'**
  String get sigHintSshUnconfigured;

  /// No description provided for @hkTitle.
  ///
  /// In en, this message translates to:
  /// **'Git hooks'**
  String get hkTitle;

  /// No description provided for @hkPaletteOpen.
  ///
  /// In en, this message translates to:
  /// **'Git hooks…'**
  String get hkPaletteOpen;

  /// No description provided for @hkDir.
  ///
  /// In en, this message translates to:
  /// **'Hooks directory'**
  String get hkDir;

  /// No description provided for @hkCustomPath.
  ///
  /// In en, this message translates to:
  /// **'Set by core.hooksPath: {path}'**
  String hkCustomPath(String path);

  /// No description provided for @hkManaged.
  ///
  /// In en, this message translates to:
  /// **'Managed by {tool} — it may overwrite changes made here when it reinstalls its hooks.'**
  String hkManaged(String tool);

  /// No description provided for @hkEmpty.
  ///
  /// In en, this message translates to:
  /// **'No hooks in this repository.'**
  String get hkEmpty;

  /// No description provided for @hkStateActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get hkStateActive;

  /// No description provided for @hkStateDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get hkStateDisabled;

  /// No description provided for @hkStateSample.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get hkStateSample;

  /// No description provided for @hkEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get hkEdit;

  /// No description provided for @hkUseSample.
  ///
  /// In en, this message translates to:
  /// **'Use sample'**
  String get hkUseSample;

  /// No description provided for @hkEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable — git runs this hook'**
  String get hkEnable;

  /// No description provided for @hkDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable — git skips this hook'**
  String get hkDisable;

  /// No description provided for @hkEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit the {hook} hook'**
  String hkEditorTitle(String hook);

  /// No description provided for @hkSkipHooks.
  ///
  /// In en, this message translates to:
  /// **'Skip hooks'**
  String get hkSkipHooks;

  /// No description provided for @hkSkipArmed.
  ///
  /// In en, this message translates to:
  /// **'Next commit skips hooks (--no-verify)'**
  String get hkSkipArmed;

  /// No description provided for @hkSkipDisarm.
  ///
  /// In en, this message translates to:
  /// **'Run hooks again'**
  String get hkSkipDisarm;

  /// No description provided for @hkRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'The {hook} hook rejected the commit'**
  String hkRejectedTitle(String hook);

  /// No description provided for @hkOutputFrom.
  ///
  /// In en, this message translates to:
  /// **'Output from {hook}'**
  String hkOutputFrom(String hook);

  /// No description provided for @hkNoOutput.
  ///
  /// In en, this message translates to:
  /// **'The hook printed nothing.'**
  String get hkNoOutput;

  /// No description provided for @hkMessageKept.
  ///
  /// In en, this message translates to:
  /// **'Your message was kept.'**
  String get hkMessageKept;

  /// No description provided for @hkManage.
  ///
  /// In en, this message translates to:
  /// **'Manage hooks…'**
  String get hkManage;

  /// No description provided for @hkSkipNext.
  ///
  /// In en, this message translates to:
  /// **'Skip hooks for next commit'**
  String get hkSkipNext;

  /// No description provided for @hkLinkedNoToggle.
  ///
  /// In en, this message translates to:
  /// **'Linked to a file elsewhere — change its mode there, so the change is not made behind your back.'**
  String get hkLinkedNoToggle;

  /// No description provided for @hkChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the {hook} hook'**
  String hkChangeFailed(String hook);

  /// No description provided for @hkFailNotFound.
  ///
  /// In en, this message translates to:
  /// **'The hook file is not there any more.'**
  String get hkFailNotFound;

  /// No description provided for @hkFailExists.
  ///
  /// In en, this message translates to:
  /// **'A hook with this name already exists.'**
  String get hkFailExists;

  /// No description provided for @hkFailOutside.
  ///
  /// In en, this message translates to:
  /// **'The hook links to a file outside the repository, so it is not changed from here.'**
  String get hkFailOutside;

  /// No description provided for @hkFailLinked.
  ///
  /// In en, this message translates to:
  /// **'The hook links to a file elsewhere; change that file\'s mode instead.'**
  String get hkFailLinked;

  /// No description provided for @hkRewordSkip.
  ///
  /// In en, this message translates to:
  /// **'Reword without hooks'**
  String get hkRewordSkip;

  /// No description provided for @dashTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashTitle;

  /// No description provided for @dashToolbarTooltip.
  ///
  /// In en, this message translates to:
  /// **'Every repository in this group at a glance (⌘⇧D)'**
  String get dashToolbarTooltip;

  /// No description provided for @dashRepoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 repository} other{{count} repositories}}'**
  String dashRepoCount(int count);

  /// No description provided for @dashFetchAll.
  ///
  /// In en, this message translates to:
  /// **'Fetch all'**
  String get dashFetchAll;

  /// No description provided for @dashFetchAllTooltip.
  ///
  /// In en, this message translates to:
  /// **'Fetch every repository in this group, a few at a time'**
  String get dashFetchAllTooltip;

  /// No description provided for @dashPullAll.
  ///
  /// In en, this message translates to:
  /// **'Pull fast-forwardable'**
  String get dashPullAll;

  /// No description provided for @dashPullAllTooltip.
  ///
  /// In en, this message translates to:
  /// **'Fast-forward each clean branch that is only behind its upstream. Nothing is merged or committed; the rest are listed with the reason.'**
  String get dashPullAllTooltip;

  /// No description provided for @dashRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get dashRefresh;

  /// No description provided for @dashEmpty.
  ///
  /// In en, this message translates to:
  /// **'No repositories in this group.'**
  String get dashEmpty;

  /// No description provided for @dashDetached.
  ///
  /// In en, this message translates to:
  /// **'detached HEAD'**
  String get dashDetached;

  /// No description provided for @dashUnborn.
  ///
  /// In en, this message translates to:
  /// **'no commits yet'**
  String get dashUnborn;

  /// No description provided for @dashNoUpstream.
  ///
  /// In en, this message translates to:
  /// **'no upstream'**
  String get dashNoUpstream;

  /// No description provided for @dashUpstreamGone.
  ///
  /// In en, this message translates to:
  /// **'upstream gone'**
  String get dashUpstreamGone;

  /// No description provided for @dashUpstreamGoneTooltip.
  ///
  /// In en, this message translates to:
  /// **'{upstream} no longer exists on the remote'**
  String dashUpstreamGoneTooltip(String upstream);

  /// No description provided for @dashAheadBehindTooltip.
  ///
  /// In en, this message translates to:
  /// **'{ahead} ahead, {behind} behind {upstream}'**
  String dashAheadBehindTooltip(int ahead, int behind, String upstream);

  /// No description provided for @dashChanged.
  ///
  /// In en, this message translates to:
  /// **'{count} changed'**
  String dashChanged(int count);

  /// No description provided for @dashConflicted.
  ///
  /// In en, this message translates to:
  /// **'{count} conflicted'**
  String dashConflicted(int count);

  /// No description provided for @dashUntracked.
  ///
  /// In en, this message translates to:
  /// **'{count} untracked'**
  String dashUntracked(int count);

  /// No description provided for @dashStashes.
  ///
  /// In en, this message translates to:
  /// **'{count} stashed'**
  String dashStashes(int count);

  /// No description provided for @dashClean.
  ///
  /// In en, this message translates to:
  /// **'clean'**
  String get dashClean;

  /// No description provided for @dashFetchedAgo.
  ///
  /// In en, this message translates to:
  /// **'fetched {age}'**
  String dashFetchedAgo(String age);

  /// No description provided for @dashNeverFetched.
  ///
  /// In en, this message translates to:
  /// **'never fetched'**
  String get dashNeverFetched;

  /// No description provided for @dashUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read this repository'**
  String get dashUnreadable;

  /// No description provided for @dashOpMerge.
  ///
  /// In en, this message translates to:
  /// **'merging'**
  String get dashOpMerge;

  /// No description provided for @dashOpRebase.
  ///
  /// In en, this message translates to:
  /// **'rebasing'**
  String get dashOpRebase;

  /// No description provided for @dashOpAm.
  ///
  /// In en, this message translates to:
  /// **'applying patches'**
  String get dashOpAm;

  /// No description provided for @dashOpCherryPick.
  ///
  /// In en, this message translates to:
  /// **'cherry-picking'**
  String get dashOpCherryPick;

  /// No description provided for @dashOpRevert.
  ///
  /// In en, this message translates to:
  /// **'reverting'**
  String get dashOpRevert;

  /// No description provided for @dashOpBisect.
  ///
  /// In en, this message translates to:
  /// **'bisecting'**
  String get dashOpBisect;

  /// No description provided for @dashRunQueued.
  ///
  /// In en, this message translates to:
  /// **'queued'**
  String get dashRunQueued;

  /// No description provided for @dashRunFetched.
  ///
  /// In en, this message translates to:
  /// **'fetched'**
  String get dashRunFetched;

  /// No description provided for @dashRunPulled.
  ///
  /// In en, this message translates to:
  /// **'pulled'**
  String get dashRunPulled;

  /// No description provided for @dashRunFailed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get dashRunFailed;

  /// No description provided for @dashRunCancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled'**
  String get dashRunCancelled;

  /// No description provided for @dashSkipNoRemote.
  ///
  /// In en, this message translates to:
  /// **'skipped: no remote'**
  String get dashSkipNoRemote;

  /// No description provided for @dashSkipUnreadable.
  ///
  /// In en, this message translates to:
  /// **'skipped: could not read'**
  String get dashSkipUnreadable;

  /// No description provided for @dashSkipOperation.
  ///
  /// In en, this message translates to:
  /// **'skipped: operation in progress'**
  String get dashSkipOperation;

  /// No description provided for @dashSkipDetached.
  ///
  /// In en, this message translates to:
  /// **'skipped: detached HEAD'**
  String get dashSkipDetached;

  /// No description provided for @dashSkipNoUpstream.
  ///
  /// In en, this message translates to:
  /// **'skipped: no upstream'**
  String get dashSkipNoUpstream;

  /// No description provided for @dashSkipUpstreamGone.
  ///
  /// In en, this message translates to:
  /// **'skipped: upstream gone'**
  String get dashSkipUpstreamGone;

  /// No description provided for @dashSkipDirty.
  ///
  /// In en, this message translates to:
  /// **'skipped: uncommitted changes'**
  String get dashSkipDirty;

  /// No description provided for @dashSkipDiverged.
  ///
  /// In en, this message translates to:
  /// **'skipped: diverged, needs a merge or rebase'**
  String get dashSkipDiverged;

  /// No description provided for @dashSkipUpToDate.
  ///
  /// In en, this message translates to:
  /// **'skipped: up to date'**
  String get dashSkipUpToDate;

  /// No description provided for @dashFetchBusy.
  ///
  /// In en, this message translates to:
  /// **'Fetching all repositories'**
  String get dashFetchBusy;

  /// No description provided for @dashPullBusy.
  ///
  /// In en, this message translates to:
  /// **'Pulling fast-forwardable repositories'**
  String get dashPullBusy;

  /// No description provided for @dashFetchDone.
  ///
  /// In en, this message translates to:
  /// **'Fetch all finished'**
  String get dashFetchDone;

  /// No description provided for @dashPullDone.
  ///
  /// In en, this message translates to:
  /// **'Pull finished'**
  String get dashPullDone;

  /// No description provided for @dashBatchSummary.
  ///
  /// In en, this message translates to:
  /// **'{done} done, {failed} failed, {skipped} skipped, {cancelled} cancelled'**
  String dashBatchSummary(int done, int failed, int skipped, int cancelled);

  /// No description provided for @dashPaletteOpen.
  ///
  /// In en, this message translates to:
  /// **'Open dashboard'**
  String get dashPaletteOpen;

  /// No description provided for @dashPaletteGoTo.
  ///
  /// In en, this message translates to:
  /// **'Go to {name}'**
  String dashPaletteGoTo(String name);

  /// No description provided for @wtpSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String wtpSelectedCount(int count);

  /// No description provided for @wtpStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get wtpStage;

  /// No description provided for @wtpUnstage.
  ///
  /// In en, this message translates to:
  /// **'Unstage'**
  String get wtpUnstage;

  /// No description provided for @wtpStageSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Stage {count} file} other{Stage {count} files}}'**
  String wtpStageSelected(int count);

  /// No description provided for @wtpUnstageSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Unstage {count} file} other{Unstage {count} files}}'**
  String wtpUnstageSelected(int count);

  /// No description provided for @wtpDiscardSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Discard {count} file…} other{Discard {count} files…}}'**
  String wtpDiscardSelected(int count);

  /// No description provided for @wtpStashSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Stash {count} file…} other{Stash {count} files…}}'**
  String wtpStashSelected(int count);

  /// No description provided for @wtpClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get wtpClearSelection;

  /// No description provided for @wtpDiscardSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Discard changes to {count} file?} other{Discard changes to {count} files?}}'**
  String wtpDiscardSelectedTitle(int count);

  /// No description provided for @wtpDiscardSelectedBody.
  ///
  /// In en, this message translates to:
  /// **'Tracked files go back to their committed state, dropping staged and unstaged changes; untracked files are deleted. You can undo it.'**
  String get wtpDiscardSelectedBody;

  /// No description provided for @wtpStageFolder.
  ///
  /// In en, this message translates to:
  /// **'Stage folder'**
  String get wtpStageFolder;

  /// No description provided for @wtpUnstageFolder.
  ///
  /// In en, this message translates to:
  /// **'Unstage folder'**
  String get wtpUnstageFolder;

  /// No description provided for @wtpIgnore.
  ///
  /// In en, this message translates to:
  /// **'Ignore…'**
  String get wtpIgnore;

  /// No description provided for @ignTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an ignore rule'**
  String get ignTitle;

  /// No description provided for @ignWhat.
  ///
  /// In en, this message translates to:
  /// **'What to ignore'**
  String get ignWhat;

  /// No description provided for @ignScopeFile.
  ///
  /// In en, this message translates to:
  /// **'This file'**
  String get ignScopeFile;

  /// No description provided for @ignScopeExtension.
  ///
  /// In en, this message translates to:
  /// **'Every {ext} file'**
  String ignScopeExtension(String ext);

  /// No description provided for @ignScopeFolder.
  ///
  /// In en, this message translates to:
  /// **'The whole folder'**
  String get ignScopeFolder;

  /// No description provided for @ignWhere.
  ///
  /// In en, this message translates to:
  /// **'Write the rule to'**
  String get ignWhere;

  /// No description provided for @ignTargetRoot.
  ///
  /// In en, this message translates to:
  /// **'.gitignore at the repository root'**
  String get ignTargetRoot;

  /// No description provided for @ignTargetNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest .gitignore ({path})'**
  String ignTargetNearest(String path);

  /// No description provided for @ignTargetExclude.
  ///
  /// In en, this message translates to:
  /// **'.git/info/exclude'**
  String get ignTargetExclude;

  /// No description provided for @ignTargetExcludeHint.
  ///
  /// In en, this message translates to:
  /// **'Only this clone; never committed'**
  String get ignTargetExcludeHint;

  /// No description provided for @ignAdd.
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get ignAdd;

  /// No description provided for @apcPaletteOpen.
  ///
  /// In en, this message translates to:
  /// **'Apply patch…'**
  String get apcPaletteOpen;

  /// No description provided for @apcTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply patch'**
  String get apcTitle;

  /// No description provided for @apcPickPatch.
  ///
  /// In en, this message translates to:
  /// **'Patch or mailbox'**
  String get apcPickPatch;

  /// No description provided for @apcMessages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 message} other{{count} messages}}'**
  String apcMessages(int count);

  /// No description provided for @apcNoCommitNotice.
  ///
  /// In en, this message translates to:
  /// **'Commit messages and authors in this file are not applied. The changes are left for you to review and commit.'**
  String get apcNoCommitNotice;

  /// No description provided for @apcFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 file} other{{count} files}}'**
  String apcFiles(int count);

  /// No description provided for @apcBinary.
  ///
  /// In en, this message translates to:
  /// **'bin'**
  String get apcBinary;

  /// No description provided for @apcHow.
  ///
  /// In en, this message translates to:
  /// **'How to apply'**
  String get apcHow;

  /// No description provided for @apcModeWorktree.
  ///
  /// In en, this message translates to:
  /// **'Apply to working tree'**
  String get apcModeWorktree;

  /// No description provided for @apcModeWorktreeHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing is staged'**
  String get apcModeWorktreeHint;

  /// No description provided for @apcModeStage.
  ///
  /// In en, this message translates to:
  /// **'Apply and stage'**
  String get apcModeStage;

  /// No description provided for @apcModeStageHint.
  ///
  /// In en, this message translates to:
  /// **'Changes land in the index too'**
  String get apcModeStageHint;

  /// No description provided for @apcModeThreeWay.
  ///
  /// In en, this message translates to:
  /// **'3-way merge'**
  String get apcModeThreeWay;

  /// No description provided for @apcModeThreeWayClean.
  ///
  /// In en, this message translates to:
  /// **'The patch no longer fits directly; a 3-way merge applies it cleanly'**
  String get apcModeThreeWayClean;

  /// No description provided for @apcModeThreeWayConflicts.
  ///
  /// In en, this message translates to:
  /// **'The patch no longer fits; a 3-way merge will leave conflicts to resolve'**
  String get apcModeThreeWayConflicts;

  /// No description provided for @apcCannotApply.
  ///
  /// In en, this message translates to:
  /// **'This patch does not apply to the working tree.'**
  String get apcCannotApply;

  /// No description provided for @apcApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apcApply;

  /// No description provided for @apcTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Patch file is too large'**
  String get apcTooLarge;

  /// No description provided for @apcReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the patch file'**
  String get apcReadFailed;

  /// No description provided for @apcAllFiles.
  ///
  /// In en, this message translates to:
  /// **'All files'**
  String get apcAllFiles;

  /// No description provided for @apcNotAPatch.
  ///
  /// In en, this message translates to:
  /// **'Not a patch file'**
  String get apcNotAPatch;

  /// No description provided for @apcApplied.
  ///
  /// In en, this message translates to:
  /// **'Patch applied'**
  String get apcApplied;

  /// No description provided for @apcAppliedStaged.
  ///
  /// In en, this message translates to:
  /// **'Patch applied and staged'**
  String get apcAppliedStaged;

  /// No description provided for @apcConflicts.
  ///
  /// In en, this message translates to:
  /// **'Patch applied with conflicts'**
  String get apcConflicts;

  /// No description provided for @apcConflictsHint.
  ///
  /// In en, this message translates to:
  /// **'Resolve the conflicted files, then commit.'**
  String get apcConflictsHint;

  /// No description provided for @apcApplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not apply the patch'**
  String get apcApplyFailed;

  /// No description provided for @pickSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} commit selected} other{{count} commits selected}}'**
  String pickSelected(int count);

  /// No description provided for @pickCherryPick.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick'**
  String get pickCherryPick;

  /// No description provided for @pickNoCommit.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick without committing'**
  String get pickNoCommit;

  /// No description provided for @pickClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get pickClear;

  /// No description provided for @pickMenuCherryPick.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Cherry-pick {count} commit} other{Cherry-pick {count} commits}}'**
  String pickMenuCherryPick(int count);

  /// No description provided for @pickMenuNoCommit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Cherry-pick {count} commit without committing} other{Cherry-pick {count} commits without committing}}'**
  String pickMenuNoCommit(int count);

  /// No description provided for @pickMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge commits can\'t be picked together'**
  String get pickMergeTitle;

  /// No description provided for @pickMergeBody.
  ///
  /// In en, this message translates to:
  /// **'{sha} is a merge. Cherry-pick it on its own to choose which parent to replay it against.'**
  String pickMergeBody(String sha);

  /// No description provided for @boOptions.
  ///
  /// In en, this message translates to:
  /// **'Blame options'**
  String get boOptions;

  /// No description provided for @boIgnoreWhitespace.
  ///
  /// In en, this message translates to:
  /// **'Ignore whitespace'**
  String get boIgnoreWhitespace;

  /// No description provided for @boMovesOff.
  ///
  /// In en, this message translates to:
  /// **'Don\'t follow moved lines'**
  String get boMovesOff;

  /// No description provided for @boMovesWithinFile.
  ///
  /// In en, this message translates to:
  /// **'Follow lines moved within the file'**
  String get boMovesWithinFile;

  /// No description provided for @boMovesAcrossFiles.
  ///
  /// In en, this message translates to:
  /// **'Follow lines moved from other files'**
  String get boMovesAcrossFiles;

  /// No description provided for @boSkipRevs.
  ///
  /// In en, this message translates to:
  /// **'Skip revisions listed in {file}'**
  String boSkipRevs(String file);

  /// No description provided for @boRevsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Can\'t use {file}: bad line «{line}»'**
  String boRevsInvalid(String file, String line);

  /// No description provided for @boRevsUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t read {file}'**
  String boRevsUnreadable(String file);

  /// No description provided for @cloOptions.
  ///
  /// In en, this message translates to:
  /// **'Clone options'**
  String get cloOptions;

  /// No description provided for @cloShallow.
  ///
  /// In en, this message translates to:
  /// **'Shallow clone'**
  String get cloShallow;

  /// No description provided for @cloDepth.
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get cloDepth;

  /// No description provided for @cloBlobless.
  ///
  /// In en, this message translates to:
  /// **'Blobless: fetch file contents on demand'**
  String get cloBlobless;

  /// No description provided for @cloBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get cloBranch;

  /// No description provided for @cloBranchHint.
  ///
  /// In en, this message translates to:
  /// **'remote default'**
  String get cloBranchHint;

  /// No description provided for @cloSingleBranch.
  ///
  /// In en, this message translates to:
  /// **'Only this branch'**
  String get cloSingleBranch;

  /// No description provided for @cloSubmodules.
  ///
  /// In en, this message translates to:
  /// **'Include submodules'**
  String get cloSubmodules;

  /// No description provided for @cloBadDepth.
  ///
  /// In en, this message translates to:
  /// **'Depth must be a positive number'**
  String get cloBadDepth;

  /// No description provided for @cloBadBranch.
  ///
  /// In en, this message translates to:
  /// **'Not a valid branch name'**
  String get cloBadBranch;

  /// No description provided for @cloShallowBadge.
  ///
  /// In en, this message translates to:
  /// **'Shallow'**
  String get cloShallowBadge;

  /// No description provided for @cloShallowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shallow clone: only recent history is here. Click to fetch the full history.'**
  String get cloShallowTooltip;

  /// No description provided for @rnTabTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get rnTabTitle;

  /// No description provided for @rnCloseTab.
  ///
  /// In en, this message translates to:
  /// **'Close release notes'**
  String get rnCloseTab;

  /// No description provided for @rnEmpty.
  ///
  /// In en, this message translates to:
  /// **'No release notes for this version.'**
  String get rnEmpty;

  /// No description provided for @rnVersionHeading.
  ///
  /// In en, this message translates to:
  /// **'Mergelio {version}'**
  String rnVersionHeading(String version);

  /// No description provided for @actBusy.
  ///
  /// In en, this message translates to:
  /// **'An operation is already running'**
  String get actBusy;

  /// No description provided for @actComplete.
  ///
  /// In en, this message translates to:
  /// **'{label} complete'**
  String actComplete(String label);

  /// No description provided for @actCancelled.
  ///
  /// In en, this message translates to:
  /// **'{label} cancelled'**
  String actCancelled(String label);

  /// No description provided for @actFailed.
  ///
  /// In en, this message translates to:
  /// **'{label} failed'**
  String actFailed(String label);

  /// No description provided for @actUnexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error'**
  String get actUnexpectedError;

  /// No description provided for @actHookStopped.
  ///
  /// In en, this message translates to:
  /// **'The {hook} hook stopped {label}'**
  String actHookStopped(String hook, String label);

  /// No description provided for @actFetch.
  ///
  /// In en, this message translates to:
  /// **'Fetch'**
  String get actFetch;

  /// No description provided for @actFetchFullHistory.
  ///
  /// In en, this message translates to:
  /// **'Fetch full history'**
  String get actFetchFullHistory;

  /// No description provided for @actPruneRemote.
  ///
  /// In en, this message translates to:
  /// **'Prune {remote}'**
  String actPruneRemote(String remote);

  /// No description provided for @actPull.
  ///
  /// In en, this message translates to:
  /// **'Pull'**
  String get actPull;

  /// No description provided for @actPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get actPush;

  /// No description provided for @actForcePush.
  ///
  /// In en, this message translates to:
  /// **'Force push'**
  String get actForcePush;

  /// No description provided for @actAddRemote.
  ///
  /// In en, this message translates to:
  /// **'Add remote {name}'**
  String actAddRemote(String name);

  /// No description provided for @actRemoveRemote.
  ///
  /// In en, this message translates to:
  /// **'Remove remote {name}'**
  String actRemoveRemote(String name);

  /// No description provided for @actEditRemote.
  ///
  /// In en, this message translates to:
  /// **'Edit remote {name}'**
  String actEditRemote(String name);

  /// No description provided for @actLfsNoRemote.
  ///
  /// In en, this message translates to:
  /// **'This repository has no remote to download LFS files from.'**
  String get actLfsNoRemote;

  /// No description provided for @actLfsPull.
  ///
  /// In en, this message translates to:
  /// **'Pull LFS files'**
  String get actLfsPull;

  /// No description provided for @actLfsFetchAll.
  ///
  /// In en, this message translates to:
  /// **'Fetch all LFS objects'**
  String get actLfsFetchAll;

  /// No description provided for @actLfsDownload.
  ///
  /// In en, this message translates to:
  /// **'Download {file}'**
  String actLfsDownload(String file);

  /// No description provided for @actLfsPrunePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview LFS prune'**
  String get actLfsPrunePreview;

  /// No description provided for @actLfsPrune.
  ///
  /// In en, this message translates to:
  /// **'Prune LFS objects'**
  String get actLfsPrune;

  /// No description provided for @actLfsTrack.
  ///
  /// In en, this message translates to:
  /// **'Track {pattern}'**
  String actLfsTrack(String pattern);

  /// No description provided for @actLfsUntrack.
  ///
  /// In en, this message translates to:
  /// **'Stop tracking {pattern}'**
  String actLfsUntrack(String pattern);

  /// No description provided for @actOutsideRepo.
  ///
  /// In en, this message translates to:
  /// **'{source} is outside the repository'**
  String actOutsideRepo(String source);

  /// No description provided for @actPatternNotRemoved.
  ///
  /// In en, this message translates to:
  /// **'{pattern} could not be removed from {source}'**
  String actPatternNotRemoved(String pattern, String source);

  /// No description provided for @actLfsConvert.
  ///
  /// In en, this message translates to:
  /// **'Convert files to LFS'**
  String get actLfsConvert;

  /// No description provided for @actLfsInstallHooks.
  ///
  /// In en, this message translates to:
  /// **'Install LFS hooks'**
  String get actLfsInstallHooks;

  /// No description provided for @actLfsLock.
  ///
  /// In en, this message translates to:
  /// **'Lock {path}'**
  String actLfsLock(String path);

  /// No description provided for @actLfsUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock {path}'**
  String actLfsUnlock(String path);

  /// No description provided for @actLfsForceUnlock.
  ///
  /// In en, this message translates to:
  /// **'Force unlock {path}'**
  String actLfsForceUnlock(String path);

  /// No description provided for @actSubmoduleUpdateAll.
  ///
  /// In en, this message translates to:
  /// **'Update submodules'**
  String get actSubmoduleUpdateAll;

  /// No description provided for @actSubmoduleUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update {path}'**
  String actSubmoduleUpdate(String path);

  /// No description provided for @actSubmoduleUpdateRemote.
  ///
  /// In en, this message translates to:
  /// **'Update {path} to remote'**
  String actSubmoduleUpdateRemote(String path);

  /// No description provided for @actSubmoduleAdd.
  ///
  /// In en, this message translates to:
  /// **'Add submodule'**
  String get actSubmoduleAdd;

  /// No description provided for @actSubmoduleSync.
  ///
  /// In en, this message translates to:
  /// **'Sync submodules'**
  String get actSubmoduleSync;

  /// No description provided for @actSubmoduleDeinit.
  ///
  /// In en, this message translates to:
  /// **'Deinit {path}'**
  String actSubmoduleDeinit(String path);

  /// No description provided for @actSubmoduleRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {path}'**
  String actSubmoduleRemove(String path);

  /// No description provided for @actBisectRunning.
  ///
  /// In en, this message translates to:
  /// **'A bisect run is in progress'**
  String get actBisectRunning;

  /// No description provided for @actApplyPatch.
  ///
  /// In en, this message translates to:
  /// **'Apply patch'**
  String get actApplyPatch;

  /// No description provided for @actApplyStagePatch.
  ///
  /// In en, this message translates to:
  /// **'Apply and stage patch'**
  String get actApplyStagePatch;

  /// No description provided for @actApplyPatch3Way.
  ///
  /// In en, this message translates to:
  /// **'Apply patch (3-way)'**
  String get actApplyPatch3Way;

  /// No description provided for @actDiscardFile.
  ///
  /// In en, this message translates to:
  /// **'Discard {path}'**
  String actDiscardFile(String path);

  /// No description provided for @actRestoreFileVersion.
  ///
  /// In en, this message translates to:
  /// **'Restore {path} from {sha}'**
  String actRestoreFileVersion(String path, String sha);

  /// No description provided for @actRestoreNotAFile.
  ///
  /// In en, this message translates to:
  /// **'{path} is not a file in {sha}'**
  String actRestoreNotAFile(String path, String sha);

  /// No description provided for @actRestoreMissing.
  ///
  /// In en, this message translates to:
  /// **'{path} does not exist in {sha}'**
  String actRestoreMissing(String path, String sha);

  /// No description provided for @actRestoreAlreadyMatches.
  ///
  /// In en, this message translates to:
  /// **'{path} already matches {sha}'**
  String actRestoreAlreadyMatches(String path, String sha);

  /// No description provided for @actDiscardAll.
  ///
  /// In en, this message translates to:
  /// **'Discard all changes'**
  String get actDiscardAll;

  /// No description provided for @actDiscardFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Discard {count} file} other{Discard {count} files}}'**
  String actDiscardFiles(int count);

  /// No description provided for @actDiscardHunk.
  ///
  /// In en, this message translates to:
  /// **'Discard hunk'**
  String get actDiscardHunk;

  /// No description provided for @actEditFile.
  ///
  /// In en, this message translates to:
  /// **'Edit {path}'**
  String actEditFile(String path);

  /// No description provided for @actCouldNotSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save {path}'**
  String actCouldNotSave(String path);

  /// No description provided for @actAlreadyIgnored.
  ///
  /// In en, this message translates to:
  /// **'{rule} is already in {file}'**
  String actAlreadyIgnored(String rule, String file);

  /// No description provided for @actIgnore.
  ///
  /// In en, this message translates to:
  /// **'Ignore {rule}'**
  String actIgnore(String rule);

  /// No description provided for @actCouldNotWrite.
  ///
  /// In en, this message translates to:
  /// **'Could not write {file}'**
  String actCouldNotWrite(String file);

  /// No description provided for @actAmendCommit.
  ///
  /// In en, this message translates to:
  /// **'Amend commit'**
  String get actAmendCommit;

  /// No description provided for @actMergeCommit.
  ///
  /// In en, this message translates to:
  /// **'Merge commit'**
  String get actMergeCommit;

  /// No description provided for @actCommit.
  ///
  /// In en, this message translates to:
  /// **'Commit'**
  String get actCommit;

  /// No description provided for @actUndoDirty.
  ///
  /// In en, this message translates to:
  /// **'Uncommitted changes — commit or stash before undoing'**
  String get actUndoDirty;

  /// No description provided for @actRedoDirty.
  ///
  /// In en, this message translates to:
  /// **'Uncommitted changes — commit or stash before redoing'**
  String get actRedoDirty;

  /// No description provided for @actUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actUndo;

  /// No description provided for @actRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get actRedo;

  /// No description provided for @actUndoFailed.
  ///
  /// In en, this message translates to:
  /// **'Undo failed'**
  String get actUndoFailed;

  /// No description provided for @actRedoFailed.
  ///
  /// In en, this message translates to:
  /// **'Redo failed'**
  String get actRedoFailed;

  /// No description provided for @actUndoButton.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actUndoButton;

  /// No description provided for @actCheckout.
  ///
  /// In en, this message translates to:
  /// **'Checkout {ref}'**
  String actCheckout(String ref);

  /// No description provided for @actCheckoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get actCheckoutLabel;

  /// No description provided for @actResetBranchTo.
  ///
  /// In en, this message translates to:
  /// **'Reset {branch} to {target}'**
  String actResetBranchTo(String branch, String target);

  /// No description provided for @actCreateBranch.
  ///
  /// In en, this message translates to:
  /// **'Create branch {name}'**
  String actCreateBranch(String name);

  /// No description provided for @actDeleteBranch.
  ///
  /// In en, this message translates to:
  /// **'Delete branch {name}'**
  String actDeleteBranch(String name);

  /// No description provided for @actDeleteBranchesLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete branches'**
  String get actDeleteBranchesLabel;

  /// No description provided for @actBranchGone.
  ///
  /// In en, this message translates to:
  /// **'{name}: no longer exists'**
  String actBranchGone(String name);

  /// No description provided for @actBranchNotMerged.
  ///
  /// In en, this message translates to:
  /// **'{name}: no longer merged into {target}'**
  String actBranchNotMerged(String name, String target);

  /// No description provided for @actDeleteBranches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete {count} branch} other{Delete {count} branches}}'**
  String actDeleteBranches(int count);

  /// No description provided for @actSomeNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'Some branches were not deleted'**
  String get actSomeNotDeleted;

  /// No description provided for @actRunGc.
  ///
  /// In en, this message translates to:
  /// **'Run gc'**
  String get actRunGc;

  /// No description provided for @actRunMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Run maintenance'**
  String get actRunMaintenance;

  /// No description provided for @actDeleteRef.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}'**
  String actDeleteRef(String name);

  /// No description provided for @actDeletedLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Deleted {name} here — {upstream} is still on the remote'**
  String actDeletedLocalOnly(String name, String upstream);

  /// No description provided for @actRenameBranch.
  ///
  /// In en, this message translates to:
  /// **'Rename {from} → {to}'**
  String actRenameBranch(String from, String to);

  /// No description provided for @actSetUpstream.
  ///
  /// In en, this message translates to:
  /// **'Set upstream'**
  String get actSetUpstream;

  /// No description provided for @actCreateTag.
  ///
  /// In en, this message translates to:
  /// **'Create tag {name}'**
  String actCreateTag(String name);

  /// No description provided for @actDeleteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete tag {name}'**
  String actDeleteTag(String name);

  /// No description provided for @actRenameTag.
  ///
  /// In en, this message translates to:
  /// **'Rename tag {from} → {to}'**
  String actRenameTag(String from, String to);

  /// No description provided for @actInvalidTagName.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is not a valid tag name'**
  String actInvalidTagName(String name);

  /// No description provided for @actPushTag.
  ///
  /// In en, this message translates to:
  /// **'Push tag {name}'**
  String actPushTag(String name);

  /// No description provided for @actDeleteRemoteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete tag {name} on {remote}'**
  String actDeleteRemoteTag(String name, String remote);

  /// No description provided for @actCherryPick.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick {sha}'**
  String actCherryPick(String sha);

  /// No description provided for @actCherryPickN.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cherry-pick {count} commit} other{Cherry-pick {count} commits}}'**
  String actCherryPickN(int count);

  /// No description provided for @actMergesNotTogether.
  ///
  /// In en, this message translates to:
  /// **'Merge commits can\'t be picked together'**
  String get actMergesNotTogether;

  /// No description provided for @actMergePickAlone.
  ///
  /// In en, this message translates to:
  /// **'{sha} is a merge. Cherry-pick it on its own to choose which parent to replay it against.'**
  String actMergePickAlone(String sha);

  /// No description provided for @actUncommittedChanges.
  ///
  /// In en, this message translates to:
  /// **'Uncommitted changes'**
  String get actUncommittedChanges;

  /// No description provided for @actPickNoCommitDirty.
  ///
  /// In en, this message translates to:
  /// **'Commit or stash your changes before picking without committing.'**
  String get actPickNoCommitDirty;

  /// No description provided for @actCherryPickNoCommit.
  ///
  /// In en, this message translates to:
  /// **'Cherry-pick {sha} without committing'**
  String actCherryPickNoCommit(String sha);

  /// No description provided for @actCherryPickNoCommitN.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cherry-pick {count} commit without committing} other{Cherry-pick {count} commits without committing}}'**
  String actCherryPickNoCommitN(int count);

  /// No description provided for @actPicked.
  ///
  /// In en, this message translates to:
  /// **'Picked {sha}'**
  String actPicked(String sha);

  /// No description provided for @actPickedN.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Picked {count} commit} other{Picked {count} commits}}'**
  String actPickedN(int count);

  /// No description provided for @actPickedStaged.
  ///
  /// In en, this message translates to:
  /// **'The changes are staged — review and commit them.'**
  String get actPickedStaged;

  /// No description provided for @actNothingPicked.
  ///
  /// In en, this message translates to:
  /// **'Conflicts — nothing was picked'**
  String get actNothingPicked;

  /// No description provided for @actPickOneByOne.
  ///
  /// In en, this message translates to:
  /// **'Pick with commits to resolve the conflicts one at a time, then squash them.'**
  String get actPickOneByOne;

  /// No description provided for @actRevert.
  ///
  /// In en, this message translates to:
  /// **'Revert {sha}'**
  String actRevert(String sha);

  /// No description provided for @actSequencerUnfinished.
  ///
  /// In en, this message translates to:
  /// **'A cherry-pick or revert is unfinished'**
  String get actSequencerUnfinished;

  /// No description provided for @actSequencerFinishFirst.
  ///
  /// In en, this message translates to:
  /// **'Continue or abort it before picking again.'**
  String get actSequencerFinishFirst;

  /// No description provided for @actUnresolvedConflicts.
  ///
  /// In en, this message translates to:
  /// **'Unresolved conflicts'**
  String get actUnresolvedConflicts;

  /// No description provided for @actFinishResolution.
  ///
  /// In en, this message translates to:
  /// **'Finish or abort the conflict resolution first.'**
  String get actFinishResolution;

  /// No description provided for @actResolveButton.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get actResolveButton;

  /// No description provided for @actResolveConflicts.
  ///
  /// In en, this message translates to:
  /// **'Resolve conflicts'**
  String get actResolveConflicts;

  /// No description provided for @actResetTo.
  ///
  /// In en, this message translates to:
  /// **'Reset to {target}'**
  String actResetTo(String target);

  /// No description provided for @actResetToMixed.
  ///
  /// In en, this message translates to:
  /// **'Reset to {target} (mixed)'**
  String actResetToMixed(String target);

  /// No description provided for @actResetToSoft.
  ///
  /// In en, this message translates to:
  /// **'Reset to {target} (soft)'**
  String actResetToSoft(String target);

  /// No description provided for @actCannotResetConflicts.
  ///
  /// In en, this message translates to:
  /// **'Cannot reset with unresolved conflicts'**
  String get actCannotResetConflicts;

  /// No description provided for @actFinishOpFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish or abort the operation in progress first'**
  String get actFinishOpFirst;

  /// No description provided for @actCannotMoveCurrent.
  ///
  /// In en, this message translates to:
  /// **'Cannot move the current branch'**
  String get actCannotMoveCurrent;

  /// No description provided for @actResetInstead.
  ///
  /// In en, this message translates to:
  /// **'Reset it instead'**
  String get actResetInstead;

  /// No description provided for @actMoveBranch.
  ///
  /// In en, this message translates to:
  /// **'Move {name} to {target}'**
  String actMoveBranch(String name, String target);

  /// No description provided for @actCannotFastForward.
  ///
  /// In en, this message translates to:
  /// **'Cannot fast-forward {target}'**
  String actCannotFastForward(String target);

  /// No description provided for @actHasCommitsNotIn.
  ///
  /// In en, this message translates to:
  /// **'{target} has commits that {to} does not'**
  String actHasCommitsNotIn(String target, String to);

  /// No description provided for @actFastForward.
  ///
  /// In en, this message translates to:
  /// **'Fast-forward {target} to {to}'**
  String actFastForward(String target, String to);

  /// No description provided for @actStash.
  ///
  /// In en, this message translates to:
  /// **'Stash'**
  String get actStash;

  /// No description provided for @actBranchFromStash.
  ///
  /// In en, this message translates to:
  /// **'Branch from stash'**
  String get actBranchFromStash;

  /// No description provided for @actRenameStash.
  ///
  /// In en, this message translates to:
  /// **'Rename stash'**
  String get actRenameStash;

  /// No description provided for @actApplyFromStash.
  ///
  /// In en, this message translates to:
  /// **'Apply {path} from stash'**
  String actApplyFromStash(String path);

  /// No description provided for @actApplyHunkFromStash.
  ///
  /// In en, this message translates to:
  /// **'Apply hunk from stash'**
  String get actApplyHunkFromStash;

  /// No description provided for @actStashApply.
  ///
  /// In en, this message translates to:
  /// **'Stash apply'**
  String get actStashApply;

  /// No description provided for @actStashPop.
  ///
  /// In en, this message translates to:
  /// **'Stash pop'**
  String get actStashPop;

  /// No description provided for @actStashedChanges.
  ///
  /// In en, this message translates to:
  /// **'Stashed changes'**
  String get actStashedChanges;

  /// No description provided for @actDroppedStash.
  ///
  /// In en, this message translates to:
  /// **'Dropped stash'**
  String get actDroppedStash;

  /// No description provided for @actRestoreStash.
  ///
  /// In en, this message translates to:
  /// **'Restore stash'**
  String get actRestoreStash;

  /// No description provided for @actStashDrop.
  ///
  /// In en, this message translates to:
  /// **'Stash drop'**
  String get actStashDrop;

  /// No description provided for @actMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge {branch}'**
  String actMerge(String branch);

  /// No description provided for @actMergeLabel.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get actMergeLabel;

  /// No description provided for @actMergedStaged.
  ///
  /// In en, this message translates to:
  /// **'Merged {branch} — staged, not committed'**
  String actMergedStaged(String branch);

  /// No description provided for @actMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged {branch}'**
  String actMerged(String branch);

  /// No description provided for @actSwitchFinished.
  ///
  /// In en, this message translates to:
  /// **'The switch had already finished.'**
  String get actSwitchFinished;

  /// No description provided for @actCouldNotSwitch.
  ///
  /// In en, this message translates to:
  /// **'Could not switch to {branch}'**
  String actCouldNotSwitch(String branch);

  /// No description provided for @actRebase.
  ///
  /// In en, this message translates to:
  /// **'Rebase'**
  String get actRebase;

  /// No description provided for @actMergesFlattened.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{A merge commit was flattened into a linear history. Undo restores it.} other{{count} merge commits were flattened into a linear history. Undo restores them.}}'**
  String actMergesFlattened(int count);

  /// No description provided for @actFixupReady.
  ///
  /// In en, this message translates to:
  /// **'Fixup message ready'**
  String get actFixupReady;

  /// No description provided for @actFixupHint.
  ///
  /// In en, this message translates to:
  /// **'Stage the fix and commit it; an autosquash rebase folds it in.'**
  String get actFixupHint;

  /// No description provided for @actRebaseStoppedAt.
  ///
  /// In en, this message translates to:
  /// **'Stopped at `{command}`. Anything it started may still be running. Continue without it, or abort.'**
  String actRebaseStoppedAt(String command);

  /// No description provided for @actExecFailed.
  ///
  /// In en, this message translates to:
  /// **'Exec step failed'**
  String get actExecFailed;

  /// No description provided for @actRewordRejected.
  ///
  /// In en, this message translates to:
  /// **'New commit message was rejected'**
  String get actRewordRejected;

  /// No description provided for @actRebaseBreak.
  ///
  /// In en, this message translates to:
  /// **'Rebase paused at a break'**
  String get actRebaseBreak;

  /// No description provided for @actExecFailedHint.
  ///
  /// In en, this message translates to:
  /// **'`{command}` failed. Fix it, commit, then continue from the Changes panel.'**
  String actExecFailedHint(String command);

  /// No description provided for @actRewordRejectedHint.
  ///
  /// In en, this message translates to:
  /// **'git refused it — usually a commit hook. Amend the message yourself, or continue to keep the old one.'**
  String get actRewordRejectedHint;

  /// No description provided for @actBreakHint.
  ///
  /// In en, this message translates to:
  /// **'Look around or amend, then continue from the Changes panel.'**
  String get actBreakHint;

  /// No description provided for @actSplitReady.
  ///
  /// In en, this message translates to:
  /// **'Commit ready to split'**
  String get actSplitReady;

  /// No description provided for @actSplitHint.
  ///
  /// In en, this message translates to:
  /// **'Stage and commit its changes in parts, then continue from the Changes panel.'**
  String get actSplitHint;

  /// No description provided for @actCommitMessageEmpty.
  ///
  /// In en, this message translates to:
  /// **'Commit message is empty'**
  String get actCommitMessageEmpty;

  /// No description provided for @actReword.
  ///
  /// In en, this message translates to:
  /// **'Reword commit'**
  String get actReword;

  /// No description provided for @actNotOnBranch.
  ///
  /// In en, this message translates to:
  /// **'Commit is not on the current branch'**
  String get actNotOnBranch;

  /// No description provided for @actCannotEditMessage.
  ///
  /// In en, this message translates to:
  /// **'Cannot edit this message'**
  String get actCannotEditMessage;

  /// No description provided for @actRewordWouldFlatten.
  ///
  /// In en, this message translates to:
  /// **'Rewriting it would replay a merge commit, which would flatten the history above it.'**
  String get actRewordWouldFlatten;

  /// No description provided for @actCannotSplit.
  ///
  /// In en, this message translates to:
  /// **'Cannot split this commit'**
  String get actCannotSplit;

  /// No description provided for @actSplitRootCommit.
  ///
  /// In en, this message translates to:
  /// **'The first commit of the history has no parent to split it against.'**
  String get actSplitRootCommit;

  /// No description provided for @actSplitMergeCommit.
  ///
  /// In en, this message translates to:
  /// **'A merge commit cannot be split.'**
  String get actSplitMergeCommit;

  /// No description provided for @actSplitUnfinished.
  ///
  /// In en, this message translates to:
  /// **'Changes left over'**
  String get actSplitUnfinished;

  /// No description provided for @actSplitUnfinishedHint.
  ///
  /// In en, this message translates to:
  /// **'Commit the remaining changes as another part, or discard them, then continue.'**
  String get actSplitUnfinishedHint;

  /// No description provided for @actRebaseInProgress.
  ///
  /// In en, this message translates to:
  /// **'A rebase is already in progress'**
  String get actRebaseInProgress;

  /// No description provided for @actRebaseFinishFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish or abort it before starting another one.'**
  String get actRebaseFinishFirst;

  /// No description provided for @actAbortRebase.
  ///
  /// In en, this message translates to:
  /// **'Abort rebase'**
  String get actAbortRebase;

  /// No description provided for @actRebaseRestored.
  ///
  /// In en, this message translates to:
  /// **'The branch is as it was before the rebase.'**
  String get actRebaseRestored;

  /// No description provided for @actRebasePaused.
  ///
  /// In en, this message translates to:
  /// **'Rebase paused'**
  String get actRebasePaused;

  /// No description provided for @actRebaseNothingToResolve.
  ///
  /// In en, this message translates to:
  /// **'Nothing to resolve — continue it from the Changes panel, or abort to go back.'**
  String get actRebaseNothingToResolve;

  /// No description provided for @actConflictsResolved.
  ///
  /// In en, this message translates to:
  /// **'Conflicts resolved'**
  String get actConflictsResolved;

  /// No description provided for @actReviewThenCommit.
  ///
  /// In en, this message translates to:
  /// **'Review the staged result, then commit it.'**
  String get actReviewThenCommit;

  /// No description provided for @actReviewThenContinue.
  ///
  /// In en, this message translates to:
  /// **'Review the staged result, then continue.'**
  String get actReviewThenContinue;

  /// No description provided for @actContinueRebase.
  ///
  /// In en, this message translates to:
  /// **'Continue rebase'**
  String get actContinueRebase;

  /// No description provided for @actContinueCherryPick.
  ///
  /// In en, this message translates to:
  /// **'Continue cherry-pick {sha}'**
  String actContinueCherryPick(String sha);

  /// No description provided for @actContinueRevert.
  ///
  /// In en, this message translates to:
  /// **'Continue revert {sha}'**
  String actContinueRevert(String sha);

  /// No description provided for @actAbort.
  ///
  /// In en, this message translates to:
  /// **'Abort'**
  String get actAbort;

  /// No description provided for @actBisect.
  ///
  /// In en, this message translates to:
  /// **'Bisect'**
  String get actBisect;

  /// No description provided for @actBisectRun.
  ///
  /// In en, this message translates to:
  /// **'Bisect run'**
  String get actBisectRun;

  /// No description provided for @actBisectStartStep.
  ///
  /// In en, this message translates to:
  /// **'Bisect: start'**
  String get actBisectStartStep;

  /// No description provided for @actBisectMarkStep.
  ///
  /// In en, this message translates to:
  /// **'Bisect: mark {term}'**
  String actBisectMarkStep(String term);

  /// No description provided for @actBisectResetStep.
  ///
  /// In en, this message translates to:
  /// **'Bisect: reset'**
  String get actBisectResetStep;

  /// No description provided for @actBisectRunStep.
  ///
  /// In en, this message translates to:
  /// **'Bisect: run'**
  String get actBisectRunStep;

  /// No description provided for @actBisectLogStep.
  ///
  /// In en, this message translates to:
  /// **'Bisect: log'**
  String get actBisectLogStep;

  /// No description provided for @actBisectDirty.
  ///
  /// In en, this message translates to:
  /// **'Commit or stash your changes before starting a bisect.'**
  String get actBisectDirty;

  /// No description provided for @actBisectNeedsBad.
  ///
  /// In en, this message translates to:
  /// **'Mark a bad commit to start a bisect.'**
  String get actBisectNeedsBad;

  /// No description provided for @actBisectRunDirty.
  ///
  /// In en, this message translates to:
  /// **'Commit or stash your changes before handing the hunt to a command: it would test your uncommitted edits and record the verdict against the commit git checked out.'**
  String get actBisectRunDirty;

  /// No description provided for @actAddWorktree.
  ///
  /// In en, this message translates to:
  /// **'Add worktree'**
  String get actAddWorktree;

  /// No description provided for @actRemoveWorktree.
  ///
  /// In en, this message translates to:
  /// **'Remove worktree'**
  String get actRemoveWorktree;

  /// No description provided for @actMoveWorktree.
  ///
  /// In en, this message translates to:
  /// **'Move worktree'**
  String get actMoveWorktree;

  /// No description provided for @actLockWorktree.
  ///
  /// In en, this message translates to:
  /// **'Lock worktree'**
  String get actLockWorktree;

  /// No description provided for @actUnlockWorktree.
  ///
  /// In en, this message translates to:
  /// **'Unlock worktree'**
  String get actUnlockWorktree;

  /// No description provided for @actPruneWorktrees.
  ///
  /// In en, this message translates to:
  /// **'Prune worktrees'**
  String get actPruneWorktrees;

  /// No description provided for @bootClone.
  ///
  /// In en, this message translates to:
  /// **'Clone'**
  String get bootClone;

  /// No description provided for @bootCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get bootCreate;

  /// No description provided for @bootUrlDestRequired.
  ///
  /// In en, this message translates to:
  /// **'URL and destination are required'**
  String get bootUrlDestRequired;

  /// No description provided for @bootBadDepth.
  ///
  /// In en, this message translates to:
  /// **'Depth must be a positive number'**
  String get bootBadDepth;

  /// No description provided for @bootBadBranch.
  ///
  /// In en, this message translates to:
  /// **'Invalid branch name'**
  String get bootBadBranch;

  /// No description provided for @bootBadFolder.
  ///
  /// In en, this message translates to:
  /// **'Invalid folder name'**
  String get bootBadFolder;

  /// No description provided for @bootOutsideParent.
  ///
  /// In en, this message translates to:
  /// **'Destination is outside the parent directory'**
  String get bootOutsideParent;

  /// No description provided for @bootDestExists.
  ///
  /// In en, this message translates to:
  /// **'Destination already exists: {path}'**
  String bootDestExists(String path);

  /// No description provided for @bootNameFolderRequired.
  ///
  /// In en, this message translates to:
  /// **'Name and folder are required'**
  String get bootNameFolderRequired;

  /// No description provided for @bootFolderExists.
  ///
  /// In en, this message translates to:
  /// **'Folder already exists: {path}'**
  String bootFolderExists(String path);

  /// No description provided for @bootInitialCommitFailed.
  ///
  /// In en, this message translates to:
  /// **'Initial commit failed'**
  String get bootInitialCommitFailed;

  /// No description provided for @pfSshKeyFileName.
  ///
  /// In en, this message translates to:
  /// **'Key file name (e.g. id_ed25519_work)'**
  String get pfSshKeyFileName;

  /// No description provided for @pfSshKeyGenerated.
  ///
  /// In en, this message translates to:
  /// **'Key generated without a passphrase'**
  String get pfSshKeyGenerated;

  /// No description provided for @pfSshKeyInvalidName.
  ///
  /// In en, this message translates to:
  /// **'Invalid key name: {name}'**
  String pfSshKeyInvalidName(String name);

  /// No description provided for @pfSshKeyExists.
  ///
  /// In en, this message translates to:
  /// **'A key named {name} already exists'**
  String pfSshKeyExists(String name);

  /// No description provided for @pfSshKeygenFailed.
  ///
  /// In en, this message translates to:
  /// **'ssh-keygen failed: {detail}'**
  String pfSshKeygenFailed(String detail);

  /// No description provided for @prefsTabRepository.
  ///
  /// In en, this message translates to:
  /// **'Repository'**
  String get prefsTabRepository;

  /// No description provided for @rcfgNoRepo.
  ///
  /// In en, this message translates to:
  /// **'Open a repository to see its git settings.'**
  String get rcfgNoRepo;

  /// No description provided for @rcfgWriteTo.
  ///
  /// In en, this message translates to:
  /// **'Write to'**
  String get rcfgWriteTo;

  /// No description provided for @rcfgScopeLocal.
  ///
  /// In en, this message translates to:
  /// **'This repository'**
  String get rcfgScopeLocal;

  /// No description provided for @rcfgScopeGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get rcfgScopeGlobal;

  /// No description provided for @rcfgScopeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get rcfgScopeSystem;

  /// No description provided for @rcfgScopeWorktree.
  ///
  /// In en, this message translates to:
  /// **'Worktree'**
  String get rcfgScopeWorktree;

  /// No description provided for @rcfgScopeCommand.
  ///
  /// In en, this message translates to:
  /// **'Command line'**
  String get rcfgScopeCommand;

  /// No description provided for @rcfgScopeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get rcfgScopeOther;

  /// No description provided for @rcfgInherit.
  ///
  /// In en, this message translates to:
  /// **'Inherit'**
  String get rcfgInherit;

  /// No description provided for @rcfgInEffect.
  ///
  /// In en, this message translates to:
  /// **'In effect: {value} — {scope}'**
  String rcfgInEffect(String value, String scope);

  /// No description provided for @rcfgNotSet.
  ///
  /// In en, this message translates to:
  /// **'In effect: not set — git\'s default'**
  String get rcfgNotSet;

  /// No description provided for @rcfgUserName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get rcfgUserName;

  /// No description provided for @rcfgUserEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get rcfgUserEmail;

  /// No description provided for @rcfgPullRebase.
  ///
  /// In en, this message translates to:
  /// **'Pull with rebase'**
  String get rcfgPullRebase;

  /// No description provided for @rcfgAutoSetupRemote.
  ///
  /// In en, this message translates to:
  /// **'Set upstream on first push'**
  String get rcfgAutoSetupRemote;

  /// No description provided for @rcfgFetchPrune.
  ///
  /// In en, this message translates to:
  /// **'Prune on fetch'**
  String get rcfgFetchPrune;

  /// No description provided for @rcfgAutocrlf.
  ///
  /// In en, this message translates to:
  /// **'Line endings'**
  String get rcfgAutocrlf;

  /// No description provided for @rcfgGpgSign.
  ///
  /// In en, this message translates to:
  /// **'Sign commits'**
  String get rcfgGpgSign;

  /// No description provided for @rcfgRerere.
  ///
  /// In en, this message translates to:
  /// **'Reuse recorded resolutions'**
  String get rcfgRerere;

  /// No description provided for @rcfgSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get rcfgSave;

  /// No description provided for @rcfgProfileNote.
  ///
  /// In en, this message translates to:
  /// **'Commits made in Mergelio use the profile «{label}»: {name} <{email}>. These values apply to git outside Mergelio.'**
  String rcfgProfileNote(String label, String name, String email);

  /// No description provided for @rcfgPullRebaseApp.
  ///
  /// In en, this message translates to:
  /// **'Mergelio\'s pull strategy is Rebase, so Mergelio pulls with --rebase whatever this says.'**
  String get rcfgPullRebaseApp;

  /// No description provided for @rcfgPullMergeApp.
  ///
  /// In en, this message translates to:
  /// **'Mergelio\'s pull strategy is Merge, which leaves it to git: this setting decides.'**
  String get rcfgPullMergeApp;

  /// No description provided for @rcfgPruneNote.
  ///
  /// In en, this message translates to:
  /// **'Mergelio always prunes when it fetches; this applies to git outside Mergelio.'**
  String get rcfgPruneNote;

  /// No description provided for @rcfgAutoSetupNote.
  ///
  /// In en, this message translates to:
  /// **'Mergelio sets the upstream on a branch\'s first push itself; this applies to git outside Mergelio.'**
  String get rcfgAutoSetupNote;

  /// No description provided for @rcfgWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change {key}'**
  String rcfgWriteFailed(String key);

  /// No description provided for @rcfgReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read git config: {error}'**
  String rcfgReadFailed(String error);

  /// No description provided for @extOpenInEditor.
  ///
  /// In en, this message translates to:
  /// **'Open in editor'**
  String get extOpenInEditor;

  /// No description provided for @extOpenInDiffTool.
  ///
  /// In en, this message translates to:
  /// **'Open in diff tool'**
  String get extOpenInDiffTool;

  /// No description provided for @extOpenInMergeTool.
  ///
  /// In en, this message translates to:
  /// **'Open in merge tool'**
  String get extOpenInMergeTool;

  /// No description provided for @extOpenInMergeToolNamed.
  ///
  /// In en, this message translates to:
  /// **'Open {path} in merge tool'**
  String extOpenInMergeToolNamed(String path);

  /// No description provided for @extMergeTool.
  ///
  /// In en, this message translates to:
  /// **'Merge tool'**
  String get extMergeTool;

  /// No description provided for @extFileMissing.
  ///
  /// In en, this message translates to:
  /// **'{path} is not in the working tree'**
  String extFileMissing(String path);

  /// No description provided for @extBadCommand.
  ///
  /// In en, this message translates to:
  /// **'The editor command cannot be read'**
  String get extBadCommand;

  /// No description provided for @extBadCommandHint.
  ///
  /// In en, this message translates to:
  /// **'Check its quotes in Preferences → General → Open files with.'**
  String get extBadCommandHint;

  /// No description provided for @extLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open {program}'**
  String extLaunchFailed(String program);

  /// No description provided for @extNoDiffTool.
  ///
  /// In en, this message translates to:
  /// **'No diff tool is set'**
  String get extNoDiffTool;

  /// No description provided for @extNoDiffToolHint.
  ///
  /// In en, this message translates to:
  /// **'Set one with: git config --global diff.tool <name>'**
  String get extNoDiffToolHint;

  /// No description provided for @extNoMergeTool.
  ///
  /// In en, this message translates to:
  /// **'No merge tool is set'**
  String get extNoMergeTool;

  /// No description provided for @extNoMergeToolHint.
  ///
  /// In en, this message translates to:
  /// **'Set one with: git config --global merge.tool <name>'**
  String get extNoMergeToolHint;

  /// No description provided for @extTerminalTool.
  ///
  /// In en, this message translates to:
  /// **'{tool} runs in a terminal'**
  String extTerminalTool(String tool);

  /// No description provided for @extTerminalToolHint.
  ///
  /// In en, this message translates to:
  /// **'Mergelio cannot show a terminal tool. Set a graphical one in diff.guitool or merge.guitool.'**
  String get extTerminalToolHint;

  /// No description provided for @extToolFailed.
  ///
  /// In en, this message translates to:
  /// **'{tool} reported an error'**
  String extToolFailed(String tool);

  /// No description provided for @extResolvedInTool.
  ///
  /// In en, this message translates to:
  /// **'{path} resolved in {tool}'**
  String extResolvedInTool(String path, String tool);

  /// No description provided for @extStillConflicted.
  ///
  /// In en, this message translates to:
  /// **'{path} still has conflicts'**
  String extStillConflicted(String path);

  /// No description provided for @extStillConflictedHint.
  ///
  /// In en, this message translates to:
  /// **'The merge tool did not report success, so git left the file unresolved.'**
  String get extStillConflictedHint;

  /// No description provided for @prefsOpenFilesWith.
  ///
  /// In en, this message translates to:
  /// **'Open files with'**
  String get prefsOpenFilesWith;

  /// No description provided for @extEditorSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get extEditorSystem;

  /// No description provided for @extEditorVsCode.
  ///
  /// In en, this message translates to:
  /// **'VS Code'**
  String get extEditorVsCode;

  /// No description provided for @extEditorIdea.
  ///
  /// In en, this message translates to:
  /// **'IntelliJ IDEA'**
  String get extEditorIdea;

  /// No description provided for @extEditorCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get extEditorCustom;

  /// No description provided for @extEditorCommandLabel.
  ///
  /// In en, this message translates to:
  /// **'Editor command'**
  String get extEditorCommandLabel;

  /// No description provided for @extEditorPlaceholders.
  ///
  /// In en, this message translates to:
  /// **'Filled in:'**
  String get extEditorPlaceholders;

  /// No description provided for @extOpenIn.
  ///
  /// In en, this message translates to:
  /// **'Open in…'**
  String get extOpenIn;

  /// No description provided for @extTooManyDiffTools.
  ///
  /// In en, this message translates to:
  /// **'{count} diff tools are already open'**
  String extTooManyDiffTools(int count);

  /// No description provided for @extTooManyDiffToolsHint.
  ///
  /// In en, this message translates to:
  /// **'Close one to open another.'**
  String get extTooManyDiffToolsHint;

  /// No description provided for @extMergeToolNeedsBoth.
  ///
  /// In en, this message translates to:
  /// **'{path} was deleted on one side'**
  String extMergeToolNeedsBoth(String path);

  /// No description provided for @extMergeToolNeedsBothHint.
  ///
  /// In en, this message translates to:
  /// **'A merge tool cannot settle that. Keep a side or delete the file here.'**
  String get extMergeToolNeedsBothHint;

  /// No description provided for @extMergeToolLeftOpen.
  ///
  /// In en, this message translates to:
  /// **'{tool} may still be open'**
  String extMergeToolLeftOpen(String tool);

  /// No description provided for @extMergeToolLeftOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Mergelio stopped waiting for it. The file stays conflicted, and anything the tool saves now is not staged.'**
  String get extMergeToolLeftOpenHint;

  /// No description provided for @menuAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note…'**
  String get menuAddNote;

  /// No description provided for @menuEditNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note…'**
  String get menuEditNote;

  /// No description provided for @menuRemoveNote.
  ///
  /// In en, this message translates to:
  /// **'Remove note'**
  String get menuRemoveNote;

  /// No description provided for @cdNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get cdNote;

  /// No description provided for @cdNoteUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not read the note'**
  String get cdNoteUnreadable;

  /// No description provided for @cdCopyNote.
  ///
  /// In en, this message translates to:
  /// **'Copy note'**
  String get cdCopyNote;

  /// No description provided for @noteAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get noteAddTitle;

  /// No description provided for @noteEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get noteEditTitle;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'A note is attached to the commit without changing it. Save it empty to remove it. Notes stay on this machine until you push them from a remote\'s menu.'**
  String get noteHint;

  /// No description provided for @sbPushNotes.
  ///
  /// In en, this message translates to:
  /// **'Push notes'**
  String get sbPushNotes;

  /// No description provided for @sbFetchNotes.
  ///
  /// In en, this message translates to:
  /// **'Fetch notes'**
  String get sbFetchNotes;

  /// No description provided for @actSetNote.
  ///
  /// In en, this message translates to:
  /// **'Save note on {sha}'**
  String actSetNote(String sha);

  /// No description provided for @actRemoveNote.
  ///
  /// In en, this message translates to:
  /// **'Remove note on {sha}'**
  String actRemoveNote(String sha);

  /// No description provided for @actPushNotes.
  ///
  /// In en, this message translates to:
  /// **'Push notes to {remote}'**
  String actPushNotes(String remote);

  /// No description provided for @actFetchNotes.
  ///
  /// In en, this message translates to:
  /// **'Fetch notes from {remote}'**
  String actFetchNotes(String remote);

  /// No description provided for @actFetchPr.
  ///
  /// In en, this message translates to:
  /// **'Fetch pull request #{number}'**
  String actFetchPr(int number);

  /// No description provided for @actFetchMr.
  ///
  /// In en, this message translates to:
  /// **'Fetch merge request !{number}'**
  String actFetchMr(int number);

  /// No description provided for @actRequestNotOnOrigin.
  ///
  /// In en, this message translates to:
  /// **'origin does not have it. It may have been deleted, or origin is not the repository it was opened on.'**
  String get actRequestNotOnOrigin;

  /// No description provided for @actPrMovedWhileOpening.
  ///
  /// In en, this message translates to:
  /// **'The request changed while it was being opened. Try again.'**
  String get actPrMovedWhileOpening;

  /// No description provided for @actPrTargetUnusable.
  ///
  /// In en, this message translates to:
  /// **'The request targets a branch name git cannot fetch.'**
  String get actPrTargetUnusable;

  /// No description provided for @actPrTargetNotOnOrigin.
  ///
  /// In en, this message translates to:
  /// **'origin has no branch {branch}, which the request targets.'**
  String actPrTargetNotOnOrigin(String branch);

  /// No description provided for @actPrUpToDate.
  ///
  /// In en, this message translates to:
  /// **'{branch} is already up to date'**
  String actPrUpToDate(String branch);

  /// No description provided for @actNoNotesToPush.
  ///
  /// In en, this message translates to:
  /// **'No notes to push'**
  String get actNoNotesToPush;

  /// No description provided for @actRemoteHasNoNotes.
  ///
  /// In en, this message translates to:
  /// **'{remote} has no notes'**
  String actRemoteHasNoNotes(String remote);

  /// No description provided for @mdViewSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get mdViewSource;

  /// No description provided for @mdViewRendered.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get mdViewRendered;

  /// No description provided for @mdRemoteImageBlocked.
  ///
  /// In en, this message translates to:
  /// **'Remote images are not loaded'**
  String get mdRemoteImageBlocked;

  /// No description provided for @mdSideAbsent.
  ///
  /// In en, this message translates to:
  /// **'The file does not exist on this side'**
  String get mdSideAbsent;

  /// No description provided for @mdCouldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link in your browser'**
  String get mdCouldNotOpenLink;

  /// No description provided for @ntfOpFinished.
  ///
  /// In en, this message translates to:
  /// **'{op} finished'**
  String ntfOpFinished(String op);

  /// No description provided for @ntfOpFailed.
  ///
  /// In en, this message translates to:
  /// **'{op} failed: {error}'**
  String ntfOpFailed(String op, String error);

  /// No description provided for @ntfCloneFinished.
  ///
  /// In en, this message translates to:
  /// **'Clone finished'**
  String get ntfCloneFinished;

  /// No description provided for @ntfCloneFailed.
  ///
  /// In en, this message translates to:
  /// **'Clone failed: {error}'**
  String ntfCloneFailed(String error);

  /// No description provided for @ntfPrOpened.
  ///
  /// In en, this message translates to:
  /// **'PR {ref} opened: {title}'**
  String ntfPrOpened(String ref, String title);

  /// No description provided for @ntfMrOpened.
  ///
  /// In en, this message translates to:
  /// **'MR {ref} opened: {title}'**
  String ntfMrOpened(String ref, String title);

  /// No description provided for @ntfPrMerged.
  ///
  /// In en, this message translates to:
  /// **'PR {ref} merged'**
  String ntfPrMerged(String ref);

  /// No description provided for @ntfMrMerged.
  ///
  /// In en, this message translates to:
  /// **'MR {ref} merged'**
  String ntfMrMerged(String ref);

  /// No description provided for @ntfPrClosed.
  ///
  /// In en, this message translates to:
  /// **'PR {ref} closed'**
  String ntfPrClosed(String ref);

  /// No description provided for @ntfMrClosed.
  ///
  /// In en, this message translates to:
  /// **'MR {ref} closed'**
  String ntfMrClosed(String ref);

  /// No description provided for @ntfPrGone.
  ///
  /// In en, this message translates to:
  /// **'PR {ref} no longer open'**
  String ntfPrGone(String ref);

  /// No description provided for @ntfMrGone.
  ///
  /// In en, this message translates to:
  /// **'MR {ref} no longer open'**
  String ntfMrGone(String ref);

  /// No description provided for @ntfCiPassed.
  ///
  /// In en, this message translates to:
  /// **'CI passed on {branch}'**
  String ntfCiPassed(String branch);

  /// No description provided for @ntfCiFailed.
  ///
  /// In en, this message translates to:
  /// **'CI failed on {branch}'**
  String ntfCiFailed(String branch);

  /// No description provided for @ntfCiPassedPr.
  ///
  /// In en, this message translates to:
  /// **'CI passed on {branch} ({ref})'**
  String ntfCiPassedPr(String branch, String ref);

  /// No description provided for @ntfCiFailedPr.
  ///
  /// In en, this message translates to:
  /// **'CI failed on {branch} ({ref})'**
  String ntfCiFailedPr(String branch, String ref);

  /// No description provided for @ntfBatch.
  ///
  /// In en, this message translates to:
  /// **'{summary}'**
  String ntfBatch(String summary);

  /// No description provided for @ntfBatchOpened.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} PR opened} other{{n} PRs opened}}'**
  String ntfBatchOpened(int n);

  /// No description provided for @ntfBatchOpenedMr.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} MR opened} other{{n} MRs opened}}'**
  String ntfBatchOpenedMr(int n);

  /// No description provided for @ntfBatchClosed.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} PR closed} other{{n} PRs closed}}'**
  String ntfBatchClosed(int n);

  /// No description provided for @ntfBatchClosedMr.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} MR closed} other{{n} MRs closed}}'**
  String ntfBatchClosedMr(int n);

  /// No description provided for @ntfBatchCiFailed.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{CI failed on {n} commit} other{CI failed on {n} commits}}'**
  String ntfBatchCiFailed(int n);

  /// No description provided for @ntfBatchCiPassed.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{CI passed on {n} commit} other{CI passed on {n} commits}}'**
  String ntfBatchCiPassed(int n);

  /// No description provided for @prefsTabNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get prefsTabNotifications;

  /// No description provided for @ntfMaster.
  ///
  /// In en, this message translates to:
  /// **'Desktop notifications'**
  String get ntfMaster;

  /// No description provided for @ntfEventLongOps.
  ///
  /// In en, this message translates to:
  /// **'Long-running operations finish'**
  String get ntfEventLongOps;

  /// No description provided for @ntfEventCi.
  ///
  /// In en, this message translates to:
  /// **'CI results'**
  String get ntfEventCi;

  /// No description provided for @ntfEventPullRequests.
  ///
  /// In en, this message translates to:
  /// **'Pull request changes'**
  String get ntfEventPullRequests;

  /// No description provided for @ntfLongOpThreshold.
  ///
  /// In en, this message translates to:
  /// **'Notify for operations longer than'**
  String get ntfLongOpThreshold;

  /// No description provided for @ntfLongOpSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String ntfLongOpSeconds(int n);

  /// No description provided for @ntfForgeHelp.
  ///
  /// In en, this message translates to:
  /// **'CI and pull request notifications cover every open pull request in the repository, plus the current branch. They check GitHub/GitLab in the background while Mergelio is not focused, and only for open repositories that have them turned on.'**
  String get ntfForgeHelp;

  /// No description provided for @ntfRepoSection.
  ///
  /// In en, this message translates to:
  /// **'Notifications for this repository'**
  String get ntfRepoSection;

  /// No description provided for @ntfRepoMasterOff.
  ///
  /// In en, this message translates to:
  /// **'Desktop notifications are off in the global settings, so nothing is shown until they are turned on.'**
  String get ntfRepoMasterOff;

  /// No description provided for @ntfUseGlobal.
  ///
  /// In en, this message translates to:
  /// **'Use global ({state})'**
  String ntfUseGlobal(String state);

  /// No description provided for @ntfOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get ntfOn;

  /// No description provided for @ntfOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get ntfOff;

  /// No description provided for @ntfNoForge.
  ///
  /// In en, this message translates to:
  /// **'No forge account for this repository — CI and pull request notifications can\'t run.'**
  String get ntfNoForge;

  /// No description provided for @prefsTabNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get prefsTabNetwork;

  /// No description provided for @proxyTitle.
  ///
  /// In en, this message translates to:
  /// **'Proxy for pull requests and update checks'**
  String get proxyTitle;

  /// No description provided for @proxyModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Same as git'**
  String get proxyModeAuto;

  /// No description provided for @proxyModeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get proxyModeManual;

  /// No description provided for @proxyModeOff.
  ///
  /// In en, this message translates to:
  /// **'No proxy'**
  String get proxyModeOff;

  /// No description provided for @proxyUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Proxy URL'**
  String get proxyUrlLabel;

  /// No description provided for @proxyStatusDirect.
  ///
  /// In en, this message translates to:
  /// **'Currently: direct connection'**
  String get proxyStatusDirect;

  /// No description provided for @proxyStatusDirectFrom.
  ///
  /// In en, this message translates to:
  /// **'Currently: direct connection, set by {setting}'**
  String proxyStatusDirectFrom(String setting);

  /// No description provided for @proxyStatusVia.
  ///
  /// In en, this message translates to:
  /// **'Currently: via {address}'**
  String proxyStatusVia(String address);

  /// No description provided for @proxyStatusViaFrom.
  ///
  /// In en, this message translates to:
  /// **'Currently: via {address}, from {setting}'**
  String proxyStatusViaFrom(String address, String setting);

  /// No description provided for @proxyStatusUnsupported.
  ///
  /// In en, this message translates to:
  /// **'{setting} names a SOCKS or https:// proxy, which Mergelio\'s own requests cannot use, so they go direct.'**
  String proxyStatusUnsupported(String setting);

  /// No description provided for @proxyAutoNote.
  ///
  /// In en, this message translates to:
  /// **'Uses http.proxy from git\'s global or system config, then the HTTPS_PROXY, http_proxy and ALL_PROXY environment variables, skipping hosts listed in NO_PROXY. A proxy set in one repository\'s config applies only to git commands in that repository.'**
  String get proxyAutoNote;

  /// No description provided for @proxyGuiEnvNote.
  ///
  /// In en, this message translates to:
  /// **'Apps opened from Finder or the Dock do not see variables exported in a shell profile. Set git\'s http.proxy to cover every launch.'**
  String get proxyGuiEnvNote;

  /// No description provided for @proxyGitNote.
  ///
  /// In en, this message translates to:
  /// **'Git\'s own commands — fetch, pull, push, clone — always follow git\'s configuration.'**
  String get proxyGitNote;

  /// No description provided for @proxyManualNote.
  ///
  /// In en, this message translates to:
  /// **'Every request goes through this proxy, including hosts listed in NO_PROXY.'**
  String get proxyManualNote;

  /// No description provided for @proxyCredentialsDropped.
  ///
  /// In en, this message translates to:
  /// **'The user name and password in {setting} cannot be sent: Mergelio needs both, with no \';\' in either and no \':\' in the user name. A proxy that requires them will refuse these requests.'**
  String proxyCredentialsDropped(String setting);

  /// No description provided for @proxyForGit.
  ///
  /// In en, this message translates to:
  /// **'Use this setting for git commands too'**
  String get proxyForGit;

  /// No description provided for @proxyForGitNote.
  ///
  /// In en, this message translates to:
  /// **'Fetch, pull, push and clone over https use this setting instead of git\'s own proxy configuration. A proxy git has configured for one specific URL still takes precedence, and ssh remotes are not affected.'**
  String get proxyForGitNote;

  /// No description provided for @proxyForGitTooOld.
  ///
  /// In en, this message translates to:
  /// **'Git {version} cannot take this setting; git 2.31 or later is needed, so git commands keep their own proxy configuration.'**
  String proxyForGitTooOld(String version);

  /// No description provided for @proxySshRemotes.
  ///
  /// In en, this message translates to:
  /// **'In {repo}, {remotes} {count, plural, one{connects} other{connect}} over ssh, which this setting does not cover: git sends ssh traffic straight to the server.'**
  String proxySshRemotes(int count, String repo, String remotes);

  /// No description provided for @convTitle.
  ///
  /// In en, this message translates to:
  /// **'CONVERSATION'**
  String get convTitle;

  /// No description provided for @convTitleCount.
  ///
  /// In en, this message translates to:
  /// **'CONVERSATION ({count})'**
  String convTitleCount(int count);

  /// No description provided for @convCommentsTitle.
  ///
  /// In en, this message translates to:
  /// **'COMMENTS'**
  String get convCommentsTitle;

  /// No description provided for @convCommentsTitleCount.
  ///
  /// In en, this message translates to:
  /// **'COMMENTS ({count})'**
  String convCommentsTitleCount(int count);

  /// No description provided for @convEmpty.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get convEmpty;

  /// No description provided for @convApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get convApproved;

  /// No description provided for @convChangesRequested.
  ///
  /// In en, this message translates to:
  /// **'Changes requested'**
  String get convChangesRequested;

  /// No description provided for @convCommented.
  ///
  /// In en, this message translates to:
  /// **'Commented'**
  String get convCommented;

  /// No description provided for @convDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get convDismissed;

  /// No description provided for @convApprovedBy.
  ///
  /// In en, this message translates to:
  /// **'Approved: {names}'**
  String convApprovedBy(String names);

  /// No description provided for @convChangesRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Changes requested: {names}'**
  String convChangesRequestedBy(String names);

  /// No description provided for @convOutdated.
  ///
  /// In en, this message translates to:
  /// **'Outdated'**
  String get convOutdated;

  /// No description provided for @convResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get convResolved;

  /// No description provided for @convTruncated.
  ///
  /// In en, this message translates to:
  /// **'Discussion shown up to {date}. Open in browser for the rest.'**
  String convTruncated(DateTime date);

  /// No description provided for @convTruncatedUndated.
  ///
  /// In en, this message translates to:
  /// **'Only part of the discussion is shown. Open in browser for the rest.'**
  String get convTruncatedUndated;

  /// No description provided for @convRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh conversation'**
  String get convRefresh;

  /// No description provided for @fwComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Leave a comment'**
  String get fwComposerHint;

  /// No description provided for @fwComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get fwComment;

  /// No description provided for @fwApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get fwApprove;

  /// No description provided for @fwRequestChanges.
  ///
  /// In en, this message translates to:
  /// **'Request changes'**
  String get fwRequestChanges;

  /// No description provided for @fwReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get fwReply;

  /// No description provided for @fwReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a reply'**
  String get fwReplyHint;

  /// No description provided for @fwSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get fwSend;

  /// No description provided for @fwPosted.
  ///
  /// In en, this message translates to:
  /// **'Comment posted'**
  String get fwPosted;

  /// No description provided for @fwReplied.
  ///
  /// In en, this message translates to:
  /// **'Reply posted'**
  String get fwReplied;

  /// No description provided for @fwApprovedDone.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get fwApprovedDone;

  /// No description provided for @fwChangesRequestedDone.
  ///
  /// In en, this message translates to:
  /// **'Changes requested'**
  String get fwChangesRequestedDone;

  /// No description provided for @fwFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not post to {forge}'**
  String fwFailed(String forge);

  /// No description provided for @fwBlockedOff.
  ///
  /// In en, this message translates to:
  /// **'Actions on the forge are off. Turn them on in Preferences → Credentials to comment and review here.'**
  String get fwBlockedOff;

  /// No description provided for @fwBlockedNoToken.
  ///
  /// In en, this message translates to:
  /// **'Add a {forge} token in Preferences → Credentials to comment and review here.'**
  String fwBlockedNoToken(String forge);

  /// No description provided for @fwBlockedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'This token can only read. Commenting and reviewing need the “{scope}” scope.'**
  String fwBlockedReadOnly(String scope);

  /// No description provided for @fwBlockedNoForge.
  ///
  /// In en, this message translates to:
  /// **'This repository is not on a forge Mergelio can write to.'**
  String get fwBlockedNoForge;

  /// No description provided for @fwCheckingAccess.
  ///
  /// In en, this message translates to:
  /// **'Checking what this token may do…'**
  String get fwCheckingAccess;

  /// No description provided for @fwErrForbidden.
  ///
  /// In en, this message translates to:
  /// **'{forge} refused: this token or account may not do that here.'**
  String fwErrForbidden(String forge);

  /// No description provided for @fwErrRejected.
  ///
  /// In en, this message translates to:
  /// **'{forge} declined: {reason}'**
  String fwErrRejected(String forge, String reason);

  /// No description provided for @fwErrRejectedNoReason.
  ///
  /// In en, this message translates to:
  /// **'{forge} declined the change.'**
  String fwErrRejectedNoReason(String forge);

  /// No description provided for @pfForgeWrites.
  ///
  /// In en, this message translates to:
  /// **'Allow actions on the forge'**
  String get pfForgeWrites;

  /// No description provided for @pfForgeWritesBody.
  ///
  /// In en, this message translates to:
  /// **'Lets Mergelio create pull and merge requests, comment, reply, submit reviews, merge, close or reopen them, re-run failed CI, and create, comment on, close, reopen and label issues with your token, each only when you click it. Off: Mergelio only reads from forges.'**
  String get pfForgeWritesBody;

  /// No description provided for @fwMaybeSent.
  ///
  /// In en, this message translates to:
  /// **'No answer in time — it may have been posted anyway. Check the conversation before sending again.'**
  String get fwMaybeSent;

  /// No description provided for @fwApprovedCommentFailed.
  ///
  /// In en, this message translates to:
  /// **'The comment was not posted: {reason}'**
  String fwApprovedCommentFailed(String reason);

  /// No description provided for @fwMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge…'**
  String get fwMerge;

  /// No description provided for @fwMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {label} into {target}?'**
  String fwMergeTitle(String label, String target);

  /// No description provided for @fwMergeMethodMerge.
  ///
  /// In en, this message translates to:
  /// **'Create a merge commit'**
  String get fwMergeMethodMerge;

  /// No description provided for @fwMergeMethodSquash.
  ///
  /// In en, this message translates to:
  /// **'Squash and merge'**
  String get fwMergeMethodSquash;

  /// No description provided for @fwMergeMethodRebase.
  ///
  /// In en, this message translates to:
  /// **'Rebase and merge'**
  String get fwMergeMethodRebase;

  /// No description provided for @fwMergeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get fwMergeConfirm;

  /// No description provided for @fwMergeForgeCommits.
  ///
  /// In en, this message translates to:
  /// **'{forge} makes the merge on its side — Mergelio commits nothing locally. Fetch afterwards to see it here. This cannot be undone from Mergelio.'**
  String fwMergeForgeCommits(String forge);

  /// No description provided for @fwMergedDone.
  ///
  /// In en, this message translates to:
  /// **'Merged'**
  String get fwMergedDone;

  /// No description provided for @fwMergeHeadMoved.
  ///
  /// In en, this message translates to:
  /// **'New commits were pushed since this review opened. Open the review again to merge what you have seen.'**
  String get fwMergeHeadMoved;

  /// No description provided for @fwMergeNoMethod.
  ///
  /// In en, this message translates to:
  /// **'This repository allows no merge method Mergelio can use.'**
  String get fwMergeNoMethod;

  /// No description provided for @fwClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get fwClose;

  /// No description provided for @fwReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get fwReopen;

  /// No description provided for @fwClosedDone.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get fwClosedDone;

  /// No description provided for @fwReopenedDone.
  ///
  /// In en, this message translates to:
  /// **'Reopened'**
  String get fwReopenedDone;

  /// No description provided for @fwRerun.
  ///
  /// In en, this message translates to:
  /// **'Re-run failed'**
  String get fwRerun;

  /// No description provided for @fwRerunDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Re-running 1 failed run} other{Re-running {count} failed runs}}'**
  String fwRerunDone(int count);

  /// No description provided for @fwRerunNothing.
  ///
  /// In en, this message translates to:
  /// **'No failed run here that {forge} can re-run'**
  String fwRerunNothing(String forge);

  /// No description provided for @fwRerunRefused.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 could not be re-run} other{{count} could not be re-run}}'**
  String fwRerunRefused(int count);

  /// No description provided for @fwErrDiffMoved.
  ///
  /// In en, this message translates to:
  /// **'{forge} now shows a different diff for this request. Open the review again to comment on what is there now.'**
  String fwErrDiffMoved(String forge);

  /// No description provided for @rcCommentOnLine.
  ///
  /// In en, this message translates to:
  /// **'Comment on line {line}'**
  String rcCommentOnLine(int line);

  /// No description provided for @rcCommentOnLines.
  ///
  /// In en, this message translates to:
  /// **'Comment on lines {start}–{end}'**
  String rcCommentOnLines(int start, int end);

  /// No description provided for @rcCommentThisLine.
  ///
  /// In en, this message translates to:
  /// **'Comment on this line'**
  String get rcCommentThisLine;

  /// No description provided for @rcCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Comment on these lines'**
  String get rcCommentHint;

  /// No description provided for @rcAddToReview.
  ///
  /// In en, this message translates to:
  /// **'Add to review'**
  String get rcAddToReview;

  /// No description provided for @rcSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get rcSave;

  /// No description provided for @rcEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get rcEdit;

  /// No description provided for @rcDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get rcDelete;

  /// No description provided for @rcPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get rcPending;

  /// No description provided for @rcPendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 comment pending} other{{count} comments pending}}'**
  String rcPendingCount(int count);

  /// No description provided for @rcSubmitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit review…'**
  String get rcSubmitReview;

  /// No description provided for @rcDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get rcDiscard;

  /// No description provided for @rcDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard pending comments?'**
  String get rcDiscardTitle;

  /// No description provided for @rcDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The comment you wrote will be lost.} other{The {count} comments you wrote will be lost.}}'**
  String rcDiscardBody(int count);

  /// No description provided for @rcStale.
  ///
  /// In en, this message translates to:
  /// **'Written on another version of this request, so they can no longer be sent. Copy what you need, then discard them.'**
  String get rcStale;

  /// No description provided for @rcSubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'Review {label}'**
  String rcSubmitTitle(String label);

  /// No description provided for @rcSummaryHint.
  ///
  /// In en, this message translates to:
  /// **'Summary (optional)'**
  String get rcSummaryHint;

  /// No description provided for @rcSummaryNeeded.
  ///
  /// In en, this message translates to:
  /// **'Requesting changes needs a summary.'**
  String get rcSummaryNeeded;

  /// No description provided for @rcSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get rcSubmit;

  /// No description provided for @rcSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Review submitted'**
  String get rcSubmitted;

  /// No description provided for @rcDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard the comment you are writing?'**
  String get rcDropTitle;

  /// No description provided for @rcDropBody.
  ///
  /// In en, this message translates to:
  /// **'What you have written in it will be lost.'**
  String get rcDropBody;

  /// No description provided for @fwErrDraftsPending.
  ///
  /// In en, this message translates to:
  /// **'You have unpublished draft comments on this request in {forge}. Publish or delete them there first — sending this review would publish them too.'**
  String fwErrDraftsPending(String forge);

  /// No description provided for @rcSubmitDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit without the comment you are writing?'**
  String get rcSubmitDropTitle;

  /// No description provided for @rcSubmitDropBody.
  ///
  /// In en, this message translates to:
  /// **'It is not part of the review yet and will be lost. Add or save it first to send it with the others.'**
  String get rcSubmitDropBody;

  /// No description provided for @rcSubmitDropConfirm.
  ///
  /// In en, this message translates to:
  /// **'Submit without it'**
  String get rcSubmitDropConfirm;

  /// No description provided for @rcWhyTwoDot.
  ///
  /// In en, this message translates to:
  /// **'Line comments are written in the “{mode}” view — the one that shows the request\'s own diff.'**
  String rcWhyTwoDot(String mode);

  /// No description provided for @cprTitlePr.
  ///
  /// In en, this message translates to:
  /// **'Create pull request'**
  String get cprTitlePr;

  /// No description provided for @cprTitleMr.
  ///
  /// In en, this message translates to:
  /// **'Create merge request'**
  String get cprTitleMr;

  /// No description provided for @cprTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get cprTitleLabel;

  /// No description provided for @cprDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get cprDescriptionLabel;

  /// No description provided for @cprTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Target branch'**
  String get cprTargetHint;

  /// No description provided for @cprDraft.
  ///
  /// In en, this message translates to:
  /// **'Create as draft'**
  String get cprDraft;

  /// No description provided for @cprPublishNote.
  ///
  /// In en, this message translates to:
  /// **'{branch} is not on origin yet. It will be pushed there first, and set to track it.'**
  String cprPublishNote(String branch);

  /// No description provided for @cprPushAhead.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Push 1 new commit first} other{Push {count} new commits first}}'**
  String cprPushAhead(int count);

  /// No description provided for @cprCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get cprCreate;

  /// No description provided for @cprPushAndCreate.
  ///
  /// In en, this message translates to:
  /// **'Push and create'**
  String get cprPushAndCreate;

  /// No description provided for @cprOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get cprOpenInBrowser;

  /// No description provided for @cprCreatedPr.
  ///
  /// In en, this message translates to:
  /// **'Pull request #{number} created'**
  String cprCreatedPr(int number);

  /// No description provided for @cprCreatedMr.
  ///
  /// In en, this message translates to:
  /// **'Merge request !{number} created'**
  String cprCreatedMr(int number);

  /// No description provided for @cprOpenReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get cprOpenReview;

  /// No description provided for @cprMaybeCreatedPr.
  ///
  /// In en, this message translates to:
  /// **'No answer in time — it may have been created anyway. Check the pull requests before creating it again.'**
  String get cprMaybeCreatedPr;

  /// No description provided for @cprMaybeCreatedMr.
  ///
  /// In en, this message translates to:
  /// **'No answer in time — it may have been created anyway. Check the merge requests before creating it again.'**
  String get cprMaybeCreatedMr;

  /// No description provided for @actPushBranch.
  ///
  /// In en, this message translates to:
  /// **'Push {branch}'**
  String actPushBranch(String branch);

  /// No description provided for @cprOriginLacks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Origin does not have 1 commit of {branch} yet — the request page shows only what origin has} other{Origin does not have {count} commits of {branch} yet — the request page shows only what origin has}}'**
  String cprOriginLacks(int count, String branch);

  /// No description provided for @cprPush.
  ///
  /// In en, this message translates to:
  /// **'Push'**
  String get cprPush;

  /// No description provided for @cprAccessUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not check what the {forge} token may do, so the request page opened instead'**
  String cprAccessUnknown(String forge);

  /// No description provided for @cprOpenedInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Opened in your browser'**
  String get cprOpenedInBrowser;

  /// No description provided for @cprHintOffPr.
  ///
  /// In en, this message translates to:
  /// **'To create pull requests in Mergelio, turn on “Allow actions on the forge” in Preferences → Credentials.'**
  String get cprHintOffPr;

  /// No description provided for @cprHintOffMr.
  ///
  /// In en, this message translates to:
  /// **'To create merge requests in Mergelio, turn on “Allow actions on the forge” in Preferences → Credentials.'**
  String get cprHintOffMr;

  /// No description provided for @cprHintNoTokenPr.
  ///
  /// In en, this message translates to:
  /// **'To create pull requests in Mergelio, add a {forge} token in Preferences → Credentials.'**
  String cprHintNoTokenPr(String forge);

  /// No description provided for @cprHintNoTokenMr.
  ///
  /// In en, this message translates to:
  /// **'To create merge requests in Mergelio, add a {forge} token in Preferences → Credentials.'**
  String cprHintNoTokenMr(String forge);

  /// No description provided for @cprHintReadOnlyPr.
  ///
  /// In en, this message translates to:
  /// **'This token can only read. Creating pull requests in Mergelio needs the “{scope}” scope.'**
  String cprHintReadOnlyPr(String scope);

  /// No description provided for @cprHintReadOnlyMr.
  ///
  /// In en, this message translates to:
  /// **'This token can only read. Creating merge requests in Mergelio needs the “{scope}” scope.'**
  String cprHintReadOnlyMr(String scope);

  /// No description provided for @ixClose.
  ///
  /// In en, this message translates to:
  /// **'Close issue'**
  String get ixClose;

  /// No description provided for @ixReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen issue'**
  String get ixReopen;

  /// No description provided for @ixClosedDone.
  ///
  /// In en, this message translates to:
  /// **'Issue closed'**
  String get ixClosedDone;

  /// No description provided for @ixReopenedDone.
  ///
  /// In en, this message translates to:
  /// **'Issue reopened'**
  String get ixReopenedDone;

  /// No description provided for @ixLabels.
  ///
  /// In en, this message translates to:
  /// **'Labels…'**
  String get ixLabels;

  /// No description provided for @ixLabelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Labels on #{number}'**
  String ixLabelsTitle(int number);

  /// No description provided for @ixLabelsNone.
  ///
  /// In en, this message translates to:
  /// **'This repository has no labels yet. Labels are created on the forge.'**
  String get ixLabelsNone;

  /// No description provided for @ixLabelsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get ixLabelsSave;

  /// No description provided for @ixLabelsDone.
  ///
  /// In en, this message translates to:
  /// **'Labels updated'**
  String get ixLabelsDone;

  /// No description provided for @ixNew.
  ///
  /// In en, this message translates to:
  /// **'New issue'**
  String get ixNew;

  /// No description provided for @ixCreated.
  ///
  /// In en, this message translates to:
  /// **'Issue #{number} created'**
  String ixCreated(int number);

  /// No description provided for @ixOpenIssue.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get ixOpenIssue;

  /// No description provided for @ixMaybeCreated.
  ///
  /// In en, this message translates to:
  /// **'No answer in time — it may have been created anyway. Check the issues before creating it again.'**
  String get ixMaybeCreated;

  /// No description provided for @ixAccessUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not check what the {forge} token may do, so the new issue page opened instead'**
  String ixAccessUnknown(String forge);

  /// No description provided for @ixHintOff.
  ///
  /// In en, this message translates to:
  /// **'To create issues in Mergelio, turn on “Allow actions on the forge” in Preferences → Credentials.'**
  String get ixHintOff;

  /// No description provided for @ixHintNoToken.
  ///
  /// In en, this message translates to:
  /// **'To create issues in Mergelio, add a {forge} token in Preferences → Credentials.'**
  String ixHintNoToken(String forge);

  /// No description provided for @ixHintReadOnly.
  ///
  /// In en, this message translates to:
  /// **'This token can only read. Creating issues in Mergelio needs the “{scope}” scope.'**
  String ixHintReadOnly(String scope);

  /// No description provided for @forgeCouldNotOpenNewIssue.
  ///
  /// In en, this message translates to:
  /// **'Could not open the new issue page in your browser'**
  String get forgeCouldNotOpenNewIssue;

  /// No description provided for @prefsTabAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get prefsTabAi;

  /// No description provided for @aiOllamaTitle.
  ///
  /// In en, this message translates to:
  /// **'Local models (Ollama)'**
  String get aiOllamaTitle;

  /// No description provided for @aiOllamaEnable.
  ///
  /// In en, this message translates to:
  /// **'Use local Ollama models'**
  String get aiOllamaEnable;

  /// No description provided for @aiOllamaEnableHint.
  ///
  /// In en, this message translates to:
  /// **'Mergelio talks only to the Ollama server at the address below. Nothing is contacted while this is off.'**
  String get aiOllamaEnableHint;

  /// No description provided for @aiOllamaAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get aiOllamaAddress;

  /// No description provided for @aiOllamaAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an http:// or https:// address without a user name or password, such as http://localhost:11434'**
  String get aiOllamaAddressInvalid;

  /// No description provided for @aiOllamaChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get aiOllamaChecking;

  /// No description provided for @aiOllamaConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected — Ollama {version}'**
  String aiOllamaConnected(String version);

  /// No description provided for @aiOllamaUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Ollama is not running at {address}'**
  String aiOllamaUnreachable(String address);

  /// No description provided for @aiOllamaNotOllama.
  ///
  /// In en, this message translates to:
  /// **'Something answered at this address, but it is not Ollama'**
  String get aiOllamaNotOllama;

  /// No description provided for @aiOllamaHttpError.
  ///
  /// In en, this message translates to:
  /// **'The server answered with HTTP {code}. If Ollama is behind a proxy, check that it lets requests through.'**
  String aiOllamaHttpError(int code);

  /// No description provided for @aiOllamaRefresh.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get aiOllamaRefresh;

  /// No description provided for @aiOllamaModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get aiOllamaModel;

  /// No description provided for @aiOllamaNoModels.
  ///
  /// In en, this message translates to:
  /// **'No models downloaded yet. Run “ollama pull <model>” in a terminal, then check again.'**
  String get aiOllamaNoModels;

  /// No description provided for @aiOllamaModelsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not list the downloaded models'**
  String get aiOllamaModelsFailed;

  /// No description provided for @aiOllamaModelNone.
  ///
  /// In en, this message translates to:
  /// **'Choose a model'**
  String get aiOllamaModelNone;

  /// No description provided for @aiOllamaModelMissing.
  ///
  /// In en, this message translates to:
  /// **'{model} is no longer downloaded on this server'**
  String aiOllamaModelMissing(String model);

  /// No description provided for @aiGenButton.
  ///
  /// In en, this message translates to:
  /// **'Write message with AI'**
  String get aiGenButton;

  /// No description provided for @aiGenTitle.
  ///
  /// In en, this message translates to:
  /// **'Writing commit message'**
  String get aiGenTitle;

  /// No description provided for @aiGenWorking.
  ///
  /// In en, this message translates to:
  /// **'{model} is writing the message…'**
  String aiGenWorking(String model);

  /// No description provided for @aiGenRemote.
  ///
  /// In en, this message translates to:
  /// **'Your changes are sent to {host} for this.'**
  String aiGenRemote(String host);

  /// No description provided for @aiGenFailed.
  ///
  /// In en, this message translates to:
  /// **'No message was written: {reason}'**
  String aiGenFailed(String reason);

  /// No description provided for @aiGenNothing.
  ///
  /// In en, this message translates to:
  /// **'the model\'s answer had no message in it'**
  String get aiGenNothing;

  /// No description provided for @aiGenOwnTitle.
  ///
  /// In en, this message translates to:
  /// **'Write the message yourself'**
  String get aiGenOwnTitle;

  /// No description provided for @aiGenOwnHint.
  ///
  /// In en, this message translates to:
  /// **'This is the message git made by joining the squashed commits. Change it, or keep it as it is.'**
  String get aiGenOwnHint;

  /// No description provided for @aiGenKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep git\'s message'**
  String get aiGenKeep;

  /// No description provided for @aiGenProgress.
  ///
  /// In en, this message translates to:
  /// **'Squashed commit {index} of {count}: {subject}'**
  String aiGenProgress(int index, int count, String subject);

  /// No description provided for @rbAiSquash.
  ///
  /// In en, this message translates to:
  /// **'Write squashed commit messages with AI'**
  String get rbAiSquash;

  /// No description provided for @rbAiSquashHint.
  ///
  /// In en, this message translates to:
  /// **'When the rebase is done, {model} writes a new message for each commit made with squash. You can cancel it and write your own.'**
  String rbAiSquashHint(String model);

  /// No description provided for @aiMergeButton.
  ///
  /// In en, this message translates to:
  /// **'Suggest a merge with AI'**
  String get aiMergeButton;

  /// No description provided for @aiMergeAll.
  ///
  /// In en, this message translates to:
  /// **'Suggest all with AI'**
  String get aiMergeAll;

  /// No description provided for @aiMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merging the conflict'**
  String get aiMergeTitle;

  /// No description provided for @aiMergeWorking.
  ///
  /// In en, this message translates to:
  /// **'{model} is merging the conflict…'**
  String aiMergeWorking(String model);

  /// No description provided for @aiMergeSuggestion.
  ///
  /// In en, this message translates to:
  /// **'AI suggestion — check it, then use it or change it. Nothing is resolved until you do.'**
  String get aiMergeSuggestion;

  /// No description provided for @aiMergeProgress.
  ///
  /// In en, this message translates to:
  /// **'Conflict {index} of {count} in {path}'**
  String aiMergeProgress(int index, int count, String path);

  /// No description provided for @mergeLineByLine.
  ///
  /// In en, this message translates to:
  /// **'Each line was changed on one side only, so this is merged line by line from the base. Check it, then use it.'**
  String get mergeLineByLine;

  /// No description provided for @aiMergeReplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace your edit?'**
  String get aiMergeReplaceTitle;

  /// No description provided for @aiMergeReplaceBody.
  ///
  /// In en, this message translates to:
  /// **'The result for this conflict has changes of yours. A new suggestion replaces them.'**
  String get aiMergeReplaceBody;

  /// No description provided for @aiMergeReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get aiMergeReplace;

  /// No description provided for @insTitle.
  ///
  /// In en, this message translates to:
  /// **'Repository insights'**
  String get insTitle;

  /// No description provided for @insPaletteOpen.
  ///
  /// In en, this message translates to:
  /// **'Repository insights…'**
  String get insPaletteOpen;

  /// No description provided for @insPeriodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get insPeriodAll;

  /// No description provided for @insPeriodYear.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get insPeriodYear;

  /// No description provided for @insPeriodQuarter.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get insPeriodQuarter;

  /// No description provided for @insPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get insPeriodMonth;

  /// No description provided for @insStatCommits.
  ///
  /// In en, this message translates to:
  /// **'Commits'**
  String get insStatCommits;

  /// No description provided for @insStatContributors.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get insStatContributors;

  /// No description provided for @insStatLines.
  ///
  /// In en, this message translates to:
  /// **'Lines changed'**
  String get insStatLines;

  /// No description provided for @insStatFiles.
  ///
  /// In en, this message translates to:
  /// **'Files changed'**
  String get insStatFiles;

  /// No description provided for @insActivity.
  ///
  /// In en, this message translates to:
  /// **'Commit activity'**
  String get insActivity;

  /// No description provided for @insPerWeek.
  ///
  /// In en, this message translates to:
  /// **'per week'**
  String get insPerWeek;

  /// No description provided for @insPerMonth.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get insPerMonth;

  /// No description provided for @insPerYear.
  ///
  /// In en, this message translates to:
  /// **'per year'**
  String get insPerYear;

  /// No description provided for @insLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the history.'**
  String get insLoadFailed;

  /// No description provided for @insRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get insRetry;

  /// No description provided for @insWeekOf.
  ///
  /// In en, this message translates to:
  /// **'Week of {date}'**
  String insWeekOf(String date);

  /// No description provided for @insCommitCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} commit} other{{count} commits}}'**
  String insCommitCount(int count);

  /// No description provided for @insContributors.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get insContributors;

  /// No description provided for @insFiles.
  ///
  /// In en, this message translates to:
  /// **'Most changed files'**
  String get insFiles;

  /// No description provided for @insShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String insShowAll(int count);

  /// No description provided for @insShowFewer.
  ///
  /// In en, this message translates to:
  /// **'Show fewer'**
  String get insShowFewer;

  /// No description provided for @insOnlyAuthor.
  ///
  /// In en, this message translates to:
  /// **'Show only this person\'s work'**
  String get insOnlyAuthor;

  /// No description provided for @insShowEveryone.
  ///
  /// In en, this message translates to:
  /// **'Show everyone'**
  String get insShowEveryone;

  /// No description provided for @insEmpty.
  ///
  /// In en, this message translates to:
  /// **'No commits in this period.'**
  String get insEmpty;

  /// No description provided for @insFootnote.
  ///
  /// In en, this message translates to:
  /// **'Merge commits are not counted. Dates are when each change was written (author date). Names follow the repository\'s .mailmap.'**
  String get insFootnote;

  /// No description provided for @insTruncated.
  ///
  /// In en, this message translates to:
  /// **'Only the latest {count} commits are counted.'**
  String insTruncated(String count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'pl',
    'pt',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
