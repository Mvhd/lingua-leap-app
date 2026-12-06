// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get welcomeBack => 'خوش آمدید!';

  @override
  String get loginToContinue =>
      'اپنا سیکھنے کا سفر جاری رکھنے کے لیے لاگ ان کریں۔';

  @override
  String get emailLabel => 'ای میل';

  @override
  String get passwordLabel => 'پاس ورڈ';

  @override
  String get loginButton => 'لاگ ان';

  @override
  String get forgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get dontHaveAccount => 'اکاؤنٹ نہیں ہے؟';

  @override
  String get signUp => 'سائن اپ کریں';

  @override
  String get selectLanguage => 'زبان منتخب کریں';

  @override
  String get continueWith => 'یا اس کے ساتھ جاری رکھیں';

  @override
  String get selectLanguageLevel => 'اپنی زبان کی سطح منتخب کریں';

  @override
  String get freeUserLevelLock =>
      'مفت صارفین ابتدائی سطح پر مقفل ہیں۔ اعلی مشکل کے لیے پریمیم میں اپ گریڈ کریں!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'پریمیم میں اپ گریڈ کریں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get upgrade => 'اپ گریڈ';

  @override
  String get resumeLessons => 'اسباق جاری رکھیں';

  @override
  String get resumeLessonsSubtitle =>
      'وہیں سے شروع کریں جہاں آپ نے اپنے انفرادی اسباق چھوڑے تھے۔';

  @override
  String get deactivateTopic => 'موضوع کو غیر فعال کریں';

  @override
  String get deactivateTopicSubtitle =>
      'اپنی پیشرفت روکیں اور اسے فعال مطالعہ کی فہرست سے ہٹا دیں۔';

  @override
  String get areYouSure => 'کیا آپ کو یقین ہے؟';

  @override
  String removeTopicConfirm(String topic) {
    return 'یہ آپ کی فعال مطالعہ کی فہرست سے \'$topic\' کو ہٹا دے گا۔ آپ اسے کسی بھی وقت دوبارہ فعال کر سکتے ہیں۔';
  }

  @override
  String get deactivate => 'غیر فعال کریں';

  @override
  String topicDeactivated(String topic) {
    return '$topic غیر فعال کر دیا گیا';
  }

  @override
  String get maybeLater => 'شاید بعد میں';

  @override
  String get startLearning => 'سیکھنا شروع کریں';

  @override
  String get chooseExperience =>
      'وہ سیکھنے کا تجربہ منتخب کریں جو آپ کے اہداف کے مطابق ہو۔';

  @override
  String get soloJourney => 'انفرادی سفر';

  @override
  String get soloJourneySubtitle => 'بنیادی باتوں کو اپنی رفتار سے سیکھیں۔';

  @override
  String get groupChallenge => 'گروپ چیلنج';

  @override
  String get groupChallengeSubtitle =>
      'دوسرے سیکھنے والوں کے ساتھ تعاون اور مقابلہ کریں۔';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic گروپ اسٹڈی میں شامل کر دیا گیا!';
  }

  @override
  String get fullImmersion => 'مکمل غوطہ زنی';

  @override
  String get fullImmersionSubtitle =>
      'سب سے مؤثر طریقہ۔ اس میں انفرادی + گروپ دونوں شامل ہیں۔';

  @override
  String get notNow => 'ابھی نہیں';

  @override
  String get recommended => 'تجویز کردہ';

  @override
  String get missedTopics => 'چھوٹے ہوئے اسباق';

  @override
  String get missedMessages => 'چھوٹے ہوئے پیغامات';

  @override
  String get newTopic => 'نیا موضوع';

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
  String get noLearningTopics => 'کوئی سیکھنے کے موضوعات دستیاب نہیں ہیں۔';

  @override
  String get premium => 'پریمیم';

  @override
  String get welcomeBackGreeting => 'خوش آمدید،';

  @override
  String get upgradeNow => 'ابھی اپ گریڈ کریں';

  @override
  String get freeUserTopicLimit =>
      'مفت صارفین صرف پہلے سے موجود موضوعات استعمال کر سکتے ہیں۔ اپنے کسٹم سیکھنے کے موضوعات بنانے کے لیے اپ گریڈ کریں!';

  @override
  String get profileTitle => 'پروفائل';

  @override
  String get userNotFound => 'صارف کا پروفائل نہیں ملا۔';

  @override
  String progressTowardsNextLevel(int percentage) {
    return 'اگلی سطح تک $percentage٪';
  }

  @override
  String get strength => 'مہارت';

  @override
  String get learning => 'سیکھ رہے ہیں';

  @override
  String get noLanguagesSelected => 'کوئی زبان منتخب نہیں کی گئی';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get signingOut => 'سائن آؤٹ ہو رہا ہے...';

  @override
  String get bio => 'تعارف';

  @override
  String get bioPlaceholder => 'کمیونٹی کو اپنے بارے میں بتائیں...';

  @override
  String get editBio => 'تعارف میں ترمیم کریں';

  @override
  String get saveBio => 'تعارف محفوظ کریں';

  @override
  String get bioLimitError => 'تعارف 150 حروف سے زیادہ نہیں ہو سکتا';

  @override
  String get bioUpdateSuccess => 'تعارف کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String get profilePictureUpdateSuccess => 'پروفائل تصویر اپ ڈیٹ ہو گئی!';

  @override
  String profilePictureUpdateError(String error) {
    return 'تصویر اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String get location => 'مقام';

  @override
  String get noLocationSet => 'کوئی مقام سیٹ نہیں ہے';

  @override
  String get locationMatchmakingPrompt =>
      'میچ میکنگ میں ظاہر ہونے کے لیے اپنا مقام سیٹ کریں';

  @override
  String locationUpdateSuccess(String country) {
    return 'مقام $country میں اپ ڈیٹ ہو گیا';
  }

  @override
  String get locationGpsError =>
      'مقام کا تعین نہیں ہو سکا۔ براہ کرم اپنی GPS ترتیبات چیک کریں۔';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get themeMode => 'تھیم موڈ';

  @override
  String get lightTheme => 'لائٹ تھیم';

  @override
  String get darkTheme => 'ڈارک تھیم';

  @override
  String get languageLevel => 'زبان کی سطح';

  @override
  String get notSet => 'سیٹ نہیں ہے';

  @override
  String get editLearningLanguages => 'سیکھنے کی زبانوں میں ترمیم کریں';

  @override
  String get noLanguagesSelectedYet => 'ابھی تک کوئی زبان منتخب نہیں ہوئی ہے۔';

  @override
  String get dailyReminders => 'روزانہ سیکھنے کی یاد دہانیاں';

  @override
  String get dailyRemindersSubtitle =>
      'اپنے موضوعات کے لیے روزانہ مشقی جملے حاصل کریں';

  @override
  String get dailyRemindersEnabled => 'روزانہ یاد دہانیاں فعال کر دی گئیں';

  @override
  String get dailyRemindersDisabled => 'روزانہ یاد دہانیاں غیر فعال کر دی گئیں';

  @override
  String get locationDiscoverability => 'مقام کی دستیابی';

  @override
  String get locationDiscoverabilitySubtitle =>
      'دوسروں کو میچ ویب میں آپ کا مقام دیکھنے کی اجازت دیں';

  @override
  String get locationDiscoverabilityEnabled => 'مقام کی دستیابی فعال کر دی گئی';

  @override
  String get locationDiscoverabilityDisabled =>
      'مقام کی دستیابی غیر فعال کر دی گئی';

  @override
  String get deactivateAccount => 'اکاؤنٹ غیر فعال کریں';

  @override
  String get deactivateAccountConfirm =>
      'کیا آپ کو یقین ہے؟ یہ عمل مستقل ہے اور آپ دوبارہ اپنے اکاؤنٹ میں لاگ ان نہیں کر سکیں گے۔';

  @override
  String get deactivatingAccount => 'اکاؤنٹ غیر فعال ہو رہا ہے...';

  @override
  String deactivateAccountError(String error) {
    return 'غیر فعال کرنے میں ناکامی: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'اعلی سطحیں مقفل ہیں۔ اپنی مشکل تبدیل کرنے کے لیے پریمیم میں اپ گریڈ کریں!';

  @override
  String languageLevelUpdated(String strength) {
    return 'زبان کی سطح $strength میں اپ ڈیٹ ہو گئی';
  }

  @override
  String get myGroups => 'میرے گروپس';

  @override
  String get joinGroup => 'گروپ میں شامل ہوں';

  @override
  String get join => 'شامل ہوں';

  @override
  String get enterGroupCode => 'گروپ کوڈ درج کریں';

  @override
  String get joinGroupSuccess => 'گروپ میں کامیابی سے شامل ہو گئے!';

  @override
  String get noGroupsJoined =>
      'آپ ابھی تک کسی گروپ میں شامل نہیں ہیں۔\nشروع کرنے کے لیے ایک بنائیں!';

  @override
  String get newGroup => 'نیا گروپ';

  @override
  String pendingInvitations(int count) {
    return 'زیر التوا دعوت نامے ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'زبان: $language';
  }

  @override
  String get decline => 'مسترد کریں';

  @override
  String get accept => 'قبول کریں';

  @override
  String get joinedGroupSuccess => 'گروپ میں کامیابی سے شامل ہو گئے!';

  @override
  String inviteToGroup(String groupName) {
    return '$groupName میں مدعو کریں';
  }

  @override
  String get searchByPlaceholder => 'نام یا ای میل سے تلاش کریں...';

  @override
  String get typeToFindUsers => 'صارفین تلاش کرنے کے لیے ٹائپ کریں';

  @override
  String get noUsersMatched => 'آپ کی تلاش سے مماثل کوئی صارف نہیں ملا';

  @override
  String get invite => 'مدعو کریں';

  @override
  String invitationSent(String displayName) {
    return '$displayName کو دعوت نامہ بھیج دیا گیا!';
  }

  @override
  String membersOfGroup(String groupName) {
    return '$groupName کے ممبران';
  }

  @override
  String get creator => 'تخلیق کنندہ';

  @override
  String get member => 'ممبر';

  @override
  String get removeMember => 'ممبر کو ہٹا دیں؟';

  @override
  String removeMemberConfirm(String displayName) {
    return 'کیا آپ واقعی $displayName کو اس گروپ سے ہٹانا چاہتے ہیں؟';
  }

  @override
  String get remove => 'ہٹائیں';

  @override
  String memberRemoved(String displayName) {
    return '$displayName کو ہٹا دیا گیا۔';
  }

  @override
  String get leaveGroup => 'گروپ چھوڑ دیں؟';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'کیا آپ واقعی \"$groupName\" چھوڑنا چاہتے ہیں؟';
  }

  @override
  String get leave => 'چھوڑ دیں';

  @override
  String get leftGroupSuccess => 'آپ نے گروپ چھوڑ دیا۔';

  @override
  String get deleteGroup => 'گروپ حذف کریں؟';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'کیا آپ واقعی \"$groupName\" کو مستقل طور پر حذف کرنا چاہتے ہیں؟ یہ عمل واپس نہیں لیا جا سکتا۔';
  }

  @override
  String get delete => 'حذف کریں';

  @override
  String get deleteGroupSuccess => 'گروپ کامیابی سے حذف ہو گیا۔';

  @override
  String groupCodeLabel(String code) {
    return 'کوڈ: $code';
  }

  @override
  String get codeCopied => 'کوڈ کلپ بورڈ پر کاپی ہو گیا!';

  @override
  String get manageMembers => 'ممبران کا انتظام کریں';

  @override
  String get deleteGroupMenu => 'گروپ حذف کریں';

  @override
  String get leaveGroupMenu => 'گروپ چھوڑ دیں';

  @override
  String memberCount(int count, int max) {
    return '$count/$max ممبران';
  }

  @override
  String get freeUserGroupLimit =>
      'مفت صارفین صرف ایک گروپ بنا سکتے ہیں۔ لامحدود گروپس بنانے کے لیے اپ گریڈ کریں!';

  @override
  String get createGroup => 'ایک نیا گروپ بنائیں';

  @override
  String get groupNamePlaceholder => 'گروپ نام مثلاً، فرانسیسی گروپ';

  @override
  String get selectLanguagePlaceholder => 'ایک زبان منتخب کریں';

  @override
  String get groupCreateSuccess => 'گروپ کامیابی سے بن گیا!';

  @override
  String get pleaseSelectLanguage => 'براہ کرم ایک زبان منتخب کریں۔';

  @override
  String get groupNameSuffixError =>
      'نام \' Group\' پر ختم ہونا چاہیے (مثلاً، \'Spanish Group\')۔';

  @override
  String get languageMismatchError => 'سپورٹڈ زبان کے ساتھ نام کا عدم مطابقت';

  @override
  String get groupNamePrefixError =>
      'نام ایک سپورٹڈ زبان سے شروع ہونا چاہیے (مثلاً، \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'LinguaLeap میں شامل ہوں';

  @override
  String get joinSubtitle => 'اپنا سفر شروع کرنے کے لیے اکاؤنٹ بنائیں۔';

  @override
  String get fullNamePlaceholder => 'پورا نام / صارف نام';

  @override
  String get usernameRequired => 'صارف نام ضروری ہے';

  @override
  String get usernameTaken => 'صارف نام پہلے ہی لیا جا چکا ہے';

  @override
  String get emailRequired => 'ای میل ضروری ہے';

  @override
  String get invalidEmail => 'غیر درست ای میل پتہ';

  @override
  String get emailExists => 'ای میل پہلے سے موجود ہے';

  @override
  String get passwordRequired => 'پاس ورڈ ضروری ہے';

  @override
  String get passwordMinLength => 'پاس ورڈ کم از کم 6 حروف کا ہونا چاہیے';

  @override
  String get passwordsDoNotMatch => 'پاس ورڈ مماثل نہیں ہیں';

  @override
  String get registrationSuccessMessage =>
      'مبارک ہو! آپ کامیابی سے رجسٹر ہو گئے ہیں۔\nجاری رکھنے کے لیے ٹھیک ہے پر کلک کریں';

  @override
  String get createAccountButton => 'اکاؤنٹ بنائیں';

  @override
  String get joinWith => 'اس کے ساتھ شامل ہوں:';

  @override
  String get alreadyHaveAccount => 'پہلے سے اکاؤنٹ ہے؟ ';

  @override
  String get logIn => 'لاگ ان';

  @override
  String get errorTitle => 'غلطی';

  @override
  String get messageTitle => 'پیغام';

  @override
  String get opponentDeclined =>
      'حریف نے اس وقت میچ سے انکار کر دیا۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get globalMatchInvite => 'عالمی میچ کا دعوت نامہ!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName نے آپ کو $language میں \"$topic\" پر ایک $strength میچ کا چیلنج دیا ہے!';
  }

  @override
  String get acceptChallenge => 'چیلنج قبول کریں';

  @override
  String get globalMatchAwaiting => 'عالمی میچ کا انتظار';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return '$language میں اپنے برابر کے کسی کے ساتھ کھیلیں۔';
  }

  @override
  String get voiceGameReady => 'وائس گیم تیار ہے!';

  @override
  String get voiceGameReadySubtitle =>
      'آپ کے گروپ ممبران نے ایک میچ شروع کیا ہے۔ پوائنٹس حاصل کرنے کے لیے ابھی شامل ہوں!';

  @override
  String get joinMatch => 'میچ میں شامل ہوں';

  @override
  String get friendlyMatchAwaiting => 'فرینڈلی میچ کا انتظار';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'ہر درست فقرے کے لیے +10 پوائنٹس حاصل کریں۔';

  @override
  String get startingGame => 'گیم شروع ہو رہا ہے...';

  @override
  String get startGameDialogDescription =>
      'ایک موضوع، سبق منتخب کریں اور اپنے گروپ سے ان لوگوں کو منتخب کریں جن کے ساتھ آپ کھیلنا چاہتے ہیں۔';

  @override
  String get topicLabel => 'موضوع';

  @override
  String get lessonLabel => 'سبق';

  @override
  String get selectDifficulty => 'مشکل منتخب کریں';

  @override
  String get selectFriendlyPlayers => 'فرینڈلی کھلاڑی منتخب کریں (2-5)';

  @override
  String get liveInChat => 'چیٹ میں لائیو';

  @override
  String get away => 'دور';

  @override
  String get findMatch => 'میچ تلاش کریں';

  @override
  String get friendly => 'فرینڈلی';

  @override
  String get errorSelectTopicStrength => 'براہ کرم موضوع اور مہارت منتخب کریں۔';

  @override
  String get errorSelectTopicLessonStrength =>
      'براہ کرم موضوع، سبق اور مہارت منتخب کریں۔';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'شروع کرنے کے لیے کم از کم 2 کھلاڑی منتخب کریں۔';

  @override
  String get voiceGameRulesTitle => 'وائس گیم کے قوانین';

  @override
  String get voiceGameRulesDescription =>
      'براہ کرم نیچے گیم کے قوانین اور اسکورنگ کی تفصیلات کا جائزہ لیں۔';

  @override
  String get gotIt => 'سمجھ گیا!';

  @override
  String get findMatchRuleTitle => 'میچ تلاش کریں';

  @override
  String get findMatchRuleDescription =>
      'دنیا بھر میں بے ترتیب حریفوں کو چیلنج کریں جو آپ کی سطح پر ہیں اور ایک ہی موضوع کا مطالعہ کر رہے ہیں۔';

  @override
  String get friendlyRuleTitle => 'فرینڈلی';

  @override
  String get friendlyRuleDescription =>
      'اپنے موجودہ گروپ سے منتخب ممبران کے ساتھ براہ راست کھیلیں۔';

  @override
  String get scoringRuleTitle => 'اسکورنگ';

  @override
  String get scoringRuleDescription =>
      'AI کے ذریعہ تصدیق شدہ ہر درست صوتی مماثلت یا درست ترجمے کے لیے +10 پوائنٹس حاصل کریں۔';

  @override
  String get turnsRuleTitle => 'باری';

  @override
  String get turnsRuleDescription =>
      'کھلاڑی باری باری بولتے ہیں۔ ریئل ٹائم تصدیق کے لیے مائیکروفون کا استعمال کرتے ہوئے اپنی آواز ریکارڈ کریں۔';

  @override
  String get prerequisiteRuleTitle => 'پہلے سے ضروری';

  @override
  String get prerequisiteRuleDescription =>
      'ہم تجویز کرتے ہیں کہ کھیلنے سے پہلے کسی موضوع کے \'لرننگ ٹریک\' اسباق مکمل کریں تاکہ آپ کے پاس ضروری ذخیرہ الفاظ موجود ہوں۔';

  @override
  String get difficultyRuleTitle => 'مشکل';

  @override
  String get difficultyRuleDescription =>
      'گیم کے سوالات آپ کی موجودہ زبان کی مہارت (ابتدائی، انٹرمیڈیٹ، یا پرو) کی بنیاد پر خود بخود سیٹ ہو جاتے ہیں۔';

  @override
  String get fairplayRuleTitle => 'فیئر پلے';

  @override
  String get fairplayRuleDescription =>
      'گیم کو تفریحی اور مؤثر رکھنے کے لیے، کھیل کے دوران بیرونی ترجمہ کے ٹولز یا لغت استعمال کرنے سے گریز کریں۔';

  @override
  String get cancellationRuleTitle => 'منسوخی';

  @override
  String get cancellationRuleDescription =>
      'آپ کسی بھی وقت میچ کی دعوت کو مسترد یا منسوخ کر سکتے ہیں۔ ایک فعال سیشن کو منسوخ کرنا تمام کھلاڑیوں کے لیے گیم ختم کر دیتا ہے۔';

  @override
  String get chatTitle => 'چیٹ';

  @override
  String get liveNow => 'ابھی لائیو:';

  @override
  String get severalTyping => 'کئی لوگ ٹائپ کر رہے ہیں...';

  @override
  String oneTyping(String name) {
    return '$name ٹائپ کر رہا ہے...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 اور $name2 ٹائپ کر رہے ہیں...';
  }

  @override
  String get typeMessagePlaceholder => 'پیغام ٹائپ کریں...';

  @override
  String replyingTo(String name) {
    return '$name کو جواب دے رہے ہیں';
  }

  @override
  String get translationInstruction =>
      'ترجمہ دیکھنے کے لیے چیٹ پر ایک بار ٹیپ کریں۔\nترجمہ بند کرنے کے لیے دو بار ٹیپ کریں';

  @override
  String get editMessageTitle => 'پیغام میں ترمیم کریں';

  @override
  String get editMessagePlaceholder => 'اپنے پیغام میں ترمیم کریں...';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get cannotSave => 'محفوظ نہیں کیا جا سکتا';

  @override
  String get messageEmptyError => 'پیغام خالی نہیں ہو سکتا۔';

  @override
  String get speak => 'بولیں';

  @override
  String get reply => 'جواب دیں';

  @override
  String get edit => 'ترمیم کریں';

  @override
  String get copy => 'کاپی';

  @override
  String get translating => 'ترجمہ ہو رہا ہے...';

  @override
  String get unknownUser => 'نامعلوم صارف';

  @override
  String get originalSender => 'اصل بھیجنے والا';

  @override
  String get checking => 'چیک ہو رہا ہے...';

  @override
  String get edited => '(ترمیم شدہ)';

  @override
  String get gameCancelled => 'گیم منسوخ کر دیا گیا۔ چیٹ پر واپس جا رہے ہیں...';

  @override
  String get initializingContent => 'گیم کا مواد تیار ہو رہا ہے...';

  @override
  String get yourTurn => 'آپ کی باری ہے!';

  @override
  String waitingForPlayer(int index) {
    return 'کھلاڑی $index کا انتظار ہے...';
  }

  @override
  String translateToLanguage(String language) {
    return '$language میں ترجمہ کریں:';
  }

  @override
  String get listening => 'سن رہا ہے...';

  @override
  String get analyzing => 'تجزیہ ہو رہا ہے...';

  @override
  String get correct => 'درست!';

  @override
  String get incorrect => 'غلط';

  @override
  String get pointsAdded => '+10 پوائنٹس';

  @override
  String get congratulations => 'مبارک ہو!';

  @override
  String get gameOver => 'گیم ختم';

  @override
  String get itsADraw => 'میچ برابر رہا!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames جیت گیا!';
  }

  @override
  String get player => 'کھلاڑی';

  @override
  String get backToChat => 'چیٹ پر واپس جائیں';

  @override
  String get playAgain => 'دوبارہ کھیلیں';

  @override
  String get microphonePermission => 'مائیکروفون کی اجازت';

  @override
  String get micPermissionDetailed =>
      'وائس گیم کھیلنے کے لیے مائیکروفون کی اجازت درکار ہے۔ براہ کرم اسے اپنی ڈیوائس کی ترتیبات میں فعال کریں۔';

  @override
  String get openSettings => 'ترتیبات کھولیں';

  @override
  String get micPermissionRequired =>
      'وائس گیم کھیلنے کے لیے مائیکروفون کی اجازت درکار ہے۔';

  @override
  String get speechNotEnabled => 'تقریر فعال نہیں ہے یا پہلے ہی سن رہا ہے۔';

  @override
  String get micAlreadyActive => 'مائیکروفون پہلے ہی فعال ہے۔';

  @override
  String get speechInitFailed =>
      'تقریر کی شناخت شروع کرنے میں ناکامی یا اجازت نہیں دی گئی۔';

  @override
  String get gameSessionEnded => 'گیم سیشن ختم ہو گیا';

  @override
  String get gameSessionEndedDescription =>
      'یہ گیم سیشن کسی کھلاڑی نے منسوخ یا بند کر دیا ہے۔';

  @override
  String get findNewMatch => 'نیا میچ تلاش کریں';

  @override
  String get endGame => 'گیم ختم کریں؟';

  @override
  String get endGameConfirm =>
      'کیا آپ واقعی اس فعال گیم کو منسوخ کرنا چاہتے ہیں؟';

  @override
  String get keepPlaying => 'کھیلتے رہیں';

  @override
  String get cancelGame => 'گیم منسوخ کریں';

  @override
  String playerLeftGame(String name) {
    return '$name گیم چھوڑ گیا ہے۔';
  }

  @override
  String questionCountIndicator(int count) {
    return 'سوال $count از 10';
  }

  @override
  String get globalMatchmakingTitle => 'عالمی میچ میکنگ';

  @override
  String get opponentFound => 'حریف مل گیا!';

  @override
  String get challengeReceived => 'چیلنج موصول ہوا!';

  @override
  String get waitingForResponse => 'جواب کا انتظار ہے...';

  @override
  String waitingForOpponentToAccept(String name) {
    return '$name کے قبول کرنے کا انتظار ہے...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name آپ کا انتظار کر رہا ہے...';
  }

  @override
  String get you => 'آپ';

  @override
  String get opponent => 'حریف';

  @override
  String lookingForPartners(String strength, String language) {
    return '$language میں $strength حریفوں\nکی تلاش ہے...';
  }

  @override
  String get indexRequiredError =>
      'انڈیکس درکار ہے۔ براہ کرم لنک کے لیے اپنا کنسول چیک کریں۔';

  @override
  String get connectionIssueRetrying =>
      'رابطے کا مسئلہ۔ دوبارہ کوشش ہو رہی ہے...';

  @override
  String invitationSentTo(String name) {
    return '$name کو دعوت نامہ بھیج دیا گیا!';
  }

  @override
  String get failedToSendInvitation => 'دعوت نامہ بھیجنے میں ناکامی۔';

  @override
  String get matchAccepted => 'میچ قبول ہو گیا!';

  @override
  String get preparingGame => 'گیم تیار ہو رہا ہے...';

  @override
  String get tapProfileToInvite =>
      'مدعو کرنے کے لیے ویب پر کسی پروفائل پر ٹیپ کریں۔';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'موضوع: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'پاس ورڈ بھول گئے؟';

  @override
  String get forgotPasswordDescription =>
      'پریشان نہ ہوں! پاس ورڈ ری سیٹ لنک حاصل کرنے کے لیے نیچے اپنا ای میل درج کریں۔';

  @override
  String get sendResetLink => 'ری سیٹ لنک بھیجیں';

  @override
  String get backToLogin => '‹ لاگ ان پر واپس جائیں';

  @override
  String get userProfileTitle => 'صارف کا پروفائل';

  @override
  String get about => 'دربارہ';

  @override
  String get noBioYet => 'اس صارف نے ابھی تک کوئی تعارف نہیں لکھا۔';

  @override
  String get loading => 'لوڈنگ...';

  @override
  String get dismiss => 'خارج کریں';

  @override
  String get selectLanguageForContent =>
      'مواد کی تخلیق کے لیے زبان منتخب کریں۔';

  @override
  String get setLanguageLevelPrompt =>
      'براہ کرم پہلے اپنے پروفائل سے اپنی زبان کی سطح سیٹ کریں۔';

  @override
  String get generatingQuestions => 'نئے سوالات تیار ہو رہے ہیں...';

  @override
  String get noQuestionsYet => 'ابھی تک کوئی سوال نہیں ہے';

  @override
  String get noQuestionsFoundDescription =>
      'ہمیں آپ کی موجودہ سطح کے لیے کوئی سوال نہیں مل سکا۔ تازہ مواد تیار کرنے کے لیے نیچے کلک کریں!';

  @override
  String get generateContent => 'مواد تیار کریں';

  @override
  String questionProgress(int index, int total) {
    return 'سوال $index از $total';
  }

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String get checkAnswer => 'جواب چیک کریں';

  @override
  String get gotItLabel => 'سمجھ گیا';

  @override
  String correctAnswerLabel(String answer) {
    return 'درست جواب: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'ہم نے $lesson کے لیے آپ کی پیشرفت محفوظ کر لی ہے۔ کیا آپ جاری رکھنا چاہتے ہیں یا دوبارہ شروع کرنا چاہتے ہیں؟';
  }

  @override
  String get continueQuiz => 'کوئز جاری رکھیں';

  @override
  String get startOver => 'دوبارہ شروع کریں';

  @override
  String get levelUpSuccess => 'آپ نے ابھی اپنی مہارت کو اپ گریڈ کیا ہے!';

  @override
  String get accuracy => 'درستگی';

  @override
  String get points => 'پوائنٹس';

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
