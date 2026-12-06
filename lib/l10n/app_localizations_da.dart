// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get welcomeBack => 'Velkommen tilbage!';

  @override
  String get loginToContinue => 'Log ind for at fortsætte din rejse.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Adgangskode';

  @override
  String get loginButton => 'LOG IND';

  @override
  String get forgotPassword => 'Glemt adgangskode?';

  @override
  String get dontHaveAccount => 'Har du ikke en konto?';

  @override
  String get signUp => 'Tilmeld dig';

  @override
  String get selectLanguage => 'Vælg sprog';

  @override
  String get continueWith => 'ELLER FORTSÆT MED';

  @override
  String get selectLanguageLevel => 'Vælg dit sprogniveau';

  @override
  String get freeUserLevelLock =>
      'Gratis brugere er låst til begynderniveau. Opgrader til Premium for højere sværhedsgrad!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Opgrader til Premium';

  @override
  String get cancel => 'Annuller';

  @override
  String get upgrade => 'Opgrader';

  @override
  String get resumeLessons => 'Genoptag lektioner';

  @override
  String get resumeLessonsSubtitle =>
      'Fortsæt lige hvor du slap i dine solo-lektioner.';

  @override
  String get deactivateTopic => 'Deaktiver emne';

  @override
  String get deactivateTopicSubtitle =>
      'Sæt din fremgang på pause og fjern dette fra aktive studier.';

  @override
  String get areYouSure => 'Er du sikker?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Dette vil fjerne \'$topic\' fra din aktive studieliste. Du kan genaktivere det når som helst.';
  }

  @override
  String get deactivate => 'Deaktiver';

  @override
  String topicDeactivated(String topic) {
    return '$topic deaktiveret';
  }

  @override
  String get maybeLater => 'Måske senere';

  @override
  String get startLearning => 'Start læring';

  @override
  String get chooseExperience =>
      'Vælg den læringsoplevelse, der passer bedst til dine mål.';

  @override
  String get soloJourney => 'Solorejse';

  @override
  String get soloJourneySubtitle =>
      'Mestre det grundlæggende i dit eget tempo.';

  @override
  String get groupChallenge => 'Gruppeudfordring';

  @override
  String get groupChallengeSubtitle =>
      'Samarbejd og konkurrer med andre elever.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic tilføjet til gruppestudie!';
  }

  @override
  String get fullImmersion => 'Fuld fordybelse';

  @override
  String get fullImmersionSubtitle =>
      'Den mest effektive måde. Inkluderer solo + gruppe.';

  @override
  String get notNow => 'Ikke nu';

  @override
  String get recommended => 'Anbefalet';

  @override
  String get missedTopics => 'Glemte emner';

  @override
  String get missedMessages => 'Glemte beskeder';

  @override
  String get newTopic => 'NYT EMNE';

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
  String get noLearningTopics => 'Ingen læringsemner tilgængelige.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Velkommen tilbage,';

  @override
  String get upgradeNow => 'Opgrader nu';

  @override
  String get freeUserTopicLimit =>
      'Gratis brugere kan kun bruge standardemner. Opgrader for at oprette dine egne tilpassede læringsemner!';

  @override
  String get profileTitle => 'Profil';

  @override
  String get userNotFound => 'Brugerprofil ikke fundet.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% mod næste niveau';
  }

  @override
  String get strength => 'Styrke';

  @override
  String get learning => 'Læring';

  @override
  String get noLanguagesSelected => 'Ingen sprog valgt';

  @override
  String get signOut => 'Log ud';

  @override
  String get signingOut => 'Logger ud...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Fortæl fællesskabet lidt om dig selv...';

  @override
  String get editBio => 'Rediger bio';

  @override
  String get saveBio => 'Gem bio';

  @override
  String get bioLimitError => 'Om-sektionen må ikke overstige 150 tegn';

  @override
  String get bioUpdateSuccess => 'Bio opdateret';

  @override
  String get profilePictureUpdateSuccess => 'Profilbillede opdateret!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Kunne ikke opdatere billede: $error';
  }

  @override
  String get location => 'Placering';

  @override
  String get noLocationSet => 'Ingen placering angivet';

  @override
  String get locationMatchmakingPrompt =>
      'Angiv din placering for at blive vist i matchmaking';

  @override
  String locationUpdateSuccess(String country) {
    return 'Placering opdateret til $country';
  }

  @override
  String get locationGpsError =>
      'Kunne ikke bestemme placering. Tjek venligst dine GPS-indstillinger.';

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get themeMode => 'Tematilstand';

  @override
  String get lightTheme => 'Lyst tema';

  @override
  String get darkTheme => 'Mørkt tema';

  @override
  String get languageLevel => 'Sprogniveau';

  @override
  String get notSet => 'Ikke angivet';

  @override
  String get editLearningLanguages => 'Rediger læringssprog';

  @override
  String get noLanguagesSelectedYet => 'Ingen sprog valgt endnu.';

  @override
  String get dailyReminders => 'Daglige læringspåmindelser';

  @override
  String get dailyRemindersSubtitle =>
      'Få daglige øvelsessætninger til dine emner';

  @override
  String get dailyRemindersEnabled => 'Daglige påmindelser aktiveret';

  @override
  String get dailyRemindersDisabled => 'Daglige påmindelser deaktiveret';

  @override
  String get locationDiscoverability => 'Synlighed af placering';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Lad andre se din placering i Match Web';

  @override
  String get locationDiscoverabilityEnabled => 'Placeringssynlighed aktiveret';

  @override
  String get locationDiscoverabilityDisabled =>
      'Placeringssynlighed deaktiveret';

  @override
  String get deactivateAccount => 'Deaktiver konto';

  @override
  String get deactivateAccountConfirm =>
      'Er du sikker? Denne handling er permanent, og du vil ikke kunne logge ind på din konto igen.';

  @override
  String get deactivatingAccount => 'Deaktiverer konto...';

  @override
  String deactivateAccountError(String error) {
    return 'Kunne ikke deaktivere: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Højere niveauer er låst. Opgrader til Premium for at ændre sværhedsgrad!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Sprogniveau opdateret til $strength';
  }

  @override
  String get myGroups => 'Mine grupper';

  @override
  String get joinGroup => 'Deltag i en gruppe';

  @override
  String get join => 'Deltag';

  @override
  String get enterGroupCode => 'Indtast gruppekode';

  @override
  String get joinGroupSuccess => 'Deltager nu i gruppen!';

  @override
  String get noGroupsJoined =>
      'Du er ikke i nogen grupper endnu.\nOpret en for at komme i gang!';

  @override
  String get newGroup => 'NY GRUPPE';

  @override
  String pendingInvitations(int count) {
    return 'Afventende invitationer ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Sprog: $language';
  }

  @override
  String get decline => 'Afvis';

  @override
  String get accept => 'Accepter';

  @override
  String get joinedGroupSuccess => 'Deltager nu i gruppen!';

  @override
  String inviteToGroup(String groupName) {
    return 'Inviter til $groupName';
  }

  @override
  String get searchByPlaceholder => 'Søg efter navn eller e-mail...';

  @override
  String get typeToFindUsers => 'Skriv for at finde brugere';

  @override
  String get noUsersMatched => 'Ingen brugere matchede din søgning';

  @override
  String get invite => 'Inviter';

  @override
  String invitationSent(String displayName) {
    return 'Invitation sendt til $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Medlemmer af $groupName';
  }

  @override
  String get creator => 'Skaber';

  @override
  String get member => 'Medlem';

  @override
  String get removeMember => 'Fjern medlem?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Er du sikker på, at du vil fjerne $displayName fra denne gruppe?';
  }

  @override
  String get remove => 'Fjern';

  @override
  String memberRemoved(String displayName) {
    return '$displayName fjernet.';
  }

  @override
  String get leaveGroup => 'Forlad gruppe?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Er du sikker på, at du vil forlade \"$groupName\"?';
  }

  @override
  String get leave => 'Forlad';

  @override
  String get leftGroupSuccess => 'Du har forladt gruppen.';

  @override
  String get deleteGroup => 'Slet gruppe?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Er du sikker på, at du vil slette \"$groupName\" permanent? Denne handling kan ikke fortrydes.';
  }

  @override
  String get delete => 'Slet';

  @override
  String get deleteGroupSuccess => 'Gruppen er blevet slettet.';

  @override
  String groupCodeLabel(String code) {
    return 'Kode: $code';
  }

  @override
  String get codeCopied => 'Koden er kopieret til udklipsholderen!';

  @override
  String get manageMembers => 'Administrer medlemmer';

  @override
  String get deleteGroupMenu => 'Slet gruppe';

  @override
  String get leaveGroupMenu => 'Forlad gruppe';

  @override
  String memberCount(int count, int max) {
    return '$count/$max medlemmer';
  }

  @override
  String get freeUserGroupLimit =>
      'Gratis brugere kan kun oprette én gruppe. Opgrader for at oprette ubegrænsede grupper!';

  @override
  String get createGroup => 'Opret en ny gruppe';

  @override
  String get groupNamePlaceholder => 'Gruppenavn f.eks. Fransk gruppe';

  @override
  String get selectLanguagePlaceholder => 'Vælg et sprog';

  @override
  String get groupCreateSuccess => 'Gruppen er oprettet!';

  @override
  String get pleaseSelectLanguage => 'Vælg venligst et sprog.';

  @override
  String get groupNameSuffixError =>
      'Navnet skal ende med \' Group\' (e.g., \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Navnet stemmer ikke overens med et understøttet sprog';

  @override
  String get groupNamePrefixError =>
      'Navnet skal starte med et understøttet sprog (f.eks. \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Deltag i LinguaLeap';

  @override
  String get joinSubtitle => 'Opret en konto for at starte din rejse.';

  @override
  String get fullNamePlaceholder => 'Fulde navn / Brugernavn';

  @override
  String get usernameRequired => 'Brugernavn er påkrævet';

  @override
  String get usernameTaken => 'Brugernavnet er allerede optaget';

  @override
  String get emailRequired => 'E-mail er påkrævet';

  @override
  String get invalidEmail => 'Ugyldig e-mailadresse';

  @override
  String get emailExists => 'E-mailadressen findes allerede';

  @override
  String get passwordRequired => 'Adgangskode er påkrævet';

  @override
  String get passwordMinLength => 'Adgangskoden skal være på mindst 6 tegn';

  @override
  String get passwordsDoNotMatch => 'Adgangskoderne stemmer ikke overens';

  @override
  String get registrationSuccessMessage =>
      'Tillykke! Du er nu tilmeldt.\nKlik på Ok for at fortsætte';

  @override
  String get createAccountButton => 'OPRET KONTO';

  @override
  String get joinWith => 'Log ind med:';

  @override
  String get alreadyHaveAccount => 'Har du allerede en konto? ';

  @override
  String get logIn => 'Log ind';

  @override
  String get errorTitle => 'Fejl';

  @override
  String get messageTitle => 'Besked';

  @override
  String get opponentDeclined =>
      'Modstanderen afviste kampen i denne omgang. Prøv igen senere.';

  @override
  String get globalMatchInvite => 'Global kampinvitation!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName har udfordret dig til en $strength kamp i $language om \"$topic\"!';
  }

  @override
  String get acceptChallenge => 'Accepter udfordring';

  @override
  String get globalMatchAwaiting => 'Global kamp afventer';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Spil med en på dit niveau i $language.';
  }

  @override
  String get voiceGameReady => 'Stemmespil klar!';

  @override
  String get voiceGameReadySubtitle =>
      'Dine gruppemedlemmer har startet en kamp. Hop ind nu for at tjene point!';

  @override
  String get joinMatch => 'Deltag i kamp';

  @override
  String get friendlyMatchAwaiting => 'Venskabskamp afventer';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Tjen +10 point for hver korrekt sætning.';

  @override
  String get startingGame => 'Starter spil...';

  @override
  String get startGameDialogDescription =>
      'Vælg et emne, en lektion og vælg, hvem du vil spille med fra din gruppe.';

  @override
  String get topicLabel => 'Emne';

  @override
  String get lessonLabel => 'Lektion';

  @override
  String get selectDifficulty => 'Vælg sværhedsgrad';

  @override
  String get selectFriendlyPlayers => 'Vælg venlige spillere (2-5)';

  @override
  String get liveInChat => 'Live i chat';

  @override
  String get away => 'Fraværende';

  @override
  String get findMatch => 'FIND KAMP';

  @override
  String get friendly => 'VENLIG';

  @override
  String get errorSelectTopicStrength => 'Vælg venligst et emne og styrke.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Vælg venligst et emne, lektion og styrke.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Vælg mindst 2 spillere for at starte.';

  @override
  String get voiceGameRulesTitle => 'Regler for stemmespil';

  @override
  String get voiceGameRulesDescription =>
      'Se spilregler og pointdetaljer nedenfor.';

  @override
  String get gotIt => 'Forstået!';

  @override
  String get findMatchRuleTitle => 'Find kamp';

  @override
  String get findMatchRuleDescription =>
      'Udfordr tilfældige modstandere globalt, der er på samme niveau som dig og studerer det samme emne.';

  @override
  String get friendlyRuleTitle => 'Venlig';

  @override
  String get friendlyRuleDescription =>
      'Spela direkte med valgte medlemmer fra din nuværende gruppe.';

  @override
  String get scoringRuleTitle => 'Point';

  @override
  String get scoringRuleDescription =>
      'Tjen +10 point for hver korrekt fonetisk match eller nøjagtig oversættelse valideret af AI.';

  @override
  String get turnsRuleTitle => 'Ture';

  @override
  String get turnsRuleDescription =>
      'Spillere skiftes til at tale. Optag din stemme med mikrofonen for validering i realtid.';

  @override
  String get prerequisiteRuleTitle => 'Forudsætning';

  @override
  String get prerequisiteRuleDescription =>
      'Vi anbefaler at gennemføre lektionerne i \"Læringsspor\" for et emne før du spiller.';

  @override
  String get difficultyRuleTitle => 'Sværhedsgrad';

  @override
  String get difficultyRuleDescription =>
      'Spillets anmodninger indstilles automatisk baseret på din nuvarande sprogstyrke (Begynder, Mellemliggende eller Pro).';

  @override
  String get fairplayRuleTitle => 'Fairplay';

  @override
  String get fairplayRuleDescription =>
      'For at holde spillet sjovt og effektivt skal du undgå at bruge eksterne oversættelsesværktøjer eller ordbøger under spillet.';

  @override
  String get cancellationRuleTitle => 'Annullering';

  @override
  String get cancellationRuleDescription =>
      'Du kan afvise eller annullere kampinvitationer når som helst. Annullering af en aktiv session afslutter spillet for alle spillere.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'Live nu:';

  @override
  String get severalTyping => 'Flere personer skriver...';

  @override
  String oneTyping(String name) {
    return '$name skriver...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 og $name2 skriver...';
  }

  @override
  String get typeMessagePlaceholder => 'Skriv en besked...';

  @override
  String replyingTo(String name) {
    return 'Svarer til $name';
  }

  @override
  String get translationInstruction =>
      'tryk på chatten én gang for at se oversættelse. \ndobbeltklik for at lukke oversættelse';

  @override
  String get editMessageTitle => 'Rediger besked';

  @override
  String get editMessagePlaceholder => 'Rediger din besked...';

  @override
  String get save => 'Gem';

  @override
  String get cannotSave => 'Kan ikke gemme';

  @override
  String get messageEmptyError => 'Beskeden kan ikke være tom.';

  @override
  String get speak => 'Tal';

  @override
  String get reply => 'Svar';

  @override
  String get edit => 'Rediger';

  @override
  String get copy => 'Kopier';

  @override
  String get translating => 'Oversætter...';

  @override
  String get unknownUser => 'Ukendt bruger';

  @override
  String get originalSender => 'Oprindelig afsender';

  @override
  String get checking => 'tjekker...';

  @override
  String get edited => '(redigeret)';

  @override
  String get gameCancelled => 'Spil annulleret. Vender tilbage til chatten...';

  @override
  String get initializingContent => 'Initialiserer spilindhold...';

  @override
  String get yourTurn => 'Din tur!';

  @override
  String waitingForPlayer(int index) {
    return 'Venter på spiller $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Oversæt til $language:';
  }

  @override
  String get listening => 'Lytter...';

  @override
  String get analyzing => 'Analyserer...';

  @override
  String get correct => 'RIGTIGT!';

  @override
  String get incorrect => 'FORKERT';

  @override
  String get pointsAdded => '+10 point';

  @override
  String get congratulations => 'TILLYKKE!';

  @override
  String get gameOver => 'SPIL SLUT';

  @override
  String get itsADraw => 'DET BLEV UAFGJORT!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames VINDER!';
  }

  @override
  String get player => 'Spiller';

  @override
  String get backToChat => 'TILBAGE TIL CHAT';

  @override
  String get playAgain => 'SPIL IGEN';

  @override
  String get microphonePermission => 'Mikrofontilladelse';

  @override
  String get micPermissionDetailed =>
      'Mikrofontilladelse er påkrævet for at spille stemmespillet. Aktiver det venligst i dine enhedsindstillinger.';

  @override
  String get openSettings => 'Åbn indstillinger';

  @override
  String get micPermissionRequired =>
      'Mikrofontilladelse er påkrævet for at spille stemmespillet.';

  @override
  String get speechNotEnabled => 'Tale ikke aktiveret eller lytter allerede.';

  @override
  String get micAlreadyActive => 'Mikrofonen er allerede aktiv.';

  @override
  String get speechInitFailed =>
      'Initialisering af talegenkendelse mislykkedes eller blev ikke tilladt.';

  @override
  String get gameSessionEnded => 'Spilsession afsluttet';

  @override
  String get gameSessionEndedDescription =>
      'Denne spilsession er blevet annulleret eller lukket af en spiller.';

  @override
  String get findNewMatch => 'Find ny kamp';

  @override
  String get endGame => 'Afslut spil?';

  @override
  String get endGameConfirm =>
      'Er du sikker på, at du vil annullere dette aktive spil?';

  @override
  String get keepPlaying => 'Fortsæt med at spille';

  @override
  String get cancelGame => 'Afbryd spil';

  @override
  String playerLeftGame(String name) {
    return '$name har forladt spillet.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Spørgsmål $count af 10';
  }

  @override
  String get globalMatchmakingTitle => 'Global matchmaking';

  @override
  String get opponentFound => 'Modstander fundet!';

  @override
  String get challengeReceived => 'Udfordring modtaget!';

  @override
  String get waitingForResponse => 'Venter på svar...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Venter på, at $name accepterer...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name venter på dig...';
  }

  @override
  String get you => 'Du';

  @override
  String get opponent => 'Modstander';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Leder efter $strength-partnere\npå $language...';
  }

  @override
  String get indexRequiredError =>
      'Indeks påkrævet. Tjek venligst din konsol for linket.';

  @override
  String get connectionIssueRetrying => 'Forbindelsesproblem. Prøver igen...';

  @override
  String invitationSentTo(String name) {
    return 'Invitation sendt til $name!';
  }

  @override
  String get failedToSendInvitation => 'Kunne ikke sende invitation.';

  @override
  String get matchAccepted => 'KAMP ACCEPTERET!';

  @override
  String get preparingGame => 'Forbereder spil...';

  @override
  String get tapProfileToInvite =>
      'Tryk på en profil på nettet for at invitere dem.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Emne: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Glemt adgangskode?';

  @override
  String get forgotPasswordDescription =>
      'Bare rolig! Indtast din e-mail nedenfor for at modtage et link til nulstilling af adgangskode.';

  @override
  String get sendResetLink => 'SEND NULSTILLINGSLINK';

  @override
  String get backToLogin => '‹ Tilbage til logind';

  @override
  String get userProfileTitle => 'Brugerprofil';

  @override
  String get about => 'Om';

  @override
  String get noBioYet => 'Denne bruger har ikke skrevet en bio endnu.';

  @override
  String get loading => 'Indlæser...';

  @override
  String get dismiss => 'Afvis';

  @override
  String get selectLanguageForContent =>
      'Vælg et sprog til indholdsgenerering.';

  @override
  String get setLanguageLevelPrompt =>
      'Indstil venligst dit sprogniveau i din profil først.';

  @override
  String get generatingQuestions => 'Genererer nye spørgsmål...';

  @override
  String get noQuestionsYet => 'Ingen spørgsmål endnu';

  @override
  String get noQuestionsFoundDescription =>
      'Vi kunne ikke finde nogen spørgsmål til dit nuværende niveau. Klik nedenfor for at generere nyt indhold!';

  @override
  String get generateContent => 'GENERER INDHOLD';

  @override
  String questionProgress(int index, int total) {
    return 'SPØRGSMÅL $index AF $total';
  }

  @override
  String get continueLabel => 'FORTSÆT';

  @override
  String get checkAnswer => 'TJEK SVAR';

  @override
  String get gotItLabel => 'FORSTÅET';

  @override
  String correctAnswerLabel(String answer) {
    return 'Rigtigt svar: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Vi gemte din fremgang for $lesson. Vil du fortsætte eller starte forfra?';
  }

  @override
  String get continueQuiz => 'FORTSÆT QUIZ';

  @override
  String get startOver => 'START FORFRA';

  @override
  String get levelUpSuccess => 'Du har lige opgraderet dine færdigheder!';

  @override
  String get accuracy => 'NØJAGTIGHED';

  @override
  String get points => 'POINT';

  @override
  String get onboardingTitle1 => 'Lær på din måde';

  @override
  String get onboardingDesc1 =>
      'Mestre nye sprog med interaktive solo-quizzer og personlige lektionsplaner.';

  @override
  String get onboardingTitle2 => 'Lær sammen';

  @override
  String get onboardingDesc2 =>
      'Opret eller deltag i sproggrupper for at øve dig med venner og lære af hinanden i realtid.';

  @override
  String get onboardingTitle3 => 'Spil og gør fremskridt';

  @override
  String get onboardingDesc3 =>
      'Udfordr dine venner i AI-drevne stemmespil og se din sprogstyrke vokse!';

  @override
  String get skip => 'SPRING OVER';

  @override
  String get done => 'FÆRDIG';

  @override
  String get next => 'NÆSTE';

  @override
  String get home => 'Hjem';

  @override
  String get groups => 'Grupper';

  @override
  String get profile => 'Profil';

  @override
  String get createNewTopic => 'Opret nyt emne';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'Tilpasset læring';

  @override
  String get customLearningSubtitle =>
      'Indtast et emne, du vil mestre, eller vælg et af vores verificerede forslag nedenfor.';

  @override
  String get topicNameHint => 'f.eks. Forretningskaffeprat';

  @override
  String get exploreSuggestions => 'UDFORSK FORSLAG';

  @override
  String get searchTopics => 'Søg efter emner...';

  @override
  String get createTopicButton => 'OPRET EMNE';

  @override
  String get pleaseEnterTopicName => 'Indtast venligst et emnenavn.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'Emnet \'$topic\' er oprettet!';
  }

  @override
  String get failedToCreateTopic => 'Kunne ikke oprette emne.';

  @override
  String topicSelected(String topic) {
    return 'Emnet \'$topic\' er valgt!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'Du studerer allerede \'$topic\'. Hvordan vil du fortsætte?';
  }

  @override
  String get notifications => 'Meddelelser';

  @override
  String get markAllAsRead => 'Marker alle som læst';

  @override
  String get noNotificationsYet => 'Ingen meddelelser endnu';

  @override
  String get noMissedTopics => 'Ingen glemte emner';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get newMessage => 'Ny besked';

  @override
  String get groupInvitation => 'Gruppeinvitation';

  @override
  String get gameChallenge => 'Spiludfordring';

  @override
  String get dailyPractice => 'Daglig øvelse';

  @override
  String get systemAlert => 'Systemalarm';

  @override
  String get dailyLife => 'Hverdagsliv';

  @override
  String get travel => 'Rejser';

  @override
  String get social => 'Socialt';

  @override
  String get finance => 'Økonomi';

  @override
  String get health => 'Sundhed';

  @override
  String get noTopicsFound => 'Ingen emner fundet endnu';

  @override
  String couldNotSaveMessage(String error) {
    return 'Kunne ikke gemme besked: $error';
  }

  @override
  String get copiedToClipboard => 'Kopieret til udklipsholderen!';

  @override
  String get goPremium => 'Få Premium';

  @override
  String get billingUnavailable =>
      'Betalingstjenester er i øjeblikket utilgængelige. Sørg for, at du har tilføjet dine RevenueCat API-nøgler i purchase_service.dart.';

  @override
  String get purchaseStatus => 'Købsstatus';

  @override
  String get purchaseSuccessful => 'Køb gennemført!';

  @override
  String get selectLanguages => 'Vælg sprog';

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
  String get errorLoadingGameState => 'Fejl ved indlæsning af spiltilstand.';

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
