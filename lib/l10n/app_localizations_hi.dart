// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get welcomeBack => 'वापस स्वागत है!';

  @override
  String get loginToContinue =>
      'अपनी सीखने की यात्रा जारी रखने के लिए लॉगिन करें।';

  @override
  String get emailLabel => 'ईमेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get loginButton => 'लॉगिन';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get dontHaveAccount => 'खाता नहीं है?';

  @override
  String get signUp => 'साइन अप करें';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get continueWith => 'या इसके साथ जारी रखें';

  @override
  String get selectLanguageLevel => 'अपना भाषा स्तर चुनें';

  @override
  String get freeUserLevelLock =>
      'मुफ़्त उपयोगकर्ता शुरुआती स्तर तक सीमित हैं। उच्च कठिनाई के लिए प्रीमियम में अपग्रेड करें!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'प्रीमियम में अपग्रेड करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get upgrade => 'अपग्रेड';

  @override
  String get resumeLessons => 'पाठ जारी रखें';

  @override
  String get resumeLessonsSubtitle =>
      'वहीं से शुरू करें जहां आपने अपने एकल पाठ छोड़े थे।';

  @override
  String get deactivateTopic => 'विषय को निष्क्रिय करें';

  @override
  String get deactivateTopicSubtitle =>
      'अपनी प्रगति रोकें और इसे सक्रिय अध्ययन सूची से हटा दें।';

  @override
  String get areYouSure => 'क्या आप निश्चित हैं?';

  @override
  String removeTopicConfirm(String topic) {
    return 'यह आपकी सक्रिय अध्ययन सूची से \'$topic\' को हटा देगा। आप इसे किसी भी समय फिर से सक्रिय कर सकते हैं।';
  }

  @override
  String get deactivate => 'निष्क्रिय करें';

  @override
  String topicDeactivated(String topic) {
    return '$topic निष्क्रिय कर दिया गया';
  }

  @override
  String get maybeLater => 'शायद बाद में';

  @override
  String get startLearning => 'सीखना शुरू करें';

  @override
  String get chooseExperience =>
      'वह सीखने का अनुभव चुनें जो आपके लक्ष्यों के लिए सबसे उपयुक्त हो।';

  @override
  String get soloJourney => 'एकल यात्रा';

  @override
  String get soloJourneySubtitle =>
      'अपनी गति से बुनियादी बातों में महारत हासिल करें।';

  @override
  String get groupChallenge => 'समूह चुनौती';

  @override
  String get groupChallengeSubtitle =>
      'अन्य शिक्षार्थियों के साथ सहयोग और प्रतिस्पर्धा करें।';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic समूह अध्ययन में जोड़ा गया!';
  }

  @override
  String get fullImmersion => 'पूर्ण विसर्जन';

  @override
  String get fullImmersionSubtitle =>
      'सबसे प्रभावी तरीका। इसमें एकल + समूह दोनों शामिल हैं।';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get recommended => 'अनुशंसित';

  @override
  String get missedTopics => 'छूटे हुए विषय';

  @override
  String get missedMessages => 'छूटे हुए संदेश';

  @override
  String get newTopic => 'नया विषय';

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
  String get noLearningTopics => 'कोई सीखने के विषय उपलब्ध नहीं हैं।';

  @override
  String get premium => 'प्रीमियम';

  @override
  String get welcomeBackGreeting => 'वापस स्वागत है,';

  @override
  String get upgradeNow => 'अभी अपग्रेड करें';

  @override
  String get freeUserTopicLimit =>
      'मुफ़्त उपयोगकर्ता केवल डिफ़ॉल्ट विषयों का उपयोग कर सकते हैं। अपने स्वयं के कस्टम सीखने के विषय बनाने के लिए अपग्रेड करें!';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get userNotFound => 'उपयोगकर्ता प्रोफ़ाइल नहीं मिली।';

  @override
  String progressTowardsNextLevel(int percentage) {
    return 'अगले स्तर की ओर $percentage%';
  }

  @override
  String get strength => 'ताकत';

  @override
  String get learning => 'सीखना';

  @override
  String get noLanguagesSelected => 'कोई भाषा नहीं चुनी गई';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signingOut => 'साइन आउट हो रहा है...';

  @override
  String get bio => 'बायो';

  @override
  String get bioPlaceholder => 'समुदाय को अपने बारे में बताएं...';

  @override
  String get editBio => 'बायो संपादित करें';

  @override
  String get saveBio => 'बायो सहेजें';

  @override
  String get bioLimitError => 'परिचय अनुभाग 150 वर्णों से अधिक नहीं हो सकता';

  @override
  String get bioUpdateSuccess => 'बायो सफलतापूर्वक अपडेट किया गया';

  @override
  String get profilePictureUpdateSuccess => 'प्रोफ़ाइल चित्र अपडेट किया गया!';

  @override
  String profilePictureUpdateError(String error) {
    return 'चित्र अपडेट करने में विफल: $error';
  }

  @override
  String get location => 'स्थान';

  @override
  String get noLocationSet => 'कोई स्थान निर्धारित नहीं है';

  @override
  String get locationMatchmakingPrompt =>
      'मैचमेकिंग में दिखाई देने के लिए अपना स्थान निर्धारित करें';

  @override
  String locationUpdateSuccess(String country) {
    return 'स्थान $country पर अपडेट किया गया';
  }

  @override
  String get locationGpsError =>
      'स्थान निर्धारित नहीं किया जा सका। कृपया अपनी जीपीएस सेटिंग्स जांचें।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get themeMode => 'थीम मोड';

  @override
  String get lightTheme => 'लाइट थीम';

  @override
  String get darkTheme => 'डार्क थीम';

  @override
  String get languageLevel => 'भाषा स्तर';

  @override
  String get notSet => 'सेट नहीं है';

  @override
  String get editLearningLanguages => 'सीखने की भाषाएँ संपादित करें';

  @override
  String get noLanguagesSelectedYet => 'अभी तक कोई भाषा नहीं चुनी गई है।';

  @override
  String get dailyReminders => 'दैनिक सीखने के अनुस्मारक';

  @override
  String get dailyRemindersSubtitle =>
      'अपने विषयों के लिए दैनिक अभ्यास वाक्य प्राप्त करें';

  @override
  String get dailyRemindersEnabled => 'दैनिक अनुस्मारक सक्षम';

  @override
  String get dailyRemindersDisabled => 'दैनिक अनुस्मारक अक्षम';

  @override
  String get locationDiscoverability => 'स्थान खोजयोग्यता';

  @override
  String get locationDiscoverabilitySubtitle =>
      'दूसरों को मैच वेब में अपना स्थान देखने की अनुमति दें';

  @override
  String get locationDiscoverabilityEnabled => 'स्थान खोजयोग्यता सक्षम';

  @override
  String get locationDiscoverabilityDisabled => 'स्थान खोजयोग्यता अक्षम';

  @override
  String get deactivateAccount => 'खाता निष्क्रिय करें';

  @override
  String get deactivateAccountConfirm =>
      'क्या आप निश्चित हैं? यह क्रिया स्थायी है और आप अपने खाते में फिर से लॉग इन नहीं कर पाएंगे।';

  @override
  String get deactivatingAccount => 'खाता निष्क्रिय किया जा रहा है...';

  @override
  String deactivateAccountError(String error) {
    return 'निष्क्रिय करने में विफल: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'उच्च स्तर लॉक हैं। अपनी कठिनाई बदलने के लिए प्रीमियम में अपग्रेड करें!';

  @override
  String languageLevelUpdated(String strength) {
    return 'भाषा का स्तर $strength पर अपडेट किया गया';
  }

  @override
  String get myGroups => 'मेरे समूह';

  @override
  String get joinGroup => 'एक समूह में शामिल हों';

  @override
  String get join => 'शामिल हों';

  @override
  String get enterGroupCode => 'समूह कोड दर्ज करें';

  @override
  String get joinGroupSuccess => 'सफलतापूर्वक समूह में शामिल हुए!';

  @override
  String get noGroupsJoined =>
      'आप अभी तक किसी समूह में नहीं हैं।\nशुरू करने के लिए एक बनाएं!';

  @override
  String get newGroup => 'नया समूह';

  @override
  String pendingInvitations(int count) {
    return 'लंबित आमंत्रण ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'भाषा: $language';
  }

  @override
  String get decline => 'अस्वीकार करें';

  @override
  String get accept => 'स्वीकार करें';

  @override
  String get joinedGroupSuccess => 'सफलतापूर्वक समूह में शामिल हुए!';

  @override
  String inviteToGroup(String groupName) {
    return '$groupName में आमंत्रित करें';
  }

  @override
  String get searchByPlaceholder => 'नाम या ईमेल द्वारा खोजें...';

  @override
  String get typeToFindUsers => 'उपयोगकर्ताओं को खोजने के लिए टाइप करें';

  @override
  String get noUsersMatched => 'आपकी खोज से कोई उपयोगकर्ता मेल नहीं खाता';

  @override
  String get invite => 'आमंत्रित करें';

  @override
  String invitationSent(String displayName) {
    return '$displayName को आमंत्रण भेजा गया!';
  }

  @override
  String membersOfGroup(String groupName) {
    return '$groupName के सदस्य';
  }

  @override
  String get creator => 'निर्माता';

  @override
  String get member => 'सदस्य';

  @override
  String get removeMember => 'सदस्य को निकालें?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'क्या आप निश्चित रूप से $displayName को इस समूह से हटाना चाहते हैं? ';
  }

  @override
  String get remove => 'निकालें';

  @override
  String memberRemoved(String displayName) {
    return '$displayName को हटाया गया।';
  }

  @override
  String get leaveGroup => 'समूह छोड़ें?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'क्या आप निश्चित रूप से \"$groupName\" छोड़ना चाहते हैं?';
  }

  @override
  String get leave => 'छोड़ें';

  @override
  String get leftGroupSuccess => 'आपने समूह छोड़ दिया।';

  @override
  String get deleteGroup => 'समूह हटाएं?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'क्या आप निश्चित रूप से \"$groupName\" को स्थायी रूप से हटाना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।';
  }

  @override
  String get delete => 'हटाएं';

  @override
  String get deleteGroupSuccess => 'समूह सफलतापूर्वक हटा दिया गया।';

  @override
  String groupCodeLabel(String code) {
    return 'कोड: $code';
  }

  @override
  String get codeCopied => 'कोड क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get manageMembers => 'सदस्यों का प्रबंधन करें';

  @override
  String get deleteGroupMenu => 'समूह हटाएं';

  @override
  String get leaveGroupMenu => 'समूह छोड़ें';

  @override
  String memberCount(int count, int max) {
    return '$count/$max सदस्य';
  }

  @override
  String get freeUserGroupLimit =>
      'मुफ़्त उपयोगकर्ता केवल एक समूह बना सकते हैं। असीमित समूह बनाने के लिए अपग्रेड करें!';

  @override
  String get createGroup => 'एक नया समूह बनाएं';

  @override
  String get groupNamePlaceholder => 'समूह का नाम जैसे, हिंदी समूह';

  @override
  String get selectLanguagePlaceholder => 'भाषा चुनें';

  @override
  String get groupCreateSuccess => 'समूह सफलतापूर्वक बनाया गया!';

  @override
  String get pleaseSelectLanguage => 'कृपया एक भाषा चुनें।';

  @override
  String get groupNameSuffixError =>
      'नाम \' Group\' के साथ समाप्त होना चाहिए (जैसे, \'Spanish Group\')।';

  @override
  String get languageMismatchError =>
      'समर्थित भाषा के साथ नाम का मिलान नहीं हुआ';

  @override
  String get groupNamePrefixError =>
      'नाम एक समर्थित भाषा के साथ शुरू होना चाहिए (जैसे, \'French Group\')।';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'LinguaLeap में शामिल हों';

  @override
  String get joinSubtitle => 'अपनी यात्रा शुरू करने के लिए एक खाता बनाएं।';

  @override
  String get fullNamePlaceholder => 'पूरा नाम / उपयोगकर्ता नाम';

  @override
  String get usernameRequired => 'उपयोगकर्ता नाम आवश्यक है';

  @override
  String get usernameTaken => 'उपयोगकर्ता नाम पहले ही लिया जा चुका है';

  @override
  String get emailRequired => 'ईमेल आवश्यक है';

  @override
  String get invalidEmail => 'अमान्य ईमेल पता';

  @override
  String get emailExists => 'ईमेल पहले से मौजूद है';

  @override
  String get passwordRequired => 'पासवर्ड आवश्यक है';

  @override
  String get passwordMinLength => 'पासवर्ड कम से कम 6 वर्णों का होना चाहिए';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get registrationSuccessMessage =>
      'बधाई हो! आपने सफलतापूर्वक पंजीकरण कर लिया है।\nजारी रखने के लिए ठीक है पर क्लिक करें';

  @override
  String get createAccountButton => 'खाता बनाएं';

  @override
  String get joinWith => 'इसके साथ शामिल हों:';

  @override
  String get alreadyHaveAccount => 'पहले से ही खाता है? ';

  @override
  String get logIn => 'लॉग इन करें';

  @override
  String get errorTitle => 'त्रुटि';

  @override
  String get messageTitle => 'संदेश';

  @override
  String get opponentDeclined =>
      'प्रतिद्वंद्वी ने इस समय मैच से इनकार कर दिया। बाद में पुन: प्रयास करें।';

  @override
  String get globalMatchInvite => 'वैश्विक मैच आमंत्रण!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName ने आपको $language में \"$topic\" पर एक $strength मैच की चुनौती दी है!';
  }

  @override
  String get acceptChallenge => 'चुनौती स्वीकार करें';

  @override
  String get globalMatchAwaiting => 'वैश्विक मैच की प्रतीक्षा है';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return '$language में अपने स्तर के किसी व्यक्ति के साथ खेलें।';
  }

  @override
  String get voiceGameReady => 'वॉयस गेम तैयार है!';

  @override
  String get voiceGameReadySubtitle =>
      'आपके समूह के सदस्यों ने एक मैच शुरू किया है। अंक अर्जित करने के लिए अभी शामिल हों!';

  @override
  String get joinMatch => 'मैच में शामिल हों';

  @override
  String get friendlyMatchAwaiting => 'मैत्रीपूर्ण मैच की प्रतीक्षा है';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'प्रत्येक सही वाक्यांश के लिए +10 अंक अर्जित करें।';

  @override
  String get startingGame => 'खेल शुरू हो रहा है...';

  @override
  String get startGameDialogDescription =>
      'एक विषय, पाठ चुनें और चुनें कि आप अपने समूह से किसके साथ खेलना चाहते हैं।';

  @override
  String get topicLabel => 'विषय';

  @override
  String get lessonLabel => 'पाठ';

  @override
  String get selectDifficulty => 'कठिनाई चुनें';

  @override
  String get selectFriendlyPlayers =>
      'मैत्रीपूर्ण खिलाड़ियों के लिए चुनें (2-5)';

  @override
  String get liveInChat => 'चैट में लाइव';

  @override
  String get away => 'दूर';

  @override
  String get findMatch => 'मैच खोजें';

  @override
  String get friendly => 'मैत्रीपूर्ण';

  @override
  String get errorSelectTopicStrength => 'कृपया एक विषय और ताकत चुनें।';

  @override
  String get errorSelectTopicLessonStrength =>
      'कृपया एक विषय, पाठ और ताकत चुनें।';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'शुरू करने के लिए कम से कम 2 खिलाड़ियों का चयन करें।';

  @override
  String get voiceGameRulesTitle => 'वॉयस गेम नियम';

  @override
  String get voiceGameRulesDescription =>
      'कृपया नीचे दिए गए खेल नियमों और स्कोरिंग विवरणों की समीक्षा करें।';

  @override
  String get gotIt => 'समझ गया!';

  @override
  String get findMatchRuleTitle => 'मैच खोजें';

  @override
  String get findMatchRuleDescription =>
      'विश्व स्तर पर यादृच्छिक विरोधियों को चुनौती दें जो आपके समान स्तर पर हैं और एक ही विषय का अध्ययन कर रहे हैं।';

  @override
  String get friendlyRuleTitle => 'मैत्रीपूर्ण';

  @override
  String get friendlyRuleDescription =>
      'सीधे अपने वर्तमान समूह के चयनित सदस्यों के साथ खेलें।';

  @override
  String get scoringRuleTitle => 'स्कोरिंग';

  @override
  String get scoringRuleDescription =>
      'AI द्वारा मान्य प्रत्येक सही ध्वन्यात्मक मिलान या सटीक अनुवाद के लिए +10 अंक अर्जित करें।';

  @override
  String get turnsRuleTitle => 'बारी';

  @override
  String get turnsRuleDescription =>
      'खिलाड़ी बारी-बारी से बोलते हैं। वास्तविक समय के सत्यापन के लिए माइक्रोफ़ोन का उपयोग करके अपनी आवाज़ रिकॉर्ड करें।';

  @override
  String get prerequisiteRuleTitle => 'आवश्यकता';

  @override
  String get prerequisiteRuleDescription =>
      'हम अनुशंसा करते हैं कि खेलने से पहले एक विषय के लिए \"लर्निंग ट्रैक\" पाठों को पूरा करें ताकि यह सुनिश्चित हो सके कि आपके पास आवश्यक शब्दावली है।';

  @override
  String get difficultyRuleTitle => 'कठिनाई';

  @override
  String get difficultyRuleDescription =>
      'खेल के संकेत आपकी वर्तमान भाषा की ताकत (शुरुआती, मध्यवर्ती या प्रो) के आधार पर स्वचालित रूप से सेट किए जाते हैं।';

  @override
  String get fairplayRuleTitle => 'फेयरप्ले';

  @override
  String get fairplayRuleDescription =>
      'खेल को मजेदार और प्रभावी बनाए रखने के लिए, खेल के दौरान बाहरी अनुवाद टूल या शब्दकोशों का उपयोग करने से बचें।';

  @override
  String get cancellationRuleTitle => 'रद्दीकरण';

  @override
  String get cancellationRuleDescription =>
      'आप किसी भी समय मैच आमंत्रणों को अस्वीकार या रद्द कर सकते हैं। सक्रिय सत्र को रद्द करने से सभी खिलाड़ियों के लिए खेल समाप्त हो जाता है।';

  @override
  String get chatTitle => 'चैट';

  @override
  String get liveNow => 'अभी लाइव:';

  @override
  String get severalTyping => 'कई लोग टाइप कर रहे हैं...';

  @override
  String oneTyping(String name) {
    return '$name टाइप कर रहा है...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 और $name2 टाइप कर रहे हैं...';
  }

  @override
  String get typeMessagePlaceholder => 'एक संदेश टाइप करें...';

  @override
  String replyingTo(String name) {
    return '$name को जवाब दे रहे हैं';
  }

  @override
  String get translationInstruction =>
      'अनुवाद देखने के लिए चैट पर एक बार टैप करें। \nअनुवाद बंद करने के लिए दो बार टैप करें';

  @override
  String get editMessageTitle => 'संदेश संपादित करें';

  @override
  String get editMessagePlaceholder => 'अपना संदेश संपादित करें...';

  @override
  String get save => 'सहेजें';

  @override
  String get cannotSave => 'सहेज नहीं सकते';

  @override
  String get messageEmptyError => 'संदेश खाली नहीं हो सकता।';

  @override
  String get speak => 'बोलें';

  @override
  String get reply => 'जवाब दें';

  @override
  String get edit => 'संपादित करें';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get translating => 'अनुवाद हो रहा है...';

  @override
  String get unknownUser => 'अज्ञात उपयोगकर्ता';

  @override
  String get originalSender => 'मूल प्रेषक';

  @override
  String get checking => 'जाँच हो रही है...';

  @override
  String get edited => '(संपादित)';

  @override
  String get gameCancelled => 'खेल रद्द। चैट पर वापस लौट रहे हैं...';

  @override
  String get initializingContent => 'खेल सामग्री शुरू हो रही है...';

  @override
  String get yourTurn => 'आपकी बारी!';

  @override
  String waitingForPlayer(int index) {
    return 'खिलाड़ी $index की प्रतीक्षा है...';
  }

  @override
  String translateToLanguage(String language) {
    return '$language में अनुवाद करें:';
  }

  @override
  String get listening => 'सुन रहा है...';

  @override
  String get analyzing => 'विश्लेषण हो रहा है...';

  @override
  String get correct => 'सही!';

  @override
  String get incorrect => 'गलत';

  @override
  String get pointsAdded => '+10 अंक';

  @override
  String get congratulations => 'बधाई हो!';

  @override
  String get gameOver => 'खेल खत्म';

  @override
  String get itsADraw => 'मैच बराबर रहा!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames जीतता है!';
  }

  @override
  String get player => 'खिलाड़ी';

  @override
  String get backToChat => 'चैट पर वापस जाएं';

  @override
  String get playAgain => 'फिर से खेलें';

  @override
  String get microphonePermission => 'माइक्रोफ़ोन अनुमति';

  @override
  String get micPermissionDetailed =>
      'वॉयस गेम खेलने के लिए माइक्रोफ़ोन अनुमति आवश्यक है। कृपया इसे अपनी डिवाइस सेटिंग में सक्षम करें।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get micPermissionRequired =>
      'वॉयस गेम खेलने के लिए माइक्रोफ़ोन अनुमति आवश्यक है।';

  @override
  String get speechNotEnabled => 'भाषण सक्षम नहीं है या पहले से ही सुन रहा है।';

  @override
  String get micAlreadyActive => 'माइक्रोफ़ोन पहले से ही सक्रिय है।';

  @override
  String get speechInitFailed =>
      'भाषण पहचान प्रारंभ विफल रहा या अनुमति नहीं दी गई थी।';

  @override
  String get gameSessionEnded => 'खेल सत्र समाप्त';

  @override
  String get gameSessionEndedDescription =>
      'यह खेल सत्र एक खिलाड़ी द्वारा रद्द या बंद कर दिया गया है।';

  @override
  String get findNewMatch => 'नया मैच खोजें';

  @override
  String get endGame => 'खेल समाप्त करें?';

  @override
  String get endGameConfirm =>
      'क्या आप वाकई इस सक्रिय खेल को रद्द करना चाहते हैं?';

  @override
  String get keepPlaying => 'खेलते रहें';

  @override
  String get cancelGame => 'खेल रद्द करें';

  @override
  String playerLeftGame(String name) {
    return '$name ने खेल छोड़ दिया है।';
  }

  @override
  String questionCountIndicator(int count) {
    return 'प्रश्न 10 में से $count';
  }

  @override
  String get globalMatchmakingTitle => 'वैश्विक मैचमेकिंग';

  @override
  String get opponentFound => 'प्रतिद्वंद्वी मिल गया!';

  @override
  String get challengeReceived => 'चुनौती मिली!';

  @override
  String get waitingForResponse => 'जवाब की प्रतीक्षा है...';

  @override
  String waitingForOpponentToAccept(String name) {
    return '$name के स्वीकार करने की प्रतीक्षा है...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name आपका इंतजार कर रहा है...';
  }

  @override
  String get you => 'आप';

  @override
  String get opponent => 'प्रतिद्वंद्वी';

  @override
  String lookingForPartners(String strength, String language) {
    return '$language में $strength भागीदारों\nकी तलाश है...';
  }

  @override
  String get indexRequiredError =>
      'इंडेक्स आवश्यक है। कृपया लिंक के लिए अपने कंसोल की जाँच करें।';

  @override
  String get connectionIssueRetrying =>
      'कनेक्शन की समस्या। पुन: प्रयास कर रहा है...';

  @override
  String invitationSentTo(String name) {
    return '$name को आमंत्रण भेजा गया!';
  }

  @override
  String get failedToSendInvitation => 'आमंत्रण भेजने में विफल।';

  @override
  String get matchAccepted => 'मैच स्वीकार कर लिया गया!';

  @override
  String get preparingGame => 'खेल की तैयारी हो रही है...';

  @override
  String get tapProfileToInvite =>
      'उन्हें आमंत्रित करने के लिए वेब पर एक प्रोफ़ाइल पर टैप करें।';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'विषय: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'पासवर्ड भूल गए?';

  @override
  String get forgotPasswordDescription =>
      'चिंता न करें! पासवर्ड रीसेट लिंक प्राप्त करने के लिए नीचे अपना ईमेल दर्ज करें।';

  @override
  String get sendResetLink => 'रीसेट लिंक भेजें';

  @override
  String get backToLogin => '‹ लॉगिन पर वापस जाएं';

  @override
  String get userProfileTitle => 'उपयोगकर्ता प्रोफ़ाइल';

  @override
  String get about => 'परिचय';

  @override
  String get noBioYet => 'इस उपयोगकर्ता ने अभी तक कोई बायो नहीं लिखा है।';

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get dismiss => 'खारिज करें';

  @override
  String get selectLanguageForContent =>
      'सामग्री निर्माण के लिए एक भाषा चुनें।';

  @override
  String get setLanguageLevelPrompt =>
      'कृपया पहले अपनी प्रोफ़ाइल से अपना भाषा स्तर सेट करें।';

  @override
  String get generatingQuestions => 'नए प्रश्न उत्पन्न हो रहे हैं...';

  @override
  String get noQuestionsYet => 'अभी तक कोई प्रश्न नहीं';

  @override
  String get noQuestionsFoundDescription =>
      'हमें आपके वर्तमान स्तर के लिए कोई प्रश्न नहीं मिला। ताज़ा सामग्री उत्पन्न करने के लिए नीचे क्लिक करें!';

  @override
  String get generateContent => 'सामग्री उत्पन्न करें';

  @override
  String questionProgress(int index, int total) {
    return 'प्रश्न $total में से $index';
  }

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get checkAnswer => 'उत्तर जाँचें';

  @override
  String get gotItLabel => 'समझ गया';

  @override
  String correctAnswerLabel(String answer) {
    return 'सही उत्तर: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'हमने $lesson के लिए आपकी प्रगति सहेजी है। क्या आप जारी रखना चाहेंगे या फिर से शुरू करेंगे?';
  }

  @override
  String get continueQuiz => 'प्रश्नोत्तरी जारी रखें';

  @override
  String get startOver => 'फिर से शुरू करें';

  @override
  String get levelUpSuccess => 'आपने अभी-अभी अपने कौशल को उन्नत किया है!';

  @override
  String get accuracy => 'सटीकता';

  @override
  String get points => 'अंक';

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
