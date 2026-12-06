// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Zulu (`zu`).
class AppLocalizationsZu extends AppLocalizations {
  AppLocalizationsZu([String locale = 'zu']) : super(locale);

  @override
  String get welcomeBack => 'Wamukelekile Futhi!';

  @override
  String get loginToContinue => 'Ngena ukuze uqhubeke nohambo lwakho.';

  @override
  String get emailLabel => 'I-imeyili';

  @override
  String get passwordLabel => 'Iphasiwedi';

  @override
  String get loginButton => 'NGENA';

  @override
  String get forgotPassword => 'Ukhohlwe Iphasiwedi?';

  @override
  String get dontHaveAccount => 'Awunayo i-akhawunti?';

  @override
  String get signUp => 'Bhalisa';

  @override
  String get selectLanguage => 'Khetha Ulimi';

  @override
  String get continueWith => 'NOMA UQHUBEKE NGE-';

  @override
  String get selectLanguageLevel => 'Khetha Izinga Lakho Lolimi';

  @override
  String get freeUserLevelLock =>
      'Abasebenzisi bamahhala bavalelwe ezingeni labasaqalayo. Thuthukela ku-Premium ukuze uthole ubunzima obuphakeme!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Thuthukela ku-Premium';

  @override
  String get cancel => 'Khansela';

  @override
  String get upgrade => 'Thuthukisa';

  @override
  String get resumeLessons => 'Qhubeka Nezifundo';

  @override
  String get resumeLessonsSubtitle =>
      'Qhubeka lapho ugcine khona ezifundweni zakho uwedwa.';

  @override
  String get deactivateTopic => 'Vimbela Isihloko';

  @override
  String get deactivateTopicSubtitle =>
      'Misa intuthuko yakho bese ususa lokhu esifundweni esisebenzayo.';

