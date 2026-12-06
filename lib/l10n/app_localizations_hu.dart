// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get welcomeBack => 'Üdvözöljük újra!';

  @override
  String get loginToContinue => 'Jelentkezzen be az utazás folytatásához.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Jelszó';

  @override
  String get loginButton => 'BEJELENTKEZÉS';

  @override
  String get forgotPassword => 'Elfelejtette a jelszavát?';

  @override
  String get dontHaveAccount => 'Nincs még fiókja?';

  @override
  String get signUp => 'Regisztráció';

  @override
  String get selectLanguage => 'Válasszon nyelvet';

  @override
  String get continueWith => 'VAGY FOLYTATÁS EZZEL:';

  @override
  String get selectLanguageLevel => 'Válassza ki a nyelvi szintjét';

  @override
  String get freeUserLevelLock =>
      'Az ingyenes felhasználók a Kezdő szintre vannak korlátozva. Frissítsen Prémiumra a nagyobb nehézségért!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Frissítés Prémiumra';

  @override
  String get cancel => 'Mégse';

  @override
  String get upgrade => 'Frissítés';

  @override
  String get resumeLessons => 'Leckék folytatása';

  @override
  String get resumeLessonsSubtitle =>
      'Folytassa pontosan ott, ahol a szóló leckéiben abbahagyta.';

  @override
  String get deactivateTopic => 'Téma deaktiválása';

  @override
  String get deactivateTopicSubtitle =>
      'Szüneteltesse a haladást, és távolítsa el ezt az aktív tanulmányok közül.';

  @override
  String get areYouSure => 'Biztos benne?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Ez eltávolítja a(z) \'$topic\' témát az aktív tanulmányi listájáról. Bármikor újraaktiválhatja.';
  }

  @override
  String get deactivate => 'Deaktiválás';

  @override
  String topicDeactivated(String topic) {
    return '$topic deaktiválva';
  }

  @override
  String get maybeLater => 'Talán később';

  @override
  String get startLearning => 'Tanulás megkezdése';

  @override
  String get chooseExperience =>
      'Válassza ki a céljainak leginkább megfelelő tanulási élményt.';

  @override
  String get soloJourney => 'Szóló utazás';

  @override
  String get soloJourneySubtitle =>
      'Sajátítsa el az alapokat a saját tempójában.';

  @override
  String get groupChallenge => 'Csoportos kihívás';

  @override
  String get groupChallengeSubtitle =>
      'Működjön együtt és versenyezzen más tanulókkal.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic hozzáadva a csoportos tanuláshoz!';
  }

  @override
  String get fullImmersion => 'Teljes elmélyülés';

  @override
  String get fullImmersionSubtitle =>
      'A leghatékonyabb módszer. Tartalmazza a szóló + csoportos tanulást.';

  @override
  String get notNow => 'Ne most';

  @override
  String get recommended => 'Ajánlott';

  @override
  String get missedTopics => 'Kihagyott témák';

  @override
  String get missedMessages => 'Kihagyott üzenetek';

  @override
  String get newTopic => 'ÚJ TÉMA';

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
  String get noLearningTopics => 'Nincsenek elérhető tanulási témák.';

  @override
  String get premium => 'PRÉMIUM';

  @override
  String get welcomeBackGreeting => 'Üdvözöljük újra,';

  @override
  String get upgradeNow => 'Frissítés most';

  @override
  String get freeUserTopicLimit =>
      'Az ingyenes felhasználók csak az alapértelmezett témákat használhatják. Frissítsen saját egyéni tanulási témák létrehozásához!';

  @override
  String get profileTitle => 'Profil';

  @override
  String get userNotFound => 'A felhasználói profil nem található.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% a következő szintig';
  }

  @override
  String get strength => 'Erősség';

  @override
  String get learning => 'Tanulás';

  @override
  String get noLanguagesSelected => 'Nincs kiválasztott nyelv';

  @override
  String get signOut => 'Kijelentkezés';

  @override
  String get signingOut => 'Kijelentkezés...';

  @override
  String get bio => 'Bemutatkozás';

  @override
  String get bioPlaceholder => 'Meséljen magáról a közösségnek...';

  @override
  String get editBio => 'Bemutatkozás szerkesztése';

  @override
  String get saveBio => 'Bemutatkozás mentése';

  @override
  String get bioLimitError =>
      'A bemutatkozás nem haladhatja meg a 150 karaktert';

  @override
  String get bioUpdateSuccess => 'A bemutatkozás sikeresen frissítve';

  @override
  String get profilePictureUpdateSuccess => 'A profilkép frissítve!';

  @override
  String profilePictureUpdateError(String error) {
    return 'A kép frissítése sikertelen: $error';
  }

  @override
  String get location => 'Helyszín';

  @override
  String get noLocationSet => 'Nincs megadva helyszín';

  @override
  String get locationMatchmakingPrompt =>
      'Adja meg a helyszínt, hogy megjelenjen a párosításban';

  @override
  String locationUpdateSuccess(String country) {
    return 'Helyszín frissítve: $country';
  }

  @override
  String get locationGpsError =>
      'A helyszín nem határozható meg. Ellenőrizze a GPS beállításokat.';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get themeMode => 'Téma mód';

  @override
  String get lightTheme => 'Világos téma';

  @override
  String get darkTheme => 'Sötét téma';

  @override
  String get languageLevel => 'Nyelvi szint';

  @override
  String get notSet => 'Nincs beállítva';

  @override
  String get editLearningLanguages => 'Tanult nyelvek szerkesztése';

  @override
  String get noLanguagesSelectedYet => 'Még nincs kiválasztott nyelv.';

  @override
  String get dailyReminders => 'Napi tanulási emlékeztetők';

  @override
  String get dailyRemindersSubtitle => 'Napi gyakorló mondatok a témáihoz';

  @override
  String get dailyRemindersEnabled => 'Napi emlékeztetők engedélyezve';

  @override
  String get dailyRemindersDisabled => 'Napi emlékeztetők letiltva';

  @override
  String get locationDiscoverability => 'Helyszín láthatósága';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Engedélyezze másoknak, hogy lássák a helyszínét a Match Webben';

  @override
  String get locationDiscoverabilityEnabled =>
      'Helyszín láthatósága engedélyezve';

  @override
  String get locationDiscoverabilityDisabled => 'Helyszín láthatósága letiltva';

  @override
  String get deactivateAccount => 'Fiók deaktiválása';

  @override
  String get deactivateAccountConfirm =>
      'Biztos benne? Ez a művelet végleges, és nem fog tudni újra bejelentkezni a fiókjába.';

  @override
  String get deactivatingAccount => 'Fiók deaktiválása...';

  @override
  String deactivateAccountError(String error) {
    return 'A deaktiválás sikertelen: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'A magasabb szintek zárolva vannak. Frissítsen Prémiumra a nehézség megváltoztatásához!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Nyelvi szint frissítve: $strength';
  }

  @override
  String get myGroups => 'Csoportjaim';

  @override
  String get joinGroup => 'Csatlakozás egy csoporthoz';

  @override
  String get join => 'Csatlakozás';

  @override
  String get enterGroupCode => 'Adja meg a csoportkódot';

  @override
  String get joinGroupSuccess => 'Sikeresen csatlakozott a csoporthoz!';

  @override
  String get noGroupsJoined =>
      'Még nem csatlakozott egyetlen csoporthoz sem.\nHozzon létre egyet a kezdéshez!';

  @override
  String get newGroup => 'ÚJ CSOPORT';

  @override
  String pendingInvitations(int count) {
    return 'Függőben lévő meghívók ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Nyelv: $language';
  }

  @override
  String get decline => 'Elutasítás';

  @override
  String get accept => 'Elfogadás';

  @override
  String get joinedGroupSuccess => 'Sikeresen csatlakozott a csoporthoz!';

  @override
  String inviteToGroup(String groupName) {
    return 'Meghívás a(z) $groupName csoportba';
  }

  @override
  String get searchByPlaceholder => 'Keresés név vagy e-mail alapján...';

  @override
  String get typeToFindUsers => 'Gépeljen a felhasználók kereséséhez';

  @override
  String get noUsersMatched => 'Nincsenek a keresésnek megfelelő felhasználók';

  @override
  String get invite => 'Meghívás';

  @override
  String invitationSent(String displayName) {
    return 'Meghívó elküldve $displayName részére!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'A(z) $groupName tagjai';
  }

  @override
  String get creator => 'Létrehozó';

  @override
  String get member => 'Tag';

  @override
  String get removeMember => 'Tag eltávolítása?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Biztosan el akarja távolítani $displayName felhasználót ebből a csoportból?';
  }

  @override
  String get remove => 'Eltávolítás';

  @override
  String memberRemoved(String displayName) {
    return '$displayName eltávolítva.';
  }

  @override
  String get leaveGroup => 'Kilépés a csoportból?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Biztosan ki akar lépni a(z) \"$groupName\" csoportból?';
  }

  @override
  String get leave => 'Kilépés';

  @override
  String get leftGroupSuccess => 'Kilépett a csoportból.';

  @override
  String get deleteGroup => 'Csoport törlése?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Biztosan véglegesen törölni akarja a(z) \"$groupName\" csoportot? Ez a művelet nem vonható vissza.';
  }

  @override
  String get delete => 'Törlés';

  @override
  String get deleteGroupSuccess => 'A csoport sikeresen törölve.';

  @override
  String groupCodeLabel(String code) {
    return 'Kód: $code';
  }

  @override
  String get codeCopied => 'Kód a vágólapra másolva!';

  @override
  String get manageMembers => 'Tagok kezelése';

  @override
  String get deleteGroupMenu => 'Csoport törlése';

  @override
  String get leaveGroupMenu => 'Kilépés a csoportból';

  @override
  String memberCount(int count, int max) {
    return '$count/$max tag';
  }

  @override
  String get freeUserGroupLimit =>
      'Az ingyenes felhasználók csak egy csoportot hozhatnak létre. Frissítsen korlátlan számú csoport létrehozásához!';

  @override
  String get createGroup => 'Új csoport létrehozása';

  @override
  String get groupNamePlaceholder => 'Csoport neve pl. Spanyol csoport';

  @override
  String get selectLanguagePlaceholder => 'Válasszon nyelvet';

  @override
  String get groupCreateSuccess => 'Csoport sikeresen létrehozva!';

  @override
  String get pleaseSelectLanguage => 'Kérjük, válasszon egy nyelvet.';

  @override
  String get groupNameSuffixError =>
      'A névnek a \' Group\' szóra kell végződnie (pl. \'Spanish Group\').';

  @override
  String get languageMismatchError => 'A név nem egyezik a támogatott nyelvvel';

  @override
  String get groupNamePrefixError =>
      'A névnek a támogatott nyelvvel kell kezdődnie (pl. \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Csatlakozás a LinguaLeap-hez';

  @override
  String get joinSubtitle => 'Hozzon létre egy fiókot az utazás megkezdéséhez.';

  @override
  String get fullNamePlaceholder => 'Teljes név / Felhasználónév';

  @override
  String get usernameRequired => 'Felhasználónév kötelező';

  @override
  String get usernameTaken => 'A felhasználónév már foglalt';

  @override
  String get emailRequired => 'E-mail kötelező';

  @override
  String get invalidEmail => 'Érvénytelen e-mail cím';

  @override
  String get emailExists => 'Az e-mail cím már létezik';

  @override
  String get passwordRequired => 'Jelszó kötelező';

  @override
  String get passwordMinLength =>
      'A jelszónak legalább 6 karakterből kell állnia';

  @override
  String get passwordsDoNotMatch => 'A jelszavak nem egyeznek';

  @override
  String get registrationSuccessMessage =>
      'Gratulálunk! Sikeresen regisztrált.\nKattintson az Ok gombra a folytatáshoz';

  @override
  String get createAccountButton => 'FIÓK LÉTREHOZÁSA';

  @override
  String get joinWith => 'Csatlakozás ezzel:';

  @override
  String get alreadyHaveAccount => 'Van már fiókja? ';

  @override
  String get logIn => 'Bejelentkezés';

  @override
  String get errorTitle => 'Hiba';

  @override
  String get messageTitle => 'Üzenet';

  @override
  String get opponentDeclined =>
      'Az ellenfél elutasította a párosítást. Próbálja meg később.';

  @override
  String get globalMatchInvite => 'Globális párosítási meghívás!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName kihívta Önt egy $strength mérkőzésre a(z) $language nyelven, \"$topic\" témában!';
  }

  @override
  String get acceptChallenge => 'Kihívás elfogadása';

  @override
  String get globalMatchAwaiting => 'Globális mérkőzés várakozik';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Játsszon valakivel a szintjén a(z) $language nyelven.';
  }

  @override
  String get voiceGameReady => 'Hangalapú játék kész!';

  @override
  String get voiceGameReadySubtitle =>
      'A csoporttagjai mérkőzést indítottak. Lépjen be most, hogy pontokat szerezzen!';

  @override
  String get joinMatch => 'Csatlakozás a mérkőzéshez';

  @override
  String get friendlyMatchAwaiting => 'Baráti mérkőzés várakozik';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Szerezzen +10 pontot minden helyes mondatért.';

  @override
  String get startingGame => 'Játék indítása...';

  @override
  String get startGameDialogDescription =>
      'Válasszon témát, leckét, és válassza ki a csoportjából, kivel szeretne játszani.';

  @override
  String get topicLabel => 'Téma';

  @override
  String get lessonLabel => 'Lecke';

  @override
  String get selectDifficulty => 'Válasszon nehézséget';

  @override
  String get selectFriendlyPlayers => 'Válasszon baráti játékosokat (2-5)';

  @override
  String get liveInChat => 'Élőben a chaten';

  @override
  String get away => 'Távollét';

  @override
  String get findMatch => 'MÉRKŐZÉS KERESÉSE';

  @override
  String get friendly => 'BARÁTI';

  @override
  String get errorSelectTopicStrength => 'Kérjük, válasszon témát és szintet.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Kérjük, válasszon témát, leckét és szintet.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Válasszon legalább 2 játékost a kezdéshez.';

  @override
  String get voiceGameRulesTitle => 'Hangalapú játék szabályai';

  @override
  String get voiceGameRulesDescription =>
      'Kérjük, olvassa el a játékszabályokat és a pontozási részleteket alább.';

  @override
  String get gotIt => 'Értem!';

  @override
  String get findMatchRuleTitle => 'Mérkőzés keresése';

  @override
  String get findMatchRuleDescription =>
      'Hívjon ki véletlenszerű ellenfeleket világszerte, akik az Ön szintjén vannak, és ugyanazt a témát tanulják.';

  @override
  String get friendlyRuleTitle => 'Baráti';

  @override
  String get friendlyRuleDescription =>
      'Játsszon közvetlenül a jelenlegi csoportjának kiválasztott tagjaival.';

  @override
  String get scoringRuleTitle => 'Pontozás';

  @override
  String get scoringRuleDescription =>
      'Szerezzen +10 pontot minden helyes fonetikus egyezésért vagy pontos fordításért, amelyet az AI érvényesített.';

  @override
  String get turnsRuleTitle => 'Körök';

  @override
  String get turnsRuleDescription =>
      'A játékosok felváltva beszélnek. Rögzítse hangját a mikrofonnal a valós idejű érvényesítéshez.';

  @override
  String get prerequisiteRuleTitle => 'Előfeltétel';

  @override
  String get prerequisiteRuleDescription =>
      'Javasoljuk, hogy a játék előtt fejezze be a téma \"Tanulási útvonal\" leckéit.';

  @override
  String get difficultyRuleTitle => 'Nehézség';

  @override
  String get difficultyRuleDescription =>
      'A játékfeladatok automatikusan az aktuális nyelvi szintje (Kezdő, Középhaladó vagy Profi) alapján kerülnek beállításra.';

  @override
  String get fairplayRuleTitle => 'Tisztességes játék';

  @override
  String get fairplayRuleDescription =>
      'A játék élvezetessége és hatékonysága érdekében kerülje a külső fordítóeszközök vagy szótárak használatát játék közben.';

  @override
  String get cancellationRuleTitle => 'Lemondás';

  @override
  String get cancellationRuleDescription =>
      'Bármikor elutasítheti vagy lemondhatja a mérkőzésmeghívásokat. Egy aktív munkamenet lemondása minden játékos számára véget vet a játéknak.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'Most élőben:';

  @override
  String get severalTyping => 'Többen gépelnek...';

  @override
  String oneTyping(String name) {
    return '$name gépel...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 és $name2 gépel...';
  }

  @override
  String get typeMessagePlaceholder => 'Írjon egy üzenetet...';

  @override
  String replyingTo(String name) {
    return 'Válasz neki: $name';
  }

  @override
  String get translationInstruction =>
      'érintse meg a chatet egyszer a fordításhoz. \nérintse meg kétszer a fordítás bezárásához';

  @override
  String get editMessageTitle => 'Üzenet szerkesztése';

  @override
  String get editMessagePlaceholder => 'Szerkessze az üzenetét...';

  @override
  String get save => 'Mentés';

  @override
  String get cannotSave => 'Nem sikerült menteni';

  @override
  String get messageEmptyError => 'Az üzenet nem lehet üres.';

  @override
  String get speak => 'Beszéd';

  @override
  String get reply => 'Válasz';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get copy => 'Másolás';

  @override
  String get translating => 'Fordítás...';

  @override
  String get unknownUser => 'Ismeretlen felhasználó';

  @override
  String get originalSender => 'Eredeti feladó';

  @override
  String get checking => 'ellenőrzés...';

  @override
  String get edited => '(szerkesztve)';

  @override
  String get gameCancelled => 'Játék lemondva. Visszatérés a chathez...';

  @override
  String get initializingContent => 'Játéktartalom inicializálása...';

  @override
  String get yourTurn => 'Ön következik!';

  @override
  String waitingForPlayer(int index) {
    return 'Várakozás a(z) $index. játékosra...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Fordítsa le erre a nyelvre: $language:';
  }

  @override
  String get listening => 'Hallgatás...';

  @override
  String get analyzing => 'Elemzés...';

  @override
  String get correct => 'HELYES!';

  @override
  String get incorrect => 'HELYTELEN';

  @override
  String get pointsAdded => '+10 pont';

  @override
  String get congratulations => 'GRATULÁLUNK!';

  @override
  String get gameOver => 'JÁTÉK VÉGE';

  @override
  String get itsADraw => 'DÖNTETLEN!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames NYERT!';
  }

  @override
  String get player => 'Játékos';

  @override
  String get backToChat => 'VISSZA A CHATHEZ';

  @override
  String get playAgain => 'JÁTÉK ÚJRA';

  @override
  String get microphonePermission => 'Mikrofon engedély';

  @override
  String get micPermissionDetailed =>
      'A hangalapú játékhoz mikrofon engedély szükséges. Kérjük, engedélyezze a készülék beállításaiban.';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String get micPermissionRequired =>
      'A hangalapú játékhoz mikrofon engedély szükséges.';

  @override
  String get speechNotEnabled =>
      'A beszéd nincs engedélyezve, vagy már hallgatunk.';

  @override
  String get micAlreadyActive => 'A mikrofon már aktív.';

  @override
  String get speechInitFailed =>
      'A beszédfelismerés inicializálása sikertelen vagy nem engedélyezett.';

  @override
  String get gameSessionEnded => 'Játék munkamenet véget ért';

  @override
  String get gameSessionEndedDescription =>
      'Ezt a játékot egy játékos lemondta vagy bezárta.';

  @override
  String get findNewMatch => 'Új mérkőzés keresése';

  @override
  String get endGame => 'Játék befejezése?';

  @override
  String get endGameConfirm =>
      'Biztosan le akarja mondani ezt az aktív játékot?';

  @override
  String get keepPlaying => 'Játék folytatása';

  @override
  String get cancelGame => 'Játék megszakítása';

  @override
  String playerLeftGame(String name) {
    return '$name elhagyta a játékot.';
  }

  @override
  String questionCountIndicator(int count) {
    return '$count. kérdés a 10-ből';
  }

  @override
  String get globalMatchmakingTitle => 'Globális párosítás';

  @override
  String get opponentFound => 'Ellenfelet találtunk!';

  @override
  String get challengeReceived => 'Kihívás érkezett!';

  @override
  String get waitingForResponse => 'Várakozás a válaszra...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Várakozás, amíg $name elfogadja...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name Önre vár...';
  }

  @override
  String get you => 'Ön';

  @override
  String get opponent => 'Ellenfél';

  @override
  String lookingForPartners(String strength, String language) {
    return '$strength partnerek keresése\n$language nyelven...';
  }

  @override
  String get indexRequiredError =>
      'Index szükséges. Kérjük, ellenőrizze a konzolt a linkért.';

  @override
  String get connectionIssueRetrying => 'Kapcsolódási hiba. Újrapróbálkozás...';

  @override
  String invitationSentTo(String name) {
    return 'Meghívó elküldve neki: $name!';
  }

  @override
  String get failedToSendInvitation => 'Nem sikerült elküldeni a meghívót.';

  @override
  String get matchAccepted => 'MÉRKŐZÉS ELFOGADVA!';

  @override
  String get preparingGame => 'Játék előkészítése...';

  @override
  String get tapProfileToInvite =>
      'Érintsen meg egy profilt a weben a meghíváshoz.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Téma: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Elfelejtette a jelszavát?';

  @override
  String get forgotPasswordDescription =>
      'Ne aggódjon! Adja meg az e-mail címét alább a jelszó-visszaállítási link kéréséhez.';

  @override
  String get sendResetLink => 'VISSZAÁLLÍTÁSI LINK KÜLDÉSE';

  @override
  String get backToLogin => '‹ Vissza a bejelentkezéshez';

  @override
  String get userProfileTitle => 'Felhasználói profil';

  @override
  String get about => 'Névjegy';

  @override
  String get noBioYet => 'Ez a felhasználó még nem írt bemutatkozást.';

  @override
  String get loading => 'Betöltés...';

  @override
  String get dismiss => 'Elvetés';

  @override
  String get selectLanguageForContent =>
      'Válasszon nyelvet a tartalomgeneráláshoz.';

  @override
  String get setLanguageLevelPrompt =>
      'Kérjük, először állítsa be a nyelvi szintjét a profiljában.';

  @override
  String get generatingQuestions => 'Új kérdések generálása...';

  @override
  String get noQuestionsYet => 'Még nincsenek kérdések';

  @override
  String get noQuestionsFoundDescription =>
      'Nem találtunk kérdéseket az aktuális szintjéhez. Kattintson alább friss tartalom generálásához!';

  @override
  String get generateContent => 'TARTALOM GENERÁLÁSA';

  @override
  String questionProgress(int index, int total) {
    return '$index. KÉRDÉS A(Z) $total-BÓL';
  }

  @override
  String get continueLabel => 'FOLYTATÁS';

  @override
  String get checkAnswer => 'VÁLASZ ELLENŐRZÉSE';

  @override
  String get gotItLabel => 'ÉRTEM';

  @override
  String correctAnswerLabel(String answer) {
    return 'Helyes válasz: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Elmentettük a haladását a(z) $lesson leckéhez. Szeretné folytatni vagy újrakezdeni?';
  }

  @override
  String get continueQuiz => 'KVÍZ FOLYTATÁSA';

  @override
  String get startOver => 'ÚJRAKEZDÉS';

  @override
  String get levelUpSuccess => 'Most emelte a szintjét!';

  @override
  String get accuracy => 'PONTOSSÁG';

  @override
  String get points => 'PONTOK';

  @override
  String get onboardingTitle1 => 'Tanuljon a saját útján';

  @override
  String get onboardingDesc1 =>
      'Sajátítson el új nyelveket interaktív szóló kvízekkel és személyre szabott óratervekkel.';

  @override
  String get onboardingTitle2 => 'Tanuljanak együtt';

  @override
  String get onboardingDesc2 =>
      'Hozzon létre vagy csatlakozzon nyelvi csoportokhoz, hogy barátaival gyakorolhasson és valós időben tanulhassanak egymástól.';

  @override
  String get onboardingTitle3 => 'Játsszon és fejlődjön';

  @override
  String get onboardingDesc3 =>
      'Hívja ki barátait AI-alapú hangjátékokban, és figyelje, ahogy nyelvi készségei fejlődnek!';

  @override
  String get skip => 'KIHAGYÁS';

  @override
  String get done => 'KÉSZ';

  @override
  String get next => 'KÖVETKEZŐ';

  @override
  String get home => 'Kezdőlap';

  @override
  String get groups => 'Csoportok';

  @override
  String get profile => 'Profil';

  @override
  String get createNewTopic => 'Új téma létrehozása';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'Egyéni tanulás';

  @override
  String get customLearningSubtitle =>
      'Adjon meg egy témát, amelyet el szeretne sajátítani, vagy válasszon az alábbi geverifikált javaslataink közül.';

  @override
  String get topicNameHint => 'pl. Üzleti kávébeszélgetés';

  @override
  String get exploreSuggestions => 'JAVASLATOK FELFEDEZÉSE';

  @override
  String get searchTopics => 'Témák keresése...';

  @override
  String get createTopicButton => 'TÉMA LÉTREHOZÁSA';

  @override
  String get pleaseEnterTopicName => 'Kérjük, adjon meg egy nevet a témának.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'A(z) \'$topic\' téma létrejött!';
  }

  @override
  String get failedToCreateTopic => 'Nem sikerült létrehozni a témát.';

  @override
  String topicSelected(String topic) {
    return 'A(z) \'$topic\' téma kiválasztva!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'Már tanulja a(z) \'$topic\' témát. Hogyan szeretné folytatni?';
  }

  @override
  String get notifications => 'Értesítések';

  @override
  String get markAllAsRead => 'Összes megjelölése olvasottként';

  @override
  String get noNotificationsYet => 'Még nincsenek értesítések';

  @override
  String get noMissedTopics => 'Nincsenek kihagyott témák';

  @override
  String get today => 'Ma';

  @override
  String get yesterday => 'Tegnap';

  @override
  String get newMessage => 'Új üzenet';

  @override
  String get groupInvitation => 'Csoportos meghívás';

  @override
  String get gameChallenge => 'Játék kihívás';

  @override
  String get dailyPractice => 'Napi gyakorlás';

  @override
  String get systemAlert => 'Rendszerfigyelmeztetés';

  @override
  String get dailyLife => 'Mindennapi élet';

  @override
  String get travel => 'Utazás';

  @override
  String get social => 'Közösségi';

  @override
  String get finance => 'Pénzügyek';

  @override
  String get health => 'Egészség';

  @override
  String get noTopicsFound => 'Még nem találtunk témákat';

  @override
  String couldNotSaveMessage(String error) {
    return 'Nem sikerült elmenteni az üzenetet: $error';
  }

  @override
  String get copiedToClipboard => 'Vágólapra másolva!';

  @override
  String get goPremium => 'Legyen Prémium';

  @override
  String get billingUnavailable =>
      'A számlázási szolgáltatások jelenleg nem érhetőek el. Kérjük, ellenőrizze, hogy hozzáadta-e a RevenueCat API kulcsokat a purchase_service.dart fájlban.';

  @override
  String get purchaseStatus => 'Vásárlási állapot';

  @override
  String get purchaseSuccessful => 'Sikeres vásárlás!';

  @override
  String get selectLanguages => 'Nyelvek kiválasztása';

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
  String get errorLoadingGameState => 'Hiba a játékállapot betöltésekor.';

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
