// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get welcomeBack => 'خوش آمدید!';

  @override
  String get loginToContinue => 'برای ادامه سفر یادگیری خود وارد شوید.';

  @override
  String get emailLabel => 'ایمیل';

  @override
  String get passwordLabel => 'رمز عبور';

  @override
  String get loginButton => 'ورود';

  @override
  String get forgotPassword => 'رمز عبور را فراموش کرده‌اید؟';

  @override
  String get dontHaveAccount => 'حساب کاربری ندارید؟';

  @override
  String get signUp => 'ثبت‌نام';

  @override
  String get selectLanguage => 'انتخاب زبان';

  @override
  String get continueWith => 'یا ادامه با';

  @override
  String get selectLanguageLevel => 'سطح زبان خود را انتخاب کنید';

  @override
  String get freeUserLevelLock =>
      'کاربران رایگان در سطح مبتدی قفل شده‌اند. برای دشواری بالاتر به نسخه ویژه ارتقا دهید!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'ارتقا به نسخه ویژه';

  @override
  String get cancel => 'لغو';

  @override
  String get upgrade => 'ارتقا';

  @override
  String get resumeLessons => 'ادامه درس‌ها';

  @override
  String get resumeLessonsSubtitle =>
      'دقیقاً از همان جایی که در درس‌های انفرادی متوقف شدید، ادامه دهید.';

  @override
  String get deactivateTopic => 'غیرفعال کردن موضوع';

  @override
  String get deactivateTopicSubtitle =>
      'پیشرفت خود را متوقف کرده و این موضوع را از لیست مطالعه فعال حذف کنید.';

  @override
  String get areYouSure => 'آیا مطمئن هستید؟';

  @override
  String removeTopicConfirm(String topic) {
    return 'این کار موضوع «$topic» را از لیست مطالعه فعال شما حذف می‌کند. می‌توانید هر زمان که خواستید آن را دوباره فعال کنید.';
  }

  @override
  String get deactivate => 'غیرفعال کردن';

  @override
  String topicDeactivated(String topic) {
    return 'موضوع $topic غیرفعال شد';
  }

  @override
  String get maybeLater => 'شاید بعداً';

  @override
  String get startLearning => 'شروع یادگیری';

  @override
  String get chooseExperience =>
      'تجربه یادگیری را که با اهداف شما هماهنگ است انتخاب کنید.';

  @override
  String get soloJourney => 'سفر انفرادی';

  @override
  String get soloJourneySubtitle => 'مبانی را با سرعت خودتان یاد بگیرید.';

  @override
  String get groupChallenge => 'چالش گروهی';

  @override
  String get groupChallengeSubtitle =>
      'با دیگر زبان‌آموزان همکاری و رقابت کنید.';

  @override
  String addedToGroupStudy(String topic) {
    return 'موضوع $topic به مطالعه گروهی اضافه شد!';
  }

  @override
  String get fullImmersion => 'غوطه‌وری کامل';

  @override
  String get fullImmersionSubtitle =>
      'موثرترین روش. شامل یادگیری انفرادی + گروهی.';

  @override
  String get notNow => 'الان نه';

  @override
  String get recommended => 'پیشنهادی';

  @override
  String get missedTopics => 'موضوعات از دست رفته';

  @override
  String get missedMessages => 'پیام‌های خوانده نشده';

  @override
  String get newTopic => 'موضوع جدید';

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
  String get noLearningTopics => 'هیچ موضوع یادگیری در دسترس نیست.';

  @override
  String get premium => 'نسخه ویژه';

  @override
  String get welcomeBackGreeting => 'خوش آمدید،';

  @override
  String get upgradeNow => 'همین حالا ارتقا دهید';

  @override
  String get freeUserTopicLimit =>
      'کاربران رایگان فقط می‌توانند از موضوعات پیش‌فرض استفاده کنند. برای ایجاد موضوعات سفارشی خود ارتقا دهید!';

  @override
  String get profileTitle => 'پروفایل';

  @override
  String get userNotFound => 'پروفایل کاربر یافت نشد.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage٪ تا سطح بعدی';
  }

  @override
  String get strength => 'سطح مهارت';

  @override
  String get learning => 'در حال یادگیری';

  @override
  String get noLanguagesSelected => 'هیچ زبانی انتخاب نشده است';

  @override
  String get signOut => 'خروج';

  @override
  String get signingOut => 'در حال خروج...';

  @override
  String get bio => 'درباره من';

  @override
  String get bioPlaceholder => 'درباره خودتان به جامعه بگویید...';

  @override
  String get editBio => 'ویرایش درباره من';

  @override
  String get saveBio => 'ذخیره درباره من';

  @override
  String get bioLimitError => 'بخش درباره من نباید بیش از ۱۵۰ کاراکتر باشد';

  @override
  String get bioUpdateSuccess => 'درباره من با موفقیت به‌روزرسانی شد';

  @override
  String get profilePictureUpdateSuccess => 'عکس پروفایل به‌روزرسانی شد!';

  @override
  String profilePictureUpdateError(String error) {
    return 'خطا در به‌روزرسانی عکس: $error';
  }

  @override
  String get location => 'مکان';

  @override
  String get noLocationSet => 'مکانی تنظیم نشده است';

  @override
  String get locationMatchmakingPrompt =>
      'مکان خود را تنظیم کنید تا در جستجوی هم‌بازی ظاهر شوید';

  @override
  String locationUpdateSuccess(String country) {
    return 'مکان به $country تغییر یافت';
  }

  @override
  String get locationGpsError =>
      'امکان تعیین مکان وجود نداشت. لطفاً تنظیمات GPS خود را بررسی کنید.';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get themeMode => 'حالت پوسته';

  @override
  String get lightTheme => 'پوسته روشن';

  @override
  String get darkTheme => 'پوسته تیره';

  @override
  String get languageLevel => 'سطح زبان';

  @override
  String get notSet => 'تنظیم نشده';

  @override
  String get editLearningLanguages => 'ویرایش زبان‌های یادگیری';

  @override
  String get noLanguagesSelectedYet => 'هنوز هیچ زبانی انتخاب نشده است.';

  @override
  String get dailyReminders => 'یادآورهای یادگیری روزانه';

  @override
  String get dailyRemindersSubtitle =>
      'جملات تمرینی روزانه برای موضوعات خود دریافت کنید';

  @override
  String get dailyRemindersEnabled => 'یادآورهای روزانه فعال شد';

  @override
  String get dailyRemindersDisabled => 'یادآورهای روزانه غیرفعال شد';

  @override
  String get locationDiscoverability => 'قابلیت کشف مکان';

  @override
  String get locationDiscoverabilitySubtitle =>
      'به دیگران اجازه دهید مکان شما را در Match Web ببینند';

  @override
  String get locationDiscoverabilityEnabled => 'قابلیت کشف مکان فعال شد';

  @override
  String get locationDiscoverabilityDisabled => 'قابلیت کشف مکان غیرفعال شد';

  @override
  String get deactivateAccount => 'غیرفعال کردن حساب';

  @override
  String get deactivateAccountConfirm =>
      'آیا مطمئن هستید؟ این عمل دائمی است و دیگر نمی‌توانید وارد حساب خود شوید.';

  @override
  String get deactivatingAccount => 'در حال غیرفعال کردن حساب...';

  @override
  String deactivateAccountError(String error) {
    return 'خطا در غیرفعال‌سازی: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'سطوح بالاتر قفل هستند. برای تغییر دشواری به نسخه ویژه ارتقا دهید!';

  @override
  String languageLevelUpdated(String strength) {
    return 'سطح زبان به $strength به‌روزرسانی شد';
  }

  @override
  String get myGroups => 'گروه‌های من';

  @override
  String get joinGroup => 'پیوستن به یک گروه';

  @override
  String get join => 'پیوستن';

  @override
  String get enterGroupCode => 'کد گروه را وارد کنید';

  @override
  String get joinGroupSuccess => 'با موفقیت به گروه پیوستید!';

  @override
  String get noGroupsJoined =>
      'شما هنوز عضو هیچ گروهی نیستید.\nیکی بسازید تا شروع کنید!';

  @override
  String get newGroup => 'گروه جدید';

  @override
  String pendingInvitations(int count) {
    return 'دعوت‌نامه‌های در انتظار ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'زبان: $language';
  }

  @override
  String get decline => 'رد کردن';

  @override
  String get accept => 'پذیرفتن';

  @override
  String get joinedGroupSuccess => 'با موفقیت به گروه پیوستید!';

  @override
  String inviteToGroup(String groupName) {
    return 'دعوت به $groupName';
  }

  @override
  String get searchByPlaceholder => 'جستجو با نام یا ایمیل...';

  @override
  String get typeToFindUsers => 'برای یافتن کاربران تایپ کنید';

  @override
  String get noUsersMatched => 'هیچ کاربری با جستجوی شما مطابقت نداشت';

  @override
  String get invite => 'دعوت';

  @override
  String invitationSent(String displayName) {
    return 'دعوت‌نامه برای $displayName ارسال شد!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'اعضای $groupName';
  }

  @override
  String get creator => 'سازنده';

  @override
  String get member => 'عضو';

  @override
  String get removeMember => 'حذف عضو؟';

  @override
  String removeMemberConfirm(String displayName) {
    return 'آیا مطمئن هستید که می‌خواهید $displayName را از این گروه حذف کنید؟';
  }

  @override
  String get remove => 'حذف';

  @override
  String memberRemoved(String displayName) {
    return '$displayName حذف شد.';
  }

  @override
  String get leaveGroup => 'ترک گروه؟';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'آیا مطمئن هستید که می‌خواهید «$groupName» را ترک کنید؟';
  }

  @override
  String get leave => 'ترک گروه';

  @override
  String get leftGroupSuccess => 'شما گروه را ترک کردید.';

  @override
  String get deleteGroup => 'حذف گروه؟';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'آیا مطمئن هستید که می‌خواهید «$groupName» را برای همیشه حذف کنید؟ این عمل قابل بازگشت نیست.';
  }

  @override
  String get delete => 'حذف';

  @override
  String get deleteGroupSuccess => 'گروه با موفقیت حذف شد.';

  @override
  String groupCodeLabel(String code) {
    return 'کد: $code';
  }

  @override
  String get codeCopied => 'کد در حافظه کپی شد!';

  @override
  String get manageMembers => 'مدیریت اعضا';

  @override
  String get deleteGroupMenu => 'حذف گروه';

  @override
  String get leaveGroupMenu => 'ترک گروه';

  @override
  String memberCount(int count, int max) {
    return '$count/$max عضو';
  }

  @override
  String get freeUserGroupLimit =>
      'کاربران رایگان فقط می‌توانند یک گروه بسازند. برای ایجاد گروه‌های نامحدود ارتقا دهید!';

  @override
  String get createGroup => 'ایجاد یک گروه جدید';

  @override
  String get groupNamePlaceholder => 'نام گروه مثلاً: گروه فرانسوی';

  @override
  String get selectLanguagePlaceholder => 'یک زبان انتخاب کنید';

  @override
  String get groupCreateSuccess => 'گروه با موفقیت ایجاد شد!';

  @override
  String get pleaseSelectLanguage => 'لطفاً یک زبان انتخاب کنید.';

  @override
  String get groupNameSuffixError =>
      'نام باید با « Group» پایان یابد (مثلاً: Spanish Group).';

  @override
  String get languageMismatchError => 'ناهماهنگی نام با زبان پشتیبانی شده';

  @override
  String get groupNamePrefixError =>
      'نام باید با یک زبان پشتیبانی شده شروع شود (مثلاً: French Group).';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'پیوستن به LinguaLeap';

  @override
  String get joinSubtitle => 'یک حساب بسازید تا سفر خود را شروع کنید.';

  @override
  String get fullNamePlaceholder => 'نام کامل / نام کاربری';

  @override
  String get usernameRequired => 'نام کاربری الزامی است';

  @override
  String get usernameTaken => 'این نام کاربری قبلاً گرفته شده است';

  @override
  String get emailRequired => 'ایمیل الزامی است';

  @override
  String get invalidEmail => 'آدرس ایمیل نامعتبر است';

  @override
  String get emailExists => 'این ایمیل قبلاً ثبت شده است';

  @override
  String get passwordRequired => 'رمز عبور الزامی است';

  @override
  String get passwordMinLength => 'رمز عبور باید حداقل ۶ کاراکتر باشد';

  @override
  String get passwordsDoNotMatch => 'رمزهای عبور مطابقت ندارند';

  @override
  String get registrationSuccessMessage =>
      'تبریک! ثبت‌نام شما با موفقیت انجام شد.\nبرای ادامه روی تایید کلیک کنید';

  @override
  String get createAccountButton => 'ایجاد حساب کاربری';

  @override
  String get joinWith => 'عضویت با:';

  @override
  String get alreadyHaveAccount => 'قبلاً حساب کاربری ساخته‌اید؟ ';

  @override
  String get logIn => 'ورود';

  @override
  String get errorTitle => 'خطا';

  @override
  String get messageTitle => 'پیام';

  @override
  String get opponentDeclined =>
      'حریف در حال حاضر دعوت به بازی را رد کرد. بعداً دوباره تلاش کنید.';

  @override
  String get globalMatchInvite => 'دعوت به بازی جهانی!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName شما را به یک بازی $strength در موضوع «$topic» به زبان $language دعوت کرد!';
  }

  @override
  String get acceptChallenge => 'پذیرش چالش';

  @override
  String get globalMatchAwaiting => 'در انتظار بازی جهانی';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'با کسی در سطح خودتان به زبان $language بازی کنید.';
  }

  @override
  String get voiceGameReady => 'بازی صوتی آماده است!';

  @override
  String get voiceGameReadySubtitle =>
      'اعضای گروه شما یک بازی را شروع کرده‌اند. برای کسب امتیاز همین حالا وارد شوید!';

  @override
  String get joinMatch => 'پیوستن به بازی';

  @override
  String get friendlyMatchAwaiting => 'در انتظار بازی دوستانه';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'برای هر عبارت صحیح ۱۰+ امتیاز بگیرید.';

  @override
  String get startingGame => 'در حال شروع بازی...';

  @override
  String get startGameDialogDescription =>
      'یک موضوع و درس انتخاب کنید و افرادی را که می‌خواهید با آن‌ها بازی کنید از گروه خود انتخاب کنید.';

  @override
  String get topicLabel => 'موضوع';

  @override
  String get lessonLabel => 'درس';

  @override
  String get selectDifficulty => 'انتخاب دشواری';

  @override
  String get selectFriendlyPlayers => 'انتخاب بازیکنان دوستانه (۲-۵ نفر)';

  @override
  String get liveInChat => 'آنلاین در چت';

  @override
  String get away => 'غایب';

  @override
  String get findMatch => 'یافتن حریف';

  @override
  String get friendly => 'دوستانه';

  @override
  String get errorSelectTopicStrength =>
      'لطفاً موضوع و سطح مهارت را انتخاب کنید.';

  @override
  String get errorSelectTopicLessonStrength =>
      'لطفاً موضوع، درس و سطح مهارت را انتخاب کنید.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'حداقل ۲ بازیکن را برای شروع انتخاب کنید.';

  @override
  String get voiceGameRulesTitle => 'قوانین بازی صوتی';

  @override
  String get voiceGameRulesDescription =>
      'لطفاً قوانین بازی و جزئیات امتیازدهی زیر را مرور کنید.';

  @override
  String get gotIt => 'متوجه شدم!';

  @override
  String get findMatchRuleTitle => 'یافتن حریف';

  @override
  String get findMatchRuleDescription =>
      'حریفان تصادفی را از سراسر جهان که در سطح شما هستند و موضوع مشابهی را مطالعه می‌کنند، به چالش بکشید.';

  @override
  String get friendlyRuleTitle => 'دوستانه';

  @override
  String get friendlyRuleDescription =>
      'مستقیماً با اعضای انتخاب شده از گروه فعلی خود بازی کنید.';

  @override
  String get scoringRuleTitle => 'امتیازدهی';

  @override
  String get scoringRuleDescription =>
      'برای هر مطابقت آوایی صحیح یا ترجمه دقیق که توسط هوش مصنوعی تایید شود، ۱۰+ امتیاز بگیرید.';

  @override
  String get turnsRuleTitle => 'نوبت‌ها';

  @override
  String get turnsRuleDescription =>
      'بازیکنان به نوبت صحبت می‌کنند. صدای خود را با استفاده از میکروفون برای تایید آنی ضبط کنید.';

  @override
  String get prerequisiteRuleTitle => 'پیش‌نیاز';

  @override
  String get prerequisiteRuleDescription =>
      'توصیه می‌کنیم قبل از بازی، درس‌های «مسیر یادگیری» یک موضوع را کامل کنید تا واژگان لازم را داشته باشید.';

  @override
  String get difficultyRuleTitle => 'دشواری';

  @override
  String get difficultyRuleDescription =>
      'سوالات بازی بر اساس سطح مهارت زبانی فعلی شما (مبتدی، متوسط یا حرفه‌ای) به‌طور خودکار تنظیم می‌شوند.';

  @override
  String get fairplayRuleTitle => 'بازی منصفانه';

  @override
  String get fairplayRuleDescription =>
      'برای اینکه بازی سرگرم‌کننده و موثر بماند، از ابزارهای ترجمه خارجی یا دیکشنری در حین بازی استفاده نکنید.';

  @override
  String get cancellationRuleTitle => 'لغو';

  @override
  String get cancellationRuleDescription =>
      'می‌توانید دعوت‌های بازی را در هر زمان رد یا لغو کنید. لغو یک جلسه فعال، بازی را برای همه بازیکنان پایان می‌دهد.';

  @override
  String get chatTitle => 'چت';

  @override
  String get liveNow => 'در حال حاضر آنلاین:';

  @override
  String get severalTyping => 'چند نفر در حال تایپ هستند...';

  @override
  String oneTyping(String name) {
    return '$name در حال تایپ است...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 و $name2 در حال تایپ هستند...';
  }

  @override
  String get typeMessagePlaceholder => 'پیامی بنویسید...';

  @override
  String replyingTo(String name) {
    return 'در پاسخ به $name';
  }

  @override
  String get translationInstruction =>
      'یک بار روی پیام بزنید تا ترجمه را ببینید.\nدو بار بزنید تا ترجمه بسته شود.';

  @override
  String get editMessageTitle => 'ویرایش پیام';

  @override
  String get editMessagePlaceholder => 'پیام خود را ویرایش کنید...';

  @override
  String get save => 'ذخیره';

  @override
  String get cannotSave => 'ذخیره انجام نشد';

  @override
  String get messageEmptyError => 'پیام نمی‌تواند خالی باشد.';

  @override
  String get speak => 'صحبت کردن';

  @override
  String get reply => 'پاسخ';

  @override
  String get edit => 'ویرایش';

  @override
  String get copy => 'کپی';

  @override
  String get translating => 'در حال ترجمه...';

  @override
  String get unknownUser => 'کاربر ناشناس';

  @override
  String get originalSender => 'فرستنده اصلی';

  @override
  String get checking => 'در حال بررسی...';

  @override
  String get edited => '(ویرایش شده)';

  @override
  String get gameCancelled => 'بازی لغو شد. در حال بازگشت به چت...';

  @override
  String get initializingContent => 'در حال آماده‌سازی محتوای بازی...';

  @override
  String get yourTurn => 'نوبت شماست!';

  @override
  String waitingForPlayer(int index) {
    return 'در انتظار بازیکن $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'به $language ترجمه کنید:';
  }

  @override
  String get listening => 'در حال شنیدن...';

  @override
  String get analyzing => 'در حال تحلیل...';

  @override
  String get correct => 'صحیح!';

  @override
  String get incorrect => 'اشتباه';

  @override
  String get pointsAdded => '۱۰+ امتیاز';

  @override
  String get congratulations => 'تبریک می‌گوییم!';

  @override
  String get gameOver => 'پایان بازی';

  @override
  String get itsADraw => 'بازی مساوی شد!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames برنده شد!';
  }

  @override
  String get player => 'بازیکن';

  @override
  String get backToChat => 'بازگشت به چت';

  @override
  String get playAgain => 'بازی دوباره';

  @override
  String get microphonePermission => 'دسترسی به میکروفون';

  @override
  String get micPermissionDetailed =>
      'برای انجام بازی صوتی دسترسی به میکروفون الزامی است. لطفاً آن را در تنظیمات دستگاه خود فعال کنید.';

  @override
  String get openSettings => 'باز کردن تنظیمات';

  @override
  String get micPermissionRequired =>
      'دسترسی به میکروفون برای بازی صوتی الزامی است.';

  @override
  String get speechNotEnabled => 'گفتار فعال نیست یا در حال شنیدن است.';

  @override
  String get micAlreadyActive => 'میکروفون در حال حاضر فعال است.';

  @override
  String get speechInitFailed =>
      'راه‌اندازی تشخیص گفتار شکست خورد یا اجازه داده نشد.';

  @override
  String get gameSessionEnded => 'جلسه بازی پایان یافت';

  @override
  String get gameSessionEndedDescription =>
      'این جلسه بازی توسط یک بازیکن لغو یا بسته شده است.';

  @override
  String get findNewMatch => 'یافتن حریف جدید';

  @override
  String get endGame => 'پایان بازی؟';

  @override
  String get endGameConfirm =>
      'آیا مطمئن هستید که می‌خواهید این بازی فعال را لغو کنید؟';

  @override
  String get keepPlaying => 'ادامه بازی';

  @override
  String get cancelGame => 'لغو بازی';

  @override
  String playerLeftGame(String name) {
    return '$name بازی را ترک کرد.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'سوال $count از ۱۰';
  }

  @override
  String get globalMatchmakingTitle => 'جستجوی حریف جهانی';

  @override
  String get opponentFound => 'حریف پیدا شد!';

  @override
  String get challengeReceived => 'چالش دریافت شد!';

  @override
  String get waitingForResponse => 'در انتظار پاسخ...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'در انتظار تایید $name...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name منتظر شماست...';
  }

  @override
  String get you => 'شما';

  @override
  String get opponent => 'حریف';

  @override
  String lookingForPartners(String strength, String language) {
    return 'در حال جستجوی هم‌بازی در سطح $strength\nبه زبان $language...';
  }

  @override
  String get indexRequiredError =>
      'ایندکس الزامی است. لطفاً کنسول خود را برای لینک بررسی کنید.';

  @override
  String get connectionIssueRetrying => 'مشکل در اتصال. در حال تلاش مجدد...';

  @override
  String invitationSentTo(String name) {
    return 'دعوت‌نامه برای $name ارسال شد!';
  }

  @override
  String get failedToSendInvitation => 'ارسال دعوت‌نامه با شکست مواجه شد.';

  @override
  String get matchAccepted => 'بازی پذیرفته شد!';

  @override
  String get preparingGame => 'در حال آماده‌سازی بازی...';

  @override
  String get tapProfileToInvite => 'برای دعوت، روی یک پروفایل در وب بزنید.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'موضوع: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'رمز عبور را فراموش کرده‌اید؟';

  @override
  String get forgotPasswordDescription =>
      'نگران نباشید! ایمیل خود را در زیر وارد کنید تا لینک بازیابی رمز عبور را دریافت کنید.';

  @override
  String get sendResetLink => 'ارسال لینک بازیابی';

  @override
  String get backToLogin => '‹ بازگشت به ورود';

  @override
  String get userProfileTitle => 'پروفایل کاربر';

  @override
  String get about => 'درباره';

  @override
  String get noBioYet => 'این کاربر هنوز چیزی در بخش درباره من ننوشته است.';

  @override
  String get loading => 'در حال بارگذاری...';

  @override
  String get dismiss => 'بستن';

  @override
  String get selectLanguageForContent =>
      'زبانی را برای تولید محتوا انتخاب کنید.';

  @override
  String get setLanguageLevelPrompt =>
      'لطفاً ابتدا سطح زبان خود را از پروفایل‌تان تنظیم کنید.';

  @override
  String get generatingQuestions => 'در حال تولید سوالات جدید...';

  @override
  String get noQuestionsYet => 'هنوز سوالی وجود ندارد';

  @override
  String get noQuestionsFoundDescription =>
      'سوالی برای سطح فعلی شما پیدا نکردیم. برای تولید محتوای جدید روی دکمه زیر کلیک کنید!';

  @override
  String get generateContent => 'تولید محتوا';

  @override
  String questionProgress(int index, int total) {
    return 'سوال $index از $total';
  }

  @override
  String get continueLabel => 'ادامه';

  @override
  String get checkAnswer => 'بررسی پاسخ';

  @override
  String get gotItLabel => 'فهمیدم';

  @override
  String correctAnswerLabel(String answer) {
    return 'پاسخ صحیح: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'پیشرفت شما برای $lesson ذخیره شده است. می‌خواهید ادامه دهید یا از اول شروع کنید؟';
  }

  @override
  String get continueQuiz => 'ادامه آزمون';

  @override
  String get startOver => 'شروع دوباره';

  @override
  String get levelUpSuccess => 'شما همین الان سطح مهارت خود را ارتقا دادید!';

  @override
  String get accuracy => 'دقت';

  @override
  String get points => 'امتیاز';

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
