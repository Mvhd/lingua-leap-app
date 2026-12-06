import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ak.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_ig.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_la.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ug.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_yo.dart';
import 'app_localizations_zh.dart';
import 'app_localizations_zu.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ak'),
    Locale('ar'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('ha'),
    Locale('hi'),
    Locale('hu'),
    Locale('ig'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('la'),
    Locale('nl'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('sv'),
    Locale('sw'),
    Locale('ug'),
    Locale('uk'),
    Locale('ur'),
    Locale('yo'),
    Locale('zh'),
    Locale('zu'),
  ];

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back!'**
  String get welcomeBack;

  /// No description provided for @loginToContinue.
  ///
  /// In en, this message translates to:
  /// **'Log in to continue your journey.'**
  String get loginToContinue;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get loginButton;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @continueWith.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get continueWith;

  /// No description provided for @selectLanguageLevel.
  ///
  /// In en, this message translates to:
  /// **'Select Your Language Level'**
  String get selectLanguageLevel;

  /// No description provided for @freeUserLevelLock.
  ///
  /// In en, this message translates to:
  /// **'Free users are locked to Beginner level. Upgrade to Premium for higher difficulty!'**
  String get freeUserLevelLock;

  /// No description provided for @freeUserLanguageLimit.
  ///
  /// In en, this message translates to:
  /// **'Free users are limited to one language. Upgrade to Premium for unlimited languages!'**
  String get freeUserLanguageLimit;

  /// No description provided for @upgradeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get upgradeToPremium;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @resumeLessons.
  ///
  /// In en, this message translates to:
  /// **'Resume Lessons'**
  String get resumeLessons;

  /// No description provided for @resumeLessonsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up right where you left off in your solo lessons.'**
  String get resumeLessonsSubtitle;

  /// No description provided for @deactivateTopic.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Topic'**
  String get deactivateTopic;

  /// No description provided for @deactivateTopicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pause your progress and remove this from active study.'**
  String get deactivateTopicSubtitle;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @removeTopicConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will remove \'{topic}\' from your active study list. You can reactivate it anytime.'**
  String removeTopicConfirm(String topic);

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @topicDeactivated.
  ///
  /// In en, this message translates to:
  /// **'{topic} deactivated'**
  String topicDeactivated(String topic);

  /// No description provided for @maybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get maybeLater;

  /// No description provided for @startLearning.
  ///
  /// In en, this message translates to:
  /// **'Start Learning'**
  String get startLearning;

  /// No description provided for @chooseExperience.
  ///
  /// In en, this message translates to:
  /// **'Choose the learning experience that fits your goals best.'**
  String get chooseExperience;

  /// No description provided for @soloJourney.
  ///
  /// In en, this message translates to:
  /// **'Solo Journey'**
  String get soloJourney;

  /// No description provided for @soloJourneySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Master the fundamentals at your own speed.'**
  String get soloJourneySubtitle;

  /// No description provided for @groupChallenge.
  ///
  /// In en, this message translates to:
  /// **'Group Challenge'**
  String get groupChallenge;

  /// No description provided for @groupChallengeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Collaborate and compete with other learners.'**
  String get groupChallengeSubtitle;

  /// No description provided for @addedToGroupStudy.
  ///
  /// In en, this message translates to:
  /// **'{topic} added to Group Study!'**
  String addedToGroupStudy(String topic);

  /// No description provided for @fullImmersion.
  ///
  /// In en, this message translates to:
  /// **'Full Immersion'**
  String get fullImmersion;

  /// No description provided for @fullImmersionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The most effective way. Includes Solo + Group.'**
  String get fullImmersionSubtitle;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notNow;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @missedTopics.
  ///
  /// In en, this message translates to:
  /// **'Missed Topics'**
  String get missedTopics;

  /// No description provided for @missedMessages.
  ///
  /// In en, this message translates to:
  /// **'Missed Messages'**
  String get missedMessages;

  /// No description provided for @newTopic.
  ///
  /// In en, this message translates to:
  /// **'Add Topic'**
  String get newTopic;

  /// No description provided for @alreadyStudying.
  ///
  /// In en, this message translates to:
  /// **'You are already studying'**
  String get alreadyStudying;

  /// No description provided for @howToProceed.
  ///
  /// In en, this message translates to:
  /// **'How would you like to proceed?'**
  String get howToProceed;

  /// No description provided for @shoppingGroceriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping & Groceries'**
  String get shoppingGroceriesTitle;

  /// No description provided for @shoppingGroceriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Asking for prices, common items.'**
  String get shoppingGroceriesSubtitle;

  /// No description provided for @restaurantDiningTitle.
  ///
  /// In en, this message translates to:
  /// **'Restaurant & Dining'**
  String get restaurantDiningTitle;

  /// No description provided for @restaurantDiningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ordering food, talking to staff.'**
  String get restaurantDiningSubtitle;

  /// No description provided for @drivingTrafficTitle.
  ///
  /// In en, this message translates to:
  /// **'Driving & Traffic'**
  String get drivingTrafficTitle;

  /// No description provided for @drivingTrafficSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Driving vehicle while obeying traffic signs.'**
  String get drivingTrafficSubtitle;

  /// No description provided for @atAirportTitle.
  ///
  /// In en, this message translates to:
  /// **'At the Airport'**
  String get atAirportTitle;

  /// No description provided for @atAirportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Checking in, boarding, customs.'**
  String get atAirportSubtitle;

  /// No description provided for @weddingsEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Weddings & Events'**
  String get weddingsEventsTitle;

  /// No description provided for @weddingsEventsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Attending weddings, parties and events.'**
  String get weddingsEventsSubtitle;

  /// No description provided for @meetingNewPeopleTitle.
  ///
  /// In en, this message translates to:
  /// **'Meeting New People'**
  String get meetingNewPeopleTitle;

  /// No description provided for @meetingNewPeopleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Introductions, greetings, small talk.'**
  String get meetingNewPeopleSubtitle;

  /// No description provided for @bankingFinanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Banking & Finance'**
  String get bankingFinanceTitle;

  /// No description provided for @bankingFinanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Money market, checking, credit & debit'**
  String get bankingFinanceSubtitle;

  /// No description provided for @insuranceServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Insurance & Services'**
  String get insuranceServicesTitle;

  /// No description provided for @insuranceServicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Insurance policies and premiums'**
  String get insuranceServicesSubtitle;

  /// No description provided for @healthFitnessTitle.
  ///
  /// In en, this message translates to:
  /// **'Health & Fitness'**
  String get healthFitnessTitle;

  /// No description provided for @healthFitnessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Medical appointments, exercise routines'**
  String get healthFitnessSubtitle;

  /// No description provided for @emergencyServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Services'**
  String get emergencyServicesTitle;

  /// No description provided for @emergencyServicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ambulance, fire, police'**
  String get emergencyServicesSubtitle;

  /// No description provided for @familyFriendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Family & Friends'**
  String get familyFriendsTitle;

  /// No description provided for @familyFriendsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Describe your loved ones'**
  String get familyFriendsSubtitle;

  /// No description provided for @foodDiningTitle.
  ///
  /// In en, this message translates to:
  /// **'Food & Dining'**
  String get foodDiningTitle;

  /// No description provided for @foodDiningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Order your favorite meal'**
  String get foodDiningSubtitle;

  /// No description provided for @greetingsMannersTitle.
  ///
  /// In en, this message translates to:
  /// **'Greetings & Manners'**
  String get greetingsMannersTitle;

  /// No description provided for @greetingsMannersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Learn how to say hello'**
  String get greetingsMannersSubtitle;

  /// No description provided for @schoolEducationTitle.
  ///
  /// In en, this message translates to:
  /// **'School & Education'**
  String get schoolEducationTitle;

  /// No description provided for @schoolEducationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Education, going to school & learning'**
  String get schoolEducationSubtitle;

  /// No description provided for @travelDirectionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel & Directions'**
  String get travelDirectionsTitle;

  /// No description provided for @travelDirectionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for directions'**
  String get travelDirectionsSubtitle;

  /// No description provided for @noLearningTopics.
  ///
  /// In en, this message translates to:
  /// **'No learning topics available.'**
  String get noLearningTopics;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM'**
  String get premium;

  /// No description provided for @welcomeBackGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back,'**
  String get welcomeBackGreeting;

  /// No description provided for @upgradeNow.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Now'**
  String get upgradeNow;

  /// No description provided for @freeUserTopicLimit.
  ///
  /// In en, this message translates to:
  /// **'Free users can only use default topics. Upgrade to create your own custom learning topics and unlock the full potential of LinguaLeap!'**
  String get freeUserTopicLimit;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User profile not found.'**
  String get userNotFound;

  /// No description provided for @progressTowardsNextLevel.
  ///
  /// In en, this message translates to:
  /// **'{percentage}% towards next level'**
  String progressTowardsNextLevel(int percentage);

  /// No description provided for @strength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get strength;

  /// No description provided for @learning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get learning;

  /// No description provided for @noLanguagesSelected.
  ///
  /// In en, this message translates to:
  /// **'No languages selected'**
  String get noLanguagesSelected;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signingOut.
  ///
  /// In en, this message translates to:
  /// **'Signing out...'**
  String get signingOut;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @bioPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Tell the community about yourself...'**
  String get bioPlaceholder;

  /// No description provided for @editBio.
  ///
  /// In en, this message translates to:
  /// **'Edit Bio'**
  String get editBio;

  /// No description provided for @saveBio.
  ///
  /// In en, this message translates to:
  /// **'Save Bio'**
  String get saveBio;

  /// No description provided for @bioLimitError.
  ///
  /// In en, this message translates to:
  /// **'About section cannot exceed 150 characters'**
  String get bioLimitError;

  /// No description provided for @bioUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Bio updated successfully'**
  String get bioUpdateSuccess;

  /// No description provided for @profilePictureUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated!'**
  String get profilePictureUpdateSuccess;

  /// No description provided for @profilePictureUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update picture: {error}'**
  String profilePictureUpdateError(String error);

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @noLocationSet.
  ///
  /// In en, this message translates to:
  /// **'No location set'**
  String get noLocationSet;

  /// No description provided for @locationMatchmakingPrompt.
  ///
  /// In en, this message translates to:
  /// **'Set your location to appear in matchmaking'**
  String get locationMatchmakingPrompt;

  /// No description provided for @locationUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Location updated to {country}'**
  String locationUpdateSuccess(String country);

  /// No description provided for @locationGpsError.
  ///
  /// In en, this message translates to:
  /// **'Could not determine location. Please check your GPS settings.'**
  String get locationGpsError;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeMode;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get darkTheme;

  /// No description provided for @languageLevel.
  ///
  /// In en, this message translates to:
  /// **'Language Level'**
  String get languageLevel;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not Set'**
  String get notSet;

  /// No description provided for @editLearningLanguages.
  ///
  /// In en, this message translates to:
  /// **'Edit Learning Languages'**
  String get editLearningLanguages;

  /// No description provided for @noLanguagesSelectedYet.
  ///
  /// In en, this message translates to:
  /// **'No languages selected yet.'**
  String get noLanguagesSelectedYet;

  /// No description provided for @dailyReminders.
  ///
  /// In en, this message translates to:
  /// **'Daily Learning Reminders'**
  String get dailyReminders;

  /// No description provided for @dailyRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get daily practice sentences for your topics'**
  String get dailyRemindersSubtitle;

  /// No description provided for @dailyRemindersEnabled.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders enabled'**
  String get dailyRemindersEnabled;

  /// No description provided for @dailyRemindersDisabled.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders disabled'**
  String get dailyRemindersDisabled;

  /// No description provided for @locationDiscoverability.
  ///
  /// In en, this message translates to:
  /// **'Location Discoverability'**
  String get locationDiscoverability;

  /// No description provided for @locationDiscoverabilitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow others to see your location in Match Web'**
  String get locationDiscoverabilitySubtitle;

  /// No description provided for @locationDiscoverabilityEnabled.
  ///
  /// In en, this message translates to:
  /// **'Location discoverability enabled'**
  String get locationDiscoverabilityEnabled;

  /// No description provided for @locationDiscoverabilityDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location discoverability disabled'**
  String get locationDiscoverabilityDisabled;

  /// No description provided for @deactivateAccount.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Account'**
  String get deactivateAccount;

  /// No description provided for @deactivateAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This action is permanent and you will not be able to log back into your account.'**
  String get deactivateAccountConfirm;

  /// No description provided for @deactivatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Deactivating account...'**
  String get deactivatingAccount;

  /// No description provided for @deactivateAccountError.
  ///
  /// In en, this message translates to:
  /// **'Failed to deactivate: {error}'**
  String deactivateAccountError(String error);

  /// No description provided for @levelLockedUpgradePrompt.
  ///
  /// In en, this message translates to:
  /// **'Higher levels are locked. Upgrade to Premium to change your difficulty!'**
  String get levelLockedUpgradePrompt;

  /// No description provided for @languageLevelUpdated.
  ///
  /// In en, this message translates to:
  /// **'Language level updated to {strength}'**
  String languageLevelUpdated(String strength);

  /// No description provided for @myGroups.
  ///
  /// In en, this message translates to:
  /// **'My Groups'**
  String get myGroups;

  /// No description provided for @joinGroup.
  ///
  /// In en, this message translates to:
  /// **'Join a Group'**
  String get joinGroup;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @enterGroupCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Group Code'**
  String get enterGroupCode;

  /// No description provided for @joinGroupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Successfully joined group!'**
  String get joinGroupSuccess;

  /// No description provided for @noGroupsJoined.
  ///
  /// In en, this message translates to:
  /// **'You are not in any groups yet.\nCreate one to get started!'**
  String get noGroupsJoined;

  /// No description provided for @newGroup.
  ///
  /// In en, this message translates to:
  /// **'NEW GROUP'**
  String get newGroup;

  /// No description provided for @pendingInvitations.
  ///
  /// In en, this message translates to:
  /// **'Pending Invitations ({count})'**
  String pendingInvitations(int count);

  /// No description provided for @languageLabelWithParam.
  ///
  /// In en, this message translates to:
  /// **'Language: {language}'**
  String languageLabelWithParam(String language);

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @joinedGroupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Joined group successfully!'**
  String get joinedGroupSuccess;

  /// No description provided for @inviteToGroup.
  ///
  /// In en, this message translates to:
  /// **'Invite to {groupName}'**
  String inviteToGroup(String groupName);

  /// No description provided for @searchByPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search by name or email...'**
  String get searchByPlaceholder;

  /// No description provided for @typeToFindUsers.
  ///
  /// In en, this message translates to:
  /// **'Type to find users'**
  String get typeToFindUsers;

  /// No description provided for @noUsersMatched.
  ///
  /// In en, this message translates to:
  /// **'No users matched your search'**
  String get noUsersMatched;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @invitationSent.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {displayName}!'**
  String invitationSent(String displayName);

  /// No description provided for @membersOfGroup.
  ///
  /// In en, this message translates to:
  /// **'Members of {groupName}'**
  String membersOfGroup(String groupName);

  /// No description provided for @creator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get creator;

  /// No description provided for @member.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get member;

  /// No description provided for @removeMember.
  ///
  /// In en, this message translates to:
  /// **'Remove Member?'**
  String get removeMember;

  /// No description provided for @removeMemberConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove {displayName} from this group?'**
  String removeMemberConfirm(String displayName);

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @memberRemoved.
  ///
  /// In en, this message translates to:
  /// **'{displayName} removed.'**
  String memberRemoved(String displayName);

  /// No description provided for @leaveGroup.
  ///
  /// In en, this message translates to:
  /// **'Leave Group?'**
  String get leaveGroup;

  /// No description provided for @leaveGroupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave \"{groupName}\"?'**
  String leaveGroupConfirm(String groupName);

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @leftGroupSuccess.
  ///
  /// In en, this message translates to:
  /// **'You left the group.'**
  String get leftGroupSuccess;

  /// No description provided for @deleteGroup.
  ///
  /// In en, this message translates to:
  /// **'Delete Group?'**
  String get deleteGroup;

  /// No description provided for @deleteGroupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete \"{groupName}\"? This action cannot be undone.'**
  String deleteGroupConfirm(String groupName);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteGroupSuccess.
  ///
  /// In en, this message translates to:
  /// **'Group deleted successfully.'**
  String get deleteGroupSuccess;

  /// No description provided for @groupCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code: {code}'**
  String groupCodeLabel(String code);

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied to clipboard!'**
  String get codeCopied;

  /// No description provided for @manageMembers.
  ///
  /// In en, this message translates to:
  /// **'Manage Members'**
  String get manageMembers;

  /// No description provided for @deleteGroupMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get deleteGroupMenu;

  /// No description provided for @leaveGroupMenu.
  ///
  /// In en, this message translates to:
  /// **'Leave Group'**
  String get leaveGroupMenu;

  /// No description provided for @memberCount.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max} members'**
  String memberCount(int count, int max);

  /// No description provided for @freeUserGroupLimit.
  ///
  /// In en, this message translates to:
  /// **'Free users can only create one group. Upgrade to create unlimited groups!'**
  String get freeUserGroupLimit;

  /// No description provided for @createGroup.
  ///
  /// In en, this message translates to:
  /// **'Create a New Group'**
  String get createGroup;

  /// No description provided for @groupNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Group Name e.g., French Group'**
  String get groupNamePlaceholder;

  /// No description provided for @selectLanguagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select a Language'**
  String get selectLanguagePlaceholder;

  /// No description provided for @groupCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Group created successfully!'**
  String get groupCreateSuccess;

  /// No description provided for @pleaseSelectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Please select a language.'**
  String get pleaseSelectLanguage;

  /// No description provided for @groupNameSuffixError.
  ///
  /// In en, this message translates to:
  /// **'Name must end with \' Group\' (e.g., \'Spanish Group\').'**
  String get groupNameSuffixError;

  /// No description provided for @languageMismatchError.
  ///
  /// In en, this message translates to:
  /// **'Name mismatch with a supported language'**
  String get languageMismatchError;

  /// No description provided for @groupNamePrefixError.
  ///
  /// In en, this message translates to:
  /// **'Name must start with a supported language (e.g., \'French Group\').'**
  String get groupNamePrefixError;

  /// No description provided for @groupMottoLabel.
  ///
  /// In en, this message translates to:
  /// **'Group Motto'**
  String get groupMottoLabel;

  /// No description provided for @groupMottoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Learning Spanish is fun'**
  String get groupMottoPlaceholder;

  /// No description provided for @groupMottoLimitError.
  ///
  /// In en, this message translates to:
  /// **'Motto cannot exceed 25 characters'**
  String get groupMottoLimitError;

  /// No description provided for @joinLinguaLeap.
  ///
  /// In en, this message translates to:
  /// **'Join LinguaLeap'**
  String get joinLinguaLeap;

  /// No description provided for @joinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account to start your journey.'**
  String get joinSubtitle;

  /// No description provided for @fullNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Full Name / Username'**
  String get fullNamePlaceholder;

  /// No description provided for @usernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Username is required'**
  String get usernameRequired;

  /// No description provided for @usernameTaken.
  ///
  /// In en, this message translates to:
  /// **'Username already taken'**
  String get usernameTaken;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalidEmail;

  /// No description provided for @emailExists.
  ///
  /// In en, this message translates to:
  /// **'Email already exists'**
  String get emailExists;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @registrationSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You have successfully registered.\nClick Ok to continue'**
  String get registrationSuccessMessage;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'CREATE ACCOUNT'**
  String get createAccountButton;

  /// No description provided for @joinWith.
  ///
  /// In en, this message translates to:
  /// **'Join with:'**
  String get joinWith;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get logIn;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @messageTitle.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageTitle;

  /// No description provided for @opponentDeclined.
  ///
  /// In en, this message translates to:
  /// **'Opponent declined to match at this time. Try again later.'**
  String get opponentDeclined;

  /// No description provided for @globalMatchInvite.
  ///
  /// In en, this message translates to:
  /// **'Global Match Invitation!'**
  String get globalMatchInvite;

  /// No description provided for @globalMatchChallengeDetails.
  ///
  /// In en, this message translates to:
  /// **'{inviterName} challenged you to a {strength} match on \"{topic}\" in {language}!'**
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  );

  /// No description provided for @acceptChallenge.
  ///
  /// In en, this message translates to:
  /// **'Accept Challenge'**
  String get acceptChallenge;

  /// No description provided for @globalMatchAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Global Match Awaiting'**
  String get globalMatchAwaiting;

  /// No description provided for @globalMatchAwaitingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play with someone at your level in {language}.'**
  String globalMatchAwaitingSubtitle(String language);

  /// No description provided for @voiceGameReady.
  ///
  /// In en, this message translates to:
  /// **'Voice Game Ready!'**
  String get voiceGameReady;

  /// No description provided for @voiceGameReadySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your group members have started a match. Jump in now to earn points!'**
  String get voiceGameReadySubtitle;

  /// No description provided for @joinMatch.
  ///
  /// In en, this message translates to:
  /// **'Join Match'**
  String get joinMatch;

  /// No description provided for @friendlyMatchAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Friendly Match Awaiting'**
  String get friendlyMatchAwaiting;

  /// No description provided for @friendlyMatchAwaitingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Earn +10 points for each correct phrase.'**
  String get friendlyMatchAwaitingSubtitle;

  /// No description provided for @startingGame.
  ///
  /// In en, this message translates to:
  /// **'Starting game...'**
  String get startingGame;

  /// No description provided for @startGameDialogDescription.
  ///
  /// In en, this message translates to:
  /// **'Select a topic, lesson, and choose who you want to play with from your group.'**
  String get startGameDialogDescription;

  /// No description provided for @topicLabel.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get topicLabel;

  /// No description provided for @lessonLabel.
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get lessonLabel;

  /// No description provided for @selectDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Select difficulty'**
  String get selectDifficulty;

  /// No description provided for @selectFriendlyPlayers.
  ///
  /// In en, this message translates to:
  /// **'Select For Friendly Players (2-5)'**
  String get selectFriendlyPlayers;

  /// No description provided for @liveInChat.
  ///
  /// In en, this message translates to:
  /// **'Live in Chat'**
  String get liveInChat;

  /// No description provided for @away.
  ///
  /// In en, this message translates to:
  /// **'Away'**
  String get away;

  /// No description provided for @findMatch.
  ///
  /// In en, this message translates to:
  /// **'FIND MATCH'**
  String get findMatch;

  /// No description provided for @friendly.
  ///
  /// In en, this message translates to:
  /// **'FRIENDLY'**
  String get friendly;

  /// No description provided for @errorSelectTopicStrength.
  ///
  /// In en, this message translates to:
  /// **'Please select a topic and strength.'**
  String get errorSelectTopicStrength;

  /// No description provided for @errorSelectTopicLessonStrength.
  ///
  /// In en, this message translates to:
  /// **'Please select a topic, lesson, and strength.'**
  String get errorSelectTopicLessonStrength;

  /// No description provided for @errorSelectAtLeastTwoPlayers.
  ///
  /// In en, this message translates to:
  /// **'Select at least 2 players to start.'**
  String get errorSelectAtLeastTwoPlayers;

  /// No description provided for @voiceGameRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Game Rules'**
  String get voiceGameRulesTitle;

  /// No description provided for @voiceGameRulesDescription.
  ///
  /// In en, this message translates to:
  /// **'Please review the game rules and scoring details below.'**
  String get voiceGameRulesDescription;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// No description provided for @findMatchRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Match'**
  String get findMatchRuleTitle;

  /// No description provided for @findMatchRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Challenge random opponents globally who are at your same level and studying the same topic.'**
  String get findMatchRuleDescription;

  /// No description provided for @friendlyRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Friendly'**
  String get friendlyRuleTitle;

  /// No description provided for @friendlyRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Play directly with selected members from your current group.'**
  String get friendlyRuleDescription;

  /// No description provided for @scoringRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Scoring'**
  String get scoringRuleTitle;

  /// No description provided for @scoringRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Earn +10 points for every correct phonetic match or accurate translation validated by AI.'**
  String get scoringRuleDescription;

  /// No description provided for @turnsRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Turns'**
  String get turnsRuleTitle;

  /// No description provided for @turnsRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Players take turns to speak. Tap \'START TURN\' and hold the microphone button while speaking until transcribed words appear for AI evaluation.'**
  String get turnsRuleDescription;

  /// No description provided for @prerequisiteRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Prerequisite'**
  String get prerequisiteRuleTitle;

  /// No description provided for @prerequisiteRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'We recommend completing the \"Learning Track\" lessons for a topic before playing to ensure you have the required vocabulary.'**
  String get prerequisiteRuleDescription;

  /// No description provided for @difficultyRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficultyRuleTitle;

  /// No description provided for @difficultyRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'Game prompts are automatically set based on your current Language Strength (Beginner, Intermediate, or Pro).'**
  String get difficultyRuleDescription;

  /// No description provided for @fairplayRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Fairplay'**
  String get fairplayRuleTitle;

  /// No description provided for @fairplayRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'To keep the game fun and effective, avoid using external translation tools or dictionaries during play.'**
  String get fairplayRuleDescription;

  /// No description provided for @cancellationRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancellation'**
  String get cancellationRuleTitle;

  /// No description provided for @cancellationRuleDescription.
  ///
  /// In en, this message translates to:
  /// **'You can decline or cancel match invites at any time. Cancelling an active session ends the game for all players.'**
  String get cancellationRuleDescription;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatTitle;

  /// No description provided for @liveNow.
  ///
  /// In en, this message translates to:
  /// **'Live Now:'**
  String get liveNow;

  /// No description provided for @severalTyping.
  ///
  /// In en, this message translates to:
  /// **'Several people are typing...'**
  String get severalTyping;

  /// No description provided for @oneTyping.
  ///
  /// In en, this message translates to:
  /// **'{name} is typing...'**
  String oneTyping(String name);

  /// No description provided for @twoTyping.
  ///
  /// In en, this message translates to:
  /// **'{name1} and {name2} are typing...'**
  String twoTyping(String name1, String name2);

  /// No description provided for @typeMessagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeMessagePlaceholder;

  /// No description provided for @replyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String replyingTo(String name);

  /// No description provided for @translationInstruction.
  ///
  /// In en, this message translates to:
  /// **'tap chat once to see translation. \ndouble tap to close translation'**
  String get translationInstruction;

  /// No description provided for @editMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Message'**
  String get editMessageTitle;

  /// No description provided for @editMessagePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Edit your message...'**
  String get editMessagePlaceholder;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cannotSave.
  ///
  /// In en, this message translates to:
  /// **'Cannot Save'**
  String get cannotSave;

  /// No description provided for @messageEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Message cannot be empty.'**
  String get messageEmptyError;

  /// No description provided for @speak.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get speak;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @translating.
  ///
  /// In en, this message translates to:
  /// **'Translating...'**
  String get translating;

  /// No description provided for @unknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown User'**
  String get unknownUser;

  /// No description provided for @originalSender.
  ///
  /// In en, this message translates to:
  /// **'Original Sender'**
  String get originalSender;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'checking...'**
  String get checking;

  /// No description provided for @edited.
  ///
  /// In en, this message translates to:
  /// **'(edited)'**
  String get edited;

  /// No description provided for @gameCancelled.
  ///
  /// In en, this message translates to:
  /// **'Game Cancelled. Returning to chat...'**
  String get gameCancelled;

  /// No description provided for @initializingContent.
  ///
  /// In en, this message translates to:
  /// **'Initializing game content...'**
  String get initializingContent;

  /// No description provided for @yourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your Turn!'**
  String get yourTurn;

  /// No description provided for @waitingForPlayer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Player {index}...'**
  String waitingForPlayer(int index);

  /// No description provided for @translateToLanguage.
  ///
  /// In en, this message translates to:
  /// **'Translate to {language}:'**
  String translateToLanguage(String language);

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get listening;

  /// No description provided for @analyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing...'**
  String get analyzing;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'CORRECT!'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In en, this message translates to:
  /// **'INCORRECT'**
  String get incorrect;

  /// No description provided for @pointsAdded.
  ///
  /// In en, this message translates to:
  /// **'+10 Points'**
  String get pointsAdded;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'CONGRATULATIONS!'**
  String get congratulations;

  /// No description provided for @gameOver.
  ///
  /// In en, this message translates to:
  /// **'GAME OVER'**
  String get gameOver;

  /// No description provided for @itsADraw.
  ///
  /// In en, this message translates to:
  /// **'IT\'S A DRAW!'**
  String get itsADraw;

  /// No description provided for @winnerAnnounce.
  ///
  /// In en, this message translates to:
  /// **'{winnerNames} WINS!'**
  String winnerAnnounce(String winnerNames);

  /// No description provided for @player.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get player;

  /// No description provided for @backToChat.
  ///
  /// In en, this message translates to:
  /// **'BACK TO CHAT'**
  String get backToChat;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'PLAY AGAIN'**
  String get playAgain;

  /// No description provided for @microphonePermission.
  ///
  /// In en, this message translates to:
  /// **'Microphone Permission'**
  String get microphonePermission;

  /// No description provided for @micPermissionDetailed.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required to play the voice game. Please enable it in your device settings.'**
  String get micPermissionDetailed;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @micPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required to play the voice game.'**
  String get micPermissionRequired;

  /// No description provided for @speechNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Speech not enabled or already listening.'**
  String get speechNotEnabled;

  /// No description provided for @micAlreadyActive.
  ///
  /// In en, this message translates to:
  /// **'Microphone already active.'**
  String get micAlreadyActive;

  /// No description provided for @speechInitFailed.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition initialization failed or was not allowed.'**
  String get speechInitFailed;

  /// No description provided for @gameSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Game Session Ended'**
  String get gameSessionEnded;

  /// No description provided for @gameSessionEndedDescription.
  ///
  /// In en, this message translates to:
  /// **'This game session has been cancelled or closed by a player.'**
  String get gameSessionEndedDescription;

  /// No description provided for @findNewMatch.
  ///
  /// In en, this message translates to:
  /// **'Find New Match'**
  String get findNewMatch;

  /// No description provided for @endGame.
  ///
  /// In en, this message translates to:
  /// **'End Game?'**
  String get endGame;

  /// No description provided for @endGameConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this active game?'**
  String get endGameConfirm;

  /// No description provided for @keepPlaying.
  ///
  /// In en, this message translates to:
  /// **'Keep Playing'**
  String get keepPlaying;

  /// No description provided for @cancelGame.
  ///
  /// In en, this message translates to:
  /// **'Cancel Game'**
  String get cancelGame;

  /// No description provided for @playerLeftGame.
  ///
  /// In en, this message translates to:
  /// **'{name} has left the game.'**
  String playerLeftGame(String name);

  /// No description provided for @questionCountIndicator.
  ///
  /// In en, this message translates to:
  /// **'Question {count} of 10'**
  String questionCountIndicator(int count);

  /// No description provided for @globalMatchmakingTitle.
  ///
  /// In en, this message translates to:
  /// **'Global Matchmaking'**
  String get globalMatchmakingTitle;

  /// No description provided for @opponentFound.
  ///
  /// In en, this message translates to:
  /// **'Opponent Found!'**
  String get opponentFound;

  /// No description provided for @challengeReceived.
  ///
  /// In en, this message translates to:
  /// **'Challenge Received!'**
  String get challengeReceived;

  /// No description provided for @waitingForResponse.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Response...'**
  String get waitingForResponse;

  /// No description provided for @waitingForOpponentToAccept.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to accept...'**
  String waitingForOpponentToAccept(String name);

  /// No description provided for @opponentWaitingForYou.
  ///
  /// In en, this message translates to:
  /// **'{name} is waiting for you...'**
  String opponentWaitingForYou(String name);

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @opponent.
  ///
  /// In en, this message translates to:
  /// **'Opponent'**
  String get opponent;

  /// No description provided for @lookingForPartners.
  ///
  /// In en, this message translates to:
  /// **'Looking for {strength} partners\nin {language}...'**
  String lookingForPartners(String strength, String language);

  /// No description provided for @indexRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Index required. Please check your console for the link.'**
  String get indexRequiredError;

  /// No description provided for @connectionIssueRetrying.
  ///
  /// In en, this message translates to:
  /// **'Connection issue. Retrying...'**
  String get connectionIssueRetrying;

  /// No description provided for @invitationSentTo.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {name}!'**
  String invitationSentTo(String name);

  /// No description provided for @failedToSendInvitation.
  ///
  /// In en, this message translates to:
  /// **'Failed to send invitation.'**
  String get failedToSendInvitation;

  /// No description provided for @matchAccepted.
  ///
  /// In en, this message translates to:
  /// **'MATCH ACCEPTED!'**
  String get matchAccepted;

  /// No description provided for @preparingGame.
  ///
  /// In en, this message translates to:
  /// **'Preparing game...'**
  String get preparingGame;

  /// No description provided for @tapProfileToInvite.
  ///
  /// In en, this message translates to:
  /// **'Tap a profile in the web to invite them.'**
  String get tapProfileToInvite;

  /// No description provided for @matchmakingTopicFooter.
  ///
  /// In en, this message translates to:
  /// **'Topic: {topic} • {strength}'**
  String matchmakingTopicFooter(String topic, String strength);

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry! Enter your email below to receive a password reset link.'**
  String get forgotPasswordDescription;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'SEND RESET LINK'**
  String get sendResetLink;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'‹ Back to Login'**
  String get backToLogin;

  /// No description provided for @userProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'User Profile'**
  String get userProfileTitle;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @noBioYet.
  ///
  /// In en, this message translates to:
  /// **'This user hasn\'t written a bio yet.'**
  String get noBioYet;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @selectLanguageForContent.
  ///
  /// In en, this message translates to:
  /// **'Select a language for content generation.'**
  String get selectLanguageForContent;

  /// No description provided for @setLanguageLevelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please set your language level from your profile first.'**
  String get setLanguageLevelPrompt;

  /// No description provided for @generatingQuestions.
  ///
  /// In en, this message translates to:
  /// **'Generating fresh questions...'**
  String get generatingQuestions;

  /// No description provided for @noQuestionsYet.
  ///
  /// In en, this message translates to:
  /// **'No Questions Yet'**
  String get noQuestionsYet;

  /// No description provided for @noQuestionsFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any questions for your current level. Click below to generate fresh content!'**
  String get noQuestionsFoundDescription;

  /// No description provided for @generateContent.
  ///
  /// In en, this message translates to:
  /// **'GENERATE CONTENT'**
  String get generateContent;

  /// No description provided for @questionProgress.
  ///
  /// In en, this message translates to:
  /// **'QUESTION {index} OF {total}'**
  String questionProgress(int index, int total);

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueLabel;

  /// No description provided for @checkAnswer.
  ///
  /// In en, this message translates to:
  /// **'CHECK ANSWER'**
  String get checkAnswer;

  /// No description provided for @gotItLabel.
  ///
  /// In en, this message translates to:
  /// **'GOT IT'**
  String get gotItLabel;

  /// No description provided for @correctAnswerLabel.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: {answer}'**
  String correctAnswerLabel(String answer);

  /// No description provided for @resumeQuizDescription.
  ///
  /// In en, this message translates to:
  /// **'We saved your progress for {lesson}. Would you like to continue or start over?'**
  String resumeQuizDescription(String lesson);

  /// No description provided for @continueQuiz.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE QUIZ'**
  String get continueQuiz;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'START OVER'**
  String get startOver;

  /// No description provided for @levelUpSuccess.
  ///
  /// In en, this message translates to:
  /// **'You just leveled up your skills!'**
  String get levelUpSuccess;

  /// No description provided for @accuracy.
  ///
  /// In en, this message translates to:
  /// **'ACCURACY'**
  String get accuracy;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'POINTS'**
  String get points;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Learn Your Way'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Master new languages with interactive solo quizzes and personalized lesson plans.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Learn Together'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Create or join language groups to practice with friends and learn from each other in real-time.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Play & Progress'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Challenge your friends in AI-powered voice games and watch your language strength grow!'**
  String get onboardingDesc3;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'SKIP'**
  String get skip;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get done;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get next;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @createNewTopic.
  ///
  /// In en, this message translates to:
  /// **'Create New Topic'**
  String get createNewTopic;

  /// No description provided for @topicNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Topic Name'**
  String get topicNameLabel;

  /// No description provided for @learningGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Learning Goal'**
  String get learningGoalLabel;

  /// No description provided for @learningGoalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Master office small talk'**
  String get learningGoalHint;

  /// No description provided for @customLearning.
  ///
  /// In en, this message translates to:
  /// **'Custom Learning'**
  String get customLearning;

  /// No description provided for @customLearningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter a subject you want to master, or select one of our verified suggestions below.'**
  String get customLearningSubtitle;

  /// No description provided for @topicNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Business Coffee Talk'**
  String get topicNameHint;

  /// No description provided for @exploreSuggestions.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE SUGGESTIONS'**
  String get exploreSuggestions;

  /// No description provided for @searchTopics.
  ///
  /// In en, this message translates to:
  /// **'Search topics...'**
  String get searchTopics;

  /// No description provided for @createTopicButton.
  ///
  /// In en, this message translates to:
  /// **'CREATE TOPIC'**
  String get createTopicButton;

  /// No description provided for @pleaseEnterTopicName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a topic name.'**
  String get pleaseEnterTopicName;

  /// No description provided for @pleaseEnterLearningGoal.
  ///
  /// In en, this message translates to:
  /// **'Please enter a learning goal.'**
  String get pleaseEnterLearningGoal;

  /// No description provided for @learningGoalTooLong.
  ///
  /// In en, this message translates to:
  /// **'Learning goal must not exceed 50 characters.'**
  String get learningGoalTooLong;

  /// No description provided for @topicCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Topic \'{topic}\' created successfully!'**
  String topicCreatedSuccess(String topic);

  /// No description provided for @failedToCreateTopic.
  ///
  /// In en, this message translates to:
  /// **'Failed to create topic.'**
  String get failedToCreateTopic;

  /// No description provided for @topicSelected.
  ///
  /// In en, this message translates to:
  /// **'\'{topic}\' selected!'**
  String topicSelected(String topic);

  /// No description provided for @alreadyStudyingTopic.
  ///
  /// In en, this message translates to:
  /// **'You are already studying \'{topic}\'. How would you like to proceed?'**
  String alreadyStudyingTopic(String topic);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noMissedTopics.
  ///
  /// In en, this message translates to:
  /// **'No missed topics'**
  String get noMissedTopics;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @newMessage.
  ///
  /// In en, this message translates to:
  /// **'New Message'**
  String get newMessage;

  /// No description provided for @groupInvitation.
  ///
  /// In en, this message translates to:
  /// **'Group Invitation'**
  String get groupInvitation;

  /// No description provided for @gameChallenge.
  ///
  /// In en, this message translates to:
  /// **'Game Challenge'**
  String get gameChallenge;

  /// No description provided for @dailyPractice.
  ///
  /// In en, this message translates to:
  /// **'Daily Practice'**
  String get dailyPractice;

  /// No description provided for @systemAlert.
  ///
  /// In en, this message translates to:
  /// **'System Alert'**
  String get systemAlert;

  /// No description provided for @dailyLife.
  ///
  /// In en, this message translates to:
  /// **'Daily Life'**
  String get dailyLife;

  /// No description provided for @travel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get travel;

  /// No description provided for @social.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get social;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @noTopicsFound.
  ///
  /// In en, this message translates to:
  /// **'No topics found yet'**
  String get noTopicsFound;

  /// No description provided for @couldNotSaveMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not save message: {error}'**
  String couldNotSaveMessage(String error);

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard!'**
  String get copiedToClipboard;

  /// No description provided for @goPremium.
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get goPremium;

  /// No description provided for @billingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Billing services are currently unavailable. Please ensure you have added your RevenueCat API keys in purchase_service.dart.'**
  String get billingUnavailable;

  /// No description provided for @purchaseStatus.
  ///
  /// In en, this message translates to:
  /// **'Purchase Status'**
  String get purchaseStatus;

  /// No description provided for @purchaseSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Purchase successful!'**
  String get purchaseSuccessful;

  /// No description provided for @selectLanguages.
  ///
  /// In en, this message translates to:
  /// **'Select Languages'**
  String get selectLanguages;

  /// No description provided for @languagesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Languages updated successfully!'**
  String get languagesUpdated;

  /// No description provided for @languageAdded.
  ///
  /// In en, this message translates to:
  /// **'\'{language}\' added'**
  String languageAdded(String language);

  /// No description provided for @languageRemoved.
  ///
  /// In en, this message translates to:
  /// **'\'{language}\' removed'**
  String languageRemoved(String language);

  /// No description provided for @errorLoadingGameState.
  ///
  /// In en, this message translates to:
  /// **'Error loading game state.'**
  String get errorLoadingGameState;

  /// No description provided for @proceedToTopic.
  ///
  /// In en, this message translates to:
  /// **'Proceed To Topic'**
  String get proceedToTopic;

  /// No description provided for @noLessonsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No lessons available for this topic yet. Click the above refresh button to generate content.'**
  String get noLessonsAvailable;

  /// No description provided for @proceedToQuiz.
  ///
  /// In en, this message translates to:
  /// **'proceed to quiz'**
  String get proceedToQuiz;

  /// No description provided for @proceedToClass.
  ///
  /// In en, this message translates to:
  /// **'proceed to class'**
  String get proceedToClass;

  /// No description provided for @lessonClassTitle.
  ///
  /// In en, this message translates to:
  /// **'Learning Class'**
  String get lessonClassTitle;

  /// No description provided for @studyMode.
  ///
  /// In en, this message translates to:
  /// **'Study Mode'**
  String get studyMode;

  /// No description provided for @practiceMode.
  ///
  /// In en, this message translates to:
  /// **'Practice Mode'**
  String get practiceMode;

  /// No description provided for @tapToListen.
  ///
  /// In en, this message translates to:
  /// **'Tap to listen'**
  String get tapToListen;

  /// No description provided for @showTranslation.
  ///
  /// In en, this message translates to:
  /// **'Show Translation'**
  String get showTranslation;

  /// No description provided for @hideTranslation.
  ///
  /// In en, this message translates to:
  /// **'Hide Translation'**
  String get hideTranslation;

  /// No description provided for @nextPhrase.
  ///
  /// In en, this message translates to:
  /// **'Next Phrase'**
  String get nextPhrase;

  /// No description provided for @previousPhrase.
  ///
  /// In en, this message translates to:
  /// **'Previous Phrase'**
  String get previousPhrase;

  /// No description provided for @completeClass.
  ///
  /// In en, this message translates to:
  /// **'Complete Class'**
  String get completeClass;

  /// No description provided for @classCompleted.
  ///
  /// In en, this message translates to:
  /// **'Class Completed!'**
  String get classCompleted;

  /// No description provided for @classCompletedDesc.
  ///
  /// In en, this message translates to:
  /// **'You\'ve mastered the key phrases for this lesson. Ready for the quiz?'**
  String get classCompletedDesc;

  /// No description provided for @feedbackLegendary.
  ///
  /// In en, this message translates to:
  /// **'Legendary! 🏆'**
  String get feedbackLegendary;

  /// No description provided for @feedbackSpotOn.
  ///
  /// In en, this message translates to:
  /// **'Spot on! 🎯'**
  String get feedbackSpotOn;

  /// No description provided for @feedbackBrilliant.
  ///
  /// In en, this message translates to:
  /// **'Brilliant! ✨'**
  String get feedbackBrilliant;

  /// No description provided for @feedbackPerfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect! ⭐'**
  String get feedbackPerfect;

  /// No description provided for @feedbackKeepItUp.
  ///
  /// In en, this message translates to:
  /// **'Keep it up! 💪'**
  String get feedbackKeepItUp;

  /// No description provided for @feedbackNotQuite.
  ///
  /// In en, this message translates to:
  /// **'Not quite... 😕'**
  String get feedbackNotQuite;

  /// No description provided for @feedbackOops.
  ///
  /// In en, this message translates to:
  /// **'Oops! 🛑'**
  String get feedbackOops;

  /// No description provided for @feedbackAlmostThere.
  ///
  /// In en, this message translates to:
  /// **'Almost there! 🤏'**
  String get feedbackAlmostThere;

  /// No description provided for @feedbackKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going! 🔄'**
  String get feedbackKeepGoing;

  /// No description provided for @feedbackToughOne.
  ///
  /// In en, this message translates to:
  /// **'Tough one! 🧠'**
  String get feedbackToughOne;

  /// No description provided for @feedbackExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent! ⭐'**
  String get feedbackExcellent;

  /// No description provided for @feedbackGreatJob.
  ///
  /// In en, this message translates to:
  /// **'Great Job! 👍'**
  String get feedbackGreatJob;

  /// No description provided for @feedbackKeepPracticing.
  ///
  /// In en, this message translates to:
  /// **'Keep Practicing! 📚'**
  String get feedbackKeepPracticing;

  /// No description provided for @feedbackNiceEffort.
  ///
  /// In en, this message translates to:
  /// **'Nice Effort! 🌈'**
  String get feedbackNiceEffort;

  /// No description provided for @knownLanguageWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Language Warning'**
  String get knownLanguageWarningTitle;

  /// No description provided for @knownLanguageWarningDescription.
  ///
  /// In en, this message translates to:
  /// **'The selected language is your known language. Do you want to proceed and still generate content?'**
  String get knownLanguageWarningDescription;

  /// No description provided for @knownLanguageWarningEditDescription.
  ///
  /// In en, this message translates to:
  /// **'The selected language is your known language. Do you want to proceed and still add it?'**
  String get knownLanguageWarningEditDescription;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @noLearningLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Learning Language Required'**
  String get noLearningLanguageTitle;

  /// No description provided for @noLearningLanguageMessage.
  ///
  /// In en, this message translates to:
  /// **'You must select at least one learning language to proceed. Please go to settings to choose your languages.'**
  String get noLearningLanguageMessage;

  /// No description provided for @goToSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings'**
  String get goToSettings;

  /// No description provided for @reviewPronunciation.
  ///
  /// In en, this message translates to:
  /// **'Review Pronunciation'**
  String get reviewPronunciation;

  /// No description provided for @turnTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Turn timed out!'**
  String get turnTimedOut;

  /// No description provided for @freeUserJoinLimit.
  ///
  /// In en, this message translates to:
  /// **'Free users can only join one group. Upgrade for unlimited access!'**
  String get freeUserJoinLimit;

  /// No description provided for @freeUserAcceptLimit.
  ///
  /// In en, this message translates to:
  /// **'Free users can only join one group. Upgrade to accept more invites!'**
  String get freeUserAcceptLimit;

  /// No description provided for @invitedUserGroupLimit.
  ///
  /// In en, this message translates to:
  /// **'This user is already in a group and cannot be invited (Free Tier limit).'**
  String get invitedUserGroupLimit;

  /// No description provided for @retryInitialization.
  ///
  /// In en, this message translates to:
  /// **'RETRY INITIALIZATION'**
  String get retryInitialization;

  /// No description provided for @waitingForHost.
  ///
  /// In en, this message translates to:
  /// **'Waiting for host to start...'**
  String get waitingForHost;

  /// No description provided for @holdToStartTurn.
  ///
  /// In en, this message translates to:
  /// **'Hold the mic to start your turn!'**
  String get holdToStartTurn;

  /// No description provided for @waitingForDuration.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been waiting for {duration}'**
  String waitingForDuration(String duration);

  /// No description provided for @keptOpponentWaiting.
  ///
  /// In en, this message translates to:
  /// **'You\'ve kept your opponent waiting for {duration}'**
  String keptOpponentWaiting(String duration);

  /// No description provided for @opponentTranslating.
  ///
  /// In en, this message translates to:
  /// **'Your opponent is translating...'**
  String get opponentTranslating;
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
    'ak',
    'ar',
    'da',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'ha',
    'hi',
    'hu',
    'ig',
    'it',
    'ja',
    'ko',
    'la',
    'nl',
    'pa',
    'pl',
    'pt',
    'ru',
    'sv',
    'sw',
    'ug',
    'uk',
    'ur',
    'yo',
    'zh',
    'zu',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ak':
      return AppLocalizationsAk();
    case 'ar':
      return AppLocalizationsAr();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'ha':
      return AppLocalizationsHa();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'ig':
      return AppLocalizationsIg();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'la':
      return AppLocalizationsLa();
    case 'nl':
      return AppLocalizationsNl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ug':
      return AppLocalizationsUg();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'yo':
      return AppLocalizationsYo();
    case 'zh':
      return AppLocalizationsZh();
    case 'zu':
      return AppLocalizationsZu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
