// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uighur Uyghur (`ug`).
class AppLocalizationsUg extends AppLocalizations {
  AppLocalizationsUg([String locale = 'ug']) : super(locale);

  @override
  String get welcomeBack => 'قايتىپ كەلگىنىڭىزنى قارشى ئالىمىز!';

  @override
  String get loginToContinue => 'داۋاملاشتۇرۇش ئۈچۈن كىرىڭ.';

  @override
  String get emailLabel => 'ئېلخەت';

  @override
  String get passwordLabel => 'ئىم';

  @override
  String get loginButton => 'كىرىش';

  @override
  String get forgotPassword => 'ئىمنى ئۇنتۇپ قالدىڭىزمۇ؟';

  @override
  String get dontHaveAccount => 'ھېساباتىڭىز يوقمۇ؟';

  @override
  String get signUp => 'تىزىملىتىش';

  @override
  String get selectLanguage => 'تىل تاللاڭ';

  @override
  String get continueWith => 'ياكى تۆۋەندىكىلەر بىلەن داۋاملاشتۇرۇڭ';

  @override
  String get selectLanguageLevel => 'تىل سەۋىيىڭىزنى تاللاڭ';

  @override
  String get freeUserLevelLock =>
      'ھەقسىز ئىشلەتكۈچىلەر باشلانغۇچ سەۋىيىگە چەكلىنىدۇ. يۇقىرى قىيىنلىق دەرىجىسى ئۈچۈن Premium غا ئۆستۈرۈڭ!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Premium غا ئۆستۈرۈش';

  @override
  String get cancel => 'ۋاز كېچىش';

  @override
  String get upgrade => 'ئۆستۈرۈش';

  @override
  String get resumeLessons => 'دەرستىنى داۋاملاشتۇرۇش';

  @override
  String get resumeLessonsSubtitle =>
      'ئۆزىڭىز ئۆگەنگەن دەرسلەرنى توختىغان يەردىن داۋاملاشتۇرۇڭ.';

  @override
  String get deactivateTopic => 'تېمىنى تاقاش';

  @override
  String get deactivateTopicSubtitle => 'ئۆگىنىشنى توختىتىپ تۇرۇڭ.';

  @override
  String get areYouSure => 'جەزملەشتۈرەمسىز؟';

  @override
  String removeTopicConfirm(String topic) {
    return 'بۇ \'$topic\' نى ئۆگىنىش تىزىملىكىدىن چىقىرىۋېتىدۇ.';
  }

  @override
  String get deactivate => 'تاقاش';

  @override
  String topicDeactivated(String topic) {
    return '$topic تاقالدى';
  }

  @override
  String get maybeLater => 'كېيىنرەك';

  @override
  String get startLearning => 'ئۆگىنىشنى باشلاش';

  @override
  String get chooseExperience => 'ئۆگىنىش ئۇسۇلىنى تاللاڭ.';

  @override
  String get soloJourney => 'يەككە ئۆگىنىش';

  @override
  String get soloJourneySubtitle => 'ئاساسلارنى ئۆزىڭىزنىڭ سۈرئىتىدە ئۆگىنىڭ.';

  @override
  String get groupChallenge => 'گۇرۇپپا رىقابىتى';

