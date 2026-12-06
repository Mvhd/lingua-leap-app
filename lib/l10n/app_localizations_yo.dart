// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Yoruba (`yo`).
class AppLocalizationsYo extends AppLocalizations {
  AppLocalizationsYo([String locale = 'yo']) : super(locale);

  @override
  String get welcomeBack => 'Káàbọ̀ padà!';

  @override
  String get loginToContinue => 'Wọlé láti tẹ̀síwájú nínú ìrìn-àjò rẹ.';

  @override
  String get emailLabel => 'Ímèlì';

  @override
  String get passwordLabel => 'Ọ̀rọ̀ ìsirí';

  @override
  String get loginButton => 'WỌLÉ';

  @override
  String get forgotPassword => 'O gbàgbé ọ̀rọ̀ ìsirí rẹ?';

  @override
  String get dontHaveAccount => 'Ṣé o kò ní àpamọ́?';

  @override
  String get signUp => 'Forúkọsílẹ̀';

  @override
  String get selectLanguage => 'Yan Èdè';

  @override
  String get continueWith => 'TABI TẸ̀SÍWÁJÚ PẸ̀LÚ';

  @override
  String get selectLanguageLevel => 'Yan ipele èdè rẹ';

  @override
  String get freeUserLevelLock =>
      'Àwọn tó ń lo ẹ̀fẹ́ wà ní ipele Olùbẹ̀rẹ̀. Ṣe ìgbàsókè sí Premium fún ipele tó le jù!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Ṣe ìgbàsókè sí Premium';

  @override
  String get cancel => 'Fagi lé e';

  @override
  String get upgrade => 'Ṣe ìgbàsókè';

  @override
  String get resumeLessons => 'Tẹ̀síwájú nínú ẹ̀kọ́';

  @override
  String get resumeLessonsSubtitle =>
      'Bẹ̀rẹ̀ láti ibi tí o dúró sí nínú ẹ̀kọ́ ara rẹ.';

  @override
  String get deactivateTopic => 'Dúró lórí orí-ọ̀rọ̀';

  @override
  String get deactivateTopicSubtitle =>
      'Dúró lórí ìtẹ̀síwájú rẹ kí o sì yọ èyí kúrò nínú ẹ̀kọ́ rẹ.';

