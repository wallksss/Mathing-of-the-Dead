// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get numberDifficultyTitle => 'صعوبة الرقم';

  @override
  String get numberDifficultyAny => 'أي';

  @override
  String get numberDifficultyVeryHard => 'صعب جدًا';

  @override
  String get numberDifficultyBrutal => 'بالغ الصعوبة';

  @override
  String get noPlatesForDifficulty =>
      'لا توجد لوحات غير محلولة بهذه الصعوبة على هذا المستوى. اختر تركيبة أخرى.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline => 'حوّل لوحة كل زومبي إلى معادلة صحيحة قبل أن يصل إليك.';

  @override
  String get developedBy => 'تطوير';

  @override
  String groupMember(int index, String name) {
    return 'العضو $index — $name';
  }

  @override
  String get professorCredit => 'مبني على Emplake للأستاذ Walter Carnielli';

  @override
  String get language => 'اللغة';

  @override
  String get languageName => 'العربية';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get firebaseMissingTitle => 'لم يتم إعداد Firebase';

  @override
  String get firebaseMissingBody =>
      'شغّل \"flutterfire configure\" لإنشاء lib/firebase_options.dart ثم أعد تشغيل التطبيق.';

  @override
  String firebaseErrorBody(String error) {
    return 'تعذر الاتصال بـ Firebase: $error';
  }

  @override
  String get navPlay => 'العب';

  @override
  String get navRanking => 'التصنيف';

  @override
  String get navHistory => 'المقبرة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get navHelp => 'مساعدة';

  @override
  String get helpTitle => 'كيف تنجو';

  @override
  String get helpGoalTitle => 'الهدف';

  @override
  String get helpGoalBody =>
      'يحمل كل زومبي لوحة من أربعة أرقام. حافظ على ترتيب الأرقام وأضف عوامل حسابية وعلامة \"=\" واحدة لبناء معادلة صحيحة. مثال: 8 1 3 1 ← √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'تعبئة اللوحة';

  @override
  String get helpBuildBody =>
      'اسحب العوامل من حزام الذخيرة إلى الفراغات بين الأرقام (أو قبلها/بعدها)، أو المس فراغًا للتصويب (المؤشر المضيء) ثم المس زر العامل. اسحب عاملًا على اللوحة لنقله إلى فراغ آخر أو اسحبه خارج اللوحة (أو المسه) لإزالته — ويمكنك أيضًا الكتابة مباشرة عبر لوحة المفاتيح. لا يمكن دمج الأرقام أبدًا: 1 2 ليس اثني عشر. الأولوية: × و ÷ قبل + و −؛ و √ و ∛ ينطبقان فقط على الرقم الذي يليهما مباشرة و ! فقط على ما يسبقه (√9! = (√9)! = 6). استخدم الأقواس لتغيير ذلك. مضروب (!) العدد غير الصحيح يستخدم جزأه الصحيح: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'لوحة المفاتيح (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'اكتب + - * / ( ) ! = مباشرة. ** أو ^ للأس، s لـ √، c لـ ∛، | للقيمة المطلقة، [ ] لدالة الأرضية و { } لدالة السقف. كتابة الرقم التالي تتجاوزه فقط. ← → تحركان المؤشر، Backspace يحذف، Enter يطلق النار و Esc يمسح اللوحة.';

  @override
  String get helpLevelsTitle => 'المستويات';

  @override
  String get helpLevelsBody =>
      'المستوى السهل يضم كل العوامل وهو الوحيد الذي يقبل القسمة غير الصحيحة مثل 5/2. المتوسط يزيل الأرضية والسقف، والمتقدم يزيل أيضًا الأس والجذر التكعيبي، والصعب يبقي فقط على + - × ÷ والأقواس والقيمة المطلقة.';

  @override
  String get helpScoreTitle => 'النقاط';

  @override
  String get helpScoreBody =>
      'المستويات الأصعب تمنح نقاطًا أكثر. الإجابة السريعة والحفاظ على السلسلة يمنحان مكافآت. التلميح يكلف 75% من نقاط اللوحة. يمكنك تخطي اللوحة في أي وقت، لكن الزومبي يواصل التقدم من مكانه، واللوحة التي تحلها لن تظهر مجددًا في ذلك المستوى.';

  @override
  String get close => 'إغلاق';

  @override
  String get chooseBattle => 'اختر معركتك';

  @override
  String welcomeBack(String name) {
    return 'مرحبًا بعودتك، $name!';
  }

  @override
  String get totalScore => 'مجموع النقاط';

  @override
  String get platesSolved => 'اللوحات المحلولة';

  @override
  String get bestStreak => 'أفضل سلسلة';

  @override
  String get levelEasy => 'سهل';

  @override
  String get levelIntermediate => 'متوسط';

  @override
  String get levelAdvanced => 'متقدم';

  @override
  String get levelHard => 'صعب';

  @override
  String get levelEasyDesc =>
      'الترسانة الكاملة، بما فيها الأرضية والسقف والقسمة الكسرية.';

  @override
  String get levelIntermediateDesc =>
      'الجذور والأسس والمضروب. يجب أن تكون القسمة صحيحة.';

  @override
  String get levelAdvancedDesc =>
      'الجذر التربيعي والمضروب فقط. يجب أن تكون القسمة صحيحة.';

  @override
  String get levelHardDesc => 'العمليات الأربع والأقواس والقيمة المطلقة فقط.';

  @override
  String pointsPerPlate(int points) {
    return '$points نقطة لكل لوحة';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لوحات محلولة',
      one: 'لوحة واحدة محلولة',
      zero: 'لم تُحل أي لوحة بعد',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'قاتل';

  @override
  String get loadingGraveyard => 'جارٍ نبش اللوحات غير المحلولة…';

  @override
  String loadError(String error) {
    return 'تعذر تحميل بياناتك: $error';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get score => 'النقاط';

  @override
  String streak(int count) {
    return 'السلسلة ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أرواح متبقية',
      one: 'حياة واحدة متبقية',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'وضع الزن: الزومبي ينتظرك';

  @override
  String get fire => 'تحقق (Enter)';

  @override
  String get clear => 'مسح';

  @override
  String get skip => 'تخطي';

  @override
  String get hint => 'تلميح';

  @override
  String get backToLevels => 'العودة إلى المستويات';

  @override
  String get soundOn => 'تشغيل الصوت';

  @override
  String get soundOff => 'كتم الصوت';

  @override
  String get aimHint =>
      'المس فراغًا للتصويب · المس عاملًا لتعبئته · المس عاملًا على اللوحة لإزالته';

  @override
  String get verifyTooltip =>
      'تحقق من تساوي الطرفين وأطلق النار على الزومبي (Enter)';

  @override
  String get latexPreview => 'معاينة LaTeX';

  @override
  String get yourEquation => 'معادلتك';

  @override
  String plateLabel(String number) {
    return 'اللوحة $number';
  }

  @override
  String get hintTitle => 'العرّاف يهمس…';

  @override
  String get hintCost => 'استخدام التلميح يقلل مكافأة هذه اللوحة بنسبة 75%.';

  @override
  String get hintThinking => 'جارٍ استشارة العرّاف…';

  @override
  String get hintNone =>
      'حتى العرّاف لم يجد إجابة. قد تكون هذه من اللوحات الصعبة جدًا — فكّر في تخطيها.';

  @override
  String get showHint => 'إظهار';

  @override
  String get cancel => 'إلغاء';

  @override
  String headshot(int points) {
    return 'إصابة في الرأس! +$points';
  }

  @override
  String get zombieGotYou => 'أمسك بك الزومبي!';

  @override
  String get youGotIt => 'أحسنت!';

  @override
  String get nextZombie => 'الزومبي التالي';

  @override
  String get possibleSolution => 'حلّ محتمل:';

  @override
  String get noKnownSolution => 'لم يتم العثور على حل لهذه اللوحة.';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get gameOver => 'انتهت اللعبة';

  @override
  String finalScore(int score) {
    return 'نقاط الجولة: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لوحات في هذه الجولة',
      one: 'لوحة واحدة في هذه الجولة',
      zero: 'لا لوحات في هذه الجولة',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'العب مجددًا';

  @override
  String get allSolved => 'لقد حللت جميع لوحات هذا المستوى. أسطوري!';

  @override
  String get skipped => 'تم تخطي اللوحة';

  @override
  String saveFailed(String error) {
    return 'تعذر حفظ تقدمك: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'الطرفان مختلفان: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'اللوحة فارغة.';

  @override
  String get errMissingEquals => 'أضف علامة \"=\".';

  @override
  String get errMultipleEquals => 'استخدم علامة \"=\" واحدة فقط.';

  @override
  String get errEmptySide => 'يحتاج كلا طرفي \"=\" إلى أرقام.';

  @override
  String get errMissingOperator => 'رقمان بدون عامل بينهما.';

  @override
  String get errUnexpectedToken => 'هذا العامل في المكان الخطأ.';

  @override
  String get errMissingOperand => 'ينقص هذا العامل رقم.';

  @override
  String get errUnclosedBracket => 'هذا القوس لم يُغلق أبدًا.';

  @override
  String get errUnmatchedClose =>
      'هذا الإغلاق لا يغلق شيئًا (أو من النوع الخطأ).';

  @override
  String get errOperatorNotAllowed => 'هذا العامل غير مسموح به في هذا المستوى.';

  @override
  String get errDivisionByZero => 'القسمة على صفر.';

  @override
  String get errNonIntegerDivision =>
      'يُسمح فقط بالقسمة الصحيحة التامة في هذا المستوى.';

  @override
  String get errNegativeSqrt => 'جذر تربيعي لعدد سالب.';

  @override
  String get errFactorialNotInteger => 'المضروب يعمل فقط مع الأعداد الصحيحة.';

  @override
  String get errFactorialNegative => 'مضروب عدد سالب.';

  @override
  String get errFactorialTooLarge => 'هذا المضروب كبير جدًا.';

  @override
  String get errPowerUndefined => 'هذا الأس غير معرّف.';

  @override
  String get errOutOfRange => 'النتيجة كبيرة جدًا أو صغيرة جدًا.';

  @override
  String get opPlus => 'جمع';

  @override
  String get opMinus => 'طرح أو إشارة سالبة';

  @override
  String get opTimes => 'ضرب';

  @override
  String get opDivide => 'قسمة';

  @override
  String get opLparen => 'فتح قوس';

  @override
  String get opRparen => 'إغلاق قوس';

  @override
  String get opPower => 'أس (**)';

  @override
  String get opSqrt => 'جذر تربيعي';

  @override
  String get opCbrt => 'جذر تكعيبي';

  @override
  String get opFactorial => 'مضروب';

  @override
  String get opAbs => 'قيمة مطلقة';

  @override
  String get opFloor => 'أرضية';

  @override
  String get opCeil => 'سقف';

  @override
  String get opEquals => 'علامة يساوي';

  @override
  String get rankingTitle => 'قاعة الناجين';

  @override
  String get rankingEmpty => 'لا يوجد ناجون بعد. كن الأول!';

  @override
  String get you => 'أنت';

  @override
  String pointsShort(int points) {
    return '$points ن';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لوحات',
      one: 'لوحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'مقبرة اللوحات المحلولة';

  @override
  String get historyEmpty => 'لم تُحل أي لوحة بعد. الحشد ينتظر.';

  @override
  String get allLevels => 'الكل';

  @override
  String get withHint => 'بتلميح';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeMode => 'السمة';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themePresets => 'سمات جاهزة';

  @override
  String get presetClassic => 'كلاسيكي';

  @override
  String get presetToxic => 'سام';

  @override
  String get presetBloodMoon => 'قمر الدم';

  @override
  String get presetMidnight => 'منتصف الليل';

  @override
  String get presetFog => 'ضباب المقبرة';

  @override
  String get presetPumpkin => 'يقطين';

  @override
  String get seedColor => 'اللون الأساسي';

  @override
  String get customColor => 'لون مخصص';

  @override
  String get hue => 'درجة اللون';

  @override
  String get saturation => 'التشبع';

  @override
  String get fontFamily => 'الخط';

  @override
  String get fontSize => 'حجم الخط';

  @override
  String get fontPreview => 'الزومبي السريع يحل 8 1 3 1.';

  @override
  String get game => 'اللعبة';

  @override
  String get soundEffects => 'المؤثرات الصوتية';

  @override
  String get soundEffectsDesc => 'موقفة افتراضيًا. طلقات وزمجرة وأجراس.';

  @override
  String get zombieSpeed => 'سرعة الزومبي';

  @override
  String get speedOff => 'زن';

  @override
  String get speedSlow => 'بطيئة';

  @override
  String get speedNormal => 'عادية';

  @override
  String get speedFast => 'سريعة';

  @override
  String get account => 'الحساب';

  @override
  String signedInAs(String email) {
    return 'مسجل الدخول باسم $email';
  }

  @override
  String get nickname => 'اللقب الظاهر في التصنيف';

  @override
  String get save => 'حفظ';

  @override
  String get nicknameSaved => 'تم حفظ اللقب';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get resetSettings => 'استعادة الإعدادات الافتراضية';

  @override
  String get anonymousSurvivor => 'ناجٍ مجهول';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signInSubtitle => 'سجّل الدخول أو أنشئ حسابًا ببريدك الإلكتروني.';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get signInWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get continueAsGuest => 'اللعب بدون تسجيل دخول';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get resetPasswordSent => 'تم إرسال بريد إعادة تعيين كلمة المرور.';

  @override
  String get authInvalidEmail => 'أدخل عنوان بريد إلكتروني صالحًا.';

  @override
  String get authWeakPassword =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل.';

  @override
  String get authPasswordsMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String authErrorGeneric(String error) {
    return 'فشلت المصادقة: $error';
  }

  @override
  String get orDivider => 'أو';

  @override
  String get accountTooltip => 'الحساب';

  @override
  String get guestModeTitle => 'وضع الضيف';

  @override
  String get guestModeDesc =>
      'يتم حفظ تقدمك على هذا الجهاز. سجّل الدخول للمزامنة مع السحابة والانضمام إلى التصنيف.';

  @override
  String get guestRankingNotice =>
      'سجّل الدخول لعرض التصنيف العالمي وحفظ نقاطك في السحابة.';

  @override
  String get guestHistoryNotice =>
      'عرض اللوحات المحلولة على هذا الجهاز. سجّل الدخول للحفظ في السحابة.';

  @override
  String get signInToSync => 'تسجيل الدخول / إنشاء حساب';

  @override
  String get dragHint =>
      'اسحب العوامل إلى الفراغات بين الأرقام، أو المس فراغًا واختر واحدًا.';

  @override
  String selectedLanguage(String name) {
    return 'اللغة: $name';
  }
}
