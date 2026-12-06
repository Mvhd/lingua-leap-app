// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get welcomeBack => 'Bentornato!';

  @override
  String get loginToContinue => 'Accedi per continuare il tuo viaggio.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'ACCEDI';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get dontHaveAccount => 'Non hai un account?';

  @override
  String get signUp => 'Iscriviti';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get continueWith => 'O CONTINUA CON';

  @override
  String get selectLanguageLevel => 'Seleziona il tuo livello linguistico';

  @override
  String get freeUserLevelLock =>
      'Gli utenti gratuiti sono limitati al livello Principiante. Passa a Premium per una difficoltà maggiore!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Passa a Premium';

  @override
  String get cancel => 'Annulla';

  @override
  String get upgrade => 'Aggiorna';

  @override
  String get resumeLessons => 'Riprendi le lezioni';

  @override
  String get resumeLessonsSubtitle =>
      'Riprendi da dove hai lasciato nelle tue lezioni individuali.';

  @override
  String get deactivateTopic => 'Disattiva argomento';

  @override
  String get deactivateTopicSubtitle =>
      'Metti in pausa i tuoi progressi e rimuovi questo dallo studio attivo.';

  @override
  String get areYouSure => 'Sei sicuro?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Questo rimuoverà \'$topic\' dalla tua lista di studio attivo. Puoi riattivarlo in qualsiasi momento.';
  }

  @override
  String get deactivate => 'Disattiva';

  @override
  String topicDeactivated(String topic) {
    return '$topic disattivato';
  }

  @override
  String get maybeLater => 'Forse più tardi';

  @override
  String get startLearning => 'Inizia a imparare';

  @override
  String get chooseExperience =>
      'Scegli l\'esperienza di apprendimento più adatta ai tuoi obiettivi.';

  @override
  String get soloJourney => 'Viaggio individuale';

  @override
  String get soloJourneySubtitle => 'Padroneggia le basi al tuo ritmo.';

  @override
  String get groupChallenge => 'Sfida di gruppo';

  @override
  String get groupChallengeSubtitle =>
      'Collabora e competi con altri studenti.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic aggiunto allo studio di gruppo!';
  }

  @override
  String get fullImmersion => 'Immersione totale';

  @override
  String get fullImmersionSubtitle =>
      'Il modo più efficace. Include Solo + Gruppo.';

  @override
  String get notNow => 'Non ora';

  @override
  String get recommended => 'Consigliato';

  @override
  String get missedTopics => 'Argomenti saltati';

  @override
  String get missedMessages => 'Messaggi persi';

  @override
  String get newTopic => 'NUOVO ARGOMENTO';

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
  String get noLearningTopics =>
      'Nessun argomento di apprendimento disponibile.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Bentornato,';

  @override
  String get upgradeNow => 'Aggiorna ora';

  @override
  String get freeUserTopicLimit =>
      'Gli utenti gratuiti possono utilizzare solo gli argomenti predefiniti. Passa a Premium per creare i tuoi argomenti di apprendimento personalizzati!';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get userNotFound => 'Profilo utente non trovato.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% verso il livello successivo';
  }

  @override
  String get strength => 'Forza';

  @override
  String get learning => 'Apprendimento';

  @override
  String get noLanguagesSelected => 'Nessuna lingua selezionata';

  @override
  String get signOut => 'Disconnetti';

  @override
  String get signingOut => 'Disconnessione...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Racconta alla community qualcosa di te...';

  @override
  String get editBio => 'Modifica Bio';

  @override
  String get saveBio => 'Salva Bio';

  @override
  String get bioLimitError =>
      'La sezione \'Informazioni\' non può superare i 150 caratteri';

  @override
  String get bioUpdateSuccess => 'Bio aggiornata con successo';

  @override
  String get profilePictureUpdateSuccess => 'Immagine del profilo aggiornata!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Aggiornamento immagine fallito: $error';
  }

  @override
  String get location => 'Posizione';

  @override
  String get noLocationSet => 'Nessuna posizione impostata';

  @override
  String get locationMatchmakingPrompt =>
      'Imposta la tua posizione per apparire nel matchmaking';

  @override
  String locationUpdateSuccess(String country) {
    return 'Posizione aggiornata a $country';
  }

  @override
  String get locationGpsError =>
      'Impossibile determinare la posizione. Controlla le impostazioni GPS.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get themeMode => 'Modalità Tema';

  @override
  String get lightTheme => 'Tema chiaro';

  @override
  String get darkTheme => 'Tema scuro';

  @override
  String get languageLevel => 'Livello linguistico';

  @override
  String get notSet => 'Non impostato';

  @override
  String get editLearningLanguages => 'Modifica lingue di studio';

  @override
  String get noLanguagesSelectedYet => 'Nessuna lingua ancora selezionata.';

  @override
  String get dailyReminders => 'Promemoria di studio giornalieri';

  @override
  String get dailyRemindersSubtitle =>
      'Ricevi frasi di pratica quotidiana per i tuoi argomenti';

  @override
  String get dailyRemindersEnabled => 'Promemoria giornalieri attivati';

  @override
  String get dailyRemindersDisabled => 'Promemoria giornalieri disattivati';

  @override
  String get locationDiscoverability => 'Rintracciabilità della posizione';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Permetti agli altri di vedere la tua posizione in Match Web';

  @override
  String get locationDiscoverabilityEnabled =>
      'Rintracciabilità della posizione attivata';

  @override
  String get locationDiscoverabilityDisabled =>
      'Rintracciabilità della posizione disattivata';

  @override
  String get deactivateAccount => 'Disattiva account';

  @override
  String get deactivateAccountConfirm =>
      'Sei sicuro? Questa azione è permanente e non potrai più accedere al tuo account.';

  @override
  String get deactivatingAccount => 'Disattivazione account...';

  @override
  String deactivateAccountError(String error) {
    return 'Disattivazione fallita: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'I livelli superiori sono bloccati. Passa a Premium per cambiare la difficoltà!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Livello linguistico aggiornato a $strength';
  }

  @override
  String get myGroups => 'I miei gruppi';

  @override
  String get joinGroup => 'Unisciti a un gruppo';

  @override
  String get join => 'Unisciti';

  @override
  String get enterGroupCode => 'Inserisci il codice del gruppo';

  @override
  String get joinGroupSuccess => 'Ti sei unito al gruppo con successo!';

  @override
  String get noGroupsJoined =>
      'Non sei ancora in nessun gruppo.\nCreane uno per iniziare!';

  @override
  String get newGroup => 'NUOVO GRUPPO';

  @override
  String pendingInvitations(int count) {
    return 'Inviti in sospeso ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Lingua: $language';
  }

  @override
  String get decline => 'Rifiuta';

  @override
  String get accept => 'Accetta';

  @override
  String get joinedGroupSuccess => 'Unito al gruppo con successo!';

  @override
  String inviteToGroup(String groupName) {
    return 'Invita a $groupName';
  }

  @override
  String get searchByPlaceholder => 'Cerca per nome o email...';

  @override
  String get typeToFindUsers => 'Digita per trovare utenti';

  @override
  String get noUsersMatched => 'Nessun utente corrisponde alla tua ricerca';

  @override
  String get invite => 'Invita';

  @override
  String invitationSent(String displayName) {
    return 'Invito inviato a $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Membri di $groupName';
  }

  @override
  String get creator => 'Creatore';

  @override
  String get member => 'Membro';

  @override
  String get removeMember => 'Rimuovere membro?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Sei sicuro di voler rimuovere $displayName da questo gruppo?';
  }

  @override
  String get remove => 'Rimuovi';

  @override
  String memberRemoved(String displayName) {
    return '$displayName rimosso.';
  }

  @override
  String get leaveGroup => 'Lasciare il gruppo?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Sei sicuro di voler lasciare \"$groupName\"?';
  }

  @override
  String get leave => 'Lascia';

  @override
  String get leftGroupSuccess => 'Hai lasciato il gruppo.';

  @override
  String get deleteGroup => 'Eliminare il gruppo?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Sei sicuro di voler eliminare permanentemente \"$groupName\"? Questa azione non può essere annullata.';
  }

  @override
  String get delete => 'Elimina';

  @override
  String get deleteGroupSuccess => 'Gruppo eliminato con successo.';

  @override
  String groupCodeLabel(String code) {
    return 'Codice: $code';
  }

  @override
  String get codeCopied => 'Codice copiato negli appunti!';

  @override
  String get manageMembers => 'Gestisci membri';

  @override
  String get deleteGroupMenu => 'Elimina gruppo';

  @override
  String get leaveGroupMenu => 'Lascia gruppo';

  @override
  String memberCount(int count, int max) {
    return '$count/$max membri';
  }

  @override
  String get freeUserGroupLimit =>
      'Gli utenti gratuiti possono creare solo un gruppo. Passa a Premium per creare gruppi illimitati!';

  @override
  String get createGroup => 'Crea un nuovo gruppo';

  @override
  String get groupNamePlaceholder => 'Nome del gruppo, es. Gruppo di francese';

  @override
  String get selectLanguagePlaceholder => 'Seleziona una lingua';

  @override
  String get groupCreateSuccess => 'Gruppo creato con successo!';

  @override
  String get pleaseSelectLanguage => 'Seleziona una lingua.';

  @override
  String get groupNameSuffixError =>
      'Il nome deve finire con \' Group\' (es. \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Il nome non corrisponde a una lingua supportata';

  @override
  String get groupNamePrefixError =>
      'Il nome deve iniziare con una lingua supportata (es. \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Unisciti a LinguaLeap';

  @override
  String get joinSubtitle => 'Crea un account per iniziare il tuo viaggio.';

  @override
  String get fullNamePlaceholder => 'Nome completo / Username';

  @override
  String get usernameRequired => 'Lo username è richiesto';

  @override
  String get usernameTaken => 'Username già esistente';

  @override
  String get emailRequired => 'L\'email è richiesta';

  @override
  String get invalidEmail => 'Indirizzo email non valido';

  @override
  String get emailExists => 'L\'email esiste già';

  @override
  String get passwordRequired => 'La password è richiesta';

  @override
  String get passwordMinLength =>
      'La password deve essere di almeno 6 caratteri';

  @override
  String get passwordsDoNotMatch => 'Le password non corrispondono';

  @override
  String get registrationSuccessMessage =>
      'Congratulazioni! Ti sei registrato con successo.\nClicca Ok per continuare';

  @override
  String get createAccountButton => 'CREA ACCOUNT';

  @override
  String get joinWith => 'Iscriviti con:';

  @override
  String get alreadyHaveAccount => 'Hai già un account? ';

  @override
  String get logIn => 'Accedi';

  @override
  String get errorTitle => 'Errore';

  @override
  String get messageTitle => 'Messaggio';

  @override
  String get opponentDeclined =>
      'L\'avversario ha rifiutato la sfida in questo momento. Riprova più tardi.';

  @override
  String get globalMatchInvite => 'Invito a un match globale!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName ti ha sfidato a un match di livello $strength in $language su \"$topic\"!';
  }

  @override
  String get acceptChallenge => 'Accetta sfida';

  @override
  String get globalMatchAwaiting => 'In attesa di match globale';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Gioca con qualcuno del tuo livello in $language.';
  }

  @override
  String get voiceGameReady => 'Gioco vocale pronto!';

  @override
  String get voiceGameReadySubtitle =>
      'I membri del tuo gruppo hanno iniziato un match. Entra ora per guadagnare punti!';

  @override
  String get joinMatch => 'Unisciti al match';

  @override
  String get friendlyMatchAwaiting => 'In attesa di match amichevole';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Guadagna +10 punti per ogni frase corretta.';

  @override
  String get startingGame => 'Avvio del gioco...';

  @override
  String get startGameDialogDescription =>
      'Seleziona un argomento, una lezione e scegli con chi vuoi giocare dal tuo gruppo.';

  @override
  String get topicLabel => 'Argomento';

  @override
  String get lessonLabel => 'Lezione';

  @override
  String get selectDifficulty => 'Seleziona difficoltà';

  @override
  String get selectFriendlyPlayers => 'Seleziona giocatori amichevoli (2-5)';

  @override
  String get liveInChat => 'Live in Chat';

  @override
  String get away => 'Assente';

  @override
  String get findMatch => 'TROVA MATCH';

  @override
  String get friendly => 'AMICHEVOLE';

  @override
  String get errorSelectTopicStrength => 'Seleziona un argomento e la forza.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Seleziona un argomento, una lezione e la forza.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Seleziona almeno 2 giocatori per iniziare.';

  @override
  String get voiceGameRulesTitle => 'Regole del gioco vocale';

  @override
  String get voiceGameRulesDescription =>
      'Rivedi le regole del gioco e i dettagli del punteggio qui sotto.';

  @override
  String get gotIt => 'Ricevuto!';

  @override
  String get findMatchRuleTitle => 'Trova match';

  @override
  String get findMatchRuleDescription =>
      'Sfida avversari casuali a livello globale che sono al tuo stesso livello e studiano lo stesso argomento.';

  @override
  String get friendlyRuleTitle => 'Amichevole';

  @override
  String get friendlyRuleDescription =>
      'Gioca direttamente con membri selezionati del tuo gruppo attuale.';

  @override
  String get scoringRuleTitle => 'Punteggio';

  @override
  String get scoringRuleDescription =>
      'Guadagna +10 punti per ogni corrispondenza fonetica corretta o traduzione accurata convalidata dall\'IA.';

  @override
  String get turnsRuleTitle => 'Turni';

  @override
  String get turnsRuleDescription =>
      'I giocatori fanno a turno per parlare. Cattura la tua voce usando il microfono per la convalida in tempo reale.';

  @override
  String get prerequisiteRuleTitle => 'Prerequisito';

  @override
  String get prerequisiteRuleDescription =>
      'Consigliamo di completare le lezioni del \"Percorso di apprendimento\" per un argomento prima di giocare per assicurarsi di avere il vocabolario richiesto.';

  @override
  String get difficultyRuleTitle => 'Difficoltà';

  @override
  String get difficultyRuleDescription =>
      'I prompt del gioco vengono impostati automaticamente in base alla tua attuale forza linguistica (Principiante, Intermedio o Pro).';

  @override
  String get fairplayRuleTitle => 'Fairplay';

  @override
  String get fairplayRuleDescription =>
      'Per mantenere il gioco divertente ed efficace, evita di usare strumenti di traduzione esterni o dizionari durante il gioco.';

  @override
  String get cancellationRuleTitle => 'Cancellazione';

  @override
  String get cancellationRuleDescription =>
      'Puoi rifiutare o annullare gli inviti ai match in qualsiasi momento. L\'annullamento di una sessione attiva interrompe il gioco per tutti i giocatori.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'Live ora:';

  @override
  String get severalTyping => 'Diverse persone stanno scrivendo...';

  @override
  String oneTyping(String name) {
    return '$name sta scrivendo...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 e $name2 stanno scrivendo...';
  }

  @override
  String get typeMessagePlaceholder => 'Scrivi un messaggio...';

  @override
  String replyingTo(String name) {
    return 'Risposta a $name';
  }

  @override
  String get translationInstruction =>
      'tocca la chat una volta per vedere la traduzione. \ndoppio tocco per chiudere la traduzione';

  @override
  String get editMessageTitle => 'Modifica messaggio';

  @override
  String get editMessagePlaceholder => 'Modifica il tuo messaggio...';

  @override
  String get save => 'Salva';

  @override
  String get cannotSave => 'Impossibile salvare';

  @override
  String get messageEmptyError => 'Il messaggio non può essere vuoto.';

  @override
  String get speak => 'Parla';

  @override
  String get reply => 'Rispondi';

  @override
  String get edit => 'Modifica';

  @override
  String get copy => 'Copia';

  @override
  String get translating => 'Traduzione in corso...';

  @override
  String get unknownUser => 'Utente sconosciuto';

  @override
  String get originalSender => 'Mittente originale';

  @override
  String get checking => 'controllo...';

  @override
  String get edited => '(modificato)';

  @override
  String get gameCancelled => 'Gioco annullato. Ritorno alla chat...';

  @override
  String get initializingContent =>
      'Inizializzazione del contenuto del gioco...';

  @override
  String get yourTurn => 'Tocca a te!';

  @override
  String waitingForPlayer(int index) {
    return 'In attesa del Giocatore $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Traduci in $language:';
  }

  @override
  String get listening => 'In ascolto...';

  @override
  String get analyzing => 'Analisi in corso...';

  @override
  String get correct => 'CORRETTO!';

  @override
  String get incorrect => 'NON CORRETTO';

  @override
  String get pointsAdded => '+10 Punti';

  @override
  String get congratulations => 'CONGRATULAZIONI!';

  @override
  String get gameOver => 'FINE GIOCO';

  @override
  String get itsADraw => 'È UN PAREGGIO!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames VINCE!';
  }

  @override
  String get player => 'Giocatore';

  @override
  String get backToChat => 'TORNA ALLA CHAT';

  @override
  String get playAgain => 'GIOCA ANCORA';

  @override
  String get microphonePermission => 'Permesso microfono';

  @override
  String get micPermissionDetailed =>
      'Il permesso del microfono è richiesto per giocare al gioco vocale. Abilitalo nelle impostazioni del dispositivo.';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get micPermissionRequired =>
      'Il permesso del microfono è richiesto per giocare al gioco vocale.';

  @override
  String get speechNotEnabled =>
      'Sintesi vocale non abilitata o già in ascolto.';

  @override
  String get micAlreadyActive => 'Microfono già attivo.';

  @override
  String get speechInitFailed =>
      'Inizializzazione del riconoscimento vocale fallita o non consentita.';

  @override
  String get gameSessionEnded => 'Sessione di gioco terminata';

  @override
  String get gameSessionEndedDescription =>
      'Questa sessione di gioco è stata annullata o chiusa da un giocatore.';

  @override
  String get findNewMatch => 'Trova nuovo match';

  @override
  String get endGame => 'Terminare gioco?';

  @override
  String get endGameConfirm =>
      'Sei sicuro di voler annullare questo gioco attivo?';

  @override
  String get keepPlaying => 'Continua a giocare';

  @override
  String get cancelGame => 'Annulla gioco';

  @override
  String playerLeftGame(String name) {
    return '$name ha lasciato il gioco.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Domanda $count di 10';
  }

  @override
  String get globalMatchmakingTitle => 'Matchmaking globale';

  @override
  String get opponentFound => 'Avversario trovato!';

  @override
  String get challengeReceived => 'Sfida ricevuta!';

  @override
  String get waitingForResponse => 'In attesa di risposta...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'In attesa che $name accetti...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name ti sta aspettando...';
  }

  @override
  String get you => 'Tu';

  @override
  String get opponent => 'Avversario';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Ricerca di partner $strength\nin $language...';
  }

  @override
  String get indexRequiredError =>
      'Indice richiesto. Controlla la console per il link.';

  @override
  String get connectionIssueRetrying => 'Problema di connessione. Riprovo...';

  @override
  String invitationSentTo(String name) {
    return 'Invito inviato a $name!';
  }

  @override
  String get failedToSendInvitation => 'Invio invito fallito.';

  @override
  String get matchAccepted => 'MATCH ACCETTATO!';

  @override
  String get preparingGame => 'Preparazione gioco...';

  @override
  String get tapProfileToInvite => 'Tocca un profilo nel web per invitarlo.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Argomento: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Password dimenticata?';

  @override
  String get forgotPasswordDescription =>
      'Non preoccuparti! Inserisci la tua email qui sotto per ricevere un link di ripristino password.';

  @override
  String get sendResetLink => 'INVIA LINK DI RIPRISTINO';

  @override
  String get backToLogin => '‹ Torna al Login';

  @override
  String get userProfileTitle => 'Profilo utente';

  @override
  String get about => 'Informazioni';

  @override
  String get noBioYet => 'Questo utente non ha ancora scritto una bio.';

  @override
  String get loading => 'Caricamento...';

  @override
  String get dismiss => 'Ignora';

  @override
  String get selectLanguageForContent =>
      'Seleziona una lingua per la generazione dei contenuti.';

  @override
  String get setLanguageLevelPrompt =>
      'Imposta prima il tuo livello linguistico dal profilo.';

  @override
  String get generatingQuestions => 'Generazione di nuove domande...';

  @override
  String get noQuestionsYet => 'Ancora nessuna domanda';

  @override
  String get noQuestionsFoundDescription =>
      'Non abbiamo trovato domande per il tuo livello attuale. Clicca sotto per generare nuovi contenuti!';

  @override
  String get generateContent => 'GENERA CONTENUTO';

  @override
  String questionProgress(int index, int total) {
    return 'DOMANDA $index DI $total';
  }

  @override
  String get continueLabel => 'CONTINUA';

  @override
  String get checkAnswer => 'CONTROLLA RISPOSTA';

  @override
  String get gotItLabel => 'RICEVUTO';

  @override
  String correctAnswerLabel(String answer) {
    return 'Risposta corretta: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Abbiamo salvato i tuoi progressi per $lesson. Vuoi continuare o ricominciare?';
  }

  @override
  String get continueQuiz => 'CONTINUA QUIZ';

  @override
  String get startOver => 'RICOMINCIA';

  @override
  String get levelUpSuccess => 'Hai appena migliorato le tue abilità!';

  @override
  String get accuracy => 'PRECISIONE';

  @override
  String get points => 'PUNTI';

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
