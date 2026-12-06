// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get welcomeBack => 'Willkommen zurück!';

  @override
  String get loginToContinue =>
      'Melden Sie sich an, um Ihre Reise fortzusetzen.';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get loginButton => 'ANMELDEN';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get dontHaveAccount => 'Haben Sie noch kein Konto?';

  @override
  String get signUp => 'Registrieren';

  @override
  String get selectLanguage => 'Sprache wählen';

  @override
  String get continueWith => 'ODER WEITER MIT';

  @override
  String get selectLanguageLevel => 'Wählen Sie Ihr Sprachniveau';

  @override
  String get freeUserLevelLock =>
      'Kostenlose Nutzer sind auf das Anfängerniveau beschränkt. Upgrade auf Premium für höhere Schwierigkeitsgrade!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Auf Premium upgraden';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get resumeLessons => 'Lektionen fortsetzen';

  @override
  String get resumeLessonsSubtitle =>
      'Machen Sie genau dort weiter, wo Sie in Ihren Solo-Lektionen aufgehört haben.';

  @override
  String get deactivateTopic => 'Thema deaktivieren';

  @override
  String get deactivateTopicSubtitle =>
      'Pausieren Sie Ihren Fortschritt und entfernen Sie dies aus dem aktiven Studium.';

  @override
  String get areYouSure => 'Sind Sie sicher?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Dies wird \'$topic\' aus Ihrer aktiven Studienliste entfernen. Sie können es jederzeit wieder aktivieren.';
  }

  @override
  String get deactivate => 'Deaktivieren';

  @override
  String topicDeactivated(String topic) {
    return '$topic deaktiviert';
  }

  @override
  String get maybeLater => 'Vielleicht später';

  @override
  String get startLearning => 'Lernen beginnen';

  @override
  String get chooseExperience =>
      'Wählen Sie die Lernerfahrung, die am besten zu Ihren Zielen passt.';

  @override
  String get soloJourney => 'Solo-Reise';

  @override
  String get soloJourneySubtitle =>
      'Meistern Sie die Grundlagen in Ihrem eigenen Tempo.';

  @override
  String get groupChallenge => 'Gruppen-Herausforderung';

  @override
  String get groupChallengeSubtitle =>
      'Arbeiten Sie mit anderen Lernenden zusammen und messen Sie sich mit ihnen.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic zum Gruppenstudium hinzugefügt!';
  }

  @override
  String get fullImmersion => 'Vollständiges Eintauchen';

  @override
  String get fullImmersionSubtitle =>
      'Der effektivste Weg. Enthält Solo + Gruppe.';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get recommended => 'Empfohlen';

  @override
  String get missedTopics => 'Verpasste Themen';

  @override
  String get missedMessages => 'Verpasste Nachrichten';

  @override
  String get newTopic => 'NEUES THEMA';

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
  String get noLearningTopics => 'Keine Lernthemen verfügbar.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Willkommen zurück,';

  @override
  String get upgradeNow => 'Jetzt upgraden';

  @override
  String get freeUserTopicLimit =>
      'Kostenlose Nutzer können nur Standardthemen verwenden. Upgrade, um eigene benutzerdefinierte Lernthemen zu erstellen!';

  @override
  String get profileTitle => 'Profil';

  @override
  String get userNotFound => 'Benutzerprofil nicht gefunden.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% bis zum nächsten Level';
  }

  @override
  String get strength => 'Stärke';

  @override
  String get learning => 'Lernen';

  @override
  String get noLanguagesSelected => 'Keine Sprachen ausgewählt';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signingOut => 'Abmeldung...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Erzählen Sie der Community etwas über sich...';

  @override
  String get editBio => 'Bio bearbeiten';

  @override
  String get saveBio => 'Bio speichern';

  @override
  String get bioLimitError =>
      'Der Bereich \'Über mich\' darf 150 Zeichen nicht überschreiten';

  @override
  String get bioUpdateSuccess => 'Bio erfolgreich aktualisiert';

  @override
  String get profilePictureUpdateSuccess => 'Profilbild aktualisiert!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Bildaktualisierung fehlgeschlagen: $error';
  }

  @override
  String get location => 'Standort';

  @override
  String get noLocationSet => 'Kein Standort festgelegt';

  @override
  String get locationMatchmakingPrompt =>
      'Legen Sie Ihren Standort fest, um im Matchmaking zu erscheinen';

  @override
  String locationUpdateSuccess(String country) {
    return 'Standort aktualisiert auf $country';
  }

  @override
  String get locationGpsError =>
      'Standort konnte nicht ermittelt werden. Bitte überprüfen Sie Ihre GPS-Einstellungen.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get themeMode => 'Design-Modus';

  @override
  String get lightTheme => 'Helles Design';

  @override
  String get darkTheme => 'Dunkles Design';

  @override
  String get languageLevel => 'Sprachniveau';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String get editLearningLanguages => 'Lern-Sprachen bearbeiten';

  @override
  String get noLanguagesSelectedYet => 'Noch keine Sprachen ausgewählt.';

  @override
  String get dailyReminders => 'Tägliche Lern-Erinnerungen';

  @override
  String get dailyRemindersSubtitle =>
      'Erhalten Sie tägliche Übungssätze für Ihre Themen';

  @override
  String get dailyRemindersEnabled => 'Tägliche Erinnerungen aktiviert';

  @override
  String get dailyRemindersDisabled => 'Tägliche Erinnerungen deaktiviert';

  @override
  String get locationDiscoverability => 'Standort-Sichtbarkeit';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Anderen erlauben, Ihren Standort in Match Web zu sehen';

  @override
  String get locationDiscoverabilityEnabled =>
      'Standort-Sichtbarkeit aktiviert';

  @override
  String get locationDiscoverabilityDisabled =>
      'Standort-Sichtbarkeit deaktiviert';

  @override
  String get deactivateAccount => 'Konto deaktivieren';

  @override
  String get deactivateAccountConfirm =>
      'Sind Sie sicher? Diese Aktion ist dauerhaft und Sie können sich nicht mehr in Ihr Konto einloggen.';

  @override
  String get deactivatingAccount => 'Konto wird deaktiviert...';

  @override
  String deactivateAccountError(String error) {
    return 'Deaktivierung fehlgeschlagen: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Höhere Level sind gesperrt. Upgrade auf Premium, um den Schwierigkeitsgrad zu ändern!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Sprachniveau auf $strength aktualisiert';
  }

  @override
  String get myGroups => 'Meine Gruppen';

  @override
  String get joinGroup => 'Einer Gruppe beitreten';

  @override
  String get join => 'Beitreten';

  @override
  String get enterGroupCode => 'Gruppencode eingeben';

  @override
  String get joinGroupSuccess => 'Erfolgreich der Gruppe beigetreten!';

  @override
  String get noGroupsJoined =>
      'Du bist noch in keiner Gruppe.\nErstelle eine, um loszulegen!';

  @override
  String get newGroup => 'NEUE GRUPPE';

  @override
  String pendingInvitations(int count) {
    return 'Ausstehende Einladungen ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Sprache: $language';
  }

  @override
  String get decline => 'Ablehnen';

  @override
  String get accept => 'Annehmen';

  @override
  String get joinedGroupSuccess => 'Erfolgreich der Gruppe beigetreten!';

  @override
  String inviteToGroup(String groupName) {
    return 'Zu $groupName einladen';
  }

  @override
  String get searchByPlaceholder => 'Suche nach Name oder E-Mail...';

  @override
  String get typeToFindUsers => 'Tippen, um Benutzer zu finden';

  @override
  String get noUsersMatched => 'Keine Benutzer entsprechen Ihrer Suche';

  @override
  String get invite => 'Einladen';

  @override
  String invitationSent(String displayName) {
    return 'Einladung an $displayName gesendet!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Mitglieder von $groupName';
  }

  @override
  String get creator => 'Ersteller';

  @override
  String get member => 'Mitglied';

  @override
  String get removeMember => 'Mitglied entfernen?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Sind Sie sicher, dass Sie $displayName aus dieser Gruppe entfernen möchten?';
  }

  @override
  String get remove => 'Entfernen';

  @override
  String memberRemoved(String displayName) {
    return '$displayName entfernt.';
  }

  @override
  String get leaveGroup => 'Gruppe verlassen?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Sind Sie sicher, dass Sie \"$groupName\" verlassen möchten?';
  }

  @override
  String get leave => 'Verlassen';

  @override
  String get leftGroupSuccess => 'Sie haben die Gruppe verlassen.';

  @override
  String get deleteGroup => 'Gruppe löschen?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Sind Sie sicher, dass Sie \"$groupName\" dauerhaft löschen möchten? Diese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get delete => 'Löschen';

  @override
  String get deleteGroupSuccess => 'Gruppe erfolgreich gelöscht.';

  @override
  String groupCodeLabel(String code) {
    return 'Code: $code';
  }

  @override
  String get codeCopied => 'Code in die Zwischenablage kopiert!';

  @override
  String get manageMembers => 'Mitglieder verwalten';

  @override
  String get deleteGroupMenu => 'Gruppe löschen';

  @override
  String get leaveGroupMenu => 'Gruppe verlassen';

  @override
  String memberCount(int count, int max) {
    return '$count/$max Mitglieder';
  }

  @override
  String get freeUserGroupLimit =>
      'Kostenlose Nutzer können nur eine Gruppe erstellen. Upgrade, um unbegrenzt Gruppen zu erstellen!';

  @override
  String get createGroup => 'Eine neue Gruppe erstellen';

  @override
  String get groupNamePlaceholder => 'Gruppenname z.B. Französisch-Gruppe';

  @override
  String get selectLanguagePlaceholder => 'Wählen Sie eine Sprache';

  @override
  String get groupCreateSuccess => 'Gruppe erfolgreich erstellt!';

  @override
  String get pleaseSelectLanguage => 'Bitte wählen Sie eine Sprache.';

  @override
  String get groupNameSuffixError =>
      'Der Name muss auf \' Group\' enden (z.B. \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Name stimmt nicht mit einer unterstützten Sprache überein';

  @override
  String get groupNamePrefixError =>
      'Der Name muss mit einer unterstützten Sprache beginnen (z.B. \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'LinguaLeap beitreten';

  @override
  String get joinSubtitle =>
      'Erstellen Sie ein Konto, um Ihre Reise zu beginnen.';

  @override
  String get fullNamePlaceholder => 'Vollständiger Name / Benutzername';

  @override
  String get usernameRequired => 'Benutzername ist erforderlich';

  @override
  String get usernameTaken => 'Benutzername bereits vergeben';

  @override
  String get emailRequired => 'E-Mail ist erforderlich';

  @override
  String get invalidEmail => 'Ungültige E-Mail-Adresse';

  @override
  String get emailExists => 'E-Mail existiert bereits';

  @override
  String get passwordRequired => 'Passwort ist erforderlich';

  @override
  String get passwordMinLength =>
      'Das Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein';

  @override
  String get registrationSuccessMessage =>
      'Herzlichen Glückwunsch! Sie haben sich erfolgreich registriert.\nKlicken Sie auf Ok, um fortzufahren';

  @override
  String get createAccountButton => 'KONTO ERSTELLEN';

  @override
  String get joinWith => 'Beitreten mit:';

  @override
  String get alreadyHaveAccount => 'Haben Sie bereits ein Konto? ';

  @override
  String get logIn => 'Einloggen';

  @override
  String get errorTitle => 'Fehler';

  @override
  String get messageTitle => 'Nachricht';

  @override
  String get opponentDeclined =>
      'Der Gegner hat das Match dieses Mal abgelehnt. Versuchen Sie es später erneut.';

  @override
  String get globalMatchInvite => 'Globale Match-Einladung!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName hat Sie zu einem $strength-Match auf \"$topic\" in $language herausgefordert!';
  }

  @override
  String get acceptChallenge => 'Herausforderung annehmen';

  @override
  String get globalMatchAwaiting => 'Globales Match wartet';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Spielen Sie mit jemandem auf Ihrem Niveau in $language.';
  }

  @override
  String get voiceGameReady => 'Sprachspiel bereit!';

  @override
  String get voiceGameReadySubtitle =>
      'Ihre Gruppenmitglieder haben ein Match gestartet. Steigen Sie jetzt ein, um Punkte zu verdienen!';

  @override
  String get joinMatch => 'Match beitreten';

  @override
  String get friendlyMatchAwaiting => 'Freundschaftsspiel wartet';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Verdienen Sie +10 Punkte für jede richtige Phrase.';

  @override
  String get startingGame => 'Spiel wird gestartet...';

  @override
  String get startGameDialogDescription =>
      'Wählen Sie ein Thema, eine Lektion und wählen Sie aus Ihrer Gruppe aus, mit wem Sie spielen möchten.';

  @override
  String get topicLabel => 'Thema';

  @override
  String get lessonLabel => 'Lektion';

  @override
  String get selectDifficulty => 'Schwierigkeitsgrad wählen';

  @override
  String get selectFriendlyPlayers => 'Freundliche Spieler auswählen (2-5)';

  @override
  String get liveInChat => 'Live im Chat';

  @override
  String get away => 'Abwesend';

  @override
  String get findMatch => 'MATCH FINDEN';

  @override
  String get friendly => 'FREUNDLICH';

  @override
  String get errorSelectTopicStrength =>
      'Bitte wählen Sie ein Thema und die Stärke.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Bitte wählen Sie ein Thema, eine Lektion und die Stärke.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Wählen Sie mindestens 2 Spieler aus, um zu starten.';

  @override
  String get voiceGameRulesTitle => 'Regeln für Sprachspiele';

  @override
  String get voiceGameRulesDescription =>
      'Bitte überprüfen Sie die Spielregeln und Details zur Punktevergabe unten.';

  @override
  String get gotIt => 'Verstanden!';

  @override
  String get findMatchRuleTitle => 'Match finden';

  @override
  String get findMatchRuleDescription =>
      'Fordern Sie zufällige Gegner weltweit heraus, die auf dem gleichen Niveau wie Sie sind und das gleiche Thema studieren.';

  @override
  String get friendlyRuleTitle => 'Freundlich';

  @override
  String get friendlyRuleDescription =>
      'Spielen Sie direkt mit ausgewählten Mitgliedern Ihrer aktuellen Gruppe.';

  @override
  String get scoringRuleTitle => 'Punktevergabe';

  @override
  String get scoringRuleDescription =>
      'Verdienen Sie +10 Punkte für jede korrekte phonetische Übereinstimmung oder genaue Übersetzung, die von der KI validiert wurde.';

  @override
  String get turnsRuleTitle => 'Züge';

  @override
  String get turnsRuleDescription =>
      'Die Spieler sprechen abwechselnd. Erfassen Sie Ihre Stimme mit dem Mikrofon für eine Echtzeit-Validierung.';

  @override
  String get prerequisiteRuleTitle => 'Voraussetzung';

  @override
  String get prerequisiteRuleDescription =>
      'Wir empfehlen, die Lektionen des \"Lernpfads\" für ein Thema abzuschließen, bevor Sie spielen, um sicherzustellen, dass Sie über den erforderlichen Wortschatz verfügen.';

  @override
  String get difficultyRuleTitle => 'Schwierigkeit';

  @override
  String get difficultyRuleDescription =>
      'Spielaufforderungen werden automatisch basierend auf Ihrer aktuellen Sprachstärke (Anfänger, Fortgeschritten oder Pro) festgelegt.';

  @override
  String get fairplayRuleTitle => 'Fairplay';

  @override
  String get fairplayRuleDescription =>
      'Um den Spielspaß und die Effektivität zu erhalten, vermeiden Sie die Verwendung externer Übersetzungswerkzeuge oder Wörterbücher während des Spiels.';

  @override
  String get cancellationRuleTitle => 'Stornierung';

  @override
  String get cancellationRuleDescription =>
      'Sie können Match-Einladungen jederzeit ablehnen oder stornieren. Das Abbrechen einer aktiven Sitzung beendet das Spiel für alle Spieler.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'Jetzt live:';

  @override
  String get severalTyping => 'Mehrere Personen schreiben...';

  @override
  String oneTyping(String name) {
    return '$name schreibt...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 und $name2 schreiben...';
  }

  @override
  String get typeMessagePlaceholder => 'Nachricht eingeben...';

  @override
  String replyingTo(String name) {
    return 'Antworten auf $name';
  }

  @override
  String get translationInstruction =>
      'Einmal auf den Chat tippen, um die Übersetzung zu sehen. \nDoppeltippen, um die Übersetzung zu schließen';

  @override
  String get editMessageTitle => 'Nachricht bearbeiten';

  @override
  String get editMessagePlaceholder => 'Bearbeiten Sie Ihre Nachricht...';

  @override
  String get save => 'Speichern';

  @override
  String get cannotSave => 'Speichern nicht möglich';

  @override
  String get messageEmptyError => 'Die Nachricht darf nicht leer sein.';

  @override
  String get speak => 'Sprechen';

  @override
  String get reply => 'Antworten';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get copy => 'Kopieren';

  @override
  String get translating => 'Wird übersetzt...';

  @override
  String get unknownUser => 'Unbekannter Benutzer';

  @override
  String get originalSender => 'Ursprünglicher Absender';

  @override
  String get checking => 'wird geprüft...';

  @override
  String get edited => '(bearbeitet)';

  @override
  String get gameCancelled => 'Spiel abgebrochen. Rückkehr zum Chat...';

  @override
  String get initializingContent => 'Spielinhalt wird initialisiert...';

  @override
  String get yourTurn => 'Du bist dran!';

  @override
  String waitingForPlayer(int index) {
    return 'Warten auf Spieler $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'In $language übersetzen:';
  }

  @override
  String get listening => 'Hören...';

  @override
  String get analyzing => 'Analysieren...';

  @override
  String get correct => 'RICHTIG!';

  @override
  String get incorrect => 'FALSCH';

  @override
  String get pointsAdded => '+10 Punkte';

  @override
  String get congratulations => 'HERZLICHEN GLÜCKWUNSCH!';

  @override
  String get gameOver => 'SPIEL VORBEI';

  @override
  String get itsADraw => 'UNENTSCHIEDEN!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames GEWINNT!';
  }

  @override
  String get player => 'Spieler';

  @override
  String get backToChat => 'ZURÜCK ZUM CHAT';

  @override
  String get playAgain => 'NOCHMAL SPIELEN';

  @override
  String get microphonePermission => 'Mikrofon-Berechtigung';

  @override
  String get micPermissionDetailed =>
      'Die Mikrofon-Berechtigung ist erforderlich, um das Sprachspiel zu spielen. Bitte aktivieren Sie diese in Ihren Geräteeinstellungen.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get micPermissionRequired =>
      'Die Mikrofon-Berechtigung ist erforderlich, um das Sprachspiel zu spielen.';

  @override
  String get speechNotEnabled =>
      'Sprache nicht aktiviert oder es wird bereits zugehört.';

  @override
  String get micAlreadyActive => 'Mikrofon bereits aktiv.';

  @override
  String get speechInitFailed =>
      'Initialisierung der Spracherkennung fehlgeschlagen oder nicht erlaubt.';

  @override
  String get gameSessionEnded => 'Spielrunde beendet';

  @override
  String get gameSessionEndedDescription =>
      'Diese Spielrunde wurde von einem Spieler abgebrochen oder geschlossen.';

  @override
  String get findNewMatch => 'Neues Match finden';

  @override
  String get endGame => 'Spiel beenden?';

  @override
  String get endGameConfirm =>
      'Sind Sie sicher, dass Sie dieses aktive Spiel abbrechen möchten?';

  @override
  String get keepPlaying => 'Weiter spielen';

  @override
  String get cancelGame => 'Spiel abbrechen';

  @override
  String playerLeftGame(String name) {
    return '$name hat das Spiel verlassen.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Frage $count von 10';
  }

  @override
  String get globalMatchmakingTitle => 'Globales Matchmaking';

  @override
  String get opponentFound => 'Gegner gefunden!';

  @override
  String get challengeReceived => 'Herausforderung erhalten!';

  @override
  String get waitingForResponse => 'Warten auf Antwort...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Warten auf Annahme durch $name...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name wartet auf dich...';
  }

  @override
  String get you => 'Du';

  @override
  String get opponent => 'Gegner';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Suche nach $strength-Partnern\nin $language...';
  }

  @override
  String get indexRequiredError =>
      'Index erforderlich. Bitte überprüfen Sie Ihre Konsole für den Link.';

  @override
  String get connectionIssueRetrying => 'Verbindungsproblem. Neuer Versuch...';

  @override
  String invitationSentTo(String name) {
    return 'Einladung an $name gesendet!';
  }

  @override
  String get failedToSendInvitation =>
      'Einladung konnte nicht gesendet werden.';

  @override
  String get matchAccepted => 'MATCH ANGENOMMEN!';

  @override
  String get preparingGame => 'Spiel wird vorbereitet...';

  @override
  String get tapProfileToInvite =>
      'Tippen Sie auf ein Profil im Netz, um es einzuladen.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Thema: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Passwort vergessen?';

  @override
  String get forgotPasswordDescription =>
      'Keine Sorge! Geben Sie unten Ihre E-Mail-Adresse ein, um einen Link zum Zurücksetzen des Passworts zu erhalten.';

  @override
  String get sendResetLink => 'LINK ZUM ZURÜCKSETZEN SENDEN';

  @override
  String get backToLogin => '‹ Zurück zum Login';

  @override
  String get userProfileTitle => 'Benutzerprofil';

  @override
  String get about => 'Über';

  @override
  String get noBioYet => 'Dieser Benutzer hat noch keine Bio geschrieben.';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get dismiss => 'Verwerfen';

  @override
  String get selectLanguageForContent =>
      'Wählen Sie eine Sprache für die Inhaltsgenerierung.';

  @override
  String get setLanguageLevelPrompt =>
      'Bitte legen Sie zuerst Ihr Sprachniveau in Ihrem Profil fest.';

  @override
  String get generatingQuestions => 'Neue Fragen werden generiert...';

  @override
  String get noQuestionsYet => 'Noch keine Fragen';

  @override
  String get noQuestionsFoundDescription =>
      'Wir konnten keine Fragen für dein aktuelles Level finden. Klicke unten, um frische Inhalte zu generieren!';

  @override
  String get generateContent => 'INHALT GENERIEREN';

  @override
  String questionProgress(int index, int total) {
    return 'FRAGE $index VON $total';
  }

  @override
  String get continueLabel => 'WEITER';

  @override
  String get checkAnswer => 'ANTWORT PRÜFEN';

  @override
  String get gotItLabel => 'VERSTANDEN';

  @override
  String correctAnswerLabel(String answer) {
    return 'Richtige Antwort: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Wir haben deinen Fortschritt für $lesson gespeichert. Möchtest du fortfahren oder von vorne beginnen?';
  }

  @override
  String get continueQuiz => 'QUIZ FORTSETZEN';

  @override
  String get startOver => 'VON VORNE BEGINNEN';

  @override
  String get levelUpSuccess => 'Du hast gerade deine Fähigkeiten verbessert!';

  @override
  String get accuracy => 'GENAUIGKEIT';

  @override
  String get points => 'PUNKTE';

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
