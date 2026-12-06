// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Igbo (`ig`).
class AppLocalizationsIg extends AppLocalizations {
  AppLocalizationsIg([String locale = 'ig']) : super(locale);

  @override
  String get welcomeBack => 'Nnọọ ọzọ!';

  @override
  String get loginToContinue => 'Banye ka ị gaa n\'ihu njem gị.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'BANYE';

  @override
  String get forgotPassword => 'Ị chefuru password gị?';

  @override
  String get dontHaveAccount => 'Ị nweghị akaụntụ?';

  @override
  String get signUp => 'Debanye aha';

  @override
  String get selectLanguage => 'Họrọ Asụsụ';

  @override
  String get continueWith => 'MA Ọ BỤ GÀA N\'IHU NA';

  @override
  String get selectLanguageLevel => 'Họrọ ọkwa asụsụ gị';

  @override
  String get freeUserLevelLock =>
      'Ndị ọrụ efu nọ naanị n\'ọkwa mbido. Melite gaa na Premium maka ọkwa siri ike!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Melite gaa na Premium';

  @override
  String get cancel => 'Kagbuo';

  @override
  String get upgrade => 'Melite';

  @override
  String get resumeLessons => 'Gaa n\'ihu na nkuzi';

  @override
  String get resumeLessonsSubtitle =>
      'Malite ebe ị kwụsịrị na nkuzi nke onwe gị.';

  @override
  String get deactivateTopic => 'Gbanyụọ isiokwu';

  @override
  String get deactivateTopicSubtitle =>
      'Kwụsịtụ ọganihu gị ma wepụ nke a n\'ihe ị na-amụ ugbu a.';

