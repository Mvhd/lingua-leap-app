// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get welcomeBack => 'おかえりなさい！';

  @override
  String get loginToContinue => 'ログインして学習を続けましょう。';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get loginButton => 'ログイン';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get dontHaveAccount => 'アカウントをお持ちでないですか？';

  @override
  String get signUp => '新規登録';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get continueWith => 'または以下で続行';

  @override
  String get selectLanguageLevel => '言語レベルを選択してください';

  @override
  String get freeUserLevelLock =>
      '無料ユーザーは初級レベルに固定されています。プレミアムにアップグレードして、より高い難易度に挑戦しましょう！';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'プレミアムにアップグレード';

  @override
  String get cancel => 'キャンセル';

  @override
  String get upgrade => 'アップグレード';

  @override
  String get resumeLessons => 'レッスンを再開';

  @override
  String get resumeLessonsSubtitle => '個人レッスンの続きから始めましょう。';

  @override
  String get deactivateTopic => 'トピックを無効化';

  @override
  String get deactivateTopicSubtitle => '進捗を一時停止し、学習リストから削除します。';

  @override
  String get areYouSure => 'よろしいですか？';

  @override
  String removeTopicConfirm(String topic) {
    return '学習リストから「$topic」を削除します。いつでも再開できます。';
  }

  @override
  String get deactivate => '無効化';

  @override
  String topicDeactivated(String topic) {
    return '$topic が無効化されました';
  }

  @override
  String get maybeLater => '後で';

  @override
  String get startLearning => '学習を開始';

  @override
  String get chooseExperience => 'あなたの目標に合った学習体験を選択してください。';

  @override
  String get soloJourney => 'ソロジャーニー';

  @override
  String get soloJourneySubtitle => '自分のペースで基礎をマスターしましょう。';

  @override
  String get groupChallenge => 'グループチャレンジ';

  @override
  String get groupChallengeSubtitle => '他の学習者と協力し、競い合いましょう。';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic がグループ学習に追加されました！';
  }

  @override
  String get fullImmersion => 'フルイマージョン';

  @override
  String get fullImmersionSubtitle => '最も効果的な方法です。ソロとグループの両方が含まれます。';

  @override
  String get notNow => '今はしない';

  @override
  String get recommended => 'おすすめ';

  @override
  String get missedTopics => '見逃したトピック';

  @override
  String get missedMessages => '未読メッセージ';

  @override
  String get newTopic => '新しいトピック';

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
  String get noLearningTopics => '利用可能な学習トピックはありません。';

  @override
  String get premium => 'プレミアム';

  @override
  String get welcomeBackGreeting => 'おかえりなさい、';

  @override
  String get upgradeNow => '今すぐアップグレード';

  @override
  String get freeUserTopicLimit =>
      '無料ユーザーはデフォルトのトピックのみ使用できます。アップグレードして独自のトピックを作成しましょう！';

  @override
  String get profileTitle => 'プロフィール';

  @override
  String get userNotFound => 'ユーザープロフィールが見つかりません。';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '次のレベルまであと $percentage%';
  }

  @override
  String get strength => 'レベル';

  @override
  String get learning => '学習中';

  @override
  String get noLanguagesSelected => '言語が選択されていません';

  @override
  String get signOut => 'ログアウト';

  @override
  String get signingOut => 'ログアウト中...';

  @override
  String get bio => '自己紹介';

  @override
  String get bioPlaceholder => 'コミュニティに自己紹介しましょう...';

  @override
  String get editBio => '自己紹介を編集';

  @override
  String get saveBio => '自己紹介を保存';

  @override
  String get bioLimitError => '自己紹介は150文字以内で入力してください';

  @override
  String get bioUpdateSuccess => '自己紹介を更新しました';

  @override
  String get profilePictureUpdateSuccess => 'プロフィール写真を更新しました！';

  @override
  String profilePictureUpdateError(String error) {
    return '写真の更新に失敗しました: $error';
  }

  @override
  String get location => '場所';

  @override
  String get noLocationSet => '場所が設定されていません';

  @override
  String get locationMatchmakingPrompt => 'マッチングに表示される場所を設定しましょう';

  @override
  String locationUpdateSuccess(String country) {
    return '場所を $country に更新しました';
  }

  @override
  String get locationGpsError => '場所を特定できません。GPS設定を確認してください。';

  @override
  String get settingsTitle => '設定';

  @override
  String get themeMode => 'テーマ設定';

  @override
  String get lightTheme => 'ライトテーマ';

  @override
  String get darkTheme => 'ダークテーマ';

  @override
  String get languageLevel => '言語レベル';

  @override
  String get notSet => '未設定';

  @override
  String get editLearningLanguages => '学習言語を編集';

  @override
  String get noLanguagesSelectedYet => '言語がまだ選択されていません。';

  @override
  String get dailyReminders => '毎日の学習リマインダー';

  @override
  String get dailyRemindersSubtitle => 'トピックに関する練習問題が毎日届きます';

  @override
  String get dailyRemindersEnabled => 'リマインダーをオンにしました';

  @override
  String get dailyRemindersDisabled => 'リマインダーをオフにしました';

  @override
  String get locationDiscoverability => '場所の公開設定';

  @override
  String get locationDiscoverabilitySubtitle => 'マッチウェブで他のユーザーに場所を表示します';

  @override
  String get locationDiscoverabilityEnabled => '場所の公開をオンにしました';

  @override
  String get locationDiscoverabilityDisabled => '場所の公開をオフにしました';

  @override
  String get deactivateAccount => 'アカウントを削除';

  @override
  String get deactivateAccountConfirm =>
      '本当によろしいですか？この操作は取り消せません。再度ログインできなくなります。';

  @override
  String get deactivatingAccount => 'アカウントを削除中...';

  @override
  String deactivateAccountError(String error) {
    return '削除に失敗しました: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      '上位レベルはロックされています。プレミアムにアップグレードして難易度を変更しましょう！';

  @override
  String languageLevelUpdated(String strength) {
    return '言語レベルを $strength に更新しました';
  }

  @override
  String get myGroups => 'マイグループ';

  @override
  String get joinGroup => 'グループに参加';

  @override
  String get join => '参加';

  @override
  String get enterGroupCode => 'グループコードを入力';

  @override
  String get joinGroupSuccess => 'グループに参加しました！';

  @override
  String get noGroupsJoined => 'まだグループに参加していません。\n新しく作成してみましょう！';

  @override
  String get newGroup => '新しいグループ';

  @override
  String pendingInvitations(int count) {
    return '招待が届いています ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return '言語: $language';
  }

  @override
  String get decline => '拒否';

  @override
  String get accept => '承認';

  @override
  String get joinedGroupSuccess => 'グループに参加しました！';

  @override
  String inviteToGroup(String groupName) {
    return '$groupName に招待';
  }

  @override
  String get searchByPlaceholder => '名前またはメールアドレスで検索...';

  @override
  String get typeToFindUsers => '入力してユーザーを検索';

  @override
  String get noUsersMatched => '一致するユーザーが見つかりません';

  @override
  String get invite => '招待';

  @override
  String invitationSent(String displayName) {
    return '$displayName さんに招待を送信しました！';
  }

  @override
  String membersOfGroup(String groupName) {
    return '$groupName のメンバー';
  }

  @override
  String get creator => '作成者';

  @override
  String get member => 'メンバー';

  @override
  String get removeMember => 'メンバーを削除しますか？';

  @override
  String removeMemberConfirm(String displayName) {
    return '本当に $displayName さんをグループから削除しますか？';
  }

  @override
  String get remove => '削除';

  @override
  String memberRemoved(String displayName) {
    return '$displayName さんを削除しました。';
  }

  @override
  String get leaveGroup => 'グループを退会しますか？';

  @override
  String leaveGroupConfirm(String groupName) {
    return '本当に「$groupName」を退会しますか？';
  }

  @override
  String get leave => '退会';

  @override
  String get leftGroupSuccess => 'グループを退会しました。';

  @override
  String get deleteGroup => 'グループを削除しますか？';

  @override
  String deleteGroupConfirm(String groupName) {
    return '本当に「$groupName」を完全に削除しますか？この操作は取り消せません。';
  }

  @override
  String get delete => '削除';

  @override
  String get deleteGroupSuccess => 'グループを削除しました。';

  @override
  String groupCodeLabel(String code) {
    return 'コード: $code';
  }

  @override
  String get codeCopied => 'コードをコピーしました！';

  @override
  String get manageMembers => 'メンバー管理';

  @override
  String get deleteGroupMenu => 'グループを削除';

  @override
  String get leaveGroupMenu => 'グループを退会';

  @override
  String memberCount(int count, int max) {
    return '$count/$max 人のメンバー';
  }

  @override
  String get freeUserGroupLimit =>
      '無料ユーザーはグループを1つしか作成できません。アップグレードして無制限に作成しましょう！';

  @override
  String get createGroup => '新しいグループを作成';

  @override
  String get groupNamePlaceholder => 'グループ名（例：フランス語グループ）';

  @override
  String get selectLanguagePlaceholder => '言語を選択';

  @override
  String get groupCreateSuccess => 'グループを作成しました！';

  @override
  String get pleaseSelectLanguage => '言語を選択してください。';

  @override
  String get groupNameSuffixError => '名前は「 Group」で終わる必要があります（例：Spanish Group）。';

  @override
  String get languageMismatchError => '名前が対応言語と一致しません';

  @override
  String get groupNamePrefixError => '名前は対応言語で始まる必要があります（例：French Group）。';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'LinguaLeap に参加';

  @override
  String get joinSubtitle => 'アカウントを作成して学習を始めましょう。';

  @override
  String get fullNamePlaceholder => 'フルネーム / ユーザー名';

  @override
  String get usernameRequired => 'ユーザー名は必須です';

  @override
  String get usernameTaken => 'このユーザー名は既に使用されています';

  @override
  String get emailRequired => 'メールアドレスは必須です';

  @override
  String get invalidEmail => 'メールアドレスが無効です';

  @override
  String get emailExists => 'このメールアドレスは既に登録されています';

  @override
  String get passwordRequired => 'パスワードは必須です';

  @override
  String get passwordMinLength => 'パスワードは6文字以上で入力してください';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get registrationSuccessMessage => '登録が完了しました！\nOKを押して続行してください';

  @override
  String get createAccountButton => 'アカウント作成';

  @override
  String get joinWith => '連携して登録:';

  @override
  String get alreadyHaveAccount => '既にアカウントをお持ちですか？ ';

  @override
  String get logIn => 'ログイン';

  @override
  String get errorTitle => 'エラー';

  @override
  String get messageTitle => 'メッセージ';

  @override
  String get opponentDeclined => '対戦相手が拒否しました。後でもう一度お試しください。';

  @override
  String get globalMatchInvite => 'グローバルマッチの招待！';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName さんから、$language の $strength マッチ「$topic」の挑戦が届きました！';
  }

  @override
  String get acceptChallenge => '挑戦を受ける';

  @override
  String get globalMatchAwaiting => 'グローバルマッチ待機中';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return '$language で同じレベルの相手と対戦しましょう。';
  }

  @override
  String get voiceGameReady => 'ボイスゲームの準備完了！';

  @override
  String get voiceGameReadySubtitle => 'グループメンバーがマッチを開始しました。参加してポイントを獲得しましょう！';

  @override
  String get joinMatch => 'マッチに参加';

  @override
  String get friendlyMatchAwaiting => 'フレンドリーマッチ待機中';

  @override
  String get friendlyMatchAwaitingSubtitle => '正解ごとに +10 ポイント獲得できます。';

  @override
  String get startingGame => 'ゲームを開始しています...';

  @override
  String get startGameDialogDescription => 'トピックとレッスンを選択し、グループから対戦相手を選んでください。';

  @override
  String get topicLabel => 'トピック';

  @override
  String get lessonLabel => 'レッスン';

  @override
  String get selectDifficulty => '難易度を選択';

  @override
  String get selectFriendlyPlayers => 'フレンドリープレイヤーを選択 (2-5人)';

  @override
  String get liveInChat => 'チャット中';

  @override
  String get away => '離席中';

  @override
  String get findMatch => 'マッチを探す';

  @override
  String get friendly => 'フレンドリー';

  @override
  String get errorSelectTopicStrength => 'トピックと難易度を選択してください。';

  @override
  String get errorSelectTopicLessonStrength => 'トピック、レッスン、難易度を選択してください。';

  @override
  String get errorSelectAtLeastTwoPlayers => '開始するには少なくとも2人のプレイヤーを選択してください。';

  @override
  String get voiceGameRulesTitle => 'ボイスゲームのルール';

  @override
  String get voiceGameRulesDescription => '以下のゲームルールとスコアの詳細を確認してください。';

  @override
  String get gotIt => '了解！';

  @override
  String get findMatchRuleTitle => 'マッチを探す';

  @override
  String get findMatchRuleDescription => '同じレベルで同じトピックを学習している世界中の相手と対戦します。';

  @override
  String get friendlyRuleTitle => 'フレンドリー';

  @override
  String get friendlyRuleDescription => 'グループのメンバーを選択して直接対戦します。';

  @override
  String get scoringRuleTitle => 'スコア';

  @override
  String get scoringRuleDescription =>
      'AIによって正しい発音または正確な翻訳と判定されると +10 ポイント獲得できます。';

  @override
  String get turnsRuleTitle => 'ターン制';

  @override
  String get turnsRuleDescription =>
      'プレイヤーは交代で話します。マイクを使って声を録音し、リアルタイムで判定を受けます。';

  @override
  String get prerequisiteRuleTitle => '前提条件';

  @override
  String get prerequisiteRuleDescription =>
      '必要な語彙を身につけるため、対戦前に「学習トラック」のレッスンを完了することをお勧めします。';

  @override
  String get difficultyRuleTitle => '難易度';

  @override
  String get difficultyRuleDescription =>
      'ゲームの出題は、あなたの現在の言語レベル（初級、中級、プロ）に基づいて自動的に設定されます。';

  @override
  String get fairplayRuleTitle => 'フェアプレイ';

  @override
  String get fairplayRuleDescription => '学習効果を高めるため、ゲーム中の翻訳ツールや辞書の使用は控えましょう。';

  @override
  String get cancellationRuleTitle => 'キャンセル';

  @override
  String get cancellationRuleDescription =>
      '招待の拒否やマッチのキャンセルはいつでも可能です。進行中のセッションをキャンセルすると、全員のゲームが終了します。';

  @override
  String get chatTitle => 'チャット';

  @override
  String get liveNow => 'オンライン:';

  @override
  String get severalTyping => '数人が入力中...';

  @override
  String oneTyping(String name) {
    return '$name さんが入力中...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 さんと $name2 さんが入力中...';
  }

  @override
  String get typeMessagePlaceholder => 'メッセージを入力...';

  @override
  String replyingTo(String name) {
    return '$name さんに返信';
  }

  @override
  String get translationInstruction => 'メッセージを1回タップで翻訳を表示、\n2回タップで翻訳を閉じます';

  @override
  String get editMessageTitle => 'メッセージを編集';

  @override
  String get editMessagePlaceholder => 'メッセージを編集...';

  @override
  String get save => '保存';

  @override
  String get cannotSave => '保存できません';

  @override
  String get messageEmptyError => 'メッセージを入力してください。';

  @override
  String get speak => '話す';

  @override
  String get reply => '返信';

  @override
  String get edit => '編集';

  @override
  String get copy => 'コピー';

  @override
  String get translating => '翻訳中...';

  @override
  String get unknownUser => '不明なユーザー';

  @override
  String get originalSender => '元の送信者';

  @override
  String get checking => '確認中...';

  @override
  String get edited => '(編集済み)';

  @override
  String get gameCancelled => 'ゲームがキャンセルされました。チャットに戻ります...';

  @override
  String get initializingContent => 'ゲーム内容を初期化中...';

  @override
  String get yourTurn => 'あなたの番です！';

  @override
  String waitingForPlayer(int index) {
    return 'プレイヤー $index を待っています...';
  }

  @override
  String translateToLanguage(String language) {
    return '$language に翻訳してください:';
  }

  @override
  String get listening => '聞き取り中...';

  @override
  String get analyzing => '解析中...';

  @override
  String get correct => '正解！';

  @override
  String get incorrect => '不正解';

  @override
  String get pointsAdded => '+10 ポイント';

  @override
  String get congratulations => 'おめでとうございます！';

  @override
  String get gameOver => 'ゲーム終了';

  @override
  String get itsADraw => '引き分けです！';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames の勝利！';
  }

  @override
  String get player => 'プレイヤー';

  @override
  String get backToChat => 'チャットに戻る';

  @override
  String get playAgain => 'もう一度遊ぶ';

  @override
  String get microphonePermission => 'マイクの使用許可';

  @override
  String get micPermissionDetailed => 'ボイスゲームを遊ぶにはマイクの使用許可が必要です。設定から許可してください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get micPermissionRequired => 'ボイスゲームを遊ぶにはマイクの使用許可が必要です。';

  @override
  String get speechNotEnabled => '音声入力が無効か、既に聞き取り中です。';

  @override
  String get micAlreadyActive => 'マイクは既にアクティブです。';

  @override
  String get speechInitFailed => '音声認識の初期化に失敗したか、許可されませんでした。';

  @override
  String get gameSessionEnded => 'ゲーム終了';

  @override
  String get gameSessionEndedDescription => 'プレイヤーによってゲームがキャンセルまたは終了されました。';

  @override
  String get findNewMatch => '新しいマッチを探す';

  @override
  String get endGame => 'ゲームを終了しますか？';

  @override
  String get endGameConfirm => '進行中のゲームをキャンセルしてもよろしいですか？';

  @override
  String get keepPlaying => '続ける';

  @override
  String get cancelGame => 'キャンセル';

  @override
  String playerLeftGame(String name) {
    return '$name さんが退出しました。';
  }

  @override
  String questionCountIndicator(int count) {
    return '残り $count 問 / 10 問中';
  }

  @override
  String get globalMatchmakingTitle => 'グローバルマッチング';

  @override
  String get opponentFound => '対戦相手が見つかりました！';

  @override
  String get challengeReceived => '挑戦状が届きました！';

  @override
  String get waitingForResponse => '応答待機中...';

  @override
  String waitingForOpponentToAccept(String name) {
    return '$name さんの承諾を待っています...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name さんが待っています...';
  }

  @override
  String get you => 'あなた';

  @override
  String get opponent => '対戦相手';

  @override
  String lookingForPartners(String strength, String language) {
    return '$language の $strength レベルで\n対戦相手を探しています...';
  }

  @override
  String get indexRequiredError => 'インデックスが必要です。コンソールのリンクを確認してください。';

  @override
  String get connectionIssueRetrying => '接続エラー。再試行中...';

  @override
  String invitationSentTo(String name) {
    return '$name さんに招待を送信しました！';
  }

  @override
  String get failedToSendInvitation => '招待の送信に失敗しました。';

  @override
  String get matchAccepted => 'マッチ成立！';

  @override
  String get preparingGame => 'ゲームを準備中...';

  @override
  String get tapProfileToInvite => 'ウェブ上のプロフィールをタップして招待しましょう。';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'トピック: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'パスワードをお忘れですか？';

  @override
  String get forgotPasswordDescription =>
      'ご心配なく。メールアドレスを入力すると、再設定用のリンクをお送りします。';

  @override
  String get sendResetLink => 'リセットリンクを送信';

  @override
  String get backToLogin => '‹ ログインに戻る';

  @override
  String get userProfileTitle => 'ユーザープロフィール';

  @override
  String get about => '自己紹介';

  @override
  String get noBioYet => 'このユーザーはまだ自己紹介を書いていません。';

  @override
  String get loading => '読み込み中...';

  @override
  String get dismiss => '閉じる';

  @override
  String get selectLanguageForContent => 'コンテンツを生成する言語を選択してください。';

  @override
  String get setLanguageLevelPrompt => 'まずプロフィールから言語レベルを設定してください。';

  @override
  String get generatingQuestions => '新しい問題を生成中...';

  @override
  String get noQuestionsYet => '問題がありません';

  @override
  String get noQuestionsFoundDescription =>
      '現在のレベルに合う問題が見つかりませんでした。下のボタンから新しいコンテンツを生成しましょう！';

  @override
  String get generateContent => 'コンテンツを生成';

  @override
  String questionProgress(int index, int total) {
    return '第 $index 問 / 全 $total 問';
  }

  @override
  String get continueLabel => '次へ';

  @override
  String get checkAnswer => '答え合わせ';

  @override
  String get gotItLabel => 'わかった';

  @override
  String correctAnswerLabel(String answer) {
    return '正解: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return '$lesson の進捗が保存されています。続きから始めますか？それとも最初からやり直しますか？';
  }

  @override
  String get continueQuiz => '続きから';

  @override
  String get startOver => '最初から';

  @override
  String get levelUpSuccess => 'スキルアップしました！';

  @override
  String get accuracy => '正解率';

  @override
  String get points => 'ポイント';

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
