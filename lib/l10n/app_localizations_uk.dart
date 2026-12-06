// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get welcomeBack => 'З поверненням!';

  @override
  String get loginToContinue => 'Увійдіть, щоб продовжити свою подорож.';

  @override
  String get emailLabel => 'Електронна пошта';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get loginButton => 'УВІЙТИ';

  @override
  String get forgotPassword => 'Забули пароль?';

  @override
  String get dontHaveAccount => 'Немає облікового запису?';

  @override
  String get signUp => 'Зареєструватися';

  @override
  String get selectLanguage => 'Виберіть мову';

  @override
  String get continueWith => 'АБО ПРОДОВЖИТИ З';

  @override
  String get selectLanguageLevel => 'Виберіть свій рівень мови';

  @override
  String get freeUserLevelLock =>
      'Для безкоштовних користувачів доступний лише рівень «Початківець». Перейдіть на Premium для вищої складності!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Перейти на Premium';

  @override
  String get cancel => 'Скасувати';

  @override
  String get upgrade => 'Оновити';

  @override
  String get resumeLessons => 'Продовжити уроки';

  @override
  String get resumeLessonsSubtitle =>
      'Продовжуйте з того місця, де ви зупинилися в соло-уроках.';

  @override
  String get deactivateTopic => 'Деактивувати тему';

  @override
  String get deactivateTopicSubtitle =>
      'Призупиніть свій прогрес і видаліть це з активного навчання.';

  @override
  String get areYouSure => 'Ви впевнені?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Це видалить «$topic» з вашого списку активного навчання. Ви можете активувати його знову в будь-який час.';
  }

  @override
  String get deactivate => 'Деактивувати';

  @override
  String topicDeactivated(String topic) {
    return 'Тему $topic деактивовано';
  }

  @override
  String get maybeLater => 'Можливо пізніше';

  @override
  String get startLearning => 'Почати навчання';

  @override
  String get chooseExperience =>
      'Виберіть спосіб навчання, який найкраще відповідає вашим цілям.';

  @override
  String get soloJourney => 'Соло-подорож';

  @override
  String get soloJourneySubtitle => 'Опановуйте основи у власному темпі.';

  @override
  String get groupChallenge => 'Груповий виклик';

  @override
  String get groupChallengeSubtitle =>
      'Співпрацюйте та змагайтеся з іншими учнями.';

  @override
  String addedToGroupStudy(String topic) {
    return 'Тему $topic додано до групового навчання!';
  }

  @override
  String get fullImmersion => 'Повне занурення';

  @override
  String get fullImmersionSubtitle =>
      'Найефективніший спосіб. Включає соло та групове навчання.';

  @override
  String get notNow => 'Не зараз';

  @override
  String get recommended => 'Рекомендовано';

  @override
  String get missedTopics => 'Пропущені теми';

  @override
  String get missedMessages => 'Пропущені повідомлення';

  @override
  String get newTopic => 'НОВА ТЕМА';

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
  String get noLearningTopics => 'Немає доступних тем для навчання.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'З поверненням,';

  @override
  String get upgradeNow => 'Оновити зараз';

  @override
  String get freeUserTopicLimit =>
      'Безкоштовні користувачі можуть використовувати лише стандартні теми. Оновіться, щоб створювати власні навчальні теми!';

  @override
  String get profileTitle => 'Профіль';

  @override
  String get userNotFound => 'Профіль користувача не знайдено.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% до наступного рівня';
  }

  @override
  String get strength => 'Сила';

  @override
  String get learning => 'Навчання';

  @override
  String get noLanguagesSelected => 'Мови не вибрано';

  @override
  String get signOut => 'Вийти';

  @override
  String get signingOut => 'Вихід...';

  @override
  String get bio => 'Про себе';

  @override
  String get bioPlaceholder => 'Розкажіть спільноті про себе...';

  @override
  String get editBio => 'Редагувати опис';

  @override
  String get saveBio => 'Зберегти опис';

  @override
  String get bioLimitError =>
      'Розділ «Про себе» не може перевищувати 150 символів';

  @override
  String get bioUpdateSuccess => 'Опис успішно оновлено';

  @override
  String get profilePictureUpdateSuccess => 'Фото профілю оновлено!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Не вдалося оновити фото: $error';
  }

  @override
  String get location => 'Місцезнаходження';

  @override
  String get noLocationSet => 'Місцезнаходження не встановлено';

  @override
  String get locationMatchmakingPrompt =>
      'Встановіть своє місцезнаходження, щоб з\'являтися в пошуку партнерів';

  @override
  String locationUpdateSuccess(String country) {
    return 'Місцезнаходження оновлено до $country';
  }

  @override
  String get locationGpsError =>
      'Не вдалося визначити місцезнаходження. Будь ласка, перевірте налаштування GPS.';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get themeMode => 'Режим оформлення';

  @override
  String get lightTheme => 'Світла тема';

  @override
  String get darkTheme => 'Темна тема';

  @override
  String get languageLevel => 'Рівень мови';

  @override
  String get notSet => 'Не встановлено';

  @override
  String get editLearningLanguages => 'Редагувати мови навчання';

  @override
  String get noLanguagesSelectedYet => 'Мови поки не вибрано.';

  @override
  String get dailyReminders => 'Щоденні нагадування про навчання';

  @override
  String get dailyRemindersSubtitle =>
      'Отримуйте щоденні фрази для практики за вашими темами';

  @override
  String get dailyRemindersEnabled => 'Щоденні нагадування увімкнено';

  @override
  String get dailyRemindersDisabled => 'Щоденні нагадування вимкнено';

  @override
  String get locationDiscoverability => 'Видимість місцезнаходження';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Дозволити іншим бачити ваше місцезнаходження в мережі пошуку';

  @override
  String get locationDiscoverabilityEnabled => 'Видимість увімкнено';

  @override
  String get locationDiscoverabilityDisabled => 'Видимість вимкнено';

  @override
  String get deactivateAccount => 'Деактивувати обліковий запис';

  @override
  String get deactivateAccountConfirm =>
      'Ви впевнені? Ця дія є незворотною, і ви більше не зможете увійти у свій обліковий запис.';

  @override
  String get deactivatingAccount => 'Деактивація облікового запису...';

  @override
  String deactivateAccountError(String error) {
    return 'Не вдалося деактивувати: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Вищі рівні заблоковано. Перейти на Premium, щоб змінити складність!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Рівень мови оновлено до $strength';
  }

  @override
  String get myGroups => 'Мої групи';

  @override
  String get joinGroup => 'Приєднатися до групи';

  @override
  String get join => 'Приєднатися';

  @override
  String get enterGroupCode => 'Введіть код групи';

  @override
  String get joinGroupSuccess => 'Ви успішно приєдналися до групи!';

  @override
  String get noGroupsJoined =>
      'Ви ще не перебуваєте в жодній групі.\nСтворіть її, щоб почати!';

  @override
  String get newGroup => 'НОВА ГРУПА';

  @override
  String pendingInvitations(int count) {
    return 'Очікувані запрошення ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Мова: $language';
  }

  @override
  String get decline => 'Відхилити';

  @override
  String get accept => 'Прийняти';

  @override
  String get joinedGroupSuccess => 'Ви успішно приєдналися до групи!';

  @override
  String inviteToGroup(String groupName) {
    return 'Запросити до $groupName';
  }

  @override
  String get searchByPlaceholder => 'Пошук за ім\'ям або email...';

  @override
  String get typeToFindUsers => 'Друкуйте, щоб знайти користувачів';

  @override
  String get noUsersMatched => 'Користувачів не знайдено';

  @override
  String get invite => 'Запросити';

  @override
  String invitationSent(String displayName) {
    return 'Запрошення надіслано користувачу $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Учасники $groupName';
  }

  @override
  String get creator => 'Творець';

  @override
  String get member => 'Учасник';

  @override
  String get removeMember => 'Видалити учасника?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Ви впевнені, що хочете видалити $displayName з цієї групи?';
  }

  @override
  String get remove => 'Видалити';

  @override
  String memberRemoved(String displayName) {
    return '$displayName видалено.';
  }

  @override
  String get leaveGroup => 'Покинути групу?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Ви впевнені, що хочете покинути групу «$groupName»?';
  }

  @override
  String get leave => 'Покинути';

  @override
  String get leftGroupSuccess => 'Ви покинули групу.';

  @override
  String get deleteGroup => 'Видалити групу?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Ви впевнені, що хочете назавжди видалити групу «$groupName»? Цю дію неможливо скасувати.';
  }

  @override
  String get delete => 'Видалити';

  @override
  String get deleteGroupSuccess => 'Групу успішно видалено.';

  @override
  String groupCodeLabel(String code) {
    return 'Код: $code';
  }

  @override
  String get codeCopied => 'Код скопійовано!';

  @override
  String get manageMembers => 'Керування учасниками';

  @override
  String get deleteGroupMenu => 'Видалити групу';

  @override
  String get leaveGroupMenu => 'Покинути групу';

  @override
  String memberCount(int count, int max) {
    return 'Учасників: $count/$max';
  }

  @override
  String get freeUserGroupLimit =>
      'Безкоштовні користувачі можуть створити лише одну групу. Оновіться до Premium, щоб створювати необмежену кількість груп!';

  @override
  String get createGroup => 'Створити нову групу';

  @override
  String get groupNamePlaceholder =>
      'Назва групи, наприклад: Група іспанської мови';

  @override
  String get selectLanguagePlaceholder => 'Виберіть мову';

  @override
  String get groupCreateSuccess => 'Групу успішно створено!';

  @override
  String get pleaseSelectLanguage => 'Будь ласка, виберіть мову.';

  @override
  String get groupNameSuffixError =>
      'Назва має закінчуватися на « Group» (наприклад, «Spanish Group»).';

  @override
  String get languageMismatchError => 'Назва не відповідає підтримуваній мові';

  @override
  String get groupNamePrefixError =>
      'Назва має починатися з підтримуваної мови (наприклад, «French Group»).';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Приєднатися до LinguaLeap';

  @override
  String get joinSubtitle =>
      'Створіть обліковий запис, щоб почати свою подорож.';

  @override
  String get fullNamePlaceholder => 'Повне ім\'я / Ім\'я користувача';

  @override
  String get usernameRequired => 'Ім\'я користувача обов\'язкове';

  @override
  String get usernameTaken => 'Це ім\'я користувача вже зайняте';

  @override
  String get emailRequired => 'Електронна пошта обов\'язкова';

  @override
  String get invalidEmail => 'Невірна адреса електронної пошти';

  @override
  String get emailExists => 'Електронна пошта вже існує';

  @override
  String get passwordRequired => 'Пароль обов\'язковий';

  @override
  String get passwordMinLength => 'Пароль має містити не менше 6 символів';

  @override
  String get passwordsDoNotMatch => 'Паролі не збігаються';

  @override
  String get registrationSuccessMessage =>
      'Вітаємо! Ви успішно зареєструвалися.\nНатисніть «ОК», щоб продовжити';

  @override
  String get createAccountButton => 'СТВОРИТИ ОБЛІКОВИЙ ЗАПИС';

  @override
  String get joinWith => 'Приєднатися за допомогою:';

  @override
  String get alreadyHaveAccount => 'Вже є обліковий запис? ';

  @override
  String get logIn => 'Увійти';

  @override
  String get errorTitle => 'Помилка';

  @override
  String get messageTitle => 'Повідомлення';

  @override
  String get opponentDeclined =>
      'Опонент відхилив матч зараз. Спробуйте пізніше.';

  @override
  String get globalMatchInvite => 'Запрошення на глобальний матч!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName викликав вас на матч рівня $strength на мові $language за темою «$topic»!';
  }

  @override
  String get acceptChallenge => 'Прийняти виклик';

  @override
  String get globalMatchAwaiting => 'Глобальний матч очікує';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Грайте з кимось вашого рівня на мові $language.';
  }

  @override
  String get voiceGameReady => 'Голосова гра готова!';

  @override
  String get voiceGameReadySubtitle =>
      'Учасники вашої групи розпочали матч. Приєднуйтесь зараз, щоб заробити очки!';

  @override
  String get joinMatch => 'Приєднатися до матчу';

  @override
  String get friendlyMatchAwaiting => 'Дружній матч очікує';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Заробляйте +10 очок за кожну правильну фразу.';

  @override
  String get startingGame => 'Запуск гри...';

  @override
  String get startGameDialogDescription =>
      'Виберіть тему, урок та учасників з вашої групи.';

  @override
  String get topicLabel => 'Тема';

  @override
  String get lessonLabel => 'Урок';

  @override
  String get selectDifficulty => 'Виберіть складність';

  @override
  String get selectFriendlyPlayers => 'Виберіть учасників (2-5)';

  @override
  String get liveInChat => 'У чаті';

  @override
  String get away => 'Відсутній';

  @override
  String get findMatch => 'ЗНАЙТИ МАТЧ';

  @override
  String get friendly => 'ДРУЖНІЙ';

  @override
  String get errorSelectTopicStrength =>
      'Будь ласка, виберіть тему та рівень складності.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Будь ласка, виберіть тему, урок та рівень складності.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Виберіть щонайменше 2 гравців для початку.';

  @override
  String get voiceGameRulesTitle => 'Правила голосової гри';

  @override
  String get voiceGameRulesDescription =>
      'Будь ласка, ознайомтеся з правилами гри та системою нарахування очок нижче.';

  @override
  String get gotIt => 'Зрозуміло!';

  @override
  String get findMatchRuleTitle => 'Знайти матч';

  @override
  String get findMatchRuleDescription =>
      'Кидайте виклик випадковим опонентам з усього світу, які знаходяться на вашому рівні та вивчають ту саму тему.';

  @override
  String get friendlyRuleTitle => 'Дружній';

  @override
  String get friendlyRuleDescription =>
      'Грайте безпосередньо з обраними учасниками вашої поточної групи.';

  @override
  String get scoringRuleTitle => 'Нарахування очок';

  @override
  String get scoringRuleDescription =>
      'Заробляйте +10 очок за кожну правильну фонетичну відповідність або точний переклад, підтверджений ШІ.';

  @override
  String get turnsRuleTitle => 'Ходи';

  @override
  String get turnsRuleDescription =>
      'Гравці говорять по черзі. Записуйте свій голос за допомогою мікрофона для перевірки в реальному часі.';

  @override
  String get prerequisiteRuleTitle => 'Попередня умова';

  @override
  String get prerequisiteRuleDescription =>
      'Ми рекомендуємо завершити уроки «Шлях навчання» за темою перед грою.';

  @override
  String get difficultyRuleTitle => 'Складність';

  @override
  String get difficultyRuleDescription =>
      'Ігрові завдання встановлюються автоматично на основі вашого рівня мови (Початківець, Середній або Профі).';

  @override
  String get fairplayRuleTitle => 'Чесна гра';

  @override
  String get fairplayRuleDescription =>
      'Щоб гра залишалася цікавою та ефективною, уникайте використання зовнішніх інструментів перекладу або словників під час гри.';

  @override
  String get cancellationRuleTitle => 'Скасування';

  @override
  String get cancellationRuleDescription =>
      'Ви можете відхилити або скасувати запрошення на матч у будь-який час. Скасування активної сесії завершує гру для всіх.';

  @override
  String get chatTitle => 'Чат';

  @override
  String get liveNow => 'Зараз у мережі:';

  @override
  String get severalTyping => 'Кілька людей пишуть...';

  @override
  String oneTyping(String name) {
    return '$name пише...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 та $name2 пишуть...';
  }

  @override
  String get typeMessagePlaceholder => 'Введіть повідомлення...';

  @override
  String replyingTo(String name) {
    return 'Відповідь користувачу $name';
  }

  @override
  String get translationInstruction =>
      'Натисніть на повідомлення один раз, щоб побачити переклад. \nНатисніть двічі, щоб закрити його';

  @override
  String get editMessageTitle => 'Редагувати повідомлення';

  @override
  String get editMessagePlaceholder => 'Відредагуйте своє повідомлення...';

  @override
  String get save => 'Зберегти';

  @override
  String get cannotSave => 'Неможливо зберегти';

  @override
  String get messageEmptyError => 'Повідомлення не може бути порожнім.';

  @override
  String get speak => 'Озвучити';

  @override
  String get reply => 'Відповісти';

  @override
  String get edit => 'Редагувати';

  @override
  String get copy => 'Копіювати';

  @override
  String get translating => 'Переклад...';

  @override
  String get unknownUser => 'Невідомий користувач';

  @override
  String get originalSender => 'Перший відправник';

  @override
  String get checking => 'перевірка...';

  @override
  String get edited => '(змінено)';

  @override
  String get gameCancelled => 'Гру скасовано. Повернення до чату...';

  @override
  String get initializingContent => 'Ініціалізація ігрового контенту...';

  @override
  String get yourTurn => 'Ваш хід!';

  @override
  String waitingForPlayer(int index) {
    return 'Очікування гравця $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Перекладіть на $language:';
  }

  @override
  String get listening => 'Слухаю...';

  @override
  String get analyzing => 'Аналіз...';

  @override
  String get correct => 'ВІРНО!';

  @override
  String get incorrect => 'НЕВЕРНО';

  @override
  String get pointsAdded => '+10 очок';

  @override
  String get congratulations => 'ВІТАЄМО!';

  @override
  String get gameOver => 'ГРУ ЗАКІНЧЕНО';

  @override
  String get itsADraw => 'НІЧИЯ!';

  @override
  String winnerAnnounce(String winnerNames) {
    return 'Переможець: $winnerNames!';
  }

  @override
  String get player => 'Гравець';

  @override
  String get backToChat => 'НАЗАД ДО ЧАТУ';

  @override
  String get playAgain => 'ГРАТИ ЗНОВУ';

  @override
  String get microphonePermission => 'Дозвіл на використання мікрофона';

  @override
  String get micPermissionDetailed =>
      'Дозвіл на використання мікрофона потрібен для голосової гри. Будь ласка, увімкніть його в налаштуваннях пристрою.';

  @override
  String get openSettings => 'Відкрити налаштування';

  @override
  String get micPermissionRequired =>
      'Дозвіл на використання мікрофона потрібен для голосової гри.';

  @override
  String get speechNotEnabled =>
      'Голосове введення не увімкнено або вже активне.';

  @override
  String get micAlreadyActive => 'Мікрофон вже активний.';

  @override
  String get speechInitFailed =>
      'Помилка ініціалізації розпізнавання мовлення або доступ заборонено.';

  @override
  String get gameSessionEnded => 'Ігрова сесія закінчена';

  @override
  String get gameSessionEndedDescription =>
      'Цю ігрову сесію було скасовано або закрито одним із гравців.';

  @override
  String get findNewMatch => 'Знайти новий матч';

  @override
  String get endGame => 'Завершити гру?';

  @override
  String get endGameConfirm =>
      'Ви впевнені, що хочете скасувати цю активну гру?';

  @override
  String get keepPlaying => 'Продовжити гру';

  @override
  String get cancelGame => 'Скасувати гру';

  @override
  String playerLeftGame(String name) {
    return '$name покинув(ла) гру.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Питання $count з 10';
  }

  @override
  String get globalMatchmakingTitle => 'Глобальний підбір гравців';

  @override
  String get opponentFound => 'Опонента знайдено!';

  @override
  String get challengeReceived => 'Виклик отримано!';

  @override
  String get waitingForResponse => 'Очікування відповіді...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Очікування згоди $name...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name чекає на вас...';
  }

  @override
  String get you => 'Ви';

  @override
  String get opponent => 'Опонент';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Пошук партнерів рівня $strength\nна мові $language...';
  }

  @override
  String get indexRequiredError =>
      'Потрібен індекс. Будь ласка, перевірте консоль для посилання.';

  @override
  String get connectionIssueRetrying =>
      'Проблема зі з\'єднанням. Повторна спроба...';

  @override
  String invitationSentTo(String name) {
    return 'Запрошення надіслано користувачу $name!';
  }

  @override
  String get failedToSendInvitation => 'Не вдалося надіслати запрошення.';

  @override
  String get matchAccepted => 'МАТЧ ПРИЙНЯТО!';

  @override
  String get preparingGame => 'Підготовка гри...';

  @override
  String get tapProfileToInvite =>
      'Натисніть на профіль у мережі, щоб запросити його.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Тема: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Забули пароль?';

  @override
  String get forgotPasswordDescription =>
      'Не хвилюйтеся! Введіть свій email нижче, щоб отримати посилання для скидання пароля.';

  @override
  String get sendResetLink => 'НАДІСЛАТИ ПОСИЛАННЯ ДЛЯ СКИДАННЯ';

  @override
  String get backToLogin => '‹ Назад до входу';

  @override
  String get userProfileTitle => 'Профіль користувача';

  @override
  String get about => 'Про себе';

  @override
  String get noBioYet => 'Цей користувач ще не додав опис.';

  @override
  String get loading => 'Завантаження...';

  @override
  String get dismiss => 'Закрити';

  @override
  String get selectLanguageForContent =>
      'Виберіть мову для генерації контенту.';

  @override
  String get setLanguageLevelPrompt =>
      'Будь ласка, спочатку встановіть свій рівень мови у профілі.';

  @override
  String get generatingQuestions => 'Генерація нових питань...';

  @override
  String get noQuestionsYet => 'Питань поки немає';

  @override
  String get noQuestionsFoundDescription =>
      'Ми не знайшли питань для вашого поточного рівня. Натисніть нижче, щоб згенерувати новий контент!';

  @override
  String get generateContent => 'ГЕНЕРУВАТИ КОНТЕНТ';

  @override
  String questionProgress(int index, int total) {
    return 'ПИТАННЯ $index ІЗ $total';
  }

  @override
  String get continueLabel => 'ПРОДОЛЖИТИ';

  @override
  String get checkAnswer => 'ПЕРЕВІРИТИ ВІДПОВІДЬ';

  @override
  String get gotItLabel => 'ЗРОЗУМІЛО';

  @override
  String correctAnswerLabel(String answer) {
    return 'Правильна відповідь: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Ми зберегли ваш прогрес для уроку $lesson. Бажаєте продовжити чи почати заново?';
  }

  @override
  String get continueQuiz => 'ПРОДОЛЖИТИ ТЕСТ';

  @override
  String get startOver => 'ПОЧАТИ ЗАНОВО';

  @override
  String get levelUpSuccess => 'Ви щойно підвищили свої навички!';

  @override
  String get accuracy => 'ТОЧНІСТЬ';

  @override
  String get points => 'ОЧКИ';

  @override
  String get onboardingTitle1 => 'Навчайтеся по-своєму';

  @override
  String get onboardingDesc1 =>
      'Опановуйте нові мови за допомогою інтерактивних соло-тестів та персональних планів уроків.';

  @override
  String get onboardingTitle2 => 'Навчайтеся разом';

  @override
  String get onboardingDesc2 =>
      'Створюйте або вступайте в мовні групи, щоб практикуватися з друзями та навчатися один у одного в реальному часі.';

  @override
  String get onboardingTitle3 => 'Грайте та прогресуйте';

  @override
  String get onboardingDesc3 =>
      'Кидайте виклик друзям у голосових іграх з ШІ та спостерігайте, як зростає ваш рівень володіння мовою!';

  @override
  String get skip => 'ПРОПУСТИТИ';

  @override
  String get done => 'ГОТОВО';

  @override
  String get next => 'ДАЛІ';

  @override
  String get home => 'Головна';

  @override
  String get groups => 'Групи';

  @override
  String get profile => 'Профіль';

  @override
  String get createNewTopic => 'Створити нову тему';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'Індивідуальне навчання';

  @override
  String get customLearningSubtitle =>
      'Введіть тему, яку ви хочете освоїти, або виберіть одне з наших перевірених пропозицій нижче.';

  @override
  String get topicNameHint => 'наприклад, Ділова розмова за кавою';

  @override
  String get exploreSuggestions => 'ДОСЛІДЖУЙТЕ ПРОПОЗИЦІЇ';

  @override
  String get searchTopics => 'Пошук тем...';

  @override
  String get createTopicButton => 'СТВОРИТИ ТЕМУ';

  @override
  String get pleaseEnterTopicName => 'Будь ласка, введіть назву теми.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'Тему \'$topic\' успішно створено!';
  }

  @override
  String get failedToCreateTopic => 'Не вдалося створити тему.';

  @override
  String topicSelected(String topic) {
    return 'Тему \'$topic\' вибрано!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'Ви вже вивчаєте тему \'$topic\'. Як би ви хотіли продовжити?';
  }

  @override
  String get notifications => 'Сповіщення';

  @override
  String get markAllAsRead => 'Позначити всі як прочитані';

  @override
  String get noNotificationsYet => 'Сповіщень поки немає';

  @override
  String get noMissedTopics => 'Пропущених тем немає';

  @override
  String get today => 'Сьогодні';

  @override
  String get yesterday => 'Вчора';

  @override
  String get newMessage => 'Нове повідомлення';

  @override
  String get groupInvitation => 'Запрошення до групи';

  @override
  String get gameChallenge => 'Ігровий виклик';

  @override
  String get dailyPractice => 'Щоденна практика';

  @override
  String get systemAlert => 'Системне сповіщення';

  @override
  String get dailyLife => 'Повсякденне життя';

  @override
  String get travel => 'Подорожі';

  @override
  String get social => 'Спілкування';

  @override
  String get finance => 'Фінанси';

  @override
  String get health => 'Здоров\'я';

  @override
  String get noTopicsFound => 'Тем поки не знайдено';

  @override
  String couldNotSaveMessage(String error) {
    return 'Не вдалося зберегти повідомлення: $error';
  }

  @override
  String get copiedToClipboard => 'Скопійовано в буфер обміну!';

  @override
  String get goPremium => 'Стати Premium';

  @override
  String get billingUnavailable =>
      'Платіжні послуги наразі недоступні. Будь ласка, переконайтеся, що ви додали ключі RevenueCat API у файл purchase_service.dart.';

  @override
  String get purchaseStatus => 'Статус покупки';

  @override
  String get purchaseSuccessful => 'Покупка пройшла успішно!';

  @override
  String get selectLanguages => 'Вибрати мови';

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
  String get errorLoadingGameState => 'Помилка при завантаженні стану гри.';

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
