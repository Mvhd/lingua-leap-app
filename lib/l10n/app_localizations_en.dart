// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get loginToContinue => 'Log in to continue your journey.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'LOGIN';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign Up';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get continueWith => 'OR CONTINUE WITH';

  @override
  String get selectLanguageLevel => 'Select Your Language Level';

  @override
  String get freeUserLevelLock =>
      'Free users are locked to Beginner level. Upgrade to Premium for higher difficulty!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Upgrade to Premium';

  @override
  String get cancel => 'Cancel';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get resumeLessons => 'Resume Lessons';

  @override
  String get resumeLessonsSubtitle =>
      'Pick up right where you left off in your solo lessons.';

  @override
  String get deactivateTopic => 'Deactivate Topic';

  @override
  String get deactivateTopicSubtitle =>
      'Pause your progress and remove this from active study.';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String removeTopicConfirm(String topic) {
    return 'This will remove \'$topic\' from your active study list. You can reactivate it anytime.';
  }

  @override
  String get deactivate => 'Deactivate';

  @override
  String topicDeactivated(String topic) {
    return '$topic deactivated';
  }

  @override
  String get maybeLater => 'Maybe Later';

  @override
  String get startLearning => 'Start Learning';

  @override
  String get chooseExperience =>
      'Choose the learning experience that fits your goals best.';

  @override
  String get soloJourney => 'Solo Journey';

  @override
  String get soloJourneySubtitle =>
      'Master the fundamentals at your own speed.';

  @override
  String get groupChallenge => 'Group Challenge';

  @override
  String get groupChallengeSubtitle =>
      'Collaborate and compete with other learners.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic added to Group Study!';
  }

  @override
  String get fullImmersion => 'Full Immersion';

  @override
  String get fullImmersionSubtitle =>
      'The most effective way. Includes Solo + Group.';

  @override
  String get notNow => 'Not Now';

  @override
  String get recommended => 'Recommended';

  @override
  String get missedTopics => 'Missed Topics';

  @override
  String get missedMessages => 'Missed Messages';

  @override
  String get newTopic => 'Add Topic';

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
  String get noLearningTopics => 'No learning topics available.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Welcome Back,';

  @override
  String get upgradeNow => 'Upgrade Now';

  @override
  String get freeUserTopicLimit =>
      'Free users can only use default topics. Upgrade to create your own custom learning topics and unlock the full potential of LinguaLeap!';

  @override
  String get profileTitle => 'Profile';

  @override
  String get userNotFound => 'User profile not found.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% towards next level';
  }

  @override
  String get strength => 'Strength';

  @override
  String get learning => 'Learning';

  @override
  String get noLanguagesSelected => 'No languages selected';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signingOut => 'Signing out...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Tell the community about yourself...';

  @override
  String get editBio => 'Edit Bio';

  @override
  String get saveBio => 'Save Bio';

  @override
  String get bioLimitError => 'About section cannot exceed 150 characters';

  @override
  String get bioUpdateSuccess => 'Bio updated successfully';

  @override
  String get profilePictureUpdateSuccess => 'Profile picture updated!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Failed to update picture: $error';
  }

  @override
  String get location => 'Location';

  @override
  String get noLocationSet => 'No location set';

  @override
  String get locationMatchmakingPrompt =>
      'Set your location to appear in matchmaking';

  @override
  String locationUpdateSuccess(String country) {
    return 'Location updated to $country';
  }

  @override
  String get locationGpsError =>
      'Could not determine location. Please check your GPS settings.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get lightTheme => 'Light theme';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get languageLevel => 'Language Level';

  @override
  String get notSet => 'Not Set';

  @override
  String get editLearningLanguages => 'Edit Learning Languages';

  @override
  String get noLanguagesSelectedYet => 'No languages selected yet.';

  @override
  String get dailyReminders => 'Daily Learning Reminders';

  @override
  String get dailyRemindersSubtitle =>
      'Get daily practice sentences for your topics';

  @override
  String get dailyRemindersEnabled => 'Daily reminders enabled';

  @override
  String get dailyRemindersDisabled => 'Daily reminders disabled';

  @override
  String get locationDiscoverability => 'Location Discoverability';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Allow others to see your location in Match Web';

  @override
  String get locationDiscoverabilityEnabled =>
      'Location discoverability enabled';

  @override
  String get locationDiscoverabilityDisabled =>
      'Location discoverability disabled';

  @override
  String get deactivateAccount => 'Deactivate Account';

  @override
  String get deactivateAccountConfirm =>
      'Are you sure? This action is permanent and you will not be able to log back into your account.';

  @override
  String get deactivatingAccount => 'Deactivating account...';

  @override
  String deactivateAccountError(String error) {
    return 'Failed to deactivate: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Higher levels are locked. Upgrade to Premium to change your difficulty!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Language level updated to $strength';
  }

  @override
  String get myGroups => 'My Groups';

  @override
  String get joinGroup => 'Join a Group';

  @override
  String get join => 'Join';

  @override
  String get enterGroupCode => 'Enter Group Code';

  @override
  String get joinGroupSuccess => 'Successfully joined group!';

  @override
  String get noGroupsJoined =>
      'You are not in any groups yet.\nCreate one to get started!';

  @override
  String get newGroup => 'NEW GROUP';

  @override
  String pendingInvitations(int count) {
    return 'Pending Invitations ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Language: $language';
  }

  @override
  String get decline => 'Decline';

  @override
  String get accept => 'Accept';

  @override
  String get joinedGroupSuccess => 'Joined group successfully!';

  @override
  String inviteToGroup(String groupName) {
    return 'Invite to $groupName';
  }

  @override
  String get searchByPlaceholder => 'Search by name or email...';

  @override
  String get typeToFindUsers => 'Type to find users';

  @override
  String get noUsersMatched => 'No users matched your search';

  @override
  String get invite => 'Invite';

  @override
  String invitationSent(String displayName) {
    return 'Invitation sent to $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Members of $groupName';
  }

  @override
  String get creator => 'Creator';

  @override
  String get member => 'Member';

  @override
  String get removeMember => 'Remove Member?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Are you sure you want to remove $displayName from this group?';
  }

  @override
  String get remove => 'Remove';

  @override
  String memberRemoved(String displayName) {
    return '$displayName removed.';
  }

  @override
  String get leaveGroup => 'Leave Group?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Are you sure you want to leave \"$groupName\"?';
  }

  @override
  String get leave => 'Leave';

  @override
  String get leftGroupSuccess => 'You left the group.';

  @override
  String get deleteGroup => 'Delete Group?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Are you sure you want to permanently delete \"$groupName\"? This action cannot be undone.';
  }

  @override
  String get delete => 'Delete';

  @override
  String get deleteGroupSuccess => 'Group deleted successfully.';

  @override
  String groupCodeLabel(String code) {
    return 'Code: $code';
  }

  @override
  String get codeCopied => 'Code copied to clipboard!';

  @override
  String get manageMembers => 'Manage Members';

  @override
  String get deleteGroupMenu => 'Delete Group';

  @override
  String get leaveGroupMenu => 'Leave Group';

  @override
  String memberCount(int count, int max) {
    return '$count/$max members';
  }

  @override
  String get freeUserGroupLimit =>
      'Free users can only create one group. Upgrade to create unlimited groups!';

  @override
  String get createGroup => 'Create a New Group';

  @override
  String get groupNamePlaceholder => 'Group Name e.g., French Group';

  @override
  String get selectLanguagePlaceholder => 'Select a Language';

  @override
  String get groupCreateSuccess => 'Group created successfully!';

  @override
  String get pleaseSelectLanguage => 'Please select a language.';

  @override
  String get groupNameSuffixError =>
      'Name must end with \' Group\' (e.g., \'Spanish Group\').';

  @override
  String get languageMismatchError => 'Name mismatch with a supported language';

  @override
  String get groupNamePrefixError =>
      'Name must start with a supported language (e.g., \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Join LinguaLeap';

  @override
  String get joinSubtitle => 'Create an account to start your journey.';

  @override
  String get fullNamePlaceholder => 'Full Name / Username';

  @override
  String get usernameRequired => 'Username is required';

  @override
  String get usernameTaken => 'Username already taken';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get invalidEmail => 'Invalid email address';

  @override
  String get emailExists => 'Email already exists';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get registrationSuccessMessage =>
      'Congratulations! You have successfully registered.\nClick Ok to continue';

  @override
  String get createAccountButton => 'CREATE ACCOUNT';

  @override
  String get joinWith => 'Join with:';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get logIn => 'Log In';

  @override
  String get errorTitle => 'Error';

  @override
  String get messageTitle => 'Message';

  @override
  String get opponentDeclined =>
      'Opponent declined to match at this time. Try again later.';

  @override
  String get globalMatchInvite => 'Global Match Invitation!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName challenged you to a $strength match on \"$topic\" in $language!';
  }

  @override
  String get acceptChallenge => 'Accept Challenge';

  @override
  String get globalMatchAwaiting => 'Global Match Awaiting';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Play with someone at your level in $language.';
  }

  @override
  String get voiceGameReady => 'Voice Game Ready!';

  @override
  String get voiceGameReadySubtitle =>
      'Your group members have started a match. Jump in now to earn points!';

  @override
  String get joinMatch => 'Join Match';

  @override
  String get friendlyMatchAwaiting => 'Friendly Match Awaiting';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Earn +10 points for each correct phrase.';

  @override
  String get startingGame => 'Starting game...';

  @override
  String get startGameDialogDescription =>
      'Select a topic, lesson, and choose who you want to play with from your group.';

  @override
  String get topicLabel => 'Topic';

  @override
  String get lessonLabel => 'Lesson';

  @override
  String get selectDifficulty => 'Select difficulty';

  @override
  String get selectFriendlyPlayers => 'Select For Friendly Players (2-5)';

  @override
  String get liveInChat => 'Live in Chat';

  @override
  String get away => 'Away';

  @override
  String get findMatch => 'FIND MATCH';

  @override
  String get friendly => 'FRIENDLY';

  @override
  String get errorSelectTopicStrength => 'Please select a topic and strength.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Please select a topic, lesson, and strength.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Select at least 2 players to start.';

  @override
  String get voiceGameRulesTitle => 'Voice Game Rules';

  @override
  String get voiceGameRulesDescription =>
      'Please review the game rules and scoring details below.';

  @override
  String get gotIt => 'Got it!';

  @override
  String get findMatchRuleTitle => 'Find Match';

  @override
  String get findMatchRuleDescription =>
      'Challenge random opponents globally who are at your same level and studying the same topic.';

  @override
  String get friendlyRuleTitle => 'Friendly';

  @override
  String get friendlyRuleDescription =>
      'Play directly with selected members from your current group.';

  @override
  String get scoringRuleTitle => 'Scoring';

  @override
  String get scoringRuleDescription =>
      'Earn +10 points for every correct phonetic match or accurate translation validated by AI.';

  @override
  String get turnsRuleTitle => 'Turns';

  @override
  String get turnsRuleDescription =>
      'Players take turns to speak. Tap \'START TURN\' and hold the microphone button while speaking until transcribed words appear for AI evaluation.';

  @override
  String get prerequisiteRuleTitle => 'Prerequisite';

  @override
  String get prerequisiteRuleDescription =>
      'We recommend completing the \"Learning Track\" lessons for a topic before playing to ensure you have the required vocabulary.';

  @override
  String get difficultyRuleTitle => 'Difficulty';

  @override
  String get difficultyRuleDescription =>
      'Game prompts are automatically set based on your current Language Strength (Beginner, Intermediate, or Pro).';

  @override
  String get fairplayRuleTitle => 'Fairplay';

  @override
  String get fairplayRuleDescription =>
      'To keep the game fun and effective, avoid using external translation tools or dictionaries during play.';

  @override
  String get cancellationRuleTitle => 'Cancellation';

  @override
  String get cancellationRuleDescription =>
      'You can decline or cancel match invites at any time. Cancelling an active session ends the game for all players.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'Live Now:';

  @override
  String get severalTyping => 'Several people are typing...';

  @override
  String oneTyping(String name) {
    return '$name is typing...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 and $name2 are typing...';
  }

  @override
  String get typeMessagePlaceholder => 'Type a message...';

  @override
  String replyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get translationInstruction =>
      'tap chat once to see translation. \ndouble tap to close translation';

  @override
  String get editMessageTitle => 'Edit Message';

  @override
  String get editMessagePlaceholder => 'Edit your message...';

  @override
  String get save => 'Save';

  @override
  String get cannotSave => 'Cannot Save';

  @override
  String get messageEmptyError => 'Message cannot be empty.';

  @override
  String get speak => 'Speak';

  @override
  String get reply => 'Reply';

  @override
  String get edit => 'Edit';

  @override
  String get copy => 'Copy';

  @override
  String get translating => 'Translating...';

  @override
  String get unknownUser => 'Unknown User';

  @override
  String get originalSender => 'Original Sender';

  @override
  String get checking => 'checking...';

  @override
  String get edited => '(edited)';

  @override
  String get gameCancelled => 'Game Cancelled. Returning to chat...';

  @override
  String get initializingContent => 'Initializing game content...';

  @override
  String get yourTurn => 'Your Turn!';

  @override
  String waitingForPlayer(int index) {
    return 'Waiting for Player $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Translate to $language:';
  }

  @override
  String get listening => 'Listening...';

  @override
  String get analyzing => 'Analyzing...';

  @override
  String get correct => 'CORRECT!';

  @override
  String get incorrect => 'INCORRECT';

  @override
  String get pointsAdded => '+10 Points';

  @override
  String get congratulations => 'CONGRATULATIONS!';

  @override
  String get gameOver => 'GAME OVER';

  @override
  String get itsADraw => 'IT\'S A DRAW!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames WINS!';
  }

  @override
  String get player => 'Player';

  @override
  String get backToChat => 'BACK TO CHAT';

  @override
  String get playAgain => 'PLAY AGAIN';

  @override
  String get microphonePermission => 'Microphone Permission';

  @override
  String get micPermissionDetailed =>
      'Microphone permission is required to play the voice game. Please enable it in your device settings.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get micPermissionRequired =>
      'Microphone permission is required to play the voice game.';

  @override
  String get speechNotEnabled => 'Speech not enabled or already listening.';

  @override
  String get micAlreadyActive => 'Microphone already active.';

  @override
  String get speechInitFailed =>
      'Speech recognition initialization failed or was not allowed.';

  @override
  String get gameSessionEnded => 'Game Session Ended';

  @override
  String get gameSessionEndedDescription =>
      'This game session has been cancelled or closed by a player.';

  @override
  String get findNewMatch => 'Find New Match';

  @override
  String get endGame => 'End Game?';

  @override
  String get endGameConfirm =>
      'Are you sure you want to cancel this active game?';

  @override
  String get keepPlaying => 'Keep Playing';

  @override
  String get cancelGame => 'Cancel Game';

  @override
  String playerLeftGame(String name) {
    return '$name has left the game.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Question $count of 10';
  }

  @override
  String get globalMatchmakingTitle => 'Global Matchmaking';

  @override
  String get opponentFound => 'Opponent Found!';

  @override
  String get challengeReceived => 'Challenge Received!';

  @override
  String get waitingForResponse => 'Waiting for Response...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Waiting for $name to accept...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name is waiting for you...';
  }

  @override
  String get you => 'You';

  @override
  String get opponent => 'Opponent';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Looking for $strength partners\nin $language...';
  }

  @override
  String get indexRequiredError =>
      'Index required. Please check your console for the link.';

  @override
  String get connectionIssueRetrying => 'Connection issue. Retrying...';

  @override
  String invitationSentTo(String name) {
    return 'Invitation sent to $name!';
  }

  @override
  String get failedToSendInvitation => 'Failed to send invitation.';

  @override
  String get matchAccepted => 'MATCH ACCEPTED!';

  @override
  String get preparingGame => 'Preparing game...';

  @override
  String get tapProfileToInvite => 'Tap a profile in the web to invite them.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Topic: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Forgot Password?';

  @override
  String get forgotPasswordDescription =>
      'Don\'t worry! Enter your email below to receive a password reset link.';

  @override
  String get sendResetLink => 'SEND RESET LINK';

  @override
  String get backToLogin => '‹ Back to Login';

  @override
  String get userProfileTitle => 'User Profile';

  @override
  String get about => 'About';

  @override
  String get noBioYet => 'This user hasn\'t written a bio yet.';

  @override
  String get loading => 'Loading...';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get selectLanguageForContent =>
      'Select a language for content generation.';

  @override
  String get setLanguageLevelPrompt =>
      'Please set your language level from your profile first.';

  @override
  String get generatingQuestions => 'Generating fresh questions...';

  @override
  String get noQuestionsYet => 'No Questions Yet';

  @override
  String get noQuestionsFoundDescription =>
      'We couldn\'t find any questions for your current level. Click below to generate fresh content!';

  @override
  String get generateContent => 'GENERATE CONTENT';

  @override
  String questionProgress(int index, int total) {
    return 'QUESTION $index OF $total';
  }

  @override
  String get continueLabel => 'CONTINUE';

  @override
  String get checkAnswer => 'CHECK ANSWER';

  @override
  String get gotItLabel => 'GOT IT';

  @override
  String correctAnswerLabel(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'We saved your progress for $lesson. Would you like to continue or start over?';
  }

  @override
  String get continueQuiz => 'CONTINUE QUIZ';

  @override
  String get startOver => 'START OVER';

  @override
  String get levelUpSuccess => 'You just leveled up your skills!';

  @override
  String get accuracy => 'ACCURACY';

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
