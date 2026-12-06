// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get welcomeBack => 'Välkommen tillbaka!';

  @override
  String get loginToContinue => 'Logga in för att fortsätta din resa.';

  @override
  String get emailLabel => 'E-post';

  @override
  String get passwordLabel => 'Lösenord';

  @override
  String get loginButton => 'LOGGA IN';

  @override
  String get forgotPassword => 'Glömt lösenordet?';

  @override
  String get dontHaveAccount => 'Har du inget konto?';

  @override
  String get signUp => 'Registrera dig';

  @override
  String get selectLanguage => 'Välj språk';

  @override
  String get continueWith => 'ELLER FORTSÄTT MED';

  @override
  String get selectLanguageLevel => 'Välj din språknivå';

  @override
  String get freeUserLevelLock =>
      'Gratisanvändare är låsta till nybörjarnivå. Uppgradera till Premium för högre svårighetsgrad!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Uppgradera till Premium';

  @override
  String get cancel => 'Avbryt';

  @override
  String get upgrade => 'Uppgradera';

  @override
  String get resumeLessons => 'Återuppta lektioner';

  @override
  String get resumeLessonsSubtitle =>
      'Fortsätt precis där du slutade i dina sololektioner.';

  @override
  String get deactivateTopic => 'Inaktivera ämne';

  @override
  String get deactivateTopicSubtitle =>
      'Pausa dina framsteg och ta bort detta från aktiva studier.';

  @override
  String get areYouSure => 'Är du säker?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Detta kommer att ta bort \'$topic\' från din lista över aktiva studier. Du kan återaktivera det när som helst.';
  }

  @override
  String get deactivate => 'Inaktivera';

  @override
  String topicDeactivated(String topic) {
    return '$topic inaktiverad';
  }

  @override
  String get maybeLater => 'Kanske senare';

  @override
  String get startLearning => 'Börja lära dig';

  @override
  String get chooseExperience =>
      'Välj den inlärningsupplevelse som passar dina mål bäst.';

  @override
  String get soloJourney => 'Soloresa';

  @override
  String get soloJourneySubtitle => 'Bemästra grunderna i din egen takt.';

  @override
  String get groupChallenge => 'Grupputmaning';

  @override
  String get groupChallengeSubtitle => 'Samarbeta och tävla med andra elever.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic har lagts till i gruppstudier!';
  }

  @override
  String get fullImmersion => 'Total fördjupning';

  @override
  String get fullImmersionSubtitle =>
      'Det mest effektiva sättet. Inkluderar solo + grupp.';

  @override
  String get notNow => 'Inte nu';

  @override
  String get recommended => 'Rekommenderas';

  @override
  String get missedTopics => 'Missade ämnen';

  @override
  String get missedMessages => 'Missade meddelanden';

  @override
  String get newTopic => 'NYTT ÄMNE';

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
  String get noLearningTopics => 'Inga inlärningsämnen tillgängliga.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Välkommen tillbaka,';

  @override
  String get upgradeNow => 'Uppgradera nu';

  @override
  String get freeUserTopicLimit =>
      'Gratisanvändare kan endast använda standardämnen. Uppgradera för att skapa egna anpassade inlärningsämnen!';

  @override
  String get profileTitle => 'Profil';

  @override
  String get userNotFound => 'Användarprofilen hittades inte.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% mot nästa nivå';
  }

  @override
  String get strength => 'Styrka';

  @override
  String get learning => 'Inlärning';

  @override
  String get noLanguagesSelected => 'Inga språk valda';

  @override
  String get signOut => 'Logga ut';

  @override
  String get signingOut => 'Loggar ut...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Berätta för communityn om dig själv...';

  @override
  String get editBio => 'Redigera bio';

  @override
  String get saveBio => 'Spara bio';

  @override
  String get bioLimitError => 'Om-sektionen får inte överstiga 150 tecken';

  @override
  String get bioUpdateSuccess => 'Bio har uppdaterats';

  @override
  String get profilePictureUpdateSuccess => 'Profilbilden har uppdaterats!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Misslyckades med att uppdatera bilden: $error';
  }

  @override
  String get location => 'Plats';

  @override
  String get noLocationSet => 'Ingen plats angiven';

  @override
  String get locationMatchmakingPrompt =>
      'Ange din plats för att synas i matchmaking';

  @override
  String locationUpdateSuccess(String country) {
    return 'Platsen har uppdaterats till $country';
  }

  @override
  String get locationGpsError =>
      'Kunde inte fastställa platsen. Kontrollera dina GPS-inställningar.';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get themeMode => 'Temaläge';

  @override
  String get lightTheme => 'Ljust tema';

  @override
  String get darkTheme => 'Mörkt tema';

  @override
  String get languageLevel => 'Språknivå';

  @override
  String get notSet => 'Inte inställt';

  @override
  String get editLearningLanguages => 'Redigera inlärningsspråk';

  @override
  String get noLanguagesSelectedYet => 'Inga språk valda ännu.';

  @override
  String get dailyReminders => 'Dagliga inlärningspåminnelser';

  @override
  String get dailyRemindersSubtitle =>
      'Få dagliga övningsmeningar för dina ämnen';

  @override
  String get dailyRemindersEnabled => 'Dagliga påmindelser aktiverade';

  @override
  String get dailyRemindersDisabled => 'Dagliga påmindelser inaktiverade';

  @override
  String get locationDiscoverability => 'Platssynlighet';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Låt andra se din plats i Match Web';

  @override
  String get locationDiscoverabilityEnabled => 'Platssynlighet aktiverad';

  @override
  String get locationDiscoverabilityDisabled => 'Platssynlighet inaktiverad';

  @override
  String get deactivateAccount => 'Inaktivera konto';

  @override
  String get deactivateAccountConfirm =>
      'Är du säker? Denna åtgärd är permanent och du kommer inte att kunna logga in på ditt konto igen.';

  @override
  String get deactivatingAccount => 'Inaktiverar konto...';

  @override
  String deactivateAccountError(String error) {
    return 'Misslyckades med att inaktivera: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Högre nivåer är låsta. Uppgradera till Premium för att ändra svårighetsgrad!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Språknivå uppdaterad till $strength';
  }

  @override
  String get myGroups => 'Mina grupper';

  @override
  String get joinGroup => 'Gå med i en grupp';

  @override
  String get join => 'Gå med';

  @override
  String get enterGroupCode => 'Ange gruppkod';

  @override
  String get joinGroupSuccess => 'Gick med i gruppen!';

  @override
  String get noGroupsJoined =>
      'Du är inte med i några grupper än.\nSkapa en för att komma igång!';

  @override
  String get newGroup => 'NY GRUPP';

  @override
  String pendingInvitations(int count) {
    return 'Väntande inbjudningar ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Språk: $language';
  }

  @override
  String get decline => 'Neka';

  @override
  String get accept => 'Acceptera';

  @override
  String get joinedGroupSuccess => 'Gick med i gruppen!';

  @override
  String inviteToGroup(String groupName) {
    return 'Bjud in till $groupName';
  }

  @override
  String get searchByPlaceholder => 'Sök efter namn eller e-post...';

  @override
  String get typeToFindUsers => 'Skriv för att hitta användare';

  @override
  String get noUsersMatched => 'Inga användare matchade din sökning';

  @override
  String get invite => 'Bjud in';

  @override
  String invitationSent(String displayName) {
    return 'Inbjudan skickad till $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Medlemmar i $groupName';
  }

  @override
  String get creator => 'Skapare';

  @override
  String get member => 'Medlem';

  @override
  String get removeMember => 'Ta bort medlem?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Är du säker på att du vill ta bort $displayName från den här gruppen?';
  }

  @override
  String get remove => 'Ta bort';

  @override
  String memberRemoved(String displayName) {
    return '$displayName har tagits bort.';
  }

  @override
  String get leaveGroup => 'Lämna grupp?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Är du säker på att du vill lämna \"$groupName\"?';
  }

  @override
  String get leave => 'Lämna';

  @override
  String get leftGroupSuccess => 'Du lämnade gruppen.';

  @override
  String get deleteGroup => 'Ta bort grupp?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Är du säker på att du vill ta bort \"$groupName\" permanent? Denna åtgärd kan inte ångras.';
  }

  @override
  String get delete => 'Ta bort';

  @override
  String get deleteGroupSuccess => 'Gruppen har tagits bort.';

  @override
  String groupCodeLabel(String code) {
    return 'Kod: $code';
  }

  @override
  String get codeCopied => 'Koden har kopierats till urklipp!';

  @override
  String get manageMembers => 'Hantera medlemmar';

  @override
  String get deleteGroupMenu => 'Ta bort grupp';

  @override
  String get leaveGroupMenu => 'Lämna grupp';

  @override
  String memberCount(int count, int max) {
    return '$count/$max medlemmar';
  }

  @override
  String get freeUserGroupLimit =>
      'Gratisanvändare kan endast skapa en grupp. Uppgradera för att skapa obegränsat med grupper!';

  @override
  String get createGroup => 'Skapa en ny grupp';

  @override
  String get groupNamePlaceholder => 'Gruppnamn t.ex. Fransk grupp';

  @override
  String get selectLanguagePlaceholder => 'Välj ett språk';

  @override
  String get groupCreateSuccess => 'Gruppen har skapats!';

  @override
  String get pleaseSelectLanguage => 'Välj ett språk.';

  @override
  String get groupNameSuffixError =>
      'Namnet måste sluta med \' Group\' (t.ex. \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Namnet stämmer inte överens med ett språk som stöds';

  @override
  String get groupNamePrefixError =>
      'Namnet måste börja med ett språk som stöds (t.ex. \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Gå med i LinguaLeap';

  @override
  String get joinSubtitle => 'Skapa ett konto för att börja din resa.';

  @override
  String get fullNamePlaceholder => 'Fullständigt namn / Användarnamn';

  @override
  String get usernameRequired => 'Användarnamn krävs';

  @override
  String get usernameTaken => 'Användarnamnet är upptaget';

  @override
  String get emailRequired => 'E-post krävs';

  @override
  String get invalidEmail => 'Ogiltig e-postadress';

  @override
  String get emailExists => 'E-postadressen finns redan';

  @override
  String get passwordRequired => 'Lösenord krävs';

  @override
  String get passwordMinLength => 'Lösenordet måste vara minst 6 tecken';

  @override
  String get passwordsDoNotMatch => 'Lösenorden matchar inte';

  @override
  String get registrationSuccessMessage =>
      'Grattis! Du har registrerats.\nKlicka på Ok för att fortsätta';

  @override
  String get createAccountButton => 'SKAPA KONTO';

  @override
  String get joinWith => 'Gå med med:';

  @override
  String get alreadyHaveAccount => 'Har du redan ett konto? ';

  @override
  String get logIn => 'Logga in';

  @override
  String get errorTitle => 'Fel';

  @override
  String get messageTitle => 'Meddelande';

  @override
  String get opponentDeclined =>
      'Motståndaren nekade matchen just nu. Försök igen senare.';

  @override
  String get globalMatchInvite => 'Global inbjudan till match!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName utmanade dig på en $strength-match i $language om \"$topic\"!';
  }

  @override
  String get acceptChallenge => 'Acceptera utmaning';

  @override
  String get globalMatchAwaiting => 'Global match väntar';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Spela med någon på din nivå i $language.';
  }

  @override
  String get voiceGameReady => 'Röstspel klart!';

  @override
  String get voiceGameReadySubtitle =>
      'Dina gruppmedlemmar har startat en match. Hoppa in nu för att tjäna poäng!';

  @override
  String get joinMatch => 'Gå med i match';

  @override
  String get friendlyMatchAwaiting => 'Vänskapsmatch väntar';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Tjäna +10 poäng för varje korrekt fras.';

  @override
  String get startingGame => 'Startar spel...';

  @override
  String get startGameDialogDescription =>
      'Välj ett ämne, en lektion och välj vem du vill spela med från din grupp.';

  @override
  String get topicLabel => 'Ämne';

  @override
  String get lessonLabel => 'Lektion';

  @override
  String get selectDifficulty => 'Välj svårighetsgrad';

  @override
  String get selectFriendlyPlayers => 'Välj vänliga spelare (2-5)';

  @override
  String get liveInChat => 'Live i chatten';

  @override
  String get away => 'Frånvarande';

  @override
  String get findMatch => 'HITTA MATCH';

  @override
  String get friendly => 'VÄNSKAPLIG';

  @override
  String get errorSelectTopicStrength => 'Välj ett ämne och styrka.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Välj ett ämne, lektion och styrka.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Välj minst 2 spelare för att starta.';

  @override
  String get voiceGameRulesTitle => 'Regler för röstspel';

  @override
  String get voiceGameRulesDescription =>
      'Se spelregler och poängdetaljer nedan.';

  @override
  String get gotIt => 'Uppfattat!';

  @override
  String get findMatchRuleTitle => 'Hitta match';

  @override
  String get findMatchRuleDescription =>
      'Utmana slumpmässiga motståndare globalt som är på samma nivå och studerar samma ämne.';

  @override
  String get friendlyRuleTitle => 'Vänskaplig';

  @override
  String get friendlyRuleDescription =>
      'Spela direkt med valda medlemmar från din nuvarande grupp.';

  @override
  String get scoringRuleTitle => 'Poäng';

  @override
  String get scoringRuleDescription =>
      'Tjäna +10 poäng för varje korrekt fonetisk matchning eller korrekt översättning validerad av AI.';

  @override
  String get turnsRuleTitle => 'Turer';

  @override
  String get turnsRuleDescription =>
      'Spelare turas om att tala. Fånga din röst med mikrofonen för validering i realtid.';

  @override
  String get prerequisiteRuleTitle => 'Förutsättning';

  @override
  String get prerequisiteRuleDescription =>
      'Vi rekommenderar att du slutför lektionerna i \"Inlärningsspår\" för ett ämne innan du spelar.';

  @override
  String get difficultyRuleTitle => 'Svårighetsgrad';

  @override
  String get difficultyRuleDescription =>
      'Spelinstruktioner ställs in automatiskt baserat på din nuvarande språkstyrka (Nybörjare, Medel eller Pro).';

  @override
  String get fairplayRuleTitle => 'Rent spel';

  @override
  String get fairplayRuleDescription =>
      'För att hålla spelet roligt och effektivt, undvik att använda externa översättningsverktyg eller ordböcker under spelets gång.';

  @override
  String get cancellationRuleTitle => 'Avbokning';

  @override
  String get cancellationRuleDescription =>
      'Du kan neka eller avbryta matchinbjudningar när som alt. Att avbryta en aktiv session avslutar spelet för alla spelare.';

  @override
  String get chatTitle => 'Chatt';

  @override
  String get liveNow => 'Live nu:';

  @override
  String get severalTyping => 'Flera personer skriver...';

  @override
  String oneTyping(String name) {
    return '$name skriver...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 och $name2 skriver...';
  }

  @override
  String get typeMessagePlaceholder => 'Skriv ett meddelande...';

  @override
  String replyingTo(String name) {
    return 'Svarar till $name';
  }

  @override
  String get translationInstruction =>
      'tryck på chatten en gång för att se översättning. \ndubbeltryck för att stänga översättning';

  @override
  String get editMessageTitle => 'Redigera meddelande';

  @override
  String get editMessagePlaceholder => 'Redigera ditt meddelande...';

  @override
  String get save => 'Spara';

  @override
  String get cannotSave => 'Kan inte spara';

  @override
  String get messageEmptyError => 'Meddelandet kan inte vara tomt.';

  @override
  String get speak => 'Tala';

  @override
  String get reply => 'Svara';

  @override
  String get edit => 'Redigera';

  @override
  String get copy => 'Kopiera';

  @override
  String get translating => 'Översätter...';

  @override
  String get unknownUser => 'Okänd användare';

  @override
  String get originalSender => 'Ursprunglig avsändare';

  @override
  String get checking => 'kontrollerar...';

  @override
  String get edited => '(redigerad)';

  @override
  String get gameCancelled => 'Spelet avbröts. Återgår till chatten...';

  @override
  String get initializingContent => 'Initierar spelinnehåll...';

  @override
  String get yourTurn => 'Din tur!';

  @override
  String waitingForPlayer(int index) {
    return 'Väntar på spelare $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Översätt till $language:';
  }

  @override
  String get listening => 'Lyssnar...';

  @override
  String get analyzing => 'Analyserar...';

  @override
  String get correct => 'RÄTT!';

  @override
  String get incorrect => 'FEL';

  @override
  String get pointsAdded => '+10 poäng';

  @override
  String get congratulations => 'GRATTIS!';

  @override
  String get gameOver => 'SPELET SLUT';

  @override
  String get itsADraw => 'DET BLEV OAVGJORT!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames VINNER!';
  }

  @override
  String get player => 'Spelare';

  @override
  String get backToChat => 'TILLBAKA TILL CHATTEN';

  @override
  String get playAgain => 'SPELA IGEN';

  @override
  String get microphonePermission => 'Mikrofontillstånd';

  @override
  String get micPermissionDetailed =>
      'Mikrofontillstånd krävs för att spela röstspelet. Aktivera det i dina enhetsinställningar.';

  @override
  String get openSettings => 'Öppna inställningar';

  @override
  String get micPermissionRequired =>
      'Mikrofontillstånd krävs för att spela röstspelet.';

  @override
  String get speechNotEnabled => 'Tal inte aktiverat eller lyssnar redan.';

  @override
  String get micAlreadyActive => 'Mikrofonen är redan aktiv.';

  @override
  String get speechInitFailed =>
      'Initialisering av taligenkänning mislyckades eller tilläts inte.';

  @override
  String get gameSessionEnded => 'Spelsessionen avslutad';

  @override
  String get gameSessionEndedDescription =>
      'Denna spelsession har avbrutits eller stängts av en spelare.';

  @override
  String get findNewMatch => 'Hitta ny match';

  @override
  String get endGame => 'Avsluta spel?';

  @override
  String get endGameConfirm =>
      'Är du säker på att du vill avbryta det här aktiva spelet?';

  @override
  String get keepPlaying => 'Fortsätt spela';

  @override
  String get cancelGame => 'Avbryt spel';

  @override
  String playerLeftGame(String name) {
    return '$name har lämnat spelet.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Fråga $count av 10';
  }

  @override
  String get globalMatchmakingTitle => 'Global matchmaking';

  @override
  String get opponentFound => 'Motståndare hittad!';

  @override
  String get challengeReceived => 'Utmaning mottagen!';

  @override
  String get waitingForResponse => 'Väntar på svar...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Väntar på att $name ska acceptera...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name väntar på dig...';
  }

  @override
  String get you => 'Du';

  @override
  String get opponent => 'Motståndare';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Letar efter $strength-partner\ni $language...';
  }

  @override
  String get indexRequiredError =>
      'Index krävs. Kontrollera din konsol för länken.';

  @override
  String get connectionIssueRetrying => 'Anslutningsproblem. Försöker igen...';

  @override
  String invitationSentTo(String name) {
    return 'Inbjudan skickad till $name!';
  }

  @override
  String get failedToSendInvitation => 'Misslyckades med att skicka inbjudan.';

  @override
  String get matchAccepted => 'KAMP ACCEPTERAD!';

  @override
  String get preparingGame => 'Förbereder spel...';

  @override
  String get tapProfileToInvite =>
      'Tryck på en profil på webben för att bjuda in dem.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Ämne: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Glömt lösenordet?';

  @override
  String get forgotPasswordDescription =>
      'Oroa dig inte! Ange din e-post nedan för att få en länk för återställning av lösenord.';

  @override
  String get sendResetLink => 'SKICKA ÅTERSTÄLLNINGSLÄNK';

  @override
  String get backToLogin => '‹ Tillbaka till inloggning';

  @override
  String get userProfileTitle => 'Användarprofil';

  @override
  String get about => 'Om';

  @override
  String get noBioYet => 'Den här användaren har inte skrivit någon bio än.';

  @override
  String get loading => 'Laddar...';

  @override
  String get dismiss => 'Avfärda';

  @override
  String get selectLanguageForContent =>
      'Välj ett språk för innehållsgenerering.';

  @override
  String get setLanguageLevelPrompt =>
      'Ställ in din språknivå i din profil först.';

  @override
  String get generatingQuestions => 'Genererar nya frågor...';

  @override
  String get noQuestionsYet => 'Inga frågor än';

  @override
  String get noQuestionsFoundDescription =>
      'Vi kunde inte hitta några frågor för din nuvarande nivå. Klicka nedan för att generera färskt innehåll!';

  @override
  String get generateContent => 'GENERERA INNEHÅLL';

  @override
  String questionProgress(int index, int total) {
    return 'FRÅGA $index AV $total';
  }

  @override
  String get continueLabel => 'FORTSÄTT';

  @override
  String get checkAnswer => 'KONTROLLERA SVAR';

  @override
  String get gotItLabel => 'UPPFATTAT';

  @override
  String correctAnswerLabel(String answer) {
    return 'Rätt svar: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Vi sparade dina framsteg för $lesson. Vill du fortsätta eller börja om?';
  }

  @override
  String get continueQuiz => 'FORTSÄTT QUIZ';

  @override
  String get startOver => 'BÖRJA OM';

  @override
  String get levelUpSuccess => 'Du har just höjt dina färdigheter!';

  @override
  String get accuracy => 'NOGGRANNHET';

  @override
  String get points => 'POÄNG';

  @override
  String get onboardingTitle1 => 'Lär dig på ditt sätt';

  @override
  String get onboardingDesc1 =>
      'Bemästra nya språk med interaktiva solo-quiz och personliga lektionsplaner.';

  @override
  String get onboardingTitle2 => 'Lär er tillsammans';

  @override
  String get onboardingDesc2 =>
      'Skapa eller gå med i språkgrupper för att öva med vänner och lära av varandra i realtid.';

  @override
  String get onboardingTitle3 => 'Spela & gör framsteg';

  @override
  String get onboardingDesc3 =>
      'Utmana dina vänner i AI-drevne röstspel och se din språkstyrka växa!';

  @override
  String get skip => 'HOPPA ÖVER';

  @override
  String get done => 'KLAR';

  @override
  String get next => 'NÄSTA';

  @override
  String get home => 'Hem';

  @override
  String get groups => 'Grupper';

  @override
  String get profile => 'Profil';

  @override
  String get createNewTopic => 'Skapa Nytt Ämne';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'Anpassad Inlärning';

  @override
  String get customLearningSubtitle =>
      'Ange ett ämne som du vill bemästra, eller välj ett av våra verifierade förslag nedan.';

  @override
  String get topicNameHint => 't.ex. Affärskaffeprat';

  @override
  String get exploreSuggestions => 'UTFORSKA FÖRSLAG';

  @override
  String get searchTopics => 'Sök ämnen...';

  @override
  String get createTopicButton => 'SKAPA ÄMNE';

  @override
  String get pleaseEnterTopicName => 'Ange ett ämnesnamn.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'Ämnet \'$topic\' har skapats!';
  }

  @override
  String get failedToCreateTopic => 'Misslyckades med att skapa ämne.';

  @override
  String topicSelected(String topic) {
    return '\'$topic\' har valts!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'Du studerar redan \'$topic\'. Hur vill du fortsätta?';
  }

  @override
  String get notifications => 'Aviseringar';

  @override
  String get markAllAsRead => 'Markera alla som lästa';

  @override
  String get noNotificationsYet => 'Inga aviseringar än';

  @override
  String get noMissedTopics => 'Inga missade ämnen';

  @override
  String get today => 'Idag';

  @override
  String get yesterday => 'Igår';

  @override
  String get newMessage => 'Nytt meddelande';

  @override
  String get groupInvitation => 'Gruppinbjudan';

  @override
  String get gameChallenge => 'Spelutmaning';

  @override
  String get dailyPractice => 'Daglig övning';

  @override
  String get systemAlert => 'Systemavisering';

  @override
  String get dailyLife => 'Vardagsliv';

  @override
  String get travel => 'Resor';

  @override
  String get social => 'Socialt';

  @override
  String get finance => 'Ekonomi';

  @override
  String get health => 'Hälsa';

  @override
  String get noTopicsFound => 'Inga ämnen hittade än';

  @override
  String couldNotSaveMessage(String error) {
    return 'Kunde inte spara meddelandet: $error';
  }

  @override
  String get copiedToClipboard => 'Kopierat till urklipp!';

  @override
  String get goPremium => 'Skaffa Premium';

  @override
  String get billingUnavailable =>
      'Betaltjänster är för närvarande inte tillgängliga. Se till att du har lagt till dina RevenueCat API-nycklar i purchase_service.dart.';

  @override
  String get purchaseStatus => 'Köpstatus';

  @override
  String get purchaseSuccessful => 'Köp genomfört!';

  @override
  String get selectLanguages => 'Välj språk';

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
  String get errorLoadingGameState => 'Fel vid laddning av spelstatus.';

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
