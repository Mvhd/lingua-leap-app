// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get welcomeBack => 'Bon retour !';

  @override
  String get loginToContinue => 'Connectez-vous pour continuer votre voyage.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get loginButton => 'CONNEXION';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get dontHaveAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get continueWith => 'OU CONTINUER AVEC';

  @override
  String get selectLanguageLevel => 'Choisissez votre niveau de langue';

  @override
  String get freeUserLevelLock =>
      'Les utilisateurs gratuits sont limités au niveau Débutant. Passez à Premium pour une difficulté plus élevée !';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Passer à Premium';

  @override
  String get cancel => 'Annuler';

  @override
  String get upgrade => 'Mettre à niveau';

  @override
  String get resumeLessons => 'Reprendre les leçons';

  @override
  String get resumeLessonsSubtitle =>
      'Reprenez là où vous vous étiez arrêté dans vos leçons en solo.';

  @override
  String get deactivateTopic => 'Désactiver le sujet';

  @override
  String get deactivateTopicSubtitle =>
      'Mettez votre progression en pause et retirez ceci de vos études actives.';

  @override
  String get areYouSure => 'Êtes-vous sûr ?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Ceci retirera \'$topic\' de votre liste d\'étude active. Vous pouvez le réactiver à tout moment.';
  }

  @override
  String get deactivate => 'Désactiver';

  @override
  String topicDeactivated(String topic) {
    return '$topic désactivé';
  }

  @override
  String get maybeLater => 'Peut-être plus tard';

  @override
  String get startLearning => 'Commencer à apprendre';

  @override
  String get chooseExperience =>
      'Choisissez l\'expérience d\'apprentissage qui correspond le mieux à vos objectifs.';

  @override
  String get soloJourney => 'Voyage en solo';

  @override
  String get soloJourneySubtitle =>
      'Maîtrisez les bases à votre propre rythme.';

  @override
  String get groupChallenge => 'Défi de groupe';

  @override
  String get groupChallengeSubtitle =>
      'Collaborez et rivalisez avec d\'autres apprenants.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic ajouté à l\'étude de groupe !';
  }

  @override
  String get fullImmersion => 'Immersion totale';

  @override
  String get fullImmersionSubtitle =>
      'Le moyen le plus efficace. Comprend Solo + Groupe.';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get recommended => 'Recommandé';

  @override
  String get missedTopics => 'Sujets manqués';

  @override
  String get missedMessages => 'Messages manqués';

  @override
  String get newTopic => 'NOUVEAU SUJET';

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
  String get noLearningTopics => 'Aucun sujet d\'apprentissage disponible.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Bon retour,';

  @override
  String get upgradeNow => 'Mettre à niveau maintenant';

  @override
  String get freeUserTopicLimit =>
      'Les utilisateurs gratuits ne peuvent utiliser que les sujets par défaut. Passez à la version supérieure pour créer vos propres sujets d\'apprentissage personnalisés !';

  @override
  String get profileTitle => 'Profil';

  @override
  String get userNotFound => 'Profil utilisateur introuvable.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% vers le niveau suivant';
  }

  @override
  String get strength => 'Force';

  @override
  String get learning => 'Apprentissage';

  @override
  String get noLanguagesSelected => 'Aucune langue sélectionnée';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signingOut => 'Déconnexion...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Parlez de vous à la communauté...';

  @override
  String get editBio => 'Modifier la bio';

  @override
  String get saveBio => 'Enregistrer la bio';

  @override
  String get bioLimitError =>
      'La section À propos ne peut pas dépasser 150 caractères';

  @override
  String get bioUpdateSuccess => 'Bio mise à jour avec succès';

  @override
  String get profilePictureUpdateSuccess => 'Photo de profil mise à jour !';

  @override
  String profilePictureUpdateError(String error) {
    return 'Échec de la mise à jour de l\'image : $error';
  }

  @override
  String get location => 'Localisation';

  @override
  String get noLocationSet => 'Aucune localisation définie';

  @override
  String get locationMatchmakingPrompt =>
      'Définissez votre localisation pour apparaître dans le matchmaking';

  @override
  String locationUpdateSuccess(String country) {
    return 'Localisation mise à jour vers $country';
  }

  @override
  String get locationGpsError =>
      'Impossible de déterminer la localisation. Veuillez vérifier vos paramètres GPS.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get themeMode => 'Mode Thème';

  @override
  String get lightTheme => 'Thème clair';

  @override
  String get darkTheme => 'Thème sombre';

  @override
  String get languageLevel => 'Niveau de langue';

  @override
  String get notSet => 'Non défini';

  @override
  String get editLearningLanguages => 'Modifier les langues d\'apprentissage';

  @override
  String get noLanguagesSelectedYet =>
      'Aucune langue sélectionnée pour le moment.';

  @override
  String get dailyReminders => 'Rappels d\'apprentissage quotidiens';

  @override
  String get dailyRemindersSubtitle =>
      'Recevez des phrases d\'entraînement quotidiennes pour vos sujets';

  @override
  String get dailyRemindersEnabled => 'Rappels quotidiens activés';

  @override
  String get dailyRemindersDisabled => 'Rappels quotidiens désactivés';

  @override
  String get locationDiscoverability => 'Découvrabilité de la localisation';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Autoriser les autres à voir votre localisation dans Match Web';

  @override
  String get locationDiscoverabilityEnabled =>
      'Découvrabilité de la localisation activée';

  @override
  String get locationDiscoverabilityDisabled =>
      'Découvrabilité de la localisation désactivée';

  @override
  String get deactivateAccount => 'Désactiver le compte';

  @override
  String get deactivateAccountConfirm =>
      'Êtes-vous sûr ? Cette action est permanente et vous ne pourrez plus vous connecter à votre compte.';

  @override
  String get deactivatingAccount => 'Désactivation du compte...';

  @override
  String deactivateAccountError(String error) {
    return 'Échec de la désactivation : $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Les niveaux supérieurs sont verrouillés. Passez à Premium pour changer votre difficulté !';

  @override
  String languageLevelUpdated(String strength) {
    return 'Niveau de langue mis à jour à $strength';
  }

  @override
  String get myGroups => 'Mes groupes';

  @override
  String get joinGroup => 'Rejoindre un groupe';

  @override
  String get join => 'Rejoindre';

  @override
  String get enterGroupCode => 'Entrer le code du groupe';

  @override
  String get joinGroupSuccess => 'Groupe rejoint avec succès !';

  @override
  String get noGroupsJoined =>
      'Vous n\'êtes encore dans aucun groupe.\nCréez-en un pour commencer !';

  @override
  String get newGroup => 'NOUVEAU GROUPE';

  @override
  String pendingInvitations(int count) {
    return 'Invitations en attente ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Langue : $language';
  }

  @override
  String get decline => 'Décliner';

  @override
  String get accept => 'Accepter';

  @override
  String get joinedGroupSuccess => 'Groupe rejoint avec succès !';

  @override
  String inviteToGroup(String groupName) {
    return 'Inviter à $groupName';
  }

  @override
  String get searchByPlaceholder => 'Rechercher par nom ou e-mail...';

  @override
  String get typeToFindUsers => 'Tapez pour trouver des utilisateurs';

  @override
  String get noUsersMatched =>
      'Aucun utilisateur ne correspond à votre recherche';

  @override
  String get invite => 'Inviter';

  @override
  String invitationSent(String displayName) {
    return 'Invitation envoyée à $displayName !';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Membres de $groupName';
  }

  @override
  String get creator => 'Créateur';

  @override
  String get member => 'Membre';

  @override
  String get removeMember => 'Supprimer le membre ?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Êtes-vous sûr de vouloir supprimer $displayName de ce groupe ?';
  }

  @override
  String get remove => 'Supprimer';

  @override
  String memberRemoved(String displayName) {
    return '$displayName supprimé.';
  }

  @override
  String get leaveGroup => 'Quitter le groupe ?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Êtes-vous sûr de vouloir quitter \"$groupName\" ?';
  }

  @override
  String get leave => 'Quitter';

  @override
  String get leftGroupSuccess => 'Vous avez quitté le groupe.';

  @override
  String get deleteGroup => 'Supprimer le groupe ?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Êtes-vous sûr de vouloir supprimer définitivement \"$groupName\" ? Cette action est irréversible.';
  }

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteGroupSuccess => 'Groupe supprimé avec succès.';

  @override
  String groupCodeLabel(String code) {
    return 'Code : $code';
  }

  @override
  String get codeCopied => 'Code copié dans le presse-papiers !';

  @override
  String get manageMembers => 'Gérer les membres';

  @override
  String get deleteGroupMenu => 'Supprimer le groupe';

  @override
  String get leaveGroupMenu => 'Quitter le groupe';

  @override
  String memberCount(int count, int max) {
    return '$count/$max membres';
  }

  @override
  String get freeUserGroupLimit =>
      'Les utilisateurs gratuits ne peuvent créer qu\'un seul groupe. Passez à la version supérieure pour créer des groupes illimités !';

  @override
  String get createGroup => 'Créer un nouveau groupe';

  @override
  String get groupNamePlaceholder => 'Nom du groupe, ex: Groupe de Français';

  @override
  String get selectLanguagePlaceholder => 'Choisir une langue';

  @override
  String get groupCreateSuccess => 'Groupe créé avec succès !';

  @override
  String get pleaseSelectLanguage => 'Veuillez choisir une langue.';

  @override
  String get groupNameSuffixError =>
      'Le nom doit se terminer par \' Group\' (ex: \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Incohérence du nom avec une langue prise en charge';

  @override
  String get groupNamePrefixError =>
      'Le nom doit commencer par une langue prise en charge (ex: \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Rejoindre LinguaLeap';

  @override
  String get joinSubtitle => 'Créez un compte pour commencer votre voyage.';

  @override
  String get fullNamePlaceholder => 'Nom complet / Nom d\'utilisateur';

  @override
  String get usernameRequired => 'Le nom d\'utilisateur est requis';

  @override
  String get usernameTaken => 'Nom d\'utilisateur déjà pris';

  @override
  String get emailRequired => 'L\'e-mail est requis';

  @override
  String get invalidEmail => 'Adresse e-mail invalide';

  @override
  String get emailExists => 'L\'e-mail existe déjà';

  @override
  String get passwordRequired => 'Le mot de passe est requis';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit comporter au moins 6 caractères';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get registrationSuccessMessage =>
      'Félicitations ! Vous vous êtes inscrit avec succès.\nCliquez sur Ok pour continuer';

  @override
  String get createAccountButton => 'CRÉER UN COMPTE';

  @override
  String get joinWith => 'S\'inscrire avec :';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ? ';

  @override
  String get logIn => 'Se connecter';

  @override
  String get errorTitle => 'Erreur';

  @override
  String get messageTitle => 'Message';

  @override
  String get opponentDeclined =>
      'L\'adversaire a décliné le match pour le moment. Réessayez plus tard.';

  @override
  String get globalMatchInvite => 'Invitation à un match mondial !';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName vous a défié pour un match de niveau $strength en $language sur \"$topic\" !';
  }

  @override
  String get acceptChallenge => 'Accepter le défi';

  @override
  String get globalMatchAwaiting => 'Match mondial en attente';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Jouez avec quelqu\'un de votre niveau en $language.';
  }

  @override
  String get voiceGameReady => 'Jeu vocal prêt !';

  @override
  String get voiceGameReadySubtitle =>
      'Les membres de votre groupe ont commencé un match. Rejoignez-les maintenant pour gagner des points !';

  @override
  String get joinMatch => 'Rejoindre le match';

  @override
  String get friendlyMatchAwaiting => 'Match amical en attente';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Gagnez +10 points pour chaque phrase correcte.';

  @override
  String get startingGame => 'Démarrage du jeu...';

  @override
  String get startGameDialogDescription =>
      'Sélectionnez un sujet, une leçon et choisissez avec qui vous voulez jouer dans votre groupe.';

  @override
  String get topicLabel => 'Sujet';

  @override
  String get lessonLabel => 'Leçon';

  @override
  String get selectDifficulty => 'Sélectionner la difficulté';

  @override
  String get selectFriendlyPlayers => 'Sélectionner des joueurs amicaux (2-5)';

  @override
  String get liveInChat => 'En direct dans le chat';

  @override
  String get away => 'Absent';

  @override
  String get findMatch => 'TROUVER UN MATCH';

  @override
  String get friendly => 'AMICAL';

  @override
  String get errorSelectTopicStrength =>
      'Veuillez sélectionner un sujet et une force.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Veuillez sélectionner un sujet, une leçon et une force.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Sélectionnez au moins 2 joueurs pour commencer.';

  @override
  String get voiceGameRulesTitle => 'Règles du jeu vocal';

  @override
  String get voiceGameRulesDescription =>
      'Veuillez consulter les règles du jeu et les détails du score ci-dessous.';

  @override
  String get gotIt => 'Compris !';

  @override
  String get findMatchRuleTitle => 'Trouver un match';

  @override
  String get findMatchRuleDescription =>
      'Défiez des adversaires aléatoires dans le monde entier qui sont à votre niveau et étudient le même sujet.';

  @override
  String get friendlyRuleTitle => 'Amical';

  @override
  String get friendlyRuleDescription =>
      'Jouez directement avec des membres sélectionnés de votre groupe actuel.';

  @override
  String get scoringRuleTitle => 'Score';

  @override
  String get scoringRuleDescription =>
      'Gagnez +10 points pour chaque correspondance phonétique correcte ou traduction précise validée par l\'IA.';

  @override
  String get turnsRuleTitle => 'Tours';

  @override
  String get turnsRuleDescription =>
      'Les joueurs parlent à tour de rôle. Capturez votre voix à l\'aide du microphone pour une validation en temps réel.';

  @override
  String get prerequisiteRuleTitle => 'Prérequis';

  @override
  String get prerequisiteRuleDescription =>
      'Nous vous recommandons de terminer les leçons du \"Parcours d\'apprentissage\" pour un sujet avant de jouer pour vous assurer d\'avoir le vocabulaire requis.';

  @override
  String get difficultyRuleTitle => 'Difficulté';

  @override
  String get difficultyRuleDescription =>
      'Les invites de jeu sont automatiquement définies en fonction de votre force linguistique actuelle (Débutant, Intermédiaire ou Pro).';

  @override
  String get fairplayRuleTitle => 'Fair-play';

  @override
  String get fairplayRuleDescription =>
      'Pour que le jeu reste amusant et efficace, évitez d\'utiliser des outils de traduction externes ou des dictionnaires pendant le jeu.';

  @override
  String get cancellationRuleTitle => 'Annulation';

  @override
  String get cancellationRuleDescription =>
      'Vous pouvez décliner ou annuler des invitations à tout moment. L\'annulation d\'une session active met fin au jeu pour tous les joueurs.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'En direct maintenant :';

  @override
  String get severalTyping => 'Plusieurs personnes écrivent...';

  @override
  String oneTyping(String name) {
    return '$name écrit...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 et $name2 écrivent...';
  }

  @override
  String get typeMessagePlaceholder => 'Tapez un message...';

  @override
  String replyingTo(String name) {
    return 'Répondre à $name';
  }

  @override
  String get translationInstruction =>
      'appuyez une fois sur le chat pour voir la traduction. \nappuyez deux fois pour fermer la traduction';

  @override
  String get editMessageTitle => 'Modifier le message';

  @override
  String get editMessagePlaceholder => 'Modifiez votre message...';

  @override
  String get save => 'Enregistrer';

  @override
  String get cannotSave => 'Impossible d\'enregistrer';

  @override
  String get messageEmptyError => 'Le message ne peut pas être vide.';

  @override
  String get speak => 'Parler';

  @override
  String get reply => 'Répondre';

  @override
  String get edit => 'Modifier';

  @override
  String get copy => 'Copier';

  @override
  String get translating => 'Traduction...';

  @override
  String get unknownUser => 'Utilisateur inconnu';

  @override
  String get originalSender => 'Expéditeur original';

  @override
  String get checking => 'vérification...';

  @override
  String get edited => '(modifié)';

  @override
  String get gameCancelled => 'Jeu annulé. Retour au chat...';

  @override
  String get initializingContent => 'Initialisation du contenu du jeu...';

  @override
  String get yourTurn => 'À votre tour !';

  @override
  String waitingForPlayer(int index) {
    return 'En attente du joueur $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Traduire en $language :';
  }

  @override
  String get listening => 'Écoute...';

  @override
  String get analyzing => 'Analyse...';

  @override
  String get correct => 'CORRECT !';

  @override
  String get incorrect => 'INCORRECT';

  @override
  String get pointsAdded => '+10 Points';

  @override
  String get congratulations => 'FÉLICITATIONS !';

  @override
  String get gameOver => 'FIN DE PARTIE';

  @override
  String get itsADraw => 'C\'EST UN MATCH NUL !';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames GAGNE !';
  }

  @override
  String get player => 'Joueur';

  @override
  String get backToChat => 'RETOUR AU CHAT';

  @override
  String get playAgain => 'REJOUER';

  @override
  String get microphonePermission => 'Autorisation du microphone';

  @override
  String get micPermissionDetailed =>
      'L\'autorisation du microphone est requite pour jouer au jeu vocal. Veuillez l\'activer dans les paramètres de votre appareil.';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get micPermissionRequired =>
      'L\'autorisation du microphone est requise pour jouer au jeu vocal.';

  @override
  String get speechNotEnabled =>
      'La parole n\'est pas activée ou l\'écoute est déjà en cours.';

  @override
  String get micAlreadyActive => 'Microphone déjà actif.';

  @override
  String get speechInitFailed =>
      'L\'initialisation de la reconnaissance vocale a échoué ou n\'a pas été autorisée.';

  @override
  String get gameSessionEnded => 'Session de jeu terminée';

  @override
  String get gameSessionEndedDescription =>
      'Cette session de jeu a été annulée ou fermée par un joueur.';

  @override
  String get findNewMatch => 'Trouver un nouveau match';

  @override
  String get endGame => 'Terminer le jeu ?';

  @override
  String get endGameConfirm =>
      'Êtes-vous sûr de vouloir annuler ce jeu actif ?';

  @override
  String get keepPlaying => 'Continuer à jouer';

  @override
  String get cancelGame => 'Annuler le jeu';

  @override
  String playerLeftGame(String name) {
    return '$name a quitté le jeu.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Question $count sur 10';
  }

  @override
  String get globalMatchmakingTitle => 'Matchmaking mondial';

  @override
  String get opponentFound => 'Adversaire trouvé !';

  @override
  String get challengeReceived => 'Défi reçu !';

  @override
  String get waitingForResponse => 'En attente de réponse...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'En attente de l\'acceptation de $name...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name vous attend...';
  }

  @override
  String get you => 'Vous';

  @override
  String get opponent => 'Adversaire';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Recherche de partenaires $strength\nen $language...';
  }

  @override
  String get indexRequiredError =>
      'Index requis. Veuillez consulter votre console pour le lien.';

  @override
  String get connectionIssueRetrying =>
      'Problème de connexion. Nouvelle tentative...';

  @override
  String invitationSentTo(String name) {
    return 'Invitation envoyée à $name !';
  }

  @override
  String get failedToSendInvitation => 'Échec de l\'envoi de l\'invitation.';

  @override
  String get matchAccepted => 'MATCH ACCEPTÉ !';

  @override
  String get preparingGame => 'Préparation du jeu...';

  @override
  String get tapProfileToInvite =>
      'Appuyez sur un profil dans le web pour l\'inviter.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Sujet : $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordDescription =>
      'Ne vous inquiétez pas ! Entrez votre e-mail ci-dessous pour recevoir un lien de réinitialisation.';

  @override
  String get sendResetLink => 'ENVOYER LE LIEN DE RÉINITIALISATION';

  @override
  String get backToLogin => '‹ Retour à la connexion';

  @override
  String get userProfileTitle => 'Profil utilisateur';

  @override
  String get about => 'À propos';

  @override
  String get noBioYet => 'Cet utilisateur n\'a pas encore écrit de bio.';

  @override
  String get loading => 'Chargement...';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get selectLanguageForContent =>
      'Sélectionnez une langue pour la génération de contenu.';

  @override
  String get setLanguageLevelPrompt =>
      'Veuillez d\'abord définir votre niveau de langue depuis votre profil.';

  @override
  String get generatingQuestions => 'Génération de nouvelles questions...';

  @override
  String get noQuestionsYet => 'Pas encore de questions';

  @override
  String get noQuestionsFoundDescription =>
      'Nous n\'avons trouvé aucune question pour votre niveau actuel. Cliquez ci-dessous pour générer du contenu frais !';

  @override
  String get generateContent => 'GÉNÉRER DU CONTENU';

  @override
  String questionProgress(int index, int total) {
    return 'QUESTION $index SUR $total';
  }

  @override
  String get continueLabel => 'CONTINUER';

  @override
  String get checkAnswer => 'VÉRIFIER LA RÉPONSE';

  @override
  String get gotItLabel => 'COMPRIS';

  @override
  String correctAnswerLabel(String answer) {
    return 'Bonne réponse : $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Nous avons enregistré votre progression pour $lesson. Voulez-vous continuer ou recommencer ?';
  }

  @override
  String get continueQuiz => 'CONTINUER LE QUIZ';

  @override
  String get startOver => 'RECOMMENCER';

  @override
  String get levelUpSuccess => 'Vous venez de monter en niveau !';

  @override
  String get accuracy => 'PRÉCISION';

  @override
  String get points => 'POINTS';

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
