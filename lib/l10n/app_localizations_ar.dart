// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcomeBack => 'مرحباً بعودتك!';

  @override
  String get loginToContinue => 'سجل الدخول لمواصلة رحلتك.';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get continueWith => 'أو تابع باستخدام';

  @override
  String get selectLanguageLevel => 'اختر مستوى لغتك';

  @override
  String get freeUserLevelLock =>
      'المستخدمون المجانيون مقيدون بمستوى مبتدئ. قم بالترقية إلى بريميوم للحصول على صعوبة أعلى!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'الترقية إلى بريميوم';

  @override
  String get cancel => 'إلغاء';

  @override
  String get upgrade => 'ترقية';

  @override
  String get resumeLessons => 'استئناف الدروس';

  @override
  String get resumeLessonsSubtitle => 'أكمل من حيث توقفت في دروسك الفردية.';

  @override
  String get deactivateTopic => 'إلغاء تنشيط الموضوع';

  @override
  String get deactivateTopicSubtitle =>
      'أوقف تقدمك مؤقتاً وأزل هذا من دراستك النشطة.';

  @override
  String get areYouSure => 'هل أنت متأكد؟';

  @override
  String removeTopicConfirm(String topic) {
    return 'سيؤدي هذا إلى إزالة \'$topic\' من قائمة دراستك النشطة. يمكنك إعادة تنشيطه في أي وقت.';
  }

  @override
  String get deactivate => 'إلغاء تنشيط';

  @override
  String topicDeactivated(String topic) {
    return 'تم إلغاء تنشيط $topic';
  }

  @override
  String get maybeLater => 'ربما لاحقاً';

  @override
  String get startLearning => 'ابدأ التعلم';

  @override
  String get chooseExperience =>
      'اختر تجربة التعلم التي تناسب أهدافك بشكل أفضل.';

  @override
  String get soloJourney => 'رحلة فردية';

  @override
  String get soloJourneySubtitle => 'أتقن الأساسيات بالسرعة التي تناسبك.';

  @override
  String get groupChallenge => 'تحدي المجموعة';

  @override
  String get groupChallengeSubtitle => 'تعاون وتنافس مع متعلمين آخرين.';

  @override
  String addedToGroupStudy(String topic) {
    return 'تمت إضافة $topic إلى الدراسة الجماعية!';
  }

  @override
  String get fullImmersion => 'انغماس كامل';

  @override
  String get fullImmersionSubtitle =>
      'الطريقة الأكثر فعالية. تشمل الفردي والجماعي.';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get recommended => 'موصى به';

  @override
  String get missedTopics => 'مواضيع فائتة';

  @override
  String get missedMessages => 'رسائل فائتة';

  @override
  String get newTopic => 'موضوع جديد';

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
  String get noLearningTopics => 'لا توجد مواضيع تعليمية متاحة.';

  @override
  String get premium => 'بريميوم';

  @override
  String get welcomeBackGreeting => 'مرحباً بعودتك،';

  @override
  String get upgradeNow => 'ترقية الآن';

  @override
  String get freeUserTopicLimit =>
      'يمكن للمستخدمين المجانيين استخدام المواضيع الافتراضية فقط. قم بالترقية لإنشاء مواضيع تعليمية مخصصة لك!';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get userNotFound => 'لم يتم العثور على ملف تعريف المستخدم.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% نحو المستوى التالي';
  }

  @override
  String get strength => 'القوة';

  @override
  String get learning => 'التعلم';

  @override
  String get noLanguagesSelected => 'لم يتم اختيار لغات';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get signingOut => 'جاري تسجيل الخروج...';

  @override
  String get bio => 'السيرة الذاتية';

  @override
  String get bioPlaceholder => 'أخبر المجتمع عن نفسك...';

  @override
  String get editBio => 'تعديل السيرة الذاتية';

  @override
  String get saveBio => 'حفظ السيرة الذاتية';

  @override
  String get bioLimitError => 'قسم \'عني\' لا يمكن أن يتجاوز 150 حرفاً';

  @override
  String get bioUpdateSuccess => 'تم تحديث السيرة الذاتية بنجاح';

  @override
  String get profilePictureUpdateSuccess => 'تم تحديث صورة الملف الشخصي!';

  @override
  String profilePictureUpdateError(String error) {
    return 'فشل تحديث الصورة: $error';
  }

  @override
  String get location => 'الموقع';

  @override
  String get noLocationSet => 'لم يتم تحديد موقع';

  @override
  String get locationMatchmakingPrompt => 'حدد موقعك للظهور في البحث عن شركاء';

  @override
  String locationUpdateSuccess(String country) {
    return 'تم تحديث الموقع إلى $country';
  }

  @override
  String get locationGpsError =>
      'تعذر تحديد الموقع. يرجى التحقق من إعدادات نظام تحديد المواقع (GPS).';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get themeMode => 'وضع المظهر';

  @override
  String get lightTheme => 'المظهر الفاتح';

  @override
  String get darkTheme => 'المظهر الداكن';

  @override
  String get languageLevel => 'مستوى اللغة';

  @override
  String get notSet => 'لم يتم التحديد';

  @override
  String get editLearningLanguages => 'تعديل لغات التعلم';

  @override
  String get noLanguagesSelectedYet => 'لم يتم اختيار لغات بعد.';

  @override
  String get dailyReminders => 'تذكيرات التعلم اليومية';

  @override
  String get dailyRemindersSubtitle => 'احصل على جمل ممارسة يومية لمواضيعك';

  @override
  String get dailyRemindersEnabled => 'تم تفعيل التذكيرات اليومية';

  @override
  String get dailyRemindersDisabled => 'تم تعطيل التذكيرات اليومية';

  @override
  String get locationDiscoverability => 'اكتشاف الموقع';

  @override
  String get locationDiscoverabilitySubtitle =>
      'السماح للآخرين برؤية موقعك في شبكة البحث';

  @override
  String get locationDiscoverabilityEnabled => 'تم تفعيل اكتشاف الموقع';

  @override
  String get locationDiscoverabilityDisabled => 'تم تعطيل اكتشاف الموقع';

  @override
  String get deactivateAccount => 'تعطيل الحساب';

  @override
  String get deactivateAccountConfirm =>
      'هل أنت متأكد؟ هذا الإجراء دائم ولن تتمكن من تسجيل الدخول إلى حسابك مرة أخرى.';

  @override
  String get deactivatingAccount => 'جاري تعطيل الحساب...';

  @override
  String deactivateAccountError(String error) {
    return 'فشل التعطيل: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'المستويات الأعلى مقفلة. قم بالترقية إلى بريميوم لتغيير الصعوبة!';

  @override
  String languageLevelUpdated(String strength) {
    return 'تم تحديث مستوى اللغة إلى $strength';
  }

  @override
  String get myGroups => 'مجموعاتي';

  @override
  String get joinGroup => 'الانضمام إلى مجموعة';

  @override
  String get join => 'انضمام';

  @override
  String get enterGroupCode => 'أدخل رمز المجموعة';

  @override
  String get joinGroupSuccess => 'تم الانضمام إلى المجموعة بنجاح!';

  @override
  String get noGroupsJoined => 'أنت لست في أي مجموعات بعد.\nأنشئ واحدة للبدء!';

  @override
  String get newGroup => 'مجموعة جديدة';

  @override
  String pendingInvitations(int count) {
    return 'دعوات معلقة ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'اللغة: $language';
  }

  @override
  String get decline => 'رفض';

  @override
  String get accept => 'قبول';

  @override
  String get joinedGroupSuccess => 'تم الانضمام إلى المجموعة بنجاح!';

  @override
  String inviteToGroup(String groupName) {
    return 'دعوة إلى $groupName';
  }

  @override
  String get searchByPlaceholder => 'بحث بالاسم أو البريد...';

  @override
  String get typeToFindUsers => 'اكتب للعثور على مستخدمين';

  @override
  String get noUsersMatched => 'لا يوجد مستخدمون يطابقون بحثك';

  @override
  String get invite => 'دعوة';

  @override
  String invitationSent(String displayName) {
    return 'تم إرسال الدعوة إلى $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'أعضاء $groupName';
  }

  @override
  String get creator => 'المنشئ';

  @override
  String get member => 'عضو';

  @override
  String get removeMember => 'إزالة العضو؟';

  @override
  String removeMemberConfirm(String displayName) {
    return 'هل أنت متأكد أنك تريد إزالة $displayName من هذه المجموعة؟';
  }

  @override
  String get remove => 'إزالة';

  @override
  String memberRemoved(String displayName) {
    return 'تمت إزالة $displayName.';
  }

  @override
  String get leaveGroup => 'مغادرة المجموعة؟';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'هل أنت متأكد أنك تريد مغادرة \"$groupName\"؟';
  }

  @override
  String get leave => 'مغادرة';

  @override
  String get leftGroupSuccess => 'لقد غادرت المجموعة.';

  @override
  String get deleteGroup => 'حذف المجموعة؟';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'هل أنت متأكد أنك تريد حذف \"$groupName\" نهائياً؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get delete => 'حذف';

  @override
  String get deleteGroupSuccess => 'تم حذف المجموعة بنجاح.';

  @override
  String groupCodeLabel(String code) {
    return 'الرمز: $code';
  }

  @override
  String get codeCopied => 'تم نسخ الرمز إلى الحافظة!';

  @override
  String get manageMembers => 'إدارة الأعضاء';

  @override
  String get deleteGroupMenu => 'حذف المجموعة';

  @override
  String get leaveGroupMenu => 'مغادرة المجموعة';

  @override
  String memberCount(int count, int max) {
    return '$count/$max أعضاء';
  }

  @override
  String get freeUserGroupLimit =>
      'يمكن للمستخدمين المجانيين إنشاء مجموعة واحدة فقط. قم بالترقية لإنشاء مجموعات غير محدودة!';

  @override
  String get createGroup => 'إنشاء مجموعة جديدة';

  @override
  String get groupNamePlaceholder =>
      'اسم المجموعة، مثلاً: مجموعة اللغة العربية';

  @override
  String get selectLanguagePlaceholder => 'اختر لغة';

  @override
  String get groupCreateSuccess => 'تم إنشاء المجموعة بنجاح!';

  @override
  String get pleaseSelectLanguage => 'يرجى اختيار لغة.';

  @override
  String get groupNameSuffixError =>
      'يجب أن ينتهي الاسم بكلمة \' Group\' (مثلاً: \'Spanish Group\').';

  @override
  String get languageMismatchError => 'الاسم لا يتطابق مع لغة مدعومة';

  @override
  String get groupNamePrefixError =>
      'يجب أن يبدأ الاسم بلغة مدعومة (مثلاً: \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'انضم إلى LinguaLeap';

  @override
  String get joinSubtitle => 'أنشئ حساباً لبدء رحلتك.';

  @override
  String get fullNamePlaceholder => 'الاسم الكامل / اسم المستخدم';

  @override
  String get usernameRequired => 'اسم المستخدم مطلوب';

  @override
  String get usernameTaken => 'اسم المستخدم مأخوذ بالفعل';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get invalidEmail => 'عنوان بريد إلكتروني غير صالح';

  @override
  String get emailExists => 'البريد الإلكتروني موجود بالفعل';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordMinLength =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get registrationSuccessMessage =>
      'تهانينا! لقد تم تسجيلك بنجاح.\nانقر فوق موافق للمتابعة';

  @override
  String get createAccountButton => 'إنشاء حساب';

  @override
  String get joinWith => 'انضمام باستخدام:';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get errorTitle => 'خطأ';

  @override
  String get messageTitle => 'رسالة';

  @override
  String get opponentDeclined =>
      'رفض الخصم المباراة في هذا الوقت. حاول مرة أخرى لاحقاً.';

  @override
  String get globalMatchInvite => 'دعوة لمباراة عالمية!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return 'تحداك $inviterName في مباراة بمستوى $strength في $language حول \"$topic\"!';
  }

  @override
  String get acceptChallenge => 'قبول التحدي';

  @override
  String get globalMatchAwaiting => 'مباراة عالمية في الانتظار';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'العب مع شخص في مستواك باللغة $language.';
  }

  @override
  String get voiceGameReady => 'لعبة الصوت جاهزة!';

  @override
  String get voiceGameReadySubtitle =>
      'بدأ أعضاء مجموعتك مباراة. انضم الآن لكسب النقاط!';

  @override
  String get joinMatch => 'انضمام للمباراة';

  @override
  String get friendlyMatchAwaiting => 'مباراة ودية في الانتظار';

  @override
  String get friendlyMatchAwaitingSubtitle => 'اكسب +10 نقاط لكل جملة صحيحة.';

  @override
  String get startingGame => 'جاري بدء اللعبة...';

  @override
  String get startGameDialogDescription =>
      'اختر موضوعاً، درساً، واختر من تريد اللعب معه من مجموعتك.';

  @override
  String get topicLabel => 'الموضوع';

  @override
  String get lessonLabel => 'الدرس';

  @override
  String get selectDifficulty => 'اختر الصعوبة';

  @override
  String get selectFriendlyPlayers => 'اختر للاعبين الودودين (2-5)';

  @override
  String get liveInChat => 'مباشر في الدردشة';

  @override
  String get away => 'بعيد';

  @override
  String get findMatch => 'بحث عن مباراة';

  @override
  String get friendly => 'ودية';

  @override
  String get errorSelectTopicStrength => 'يرجى اختيار الموضوع والقوة.';

  @override
  String get errorSelectTopicLessonStrength =>
      'يرجى اختيار الموضوع والدرس والقوة.';

  @override
  String get errorSelectAtLeastTwoPlayers => 'اختر لاعبين على الأقل للبدء.';

  @override
  String get voiceGameRulesTitle => 'قواعد لعبة الصوت';

  @override
  String get voiceGameRulesDescription =>
      'يرجى مراجعة قواعد اللعبة وتفاصيل تسجيل النقاط أدناه.';

  @override
  String get gotIt => 'فهمت!';

  @override
  String get findMatchRuleTitle => 'البحث عن مباراة';

  @override
  String get findMatchRuleDescription =>
      'تحدَّ خصوماً عشوائيين عالمياً ممن هم في نفس مستواك ويدرسون نفس الموضوع.';

  @override
  String get friendlyRuleTitle => 'ودية';

  @override
  String get friendlyRuleDescription =>
      'العب مباشرة مع أعضاء مختارين من مجموعتك الحالية.';

  @override
  String get scoringRuleTitle => 'تسجيل النقاط';

  @override
  String get scoringRuleDescription =>
      'اكسب +10 نقاط لكل تطابق صوتي صحيح أو ترجمة دقيقة يتم التحقق منها بواسطة الذكاء الاصطناعي.';

  @override
  String get turnsRuleTitle => 'الأدوار';

  @override
  String get turnsRuleDescription =>
      'يتناوب اللاعبون على التحدث. التقط صوتك باستخدام الميكروفون للتحقق في الوقت الفعلي.';

  @override
  String get prerequisiteRuleTitle => 'المتطلبات الأساسية';

  @override
  String get prerequisiteRuleDescription =>
      'نوصي بإكمال دروس \"مسار التعلم\" للموضوع قبل اللعب لضمان حصولك على المفردات المطلوبة.';

  @override
  String get difficultyRuleTitle => 'الصعوبة';

  @override
  String get difficultyRuleDescription =>
      'يتم ضبط مطالبات اللعبة تلقائياً بناءً على قوة لغتك الحالية (مبتدئ، متوسط، أو محترف).';

  @override
  String get fairplayRuleTitle => 'اللعب النظيف';

  @override
  String get fairplayRuleDescription =>
      'للحفاظ على متعة اللعبة وفعاليتها، تجنب استخدام أدوات الترجمة الخارجية أو القواميس أثناء اللعب.';

  @override
  String get cancellationRuleTitle => 'الإلغاء';

  @override
  String get cancellationRuleDescription =>
      'يمكنك رفض أو إلغاء دعوات المباراة في أي وقت. إلغاء جلسة نشطة ينهي اللعبة لجميع اللاعبين.';

  @override
  String get chatTitle => 'الدردشة';

  @override
  String get liveNow => 'مباشر الآن:';

  @override
  String get severalTyping => 'عدة أشخاص يكتبون...';

  @override
  String oneTyping(String name) {
    return '$name يكتب...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 و $name2 يكتبان...';
  }

  @override
  String get typeMessagePlaceholder => 'اكتب رسالة...';

  @override
  String replyingTo(String name) {
    return 'الرد على $name';
  }

  @override
  String get translationInstruction =>
      'انقر على الدردشة مرة واحدة لرؤية الترجمة. \nانقر مرتين لإغلاق الترجمة';

  @override
  String get editMessageTitle => 'تعديل الرسالة';

  @override
  String get editMessagePlaceholder => 'عدل رسالتك...';

  @override
  String get save => 'حفظ';

  @override
  String get cannotSave => 'تعذر الحفظ';

  @override
  String get messageEmptyError => 'لا يمكن أن تكون الرسالة فارغة.';

  @override
  String get speak => 'تحدث';

  @override
  String get reply => 'رد';

  @override
  String get edit => 'تعديل';

  @override
  String get copy => 'نسخ';

  @override
  String get translating => 'جاري الترجمة...';

  @override
  String get unknownUser => 'مستخدم غير معروف';

  @override
  String get originalSender => 'المرسل الأصلي';

  @override
  String get checking => 'جاري التحقق...';

  @override
  String get edited => '(معدل)';

  @override
  String get gameCancelled => 'تم إلغاء اللعبة. العودة إلى الدردشة...';

  @override
  String get initializingContent => 'جاري تهيئة محتوى اللعبة...';

  @override
  String get yourTurn => 'دورك!';

  @override
  String waitingForPlayer(int index) {
    return 'في انتظار اللاعب $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'ترجم إلى $language:';
  }

  @override
  String get listening => 'جاري الاستماع...';

  @override
  String get analyzing => 'جاري التحليل...';

  @override
  String get correct => 'صحيح!';

  @override
  String get incorrect => 'غير صحيح';

  @override
  String get pointsAdded => '+10 نقاط';

  @override
  String get congratulations => 'تهانينا!';

  @override
  String get gameOver => 'انتهت اللعبة';

  @override
  String get itsADraw => 'تعادل!';

  @override
  String winnerAnnounce(String winnerNames) {
    return 'فوز $winnerNames!';
  }

  @override
  String get player => 'لاعب';

  @override
  String get backToChat => 'العودة للدردشة';

  @override
  String get playAgain => 'اللعب مرة أخرى';

  @override
  String get microphonePermission => 'إذن الميكروفون';

  @override
  String get micPermissionDetailed =>
      'إذن الميكروفون مطلوب للعب لعبة الصوت. يرجى تفعيله في إعدادات جهازك.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get micPermissionRequired => 'إذن الميكروفون مطلوب للعب لعبة الصوت.';

  @override
  String get speechNotEnabled => 'الكلام غير مفعل أو جاري الاستماع بالفعل.';

  @override
  String get micAlreadyActive => 'الميكروفون نشط بالفعل.';

  @override
  String get speechInitFailed =>
      'فشل تهيئة التعرف على الكلام أو لم يتم السماح به.';

  @override
  String get gameSessionEnded => 'انتهت جلسة اللعبة';

  @override
  String get gameSessionEndedDescription =>
      'تم إلغاء جلسة اللعبة هذه أو إغلاقها من قبل أحد اللاعبين.';

  @override
  String get findNewMatch => 'البحث عن مباراة جديدة';

  @override
  String get endGame => 'إنهاء اللعبة؟';

  @override
  String get endGameConfirm => 'هل أنت متأكد أنك تريد إلغاء هذه اللعبة النشطة؟';

  @override
  String get keepPlaying => 'مواصلة اللعب';

  @override
  String get cancelGame => 'إلغاء اللعبة';

  @override
  String playerLeftGame(String name) {
    return 'غادر $name اللعبة.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'السؤال $count من 10';
  }

  @override
  String get globalMatchmakingTitle => 'البحث عن شركاء عالمياً';

  @override
  String get opponentFound => 'تم العثور على خصم!';

  @override
  String get challengeReceived => 'تم استلام تحدي!';

  @override
  String get waitingForResponse => 'في انتظار الرد...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'في انتظار قبول $name...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name في انتظارك...';
  }

  @override
  String get you => 'أنت';

  @override
  String get opponent => 'الخصم';

  @override
  String lookingForPartners(String strength, String language) {
    return 'البحث عن شركاء $strength\nفي $language...';
  }

  @override
  String get indexRequiredError =>
      'الفهرس مطلوب. يرجى مراجعة وحدة التحكم الخاصة بك للحصول على الرابط.';

  @override
  String get connectionIssueRetrying =>
      'مشكلة في الاتصال. جاري إعادة المحاولة...';

  @override
  String invitationSentTo(String name) {
    return 'تم إرسال الدعوة إلى $name!';
  }

  @override
  String get failedToSendInvitation => 'فشل إرسال الدعوة.';

  @override
  String get matchAccepted => 'تم قبول المباراة!';

  @override
  String get preparingGame => 'جاري تحضير اللعبة...';

  @override
  String get tapProfileToInvite => 'انقر فوق ملف تعريف في الويب لدعوته.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'الموضوع: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'هل نسيت كلمة المرور؟';

  @override
  String get forgotPasswordDescription =>
      'لا تقلق! أدخل بريدك الإلكتروني أدناه لتلقي رابط إعادة تعيين كلمة المرور.';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get backToLogin => '‹ العودة لتسجيل الدخول';

  @override
  String get userProfileTitle => 'ملف تعريف المستخدم';

  @override
  String get about => 'حول';

  @override
  String get noBioYet => 'هذا المستخدم لم يكتب سيرة ذاتية بعد.';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get dismiss => 'تجاهل';

  @override
  String get selectLanguageForContent => 'اختر لغة لتوليد المحتوى.';

  @override
  String get setLanguageLevelPrompt =>
      'يرجى تحديد مستوى لغتك من ملفك الشخصي أولاً.';

  @override
  String get generatingQuestions => 'جاري توليد أسئلة جديدة...';

  @override
  String get noQuestionsYet => 'لا توجد أسئلة بعد';

  @override
  String get noQuestionsFoundDescription =>
      'لم نتمكن من العثور على أي أسئلة لمستواك الحالي. انقر أدناه لتوليد محتوى جديد!';

  @override
  String get generateContent => 'توليد المحتوى';

  @override
  String questionProgress(int index, int total) {
    return 'السؤال $index من $total';
  }

  @override
  String get continueLabel => 'متابعة';

  @override
  String get checkAnswer => 'تحقق من الإجابة';

  @override
  String get gotItLabel => 'فهمت';

  @override
  String correctAnswerLabel(String answer) {
    return 'الإجابة الصحيحة: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'لقد حفظنا تقدمك في $lesson. هل تريد المتابعة أم البدء من جديد؟';
  }

  @override
  String get continueQuiz => 'متابعة الاختبار';

  @override
  String get startOver => 'البدء من جديد';

  @override
  String get levelUpSuccess => 'لقد رفعت مستوى مهاراتك للتو!';

  @override
  String get accuracy => 'الدقة';

  @override
  String get points => 'نقاط';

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
