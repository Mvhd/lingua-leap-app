// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get welcomeBack => '欢迎回来！';

  @override
  String get loginToContinue => '登录以继续您的学习之旅。';

  @override
  String get emailLabel => '电子邮件';

  @override
  String get passwordLabel => '密码';

  @override
  String get loginButton => '登录';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get dontHaveAccount => '还没有账号？';

  @override
  String get signUp => '注册';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get continueWith => '或继续使用';

  @override
  String get selectLanguageLevel => '选择您的语言水平';

  @override
  String get freeUserLevelLock => '免费用户锁定在初学者级别。升级到高级版以挑战更高难度！';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => '升级到高级版';

  @override
  String get cancel => '取消';

  @override
  String get upgrade => '升级';

  @override
  String get resumeLessons => '继续课程';

  @override
  String get resumeLessonsSubtitle => '从您个人课程中断的地方继续。';

  @override
  String get deactivateTopic => '停用主题';

  @override
  String get deactivateTopicSubtitle => '暂停您的进度并将其从活动学习列表中移除。';

  @override
  String get areYouSure => '您确定吗？';

  @override
  String removeTopicConfirm(String topic) {
    return '这将从您的活动学习列表中移除“$topic”。您可以随时重新启用它。';
  }

  @override
  String get deactivate => '停用';

  @override
  String topicDeactivated(String topic) {
    return '主题 $topic 已停用';
  }

  @override
  String get maybeLater => '稍后';

  @override
  String get startLearning => '开始学习';

  @override
  String get chooseExperience => '选择最适合您目标的学习体验。';

  @override
  String get soloJourney => '个人旅程';

  @override
  String get soloJourneySubtitle => '按照自己的节奏掌握基础知识。';

  @override
  String get groupChallenge => '小组挑战';

  @override
  String get groupChallengeSubtitle => '与其他学习者协作并竞争。';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic 已添加到小组学习！';
  }

  @override
  String get fullImmersion => '沉浸式学习';

  @override
  String get fullImmersionSubtitle => '最有效的方式。包括个人 + 小组。';

  @override
  String get notNow => '现在不';

  @override
  String get recommended => '推荐';

  @override
  String get missedTopics => '错过的课程';

  @override
  String get missedMessages => '错过的消息';

  @override
  String get newTopic => '新主题';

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
  String get noLearningTopics => '当前没有可用的学习主题。';

  @override
  String get premium => '高级版';

  @override
  String get welcomeBackGreeting => '欢迎回来，';

  @override
  String get upgradeNow => '立即升级';

  @override
  String get freeUserTopicLimit => '免费用户只能使用默认主题。升级以创建您自己的自定义学习主题！';

  @override
  String get profileTitle => '个人资料';

  @override
  String get userNotFound => '未找到用户资料。';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '距离下一级还差 $percentage%';
  }

  @override
  String get strength => '实力';

  @override
  String get learning => '学习中';

  @override
  String get noLanguagesSelected => '未选择语言';

  @override
  String get signOut => '登出';

  @override
  String get signingOut => '正在登出...';

  @override
  String get bio => '简介';

  @override
  String get bioPlaceholder => '向社区介绍一下你自己...';

  @override
  String get editBio => '编辑简介';

  @override
  String get saveBio => '保存简介';

  @override
  String get bioLimitError => '简介不能超过150个字符';

  @override
  String get bioUpdateSuccess => '简介更新成功';

  @override
  String get profilePictureUpdateSuccess => '头像更新成功！';

  @override
  String profilePictureUpdateError(String error) {
    return '头像更新失败：$error';
  }

  @override
  String get location => '位置';

  @override
  String get noLocationSet => '未设置位置';

  @override
  String get locationMatchmakingPrompt => '设置您的位置以便在匹配中显示';

  @override
  String locationUpdateSuccess(String country) {
    return '位置已更新为 $country';
  }

  @override
  String get locationGpsError => '无法确定位置。请检查您的 GPS 设置。';

  @override
  String get settingsTitle => '设置';

  @override
  String get themeMode => '主题模式';

  @override
  String get lightTheme => '浅色主题';

  @override
  String get darkTheme => '深色主题';

  @override
  String get languageLevel => '语言级别';

  @override
  String get notSet => '未设置';

  @override
  String get editLearningLanguages => '编辑学习语言';

  @override
  String get noLanguagesSelectedYet => '尚未选择语言。';

  @override
  String get dailyReminders => '每日学习提醒';

  @override
  String get dailyRemindersSubtitle => '获取主题的每日练习句子';

  @override
  String get dailyRemindersEnabled => '每日提醒已开启';

  @override
  String get dailyRemindersDisabled => '每日提醒已关闭';

  @override
  String get locationDiscoverability => '位置可见性';

  @override
  String get locationDiscoverabilitySubtitle => '允许他人在匹配网页中看到您的位置';

  @override
  String get locationDiscoverabilityEnabled => '位置可见性已开启';

  @override
  String get locationDiscoverabilityDisabled => '位置可见性已关闭';

  @override
  String get deactivateAccount => '注销账户';

  @override
  String get deactivateAccountConfirm => '您确定吗？此操作是永久性的，您将无法再次登录。';

  @override
  String get deactivatingAccount => '正在注销账户...';

  @override
  String deactivateAccountError(String error) {
    return '注销失败：$error';
  }

  @override
  String get levelLockedUpgradePrompt => '更高级别已锁定。升级到高级版以更改难度！';

  @override
  String languageLevelUpdated(String strength) {
    return '语言级别已更新为 $strength';
  }

  @override
  String get myGroups => '我的小组';

  @override
  String get joinGroup => '加入小组';

  @override
  String get join => '加入';

  @override
  String get enterGroupCode => '输入小组代码';

  @override
  String get joinGroupSuccess => '成功加入小组！';

  @override
  String get noGroupsJoined => '您尚未加入任何小组。\n创建一个来开始吧！';

  @override
  String get newGroup => '新小组';

  @override
  String pendingInvitations(int count) {
    return '待处理邀请 ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return '语言：$language';
  }

  @override
  String get decline => '拒绝';

  @override
  String get accept => '接受';

  @override
  String get joinedGroupSuccess => '成功加入小组！';

  @override
  String inviteToGroup(String groupName) {
    return '邀请加入 $groupName';
  }

  @override
  String get searchByPlaceholder => '通过姓名或邮箱搜索...';

  @override
  String get typeToFindUsers => '输入以查找用户';

  @override
  String get noUsersMatched => '没有匹配的用户';

  @override
  String get invite => '邀请';

  @override
  String invitationSent(String displayName) {
    return '已向 $displayName 发送邀请！';
  }

  @override
  String membersOfGroup(String groupName) {
    return '$groupName 的成员';
  }

  @override
  String get creator => '创建者';

  @override
  String get member => '成员';

  @override
  String get removeMember => '移除成员？';

  @override
  String removeMemberConfirm(String displayName) {
    return '您确定要将 $displayName 从此小组中移除吗？';
  }

  @override
  String get remove => '移除';

  @override
  String memberRemoved(String displayName) {
    return '已移除 $displayName。';
  }

  @override
  String get leaveGroup => '退出小组？';

  @override
  String leaveGroupConfirm(String groupName) {
    return '您确定要退出“$groupName”吗？';
  }

  @override
  String get leave => '退出';

  @override
  String get leftGroupSuccess => '您已退出小组。';

  @override
  String get deleteGroup => '删除小组？';

  @override
  String deleteGroupConfirm(String groupName) {
    return '您确定要永久删除“$groupName”吗？此操作无法撤销。';
  }

  @override
  String get delete => '删除';

  @override
  String get deleteGroupSuccess => '小组删除成功。';

  @override
  String groupCodeLabel(String code) {
    return '代码：$code';
  }

  @override
  String get codeCopied => '代码已复制到剪贴板！';

  @override
  String get manageMembers => '管理成员';

  @override
  String get deleteGroupMenu => '删除小组';

  @override
  String get leaveGroupMenu => '退出小组';

  @override
  String memberCount(int count, int max) {
    return '$count/$max 名成员';
  }

  @override
  String get freeUserGroupLimit => '免费用户只能创建一个小组。升级以创建无限的小组！';

  @override
  String get createGroup => '创建新小组';

  @override
  String get groupNamePlaceholder => '小组名称，例如：法语小组';

  @override
  String get selectLanguagePlaceholder => '选择语言';

  @override
  String get groupCreateSuccess => '小组创建成功！';

  @override
  String get pleaseSelectLanguage => '请选择一种语言。';

  @override
  String get groupNameSuffixError => '名称必须以“ Group”结尾（例如：Spanish Group）。';

  @override
  String get languageMismatchError => '名称与支持的语言不匹配';

  @override
  String get groupNamePrefixError => '名称必须以支持的语言开头（例如：French Group）。';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => '加入 LinguaLeap';

  @override
  String get joinSubtitle => '创建账户以开始您的旅程。';

  @override
  String get fullNamePlaceholder => '全名 / 用户名';

  @override
  String get usernameRequired => '用户名是必填项';

  @override
  String get usernameTaken => '用户名已被占用';

  @override
  String get emailRequired => '电子邮件是必填项';

  @override
  String get invalidEmail => '电子邮件格式无效';

  @override
  String get emailExists => '电子邮件已存在';

  @override
  String get passwordRequired => '密码是必填项';

  @override
  String get passwordMinLength => '密码长度至少为 6 个字符';

  @override
  String get passwordsDoNotMatch => '密码不匹配';

  @override
  String get registrationSuccessMessage => '恭喜！您已成功注册。\n点击“确定”继续';

  @override
  String get createAccountButton => '创建账户';

  @override
  String get joinWith => '注册方式：';

  @override
  String get alreadyHaveAccount => '已经有账号？ ';

  @override
  String get logIn => '登录';

  @override
  String get errorTitle => '错误';

  @override
  String get messageTitle => '消息';

  @override
  String get opponentDeclined => '对手目前拒绝了匹配。请稍后再试。';

  @override
  String get globalMatchInvite => '全球匹配邀请！';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName 邀请您在 $language 中进行一场“$topic”的 $strength 匹配！';
  }

  @override
  String get acceptChallenge => '接受挑战';

  @override
  String get globalMatchAwaiting => '全球匹配等待中';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return '在 $language 中与您水平相当的人一起玩。';
  }

  @override
  String get voiceGameReady => '语音游戏准备就绪！';

  @override
  String get voiceGameReadySubtitle => '您的小组成员已开始一场匹配。立即加入以赚取积分！';

  @override
  String get joinMatch => '加入匹配';

  @override
  String get friendlyMatchAwaiting => '好友匹配等待中';

  @override
  String get friendlyMatchAwaitingSubtitle => '每说对一个短语可获得 +10 分。';

  @override
  String get startingGame => '正在开始游戏...';

  @override
  String get startGameDialogDescription => '选择主题、课程，并从小组中选择您想一起玩的人。';

  @override
  String get topicLabel => '主题';

  @override
  String get lessonLabel => '课程';

  @override
  String get selectDifficulty => '选择难度';

  @override
  String get selectFriendlyPlayers => '选择好友玩家 (2-5)';

  @override
  String get liveInChat => '在聊天中';

  @override
  String get away => '离开';

  @override
  String get findMatch => '寻找匹配';

  @override
  String get friendly => '好友匹配';

  @override
  String get errorSelectTopicStrength => '请选择主题和实力级别。';

  @override
  String get errorSelectTopicLessonStrength => '请选择主题、课程和实力级别。';

  @override
  String get errorSelectAtLeastTwoPlayers => '至少选择 2 名玩家以开始。';

  @override
  String get voiceGameRulesTitle => '语音游戏规则';

  @override
  String get voiceGameRulesDescription => '请查看下面的游戏规则和评分细节。';

  @override
  String get gotIt => '明白了！';

  @override
  String get findMatchRuleTitle => '寻找匹配';

  @override
  String get findMatchRuleDescription => '挑战全球范围内水平相当且学习相同主题的随机对手。';

  @override
  String get friendlyRuleTitle => '好友匹配';

  @override
  String get friendlyRuleDescription => '直接与当前小组中选定的成员一起玩。';

  @override
  String get scoringRuleTitle => '评分';

  @override
  String get scoringRuleDescription => '经 AI 验证，每个正确的发音匹配或准确的翻译可获得 +10 分。';

  @override
  String get turnsRuleTitle => '回合';

  @override
  String get turnsRuleDescription => '玩家轮流发言。使用麦克风捕捉您的声音进行实时验证。';

  @override
  String get prerequisiteRuleTitle => '前提条件';

  @override
  String get prerequisiteRuleDescription => '建议在玩之前完成主题的“学习路径”课程，以确保您掌握所需的词汇。';

  @override
  String get difficultyRuleTitle => '难度';

  @override
  String get difficultyRuleDescription => '游戏题目根据您当前的语言实力（初学者、中级或专业）自动设置。';

  @override
  String get fairplayRuleTitle => '公平竞争';

  @override
  String get fairplayRuleDescription => '为了保持游戏的趣味性和有效性，请避免在游戏过程中使用外部翻译工具或词典。';

  @override
  String get cancellationRuleTitle => '取消';

  @override
  String get cancellationRuleDescription => '您可以随时拒绝或取消匹配邀请。取消活动会话将结束所有玩家的游戏。';

  @override
  String get chatTitle => '聊天';

  @override
  String get liveNow => '当前在线：';

  @override
  String get severalTyping => '几个人正在输入...';

  @override
  String oneTyping(String name) {
    return '$name 正在输入...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 和 $name2 正在输入...';
  }

  @override
  String get typeMessagePlaceholder => '输入消息...';

  @override
  String replyingTo(String name) {
    return '回复 $name';
  }

  @override
  String get translationInstruction => '点击聊天一次查看翻译。\n双击关闭翻译';

  @override
  String get editMessageTitle => '编辑消息';

  @override
  String get editMessagePlaceholder => '编辑您的消息...';

  @override
  String get save => '保存';

  @override
  String get cannotSave => '无法保存';

  @override
  String get messageEmptyError => '消息不能为空。';

  @override
  String get speak => '说话';

  @override
  String get reply => '回复';

  @override
  String get edit => '编辑';

  @override
  String get copy => '复制';

  @override
  String get translating => '翻译中...';

  @override
  String get unknownUser => '未知用户';

  @override
  String get originalSender => '原始发送者';

  @override
  String get checking => '正在检查...';

  @override
  String get edited => '(已编辑)';

  @override
  String get gameCancelled => '游戏已取消。正在返回聊天...';

  @override
  String get initializingContent => '正在初始化游戏内容...';

  @override
  String get yourTurn => '到你了！';

  @override
  String waitingForPlayer(int index) {
    return '等待玩家 $index...';
  }

  @override
  String translateToLanguage(String language) {
    return '翻译成 $language：';
  }

  @override
  String get listening => '正在倾听...';

  @override
  String get analyzing => '正在分析...';

  @override
  String get correct => '正确！';

  @override
  String get incorrect => '错误';

  @override
  String get pointsAdded => '+10 分';

  @override
  String get congratulations => '恭喜！';

  @override
  String get gameOver => '游戏结束';

  @override
  String get itsADraw => '平局！';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames 获胜！';
  }

  @override
  String get player => '玩家';

  @override
  String get backToChat => '返回聊天';

  @override
  String get playAgain => '再玩一次';

  @override
  String get microphonePermission => '麦克风权限';

  @override
  String get micPermissionDetailed => '玩语音游戏需要麦克风权限。请在设备设置中启用它。';

  @override
  String get openSettings => '打开设置';

  @override
  String get micPermissionRequired => '玩语音游戏需要麦克风权限。';

  @override
  String get speechNotEnabled => '语音功能未启用或已在倾听。';

  @override
  String get micAlreadyActive => '麦克风已激活。';

  @override
  String get speechInitFailed => '语音识别初始化失败或未获许可。';

  @override
  String get gameSessionEnded => '游戏会话已结束';

  @override
  String get gameSessionEndedDescription => '此游戏会话已被玩家取消或关闭。';

  @override
  String get findNewMatch => '寻找新匹配';

  @override
  String get endGame => '结束游戏？';

  @override
  String get endGameConfirm => '您确定要取消这场活动中的游戏吗？';

  @override
  String get keepPlaying => '继续玩';

  @override
  String get cancelGame => '取消游戏';

  @override
  String playerLeftGame(String name) {
    return '$name 已离开游戏。';
  }

  @override
  String questionCountIndicator(int count) {
    return '第 $count 题 / 共 10 题';
  }

  @override
  String get globalMatchmakingTitle => '全球匹配';

  @override
  String get opponentFound => '找到对手！';

  @override
  String get challengeReceived => '收到挑战！';

  @override
  String get waitingForResponse => '等待响应...';

  @override
  String waitingForOpponentToAccept(String name) {
    return '等待 $name 接受...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name 正在等你...';
  }

  @override
  String get you => '您';

  @override
  String get opponent => '对手';

  @override
  String lookingForPartners(String strength, String language) {
    return '正在寻找 $language 的\n$strength 水平伙伴...';
  }

  @override
  String get indexRequiredError => '需要索引。请检查您的控制台以获取链接。';

  @override
  String get connectionIssueRetrying => '连接问题。正在重试...';

  @override
  String invitationSentTo(String name) {
    return '已向 $name 发送邀请！';
  }

  @override
  String get failedToSendInvitation => '发送邀请失败。';

  @override
  String get matchAccepted => '匹配已接受！';

  @override
  String get preparingGame => '正在准备游戏...';

  @override
  String get tapProfileToInvite => '点击网页中的资料以邀请他们。';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return '主题：$topic • $strength';
  }

  @override
  String get forgotPasswordTitle => '忘记密码？';

  @override
  String get forgotPasswordDescription => '别担心！在下面输入您的电子邮件以接收密码重置链接。';

  @override
  String get sendResetLink => '发送重置链接';

  @override
  String get backToLogin => '‹ 返回登录';

  @override
  String get userProfileTitle => '用户资料';

  @override
  String get about => '关于';

  @override
  String get noBioYet => '该用户尚未编写简介。';

  @override
  String get loading => '加载中...';

  @override
  String get dismiss => '忽略';

  @override
  String get selectLanguageForContent => '选择用于生成内容的语言。';

  @override
  String get setLanguageLevelPrompt => '请先在您的资料中设置语言级别。';

  @override
  String get generatingQuestions => '正在生成新题目...';

  @override
  String get noQuestionsYet => '尚无题目';

  @override
  String get noQuestionsFoundDescription => '我们找不到适合您当前级别的题目。点击下方生成新鲜内容！';

  @override
  String get generateContent => '生成内容';

  @override
  String questionProgress(int index, int total) {
    return '题目 $index / 共 $total';
  }

  @override
  String get continueLabel => '继续';

  @override
  String get checkAnswer => '检查答案';

  @override
  String get gotItLabel => '知道了';

  @override
  String correctAnswerLabel(String answer) {
    return '正确答案：$answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return '我们保存了您在 $lesson 的进度。您想继续还是重新开始？';
  }

  @override
  String get continueQuiz => '继续测验';

  @override
  String get startOver => '重新开始';

  @override
  String get levelUpSuccess => '您刚刚提升了您的技能！';

  @override
  String get accuracy => '准确率';

  @override
  String get points => '积分';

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