  @override
  String get areYouSure => 'Ị doro anya?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Nke a ga-ewepụ \'$topic\' n\'ime ihe ndị ị na-amụ. I nwere ike ịmaliteghachi ya oge ọ bụla.';
  }

  @override
  String get deactivate => 'Gbanyụọ';

  @override
  String topicDeactivated(String topic) {
    return 'Agbanụọla $topic';
  }

  @override
  String get maybeLater => 'Ma eleghị anya n\'ọdịnihu';

  @override
  String get startLearning => 'Malite ịmụ ihe';

  @override
  String get chooseExperience =>
      'Họrọ ụdị mmụta nke kacha mma maka ebumnuche gị.';

  @override
  String get soloJourney => 'Njem nke onwe';

  @override
  String get soloJourneySubtitle => 'Mụta ihe ndị bụ isi n\'ụzọ nke gị.';

  @override
  String get groupChallenge => 'Ihe ịma aka otu';

  @override
  String get groupChallengeSubtitle => 'Soro ndị ọzọ na-amụ ihe rụọ ọrụ.';

  @override
  String addedToGroupStudy(String topic) {
    return 'Agbakwunyere $topic na mmụta otu!';
  }

  @override
  String get fullImmersion => 'Inyemaka zuru oke';

  @override
  String get fullImmersionSubtitle =>
      'Ụzọ kacha mma. Ọ gụnyere nke onwe na nke otu.';

  @override
  String get notNow => 'Ọ bụghị ugbu a';

  @override
  String get recommended => 'Ihe a tụrụ aro ya';

  @override
  String get missedTopics => 'Isiokwu ndị a na-agụghị';

  @override
  String get missedMessages => 'Ozi ndị na-eruteghị';

  @override
  String get newTopic => 'ISIOKWU ỌHỤRỤ';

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
  String get noLearningTopics => 'Enweghị isiokwu mmụta ugbu a.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Nnọọ ọzọ,';

  @override
  String get upgradeNow => 'Melite ugbu a';

  @override
  String get freeUserTopicLimit =>
      'Ndị ọrụ efu nwere ike iji naanị isiokwu ndị dị n\'ime. Melite ka ị nwee ike imepụta isiokwu nke gị!';

  @override
  String get profileTitle => 'Profaịlụ';

  @override
  String get userNotFound => 'Ahụghị profaịlụ onye ọrụ.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% n\'ebe ọkwa na-esote nọ';
  }

  @override
  String get strength => 'Ike';

  @override
  String get learning => 'Mmụta';

  @override
  String get noLanguagesSelected => 'Ahọrọghị asụsụ ọ bụla';

  @override
  String get signOut => 'Pụọ';

  @override
  String get signingOut => 'Na-apụ apụ...';

  @override
  String get bio => 'Akụkọ ndụ';

  @override
  String get bioPlaceholder => 'Gwa ndị mmadụ banyere onwe gị...';

  @override
  String get editBio => 'Dezie akụkọ ndụ';

  @override
  String get saveBio => 'Chekwaa akụkọ ndụ';

  @override
  String get bioLimitError => 'Ebe akụkọ ndụ agaghị agafe mkpụrụedemede 150';

  @override
  String get bioUpdateSuccess => 'Emelitere akụkọ ndụ nke ọma';

  @override
  String get profilePictureUpdateSuccess => 'Emelitere foto profaịlụ!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Enweghị ike imelite foto: $error';
  }

  @override
  String get location => 'Ebe ị nọ';

  @override
  String get noLocationSet => 'Edetabeghị ebe ị nọ';

  @override
  String get locationMatchmakingPrompt =>
      'Detuo ebe ị nọ ka i nwee ike ịpụta n\'ọchụchọ ndị egwuregwu';

  @override
  String locationUpdateSuccess(String country) {
    return 'Emelitere ebe ị nọ gaa na $country';
  }

  @override
  String get locationGpsError =>
      'Enweghị ike ịchọpụta ebe ị nọ. Biko lelee ntọala GPS gị.';

  @override
  String get settingsTitle => 'Ntọala';

  @override
  String get themeMode => 'Ụdị ọdịdị';

  @override
  String get lightTheme => 'Ọdịdị na-enwu enwu';

  @override
  String get darkTheme => 'Ọdịdị gbara ọchịchịrị';

  @override
  String get languageLevel => 'Ọkwa asụsụ';

  @override
  String get notSet => 'Edetaghị ya';

  @override
  String get editLearningLanguages => 'Dezie asụsụ ị na-amụ';

  @override
  String get noLanguagesSelectedYet => 'Ahọrọbeghị asụsụ ọ bụla.';

  @override
  String get dailyReminders => 'Ihe ncheta mmụta kwa ụbọchị';

  @override
  String get dailyRemindersSubtitle => 'Nweta ahịrịokwu mmega ahụ kwa ụbọchị';

  @override
  String get dailyRemindersEnabled => 'Agbanwuru ihe ncheta kwa ụbọchị';

  @override
  String get dailyRemindersDisabled => 'Agbanụọla ihe ncheta kwa ụbọchị';

  @override
  String get locationDiscoverability => 'Nchọpụta ebe ị nọ';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Kwe ka ndị ọzọ hụ ebe ị nọ na Match Web';

  @override
  String get locationDiscoverabilityEnabled => 'Agbanwuru nchọpụta ebe ị nọ';

  @override
  String get locationDiscoverabilityDisabled => 'Agbanụọla nchọpụta ebe ị nọ';

  @override
  String get deactivateAccount => 'Gbanyụọ akaụntụ';

  @override
  String get deactivateAccountConfirm =>
      'Ị doro anya? Ihe a bụ nke na-adịgide adịgide, ị gaghị enwekwa ike ịbanye na akaụntụ gị ọzọ.';

  @override
  String get deactivatingAccount => 'Na-agbanyụ akaụntụ...';

  @override
  String deactivateAccountError(String error) {
    return 'Enweghị ike ịgbanyụ akaụntụ: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Akpọchiri ọkwa ndị ka elu. Melite gaa na Premium ka i nwee ike ịgbanwe ọkwa siri ike!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Emelitere ọkwa asụsụ gaa na $strength';
  }

  @override
  String get myGroups => 'Otu m dị iche iche';

  @override
  String get joinGroup => 'Soro otu';

  @override
  String get join => 'Soro';

  @override
  String get enterGroupCode => 'Tinye koodu otu';

  @override
  String get joinGroupSuccess => 'Ị sọọla otu nke ọma!';

  @override
  String get noGroupsJoined =>
      'Ị nọghị n\'otu ọ bụla ugbu a.\nMepee nke gị ka ị malite!';

  @override
  String get newGroup => 'OTU ỌHỤRỤ';

  @override
  String pendingInvitations(int count) {
    return 'Akwụkwọ ịkpọ òkù gị ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Asụsụ: $language';
  }

  @override
  String get decline => 'Jụ';

  @override
  String get accept => 'Nabata';

  @override
  String get joinedGroupSuccess => 'Ị sọọla otu nke ọma!';

  @override
  String inviteToGroup(String groupName) {
    return 'Kpọọ òkù na $groupName';
  }

  @override
  String get searchByPlaceholder => 'Chọọ site na aha ma ọ bụ email...';

  @override
  String get typeToFindUsers => 'Dee ka ị chọta ndị ọrụ';

  @override
  String get noUsersMatched => 'Enweghị onye ọrụ kwekọrọ na nchọpụta gị';

  @override
  String get invite => 'Kpọọ òkù';

  @override
  String invitationSent(String displayName) {
    return 'Ezitere akwụkwọ ịkpọ òkù na $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Ndị otu $groupName';
  }

  @override
  String get creator => 'Onye kere ya';

  @override
  String get member => 'Onye otu';

  @override
  String get removeMember => 'Wepụ onye otu?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Ị doro anya na ị chọrọ iwepụ $displayName n\'otu a?';
  }

  @override
  String get remove => 'Wepụ';

  @override
  String memberRemoved(String displayName) {
    return 'Ewepụla $displayName.';
  }

  @override
  String get leaveGroup => 'Hapụ otu?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Ị doro anya na ị chọrọ ịhapụ \"$groupName\"?';
  }

  @override
  String get leave => 'Hapụ';

  @override
  String get leftGroupSuccess => 'Ị hapụla otu a.';

  @override
  String get deleteGroup => 'Hichapụ otu?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Ị doro anya na ị chọrọ ihichapụ \"$groupName\" kpamkpam? Ị gaghị enwe ike iweghachi ya.';
  }

  @override
  String get delete => 'Hichapụ';

  @override
  String get deleteGroupSuccess => 'Ehichapụla otu a nke ọma.';

  @override
  String groupCodeLabel(String code) {
    return 'Koodu: $code';
  }

  @override
  String get codeCopied => 'Ekopịala koodu!';

  @override
  String get manageMembers => 'Nwee ndị otu';

  @override
  String get deleteGroupMenu => 'Hichapụ otu';

  @override
  String get leaveGroupMenu => 'Hapụ otu';

  @override
  String memberCount(int count, int max) {
    return 'Ndị otu $count/$max';
  }

  @override
  String get freeUserGroupLimit =>
      'Ndị ọrụ efu nwere ike imepụta naanị otu. Melite ka i nwee ike imepụta otu ruru ole ị chọrọ!';

  @override
  String get createGroup => 'Mepee otu ọhụrụ';

  @override
  String get groupNamePlaceholder => 'Aha otu dịka ọmụmaatụ, French Group';

  @override
  String get selectLanguagePlaceholder => 'Họrọ asụsụ';

  @override
  String get groupCreateSuccess => 'Emepụtara otu nke ọma!';

  @override
  String get pleaseSelectLanguage => 'Biko họrọ asụsụ.';

  @override
  String get groupNameSuffixError =>
      'Aha ga-ejedebe na \' Group\' (dịka, \'Spanish Group\').';

  @override
  String get languageMismatchError => 'Aha kwekọrọghị n\'asụsụ a họọrọ';

  @override
  String get groupNamePrefixError =>
      'Aha ga-amalite n\'asụsụ a họọrọ (dịka, \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Soro LinguaLeap';

  @override
  String get joinSubtitle => 'Mepee akaụntụ ka ị malite njem gị.';

  @override
  String get fullNamePlaceholder => 'Aha zuru ezu / Aha onye ọrụ';

  @override
  String get usernameRequired => 'Aha onye ọrụ dị mkpa';

  @override
  String get usernameTaken => 'Onye ọzọ nwere aha onye ọrụ a';

  @override
  String get emailRequired => 'Email dị mkpa';

  @override
  String get invalidEmail => 'Email a adịghị mma';

  @override
  String get emailExists => 'Email a dịlarị';

  @override
  String get passwordRequired => 'Password dị mkpa';

  @override
  String get passwordMinLength => 'Password ga-eru opekata mpe mkpụrụedemede 6';

  @override
  String get passwordsDoNotMatch => 'Password abụọ ahụ kwekọrọghị';

  @override
  String get registrationSuccessMessage =>
      'Obi ụtọ! Ị debanyere aha nke ọma.\nKpatụ Ok ka ị gaa n\'ihu';

  @override
  String get createAccountButton => 'MEPEE AKAỤNTỤ';

  @override
  String get joinWith => 'Soro site na:';

  @override
  String get alreadyHaveAccount => 'Ị nwere akaụntụ mbụ? ';

  @override
  String get logIn => 'Banye';

  @override
  String get errorTitle => 'Njehie';

  @override
  String get messageTitle => 'Ozi';

  @override
  String get opponentDeclined =>
      'Onye mmegide jụrụ egwuregwu n\'oge a. Nwaa ọzọ ma emechaa.';

  @override
  String get globalMatchInvite => 'Akwụkwọ ịkpọ òkù egwuregwu ụwa!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName kpọrọ gị òkù n\'egwuregwu ọkwa $strength n\'isiokwu \"$topic\" n\'asụsụ $language!';
  }

  @override
  String get acceptChallenge => 'Nabata ihe ịma aka';

  @override
  String get globalMatchAwaiting => 'Egwuregwu ụwa na-echere';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Soro onye nọ n\'ọkwa gị gwuo egwu n\'asụsụ $language.';
  }

  @override
  String get voiceGameReady => 'Egwuregwu olu adịla njikere!';

  @override
  String get voiceGameReadySubtitle =>
      'Ndị otu gị amalitela egwuregwu. Banye ugbu a ka ị nweta akara!';

  @override
  String get joinMatch => 'Banye egwuregwu';

  @override
  String get friendlyMatchAwaiting => 'Egwuregwu enyi na-echere';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Nweta akara +10 maka ahịrịokwu ọ bụla ị kpọrọ nke ọma.';

  @override
  String get startingGame => 'Na-amalite egwuregwu...';

  @override
  String get startGameDialogDescription =>
      'Họrọ isiokwu, nkuzi, ma họrọ onye ị chọrọ ka gị na ya gwuo egwu n\'otu gị.';

  @override
  String get topicLabel => 'Isiokwu';

  @override
  String get lessonLabel => 'Nkuzi';

  @override
  String get selectDifficulty => 'Họrọ ọkwa siri ike';

  @override
  String get selectFriendlyPlayers => 'Họrọ ndị egwuregwu enyi (2-5)';

  @override
  String get liveInChat => 'Nọ na Chat';

  @override
  String get away => 'Anọghị ya';

  @override
  String get findMatch => 'CHỌTA EGWUREGWU';

  @override
  String get friendly => 'ENYI';

  @override
  String get errorSelectTopicStrength => 'Biko họrọ isiokwu na ike.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Biko họrọ isiokwu, nkuzi, na ike.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Họrọ opekata mpe mmadụ 2 ka ị malite.';

  @override
  String get voiceGameRulesTitle => 'Iwu egwuregwu olu';

  @override
  String get voiceGameRulesDescription =>
      'Biko lelee iwu egwuregwu na nkọwa akara n\'okpuru ebe a.';

  @override
  String get gotIt => 'Aghọtala m!';

  @override
  String get findMatchRuleTitle => 'Chọta egwuregwu';

  @override
  String get findMatchRuleDescription =>
      'Chọta ndị mmegide na-enweghị usoro n\'ụwa niile nọ n\'ọkwa gị ma na-amụ otu isiokwu ahụ.';

  @override
  String get friendlyRuleTitle => 'Enyi';

  @override
  String get friendlyRuleDescription =>
      'Soro ndị otu gị ị họọrọ gwuo egwu ozugbo.';

  @override
  String get scoringRuleTitle => 'Akara';

  @override
  String get scoringRuleDescription =>
      'Nweta akara +10 maka okwu ọ bụla ị kpọrọ nke ọma nke AI kwadoro.';

  @override
  String get turnsRuleTitle => 'N\'otu n\'otu';

  @override
  String get turnsRuleDescription =>
      'Ndị egwuregwu ga-ekwu okwu n\'otu n\'otu. Jiri igwe okwu gị mee ihe maka nkwenye ozugbo.';

  @override
  String get prerequisiteRuleTitle => 'Ihe achọrọ';

  @override
  String get prerequisiteRuleDescription =>
      'Anyị na-atụ aro ka ị gụchaa nkuzi \'Learning Track\' maka isiokwu tupu ị kpọọ egwu.';

  @override
  String get difficultyRuleTitle => 'Ike';

  @override
  String get difficultyRuleDescription =>
      'Ajụjụ egwuregwu ga-abịa dịka ọkwa asụsụ gị dị (Onye mmalite, Onye nọ n\'etiti, ma ọ bụ Onye ọkachamara).';

  @override
  String get fairplayRuleTitle => 'Egwuregwu ziri ezi';

  @override
  String get fairplayRuleDescription =>
      'Maka egwuregwu ahụ ịtọ ụtọ, zere iji ihe ntụgharị asụsụ ọ bụla n\'oge egwuregwu.';

  @override
  String get cancellationRuleTitle => 'Nkagbu';

  @override
  String get cancellationRuleDescription =>
      'I nwere ike ịjụ ma ọ bụ kagbuo akwụkwọ ịkpọ òkù egwuregwu oge ọ bụla.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'Nọ ugbu a:';

  @override
  String get severalTyping => 'Ọtụtụ mmadụ na-ede ihe...';

  @override
  String oneTyping(String name) {
    return '$name na-ede ihe...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 na $name2 na-ede ihe...';
  }

  @override
  String get typeMessagePlaceholder => 'Dee ozi...';

  @override
  String replyingTo(String name) {
    return 'Na-aza $name';
  }

  @override
  String get translationInstruction =>
      'kpatụ chat otu ugboro ka ị hụ ntụgharị. \nkpatụ ugboro abụọ ka i mechie ntụgharị';

  @override
  String get editMessageTitle => 'Dezie ozi';

  @override
  String get editMessagePlaceholder => 'Dezie ozi gị...';

  @override
  String get save => 'Chekwaa';

  @override
  String get cannotSave => 'Enweghị ike ichekwa ya';

  @override
  String get messageEmptyError => 'Ozi agaghị abụ ihe efu.';

  @override
  String get speak => 'Kwuo okwu';

  @override
  String get reply => 'Za ozi';

  @override
  String get edit => 'Dezie';

  @override
  String get copy => 'Kopị';

  @override
  String get translating => 'Na-atụgharị...';

  @override
  String get unknownUser => 'Onye ọrụ amaghị';

  @override
  String get originalSender => 'Onye zitere ya na mbụ';

  @override
  String get checking => 'na-elele ya...';

  @override
  String get edited => '(edeziri)';

  @override
  String get gameCancelled => 'Akagbuola egwuregwu. Na-alaghachi na chat...';

  @override
  String get initializingContent => 'Na-akwadebe ihe egwuregwu...';

  @override
  String get yourTurn => 'Ọ bụ oge gị!';

  @override
  String waitingForPlayer(int index) {
    return 'Na-eche onye egwuregwu $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Tụgharịa gaa na $language:';
  }

  @override
  String get listening => 'Na-ege ntị...';

  @override
  String get analyzing => 'Na-enyocha ya...';

  @override
  String get correct => 'ỌZURU!';

  @override
  String get incorrect => 'ỌZỤGHỊ';

  @override
  String get pointsAdded => 'Akara +10';

  @override
  String get congratulations => 'EMEELA!';

  @override
  String get gameOver => 'EGWUREGWU AGWỤLA';

  @override
  String get itsADraw => 'Ọ BỤ NTALATA!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames MERIRI!';
  }

  @override
  String get player => 'Onye egwuregwu';

  @override
  String get backToChat => 'LAGHACHI NA CHAT';

  @override
  String get playAgain => 'GWUO ỌZỌ';

  @override
  String get microphonePermission => 'Ikike igwe okwu';

  @override
  String get micPermissionDetailed =>
      'Achọrọ ikike igwe okwu ka i nwee ike igwu egwuregwu olu. Biko gbanye ya na ntọala ngwaọrụ gị.';

  @override
  String get openSettings => 'Mepee ntọala';

  @override
  String get micPermissionRequired =>
      'Achọrọ ikike igwe okwu ka i nwee ike igwu egwuregwu olu.';

  @override
  String get speechNotEnabled =>
      'Agbanwughị olu ma ọ bụ na a na-ege ntị ugbu a.';

  @override
  String get micAlreadyActive => 'Igwe okwu agbanwụlarị.';

  @override
  String get speechInitFailed =>
      'Enweghị ike ịmalite nchọpụta olu ma ọ bụ na enyeghị ikike.';

  @override
  String get gameSessionEnded => 'Egwuregwu agwụla';

  @override
  String get gameSessionEndedDescription =>
      'Otu onye egwuregwu akagbuola ma ọ bụ mechie egwuregwu a.';

  @override
  String get findNewMatch => 'Chọta egwuregwu ọhụrụ';

  @override
  String get endGame => 'Mechie egwuregwu?';

  @override
  String get endGameConfirm => 'Ị doro anya na ị chọrọ ịkagbu egwuregwu a?';

  @override
  String get keepPlaying => 'Gaa n\'ihu n\'egwuregwu';

  @override
  String get cancelGame => 'Kagbuo egwuregwu';

  @override
  String playerLeftGame(String name) {
    return '$name apụọla n\'egwuregwu.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Ajụjụ nke $count n\'ime 10';
  }

  @override
  String get globalMatchmakingTitle => 'Nchọpụta egwuregwu ụwa';

  @override
  String get opponentFound => 'Achọtala onye mmegide!';

  @override
  String get challengeReceived => 'Anabatara ihe ịma aka!';

  @override
  String get waitingForResponse => 'Na-eche nzaghachi...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Na-eche $name ka ọ nabata...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name na-eche gị...';
  }

  @override
  String get you => 'Gị';

  @override
  String get opponent => 'Onye mmegide';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Na-achọ ndị egwuregwu $strength\nn\'asụsụ $language...';
  }

  @override
  String get indexRequiredError =>
      'Achọrọ \'Index\'. Biko lelee ngwaọrụ gị maka njikọ.';

  @override
  String get connectionIssueRetrying => 'Nsogbu njikọ. Na-anwale ọzọ...';

  @override
  String invitationSentTo(String name) {
    return 'Ezitere akwụkwọ ịkpọ òkù na $name!';
  }

  @override
  String get failedToSendInvitation => 'Aka gị eziteghị akwụkwọ ịkpọ òkù.';

  @override
  String get matchAccepted => 'ANABATARA EGWUREGWU A!';

  @override
  String get preparingGame => 'Na-akwadebe egwuregwu...';

  @override
  String get tapProfileToInvite => 'Kpatụ profaịlụ na web ka ị kpọọ ha òkù.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Isiokwu: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Ị chefuru password gị?';

  @override
  String get forgotPasswordDescription =>
      'Atụla ụjọ! Tinye email gị n\'okpuru ka i nweta njikọ maka ịtọgharị password gị.';

  @override
  String get sendResetLink => 'ZIGA NJIKỌ ỊTỌGHARỊ';

  @override
  String get backToLogin => '‹ Laghachi na Login';

  @override
  String get userProfileTitle => 'Profaịlụ onye ọrụ';

  @override
  String get about => 'Gbasara';

  @override
  String get noBioYet => 'Onye ọrụ a edebeghị akụkọ ndụ ya.';

  @override
  String get loading => 'Na-ebubata...';

  @override
  String get dismiss => 'Wepụ ya';

  @override
  String get selectLanguageForContent => 'Họrọ asụsụ maka imepụta nkuzi.';

  @override
  String get setLanguageLevelPrompt =>
      'Biko buru ụzọ detuo ọkwa asụsụ gị na profaịlụ gị.';

  @override
  String get generatingQuestions => 'Na-emepụta ajụjụ ọhụrụ...';

  @override
  String get noQuestionsYet => 'Enweghị ajụjụ ugbu a';

  @override
  String get noQuestionsFoundDescription =>
      'Anyị ahụghị ajụjụ ọ bụla maka ọkwa gị ugbu a. Kpatụ n\'okpuru ka ị mepụta ihe ọhụrụ!';

  @override
  String get generateContent => 'MEPỤTA NKUZI';

  @override
  String questionProgress(int index, int total) {
    return 'AJỤJỤ $index N\'IME $total';
  }

  @override
  String get continueLabel => 'GAA N\'IHU';

  @override
  String get checkAnswer => 'LELEE AMSA';

  @override
  String get gotItLabel => 'AGHỌTALA M';

  @override
  String correctAnswerLabel(String answer) {
    return 'Amsa ziri ezi: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Anyị chekwara ebe ị kwụsịrị na $lesson. Ị chọrọ ịga n\'ihu ka ọ bụ ịmalite na mbụ?';
  }

  @override
  String get continueQuiz => 'GAA N\'IHU NA QUIZ';

  @override
  String get startOver => 'MALITE NA MBỤ';

  @override
  String get levelUpSuccess => 'Ị ka melite ikike gị ugbu a!';

  @override
  String get accuracy => 'OZI ZIRI EZI';

  @override
  String get points => 'AKARA';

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