  @override
  String get groupChallengeSubtitle => 'باشقا ئۆگەنگۈچىلەر بىلەن ھەمكارلىشىڭ.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic گۇرۇپپا ئۆگىنىشىگە قوشۇلدى!';
  }

  @override
  String get fullImmersion => 'تولۇق چۆكۈش';

  @override
  String get fullImmersionSubtitle => 'ئەڭ ئۈنۈملۈك ئۇسۇل.';

  @override
  String get notNow => 'ھازىر ئەمەس';

  @override
  String get recommended => 'تەۋسىيە قىلىنغان';

  @override
  String get missedTopics => 'قېلىپ قالغان تېمىلار';

  @override
  String get missedMessages => 'ئۇچۇرلار';

  @override
  String get newTopic => 'يېڭى تېما';

  @override
  String get alreadyStudying => 'You are already studying';

  @override
  String get howToProceed => 'How would you like to proceed?';

  @override
  String get shoppingGroceriesTitle => 'Shopping & Groceries';

  @override
  String get shoppingGroceriesSubtitle => 'Asking for prices, common items.';

  @override
  String get restaurantDiningTitle => 'Restaurant & Dining';

  @override
  String get restaurantDiningSubtitle => 'Ordering food, talking to staff.';

  @override
  String get drivingTrafficTitle => 'Driving & Traffic';

  @override
  String get drivingTrafficSubtitle =>
      'Driving vehicle while obeying traffic signs.';

  @override
  String get atAirportTitle => 'At the Airport';

  @override
  String get atAirportSubtitle => 'Checking in, boarding, customs.';

  @override
  String get weddingsEventsTitle => 'Weddings & Events';

  @override
  String get weddingsEventsSubtitle =>
      'Attending weddings, parties and events.';

  @override
  String get meetingNewPeopleTitle => 'Meeting New People';

  @override
  String get meetingNewPeopleSubtitle =>
      'Introductions, greetings, small talk.';

  @override
  String get bankingFinanceTitle => 'Banking & Finance';

  @override
  String get bankingFinanceSubtitle => 'Money market, checking, credit & debit';

  @override
  String get insuranceServicesTitle => 'Insurance & Services';

  @override
  String get insuranceServicesSubtitle => 'Insurance policies and premiums';

  @override
  String get healthFitnessTitle => 'Health & Fitness';

  @override
  String get healthFitnessSubtitle => 'Medical appointments, exercise routines';

  @override
  String get emergencyServicesTitle => 'Emergency Services';

  @override
  String get emergencyServicesSubtitle => 'Ambulance, fire, police';

  @override
  String get familyFriendsTitle => 'Family & Friends';

  @override
  String get familyFriendsSubtitle => 'Describe your loved ones';

  @override
  String get foodDiningTitle => 'Food & Dining';

  @override
  String get foodDiningSubtitle => 'Order your favorite meal';

  @override
  String get greetingsMannersTitle => 'Greetings & Manners';

  @override
  String get greetingsMannersSubtitle => 'Learn how to say hello';

  @override
  String get schoolEducationTitle => 'School & Education';

  @override
  String get schoolEducationSubtitle => 'Education, going to school & learning';

  @override
  String get travelDirectionsTitle => 'Travel & Directions';

  @override
  String get travelDirectionsSubtitle => 'Ask for directions';

  @override
  String get noLearningTopics => 'ھازىرچە دەرس يوق.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'قايتىپ كەلگىنىڭىزنى قارشى ئالىمىز،';

  @override
  String get upgradeNow => 'ھازىر ئۆستۈرۈڭ';

  @override
  String get freeUserTopicLimit =>
      'ھەقسىز ئىشلەتكۈچىلەر پەقەت ئاساسلىق تېمىلارنىلا ئىشلىتەلەيدۇ.';

  @override
  String get profileTitle => 'ئارخىپ';

  @override
  String get userNotFound => 'ئىشلەتكۈچى تېپىلمىدى.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return 'كېيىنكى سەۋىيىگە يېتىش ئۈچۈن %$percentage';
  }

  @override
  String get strength => 'ئىقتىدار';

  @override
  String get learning => 'ئۆگىنىۋاتقان';

  @override
  String get noLanguagesSelected => 'تىل تاللانمىدى';

  @override
  String get signOut => 'چىكىنىش';

  @override
  String get signingOut => 'چىكىنىۋاتىدۇ...';

  @override
  String get bio => 'قىسقىچە تەرجىمىھال';

  @override
  String get bioPlaceholder => 'ئۆزىڭىز ھەققىدە سۆزلەپ بېرىڭ...';

  @override
  String get editBio => 'تەرجىمىھالنى تەھرىرلەش';

  @override
  String get saveBio => 'تەرجىمىھالنى ساقلاش';

  @override
  String get bioLimitError => '150 ھەرپتىن ئېشىپ كەتمەسلىكى كېرەك';

  @override
  String get bioUpdateSuccess => 'مۇۋەپپەقىيەتلىك ساقلاندى';

  @override
  String get profilePictureUpdateSuccess => 'رەسىم ئالماشتۇرۇلدى!';

  @override
  String profilePictureUpdateError(String error) {
    return 'خاتالىق كۆرۈلدى: $error';
  }

  @override
  String get location => 'ئورۇن';

  @override
  String get noLocationSet => 'ئورۇن بېكىتىلمىدى';

  @override
  String get locationMatchmakingPrompt =>
      'باشقىلارنىڭ سىزنى تېپىشى ئۈچۈن ئورنىڭىزنى بېكىتىڭ';

  @override
  String locationUpdateSuccess(String country) {
    return 'ئورۇن $country غا ئۆزگەرتىلدى';
  }

  @override
  String get locationGpsError => 'ئورنىڭىزنى تاپقىلى بولمىدى.';

  @override
  String get settingsTitle => 'تەڭشەكلەر';

  @override
  String get themeMode => 'كۆرۈنۈش شەكلى';

  @override
  String get lightTheme => 'يورۇق شەكىل';

  @override
  String get darkTheme => 'قاراڭغۇ شەكىل';

  @override
  String get languageLevel => 'تىل سەۋىيىسى';

  @override
  String get notSet => 'بېكىتىلمىدى';

  @override
  String get editLearningLanguages => 'ئۆگىنىۋاتقان تىللارنى تەھرىرلەش';

  @override
  String get noLanguagesSelectedYet => 'تىل تاللانمىدى.';

  @override
  String get dailyReminders => 'كۈندىلىك ئەسكەرتىش';

  @override
  String get dailyRemindersSubtitle => 'ھەر كۈنى مەشىق جۈملىلىرىنى ئېلىڭ';

  @override
  String get dailyRemindersEnabled => 'ئەسكەرتىش ئېچىلدى';

  @override
  String get dailyRemindersDisabled => 'ئەسكەرتىش تاقالدى';

  @override
  String get locationDiscoverability => 'ئورۇن كۆرۈنۈشچانلىقى';

  @override
  String get locationDiscoverabilitySubtitle =>
      'باشقىلارنىڭ سىزنى تېپىشىغا يول قويۇڭ';

  @override
  String get locationDiscoverabilityEnabled => 'ئېچىلدى';

  @override
  String get locationDiscoverabilityDisabled => 'تاقالدى';

  @override
  String get deactivateAccount => 'ھېساباتنى تاقاش';

  @override
  String get deactivateAccountConfirm =>
      'جەزملەشتۈرەمسىز؟ بۇنى ئەسلىگە كەلتۈرگىلى بولمايدۇ.';

  @override
  String get deactivatingAccount => 'ھېسابات تاقىلىۋاتىدۇ...';

  @override
  String deactivateAccountError(String error) {
    return 'خاتالىق: $error';
  }

  @override
  String get levelLockedUpgradePrompt => 'يۇقىرى سەۋىيىلەر قۇلۇپلانغان.';

  @override
  String languageLevelUpdated(String strength) {
    return 'سەۋىيە $strength غا ئۆزگەرتىلدى';
  }

  @override
  String get myGroups => 'گۇرۇپپىلىرىم';

  @override
  String get joinGroup => 'گۇرۇپپىغا كىرىش';

  @override
  String get join => 'كىرىش';

  @override
  String get enterGroupCode => 'گۇرۇپپا كودىنى كىرگۈزۈڭ';

  @override
  String get joinGroupSuccess => 'مۇۋەپپەقىيەتلىك كىردىڭىز!';

  @override
  String get noGroupsJoined => 'سىز تېخى ھېچقانداق گۇرۇپپىدا يوق.';

  @override
  String get newGroup => 'يېڭى گۇرۇپپا';

  @override
  String pendingInvitations(int count) {
    return 'كۈتۈۋاتقان تەكلىپلەر ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'تىل: $language';
  }

  @override
  String get decline => 'رەت قىلىش';

  @override
  String get accept => 'قوبۇل قىلىش';

  @override
  String get joinedGroupSuccess => 'مۇۋەپپەقىيەتلىك كىردىڭىز!';

  @override
  String inviteToGroup(String groupName) {
    return '$groupName غا تەكلىپ قىلىش';
  }

  @override
  String get searchByPlaceholder => 'ئىسىم ياكى ئېلخەت بىلەن ئىزدەش...';

  @override
  String get typeToFindUsers => 'ئىزدەش ئۈچۈن يېزىڭ';

  @override
  String get noUsersMatched => 'ئىشلەتكۈچى تېپىلمىدى';

  @override
  String get invite => 'تەكلىپ قىلىش';

  @override
  String invitationSent(String displayName) {
    return '$displayName غا تەكلىپ ئەۋەتىلدى!';
  }

  @override
  String membersOfGroup(String groupName) {
    return '$groupName ئەزالىرى';
  }

  @override
  String get creator => 'قۇرغۇچى';

  @override
  String get member => 'ئەزا';

  @override
  String get removeMember => 'ئەزانى چىقىرىۋېتىش؟';

  @override
  String removeMemberConfirm(String displayName) {
    return 'جەزملەشتۈرەمسىز؟';
  }

  @override
  String get remove => 'چىقىرىۋېتىش';

  @override
  String memberRemoved(String displayName) {
    return 'چىقىرىۋېتىلدى.';
  }

  @override
  String get leaveGroup => 'گۇرۇپپىدىن چىكىنىش؟';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'جەزملەشتۈرەمسىز؟';
  }

  @override
  String get leave => 'چىكىنىش';

  @override
  String get leftGroupSuccess => 'چىكىندىڭىز.';

  @override
  String get deleteGroup => 'گۇرۇپپىنى ئۆچۈرۈش؟';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'بۇنى ئەسلىگە كەلتۈرگىلى بولمايدۇ.';
  }

  @override
  String get delete => 'ئۆچۈرۈش';

  @override
  String get deleteGroupSuccess => 'ئۆچۈرۈلدى.';

  @override
  String groupCodeLabel(String code) {
    return 'كود: $code';
  }

  @override
  String get codeCopied => 'كود كۆچۈرۈلدى!';

  @override
  String get manageMembers => 'ئەزالارنى باشقۇرۇش';

  @override
  String get deleteGroupMenu => 'گۇرۇپپىنى ئۆچۈرۈش';

  @override
  String get leaveGroupMenu => 'گۇرۇپپىدىن چىكىنىش';

  @override
  String memberCount(int count, int max) {
    return 'ئەزا $count/$max';
  }

  @override
  String get freeUserGroupLimit =>
      'ھەقسىز ئىشلەتكۈچىلەر پەقەت بىرلا گۇرۇپپا قۇرالايدۇ.';

  @override
  String get createGroup => 'يېڭى گۇرۇپپا قۇرۇش';

  @override
  String get groupNamePlaceholder => 'گۇرۇپپا ئىسمى';

  @override
  String get selectLanguagePlaceholder => 'تىل تاللاڭ';

  @override
  String get groupCreateSuccess => 'قۇرۇلدى!';

  @override
  String get pleaseSelectLanguage => 'تىل تاللاڭ.';

  @override
  String get groupNameSuffixError => 'ئىسىم \' Group\' بىلەن تۈگىشى كېرەك.';

  @override
  String get languageMismatchError => 'تىل ماس كەلمىدى';

  @override
  String get groupNamePrefixError =>
      'ئىسىم تاللانغان تىل بىلەن باشلىنىشى كېرەك.';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'LinguaLeap غا قوشۇلۇڭ';

  @override
  String get joinSubtitle => 'باشلاش ئۈچۈن ھېسابات قۇرۇڭ.';

  @override
  String get fullNamePlaceholder => 'تولۇق ئىسىم / ئىشلەتكۈچى ئىسمى';

  @override
  String get usernameRequired => 'ئىسىم زۆرۈر';

  @override
  String get usernameTaken => 'بۇ ئىسىم ئىشلىتىلگەن';

  @override
  String get emailRequired => 'ئېلخەت زۆرۈر';

  @override
  String get invalidEmail => 'ئېلخەت خاتا';

  @override
  String get emailExists => 'بۇ ئېلخەت تىزىملىتىلغان';

  @override
  String get passwordRequired => 'ئىم زۆرۈر';

  @override
  String get passwordMinLength => 'ئىم كەم دېگەندە 6 ھەرپ بولۇشى كېرەك';

  @override
  String get passwordsDoNotMatch => 'ئىملار ماس كەلمىدى';

  @override
  String get registrationSuccessMessage => 'مۇۋەپپەقىيەتلىك تىزىملاتتىڭىز!';

  @override
  String get createAccountButton => 'ھېسابات قۇرۇش';

  @override
  String get joinWith => 'تۆۋەندىكىلەر بىلەن كىرىش:';

  @override
  String get alreadyHaveAccount => 'ھېساباتىڭىز بارمۇ؟ ';

  @override
  String get logIn => 'كىرىش';

  @override
  String get errorTitle => 'خاتالىق';

  @override
  String get messageTitle => 'ئۇچۇر';

  @override
  String get opponentDeclined => 'رىقابەتچى رەت قىلدى.';

  @override
  String get globalMatchInvite => 'دۇنيانىڭ ھەر قانداق يېرىدىن رىقابەت!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName سىزنى $language تىلىدا \'$topic\' تېمىسىدا رىقابەتكە تەكلىپ قىلدى!';
  }

  @override
  String get acceptChallenge => 'قوبۇل قىلىش';

  @override
  String get globalMatchAwaiting => 'رىقابەت كۈتۈۋاتىدۇ';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'ئۆزىڭىز بىلەن ئوخشاش سەۋىيىدىكىلەر بىلەن $language تىلىدا مەشىق قىلىڭ.';
  }

  @override
  String get voiceGameReady => 'ئاۋازلىق ئويۇن تەييار!';

  @override
  String get voiceGameReadySubtitle => 'گۇرۇپپا ئەزالىرىڭىز ئويۇن باشلىدى!';

  @override
  String get joinMatch => 'قوشۇلۇڭ';

  @override
  String get friendlyMatchAwaiting => 'دوستانە رىقابەت';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'ھەر بىر توغرا جۈملە ئۈچۈن +10 نومۇر.';

  @override
  String get startingGame => 'باشلىنىۋاتىدۇ...';

  @override
  String get startGameDialogDescription => 'تېما ۋە دەرس تاللاڭ.';

  @override
  String get topicLabel => 'تېما';

  @override
  String get lessonLabel => 'دەرس';

  @override
  String get selectDifficulty => 'قىيىنلىق دەرىجىسىنى تاللاڭ';

  @override
  String get selectFriendlyPlayers => 'ئەزالارنى تاللاڭ (2-5)';

  @override
  String get liveInChat => 'ھازىر توردا';

  @override
  String get away => 'توردا ئەمەس';

  @override
  String get findMatch => 'رىقابەت ئىزدەش';

  @override
  String get friendly => 'دوستانە';

  @override
  String get errorSelectTopicStrength => 'تېما تاللاڭ.';

  @override
  String get errorSelectTopicLessonStrength => 'تېما ۋە دەرس تاللاڭ.';

  @override
  String get errorSelectAtLeastTwoPlayers => 'كەم دېگەندە 2 ئادەم تاللاڭ.';

  @override
  String get voiceGameRulesTitle => 'ئويۇن قائىدىسى';

  @override
  String get voiceGameRulesDescription => 'تۆۋەندىكى قائىدىلەرنى كۆرۈڭ.';

  @override
  String get gotIt => 'چۈشەندىم!';

  @override
  String get findMatchRuleTitle => 'رىقابەت ئىزدەش';

  @override
  String get findMatchRuleDescription =>
      'دۇنيانىڭ ھەر قانداق يېرىدىن رىقابەتچى تېپىپ مەشىق قىلىڭ.';

  @override
  String get friendlyRuleTitle => 'دوستانە';

  @override
  String get friendlyRuleDescription =>
      'گۇرۇپپا ئەزالىرى بىلەن بىۋاسىتە ئويناڭ.';

  @override
  String get scoringRuleTitle => 'نومۇر قويۇش';

  @override
  String get scoringRuleDescription => 'ھەر بىر توغرا جۈملە ئۈچۈن +10 نومۇر.';

  @override
  String get turnsRuleTitle => 'نۆۋەت بىلەن';

  @override
  String get turnsRuleDescription => 'ئەزالار نۆۋەت بىلەن سۆزلەيدۇ.';

  @override
  String get prerequisiteRuleTitle => 'تەييارلىق';

  @override
  String get prerequisiteRuleDescription =>
      'ئويۇندىن بۇرۇن دەرسلەرنى تاماملاشنى تەۋسىيە قىلىمىز.';

  @override
  String get difficultyRuleTitle => 'قىيىنلىق';

  @override
  String get difficultyRuleDescription => 'سەۋىيىڭىزگە قاراپ بېكىتىلىدۇ.';

  @override
  String get fairplayRuleTitle => 'ئادىل ئويۇن';

  @override
  String get fairplayRuleDescription => 'تەرجىمە قوراللىرىنى ئىشلەتمەڭ.';

  @override
  String get cancellationRuleTitle => 'ۋاز كېچىش';

  @override
  String get cancellationRuleDescription =>
      'ھەر قانداق ۋاقىتتا توختاتسىڭىز بولىدۇ.';

  @override
  String get chatTitle => 'سۆھبەت';

  @override
  String get liveNow => 'ھازىر توردا:';

  @override
  String get severalTyping => 'بىر قانچە ئادەم يېزىۋاتىدۇ...';

  @override
  String oneTyping(String name) {
    return '$name يېزىۋاتىدۇ...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 ۋە $name2 يېزىۋاتىدۇ...';
  }

  @override
  String get typeMessagePlaceholder => 'ئۇچۇر يېزىڭ...';

  @override
  String replyingTo(String name) {
    return '$name غا جاۋاب قايتۇرۇش';
  }

  @override
  String get translationInstruction => 'تەرجىمىنى كۆرۈش ئۈچۈن بىر قېتىم بېسىڭ.';

  @override
  String get editMessageTitle => 'ئۇچۇرنى تەھرىرلەش';

  @override
  String get editMessagePlaceholder => 'ئۇچۇرنى ئۆزگەرتىڭ...';

  @override
  String get save => 'ساقلاش';

  @override
  String get cannotSave => 'ساقلىغىلى بولمىدى';

  @override
  String get messageEmptyError => 'بوش بولسا بولمايدۇ.';

  @override
  String get speak => 'سۆزلەش';

  @override
  String get reply => 'جاۋاب';

  @override
  String get edit => 'تەھرىرلەش';

  @override
  String get copy => 'كۆچۈرۈش';

  @override
  String get translating => 'تەرجىمە قىلىنىۋاتىدۇ...';

  @override
  String get unknownUser => 'نامەلۇم ئىشلەتكۈچى';

  @override
  String get originalSender => 'ئەسلى ئەۋەتكۈچى';

  @override
  String get checking => 'تەكشۈرۈۋاتىدۇ...';

  @override
  String get edited => '(تەھرىرلەنگەن)';

  @override
  String get gameCancelled => 'توختىتىلدى.';

  @override
  String get initializingContent => 'تەييارلىق قىلىنىۋاتىدۇ...';

  @override
  String get yourTurn => 'سىزنىڭ نۆۋىتىڭىز!';

  @override
  String waitingForPlayer(int index) {
    return '$index-ئەزانى كۈتۈۋاتىدۇ...';
  }

  @override
  String translateToLanguage(String language) {
    return '$language تىلىغا تەرجىمە قىلىڭ:';
  }

  @override
  String get listening => 'ئاڭلاۋاتىدۇ...';

  @override
  String get analyzing => 'تەھلىل قىلىۋاتىدۇ...';

  @override
  String get correct => 'توغرا!';

  @override
  String get incorrect => 'خاتا';

  @override
  String get pointsAdded => '+10 نومۇر';

  @override
  String get congratulations => 'مۇبارەك بولسۇن!';

  @override
  String get gameOver => 'ئويۇن ئاخىرلاشتى';

  @override
  String get itsADraw => 'تېڭىش بولدى!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames غەلىبە قىلدى!';
  }

  @override
  String get player => 'ئەزا';

  @override
  String get backToChat => 'سۆھبەتكە قايتىش';

  @override
  String get playAgain => 'قايتا ئويناش';

  @override
  String get microphonePermission => 'گبوھۇڭبوھۇن ھوقۇقى';

  @override
  String get micPermissionDetailed => 'ئاۋازلىق ئويۇن ئۈچۈن ھوقۇق بېرىڭ.';

  @override
  String get openSettings => 'تەڭشەكنى ئېچىش';

  @override
  String get micPermissionRequired => 'ھوقۇق زۆرۈر.';

  @override
  String get speechNotEnabled => 'ئاۋاز ئېچىلمىدى.';

  @override
  String get micAlreadyActive => 'ئاۋاز ئاللىقاچان ئوچۇق.';

  @override
  String get speechInitFailed => 'خاتالىق كۆرۈلدى.';

  @override
  String get gameSessionEnded => 'ئاخىرلاشتى';

  @override
  String get gameSessionEndedDescription => 'توختىتىلدى.';

  @override
  String get findNewMatch => 'يېڭى رىقابەت ئىزدەش';

  @override
  String get endGame => 'ئاخىرلاشتۇرامسىز؟';

  @override
  String get endGameConfirm => 'جەزملەشتۈرەمسىز؟';

  @override
  String get keepPlaying => 'داۋاملاشتۇرۇش';

  @override
  String get cancelGame => 'ۋاز كېچىش';

  @override
  String playerLeftGame(String name) {
    return '$name چىكىنىپ كەتتى.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'سوئال $count/10';
  }

  @override
  String get globalMatchmakingTitle => 'دۇنيادىن ئىزدەش';

  @override
  String get opponentFound => 'تېپىلدى!';

  @override
  String get challengeReceived => 'تەكلىپ كەلدى!';

  @override
  String get waitingForResponse => 'جاۋاب كۈتۈۋاتىدۇ...';

  @override
  String waitingForOpponentToAccept(String name) {
    return '$name نىڭ قوبۇل قىلىشىنى كۈتۈۋاتىدۇ...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name سىزنى كۈتۈۋاتىدۇ...';
  }

  @override
  String get you => 'سىز';

  @override
  String get opponent => 'رىقابەتچى';

  @override
  String lookingForPartners(String strength, String language) {
    return '$language تىلىدا رىقابەتچى ئىزدەۋاتىدۇ...';
  }

  @override
  String get indexRequiredError => 'خاتالىق كۆرۈلدى.';

  @override
  String get connectionIssueRetrying => 'ئۇلىنىش خاتالىقى. قايتا سىناۋاتىدۇ...';

  @override
  String invitationSentTo(String name) {
    return '$name غا تەكلىپ ئەۋەتىلدى!';
  }

  @override
  String get failedToSendInvitation => 'ئەۋەتكىلى بولمىدى.';

  @override
  String get matchAccepted => 'قوبۇل قىلىندى!';

  @override
  String get preparingGame => 'تەييارلىق قىلىنىۋاتىدۇ...';

  @override
  String get tapProfileToInvite => 'تەكلىپ قىلىش ئۈچۈن ئارخىپنى بېسىڭ.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'تېما: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'ئىمنى ئۇنتۇپ قالدىڭىزمۇ؟';

  @override
  String get forgotPasswordDescription => 'ئېلخىتىڭىزنى كىرگۈزۈڭ.';

  @override
  String get sendResetLink => 'ئەۋەتىش';

  @override
  String get backToLogin => '‹ كىرىشكە قايتىش';

  @override
  String get userProfileTitle => 'ئىشلەتكۈچى ئارخىپى';

  @override
  String get about => 'ھەققىدە';

  @override
  String get noBioYet => 'ئېنى يېزىلمىغان.';

  @override
  String get loading => 'يۈكلىنىۋاتىدۇ...';

  @override
  String get dismiss => 'ياپقۇچ';

  @override
  String get selectLanguageForContent => 'تىل تاللاڭ.';

  @override
  String get setLanguageLevelPrompt => 'ئاۋۋال سەۋىيىڭىزنى بېكىتىڭ.';

  @override
  String get generatingQuestions => 'سوئاللار تەييارلىنىۋاتىدۇ...';

  @override
  String get noQuestionsYet => 'تېھى سوئال يوق';

  @override
  String get noQuestionsFoundDescription => 'سوئال تېپىلمىدى.';

  @override
  String get generateContent => 'دەرس تەييارلاش';

  @override
  String questionProgress(int index, int total) {
    return 'سوئال $index/$total';
  }

  @override
  String get continueLabel => 'داۋاملاشتۇرۇش';

  @override
  String get checkAnswer => 'تەكشۈرۈش';

  @override
  String get gotItLabel => 'چۈشەندىم';

  @override
  String correctAnswerLabel(String answer) {
    return 'توغرا جاۋاب: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return '$lesson نى داۋاملاشتۇرامسىز؟';
  }

  @override
  String get continueQuiz => 'داۋاملاشتۇرۇش';

  @override
  String get startOver => 'باياشتىن باشلاش';

  @override
  String get levelUpSuccess => 'ئۆستىڭىز!';

  @override
  String get accuracy => 'توغرىلىق';

  @override
  String get points => 'نومۇر';

  @override
  String get onboardingTitle1 => 'ئۆزىڭىز خالىغانچە ئۆگىنىڭ';

  @override
  String get onboardingDesc1 => 'يەككە مەشىقلەر بىلەن تىل ئۆگىنىڭ.';

  @override
  String get onboardingTitle2 => 'بىرلەشتۈرۈپ ئۆگىنىڭ';

  @override
  String get onboardingDesc2 => 'دوستلىرىڭىز بىلەن بىرگە مەشىق قىلىڭ.';

  @override
  String get onboardingTitle3 => 'ئويناڭ ۋە ئۆسۈڭ';

  @override
  String get onboardingDesc3 => 'رىقابەتلىشىڭ ۋە تىل ئىقتىدارىڭىزنى ئۆستۈرۈڭ!';

  @override
  String get skip => 'ئاتلاش';

  @override
  String get done => 'تامام';

  @override
  String get next => 'كېيىنكى';

  @override
  String get home => 'باش بەت';

  @override
  String get groups => 'گۇرۇپپىلار';

  @override
  String get profile => 'ئارخىپ';

  @override
  String get createNewTopic => 'يېڭى تېما قۇرۇش';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'ئۆزىڭىز ئۆگىنىش';

  @override
  String get customLearningSubtitle => 'ئۆگەنمەكچى بولغان تېمىنى يېزىڭ.';

  @override
  String get topicNameHint => 'مەسىلەن: سودا سۆھبىتى';

  @override
  String get exploreSuggestions => 'تەۋسىيەلەرنى كۆرۈڭ';

  @override
  String get searchTopics => 'تېما ئىزدەش...';

  @override
  String get createTopicButton => 'تېما قۇرۇش';

  @override
  String get pleaseEnterTopicName => 'تېما ئىسمىنى يېزىڭ.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'مۇۋەپپەقىيەتلىك قۇرۇلدى!';
  }

  @override
  String get failedToCreateTopic => 'قۇرغىلى بولمىدى.';

  @override
  String topicSelected(String topic) {
    return 'تاللاندى!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'بۇنى ئۆگىنىۋاتىسىز.';
  }

  @override
  String get notifications => 'ئەسكەرتىشلەر';

  @override
  String get markAllAsRead => 'ھەممىنى ئوقۇلدى قىلىش';

  @override
  String get noNotificationsYet => 'تېھى يوق';

  @override
  String get noMissedTopics => 'قېلىپ قالغان دەرس يوق';

  @override
  String get today => 'بۈگۈن';

  @override
  String get yesterday => 'تۈنۈگۈن';

  @override
  String get newMessage => 'يېڭى ئۇچۇر';

  @override
  String get groupInvitation => 'گۇرۇپپا تەكلىپى';

  @override
  String get gameChallenge => 'ئويۇن رىقابىتى';

  @override
  String get dailyPractice => 'كۈندىلىك مەشىق';

  @override
  String get systemAlert => 'سىستېما ئەسكەرتىشى';

  @override
  String get dailyLife => 'كۈندىلىك تۇرمۇش';

  @override
  String get travel => 'ساياھەت';

  @override
  String get social => 'ئىجتىمائىي';

  @override
  String get finance => 'پۇل-مۇئامىلە';

  @override
  String get health => 'ساغلاملىق';

  @override
  String get noTopicsFound => 'تېھى تېما تېپىلمىدى';

  @override
  String couldNotSaveMessage(String error) {
    return 'ساقلىغىلى بولمىدى: $error';
  }

  @override
  String get copiedToClipboard => 'كۆچۈرۈلدى!';

  @override
  String get goPremium => 'Premium غا ئۆتۈش';

  @override
  String get billingUnavailable => 'ھازىرچە ئىشلەتكىلى بولمايدۇ.';

  @override
  String get purchaseStatus => 'سېتىۋېلىش ئەھۋالى';

  @override
  String get purchaseSuccessful => 'مۇۋەپپەقىيەتلىك بولدى!';

  @override
  String get selectLanguages => 'تىللارنى تاللاڭ';

  @override
  String get languagesUpdated => 'Languages updated successfully!';

  @override
  String languageAdded(String language) {
    return '\'$language\' added';
  }

  @override
  String languageRemoved(String language) {
    return '\'$language\' removed';
  }

  @override
  String get errorLoadingGameState => 'خاتالىق كۆرۈلدى.';

  @override
  String get proceedToTopic => 'Proceed To Topic';

  @override
  String get noLessonsAvailable =>
      'No lessons available for this topic yet. Click the above refresh button to generate content.';

  @override
  String get proceedToQuiz => 'proceed to quiz';

  @override
  String get proceedToClass => 'proceed to class';

  @override
  String get lessonClassTitle => 'Learning Class';

  @override
  String get studyMode => 'Study Mode';

  @override
  String get practiceMode => 'Practice Mode';

  @override
  String get tapToListen => 'Tap to listen';

  @override
  String get showTranslation => 'Show Translation';

  @override
  String get hideTranslation => 'Hide Translation';

  @override
  String get nextPhrase => 'Next Phrase';

  @override
  String get previousPhrase => 'Previous Phrase';

  @override
  String get completeClass => 'Complete Class';

  @override
  String get classCompleted => 'Class Completed!';

  @override
  String get classCompletedDesc =>
      'You\'ve mastered the key phrases for this lesson. Ready for the quiz?';

  @override
  String get feedbackLegendary => 'Legendary! 🏆';

  @override
  String get feedbackSpotOn => 'Spot on! 🎯';

  @override
  String get feedbackBrilliant => 'Brilliant! ✨';

  @override
  String get feedbackPerfect => 'Perfect! ⭐';

  @override
  String get feedbackKeepItUp => 'Keep it up! 💪';

  @override
  String get feedbackNotQuite => 'Not quite... 😕';

  @override
  String get feedbackOops => 'Oops! 🛑';

  @override
  String get feedbackAlmostThere => 'Almost there! 🤏';

  @override
  String get feedbackKeepGoing => 'Keep going! 🔄';

  @override
  String get feedbackToughOne => 'Tough one! 🧠';

  @override
  String get feedbackExcellent => 'Excellent! ⭐';

  @override
  String get feedbackGreatJob => 'Great Job! 👍';

  @override
  String get feedbackKeepPracticing => 'Keep Practicing! 📚';

  @override
  String get feedbackNiceEffort => 'Nice Effort! 🌈';

  @override
  String get knownLanguageWarningTitle => 'Language Warning';

  @override
  String get knownLanguageWarningDescription =>
      'The selected language is your known language. Do you want to proceed and still generate content?';

  @override
  String get knownLanguageWarningEditDescription =>
      'The selected language is your known language. Do you want to proceed and still add it?';

  @override
  String get proceed => 'Proceed';

  @override
  String get noLearningLanguageTitle => 'Learning Language Required';

  @override
  String get noLearningLanguageMessage =>
      'You must select at least one learning language to proceed. Please go to settings to choose your languages.';

  @override
  String get goToSettings => 'Go to Settings';

  @override
  String get reviewPronunciation => 'Review Pronunciation';

  @override
  String get turnTimedOut => 'Turn timed out!';

  @override
  String get freeUserJoinLimit =>
      'Free users can only join one group. Upgrade for unlimited access!';

  @override
  String get freeUserAcceptLimit =>
      'Free users can only join one group. Upgrade to accept more invites!';

  @override
  String get invitedUserGroupLimit =>
      'This user is already in a group and cannot be invited (Free Tier limit).';

  @override
  String get retryInitialization => 'RETRY INITIALIZATION';

  @override
  String get waitingForHost => 'Waiting for host to start...';

  @override
  String get holdToStartTurn => 'Hold the mic to start your turn!';

  @override
  String waitingForDuration(String duration) {
    return 'You\'ve been waiting for $duration';
  }

  @override
  String keptOpponentWaiting(String duration) {
    return 'You\'ve kept your opponent waiting for $duration';
  }

  @override
  String get opponentTranslating => 'Your opponent is translating...';
}
