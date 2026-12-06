// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get welcomeBack => '환영합니다!';

  @override
  String get loginToContinue => '학습을 계속하려면 로그인하세요.';

  @override
  String get emailLabel => '이메일';

  @override
  String get passwordLabel => '비밀번호';

  @override
  String get loginButton => '로그인';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get dontHaveAccount => '계정이 없으신가요?';

  @override
  String get signUp => '회원가입';

  @override
  String get selectLanguage => '언어 선택';

  @override
  String get continueWith => '또는 다음으로 계속';

  @override
  String get selectLanguageLevel => '언어 수준을 선택하세요';

  @override
  String get freeUserLevelLock =>
      '무료 사용자는 초급 수준으로 제한됩니다. 더 높은 난이도를 위해 프리미엄으로 업그레이드하세요!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => '프리미엄으로 업그레이드';

  @override
  String get cancel => '취소';

  @override
  String get upgrade => '업그레이드';

  @override
  String get resumeLessons => '학습 재개';

  @override
  String get resumeLessonsSubtitle => '개인 학습을 중단한 부분부터 다시 시작하세요.';

  @override
  String get deactivateTopic => '주제 비활성화';

  @override
  String get deactivateTopicSubtitle => '진행 상황을 일시 중지하고 활성 학습 목록에서 제거합니다.';

  @override
  String get areYouSure => '정말입니까?';

  @override
  String removeTopicConfirm(String topic) {
    return '학습 목록에서 \'$topic\' 주제를 제거합니다. 언제든지 다시 활성화할 수 있습니다.';
  }

  @override
  String get deactivate => '비활성화';

  @override
  String topicDeactivated(String topic) {
    return '$topic 주제가 비활성화되었습니다';
  }

  @override
  String get maybeLater => '나중에 하기';

  @override
  String get startLearning => '학습 시작';

  @override
  String get chooseExperience => '목표에 가장 적합한 학습 경험을 선택하세요.';

  @override
  String get soloJourney => '나홀로 여정';

  @override
  String get soloJourneySubtitle => '자신의 속도에 맞춰 기초를 마스터하세요.';

  @override
  String get groupChallenge => '그룹 챌린지';

  @override
  String get groupChallengeSubtitle => '다른 학습자들과 협력하고 경쟁하세요.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic 주제가 그룹 학습에 추가되었습니다!';
  }

  @override
  String get fullImmersion => '완전 몰입';

  @override
  String get fullImmersionSubtitle => '가장 효과적인 방법입니다. 개인 및 그룹 학습을 모두 포함합니다.';

  @override
  String get notNow => '지금은 안 함';

  @override
  String get recommended => '추천';

  @override
  String get missedTopics => '놓친 주제';

  @override
  String get missedMessages => '읽지 않은 메시지';

  @override
  String get newTopic => '새 주제';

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
  String get noLearningTopics => '사용 가능한 학습 주제가 없습니다.';

  @override
  String get premium => '프리미엄';

  @override
  String get welcomeBackGreeting => '다시 만나서 반가워요,';

  @override
  String get upgradeNow => '지금 업그레이드';

  @override
  String get freeUserTopicLimit =>
      '무료 사용자는 기본 주제만 사용할 수 있습니다. 업그레이드하여 나만의 맞춤 학습 주제를 만들어 보세요!';

  @override
  String get profileTitle => '프로필';

  @override
  String get userNotFound => '사용자 프로필을 찾을 수 없습니다.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '다음 레벨까지 $percentage%';
  }

  @override
  String get strength => '실력';

  @override
  String get learning => '학습 중';

  @override
  String get noLanguagesSelected => '선택된 언어 없음';

  @override
  String get signOut => '로그아웃';

  @override
  String get signingOut => '로그아웃 중...';

  @override
  String get bio => '소개';

  @override
  String get bioPlaceholder => '커뮤니티에 자신을 소개해 보세요...';

  @override
  String get editBio => '소개 편집';

  @override
  String get saveBio => '소개 저장';

  @override
  String get bioLimitError => '소개는 150자 이내로 작성해 주세요';

  @override
  String get bioUpdateSuccess => '소개가 성공적으로 업데이트되었습니다';

  @override
  String get profilePictureUpdateSuccess => '프로필 사진이 업데이트되었습니다!';

  @override
  String profilePictureUpdateError(String error) {
    return '사진 업데이트 실패: $error';
  }

  @override
  String get location => '위치';

  @override
  String get noLocationSet => '위치 설정 안 됨';

  @override
  String get locationMatchmakingPrompt => '매칭에 표시될 위치를 설정하세요';

  @override
  String locationUpdateSuccess(String country) {
    return '위치가 $country(으)로 업데이트되었습니다';
  }

  @override
  String get locationGpsError => '위치를 확인할 수 없습니다. GPS 설정을 확인해 주세요.';

  @override
  String get settingsTitle => '설정';

  @override
  String get themeMode => '테마 모드';

  @override
  String get lightTheme => '라이트 테마';

  @override
  String get darkTheme => '다크 테마';

  @override
  String get languageLevel => '언어 수준';

  @override
  String get notSet => '설정 안 됨';

  @override
  String get editLearningLanguages => '학습 언어 편집';

  @override
  String get noLanguagesSelectedYet => '아직 언어가 선택되지 않았습니다.';

  @override
  String get dailyReminders => '일일 학습 알림';

  @override
  String get dailyRemindersSubtitle => '학습 주제에 대한 연습 문장을 매일 받아보세요';

  @override
  String get dailyRemindersEnabled => '일일 알림이 활성화되었습니다';

  @override
  String get dailyRemindersDisabled => '일일 알림이 비활성화되었습니다';

  @override
  String get locationDiscoverability => '위치 공개';

  @override
  String get locationDiscoverabilitySubtitle =>
      '매치 웹에서 다른 사용자가 내 위치를 볼 수 있도록 허용';

  @override
  String get locationDiscoverabilityEnabled => '위치 공개가 활성화되었습니다';

  @override
  String get locationDiscoverabilityDisabled => '위치 공개가 비활성화되었습니다';

  @override
  String get deactivateAccount => '계정 비활성화';

  @override
  String get deactivateAccountConfirm => '정말입니까? 이 작업은 영구적이며 다시 로그인할 수 없습니다.';

  @override
  String get deactivatingAccount => '계정 비활성화 중...';

  @override
  String deactivateAccountError(String error) {
    return '비활성화 실패: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      '상위 레벨은 잠겨 있습니다. 난이도를 변경하려면 프리미엄으로 업그레이드하세요!';

  @override
  String languageLevelUpdated(String strength) {
    return '언어 수준이 $strength(으)로 업데이트되었습니다';
  }

  @override
  String get myGroups => '내 그룹';

  @override
  String get joinGroup => '그룹 참여';

  @override
  String get join => '참여';

  @override
  String get enterGroupCode => '그룹 코드 입력';

  @override
  String get joinGroupSuccess => '그룹에 성공적으로 참여했습니다!';

  @override
  String get noGroupsJoined => '가입된 그룹이 없습니다.\n새 그룹을 만들어 시작해 보세요!';

  @override
  String get newGroup => '새 그룹';

  @override
  String pendingInvitations(int count) {
    return '대기 중인 초대 ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return '언어: $language';
  }

  @override
  String get decline => '거절';

  @override
  String get accept => '수락';

  @override
  String get joinedGroupSuccess => '그룹 참여 완료!';

  @override
  String inviteToGroup(String groupName) {
    return '$groupName 그룹에 초대';
  }

  @override
  String get searchByPlaceholder => '이름 또는 이메일로 검색...';

  @override
  String get typeToFindUsers => '사용자 검색을 위해 입력하세요';

  @override
  String get noUsersMatched => '검색 결과가 없습니다';

  @override
  String get invite => '초대';

  @override
  String invitationSent(String displayName) {
    return '$displayName님에게 초대를 보냈습니다!';
  }

  @override
  String membersOfGroup(String groupName) {
    return '$groupName 멤버';
  }

  @override
  String get creator => '개설자';

  @override
  String get member => '멤버';

  @override
  String get removeMember => '멤버를 내보내시겠습니까?';

  @override
  String removeMemberConfirm(String displayName) {
    return '정말로 $displayName님을 그룹에서 내보내시겠습니까?';
  }

  @override
  String get remove => '내보내기';

  @override
  String memberRemoved(String displayName) {
    return '$displayName님이 그룹에서 나갔습니다.';
  }

  @override
  String get leaveGroup => '그룹에서 나가시겠습니까?';

  @override
  String leaveGroupConfirm(String groupName) {
    return '정말로 \"$groupName\" 그룹에서 나가시겠습니까?';
  }

  @override
  String get leave => '나가기';

  @override
  String get leftGroupSuccess => '그룹에서 나갔습니다.';

  @override
  String get deleteGroup => '그룹을 삭제하시겠습니까?';

  @override
  String deleteGroupConfirm(String groupName) {
    return '정말로 \"$groupName\" 그룹을 영구적으로 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get delete => '삭제';

  @override
  String get deleteGroupSuccess => '그룹이 삭제되었습니다.';

  @override
  String groupCodeLabel(String code) {
    return '코드: $code';
  }

  @override
  String get codeCopied => '코드가 클립보드에 복사되었습니다!';

  @override
  String get manageMembers => '멤버 관리';

  @override
  String get deleteGroupMenu => '그룹 삭제';

  @override
  String get leaveGroupMenu => '그룹 나가기';

  @override
  String memberCount(int count, int max) {
    return '멤버 $count/$max명';
  }

  @override
  String get freeUserGroupLimit =>
      '무료 사용자는 그룹을 하나만 만들 수 있습니다. 업그레이드하여 무제한으로 그룹을 만들어 보세요!';

  @override
  String get createGroup => '새 그룹 만들기';

  @override
  String get groupNamePlaceholder => '그룹 이름 (예: 한국어 공부방)';

  @override
  String get selectLanguagePlaceholder => '언어 선택';

  @override
  String get groupCreateSuccess => '그룹이 생성되었습니다!';

  @override
  String get pleaseSelectLanguage => '언어를 선택해 주세요.';

  @override
  String get groupNameSuffixError =>
      '이름은 \' Group\'으로 끝나야 합니다 (예: Spanish Group).';

  @override
  String get languageMismatchError => '지원되는 언어와 이름이 일치하지 않습니다';

  @override
  String get groupNamePrefixError => '이름은 지원되는 언어로 시작해야 합니다 (예: French Group).';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'LinguaLeap 참여하기';

  @override
  String get joinSubtitle => '계정을 만들고 여정을 시작하세요.';

  @override
  String get fullNamePlaceholder => '성함 / 사용자 이름';

  @override
  String get usernameRequired => '사용자 이름은 필수입니다';

  @override
  String get usernameTaken => '이미 사용 중인 이름입니다';

  @override
  String get emailRequired => '이메일은 필수입니다';

  @override
  String get invalidEmail => '유효하지 않은 이메일 주소입니다';

  @override
  String get emailExists => '이미 등록된 이메일입니다';

  @override
  String get passwordRequired => '비밀번호는 필수입니다';

  @override
  String get passwordMinLength => '비밀번호는 최소 6자 이상이어야 합니다';

  @override
  String get passwordsDoNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get registrationSuccessMessage =>
      '축하합니다! 회원가입이 완료되었습니다.\n계속하려면 확인을 누르세요';

  @override
  String get createAccountButton => '계정 만들기';

  @override
  String get joinWith => '다음으로 가입:';

  @override
  String get alreadyHaveAccount => '이미 계정이 있으신가요? ';

  @override
  String get logIn => '로그인';

  @override
  String get errorTitle => '오류';

  @override
  String get messageTitle => '메시지';

  @override
  String get opponentDeclined => '상대방이 지금은 매칭을 거절했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get globalMatchInvite => '글로벌 매치 초대!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName님이 $language $strength 매치 \"$topic\"에 도전했습니다!';
  }

  @override
  String get acceptChallenge => '도전 수락';

  @override
  String get globalMatchAwaiting => '글로벌 매치 대기 중';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return '$language 실력이 비슷한 상대와 대결하세요.';
  }

  @override
  String get voiceGameReady => '보이스 게임 준비 완료!';

  @override
  String get voiceGameReadySubtitle =>
      '그룹 멤버들이 매치를 시작했습니다. 지금 참여하여 포인트를 획득하세요!';

  @override
  String get joinMatch => '매치 참여';

  @override
  String get friendlyMatchAwaiting => '친선 매치 대기 중';

  @override
  String get friendlyMatchAwaitingSubtitle => '정답을 맞힐 때마다 +10 포인트를 획득합니다.';

  @override
  String get startingGame => '게임을 시작하는 중...';

  @override
  String get startGameDialogDescription => '주제와 레슨을 선택하고 함께 플레이할 그룹 멤버를 선택하세요.';

  @override
  String get topicLabel => '주제';

  @override
  String get lessonLabel => '레슨';

  @override
  String get selectDifficulty => '난이도 선택';

  @override
  String get selectFriendlyPlayers => '플레이어 선택 (2-5명)';

  @override
  String get liveInChat => '채팅 중';

  @override
  String get away => '자리 비움';

  @override
  String get findMatch => '매치 찾기';

  @override
  String get friendly => '친선 매치';

  @override
  String get errorSelectTopicStrength => '주제와 실력을 선택해 주세요.';

  @override
  String get errorSelectTopicLessonStrength => '주제, 레슨, 실력을 선택해 주세요.';

  @override
  String get errorSelectAtLeastTwoPlayers => '최소 2명의 플레이어를 선택해야 합니다.';

  @override
  String get voiceGameRulesTitle => '보이스 게임 규칙';

  @override
  String get voiceGameRulesDescription => '아래의 게임 규칙과 점수 산정 방식을 확인해 주세요.';

  @override
  String get gotIt => '확인!';

  @override
  String get findMatchRuleTitle => '매치 찾기';

  @override
  String get findMatchRuleDescription =>
      '동일한 주제를 공부하고 있는 전 세계의 비슷한 실력의 상대와 대결합니다.';

  @override
  String get friendlyRuleTitle => '친선 매치';

  @override
  String get friendlyRuleDescription => '현재 그룹의 멤버들과 직접 대결합니다.';

  @override
  String get scoringRuleTitle => '점수';

  @override
  String get scoringRuleDescription =>
      'AI가 인정한 정확한 발음이나 번역에 대해 +10 포인트를 획득합니다.';

  @override
  String get turnsRuleTitle => '차례';

  @override
  String get turnsRuleDescription =>
      '플레이어들이 순서대로 말합니다. 마이크를 사용하여 목소리를 입력하고 실시간으로 확인받으세요.';

  @override
  String get prerequisiteRuleTitle => '권장 사항';

  @override
  String get prerequisiteRuleDescription =>
      '원활한 플레이를 위해 해당 주제의 \'학습 트랙\' 레슨을 먼저 완료하는 것을 추천합니다.';

  @override
  String get difficultyRuleTitle => '난이도';

  @override
  String get difficultyRuleDescription =>
      '게임 문제는 사용자의 현재 언어 실력(초급, 중급, 프로)에 따라 자동으로 설정됩니다.';

  @override
  String get fairplayRuleTitle => '페어플레이';

  @override
  String get fairplayRuleDescription =>
      '즐겁고 효과적인 학습을 위해 게임 중 외부 번역기나 사전 사용을 자제해 주세요.';

  @override
  String get cancellationRuleTitle => '취소';

  @override
  String get cancellationRuleDescription =>
      '언제든지 매치 초대를 거절하거나 취소할 수 있습니다. 활성화된 세션을 취소하면 모든 플레이어의 게임이 종료됩니다.';

  @override
  String get chatTitle => '채팅';

  @override
  String get liveNow => '현재 접속 중:';

  @override
  String get severalTyping => '여러 명이 입력 중입니다...';

  @override
  String oneTyping(String name) {
    return '$name님이 입력 중입니다...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1님과 $name2님이 입력 중입니다...';
  }

  @override
  String get typeMessagePlaceholder => '메시지 입력...';

  @override
  String replyingTo(String name) {
    return '$name님에게 답장';
  }

  @override
  String get translationInstruction =>
      '메시지를 한 번 누르면 번역이 표시됩니다. \n두 번 누르면 번역이 닫힙니다.';

  @override
  String get editMessageTitle => '메시지 편집';

  @override
  String get editMessagePlaceholder => '메시지 수정...';

  @override
  String get save => '저장';

  @override
  String get cannotSave => '저장할 수 없음';

  @override
  String get messageEmptyError => '메시지를 입력해야 합니다.';

  @override
  String get speak => '말하기';

  @override
  String get reply => '답장';

  @override
  String get edit => '편집';

  @override
  String get copy => '복사';

  @override
  String get translating => '번역 중...';

  @override
  String get unknownUser => '알 수 없는 사용자';

  @override
  String get originalSender => '원래 보낸 사람';

  @override
  String get checking => '확인 중...';

  @override
  String get edited => '(수정됨)';

  @override
  String get gameCancelled => '게임이 취소되었습니다. 채팅으로 돌아가는 중...';

  @override
  String get initializingContent => '게임 콘텐츠 초기화 중...';

  @override
  String get yourTurn => '내 차례입니다!';

  @override
  String waitingForPlayer(int index) {
    return '플레이어 $index 대기 중...';
  }

  @override
  String translateToLanguage(String language) {
    return '$language(으)로 번역하세요:';
  }

  @override
  String get listening => '듣는 중...';

  @override
  String get analyzing => '분석 중...';

  @override
  String get correct => '정답입니다!';

  @override
  String get incorrect => '오답입니다';

  @override
  String get pointsAdded => '+10 포인트';

  @override
  String get congratulations => '축하합니다!';

  @override
  String get gameOver => '게임 종료';

  @override
  String get itsADraw => '무승부입니다!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames 승리!';
  }

  @override
  String get player => '플레이어';

  @override
  String get backToChat => '채팅으로 돌아가기';

  @override
  String get playAgain => '다시 플레이';

  @override
  String get microphonePermission => '마이크 권한';

  @override
  String get micPermissionDetailed =>
      '보이스 게임을 플레이하려면 마이크 권한이 필요합니다. 기기 설정에서 활성화해 주세요.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get micPermissionRequired => '보이스 게임 플레이를 위해 마이크 권한이 필요합니다.';

  @override
  String get speechNotEnabled => '음성 인식이 활성화되지 않았거나 이미 듣는 중입니다.';

  @override
  String get micAlreadyActive => '마이크가 이미 활성화되어 있습니다.';

  @override
  String get speechInitFailed => '음성 인식 초기화에 실패했거나 권한이 거부되었습니다.';

  @override
  String get gameSessionEnded => '게임 세션 종료';

  @override
  String get gameSessionEndedDescription => '플레이어에 의해 게임이 취소되거나 종료되었습니다.';

  @override
  String get findNewMatch => '새 매치 찾기';

  @override
  String get endGame => '게임 종료?';

  @override
  String get endGameConfirm => '정말로 진행 중인 게임을 취소하시겠습니까?';

  @override
  String get keepPlaying => '계속하기';

  @override
  String get cancelGame => '게임 취소';

  @override
  String playerLeftGame(String name) {
    return '$name님이 게임을 나갔습니다.';
  }

  @override
  String questionCountIndicator(int count) {
    return '문제 $count / 10';
  }

  @override
  String get globalMatchmakingTitle => '글로벌 매칭';

  @override
  String get opponentFound => '상대를 찾았습니다!';

  @override
  String get challengeReceived => '도전을 받았습니다!';

  @override
  String get waitingForResponse => '응답 대기 중...';

  @override
  String waitingForOpponentToAccept(String name) {
    return '$name님의 수락을 기다리는 중...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name님이 기다리고 있습니다...';
  }

  @override
  String get you => '나';

  @override
  String get opponent => '상대방';

  @override
  String lookingForPartners(String strength, String language) {
    return '$language $strength 상대를\n찾고 있습니다...';
  }

  @override
  String get indexRequiredError => '인덱스가 필요합니다. 콘솔의 링크를 확인해 주세요.';

  @override
  String get connectionIssueRetrying => '연결 문제 발생. 다시 시도 중...';

  @override
  String invitationSentTo(String name) {
    return '$name님에게 초대를 보냈습니다!';
  }

  @override
  String get failedToSendInvitation => '초대 보내기 실패';

  @override
  String get matchAccepted => '매치 수락됨!';

  @override
  String get preparingGame => '게임 준비 중...';

  @override
  String get tapProfileToInvite => '초대하려면 화면의 프로필을 탭하세요.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return '주제: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => '비밀번호를 잊으셨나요?';

  @override
  String get forgotPasswordDescription =>
      '걱정 마세요! 아래에 이메일을 입력하시면 비밀번호 재설정 링크를 보내드립니다.';

  @override
  String get sendResetLink => '재설정 링크 보내기';

  @override
  String get backToLogin => '‹ 로그인으로 돌아가기';

  @override
  String get userProfileTitle => '사용자 프로필';

  @override
  String get about => '소개';

  @override
  String get noBioYet => '아직 소개글이 없습니다.';

  @override
  String get loading => '불러오는 중...';

  @override
  String get dismiss => '닫기';

  @override
  String get selectLanguageForContent => '콘텐츠를 생성할 언어를 선택하세요.';

  @override
  String get setLanguageLevelPrompt => '먼저 프로필에서 언어 수준을 설정해 주세요.';

  @override
  String get generatingQuestions => '새로운 문제 생성 중...';

  @override
  String get noQuestionsYet => '문제가 없습니다';

  @override
  String get noQuestionsFoundDescription =>
      '현재 레벨에 맞는 문제를 찾을 수 없습니다. 아래 버튼을 눌러 새로운 콘텐츠를 만들어 보세요!';

  @override
  String get generateContent => '콘텐츠 생성';

  @override
  String questionProgress(int index, int total) {
    return '문제 $index / 전체 $total';
  }

  @override
  String get continueLabel => '계속하기';

  @override
  String get checkAnswer => '정답 확인';

  @override
  String get gotItLabel => '확인';

  @override
  String correctAnswerLabel(String answer) {
    return '정답: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return '$lesson 학습 기록이 있습니다. 계속하시겠습니까, 아니면 처음부터 다시 시작하시겠습니까?';
  }

  @override
  String get continueQuiz => '이어서 하기';

  @override
  String get startOver => '처음부터 하기';

  @override
  String get levelUpSuccess => '레벨이 올랐습니다!';

  @override
  String get accuracy => '정확도';

  @override
  String get points => '포인트';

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