  @override
  String get areYouSure => 'Uqinisekile?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Lokhu kuzosusa \'$topic\' ohlwini lwakho lwezifundo ezisebenzayo. Ungaphinda usivule noma nini.';
  }

  @override
  String get deactivate => 'Vimbela';

  @override
  String topicDeactivated(String topic) {
    return '$topic ivimbelwe';
  }

  @override
  String get maybeLater => 'Mhlawumbe Kamuva';

  @override
  String get startLearning => 'Qala Ukufunda';

  @override
  String get chooseExperience =>
      'Khetha uhlobo lokufunda olufanelana nemigomo yakho kakhulu.';

  @override
  String get soloJourney => 'Uhambo Lwedwa';

  @override
  String get soloJourneySubtitle => 'Funda izisekelo ngesivinini sakho.';

  @override
  String get groupChallenge => 'Inselelo Yeqembu';

  @override
  String get groupChallengeSubtitle =>
      'Bambisana futhi uqhudelane nabanye abafundi.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic yengeziwe esifundweni seqembu!';
  }

  @override
  String get fullImmersion => 'Ukufunda Okuphelele';

  @override
  String get fullImmersionSubtitle =>
      'Indlela ephumelela kakhulu. Ihlanganisa uwedwa + neqembu.';

  @override
  String get notNow => 'Hhayi Manje';

  @override
  String get recommended => 'Kunconywayo';

  @override
  String get missedTopics => 'Izihloko Oziphuthile';

  @override
  String get missedMessages => 'Imilayezo Oyiphuthile';

  @override
  String get newTopic => 'ISIHLOKO ESISHA';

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
  String get noLearningTopics => 'Azikho izihloko zokufunda ezikhona.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Wamukelekile Futhi,';

  @override
  String get upgradeNow => 'Thuthukisa Manje';

  @override
  String get freeUserTopicLimit =>
      'Abasebenzisi bamahhala bangasebenzisa izihloko ezizenzakalelayo kuphela. Thuthukisa ukuze uzenzele ezakho izihloko zokufunda!';

  @override
  String get profileTitle => 'Iphrofayili';

  @override
  String get userNotFound => 'Iphrofayili yomsebenzisi ayitholakali.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% ekuya ezingeni elilandelayo';
  }

  @override
  String get strength => 'Amandla';

  @override
  String get learning => 'Ukufunda';

  @override
  String get noLanguagesSelected => 'Alukho ulimi olukhethiwe';

  @override
  String get signOut => 'Phuma';

  @override
  String get signingOut => 'Uyaphuma...';

  @override
  String get bio => 'I-Bio';

  @override
  String get bioPlaceholder => 'Tshela umphakathi ngawe...';

  @override
  String get editBio => 'Hlela i-Bio';

  @override
  String get saveBio => 'Gcina i-Bio';

  @override
  String get bioLimitError =>
      'Ingxenye \'Mayelana\' akufanele yeqe izinhlamvu eziyi-150';

  @override
  String get bioUpdateSuccess => 'I-Bio ibuyekezwe ngempumelelo';

  @override
  String get profilePictureUpdateSuccess =>
      'Isithombe sephrofayili sibuyekeziwe!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Yehlulekile ukubuyekeza isithombe: $error';
  }

  @override
  String get location => 'Indawo';

  @override
  String get noLocationSet => 'Ayikho indawo ebekiwe';

  @override
  String get locationMatchmakingPrompt =>
      'Beka indawo yakho ukuze uvele ekufuneni abalingani';

  @override
  String locationUpdateSuccess(String country) {
    return 'Indawo ibuyekezwe yaba yi-$country';
  }

  @override
  String get locationGpsError =>
      'Ayikwazanga ukuthola indawo. Sicela uhlole izilungiselelo zakho ze-GPS.';

  @override
  String get settingsTitle => 'Izilungiselelo';

  @override
  String get themeMode => 'Imodi Yetimu';

  @override
  String get lightTheme => 'Itimu ekhanyayo';

  @override
  String get darkTheme => 'Itimu emnyama';

  @override
  String get languageLevel => 'Izinga Lolimi';

  @override
  String get notSet => 'Akubekiwe';

  @override
  String get editLearningLanguages => 'Hlela Izilimi Ozifundayo';

  @override
  String get noLanguagesSelectedYet => 'Azikho izilimi ezikhethiwe okwamanje.';

  @override
  String get dailyReminders => 'Izikhumbuzi Zokufunda Zansuku zonke';

  @override
  String get dailyRemindersSubtitle =>
      'Thola imisho yokuzijwayeza yansuku zonke yezihloko zakho';

  @override
  String get dailyRemindersEnabled => 'Izikhumbuzi zansuku zonke zivuliwe';

  @override
  String get dailyRemindersDisabled => 'Izikhumbuzi zansuku zonke zivaliwe';

  @override
  String get locationDiscoverability => 'Ukutholakala Kwendawo';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Vumela abanye babone indawo yakho ku-Match Web';

  @override
  String get locationDiscoverabilityEnabled => 'Ukutholakala kwendawo kuvuliwe';

  @override
  String get locationDiscoverabilityDisabled =>
      'Ukutholakala kwendawo kuvaliwe';

  @override
  String get deactivateAccount => 'Vimbela I-akhawunti';

  @override
  String get deactivateAccountConfirm =>
      'Uqinisekile? Lesi sinyathelo singunaphakade futhi ngeke ukwazi ukungena ku-akhawunti yakho futhi.';

  @override
  String get deactivatingAccount => 'I-akhawunti iyavinjelwa...';

  @override
  String deactivateAccountError(String error) {
    return 'Yehlulekile ukuvimbela: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Amazinga aphezulu avaliwe. Thuthukela ku-Premium ukuze ushintshe ubunzima bakho!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Izinga lolimi libuyekezwe laba ngu-$strength';
  }

  @override
  String get myGroups => 'Amaqoqo Ami';

  @override
  String get joinGroup => 'Joyina Iqoqo';

  @override
  String get join => 'Joyina';

  @override
  String get enterGroupCode => 'Faka Ikhodi Yeqoqo';

  @override
  String get joinGroupSuccess => 'Ujoyine iqoqo ngempumelelo!';

  @override
  String get noGroupsJoined =>
      'Awukho kunoma yiliphi iqoqo okwamanje.\nDala elilodwa ukuze uqalise!';

  @override
  String get newGroup => 'IQOQO ELISHA';

  @override
  String pendingInvitations(int count) {
    return 'Izimemo Ezisamelele ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Ulimi: $language';
  }

  @override
  String get decline => 'Yala';

  @override
  String get accept => 'Yamukela';

  @override
  String get joinedGroupSuccess => 'Ujoyine iqoqo ngempumelelo!';

  @override
  String inviteToGroup(String groupName) {
    return 'Memela ku-$groupName';
  }

  @override
  String get searchByPlaceholder => 'Sesha ngegama noma nge-imeyili...';

  @override
  String get typeToFindUsers => 'Bhala ukuze uthole abasebenzisi';

  @override
  String get noUsersMatched => 'Abekho abasebenzisi abafana nosesho lwakho';

  @override
  String get invite => 'Mema';

  @override
  String invitationSent(String displayName) {
    return 'Isimemo sithunyelwe ku-$displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Amalungu e-$groupName';
  }

  @override
  String get creator => 'Umdali';

  @override
  String get member => 'Ilungu';

  @override
  String get removeMember => 'Susa Ilungu?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Uqinisekile ukuba ufuna ukususa $displayName kuleli qoqo?';
  }

  @override
  String get remove => 'Susa';

  @override
  String memberRemoved(String displayName) {
    return '$displayName ususiwe.';
  }

  @override
  String get leaveGroup => 'Shaya Iqoqo?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Uqinisekile ukuba ufuna ukushiya \"$groupName\"?';
  }

  @override
  String get leave => 'Shiya';

  @override
  String get leftGroupSuccess => 'Ushiye iqoqo.';

  @override
  String get deleteGroup => 'Susa Iqoqo?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Uqinisekile ukuba ufuna ukususa unaphakade \"$groupName\"? Lesi sinyathelo ngeke sihoxiswe.';
  }

  @override
  String get delete => 'Susa';

  @override
  String get deleteGroupSuccess => 'Iqoqo lisusiwe ngempumelelo.';

  @override
  String groupCodeLabel(String code) {
    return 'Ikhodi: $code';
  }

  @override
  String get codeCopied => 'Ikhodi ikopishelwe ebhodini!';

  @override
  String get manageMembers => 'Phatha Amalungu';

  @override
  String get deleteGroupMenu => 'Susa Iqoqo';

  @override
  String get leaveGroupMenu => 'Shiya Iqoqo';

  @override
  String memberCount(int count, int max) {
    return 'Amalungu $count/$max';
  }

  @override
  String get freeUserGroupLimit =>
      'Abasebenzisi bamahhala bangadala iqoqo elilodwa kuphela. Thuthukisa ukuze udale amaqoqo angenamkhawulo!';

  @override
  String get createGroup => 'Dala Iqoqo Elisha';

  @override
  String get groupNamePlaceholder => 'Igama Leqoqo isib., Iqoqo lesiZulu';

  @override
  String get selectLanguagePlaceholder => 'Khetha Ulimi';

  @override
  String get groupCreateSuccess => 'Iqoqo lidaliwe ngempumelelo!';

  @override
  String get pleaseSelectLanguage => 'Sicela ukhethe ulimi.';

  @override
  String get groupNameSuffixError =>
      'Igama kufanele ligcine ngokuthi \' Group\' (isib., \'Spanish Group\').';

  @override
  String get languageMismatchError => 'Igama alihambelani nolimi olusekelwayo';

  @override
  String get groupNamePrefixError =>
      'Igama kufanele liqale ngolimi olusekelwayo (isib., \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Joyina i-LinguaLeap';

  @override
  String get joinSubtitle => 'Dala i-akhawunti ukuze uqalise uhambo lwakho.';

  @override
  String get fullNamePlaceholder => 'Igama Eliphelele / Igama Lomsebenzisi';

  @override
  String get usernameRequired => 'Igama lomsebenzisi liyadingeka';

  @override
  String get usernameTaken => 'Igama lomsebenzisi selivele likhona';

  @override
  String get emailRequired => 'I-imeyili iyadingeka';

  @override
  String get invalidEmail => 'Ikheli le-imeyili elingasebenzi';

  @override
  String get emailExists => 'I-imeyili isivele ikhona';

  @override
  String get passwordRequired => 'Iphasiwedi iyadingeka';

  @override
  String get passwordMinLength =>
      'Iphasiwedi kufanele okungenani ibe nezinhlamvu eziyisi-6';

  @override
  String get passwordsDoNotMatch => 'Amaphasiwedi awafani';

  @override
  String get registrationSuccessMessage =>
      'Halala! Ubhalise ngempumelelo.\nChofoza u-Ok ukuze uqhubeke';

  @override
  String get createAccountButton => 'DALA I-AKHAWUNTI';

  @override
  String get joinWith => 'Joyina nge-';

  @override
  String get alreadyHaveAccount => 'Usunayo i-akhawunti? ';

  @override
  String get logIn => 'Ngena';

  @override
  String get errorTitle => 'Iphutha';

  @override
  String get messageTitle => 'Umlayezo';

  @override
  String get opponentDeclined =>
      'Omelene nawe wenqabile ukudlala okwamanje. Phinda uzame kamuva.';

  @override
  String get globalMatchInvite => 'Isimemo Somdlalo Somhlaba!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName ukuphonsela inselelo yomdlalo we-$strength ku-\"$topic\" ngesi-$language!';
  }

  @override
  String get acceptChallenge => 'Yamukela Inselelo';

  @override
  String get globalMatchAwaiting => 'Umdlalo Somhlaba Usamelele';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Dlala nomuntu osezingeni lakho ngesi-$language.';
  }

  @override
  String get voiceGameReady => 'Umdlalo Wezwi Usulungile!';

  @override
  String get voiceGameReadySubtitle =>
      'Amalungu eqembu lakho aqale umdlalo. Ngena manje ukuze uthole amaphuzu!';

  @override
  String get joinMatch => 'Joyina Umdlalo';

  @override
  String get friendlyMatchAwaiting => 'Umdlalo Wobungane Usamelele';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Thola amaphuzu +10 ngomusho ngamunye olungile.';

  @override
  String get startingGame => 'Umdlalo uyaqala...';

  @override
  String get startGameDialogDescription =>
      'Khetha isihloko, isifundo, bese ukhetha ukuthi ufuna ukudlala nobani eqenjini lakho.';

  @override
  String get topicLabel => 'Isihloko';

  @override
  String get lessonLabel => 'Isifundo';

  @override
  String get selectDifficulty => 'Khetha ubunzima';

  @override
  String get selectFriendlyPlayers => 'Khetha Abadlali Bobungane (2-5)';

  @override
  String get liveInChat => 'Ukhona ku-Chat';

  @override
  String get away => 'Akekho';

  @override
  String get findMatch => 'FUNA UMDLALO';

  @override
  String get friendly => 'WOBUNGANE';

  @override
  String get errorSelectTopicStrength => 'Sicela ukhethe isihloko namandla.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Sicela ukhethe isihloko, isifundo, namandla.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Khetha okungenani abadlali abayi-2 ukuze uqalise.';

  @override
  String get voiceGameRulesTitle => 'Imithetho Yomdlalo Wezwi';

  @override
  String get voiceGameRulesDescription =>
      'Sicela ubuyekeze imithetho yomdlalo nemininingwane yamaphuzu ngezansi.';

  @override
  String get gotIt => 'Ngizwile!';

  @override
  String get findMatchRuleTitle => 'Funa Umdlalo';

  @override
  String get findMatchRuleDescription =>
      'Phonsela inselelo abalingani abangahleliwe emhlabeni jikelele abasezingeni lakho elifanayo nabafunda isihloko esifanayo.';

  @override
  String get friendlyRuleTitle => 'Wobungane';

  @override
  String get friendlyRuleDescription =>
      'Dlala ngokuqondile namalungu akhethiwe eqembu lakho lamanje.';

  @override
  String get scoringRuleTitle => 'Amaphuzu';

  @override
  String get scoringRuleDescription =>
      'Thola amaphuzu +10 ngakho konke ukufana kwe-phonetic okulungile noma ukuhumusha okunembile okuqinisekiswe yi-AI.';

  @override
  String get turnsRuleTitle => 'Amathuba';

  @override
  String get turnsRuleDescription =>
      'Abadlali bashintshana ngokukhuluma. Rekhoda izwi lakho usebenzisa imakrofoni ukuze kuqinisekiswe ngaleso sikhathi.';

  @override
  String get prerequisiteRuleTitle => 'Imfuneko';

  @override
  String get prerequisiteRuleDescription =>
      'Sincoma ukuthi uqedele izifundo \'zendawo yokufunda\' yesihloko ngaphambi kokudlala ukuze uqiniseke ukuthi unolwazi lwamagama oludingekayo.';

  @override
  String get difficultyRuleTitle => 'Ubunzima';

  @override
  String get difficultyRuleDescription =>
      'Imibuzo yomdlalo isethwa ngokuzenzakalelayo ngokusekelwe Kumandla akho Lolimi lwamanje (Osaqala, Ophakathi, noma Ingcweti).';

  @override
  String get fairplayRuleTitle => 'Ukudlala Ngokulunga';

  @override
  String get fairplayRuleDescription =>
      'Ukuze umdlalo ube mnandi futhi usebenze, gwema ukusebenzisa amathuluzi okuhumusha angaphandle noma izichazamazwi ngenkathi udlala.';

  @override
  String get cancellationRuleTitle => 'Ukukhansela';

  @override
  String get cancellationRuleDescription =>
      'Ungazala noma ukhansela izimemo zomdlalo noma nini. Ukukhansela iseshini esebenzayo kuqeda umdlalo kubo bonke abadlali.';

  @override
  String get chatTitle => 'I-Chat';

  @override
  String get liveNow => 'Bakhona Manje:';

  @override
  String get severalTyping => 'Abantu abaningana babhala...';

  @override
  String oneTyping(String name) {
    return '$name uyabhala...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 no-$name2 bayabhala...';
  }

  @override
  String get typeMessagePlaceholder => 'Bhala umlayezo...';

  @override
  String replyingTo(String name) {
    return 'Uphendula ku-$name';
  }

  @override
  String get translationInstruction =>
      'thinta i-chat kanye ukuze ubone ukuhumusha. \nthinta kabili ukuze uvale ukuhumusha';

  @override
  String get editMessageTitle => 'Hlela Umlayezo';

  @override
  String get editMessagePlaceholder => 'Hlela umlayezo wakho...';

  @override
  String get save => 'Gcina';

  @override
  String get cannotSave => 'Ayikwazi Ukugcina';

  @override
  String get messageEmptyError => 'Umlayezo akufanele ube nalutho.';

  @override
  String get speak => 'Khuluma';

  @override
  String get reply => 'Phendula';

  @override
  String get edit => 'Hlela';

  @override
  String get copy => 'Kopisha';

  @override
  String get translating => 'Iyahumusha...';

  @override
  String get unknownUser => 'Umsebenzisi Angaziwa';

  @override
  String get originalSender => 'Omthumele Kuqala';

  @override
  String get checking => 'iyahlola...';

  @override
  String get edited => '(ihleliwe)';

  @override
  String get gameCancelled => 'Umdlalo Ukhanseliwe. Ubuyela ku-chat...';

  @override
  String get initializingContent => 'Iqalisa okuqukethwe komdlalo...';

  @override
  String get yourTurn => 'Ithuba Lakho!';

  @override
  String waitingForPlayer(int index) {
    return 'Kulindwe Umdlali $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Humushela kusi-$language:';
  }

  @override
  String get listening => 'Iyalalela...';

  @override
  String get analyzing => 'Iyahlaziya...';

  @override
  String get correct => 'KULUNGILE!';

  @override
  String get incorrect => 'AKULUNGILE';

  @override
  String get pointsAdded => 'Amaphuzu +10';

  @override
  String get congratulations => 'SIYAKUHALALISELA!';

  @override
  String get gameOver => 'UMDLALO UPHELILE';

  @override
  String get itsADraw => 'KULINGENE!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames UWINE!';
  }

  @override
  String get player => 'Umdlali';

  @override
  String get backToChat => 'BUYELA KU-CHAT';

  @override
  String get playAgain => 'DLALA FUTHI';

  @override
  String get microphonePermission => 'Imvume Yemakrofoni';

  @override
  String get micPermissionDetailed =>
      'Imvume yemakrofoni iyadingeka ukuze udlale umdlalo wezwi. Sicela uyivule kuzilungiselelo dzedivayisi yakho.';

  @override
  String get openSettings => 'Vula Izilungiselelo';

  @override
  String get micPermissionRequired =>
      'Imvume yemakrofoni iyadingeka ukuze udlale umdlalo wezwi.';

  @override
  String get speechNotEnabled => 'Inkulumo ayivuliwe noma isalalele.';

  @override
  String get micAlreadyActive => 'Imakrofoni isivele isebenza.';

  @override
  String get speechInitFailed =>
      'Ukuqaliswa kokuqashelwa kwenkulumo kwehlulekile noma akuzange kuvunyelwe.';

  @override
  String get gameSessionEnded => 'Iseshini Yomdlalo Iphelile';

  @override
  String get gameSessionEndedDescription =>
      'Le seshini yomdlalo ikhanseliwe noma ivalwe ngumdlali oyedwa.';

  @override
  String get findNewMatch => 'Funa Umdlalo Omusha';

  @override
  String get endGame => 'Qeda Umdlalo?';

  @override
  String get endGameConfirm =>
      'Uqinisekile ukuba ufuna ukukhansela lo mdlalo osebenzayo?';

  @override
  String get keepPlaying => 'Qhubeka Udle';

  @override
  String get cancelGame => 'Khansela Umdlalo';

  @override
  String playerLeftGame(String name) {
    return '$name ushiye umdlalo.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Umbuzo $count kwayi-10';
  }

  @override
  String get globalMatchmakingTitle => 'Ukuthungatha Umdlalo Somhlaba';

  @override
  String get opponentFound => 'Omelene Nawe Utholakele!';

  @override
  String get challengeReceived => 'Inselelo Itholakele!';

  @override
  String get waitingForResponse => 'Kulindwe Impendulo...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Kulindwe $name ukuthi amukele...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name ukulindile...';
  }

  @override
  String get you => 'Wena';

  @override
  String get opponent => 'Omelene nawe';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Funa abalingani be-$strength\ngesi-$language...';
  }

  @override
  String get indexRequiredError =>
      'I-Index iyadingeka. Sicela uhlole i-konsole yakho ukuze uthole isixhumanisi.';

  @override
  String get connectionIssueRetrying => 'Inkinga yokuxhumana. Iyazama futhi...';

  @override
  String invitationSentTo(String name) {
    return 'Isimemo sithunyelwe ku-$name!';
  }

  @override
  String get failedToSendInvitation => 'Yehlulekile ukuthumela isimemo.';

  @override
  String get matchAccepted => 'UMDLALO WAMUKELIWE!';

  @override
  String get preparingGame => 'Ilungisa umdlalo...';

  @override
  String get tapProfileToInvite => 'Thinta iphrofayili ku-web ukuze ummame.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Isihloko: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Ukhohlwe Iphasiwedi?';

  @override
  String get forgotPasswordDescription =>
      'Ungakhathazeki! Faka i-imeyili yakho ngezansi ukuze uthole isixhumanisi sokusetha kabusha iphasiwedi.';

  @override
  String get sendResetLink => 'THUMELA ISIXHUMANISI SOKUSETHA KABUSHA';

  @override
  String get backToLogin => '‹ Buyela Ekungeneni';

  @override
  String get userProfileTitle => 'Iphrofayili Yomsebenzisi';

  @override
  String get about => 'Mayelana';

  @override
  String get noBioYet => 'Lomsebenzisi akakabhali i-bio yakhe.';

  @override
  String get loading => 'Iyalayisha...';

  @override
  String get dismiss => 'Susa';

  @override
  String get selectLanguageForContent =>
      'Khetha ulimi ukuze udale okuqukethwe.';

  @override
  String get setLanguageLevelPrompt =>
      'Sicela uqale ngokubeka izinga lakho lolimi ephrofayilini yakho.';

  @override
  String get generatingQuestions => 'Idala imibuzo emisha...';

  @override
  String get noQuestionsYet => 'Ayikho Imibuzo Okwamanje';

  @override
  String get noQuestionsFoundDescription =>
      'Asikwazanga ukuthola imibuzo yezinga lakho lamanje. Chofoza ngezansi ukuze udale okuqukethwe okusha!';

  @override
  String get generateContent => 'DALA OKUQUKETHWE';

  @override
  String questionProgress(int index, int total) {
    return 'UMBUZO $index KWAYI-$total';
  }

  @override
  String get continueLabel => 'QHUBEKA';

  @override
  String get checkAnswer => 'HLOLE IMPENDULO';

  @override
  String get gotItLabel => 'NGIZWILE';

  @override
  String correctAnswerLabel(String answer) {
    return 'Impendulo efanele: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Sigcine intuthuko yakho ye-$lesson. Ungathanda ukuqhubeka noma uqale phansi?';
  }

  @override
  String get continueQuiz => 'QHUBEKA NOMBUZO';

  @override
  String get startOver => 'QALA PHANSI';

  @override
  String get levelUpSuccess => 'Usanda kukhuphula amakhono akho!';

  @override
  String get accuracy => 'UKUNEMBA';

  @override
  String get points => 'AMAPHUZU';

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