  @override
  String get areYouSure => 'Ṣé o dá lójú?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Èyí yóò yọ \'$topic\' kúrò nínú àkójọ ẹ̀kọ́ rẹ. O lè tún bẹ̀rẹ̀ sí í kà á nígbà kankan.';
  }

  @override
  String get deactivate => 'Dúró';

  @override
  String topicDeactivated(String topic) {
    return 'A ti dá $topic dúró';
  }

  @override
  String get maybeLater => 'Bóyá nígbà mìíràn';

  @override
  String get startLearning => 'Bẹ̀rẹ̀ sí í kẹ́kọ̀ọ́';

  @override
  String get chooseExperience => 'Yan irú ẹ̀kọ́ tí o fẹ́ kọ́.';

  @override
  String get soloJourney => 'Ìrìn-àjò ẹnìkan';

  @override
  String get soloJourneySubtitle => 'Kọ́ àwọn ohun pàtàkì nípa èdè ní ìfẹ́ rẹ.';

  @override
  String get groupChallenge => 'Ìfọwọ́sowọ́pọ̀ ẹgbẹ́';

  @override
  String get groupChallengeSubtitle => 'Ṣiṣẹ́ pẹ̀lú àwọn akẹ́kọ̀ọ́ mìíràn.';

  @override
  String addedToGroupStudy(String topic) {
    return 'A ti fi $topic kún ẹ̀kọ́ ẹgbẹ́!';
  }

  @override
  String get fullImmersion => 'Ẹ̀kọ́ kíkún';

  @override
  String get fullImmersionSubtitle =>
      'Ọ̀nà tó dára jù lọ. Ó ní ẹ̀kọ́ ẹnìkan àti ẹgbẹ́ nínú.';

  @override
  String get notNow => 'Kò tíì tó àsìkò';

  @override
  String get recommended => 'Èyí tí a dábàá';

  @override
  String get missedTopics => 'Àwọn orí-ọ̀rọ̀ tí o kò kà';

  @override
  String get missedMessages => 'Àwọn iṣẹ́ tí o kò rí';

  @override
  String get newTopic => 'ORÍ-Ọ̀RỌ̀ TUNTUN';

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
  String get noLearningTopics => 'Kò sí orí-ọ̀rọ̀ ẹ̀kọ́ kankan ní báyìí.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Káàbọ̀ padà,';

  @override
  String get upgradeNow => 'Ṣe ìgbàsókè báyìí';

  @override
  String get freeUserTopicLimit =>
      'Àwọn tó ń lo ẹ̀fẹ́ lè lo àwọn orí-ọ̀rọ̀ ìpìlẹ̀ nìkan. Ṣe ìgbàsókè láti ṣẹ̀dá tìrẹ!';

  @override
  String get profileTitle => 'Ìrísí rẹ';

  @override
  String get userNotFound => 'A kò rí ìrísí ẹni yìí.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% sí ipele tó kàn';
  }

  @override
  String get strength => 'Agbára';

  @override
  String get learning => 'Ẹ̀kọ́ kíkọ́';

  @override
  String get noLanguagesSelected => 'Kò sí èdè tí a yàn';

  @override
  String get signOut => 'Jáde';

  @override
  String get signingOut => 'Ó ń jáde...';

  @override
  String get bio => 'Ìtàn ayé rẹ';

  @override
  String get bioPlaceholder => 'Sọ fún àwọn ènìyàn nípa ara rẹ...';

  @override
  String get editBio => 'Ṣàtúnṣe ìtàn ayé rẹ';

  @override
  String get saveBio => 'Fi ìtàn ayé rẹ pamọ́';

  @override
  String get bioLimitError => 'Àyè ìtàn ayé rẹ kò gbọ́dọ̀ ju lẹ́tà 150 lọ';

  @override
  String get bioUpdateSuccess => 'A ti ṣàtúnṣe ìtàn ayé rẹ';

  @override
  String get profilePictureUpdateSuccess => 'A ti ṣàtúnṣe àwòrán rẹ!';

  @override
  String profilePictureUpdateError(String error) {
    return 'A kò lè ṣàtúnṣe àwòrán rẹ: $error';
  }

  @override
  String get location => 'Ibi tí o wà';

  @override
  String get noLocationSet => 'Kò sí ibi tí a kọ sí';

  @override
  String get locationMatchmakingPrompt =>
      'Kọ ibi tí o wà sí kí o lè hàn nínú àwọn tó ń ṣeré';

  @override
  String locationUpdateSuccess(String country) {
    return 'A ti ṣàtúnṣe ibi tí o wà sí $country';
  }

  @override
  String get locationGpsError => 'A kò lè rí ibi tí o wà. Jọ̀wọ́ yẹ GPS rẹ wò.';

  @override
  String get settingsTitle => 'Ètò';

  @override
  String get themeMode => 'Ìrísí ojú ìwò';

  @override
  String get lightTheme => 'Ìrísí tó mọ́';

  @override
  String get darkTheme => 'Ìrísí tó ṣókùnkùn';

  @override
  String get languageLevel => 'Ipele èdè rẹ';

  @override
  String get notSet => 'A kò tíì yàn án';

  @override
  String get editLearningLanguages => 'Ṣàtúnṣe èdè tí o ń kọ́';

  @override
  String get noLanguagesSelectedYet => 'Kò sí èdè tí a yàn ní báyìí.';

  @override
  String get dailyReminders => 'Ìránnilétí ẹ̀kọ́ ojoojúmọ́';

  @override
  String get dailyRemindersSubtitle =>
      'Gba àwọn gbólóhùn ẹ̀kọ́ ojoojúmọ́ fún orí-ọ̀rọ̀ rẹ';

  @override
  String get dailyRemindersEnabled => 'A ti tan ìránnilétí ojoojúmọ́';

  @override
  String get dailyRemindersDisabled => 'A ti pa ìránnilétí ojoojúmọ́';

  @override
  String get locationDiscoverability => 'Ìfihàn ibi tí o wà';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Gba àwọn ẹlòmíràn láàyè láti rí ibi tí o wà nínú eré';

  @override
  String get locationDiscoverabilityEnabled => 'Ìfihàn ibi tí o wà ti wà nílẹ̀';

  @override
  String get locationDiscoverabilityDisabled =>
      'Ìfihàn ibi tí o wà ti kúrò nílẹ̀';

  @override
  String get deactivateAccount => 'Pa àpamọ́ rẹ';

  @override
  String get deactivateAccountConfirm =>
      'Ṣé o dá lójú? Èyí yóò pa àpamọ́ rẹ pátápátá, o kò sì ní lè wọlé mọ́.';

  @override
  String get deactivatingAccount => 'Ó ń pa àpamọ́ rẹ...';

  @override
  String deactivateAccountError(String error) {
    return 'A kò lè pa àpamọ́ rẹ: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'A ti pa àwọn ipele gíga. Ṣe ìgbàsókè sí Premium láti yí ipele padà!';

  @override
  String languageLevelUpdated(String strength) {
    return 'A ti ṣàtúnṣe ipele èdè rẹ sí $strength';
  }

  @override
  String get myGroups => 'Àwọn ẹgbẹ́ mi';

  @override
  String get joinGroup => 'Darapọ̀ mọ́ ẹgbẹ́';

  @override
  String get join => 'Darapọ̀';

  @override
  String get enterGroupCode => 'Tẹ kòòdù ẹgbẹ́';

  @override
  String get joinGroupSuccess => 'O ti darapọ̀ mọ́ ẹgbẹ́ láṣeyọrí!';

  @override
  String get noGroupsJoined =>
      'O kò tíì sí nínú ẹgbẹ́ kankan.\nṢẹ̀dá ọ̀kan láti bẹ̀rẹ̀!';

  @override
  String get newGroup => 'ẸGBẸ́ TUNTUN';

  @override
  String pendingInvitations(int count) {
    return 'Ìpè tí o ní ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Èdè: $language';
  }

  @override
  String get decline => 'Kọ̀';

  @override
  String get accept => 'Gbà';

  @override
  String get joinedGroupSuccess => 'O ti darapọ̀ mọ́ ẹgbẹ́ láṣeyọrí!';

  @override
  String inviteToGroup(String groupName) {
    return 'Pe sí ẹgbẹ́ $groupName';
  }

  @override
  String get searchByPlaceholder => 'Wá orúkọ tàbí ímèlì...';

  @override
  String get typeToFindUsers => 'Tẹ orúkọ láti rí àwọn ènìyàn';

  @override
  String get noUsersMatched => 'A kò rí ẹni tó bá ohun tí o ń wá mu';

  @override
  String get invite => 'Pe é';

  @override
  String invitationSent(String displayName) {
    return 'A ti fi ìpè ránṣẹ́ sí $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Àwọn ọmọ ẹgbẹ́ $groupName';
  }

  @override
  String get creator => 'Ẹni tó ṣẹ̀dá rẹ̀';

  @override
  String get member => 'Ọmọ ẹgbẹ́';

  @override
  String get removeMember => 'Yọ ọmọ ẹgbẹ́?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Ṣé o dá lójú pé o fẹ́ yọ $displayName kúrò nínú ẹgbẹ́ yìí?';
  }

  @override
  String get remove => 'Yọ ọ́';

  @override
  String memberRemoved(String displayName) {
    return 'A ti yọ $displayName kúrò.';
  }

  @override
  String get leaveGroup => 'Jáde kúrò nínú ẹgbẹ́?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Ṣé o dá lójú pé o fẹ́ jáde kúrò nínú \"$groupName\"?';
  }

  @override
  String get leave => 'Jáde';

  @override
  String get leftGroupSuccess => 'O ti jáde kúrò nínú ẹgbẹ́.';

  @override
  String get deleteGroup => 'Pa ẹgbẹ́ rẹ́?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Ṣé o dá lójú pé o fẹ́ pa \"$groupName\" rẹ́ pátápátá? O kò ní lè rí i mọ́.';
  }

  @override
  String get delete => 'Pa á rẹ́';

  @override
  String get deleteGroupSuccess => 'A ti pa ẹgbẹ́ rẹ́ láṣeyọrí.';

  @override
  String groupCodeLabel(String code) {
    return 'Kòòdù: $code';
  }

  @override
  String get codeCopied => 'A ti ṣe àdàkọ kòòdù náà!';

  @override
  String get manageMembers => 'Ṣètò àwọn ọmọ ẹgbẹ́';

  @override
  String get deleteGroupMenu => 'Pa ẹgbẹ́ rẹ́';

  @override
  String get leaveGroupMenu => 'Jáde kúrò nínú ẹgbẹ́';

  @override
  String memberCount(int count, int max) {
    return 'Ọmọ ẹgbẹ́ $count/$max';
  }

  @override
  String get freeUserGroupLimit =>
      'Àwọn tó ń lo ẹ̀fẹ́ lè ṣẹ̀dá ẹgbẹ́ kan ṣoṣo. Ṣe ìgbàsókè láti ṣẹ̀dá ẹgbẹ́ tó pọ̀!';

  @override
  String get createGroup => 'Ṣẹ̀dá ẹgbẹ́ tuntun';

  @override
  String get groupNamePlaceholder => 'Orúkọ ẹgbẹ́ bíi, Ẹgbẹ́ Yorùbá';

  @override
  String get selectLanguagePlaceholder => 'Yan èdè';

  @override
  String get groupCreateSuccess => 'A ti ṣẹ̀dá ẹgbẹ́ láṣeyọrí!';

  @override
  String get pleaseSelectLanguage => 'Jọ̀wọ́ yan èdè kan.';

  @override
  String get groupNameSuffixError =>
      'Orúkọ gbọ́dọ̀ parí pẹ̀lú \' Group\' (bíi, \'Spanish Group\').';

  @override
  String get languageMismatchError => 'Orúkọ kò bá èdè tí a yàn mu';

  @override
  String get groupNamePrefixError =>
      'Orúkọ gbọ́dọ̀ bẹ̀rẹ̀ pẹ̀lú èdè tí a yàn (bíi, \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Darapọ̀ mọ́ LinguaLeap';

  @override
  String get joinSubtitle => 'Ṣẹ̀dá àpamọ́ láti bẹ̀rẹ̀ ìrìn-àjò rẹ.';

  @override
  String get fullNamePlaceholder => 'Orúkọ kíkún / Orúkọ ìnagijẹ';

  @override
  String get usernameRequired => 'Orúkọ ìnagijẹ jẹ́ dandan';

  @override
  String get usernameTaken => 'Ẹlòmíràn ti ń lo orúkọ ìnagijẹ yìí';

  @override
  String get emailRequired => 'Ímèlì jẹ́ dandan';

  @override
  String get invalidEmail => 'Ímèlì yìí kò dára';

  @override
  String get emailExists => 'Ímèlì yìí ti wà rí';

  @override
  String get passwordRequired => 'Ọ̀rọ̀ ìsirí jẹ́ dandan';

  @override
  String get passwordMinLength => 'Ọ̀rọ̀ ìsirí gbọ́dọ̀ ju lẹ́tà mẹ́fà lọ';

  @override
  String get passwordsDoNotMatch => 'Àwọn ọ̀rọ̀ ìsirí kò fọhùn ṣọ̀kan';

  @override
  String get registrationSuccessMessage =>
      'Ẹ kú oríire! O ti forúkọsílẹ̀ láṣeyọrí.\nTẹ Ok láti tẹ̀síwájú';

  @override
  String get createAccountButton => 'ṢẸ̀DÁ ÀPAMỌ́';

  @override
  String get joinWith => 'Wọlé pẹ̀lú:';

  @override
  String get alreadyHaveAccount => 'Ṣé o ti ní àpamọ́ rí? ';

  @override
  String get logIn => 'Wọlé';

  @override
  String get errorTitle => 'Àṣìṣe';

  @override
  String get messageTitle => 'Iṣẹ́ ránṣẹ́';

  @override
  String get opponentDeclined =>
      'Ẹni tí o fẹ́ bá ṣeré kọ̀ láti ṣeré ní بáyìí. Tún dán an wò nígbà mìíràn.';

  @override
  String get globalMatchInvite => 'Ìpè láti ṣeré láti ibikíbi!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName pè é láti ṣeré ipele $strength lórí \"$topic\" ní èdè $language!';
  }

  @override
  String get acceptChallenge => 'Gba ìpè náà';

  @override
  String get globalMatchAwaiting => 'Eré àgbáyé ń dúró';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Ṣeré pẹ̀lú ẹni tó wà ní ipele rẹ ní èdè $language.';
  }

  @override
  String get voiceGameReady => 'Eré ohùn ti ṣetán!';

  @override
  String get voiceGameReadySubtitle =>
      'Àwọn ọmọ ẹgbẹ́ rẹ ti bẹ̀rẹ̀ eré. Wọlé بáyìí láti gba máàkì!';

  @override
  String get joinMatch => 'Wọlé sí eré';

  @override
  String get friendlyMatchAwaiting => 'Eré ọ̀rẹ́ ń dúró';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Gba máàkì +10 fún gbólóhùn kọ̀ọ̀kan tí o bá sọ dandan.';

  @override
  String get startingGame => 'Eré ń bẹ̀rẹ̀...';

  @override
  String get startGameDialogDescription =>
      'Yan orí-ọ̀rọ̀, ẹ̀kọ́, kí o sì yan ẹni tí o fẹ́ bá ṣeré nínú ẹgbẹ́ rẹ.';

  @override
  String get topicLabel => 'Orí-ọ̀rọ̀';

  @override
  String get lessonLabel => 'Ẹ̀kọ́';

  @override
  String get selectDifficulty => 'Yan ipele tó le';

  @override
  String get selectFriendlyPlayers => 'Yan àwọn ọmọ ẹgbẹ́ (2-5)';

  @override
  String get liveInChat => 'Ó wà lórí ìfọ̀rọ̀wérò̀';

  @override
  String get away => 'Kò sí nílẹ̀';

  @override
  String get findMatch => 'WÁ ẸNI BÁ ṢERÉ';

  @override
  String get friendly => 'ERÉ Ọ̀RẸ́';

  @override
  String get errorSelectTopicStrength => 'Jọ̀wọ́ yan orí-ọ̀rọ̀ àti ipele rẹ̀.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Jọ̀wọ́ yan orí-ọ̀rọ̀, ẹ̀kọ́ àti ipele rẹ̀.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Yan ó kéré tán ènìyàn méjì láti bẹ̀rẹ̀.';

  @override
  String get voiceGameRulesTitle => 'Òfin eré ohùn';

  @override
  String get voiceGameRulesDescription =>
      'Jọ̀wọ́ yẹ àwọn òfin eré àti ètò máàkì wò ní ìsàlẹ̀ yìí.';

  @override
  String get gotIt => 'Mo ti yé mi!';

  @override
  String get findMatchRuleTitle => 'Wá ẹni bá ṣeré';

  @override
  String get findMatchRuleDescription =>
      'Pe àwọn ènìyàn tí o kò mọ̀ láti ibikíbi láti ṣeré pẹ̀lú rẹ nínú ipele rẹ.';

  @override
  String get friendlyRuleTitle => 'Eré ọ̀rẹ́';

  @override
  String get friendlyRuleDescription => 'Ṣeré tààràtà pẹ̀lú àwọn ọmọ ẹgbẹ́ rẹ.';

  @override
  String get scoringRuleTitle => 'Máàkì';

  @override
  String get scoringRuleDescription =>
      'Gba máàkì +10 fún gbogbo ọ̀rọ̀ tí o bá sọ dandan tí AI bá fọwọ́ sí i.';

  @override
  String get turnsRuleTitle => 'Yíyí eré';

  @override
  String get turnsRuleDescription =>
      'Àwọn agbábọ́ọ̀lù yóò máa sọ̀rọ̀ lọ́kọ̀ọ̀kan. Lo ohun èèlò ìgbóhùnsáfẹ́fẹ́ rẹ láti sọ̀rọ̀ rẹ.';

  @override
  String get prerequisiteRuleTitle => 'Ohun tí a fẹ́';

  @override
  String get prerequisiteRuleDescription =>
      'A rọ̀ ẹ́ láti parí àwọn ẹ̀kọ́ \'Ọ̀nà Ẹ̀kọ́\' kí o tó bẹ̀rẹ̀ sí í ṣeré.';

  @override
  String get difficultyRuleTitle => 'Ipele';

  @override
  String get difficultyRuleDescription =>
      'Àwọn ìbéèrè eré yóò wá ní ìبámu pẹ̀lú ipele èdè rẹ (Olùbẹ̀rẹ̀, Àárín, tàbí Ọ̀jògbón).';

  @override
  String get fairplayRuleTitle => 'Eré òótọ́';

  @override
  String get fairplayRuleDescription =>
      'Láti jẹ́ kí eré náà dùn, má ṣe lo ohun èèlò ìtumọ̀ èdè nínú eré.';

  @override
  String get cancellationRuleTitle => 'Fagi lé eré';

  @override
  String get cancellationRuleDescription =>
      'O lè kọ̀ láti ṣeré tàbí kí o fagi lé eré nígbà kankan.';

  @override
  String get chatTitle => 'Ìfọ̀rọ̀wérò̀';

  @override
  String get liveNow => 'Wọ́n wà lórí rẹ̀:';

  @override
  String get severalTyping => 'Àwọn ènìyàn bíi mélòó kan ń kọ̀wé...';

  @override
  String oneTyping(String name) {
    return '$name ń kọ̀wé...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 àti $name2 ń kọ̀wé...';
  }

  @override
  String get typeMessagePlaceholder => 'Kọ iṣẹ́ ránṣẹ́...';

  @override
  String replyingTo(String name) {
    return 'Dáhùn sí $name';
  }

  @override
  String get translationInstruction =>
      'Tẹ ìfọ̀rọ̀wérò̀ lẹ́ẹ̀kan láti rí ìtumọ̀. \nTẹ ẹ́ lẹ́ẹ̀mejì láti pa ìtumọ̀';

  @override
  String get editMessageTitle => 'Ṣàtúnṣe iṣẹ́ ránṣẹ́';

  @override
  String get editMessagePlaceholder => 'Ṣàtúnṣe iṣẹ́ rẹ...';

  @override
  String get save => 'Fi pa mọ́';

  @override
  String get cannotSave => 'A kò lè fi pa mọ́';

  @override
  String get messageEmptyError => 'Iṣẹ́ ránṣẹ́ kò gbọ́dọ̀ jẹ́ òfo.';

  @override
  String get speak => 'Sọ̀rọ̀';

  @override
  String get reply => 'Dáhùn';

  @override
  String get edit => 'Ṣàtúnṣe';

  @override
  String get copy => 'Dàkọ';

  @override
  String get translating => 'Ó ń túmọ̀ èdè...';

  @override
  String get unknownUser => 'A kò mọ ẹni yìí';

  @override
  String get originalSender => 'Ẹni tó fi ránṣẹ́ lákọ̀ọ́kọ́';

  @override
  String get checking => 'ó ń yẹ̀ ẹ́ wò...';

  @override
  String get edited => '(a ti ṣàtúnṣe rẹ̀)';

  @override
  String get gameCancelled => 'A ti fagi lé eré. Ó ń padà sí ìfọ̀rọ̀wérò̀...';

  @override
  String get initializingContent => 'Ó ń múra àwọn nǹkan eré sílẹ̀...';

  @override
  String get yourTurn => 'Àkókò rẹ ti tó!';

  @override
  String waitingForPlayer(int index) {
    return 'À ń dúró de Agbábọ́ọ̀lù $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Túmọ̀ sí èdè $language:';
  }

  @override
  String get listening => 'Ó ń gbọ́rọ̀...';

  @override
  String get analyzing => 'Ó ń yẹ̀ ẹ́ wò...';

  @override
  String get correct => 'O GBÁ Á!';

  @override
  String get incorrect => 'O KÒ GBÁ Á';

  @override
  String get pointsAdded => 'Máàkì +10';

  @override
  String get congratulations => 'Ẹ KÚ ORÍIRE!';

  @override
  String get gameOver => 'ERÉ TI PARÍ';

  @override
  String get itsADraw => 'BÁRA NI!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames LO JÀWÉ OLÚBORÍ!';
  }

  @override
  String get player => 'Agbábọ́ọ̀lù';

  @override
  String get backToChat => 'PADÀ SÍ ÌFỌ̀RỌ̀WÉRÒ̀';

  @override
  String get playAgain => 'TÚN ṢERÉ';

  @override
  String get microphonePermission => 'Ìyọ̀nù fún ohùn';

  @override
  String get micPermissionDetailed =>
      'A nílò ìyọ̀nù fún ohùn láti ṣeré eré ohùn. Jọ̀wọ́ tan án nínú ètò ẹ̀rọ rẹ.';

  @override
  String get openSettings => 'Ṣí ètò';

  @override
  String get micPermissionRequired =>
      'A nílò ìyọ̀nù fún ohùn láti ṣeré eré ohùn.';

  @override
  String get speechNotEnabled =>
      'Ìyọ̀nù ohùn kò sí tàbí pé ó ń gbọ́rọ̀ lọ́wọ́.';

  @override
  String get micAlreadyActive => 'Ohùn ti wà nílẹ̀ tẹ́lẹ̀.';

  @override
  String get speechInitFailed =>
      'A kò lè bẹ̀rẹ̀ ìyọ̀nù ohùn tàbí pé a kò fọwọ́ sí i.';

  @override
  String get gameSessionEnded => 'Eré ti parí';

  @override
  String get gameSessionEndedDescription =>
      'Ẹnìkan nínú agbábọ́ọ̀lù ti fagi lé eré náà tàbí pé ó ti pa á.';

  @override
  String get findNewMatch => 'Wá ẹni tuntun bá ṣeré';

  @override
  String get endGame => 'Pa eré náà?';

  @override
  String get endGameConfirm =>
      'Ṣé o dá lójú pé o fẹ́ fagi lé eré tí o ń gbá lọ́wọ́ yìí?';

  @override
  String get keepPlaying => 'Tẹ̀síwájú nínú eré';

  @override
  String get cancelGame => 'Fagi lé eré';

  @override
  String playerLeftGame(String name) {
    return '$name ti jáde kúrò nínú eré.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Ìbéèrè $count nínú 10';
  }

  @override
  String get globalMatchmakingTitle => 'Wíwá ẹni bá ṣeré lágbàyé';

  @override
  String get opponentFound => 'A ti rí ẹni tí o fẹ́ bá ṣeré!';

  @override
  String get challengeReceived => 'A ti rí ìpè eré!';

  @override
  String get waitingForResponse => 'À ń dúró de ìdáhùn...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'À ń dúró de $name láti gbà...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name ń dúró dè é...';
  }

  @override
  String get you => 'Ìwọ';

  @override
  String get opponent => 'Ẹni tí o fẹ́ bá ṣeré';

  @override
  String lookingForPartners(String strength, String language) {
    return 'À ń wá ẹni ipele $strength\nbá ṣeré ní èdè $language...';
  }

  @override
  String get indexRequiredError =>
      'A nílò \'Index\'. Jọ̀wọ́ yẹ ẹ̀rọ rẹ wò fún ọ̀nà ìsopọ̀.';

  @override
  String get connectionIssueRetrying =>
      'Ìṣòro ìsopọ̀. À ń gbìyànjú láti tún un ṣe...';

  @override
  String invitationSentTo(String name) {
    return 'A ti fi ìpè ránṣẹ́ sí $name!';
  }

  @override
  String get failedToSendInvitation => 'A kò lè fi ìpè ránṣẹ́.';

  @override
  String get matchAccepted => 'A TI GBA ÌPÈ NÁÀ!';

  @override
  String get preparingGame => 'À ń múra eré náà síلẹ̀...';

  @override
  String get tapProfileToInvite => 'Tẹ ìrísí ẹni náà lórí ìtàkùn láti pè é.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Orí-ọ̀rọ̀: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'O gbàgbé ọ̀rọ̀ ìsirí rẹ?';

  @override
  String get forgotPasswordDescription =>
      'Má ṣe bẹ̀rù! Saka ímèlì rẹ sí ìsàlẹ̀ láti rí ọ̀nà ìsopọ̀ láti tún ọ̀rọ̀ ìsirí rẹ ṣe.';

  @override
  String get sendResetLink => 'FI Ọ̀NÀ ÌSOPỌ̀ RÁNṢẸ́';

  @override
  String get backToLogin => '‹ Padà sí ibi wọlé';

  @override
  String get userProfileTitle => 'Ìrísí ẹni náà';

  @override
  String get about => 'Nípa rẹ̀';

  @override
  String get noBioYet => 'Ẹni yìí kò tíì kọ ohunkóhun nípa ara rẹ̀.';

  @override
  String get loading => 'Ó ń rù ú بọ̀...';

  @override
  String get dismiss => 'Yọ ọ́ kúrò';

  @override
  String get selectLanguageForContent => 'Yan èdè tí a óò fi ṣẹ̀dá ẹ̀kọ́ náà.';

  @override
  String get setLanguageLevelPrompt =>
      'Jọ̀wọ́ bẹ̀rẹ̀ sí í ṣètò ipele èdè rẹ nínú ìrísí rẹ.';

  @override
  String get generatingQuestions => 'À ń ṣẹ̀dá àwọn ìbéèrè tuntun...';

  @override
  String get noQuestionsYet => 'Kò sí ìbéèrè kankan ní بáyìí';

  @override
  String get noQuestionsFoundDescription =>
      'A kò rí ìbéèrè kankan fún ipele rẹ ní بáyìí. Tẹ ìsàlẹ̀ láti ṣẹ̀dá tuntun!';

  @override
  String get generateContent => 'ṢẸ̀DÁ Ẹ̀KỌ́';

  @override
  String questionProgress(int index, int total) {
    return 'ÌBÉÈRÈ $index NÍNÚ $total';
  }

  @override
  String get continueLabel => 'TẸ̀SÍWÁJÚ';

  @override
  String get checkAnswer => 'YẸ̀ AMSA WÒ';

  @override
  String get gotItLabel => 'MO TI YÉ MI';

  @override
  String correctAnswerLabel(String answer) {
    return 'Amsa tó dára: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'A ti fi ibi tí o dúró sí pa mọ́ nínú $lesson. Ṣé o fẹ́ tẹ̀síwájú tàbí o fẹ́ bẹ̀rẹ̀ láti ìبẹ̀rẹ̀?';
  }

  @override
  String get continueQuiz => 'TẸ̀SÍWÁJÚ NÍNÚ ÌBÉÈRÈ';

  @override
  String get startOver => 'BẸ̀RẸ̀ LÁTI ÌBẸ̀RẸ̀';

  @override
  String get levelUpSuccess => 'O ti túبọ̀ gbé iṣẹ́ rẹ ga بáyìí!';

  @override
  String get accuracy => 'DÁNDAN';

  @override
  String get points => 'MÁÀKÌ';

  @override
  String get onboardingTitle1 => 'Learn Your Way';

  @override
  String get onboardingDesc1 =>
      'Master new languages with interactive solo quizzes and personalized lesson plans.';

  @override
  String get onboardingTitle2 => 'Learn Together';

  @override
  String get onboardingDesc2 =>
      'Create or join language groups to practice with friends and learn from each other in real-time.';

  @override
  String get onboardingTitle3 => 'Play & Progress';

  @override
  String get onboardingDesc3 =>
      'Challenge your friends in AI-powered voice games and watch your language strength grow!';

  @override
  String get skip => 'SKIP';

  @override
  String get done => 'DONE';

  @override
  String get next => 'NEXT';

  @override
  String get home => 'Home';

  @override
  String get groups => 'Groups';

  @override
  String get profile => 'Profile';

  @override
  String get createNewTopic => 'Create New Topic';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'Custom Learning';

  @override
  String get customLearningSubtitle =>
      'Enter a subject you want to master, or select one of our verified suggestions below.';

  @override
  String get topicNameHint => 'e.g., Business Coffee Talk';

  @override
  String get exploreSuggestions => 'EXPLORE SUGGESTIONS';

  @override
  String get searchTopics => 'Search topics...';

  @override
  String get createTopicButton => 'CREATE TOPIC';

  @override
  String get pleaseEnterTopicName => 'Please enter a topic name.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'Topic \'$topic\' created successfully!';
  }

  @override
  String get failedToCreateTopic => 'Failed to create topic.';

  @override
  String topicSelected(String topic) {
    return '\'$topic\' selected!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'You are already studying \'$topic\'. How would you like to proceed?';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get noMissedTopics => 'No missed topics';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get newMessage => 'New Message';

  @override
  String get groupInvitation => 'Group Invitation';

  @override
  String get gameChallenge => 'Game Challenge';

  @override
  String get dailyPractice => 'Daily Practice';

  @override
  String get systemAlert => 'System Alert';

  @override
  String get dailyLife => 'Daily Life';

  @override
  String get travel => 'Travel';

  @override
  String get social => 'Social';

  @override
  String get finance => 'Finance';

  @override
  String get health => 'Health';

  @override
  String get noTopicsFound => 'No topics found yet';

  @override
  String couldNotSaveMessage(String error) {
    return 'Could not save message: $error';
  }

  @override
  String get copiedToClipboard => 'Copied to clipboard!';

  @override
  String get goPremium => 'Go Premium';

  @override
  String get billingUnavailable =>
      'Billing services are currently unavailable. Please ensure you have added your RevenueCat API keys in purchase_service.dart.';

  @override
  String get purchaseStatus => 'Purchase Status';

  @override
  String get purchaseSuccessful => 'Purchase successful!';

  @override
  String get selectLanguages => 'Select Languages';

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
  String get errorLoadingGameState => 'Error loading game state.';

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
