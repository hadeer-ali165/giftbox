// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'GiftBox';

  @override
  String get tagline => 'منصة تحفيزية بين الأب وابنته';

  @override
  String get parentLogin => 'دخول الأب';

  @override
  String get childLogin => 'دخول الطفل';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get usernameLabel => 'اسم المستخدم';

  @override
  String get pinLabel => 'رمز PIN';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get parentToggle => 'الأب';

  @override
  String get childToggle => 'الطفل';

  @override
  String get parentLoginError => 'بيانات الأب غير صحيحة';

  @override
  String get childLoginError => 'اسم المستخدم أو رمز PIN غير صحيح';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navStore => 'المتجر';

  @override
  String get navLamp => 'الأجورة';

  @override
  String get navApprovals => 'الموافقات';

  @override
  String get navTasks => 'المهام';

  @override
  String get navFamily => 'العائلة';

  @override
  String get welcomeTo => 'مرحباً بك في';

  @override
  String childHomeGreeting(String name) {
    return 'أهلاً $name!';
  }

  @override
  String get heroSubtitle =>
      'اجمعي النقاط، أنجزي المهام، واحصلي على مكافآت رائعة!';

  @override
  String get summaryTitle => 'ملخصك';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get rewardsReady => 'مكافآت جاهزة';

  @override
  String get tasksCompleted => 'مهام مكتملة';

  @override
  String get points => 'نقطة';

  @override
  String get dailyActionTitle => 'ماذا تريدين أن تفعلي اليوم؟';

  @override
  String get dailyActionSubtitle => 'تحديثات ومهام جديدة بانتظارك';

  @override
  String get exploreNow => 'استكشفي الآن';

  @override
  String get rewardWhenYouSee => 'لما تلاقي ';

  @override
  String get rewardLampOn => 'نور الأباجورة شغّال';

  @override
  String get rewardWaiting => '،\nفي حاجة مستنياكِ. ';

  @override
  String get rewardOpenGift => 'افتحي علبة الهدية وخدي ';

  @override
  String get rewardSmallGift => 'تحديَكِ';

  @override
  String get rewardThen => '';

  @override
  String get rewardTurnOff => '';

  @override
  String get rewardEnd => '.';

  @override
  String get giftBoxLabel => 'Gift Box';

  @override
  String get lampTitle => 'أباجورة النجاح';

  @override
  String get lampLit => 'رائع! الأباجورة مضيئة الآن';

  @override
  String get lampReadyToTurnOn => 'جاهزة للتشغيل — الأب يقدر يفتحها';

  @override
  String get lampCompleteTasks => 'أكملي مهامك لتنوري الأباجورة';

  @override
  String get turnOnLamp => 'تشغيل الأباجورة';

  @override
  String get turnOffLamp => 'إطفاء الأباجورة';

  @override
  String get lampTurnedOff => 'تم إطفاء الأباجورة';

  @override
  String get pointUnit => 'نقطة';

  @override
  String pointsRemainingLamp(int remaining) {
    return 'باقي $remaining نقطة لتكون الأباجورة جاهزة';
  }

  @override
  String get lampScreenSubtitle =>
      'اجمعي النقاط لتنوري الأباجورة وتحصلي على مكافأة';

  @override
  String get pointsTabPositive => 'مهام إيجابية';

  @override
  String get pointsTabFocus => 'تحتاج تركيز';

  @override
  String get activateLamp => 'تفعيل الأباجورة';

  @override
  String get noTasksInSection => 'لا توجد مهام في هذا القسم';

  @override
  String homePointsLabel(int points) {
    return '$points نقطة منزلية';
  }

  @override
  String get parentDashboard => 'لوحة الأب';

  @override
  String get parentSubtitle => 'تابع تقدم ابنتك ووافق على إنجازاتها';

  @override
  String get dailySummary => 'ملخص الحالة اليوم';

  @override
  String get currentPoints => 'النقاط الحالية';

  @override
  String get lampLighting => 'إضاءة الأباجورة';

  @override
  String get taskManagement => 'إدارة المهام';

  @override
  String totalTasksCount(int count) {
    return '$count مهمة إجمالاً';
  }

  @override
  String get allTasksComplete => 'جميع المهام مكتملة — أحسنت!';

  @override
  String get noCompletedTasks => 'لا توجد مهام مكتملة حتى الآن';

  @override
  String tabIncomplete(int count) {
    return 'لم تكتمل ($count)';
  }

  @override
  String tabCompleted(int count) {
    return 'مكتملة ($count)';
  }

  @override
  String get statusCompleted => 'مكتملة';

  @override
  String get statusPendingApproval => 'بانتظار الموافقة';

  @override
  String get categoryPositive => 'مهمة إيجابية';

  @override
  String get categoryNeedsFocus => 'تحتاج تركيز';

  @override
  String get noApprovals => 'لا توجد طلبات موافقة حالياً';

  @override
  String get approvalsTitle => 'طلبات الموافقة';

  @override
  String reviewAchievements(String childName) {
    return 'راجعي إنجازات $childName';
  }

  @override
  String get reject => 'رفض';

  @override
  String get approve => 'موافقة';

  @override
  String get familyManagement => 'إدارة العائلة';

  @override
  String get createChildAccount => 'إنشاء حساب جديد للطفل';

  @override
  String get childNameLabel => 'اسم الطفل';

  @override
  String get createAccount => 'إنشاء الحساب';

  @override
  String get registeredChildren => 'الأطفال المسجلون';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get accountCreatedSuccess => 'تم إنشاء حساب الطفل بنجاح';

  @override
  String get editChild => 'تعديل الطفل';

  @override
  String get editParentAccount => 'تعديل بيانات الحساب';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get passwordOptionalHint =>
      'اتركيه فارغاً للإبقاء على كلمة المرور الحالية';

  @override
  String get parentAccountUpdatedSuccess => 'تم تحديث بيانات الحساب بنجاح';

  @override
  String get parentAccountUpdateFailed =>
      'تعذّر تحديث بيانات الحساب. حاولي مرة أخرى.';

  @override
  String get currentPasswordIncorrect => 'كلمة المرور الحالية غير صحيحة';

  @override
  String get emailAlreadyTaken => 'هذا البريد الإلكتروني مستخدم بالفعل';

  @override
  String get deleteChild => 'حذف الطفل';

  @override
  String get saveChanges => 'حفظ التعديلات';

  @override
  String get deleteChildConfirmTitle => 'حذف حساب الطفل؟';

  @override
  String deleteChildConfirmBody(String childName) {
    return 'هل أنتِ متأكدة من حذف $childName؟ لا يمكن التراجع.';
  }

  @override
  String get childUpdatedSuccess => 'تم تحديث حساب الطفل بنجاح';

  @override
  String get childDeletedSuccess => 'تم حذف حساب الطفل بنجاح';

  @override
  String get deleteTask => 'حذف المهمة';

  @override
  String get deleteTaskConfirmTitle => 'حذف المهمة؟';

  @override
  String deleteTaskConfirmBody(String taskTitle) {
    return 'هل أنتِ متأكدة من حذف \"$taskTitle\"؟ لا يمكن التراجع.';
  }

  @override
  String get taskDeletedSuccess => 'تم حذف المهمة بنجاح';

  @override
  String get taskDeleteFailed => 'تعذّر حذف المهمة. حاولي مرة أخرى.';

  @override
  String get deleteGift => 'حذف الهدية';

  @override
  String get deleteGiftConfirmTitle => 'حذف الهدية؟';

  @override
  String deleteGiftConfirmBody(String giftName) {
    return 'هل أنتِ متأكدة من حذف \"$giftName\"؟ ستختفي من عندك ومن عند الطفل.';
  }

  @override
  String get giftDeletedSuccess => 'تم حذف الهدية بنجاح';

  @override
  String get giftDeleteFailed => 'تعذّر حذف الهدية. حاولي مرة أخرى.';

  @override
  String get pinOptionalHint => 'اتركيه فارغاً للإبقاء على الرقم الحالي';

  @override
  String get addNewTask => 'إضافة مهمة جديدة';

  @override
  String get taskTitleLabel => 'عنوان المهمة';

  @override
  String get pointsLabel => 'النقاط';

  @override
  String get taskType => 'نوع المهمة';

  @override
  String get taskIconLabel => 'اختاري أيقونة للمهمة';

  @override
  String get pluginRestartRequired =>
      'أوقفي التطبيق تماماً وشغّليه من جديد بـ flutter run (مش hot reload).';

  @override
  String get loginNetworkError =>
      'تعذّر الاتصال بالسيرفر. تأكدي من الإنترنت وحاولي مرة أخرى.';

  @override
  String get childUpdateFailed => 'تعذّر تحديث بيانات الطفل. حاولي مرة أخرى.';

  @override
  String get sessionExpired => 'انتهت الجلسة. سجّلي دخولك مرة أخرى.';

  @override
  String get lampActionFailed => 'تعذّر تشغيل الأباجورة. حاولي مرة أخرى.';

  @override
  String get taskSubmitFailed => 'تعذّر إرسال المهمة. حاولي مرة أخرى.';

  @override
  String get positiveChip => 'إيجابية';

  @override
  String get focusChip => 'تحتاج تركيز';

  @override
  String get saveTask => 'حفظ المهمة';

  @override
  String taskSentForApproval(String taskTitle) {
    return 'تم إرسال \"$taskTitle\" لموافقة الأب';
  }

  @override
  String get taskDetailsDialogTitle => 'هل خلصتي المهمة؟';

  @override
  String get taskDetailsDialogSubtitle =>
      'اختاري علامة صح لو عملتيها، أو علامة غلط لو لسه.';

  @override
  String get taskDetailsChoiceYes => 'نعم ✓';

  @override
  String get taskDetailsChoiceNo => 'لا ✗';

  @override
  String get taskDetailsSubmit => 'إرسال للأب';

  @override
  String get taskDetailsCancel => 'إلغاء';

  @override
  String get childTaskDetailsLabel => 'تفاصيل البنت';

  @override
  String get lampReadyActivation => 'الأباجورة جاهزة للتفعيل!';

  @override
  String needMorePoints(int remaining) {
    return 'تحتاجين $remaining نقطة إضافية لتفعيل الأباجورة';
  }

  @override
  String get giftEnjoyMessage => 'مبروك! استمتعي بهديتك وتم إطفاء الأباجورة';

  @override
  String get newTaskFromParent => 'مهمة جديدة من الأب';

  @override
  String get taskDoneSuffix => ' خلصت';

  @override
  String get task1Title => 'ترتيب الغرفة';

  @override
  String get task1Desc => 'رتّبي سريرك وضعي ألعابك في مكانها.';

  @override
  String get task2Title => 'قراءة 15 دقيقة';

  @override
  String get task2Desc => 'اقرئي قصة قصيرة أو فصلاً من كتابك المفضل.';

  @override
  String get task3Title => 'مساعدة في المطبخ';

  @override
  String get task3Desc => 'ساعدي في تحضير وجبة خفيفة أو ترتيب الطاولة.';

  @override
  String get task4Title => 'شرب الماء';

  @override
  String get task4Desc => 'اشربي 6 أكواب ماء خلال اليوم.';

  @override
  String get task5Title => 'مشاركة لعبة';

  @override
  String get task5Desc => 'شاركي لعبة مع أحد أفراد العائلة.';

  @override
  String get task6Title => 'واجبات الرياضيات';

  @override
  String get task6Desc => 'أنهي تمارين الرياضيات المخصصة لليوم.';

  @override
  String get task7Title => 'التحدث بصوت منخفض';

  @override
  String get task7Desc => 'حافظي على صوت هادئ أثناء اللعب أو الدراسة.';

  @override
  String get task8Title => 'ترك الجوال';

  @override
  String get task8Desc => 'ابتعدي عن الجوال لمدة ساعة.';

  @override
  String get task9Title => 'الاستيقاظ مبكراً';

  @override
  String get task9Desc => 'استيقظي في الوقت المحدد بدون تأخير.';

  @override
  String get approval6Title => 'واجبات الرياضيات خلصت';

  @override
  String get defaultChildName => 'ليلى';

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String pointsPlus(int points) {
    return '+$points';
  }

  @override
  String pointsSlash(int target) {
    return ' / $target';
  }

  @override
  String get lampTargetTitle => 'نقاط إضاءة الأباجورة';

  @override
  String get lampTargetHint =>
      'حدّد كم نقطة لازم الطفل يجمعها عشان الأباجورة تنور.';

  @override
  String get lampTargetSave => 'حفظ';

  @override
  String get lampTargetUpdated => 'تم تحديث هدف الأباجورة';

  @override
  String get childPhoto => 'صورة الطفل';

  @override
  String get pickPhoto => 'اختيار صورة';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get noNotifications => 'لا توجد إشعارات بعد';

  @override
  String targetReachedNotification(String childName, int target) {
    return '$childName وصلت $target/$target! شغّلي الأباجورة عشان تفتح علبة الهدايا.';
  }

  @override
  String get addTaskGroup => 'مجموعة مهام + أسئلة + هدايا';

  @override
  String get addTaskGroupHint =>
      'أضيفي مهام في جروب واحد، واربطيه بأسئلة اختيارات، ثم حددي أرقام الهدايا.';

  @override
  String get addTaskGroupMenuHint => 'مهام + اختبار + مكافأة مرقمة';

  @override
  String get taskGroupTitleLabel => 'اسم المجموعة';

  @override
  String get taskGroupTasksSection => 'المهام';

  @override
  String get taskGroupQuizSection => 'أسئلة الاختبار';

  @override
  String get taskGroupGiftsSection => 'أرقام الهدايا';

  @override
  String get taskGroupGiftsHint =>
      'كل رقم مرتبط بهدية — الطفل يختار رقم بعد نجاح الاختبار.';

  @override
  String get giftTitleHint => 'اسم الهدية';

  @override
  String get saveTaskGroup => 'حفظ المجموعة';

  @override
  String get taskGroupCreated => 'تم إنشاء مجموعة المهام بنجاح';

  @override
  String get taskGroupValidationError => 'أكملي كل الحقول المطلوبة';

  @override
  String get quizQuestionLabel => 'سؤال';

  @override
  String get quizQuestionHint => 'اكتبي السؤال';

  @override
  String get quizOptionLabel => 'اختيار';

  @override
  String get giftStoreTitle => 'متجر الهدايا';

  @override
  String get giftStoreSubtitle => 'الهدايا اللي اختارها الطفل بعد الاختبار';

  @override
  String get giftStoreEmpty => 'لم يختر الطفل هدية بعد';

  @override
  String get quizTitle => 'اختبار المجموعة';

  @override
  String get quizSubtitle => 'أجيبي على كل الأسئلة صح عشان تختاري رقم هديتك';

  @override
  String get quizSubmit => 'إرسال الإجابات';

  @override
  String get quizAnswerAll => 'أجيبي على كل الأسئلة';

  @override
  String get quizWrongAnswers => 'في إجابات غلط — حاولي تاني';

  @override
  String get quizPassed => 'مبروك! اختاري رقم هديتك من علبة الهدايا';

  @override
  String get quizAvailableBanner => 'المهام خلصت! اختبار جاهز';

  @override
  String get startQuiz => 'ابدئي الاختبار';

  @override
  String get pickGiftNumberTitle => 'اختاري رقم';

  @override
  String get pickGiftNumberHint => 'كل رقم فيه هدية مختلفة — اختاري رقم واحد';

  @override
  String get giftRevealedTitle => 'هديتك!';

  @override
  String giftNumberLabel(int number) {
    return 'رقم $number';
  }

  @override
  String get giftRevealClose => 'تمام';

  @override
  String get giftPickFailed => 'تعذّر اختيار الهدية. حاولي مرة أخرى.';

  @override
  String get lampMustBeOnForGift =>
      'الأباجورة لازم تكون شغّالة — اطلبي من الأب يشغّلها';

  @override
  String get giftAddedToStore => 'تمت إضافة هديتك للمتجر!';

  @override
  String get addGiftImage => 'إضافة صورة';

  @override
  String get changeGiftImage => 'تغيير الصورة';

  @override
  String get giftSlotNeedsNameOrImage => 'كل رقم لازم يكون له اسم هدية أو صورة';

  @override
  String get approvalFailed => 'تعذّرت الموافقة. حاولي مرة أخرى.';

  @override
  String get approvalAlreadyProcessed =>
      'المهمة دي اتوافق عليها خلاص — القائمة اتحدّثت';

  @override
  String get approvalServerError =>
      'خطأ في السيرفر — تأكدي إنك رفعتي آخر تحديث للباكند وشغّلتي migrate';

  @override
  String get childGiftStoreSubtitle => 'هداياك اللي كسبتيها';

  @override
  String get quizSelectAnswer => 'اختاري الإجابة';

  @override
  String get quizNotReady =>
      'الاختبار مش جاهز — حدّثي الصفحة أو كملي المهام الأول';

  @override
  String get completeTasksForGift =>
      'كمّلي كل مهام المجموعة الأول عشان يظهر الاختبار';

  @override
  String moreGiftsCount(int count) {
    return '+$count هدايا أخرى';
  }
}
