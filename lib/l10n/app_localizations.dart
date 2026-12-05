import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
    Locale('tr'),
  ];

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Every little step,\na new discovery.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calm, playful learning at your child’s own pace.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeLearnPlaying.
  ///
  /// In en, this message translates to:
  /// **'Your child learns while playing'**
  String get welcomeLearnPlaying;

  /// No description provided for @welcomeTopics.
  ///
  /// In en, this message translates to:
  /// **'Animals, colors, numbers'**
  String get welcomeTopics;

  /// No description provided for @welcomeOwnPace.
  ///
  /// In en, this message translates to:
  /// **'Adjusts to your child\'s age'**
  String get welcomeOwnPace;

  /// No description provided for @noAdsOffline.
  ///
  /// In en, this message translates to:
  /// **'No ads.'**
  String get noAdsOffline;

  /// No description provided for @homeFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get homeFamily;

  /// No description provided for @homeGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get homeGames;

  /// No description provided for @homeFamilyHint.
  ///
  /// In en, this message translates to:
  /// **'Family area (opens a parent check)'**
  String get homeFamilyHint;

  /// Child home greeting with the local profile nickname.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String greeting(String name);

  /// No description provided for @homeNewBadge.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get homeNewBadge;

  /// Count of available games shown on a theme card.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 games} one{{count} game} other{{count} games}}'**
  String homeThemeGameCount(int count);

  /// No description provided for @storiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get storiesTitle;

  /// Count of stories shown on the Stories card.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 stories} one{{count} story} other{{count} stories}}'**
  String storiesCount(int count);

  /// No description provided for @storyNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get storyNext;

  /// No description provided for @themeBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get themeBack;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @themeNoUnlockedGames.
  ///
  /// In en, this message translates to:
  /// **'No unlocked games at this level. Try Easy.'**
  String get themeNoUnlockedGames;

  /// No description provided for @parentGateTitle.
  ///
  /// In en, this message translates to:
  /// **'Family area'**
  String get parentGateTitle;

  /// No description provided for @parentGateEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get parentGateEnterPin;

  /// No description provided for @parentGateContinuePrompt.
  ///
  /// In en, this message translates to:
  /// **'To continue'**
  String get parentGateContinuePrompt;

  /// No description provided for @parentGateWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Try your PIN again.'**
  String get parentGateWrongPin;

  /// No description provided for @parentGateWrongMath.
  ///
  /// In en, this message translates to:
  /// **'Try the new question.'**
  String get parentGateWrongMath;

  /// No description provided for @parentGateForgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN'**
  String get parentGateForgotPin;

  /// No description provided for @parentGateCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get parentGateCancel;

  /// No description provided for @onboardingSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get onboardingSaveError;

  /// Final onboarding heading with the child's chosen nickname.
  ///
  /// In en, this message translates to:
  /// **'Ready, {name}!'**
  String onboardingReadyTitle(String name);

  /// No description provided for @onboardingFamilyHint.
  ///
  /// In en, this message translates to:
  /// **'You can adjust these in the Family area.'**
  String get onboardingFamilyHint;

  /// No description provided for @onboardingSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get onboardingSaving;

  /// No description provided for @onboardingPlay.
  ///
  /// In en, this message translates to:
  /// **'Let’s play'**
  String get onboardingPlay;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingNicknameHint.
  ///
  /// In en, this message translates to:
  /// **'A nickname is all we need.'**
  String get onboardingNicknameHint;

  /// Current onboarding survey question and total question count.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String onboardingStepCount(int current, int total);

  /// No description provided for @surveyPreviousOption.
  ///
  /// In en, this message translates to:
  /// **'Previous option'**
  String get surveyPreviousOption;

  /// No description provided for @surveyNextOption.
  ///
  /// In en, this message translates to:
  /// **'Next option'**
  String get surveyNextOption;

  /// Visible position and total in the horizontal survey option pager.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String surveyOptionCount(int current, int total);

  /// Accessible position in the horizontal survey option pager.
  ///
  /// In en, this message translates to:
  /// **'Option {current} of {total}'**
  String surveyOptionProgress(int current, int total);

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @familyAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Family account'**
  String get familyAccountTitle;

  /// No description provided for @familyAccountSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in with Google.'**
  String get familyAccountSignedIn;

  /// No description provided for @familyAccountSignedInApple.
  ///
  /// In en, this message translates to:
  /// **'Signed in with Apple.'**
  String get familyAccountSignedInApple;

  /// No description provided for @familyAccountSignedInEmail.
  ///
  /// In en, this message translates to:
  /// **'Signed in with e-mail.'**
  String get familyAccountSignedInEmail;

  /// No description provided for @familyAccountSignInDone.
  ///
  /// In en, this message translates to:
  /// **'You\'re signed in.'**
  String get familyAccountSignInDone;

  /// No description provided for @familyAccountLocalProgress.
  ///
  /// In en, this message translates to:
  /// **'Detailed progress stays on this device. Daily summary sharing requires separate permission below.'**
  String get familyAccountLocalProgress;

  /// No description provided for @familyAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get familyAccountSignIn;

  /// No description provided for @appleSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get appleSignIn;

  /// No description provided for @familyAccountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get familyAccountSignOut;

  /// No description provided for @familyAccountCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled.'**
  String get familyAccountCancelled;

  /// No description provided for @familyAccountOffline.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Check the internet connection and try again.'**
  String get familyAccountOffline;

  /// No description provided for @familyAccountConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is not available right now.'**
  String get familyAccountConfiguration;

  /// No description provided for @familyAccountTimeout.
  ///
  /// In en, this message translates to:
  /// **'Sign-in timed out. Please try again.'**
  String get familyAccountTimeout;

  /// No description provided for @familyAccountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is unavailable right now. Please try again later.'**
  String get familyAccountUnavailable;

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Credits and licenses'**
  String get creditsTitle;

  /// No description provided for @creditsLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not load credits.'**
  String get creditsLoadFailure;

  /// No description provided for @creditsAnimalRecordings.
  ///
  /// In en, this message translates to:
  /// **'Natural sounds'**
  String get creditsAnimalRecordings;

  /// No description provided for @creditsRealPhotographs.
  ///
  /// In en, this message translates to:
  /// **'Real photographs'**
  String get creditsRealPhotographs;

  /// No description provided for @creditsAdaptationLicense.
  ///
  /// In en, this message translates to:
  /// **'Adaptation license'**
  String get creditsAdaptationLicense;

  /// No description provided for @creditsAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get creditsAuthor;

  /// No description provided for @creditsLicense.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get creditsLicense;

  /// No description provided for @creditsPreviousImageCredit.
  ///
  /// In en, this message translates to:
  /// **'Previous image credit'**
  String get creditsPreviousImageCredit;

  /// No description provided for @creditsSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get creditsSource;

  /// No description provided for @creditsLicenseLink.
  ///
  /// In en, this message translates to:
  /// **'License link'**
  String get creditsLicenseLink;

  /// No description provided for @creditsChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get creditsChanges;

  /// No description provided for @creditsImagePreparedForAppUse.
  ///
  /// In en, this message translates to:
  /// **'Image prepared for app use.'**
  String get creditsImagePreparedForAppUse;

  /// No description provided for @creditsAudioEditedForInAppPlayback.
  ///
  /// In en, this message translates to:
  /// **'Audio edited for in-app playback.'**
  String get creditsAudioEditedForInAppPlayback;

  /// No description provided for @creditsPreviousRecord.
  ///
  /// In en, this message translates to:
  /// **'Previous record'**
  String get creditsPreviousRecord;

  /// No description provided for @creditsNextRecord.
  ///
  /// In en, this message translates to:
  /// **'Next record'**
  String get creditsNextRecord;

  /// Accessible position across credit records and the current record's detail pages.
  ///
  /// In en, this message translates to:
  /// **'Record {record} of {recordTotal}, detail {detail} of {detailTotal}'**
  String creditsRecordDetailProgress(
    int record,
    int recordTotal,
    int detail,
    int detailTotal,
  );

  /// No description provided for @creditsLicensesLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'License information could not be loaded.'**
  String get creditsLicensesLoadFailure;

  /// No description provided for @creditsLicensesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No registered licenses.'**
  String get creditsLicensesEmpty;

  /// No description provided for @familyNewsHeading.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get familyNewsHeading;

  /// No description provided for @creditsOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source software licenses'**
  String get creditsOpenSourceLicenses;

  /// No description provided for @summarySyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync daily summaries'**
  String get summarySyncTitle;

  /// No description provided for @summarySyncDescription.
  ///
  /// In en, this message translates to:
  /// **'Only daily time and the number of rounds go to the cloud. Your child\'s answers are not sent.'**
  String get summarySyncDescription;

  /// No description provided for @summarySyncRequirements.
  ///
  /// In en, this message translates to:
  /// **'Parent access, a profile and a signed-in account are required to sync.'**
  String get summarySyncRequirements;

  /// No description provided for @summarySyncConsent.
  ///
  /// In en, this message translates to:
  /// **'I allow daily summary sharing for this account and profile.'**
  String get summarySyncConsent;

  /// No description provided for @summarySyncManualNotice.
  ///
  /// In en, this message translates to:
  /// **'Sync starts only with the button below. Turning permission off clears the summary on this phone; it does not delete cloud data.'**
  String get summarySyncManualNotice;

  /// No description provided for @summarySyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get summarySyncNow;

  /// Separate imported daily aggregate snapshot; savedAt retains the existing local DateTime string.
  ///
  /// In en, this message translates to:
  /// **'Synced snapshot on device: {count} records. Saved: {savedAt}'**
  String summarySyncSnapshot(int count, String savedAt);

  /// No description provided for @summarySyncCapacity.
  ///
  /// In en, this message translates to:
  /// **'There are too many records; some could not be sent. The records on this phone are kept.'**
  String get summarySyncCapacity;

  /// No description provided for @summarySyncUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sync could not finish. The connection or server may be unavailable. Local records are preserved.'**
  String get summarySyncUnavailable;

  /// No description provided for @subscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get subscriptionTitle;

  /// No description provided for @subscriptionAllGames.
  ///
  /// In en, this message translates to:
  /// **'All games and difficulty levels'**
  String get subscriptionAllGames;

  /// No description provided for @subscriptionProfiles.
  ///
  /// In en, this message translates to:
  /// **'Up to five child profiles'**
  String get subscriptionProfiles;

  /// No description provided for @subscriptionAdFree.
  ///
  /// In en, this message translates to:
  /// **'Detailed progress reports'**
  String get subscriptionAdFree;

  /// No description provided for @subscriptionActive.
  ///
  /// In en, this message translates to:
  /// **'Your Premium access is active.'**
  String get subscriptionActive;

  /// No description provided for @subscriptionMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subscriptionMonthly;

  /// No description provided for @subscriptionYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get subscriptionYearly;

  /// No description provided for @subscriptionWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment…'**
  String get subscriptionWaiting;

  /// No description provided for @subscriptionStoreError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the store. Please try again later.'**
  String get subscriptionStoreError;

  /// No description provided for @subscriptionManage.
  ///
  /// In en, this message translates to:
  /// **'Manage / cancel subscription'**
  String get subscriptionManage;

  /// No description provided for @playTimeBreakTitle.
  ///
  /// In en, this message translates to:
  /// **'That’s enough for today. You did great!'**
  String get playTimeBreakTitle;

  /// No description provided for @playTimeBreakSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let’s take a little break now.'**
  String get playTimeBreakSubtitle;

  /// No description provided for @playTimeHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get playTimeHome;

  /// No description provided for @playTimeExtendHint.
  ///
  /// In en, this message translates to:
  /// **'Unlock the parent gate to add 10 minutes'**
  String get playTimeExtendHint;

  /// No description provided for @playTimeExtend.
  ///
  /// In en, this message translates to:
  /// **'Parent: add 10 minutes'**
  String get playTimeExtend;

  /// Current page and total pages in the compact play-time break flow.
  ///
  /// In en, this message translates to:
  /// **'Break · {current} of {total}'**
  String playTimeBreakPageCount(int current, int total);

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get familyCancel;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Use multiplication'**
  String get familyUseMultiplication;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Enter the same four digits twice.'**
  String get familyEnterTheSameFourDigitsTwice;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get familySave;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Parent PIN'**
  String get familyParentPin;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'4-digit PIN'**
  String get family4DigitPin;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Repeat PIN'**
  String get familyRepeatPin;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Every step matters'**
  String get familyEveryStepMatters;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Your child is exploring at their own pace.'**
  String get familyYourChildIsExploringAtTheir;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Stars today'**
  String get familyStarsToday;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Rounds completed today'**
  String get familyRoundsCompletedToday;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Minutes today'**
  String get familyMinutesToday;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Stages this week'**
  String get familyStagesThisWeek;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Independent answers'**
  String get familyIndependentAnswers;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get familyLast7Days;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Play time (min)'**
  String get familyPlayTimeMinutes;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Correct on their own (%)'**
  String get familyIndependentFirstAnswers;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Charts fill in after the first game.'**
  String get familyProgressWillAppearHereAfterThe;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Answer time (sec)'**
  String get familyAttentionDailyAverageSeconds;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'First answer'**
  String get familyFirstResponse;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get familyS;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Waiting without an answer'**
  String get familyIdleTime;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Time in the background is excluded.'**
  String get familyTimeInTheBackgroundIsExcluded;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get familySkillAreas;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Independent first answers in the last 7 days'**
  String get familyIndependentFirstAnswersInTheLast;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get familyNoRecordsYet;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stage} other{{count} stages}}'**
  String familyCountStages(int count);

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'points · compared with the previous week'**
  String get familyPointsComparedWithThePreviousWeek;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get familyItems;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'On their own: last 3 answers right without hints. Support: needed help in 2 of the last 3 rounds.'**
  String get familyIndependentLastThreeAnswersWithoutHints;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Knows on their own'**
  String get familyIndependentlyAnswered;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Needs more help'**
  String get familyItemsNeedingMoreSupport;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Shown after three tries.'**
  String get familyItemsAppearHereAfterAtLeast;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'{count} stages · latest {streak} answers independent'**
  String familyCountStagesLatestStreakAnswersIndependent(int count, int streak);

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Progress by theme'**
  String get familyProgressByTheme;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Daily screen time limit'**
  String get familyDailyScreenTimeLimit;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'A break screen opens when time is up.'**
  String get familyCountsActivePlayTimeABreak;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get familyOff;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get familyMinutes;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Remaining today: {minutes, plural, =1{1 minute} other{{minutes} minutes}}'**
  String familyRemainingTodayMinutesMinutes(int minutes);

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Add 10 minutes for today'**
  String get familyAdd10MinutesForToday;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Default difficulty'**
  String get familyDefaultDifficulty;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Automatic by theme'**
  String get familyAutomaticThemeSelection;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get familyEasy;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get familyMedium;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get familyHard;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Hard level is Premium.'**
  String get familyAppliesToNewRoundsHardLevel;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Round length'**
  String get familyRoundLength;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Based on the starting survey'**
  String get familySurveyDifficultySetting;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'stages'**
  String get familyStages;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Hint delay'**
  String get familyHintDelay;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Automatic / per item'**
  String get familyAutomaticPerItem;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Timed hints off'**
  String get familyTimedHintsOff;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get familySeconds;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Next round behavior'**
  String get familyNextRoundBehavior;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Fade incorrect choices after 2 mistakes'**
  String get familyFadeIncorrectChoicesAfter2Mistakes;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Applies from the next round.'**
  String get familyAppliesToTheNextRoundIncorrect;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Daily minute goal'**
  String get familyDailyMinuteGoal;

  /// Accessible summary of today's minutes and goal.
  ///
  /// In en, this message translates to:
  /// **'Today’s goal: {minutes} / {goal} minutes'**
  String familyTodayGoalProgress(double minutes, int goal);

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'A goal only; play is not limited.'**
  String get familyAnOptionalReminderItDoesNot;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get familyMin;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get familyUpdate;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'A new version is available. You can update through Google Play.'**
  String get familyANewVersionIsAvailableYou;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Parent gate'**
  String get familyParentGate;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Multiplication question'**
  String get familyMultiplicationQuestion;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Introduce new items first'**
  String get familyIntroduceNewItemsFirst;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'One card first, then choices.'**
  String get familyShowOneCardFirstThenOffer;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Automatic difficulty suggestion'**
  String get familyAdaptiveDifficulty;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Applies from the next round.'**
  String get familyChangesApplyOnlyWhenANew;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get familyAudio;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Speech volume'**
  String get familySpeechVolume;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Sound effect volume'**
  String get familySoundEffectVolume;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Show item labels'**
  String get familyShowItemLabels;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get familyReduceMotion;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get familyLanguage;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Celebration'**
  String get familyCelebration;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get familySimple;

  /// Parent setting for a brief enhanced correct-answer celebration.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get familyFull;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get familyPrivacy;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Google family account'**
  String get familyGoogleFamilyAccount;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Credits and licenses'**
  String get familyCreditsAndLicenses;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Child profiles are saved to your account; detailed game records stay on this device. No ads.'**
  String get familyProfilesAndRawGameRecordsStay;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Does not replace professional support.'**
  String get familyDoesNotReplaceProfessionalSupport;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get familySection;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Previous section'**
  String get familyPreviousSection;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Next section'**
  String get familyNextSection;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Child Mode'**
  String get familyChildMode;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get familyProgress;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get familyGames;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Profiles'**
  String get familyProfiles;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get familySettings;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Delete profile'**
  String get familyDeleteProfile;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Game and progress records for {name} will be deleted from this device.'**
  String familyGameAndProgressRecordsForName(String name);

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get familyDelete;

  /// Family area interface copy.
  ///
  /// In en, this message translates to:
  /// **'Edit and questionnaire'**
  String get familyEditAndQuestionnaire;

  /// Profile action selected by the available profile allowance.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Create a profile} one{Create a profile} other{More profiles}}'**
  String familyProfileAction(int count);

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Back to theme'**
  String get gameBackToTheme;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'This game needs sound. A parent can enable it in settings.'**
  String get gameThisGameNeedsSoundAParentCan;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'There is not enough content for this game yet.'**
  String get gameThereIsNotEnoughContentForThis;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Leave the game'**
  String get gameHoldToLeave;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Listen again'**
  String get gameListenAgain;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get gamePreviousPage;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get gameNextPage;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get gameWellDone;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'We explored together.'**
  String get gameWeExploredTogether;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get gameAgain;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Images for this theme are not ready yet.'**
  String get gameImagesForThisThemeAreNotReady;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get gamePrevious;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get gameFinish;

  /// Game results and actions interface copy.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get gameNext;

  /// No description provided for @gameNextGame.
  ///
  /// In en, this message translates to:
  /// **'Next game'**
  String get gameNextGame;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to play'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'Shall we play together for a few minutes today?'**
  String get reminderBody;

  /// No description provided for @reminderChannel.
  ///
  /// In en, this message translates to:
  /// **'Daily play reminder'**
  String get reminderChannel;

  /// No description provided for @reminderOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get reminderOfferTitle;

  /// No description provided for @reminderOfferBody.
  ///
  /// In en, this message translates to:
  /// **'If you haven\'t played that day, shall we send a short reminder at 6 pm?'**
  String get reminderOfferBody;

  /// No description provided for @reminderOfferYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, remind me'**
  String get reminderOfferYes;

  /// No description provided for @reminderOfferNo.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get reminderOfferNo;

  /// No description provided for @gameObject.
  ///
  /// In en, this message translates to:
  /// **'Object'**
  String get gameObject;

  /// Accessible label for an object that can be counted during a game.
  ///
  /// In en, this message translates to:
  /// **'{object}, count {number}'**
  String gameCountedObjectSemantics(String object, int number);

  /// Daily path and sticker album interface copy.
  ///
  /// In en, this message translates to:
  /// **'My stickers'**
  String get dailyPathMyStickers;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Enter a nickname.'**
  String get profileEditorNameRequired;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check the profile limit and try again.'**
  String get profileEditorSaveFailed;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEditorEditTitle;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'New profile'**
  String get profileEditorNewTitle;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Little explorer’s profile'**
  String get profileEditorIdentityHeading;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get profileEditorNicknameLabel;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Starting questionnaire'**
  String get profileEditorStartSurvey;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get profileEditorSaving;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileEditorSave;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Skip questionnaire and create'**
  String get profileEditorSkipQuestionnaireAndCreate;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get profileEditorContinue;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Skip this question'**
  String get profileEditorSkipQuestion;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Suggested starting point'**
  String get profileEditorSuggestedStart;

  /// Profile editor interface copy.
  ///
  /// In en, this message translates to:
  /// **'Save recommendations'**
  String get profileEditorSaveRecommendations;

  /// Profile editor horizontal pager progress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String profileEditorSurveyProgress(int current, int total);

  /// Profile editor horizontal pager progress.
  ///
  /// In en, this message translates to:
  /// **'Recommendation page {current} of {total}'**
  String profileEditorRecommendationProgress(int current, int total);

  /// Fixed instruction displayed in the G33 counting game.
  ///
  /// In en, this message translates to:
  /// **'How many are there?'**
  String get gamePromptCount;

  /// Fixed instruction displayed in the non-hard G36 comparison game.
  ///
  /// In en, this message translates to:
  /// **'Which has more?'**
  String get gamePromptCompareMagnitude;

  /// Fixed instruction displayed in the hard G36 comparison game.
  ///
  /// In en, this message translates to:
  /// **'Compare these numbers'**
  String get gamePromptCompareNumbers;

  /// Fixed instruction displayed in the G04 grouping game.
  ///
  /// In en, this message translates to:
  /// **'Which group does this belong to?'**
  String get gamePromptGroupMembership;

  /// Fixed instruction displayed in G14.
  ///
  /// In en, this message translates to:
  /// **'Find the match'**
  String get gamePromptFindMatch;

  /// Fixed instruction displayed in G10 for numbers.
  ///
  /// In en, this message translates to:
  /// **'Listen. Which number?'**
  String get gamePromptListenForNumber;

  /// Fixed instruction displayed in G10 for non-number themes.
  ///
  /// In en, this message translates to:
  /// **'Listen. What makes this sound?'**
  String get gamePromptListenForSoundSource;

  /// Fixed non-hard instruction displayed in G35.
  ///
  /// In en, this message translates to:
  /// **'Which number comes next?'**
  String get gamePromptSequenceNext;

  /// Fixed hard instruction displayed in G35.
  ///
  /// In en, this message translates to:
  /// **'Which number is missing?'**
  String get gamePromptSequenceMissing;

  /// No description provided for @obStart.
  ///
  /// In en, this message translates to:
  /// **'Let’s begin'**
  String get obStart;

  /// No description provided for @obBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get obBack;

  /// No description provided for @obHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get obHaveAccount;

  /// No description provided for @obSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get obSignIn;

  /// No description provided for @obNoAccountFound.
  ///
  /// In en, this message translates to:
  /// **'No account found for this Google account. Tap Let\'s begin to start.'**
  String get obNoAccountFound;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInTitle;

  /// No description provided for @signInOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get signInOr;

  /// No description provided for @signInEmail.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get signInEmail;

  /// No description provided for @signInPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signInPassword;

  /// No description provided for @signInContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue with e-mail'**
  String get signInContinue;

  /// No description provided for @signInWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong e-mail or password.'**
  String get signInWrongPassword;

  /// No description provided for @signInLinkSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a sign-in link to {email}. Tap the link in the e-mail on this phone.'**
  String signInLinkSent(String email);

  /// No description provided for @familyAccountDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get familyAccountDetails;

  /// No description provided for @accountDeleteHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'How to delete the account'**
  String get accountDeleteHelpTitle;

  /// No description provided for @accountDeleteHelpBody.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Delete account and cloud data\" above and confirm with the account you signed in with (Apple or Google). The family record, child profiles and daily summaries are deleted from the cloud. If you cannot open the app: yesastudio.com/ozel-egitim-oyunlari/delete-account'**
  String get accountDeleteHelpBody;

  /// No description provided for @accountPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Premium · monthly'**
  String get accountPlanMonthly;

  /// No description provided for @accountPlanYearly.
  ///
  /// In en, this message translates to:
  /// **'Premium · yearly'**
  String get accountPlanYearly;

  /// No description provided for @accountTrialEnds.
  ///
  /// In en, this message translates to:
  /// **'Trial ends'**
  String get accountTrialEnds;

  /// No description provided for @accountPremiumUntil.
  ///
  /// In en, this message translates to:
  /// **'Premium until'**
  String get accountPremiumUntil;

  /// No description provided for @accountPurchased.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get accountPurchased;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created'**
  String get accountCreated;

  /// No description provided for @accountLastSignIn.
  ///
  /// In en, this message translates to:
  /// **'Last sign-in'**
  String get accountLastSignIn;

  /// No description provided for @accountNextPaymentNote.
  ///
  /// In en, this message translates to:
  /// **'The next payment date and cancelling are in Google Play → Payments & subscriptions.'**
  String get accountNextPaymentNote;

  /// No description provided for @paywallLifetimeSubscribedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your subscription continues'**
  String get paywallLifetimeSubscribedTitle;

  /// No description provided for @paywallLifetimeSubscribedBody.
  ///
  /// In en, this message translates to:
  /// **'After the one-time purchase your subscription does not stop by itself. To stop its payments, cancel it in Google Play → Payments & subscriptions.'**
  String get paywallLifetimeSubscribedBody;

  /// No description provided for @paywallLifetimeSubscribedContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to purchase'**
  String get paywallLifetimeSubscribedContinue;

  /// No description provided for @obSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in. Now let’s add your child.'**
  String get obSignedIn;

  /// No description provided for @obSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get obSkip;

  /// No description provided for @obChildTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your child'**
  String get obChildTitle;

  /// No description provided for @obChildBody.
  ///
  /// In en, this message translates to:
  /// **'We use this to choose a gentle starting point. You can change it later in the family area.'**
  String get obChildBody;

  /// No description provided for @obNicknameOptional.
  ///
  /// In en, this message translates to:
  /// **'Nickname (optional)'**
  String get obNicknameOptional;

  /// No description provided for @obAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get obAgeTitle;

  /// No description provided for @obGenderGirl.
  ///
  /// In en, this message translates to:
  /// **'Girl'**
  String get obGenderGirl;

  /// No description provided for @obGenderBoy.
  ///
  /// In en, this message translates to:
  /// **'Boy'**
  String get obGenderBoy;

  /// No description provided for @obAgeTenPlus.
  ///
  /// In en, this message translates to:
  /// **'10+'**
  String get obAgeTenPlus;

  /// No description provided for @obAgeYears.
  ///
  /// In en, this message translates to:
  /// **'{age} years old'**
  String obAgeYears(int age);

  /// No description provided for @obDefaultNickname.
  ///
  /// In en, this message translates to:
  /// **'Little explorer'**
  String get obDefaultNickname;

  /// No description provided for @obMultipleHint.
  ///
  /// In en, this message translates to:
  /// **'You can choose more than one.'**
  String get obMultipleHint;

  /// No description provided for @obStepSemantics.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String obStepSemantics(int current, int total);

  /// No description provided for @obGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily play goal'**
  String get obGoalTitle;

  /// No description provided for @obGoalBody.
  ///
  /// In en, this message translates to:
  /// **'Short, regular sessions work best. Your child never sees a pressuring countdown.'**
  String get obGoalBody;

  /// No description provided for @obGoalMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String obGoalMinutes(int minutes);

  /// No description provided for @obRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get obRecommended;

  /// No description provided for @obHandoffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn the phone sideways and hand it to your child.'**
  String get obHandoffBody;

  /// No description provided for @obHandoffNote.
  ///
  /// In en, this message translates to:
  /// **'The games open in landscape. The family area opens upright.'**
  String get obHandoffNote;

  /// No description provided for @gamePromptOddOneOut.
  ///
  /// In en, this message translates to:
  /// **'Find the one that is different'**
  String get gamePromptOddOneOut;

  /// No description provided for @gamePromptShadowMatch.
  ///
  /// In en, this message translates to:
  /// **'Find its shadow'**
  String get gamePromptShadowMatch;

  /// No description provided for @gamePromptSortIntoBasket.
  ///
  /// In en, this message translates to:
  /// **'Put it in the right basket'**
  String get gamePromptSortIntoBasket;

  /// No description provided for @gamePromptNumberQuantity.
  ///
  /// In en, this message translates to:
  /// **'Find this many'**
  String get gamePromptNumberQuantity;

  /// No description provided for @gamePromptFillCount.
  ///
  /// In en, this message translates to:
  /// **'Put {count} in the basket'**
  String gamePromptFillCount(int count);

  /// No description provided for @gameFillBasketCount.
  ///
  /// In en, this message translates to:
  /// **'Basket: {count} of {goal}'**
  String gameFillBasketCount(int count, int goal);

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Special Education Games'**
  String get appTitle;

  /// No description provided for @gamePromptWhichSound.
  ///
  /// In en, this message translates to:
  /// **'Which sound does it make?'**
  String get gamePromptWhichSound;

  /// No description provided for @gameListenToSound.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get gameListenToSound;

  /// No description provided for @famToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get famToday;

  /// No description provided for @famGoalShort.
  ///
  /// In en, this message translates to:
  /// **'{done} / {goal} min'**
  String famGoalShort(int done, int goal);

  /// No description provided for @famGoalDone.
  ///
  /// In en, this message translates to:
  /// **'Today’s goal is reached. Well done!'**
  String get famGoalDone;

  /// No description provided for @famGoalLeft.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 more minute} other{{minutes} more minutes}} to today’s goal.'**
  String famGoalLeft(int minutes);

  /// No description provided for @famPlayedToday.
  ///
  /// In en, this message translates to:
  /// **'Played today: {minutes} min'**
  String famPlayedToday(int minutes);

  /// No description provided for @famMinutesThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Minutes this week'**
  String get famMinutesThisWeek;

  /// No description provided for @famDaysPlayed.
  ///
  /// In en, this message translates to:
  /// **'Days played this week'**
  String get famDaysPlayed;

  /// No description provided for @famThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get famThisWeek;

  /// No description provided for @famRecentlyPlayed.
  ///
  /// In en, this message translates to:
  /// **'Recently played'**
  String get famRecentlyPlayed;

  /// No description provided for @famRecentlyLearned.
  ///
  /// In en, this message translates to:
  /// **'Learned recently'**
  String get famRecentlyLearned;

  /// No description provided for @famNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Play a round together!'**
  String get famNothingYet;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'Age level'**
  String get familyAgeLevel;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'Easier'**
  String get familyAgeLevelEasier;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'By age'**
  String get familyAgeLevelByAge;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'Harder'**
  String get familyAgeLevelHarder;

  /// Family settings: the band the child's age gives.
  ///
  /// In en, this message translates to:
  /// **'By age: {band}'**
  String familyAgeLevelFromAge(String band);

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'No age in this profile. Add it in the profile editor.'**
  String get familyAgeLevelNoAge;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'Applies to new games. Easy/Medium/Hard and automatic difficulty still work; Hard stays premium.'**
  String get familyAgeLevelNote;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'First steps (2–3)'**
  String get ageBandFirstSteps;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'Explore (4–5)'**
  String get ageBandExplore;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'School ready (6–7)'**
  String get ageBandSchoolReady;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'Practice (8+)'**
  String get ageBandPractice;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'2 choices, numbers 1–3, 5 questions per game, quick hints; tap games first.'**
  String get ageBandFirstStepsInfo;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'3 choices, numbers 1–5, 6 questions per game; tap and simple drag.'**
  String get ageBandExploreInfo;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'4 choices, numbers 1–10, 8 questions per game; drag, group and sort.'**
  String get ageBandSchoolReadyInfo;

  /// Age band copy.
  ///
  /// In en, this message translates to:
  /// **'4 choices, numbers 1–20, 10 questions per game, less familiar items, later hints.'**
  String get ageBandPracticeInfo;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Trial active: {days, plural, =1{1 day left} other{{days} days left}}'**
  String paywallTrialActive(int days);

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'This account\'s free trial has been used.'**
  String get paywallTrialUsed;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'The trial could not be started. Check the internet connection and try again.'**
  String get paywallTrialError;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'One-time'**
  String get paywallLifetime;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Pay once, keep it forever. No subscription.'**
  String get paywallLifetimeNote;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'You own Premium for life.'**
  String get paywallLifetimeOwned;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get paywallPrivacy;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get paywallTerms;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'Delete account and cloud data'**
  String get familyAccountDelete;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'Delete the account?'**
  String get familyAccountDeleteTitle;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'The family account and the learning summaries in the cloud are deleted permanently. You will be asked to confirm with the account you signed in with first. Profiles and progress on this device are not deleted; uninstall the app to remove them.'**
  String get familyAccountDeleteBody;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get familyAccountDeleteConfirm;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get familyAccountDeleteCancel;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'The account and cloud data were deleted.'**
  String get familyAccountDeleted;

  /// Account deletion copy.
  ///
  /// In en, this message translates to:
  /// **'The account could not be deleted. Check the internet connection and try again.'**
  String get familyAccountDeleteFailed;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Unlock every game'**
  String get paywallHeadline;

  /// Paywall badge.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String paywallSave(int percent);

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get paywallContinue;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Continue with the free version'**
  String get paywallContinueFree;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get paywallRestoreShort;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Plans could not be loaded.'**
  String get paywallPlansFailed;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get paywallRetry;

  /// Paywall copy.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get paywallClose;

  /// Family settings: automatic cloud summary sync.
  ///
  /// In en, this message translates to:
  /// **'Send daily summaries to the cloud'**
  String get familyCloudSync;

  /// Family settings: automatic cloud summary sync.
  ///
  /// In en, this message translates to:
  /// **'A daily summary (game, minutes, rounds) is saved to your Google account. No child name.'**
  String get familyCloudSyncNote;

  /// Welcome page: trial banner above the start button.
  ///
  /// In en, this message translates to:
  /// **'Try every game free for {days} days'**
  String welcomeFreeTrial(int days);

  /// Paywall badge on the yearly plan.
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get paywallBestValue;

  /// Paywall: per-month equivalent of a plan.
  ///
  /// In en, this message translates to:
  /// **'{price}/mo'**
  String paywallPerMonth(String price);

  /// Paywall primary button while the trial is unused.
  ///
  /// In en, this message translates to:
  /// **'Try free for {days} days'**
  String paywallStartTrial(int days);

  /// Start offer primary button while the trial is unused.
  ///
  /// In en, this message translates to:
  /// **'Start trial'**
  String get paywallStartFreeTrial;

  /// No description provided for @paywallTrialOptionNote.
  ///
  /// In en, this message translates to:
  /// **'No card · No automatic charge'**
  String get paywallTrialOptionNote;

  /// No description provided for @paywallFreePrice.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get paywallFreePrice;

  /// No description provided for @signInCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your e-mail'**
  String get signInCheckEmail;

  /// No description provided for @signInUseOtherEmail.
  ///
  /// In en, this message translates to:
  /// **'Use a different e-mail'**
  String get signInUseOtherEmail;

  /// Start offer: the free trial as the first plan row.
  ///
  /// In en, this message translates to:
  /// **'{days} days free'**
  String paywallTrialOption(int days);

  /// Paywall primary button for a purchase.
  ///
  /// In en, this message translates to:
  /// **'Continue · {price}'**
  String paywallContinuePrice(String price);

  /// Paywall line under the subscription button.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime in Google Play.'**
  String get paywallCancelAnytime;

  /// Welcome page: second line of the trial banner.
  ///
  /// In en, this message translates to:
  /// **'Afterwards, Learn and two games in every theme stay free.'**
  String get welcomeFreeAfter;

  /// Paywall: small line under the monthly price.
  ///
  /// In en, this message translates to:
  /// **'every month'**
  String get paywallEveryMonth;

  /// Paywall: small line under the one-time price.
  ///
  /// In en, this message translates to:
  /// **'one payment'**
  String get paywallOnePayment;

  /// Paywall: monthly plan line.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime'**
  String get paywallCancelShort;

  /// Paywall: one-time plan line.
  ///
  /// In en, this message translates to:
  /// **'No subscription'**
  String get paywallNoSubscription;

  /// Child mode: locked game dialog title.
  ///
  /// In en, this message translates to:
  /// **'This game is locked'**
  String get lockedGameTitle;

  /// Child mode: locked game dialog text.
  ///
  /// In en, this message translates to:
  /// **'Ask your family to unlock it. You can play the open games for now.'**
  String get lockedGameBody;

  /// Child mode: locked game dialog button.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get lockedGameOk;

  /// Family area: Premium strip title once the trial is used.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get familyPremiumStripBuy;

  /// Family area: Premium strip line.
  ///
  /// In en, this message translates to:
  /// **'Every game and detailed progress'**
  String get familyPremiumStripNote;

  /// Family progress: locked statistics title.
  ///
  /// In en, this message translates to:
  /// **'Detailed progress comes with Premium'**
  String get familyLockedStatsTitle;

  /// Family progress: locked statistics text.
  ///
  /// In en, this message translates to:
  /// **'Weekly charts, attention, skills and per-item results.'**
  String get familyLockedStatsBody;

  /// Family progress: locked statistics button.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Premium'**
  String get familyLockedStatsButton;

  /// Family account card row.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get familyAccountPlan;

  /// Family account card row.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get familyAccountPayment;

  /// Family account card plan.
  ///
  /// In en, this message translates to:
  /// **'Free version'**
  String get familyPlanFree;

  /// Family account card plan.
  ///
  /// In en, this message translates to:
  /// **'Free trial · {days, plural, =1{1 day left} other{{days} days left}}'**
  String familyPlanTrial(int days);

  /// Family account card trial end.
  ///
  /// In en, this message translates to:
  /// **'Ends on {date}. Afterwards the free version continues.'**
  String familyPlanTrialEnds(String date);

  /// Family account card plan.
  ///
  /// In en, this message translates to:
  /// **'Premium subscription'**
  String get familyPlanSubscription;

  /// Family account card plan.
  ///
  /// In en, this message translates to:
  /// **'Premium · one-time purchase'**
  String get familyPlanLifetime;

  /// No description provided for @askSurveyMoreGames.
  ///
  /// In en, this message translates to:
  /// **'Add more games'**
  String get askSurveyMoreGames;

  /// No description provided for @askSurveyMoreThemes.
  ///
  /// In en, this message translates to:
  /// **'Add more themes and categories'**
  String get askSurveyMoreThemes;

  /// No description provided for @askSurveyPrice.
  ///
  /// In en, this message translates to:
  /// **'The price should be lower'**
  String get askSurveyPrice;

  /// No description provided for @askSurveySatisfaction.
  ///
  /// In en, this message translates to:
  /// **'How satisfied are you with the app?'**
  String get askSurveySatisfaction;

  /// No description provided for @askSurveyWho.
  ///
  /// In en, this message translates to:
  /// **'Who uses the app?'**
  String get askSurveyWho;

  /// No description provided for @askSurveyUserParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get askSurveyUserParent;

  /// No description provided for @askSurveyUserTeacher.
  ///
  /// In en, this message translates to:
  /// **'Teacher'**
  String get askSurveyUserTeacher;

  /// No description provided for @askSurveyUserSpecialist.
  ///
  /// In en, this message translates to:
  /// **'Special education specialist or therapist'**
  String get askSurveyUserSpecialist;

  /// No description provided for @askSurveyUserOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get askSurveyUserOther;

  /// No description provided for @askSurveyImprove.
  ///
  /// In en, this message translates to:
  /// **'What should we improve?'**
  String get askSurveyImprove;

  /// No description provided for @askSurveyVoices.
  ///
  /// In en, this message translates to:
  /// **'The voices should be better'**
  String get askSurveyVoices;

  /// No description provided for @askSurveyReports.
  ///
  /// In en, this message translates to:
  /// **'Progress reports should be more detailed'**
  String get askSurveyReports;

  /// No description provided for @askSurveyNote.
  ///
  /// In en, this message translates to:
  /// **'Anything you would like to add'**
  String get askSurveyNote;

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get feedbackTitle;

  /// No description provided for @feedbackIntro.
  ///
  /// In en, this message translates to:
  /// **'Write to us about bugs, ideas or games you\'d like to see.'**
  String get feedbackIntro;

  /// No description provided for @feedbackSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get feedbackSend;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Thank you, your feedback was sent'**
  String get feedbackSent;

  /// No description provided for @feedbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send. Please try again.'**
  String get feedbackFailed;

  /// No description provided for @familyPlanGranted.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get familyPlanGranted;

  /// Family account card plan.
  ///
  /// In en, this message translates to:
  /// **'Premium (test build)'**
  String get familyPlanTest;

  /// Family account card payment.
  ///
  /// In en, this message translates to:
  /// **'No payment'**
  String get familyPaymentNone;

  /// Family account card payment.
  ///
  /// In en, this message translates to:
  /// **'No payment · trial with a Google account'**
  String get familyPaymentTrial;

  /// Family account card payment.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get familyPaymentPlay;

  /// Family profiles tab: plan and payment card title.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get familyPlanCardTitle;

  /// Family area.
  ///
  /// In en, this message translates to:
  /// **'Choose the games for your child'**
  String get familyGamesPremiumTitle;

  /// Family area.
  ///
  /// In en, this message translates to:
  /// **'Turning games on and off comes with Premium and the free trial.'**
  String get familyGamesPremiumBody;

  /// Family area.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total} games on'**
  String familyGamesShownCount(int shown, int total);

  /// Family area.
  ///
  /// In en, this message translates to:
  /// **'More child profiles with Premium'**
  String get familyMoreProfilesPremium;

  /// The mascot's hello before the child's very first game (spoken as well).
  ///
  /// In en, this message translates to:
  /// **'Hi! Let\'s play together.'**
  String get gameMascotHello;

  /// No description provided for @weeklySummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get weeklySummaryTitle;

  /// Sunday evening local notification to the parent.
  ///
  /// In en, this message translates to:
  /// **'{name} played on {days, plural, =1{1 day} other{{days} days}} this week, {minutes, plural, =1{1 minute} other{{minutes} minutes}} in total.'**
  String weeklySummaryBody(String name, int days, int minutes);

  /// Sunday evening local notification when nothing was played this week.
  ///
  /// In en, this message translates to:
  /// **'{name} hasn\'t played this week yet. How about a few minutes together?'**
  String weeklySummaryNone(String name);

  /// No description provided for @familyReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get familyReminder;

  /// No description provided for @familyReminderNote.
  ///
  /// In en, this message translates to:
  /// **'If there was no play that day, a short notification comes at the time you choose; on Sunday evening you get the week\'s summary.'**
  String get familyReminderNote;

  /// No description provided for @familyReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get familyReminderTime;

  /// No description provided for @famDayStreak.
  ///
  /// In en, this message translates to:
  /// **'Days in a row'**
  String get famDayStreak;

  /// No description provided for @homeTabLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get homeTabLearn;

  /// No description provided for @homeTabStories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get homeTabStories;

  /// No description provided for @homeTabPark.
  ///
  /// In en, this message translates to:
  /// **'Play Park'**
  String get homeTabPark;

  /// No description provided for @homeRowAnimalsFood.
  ///
  /// In en, this message translates to:
  /// **'Animals and Food'**
  String get homeRowAnimalsFood;

  /// No description provided for @homeRowDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Routines'**
  String get homeRowDaily;

  /// No description provided for @homeRowHomeOutside.
  ///
  /// In en, this message translates to:
  /// **'Home and Outdoors'**
  String get homeRowHomeOutside;

  /// No description provided for @homeRowBasics.
  ///
  /// In en, this message translates to:
  /// **'Colors, Shapes, Numbers'**
  String get homeRowBasics;

  /// No description provided for @homeRowBodyFeelings.
  ///
  /// In en, this message translates to:
  /// **'My Body and Feelings'**
  String get homeRowBodyFeelings;

  /// No description provided for @parkColoring.
  ///
  /// In en, this message translates to:
  /// **'Coloring'**
  String get parkColoring;

  /// No description provided for @parkMusic.
  ///
  /// In en, this message translates to:
  /// **'Musical Instruments'**
  String get parkMusic;

  /// No description provided for @parkPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Puzzles'**
  String get parkPuzzle;

  /// No description provided for @parkBubbles.
  ///
  /// In en, this message translates to:
  /// **'Bubbles'**
  String get parkBubbles;

  /// No description provided for @gameNewSticker.
  ///
  /// In en, this message translates to:
  /// **'You earned a new sticker!'**
  String get gameNewSticker;

  /// No description provided for @accountNextPaymentNoteApple.
  ///
  /// In en, this message translates to:
  /// **'The next payment date and cancelling are in Settings → your name → Subscriptions.'**
  String get accountNextPaymentNoteApple;

  /// No description provided for @paywallLifetimeSubscribedBodyApple.
  ///
  /// In en, this message translates to:
  /// **'After the one-time purchase your subscription does not stop by itself. To stop its payments, cancel it in Settings → your name → Subscriptions.'**
  String get paywallLifetimeSubscribedBodyApple;

  /// No description provided for @paywallCancelAnytimeApple.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime in your App Store settings.'**
  String get paywallCancelAnytimeApple;

  /// No description provided for @familyPaymentAppStore.
  ///
  /// In en, this message translates to:
  /// **'App Store'**
  String get familyPaymentAppStore;

  /// No description provided for @familyANewVersionIsAvailableYouApple.
  ///
  /// In en, this message translates to:
  /// **'A new version is available. You can update through the App Store.'**
  String get familyANewVersionIsAvailableYouApple;

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Then {price}/year'**
  String paywallPlayTrialNote(String price);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Free for the first 7 days. Cancel before the trial ends and you won\'t be charged.'**
  String get paywallPlayTrialFootnote;

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'{games} games in {themes} themes'**
  String paywallCatalog(int games, int themes);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Just for you: {percent}% off your first year'**
  String paywallDiscountHeadline(int percent);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'{percent}% off'**
  String paywallDiscountBadge(int percent);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Offer ends in {hours} hours'**
  String paywallDiscountEnds(int hours);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Trial reminders'**
  String get trialReminderChannel;

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Your child'**
  String get trialReminderNoName;

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'2 days left in your free trial'**
  String get trialReminder2DaysTitle;

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'{name} played {minutes} minutes this week. Upgrade to Premium to keep every game open.'**
  String trialReminder2DaysBody(String name, int minutes);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'{name} played {minutes} minutes this week. Premium continues on the yearly plan when the trial ends.'**
  String trialReminder2DaysBodyPlay(String name, int minutes);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'Your free trial ends today'**
  String get trialReminderLastTitle;

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'{name} played {minutes} minutes this week. Upgrade to Premium so they can pick up where they left off.'**
  String trialReminderLastBody(String name, int minutes);

  /// 2.0.61 Premium offer / trial reminder.
  ///
  /// In en, this message translates to:
  /// **'{name} played {minutes} minutes this week. Premium continues on the yearly plan from tomorrow.'**
  String trialReminderLastBodyPlay(String name, int minutes);

  /// 2.0.61 paywall: trial timeline / free vs Premium.
  ///
  /// In en, this message translates to:
  /// **'Today: Every game unlocks'**
  String get paywallStepToday;

  /// 2.0.61 paywall: trial timeline / free vs Premium.
  ///
  /// In en, this message translates to:
  /// **'Day 5: We remind you'**
  String get paywallStepRemind;

  /// 2.0.61 paywall: trial timeline / free vs Premium.
  ///
  /// In en, this message translates to:
  /// **'Day 7: You\'re charged, cancel anytime'**
  String get paywallStepCharged;

  /// 2.0.61 paywall: trial timeline / free vs Premium.
  ///
  /// In en, this message translates to:
  /// **'Day 7: The trial ends, no charge'**
  String get paywallStepTrialEnds;

  /// 2.0.61 paywall: trial timeline / free vs Premium.
  ///
  /// In en, this message translates to:
  /// **'Free: 3 games per theme'**
  String get paywallCompareFree;

  /// 2.0.61 paywall: trial timeline / free vs Premium.
  ///
  /// In en, this message translates to:
  /// **'Premium: Every game + 5 child profiles + progress reports'**
  String get paywallComparePremium;

  /// Family settings: title of the child's learning step card.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get familyBasamak;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Step 1: Explore'**
  String get basamakName1;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Recognise'**
  String get basamakName2;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Step 3: Concepts'**
  String get basamakName3;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Step 4: Ready for school and life'**
  String get basamakName4;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Touches, looks and listens. Few choices, and help comes right away.'**
  String get basamakInfo1;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Matches, finds what you name, first words. Two choices.'**
  String get basamakInfo2;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Sorts into groups, counts to five, knows feelings. Three choices.'**
  String get basamakInfo3;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Meets money, clocks and letters. Four choices.'**
  String get basamakInfo4;

  /// Family settings: suggestion to move the child up a step.
  ///
  /// In en, this message translates to:
  /// **'{name} looks ready for step {step}'**
  String basamakReady(String name, int step);

  /// Family settings: button that moves the child up a step.
  ///
  /// In en, this message translates to:
  /// **'Move to step {step}'**
  String basamakReadyMove(int step);

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'The step you choose applies to new games. It never changes on its own.'**
  String get basamakNote;

  /// First run: the step the answers gave.
  ///
  /// In en, this message translates to:
  /// **'Starting step: {step}'**
  String basamakStart(int step);

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Change step'**
  String get basamakChange;

  /// First run: what the family uses the app for (single choice).
  ///
  /// In en, this message translates to:
  /// **'What would you like the app to help your child with?'**
  String get obPurposeTitle;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'My child gets special education and I want to support it at home'**
  String get obPurpose0;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Speaking and understanding'**
  String get obPurpose1;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Learning through play and having a good time'**
  String get obPurpose2;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Getting ready for school'**
  String get obPurpose3;

  /// First run: four short skill questions on one screen.
  ///
  /// In en, this message translates to:
  /// **'What can your child do right now?'**
  String get obSkillsTitle;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Does your child point to something when you name it?'**
  String get obSkill0;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Can your child match two identical pictures?'**
  String get obSkill1;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'When you clap, does your child clap too?'**
  String get obSkill2;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'How does your child ask for something they want?'**
  String get obSkill3;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get obSkillNotYet;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get obSkillSometimes;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get obSkillYes;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Takes my hand'**
  String get obAskHand;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get obAskPoint;

  /// Starting step (Basamak) text.
  ///
  /// In en, this message translates to:
  /// **'Says it'**
  String get obAskSay;

  /// Sen de Yap: the grown-up taps it when the child did the movement.
  ///
  /// In en, this message translates to:
  /// **'Did it!'**
  String get gameDidIt;

  /// Play Park: free drawing on a white page.
  ///
  /// In en, this message translates to:
  /// **'Free Drawing'**
  String get parkDraw;

  /// Play Park: a board with buttons, a switch, a bead and a gear.
  ///
  /// In en, this message translates to:
  /// **'Busy Board'**
  String get parkBusy;

  /// Play Park: a slow breathing balloon.
  ///
  /// In en, this message translates to:
  /// **'Calm Corner'**
  String get parkCalm;

  /// Play Park: a jigsaw from a family photo.
  ///
  /// In en, this message translates to:
  /// **'My Own Puzzle'**
  String get parkMyPuzzle;

  /// Play Park: opens the phone photo picker for the own puzzle.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get parkPickPhoto;

  /// Calm corner: while the balloon fills.
  ///
  /// In en, this message translates to:
  /// **'Breathe in'**
  String get parkBreatheIn;

  /// Calm corner: while the balloon empties.
  ///
  /// In en, this message translates to:
  /// **'Breathe out'**
  String get parkBreatheOut;

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get familyPeriodWeek;

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get familyPeriodMonth;

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get familyLast6Months;

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes in total'**
  String familyTotalMinutes(int minutes);

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Hint use'**
  String get familyHintUse;

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Answers given with a hint (%)'**
  String get familyHintShare;

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Needed hints {points} points less often than last week.'**
  String familyHintDownWeek(int points);

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Needed hints {points} points more often than last week.'**
  String familyHintUpWeek(int points);

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Needed hints {points} points less often than last month.'**
  String familyHintDownMonth(int points);

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Needed hints {points} points more often than last month.'**
  String familyHintUpMonth(int points);

  /// Family progress report.
  ///
  /// In en, this message translates to:
  /// **'Step history'**
  String get familyBasamakHistory;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
