// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get welcomeBack => 'С возвращением!';

  @override
  String get loginToContinue => 'Войдите, чтобы продолжить обучение.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get loginButton => 'ВОЙТИ';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get dontHaveAccount => 'Нет аккаунта?';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get continueWith => 'ИЛИ ПРОДОЛЖИТЬ ЧЕРЕЗ';

  @override
  String get selectLanguageLevel => 'Выберите уровень владения языком';

  @override
  String get freeUserLevelLock =>
      'Бесплатным пользователям доступен только уровень \'Начинающий\'. Перейдите на Premium для повышения сложности!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Перейти на Premium';

  @override
  String get cancel => 'Отмена';

  @override
  String get upgrade => 'Обновить';

  @override
  String get resumeLessons => 'Продолжить уроки';

  @override
  String get resumeLessonsSubtitle =>
      'Продолжите с того места, где остановились в соло-уроках.';

  @override
  String get deactivateTopic => 'Деактивировать тему';

  @override
  String get deactivateTopicSubtitle =>
      'Приостановить прогресс и убрать тему из активного изучения.';

  @override
  String get areYouSure => 'Вы уверены?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Это удалит \'$topic\' из вашего списка активного изучения. Вы можете активировать ее снова в любое время.';
  }

  @override
  String get deactivate => 'Деактивировать';

  @override
  String topicDeactivated(String topic) {
    return 'Тема $topic деактивирована';
  }

  @override
  String get maybeLater => 'Может позже';

  @override
  String get startLearning => 'Начать обучение';

  @override
  String get chooseExperience =>
      'Выберите формат обучения, который лучше всего соответствует вашим целям.';

  @override
  String get soloJourney => 'Соло-путешествие';

  @override
  String get soloJourneySubtitle =>
      'Осваивайте основы в своем собственном темпе.';

  @override
  String get groupChallenge => 'Групповой вызов';

  @override
  String get groupChallengeSubtitle =>
      'Сотрудничайте и соревнуйтесь с другими учениками.';

  @override
  String addedToGroupStudy(String topic) {
    return 'Тема $topic добавлена в групповое обучение!';
  }

  @override
  String get fullImmersion => 'Полное погружение';

  @override
  String get fullImmersionSubtitle =>
      'Самый эффективный способ. Включает соло и групповые занятия.';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get recommended => 'Рекомендуемое';

  @override
  String get missedTopics => 'Пропущенные темы';

  @override
  String get missedMessages => 'Пропущенные сообщения';

  @override
  String get newTopic => 'НОВАЯ ТЕМА';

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
  String get noLearningTopics => 'Нет доступных тем для обучения.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'С возвращением,';

  @override
  String get upgradeNow => 'Обновить сейчас';

  @override
  String get freeUserTopicLimit =>
      'Бесплатные пользователи могут использовать только стандартные темы. Обновитесь, чтобы создавать свои собственные темы для обучения!';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get userNotFound => 'Профиль пользователя не найден.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% до следующего уровня';
  }

  @override
  String get strength => 'Сила';

  @override
  String get learning => 'Изучение';

  @override
  String get noLanguagesSelected => 'Языки не выбраны';

  @override
  String get signOut => 'Выйти';

  @override
  String get signingOut => 'Выход...';

  @override
  String get bio => 'О себе';

  @override
  String get bioPlaceholder => 'Расскажите сообществу о себе...';

  @override
  String get editBio => 'Изменить \'О себе\'';

  @override
  String get saveBio => 'Сохранить \'О себе\'';

  @override
  String get bioLimitError =>
      'Раздел \'О себе\' не может превышать 150 символов';

  @override
  String get bioUpdateSuccess => 'Информация обновлена';

  @override
  String get profilePictureUpdateSuccess => 'Фото профиля обновлено!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Ошибка обновления фото: $error';
  }

  @override
  String get location => 'Местоположение';

  @override
  String get noLocationSet => 'Местоположение не задано';

  @override
  String get locationMatchmakingPrompt =>
      'Укажите местоположение, чтобы участвовать в подборе игроков';

  @override
  String locationUpdateSuccess(String country) {
    return 'Местоположение обновлено на $country';
  }

  @override
  String get locationGpsError =>
      'Не удалось определить местоположение. Проверьте настройки GPS.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get themeMode => 'Тема';

  @override
  String get lightTheme => 'Светлая тема';

  @override
  String get darkTheme => 'Темная тема';

  @override
  String get languageLevel => 'Уровень языка';

  @override
  String get notSet => 'Не задано';

  @override
  String get editLearningLanguages => 'Изменить изучаемые языки';

  @override
  String get noLanguagesSelectedYet => 'Языки еще не выбраны.';

  @override
  String get dailyReminders => 'Ежедневные напоминания';

  @override
  String get dailyRemindersSubtitle =>
      'Получайте ежедневные практические фразы по вашим темам';

  @override
  String get dailyRemindersEnabled => 'Напоминания включены';

  @override
  String get dailyRemindersDisabled => 'Напоминания выключены';

  @override
  String get locationDiscoverability => 'Видимость местоположения';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Позволить другим видеть ваше местоположение в Match Web';

  @override
  String get locationDiscoverabilityEnabled => 'Видимость включена';

  @override
  String get locationDiscoverabilityDisabled => 'Видимость выключена';

  @override
  String get deactivateAccount => 'Деактивировать аккаунт';

  @override
  String get deactivateAccountConfirm =>
      'Вы уверены? Это действие необратимо, вы не сможете снова войти в свой аккаунт.';

  @override
  String get deactivatingAccount => 'Деактивация аккаунта...';

  @override
  String deactivateAccountError(String error) {
    return 'Ошибка деактивации: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Высокие уровни заблокированы. Перейдите на Premium, чтобы изменить сложность!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Уровень языка обновлен на $strength';
  }

  @override
  String get myGroups => 'Мои группы';

  @override
  String get joinGroup => 'Вступить в группу';

  @override
  String get join => 'Вступить';

  @override
  String get enterGroupCode => 'Введите код группы';

  @override
  String get joinGroupSuccess => 'Вы успешно вступили в группу!';

  @override
  String get noGroupsJoined =>
      'Вы еще не состоите ни в одной группе.\nСоздайте свою, чтобы начать!';

  @override
  String get newGroup => 'НОВАЯ ГРУППА';

  @override
  String pendingInvitations(int count) {
    return 'Ожидающие приглашения ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Язык: $language';
  }

  @override
  String get decline => 'Отклонить';

  @override
  String get accept => 'Принять';

  @override
  String get joinedGroupSuccess => 'Успешно вступили в группу!';

  @override
  String inviteToGroup(String groupName) {
    return 'Пригласить в $groupName';
  }

  @override
  String get searchByPlaceholder => 'Поиск по имени или email...';

  @override
  String get typeToFindUsers => 'Начните вводить, чтобы найти пользователей';

  @override
  String get noUsersMatched => 'Пользователи не найдены';

  @override
  String get invite => 'Пригласить';

  @override
  String invitationSent(String displayName) {
    return 'Приглашение отправлено $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Участники $groupName';
  }

  @override
  String get creator => 'Создатель';

  @override
  String get member => 'Участник';

  @override
  String get removeMember => 'Удалить участника?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Вы уверены, что хотите удалить $displayName из этой группы?';
  }

  @override
  String get remove => 'Удалить';

  @override
  String memberRemoved(String displayName) {
    return '$displayName удален.';
  }

  @override
  String get leaveGroup => 'Покинуть группу?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Вы уверены, что хотите покинуть группу \"$groupName\"?';
  }

  @override
  String get leave => 'Покинуть';

  @override
  String get leftGroupSuccess => 'Вы покинули группу.';

  @override
  String get deleteGroup => 'Удалить группу?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Вы уверены, что хотите навсегда удалить группу \"$groupName\"? Это действие нельзя отменить.';
  }

  @override
  String get delete => 'Удалить';

  @override
  String get deleteGroupSuccess => 'Группа успешно удалена.';

  @override
  String groupCodeLabel(String code) {
    return 'Код: $code';
  }

  @override
  String get codeCopied => 'Код скопирован в буфер обмена!';

  @override
  String get manageMembers => 'Управление участниками';

  @override
  String get deleteGroupMenu => 'Удалить группу';

  @override
  String get leaveGroupMenu => 'Покинуть группу';

  @override
  String memberCount(int count, int max) {
    return '$count/$max участников';
  }

  @override
  String get freeUserGroupLimit =>
      'Бесплатные пользователи могут создать только одну группу. Обновитесь, чтобы создавать неограниченное количество групп!';

  @override
  String get createGroup => 'Создать новую группу';

  @override
  String get groupNamePlaceholder => 'Название (например, Группа французского)';

  @override
  String get selectLanguagePlaceholder => 'Выберите язык';

  @override
  String get groupCreateSuccess => 'Группа успешно создана!';

  @override
  String get pleaseSelectLanguage => 'Пожалуйста, выберите язык.';

  @override
  String get groupNameSuffixError =>
      'Название должно заканчиваться на \' Group\' (например, \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Название не соответствует поддерживаемому языку';

  @override
  String get groupNamePrefixError =>
      'Название должно начинаться с поддерживаемого языка (например, \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Присоединиться к LinguaLeap';

  @override
  String get joinSubtitle => 'Создайте аккаунт, чтобы начать свое путешествие.';

  @override
  String get fullNamePlaceholder => 'Полное имя / Имя пользователя';

  @override
  String get usernameRequired => 'Имя пользователя обязательно';

  @override
  String get usernameTaken => 'Имя пользователя уже занято';

  @override
  String get emailRequired => 'Email обязателен';

  @override
  String get invalidEmail => 'Неверный формат email';

  @override
  String get emailExists => 'Email уже зарегистрирован';

  @override
  String get passwordRequired => 'Пароль обязателен';

  @override
  String get passwordMinLength => 'Пароль должен быть не менее 6 символов';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get registrationSuccessMessage =>
      'Поздравляем! Вы успешно зарегистрированы.\nНажмите Ок, чтобы продолжить';

  @override
  String get createAccountButton => 'СОЗДАТЬ АККАУНТ';

  @override
  String get joinWith => 'Войти через:';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт? ';

  @override
  String get logIn => 'Войти';

  @override
  String get errorTitle => 'Ошибка';

  @override
  String get messageTitle => 'Сообщение';

  @override
  String get opponentDeclined =>
      'Оппонент отклонил подбор в данный момент. Попробуйте позже.';

  @override
  String get globalMatchInvite => 'Глобальное приглашение на матч!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName бросил вам вызов на $strength матч по теме \"$topic\" на языке $language!';
  }

  @override
  String get acceptChallenge => 'Принять вызов';

  @override
  String get globalMatchAwaiting => 'Ожидание глобального матча';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Играйте с кем-то вашего уровня на языке $language.';
  }

  @override
  String get voiceGameReady => 'Голосовая игра готова!';

  @override
  String get voiceGameReadySubtitle =>
      'Участники вашей группы начали матч. Присоединяйтесь сейчас, чтобы заработать очки!';

  @override
  String get joinMatch => 'Вступить в матч';

  @override
  String get friendlyMatchAwaiting => 'Ожидание дружеского матча';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Зарабатывайте +10 очков за каждую правильную фразу.';

  @override
  String get startingGame => 'Запуск игры...';

  @override
  String get startGameDialogDescription =>
      'Выберите тему, урок и игроков из вашей группы.';

  @override
  String get topicLabel => 'Тема';

  @override
  String get lessonLabel => 'Урок';

  @override
  String get selectDifficulty => 'Выберите сложность';

  @override
  String get selectFriendlyPlayers => 'Выберите игроков (2-5)';

  @override
  String get liveInChat => 'В чате';

  @override
  String get away => 'Нет на месте';

  @override
  String get findMatch => 'НАЙТИ МАТЧ';

  @override
  String get friendly => 'ДРУЖЕСКИЙ';

  @override
  String get errorSelectTopicStrength =>
      'Пожалуйста, выберите тему и уровень сложности.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Пожалуйста, выберите тему, урок и уровень сложности.';

  @override
  String get errorSelectAtLeastTwoPlayers => 'Выберите минимум 2 игроков.';

  @override
  String get voiceGameRulesTitle => 'Правила голосовой игры';

  @override
  String get voiceGameRulesDescription =>
      'Пожалуйста, ознакомьтесь с правилами игры и системой начисления очков.';

  @override
  String get gotIt => 'Понятно!';

  @override
  String get findMatchRuleTitle => 'Найти матч';

  @override
  String get findMatchRuleDescription =>
      'Бросайте вызов случайным оппонентам со всего мира, которые находятся на вашем уровне и изучают ту же тему.';

  @override
  String get friendlyRuleTitle => 'Дружеский';

  @override
  String get friendlyRuleDescription =>
      'Играйте напрямую с выбранными участниками вашей текущей группы.';

  @override
  String get scoringRuleTitle => 'Начисление очков';

  @override
  String get scoringRuleDescription =>
      'Получайте +10 очков за каждое правильное фонетическое совпадение или точный перевод, подтвержденный ИИ.';

  @override
  String get turnsRuleTitle => 'Ходы';

  @override
  String get turnsRuleDescription =>
      'Игроки говорят по очереди. Используйте микрофон для записи голоса для проверки в реальном времени.';

  @override
  String get prerequisiteRuleTitle => 'Условие';

  @override
  String get prerequisiteRuleDescription =>
      'Мы рекомендуем завершить уроки \'Learning Track\' по теме перед началом игры.';

  @override
  String get difficultyRuleTitle => 'Сложность';

  @override
  String get difficultyRuleDescription =>
      'Задания в игре устанавливаются автоматически в зависимости от вашего текущего уровня (Начинающий, Средний или Профи).';

  @override
  String get fairplayRuleTitle => 'Честная игра';

  @override
  String get fairplayRuleDescription =>
      'Чтобы игра была интересной и эффективной, избегайте использования внешних переводчиков или словарей во время игры.';

  @override
  String get cancellationRuleTitle => 'Отмена';

  @override
  String get cancellationRuleDescription =>
      'Вы можете отклонить или отменить приглашение в любое время. Отмена активной сессии завершает игру для всех участников.';

  @override
  String get chatTitle => 'Чат';

  @override
  String get liveNow => 'Сейчас в сети:';

  @override
  String get severalTyping => 'Несколько человек печатают...';

  @override
  String oneTyping(String name) {
    return '$name печатает...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 и $name2 печатают...';
  }

  @override
  String get typeMessagePlaceholder => 'Введите сообщение...';

  @override
  String replyingTo(String name) {
    return 'Ответ пользователю $name';
  }

  @override
  String get translationInstruction =>
      'нажмите один раз, чтобы увидеть перевод. \nнажмите дважды, чтобы скрыть';

  @override
  String get editMessageTitle => 'Редактировать сообщение';

  @override
  String get editMessagePlaceholder => 'Измените сообщение...';

  @override
  String get save => 'Сохранить';

  @override
  String get cannotSave => 'Не удалось сохранить';

  @override
  String get messageEmptyError => 'Сообщение не может быть пустым.';

  @override
  String get speak => 'Сказать';

  @override
  String get reply => 'Ответить';

  @override
  String get edit => 'Изменить';

  @override
  String get copy => 'Копировать';

  @override
  String get translating => 'Перевод...';

  @override
  String get unknownUser => 'Неизвестный пользователь';

  @override
  String get originalSender => 'Отправитель';

  @override
  String get checking => 'проверка...';

  @override
  String get edited => '(изменено)';

  @override
  String get gameCancelled => 'Игра отменена. Возвращение в чат...';

  @override
  String get initializingContent => 'Инициализация игры...';

  @override
  String get yourTurn => 'Ваш ход!';

  @override
  String waitingForPlayer(int index) {
    return 'Ожидание игрока $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Переведите на $language:';
  }

  @override
  String get listening => 'Слушаю...';

  @override
  String get analyzing => 'Анализ...';

  @override
  String get correct => 'ВЕРНО!';

  @override
  String get incorrect => 'НЕВЕРНО';

  @override
  String get pointsAdded => '+10 Очков';

  @override
  String get congratulations => 'ПОЗДРАВЛЯЕМ!';

  @override
  String get gameOver => 'ИГРА ОКОНЧЕНА';

  @override
  String get itsADraw => 'НИЧЬЯ!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames ПОБЕЖДАЕТ!';
  }

  @override
  String get player => 'Игрок';

  @override
  String get backToChat => 'В ЧАТ';

  @override
  String get playAgain => 'ИГРАТЬ СНОВА';

  @override
  String get microphonePermission => 'Доступ к микрофону';

  @override
  String get micPermissionDetailed =>
      'Для голосовой игры требуется доступ к микрофону. Пожалуйста, включите его в настройках устройства.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get micPermissionRequired =>
      'Для голосовой игры требуется доступ к микрофону.';

  @override
  String get speechNotEnabled =>
      'Распознавание речи не включено или уже идет прослушивание.';

  @override
  String get micAlreadyActive => 'Микрофон уже активен.';

  @override
  String get speechInitFailed =>
      'Ошибка инициализации распознавания речи или доступ запрещен.';

  @override
  String get gameSessionEnded => 'Игровая сессия завершена';

  @override
  String get gameSessionEndedDescription =>
      'Эта игра была отменена или закрыта одним из игроков.';

  @override
  String get findNewMatch => 'Найти новый матч';

  @override
  String get endGame => 'Завершить игру?';

  @override
  String get endGameConfirm => 'Вы уверены, что хотите отменить активную игру?';

  @override
  String get keepPlaying => 'Продолжить';

  @override
  String get cancelGame => 'Отменить игру';

  @override
  String playerLeftGame(String name) {
    return '$name покинул игру.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Вопрос $count из 10';
  }

  @override
  String get globalMatchmakingTitle => 'Глобальный подбор';

  @override
  String get opponentFound => 'Оппонент найден!';

  @override
  String get challengeReceived => 'Вызов получен!';

  @override
  String get waitingForResponse => 'Ожидание ответа...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Ожидание, пока $name примет вызов...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name ждет вас...';
  }

  @override
  String get you => 'Вы';

  @override
  String get opponent => 'Оппонент';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Поиск партнеров уровня $strength\nна языке $language...';
  }

  @override
  String get indexRequiredError =>
      'Требуется индекс. Проверьте консоль для получения ссылки.';

  @override
  String get connectionIssueRetrying =>
      'Ошибка соединения. Повторная попытка...';

  @override
  String invitationSentTo(String name) {
    return 'Приглашение отправлено $name!';
  }

  @override
  String get failedToSendInvitation => 'Ошибка отправки приглашения.';

  @override
  String get matchAccepted => 'МАТЧ ПРИНЯТ!';

  @override
  String get preparingGame => 'Подготовка игры...';

  @override
  String get tapProfileToInvite =>
      'Нажмите на профиль в сети, чтобы пригласить его.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Тема: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Забыли пароль?';

  @override
  String get forgotPasswordDescription =>
      'Не беспокойтесь! Введите ваш email ниже, чтобы получить ссылку для сброса пароля.';

  @override
  String get sendResetLink => 'ОТПРАВИТЬ ССЫЛКУ';

  @override
  String get backToLogin => '‹ Назад к входу';

  @override
  String get userProfileTitle => 'Профиль пользователя';

  @override
  String get about => 'О себе';

  @override
  String get noBioYet => 'Этот пользователь еще ничего не написал о себе.';

  @override
  String get loading => 'Загрузка...';

  @override
  String get dismiss => 'Закрыть';

  @override
  String get selectLanguageForContent =>
      'Выберите язык для генерации контента.';

  @override
  String get setLanguageLevelPrompt =>
      'Пожалуйста, сначала установите уровень языка в профиле.';

  @override
  String get generatingQuestions => 'Генерация новых вопросов...';

  @override
  String get noQuestionsYet => 'Вопросов пока нет';

  @override
  String get noQuestionsFoundDescription =>
      'Мы не нашли вопросов для вашего уровня. Нажмите ниже, чтобы сгенерировать новый контент!';

  @override
  String get generateContent => 'СГЕНЕРИРОВАТЬ КОНТЕНТ';

  @override
  String questionProgress(int index, int total) {
    return 'ВОПРОС $index ИЗ $total';
  }

  @override
  String get continueLabel => 'ПРОДОЛЖИТЬ';

  @override
  String get checkAnswer => 'ПРОВЕРИТЬ';

  @override
  String get gotItLabel => 'ПОНЯТНО';

  @override
  String correctAnswerLabel(String answer) {
    return 'Правильный ответ: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Мы сохранили ваш прогресс в $lesson. Хотите продолжить или начать заново?';
  }

  @override
  String get continueQuiz => 'ПРОДОЛЖИТЬ ТЕСТ';

  @override
  String get startOver => 'НАЧАТЬ ЗАНОВО';

  @override
  String get levelUpSuccess => 'Вы только что повысили свои навыки!';

  @override
  String get accuracy => 'ТОЧНОСТЬ';

  @override
  String get points => 'ОЧКИ';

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
