// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get numberDifficultyTitle => 'ਨੰਬਰ ਦੀ ਕਠਿਨਾਈ';

  @override
  String get numberDifficultyAny => 'ਕੋਈ ਵੀ';

  @override
  String get numberDifficultyVeryHard => 'ਬਹੁਤ ਔਖਾ';

  @override
  String get numberDifficultyBrutal => 'ਅਤਿ ਔਖਾ';

  @override
  String get noPlatesForDifficulty =>
      'ਇਸ ਟੂਲ ਪੱਧਰ ’ਤੇ ਇਸ ਨੰਬਰ ਕਠਿਨਾਈ ਵਾਲੀ ਕੋਈ ਅਣਸੁਲਝੀ ਪਲੇਟ ਨਹੀਂ ਹੈ। ਕੋਈ ਹੋਰ ਸੰਜੋਗ ਚੁਣੋ।';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'ہر زومبی دی نمبر پلیٹ نوں اوہدے تہاڈے تک اپڑن توں پہلاں اک سچی مساوات بناؤ۔';

  @override
  String get developedBy => 'تیار کردہ';

  @override
  String groupMember(int index, String name) {
    return 'میمبر $index — $name';
  }

  @override
  String get professorCredit => 'پروفیسر والٹر کارنیئلی دے Emplake تے مبنی';

  @override
  String get language => 'بولی';

  @override
  String get languageName => 'پنجابی';

  @override
  String get createAccount => 'کھاتہ بناؤ';

  @override
  String get firebaseMissingTitle => 'Firebase ترتیب نہیں دتا گیا';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart بناؤن لئی \"flutterfire configure\" چلاؤ تے ایپ نوں مُڑ چلاؤ۔';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase نال رابطہ نہیں ہو سکیا: $error';
  }

  @override
  String get navPlay => 'کھیڈو';

  @override
  String get navRanking => 'درجہ بندی';

  @override
  String get navHistory => 'قبرستان';

  @override
  String get navSettings => 'ترتیباں';

  @override
  String get navHelp => 'مدد';

  @override
  String get helpTitle => 'بچن دا طریقہ';

  @override
  String get helpGoalTitle => 'مقصد';

  @override
  String get helpGoalBody =>
      'ہر زومبی کول چار ہندسیاں والی اک پلیٹ ہوندی اے۔ ہندسیاں نوں ترتیب وچ رکھو تے آپریٹر اتے اک \"=\" جوڑ کے اک سچی مساوات بناؤ۔ مثال: 8 1 3 1 → √(8 + 1) = 3**1۔';

  @override
  String get helpBuildTitle => 'پلیٹ بھرنا';

  @override
  String get helpBuildBody =>
      'گولیاں دی بیلٹ توں آپریٹراں نوں ہندسیاں دے وچکار والیاں تھاواں (یا اوہناں توں پہلاں/بعد) وچ کھچ کے پاؤ، یا نشانہ لاؤن لئی کسے تھاں تے ٹیپ کرو (چمکدا کرسر) تے فیر آپریٹر بٹن دباؤ۔ پلیٹ تے موجود کسے آپریٹر نوں دوجی تھاں تے لے جاؤن لئی کھچو یا ہٹاؤن لئی پلیٹ توں باہر کھچو (یا اوہدے تے ٹیپ کرو) — تُسیں کی بورڈ نال سدھا ٹائپ وی کر سکدے او۔ ہندسے کدی وی آپس وچ جوڑے نہیں جا سکدے: 1 2 باراں نہیں ہوندا۔ ترجیح: × تے ÷، + تے − توں پہلاں آؤندے نیں؛ √ تے ∛ صرف اپنے توں فوراً بعد والے عدد تے لگدے نیں تے ! صرف اپنے توں پہلاں والی شے تے (√9! = (√9)! = 6)۔ ترتیب بدلن لئی قوسین (بریکٹاں) ورتو۔ غیر صحیح عدد دا ! اوہدے صحیح حصے نوں ورتدا اے: (√8)! = 2! = 2۔';

  @override
  String get helpKeyboardTitle => 'کی بورڈ (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = سدھے ٹائپ کرو۔ ** یا ^ طاقت اے، s دا مطلب √ اے، c دا مطلب ∛ اے، | مطلق قدر اے، [ ] فلور اے تے { } سیلنگ اے۔ اگلا ہندسہ ٹائپ کرن نال کرسر اوہدے اگے ٹُر جاندا اے۔ ← → کرسر ہلاندے نیں، Backspace مٹاندا اے، Enter فائر کردا اے تے Esc صاف کردا اے۔';

  @override
  String get helpLevelsTitle => 'درجے';

  @override
  String get helpLevelsBody =>
      'آسان وچ سارے آپریٹر ہوندے نیں تے ایہو اکو درجہ اے جتھے 5/2 ورگی غیر صحیح تقسیم وی منی جاندی اے۔ درمیانہ وچ فلور تے سیلنگ ہٹ جاندے نیں، اگیترا وچ طاقت تے مکعب جذر وی ہٹ جاندے نیں، تے اوکھا وچ صرف + - × ÷، بریکٹاں تے مطلق قدر ای رہندے نیں۔';

  @override
  String get helpScoreTitle => 'سکور';

  @override
  String get helpScoreBody =>
      'اوکھے درجیاں دے زیادہ پوائنٹ ملدے نیں۔ تیزی نال جواب دین تے لگاتار صحیح کرن نال بونس ملدا اے۔ اشارہ لین تے پلیٹ دے 75% پوائنٹ کٹ جاندے نیں۔ تُسیں جدوں چاہو پلیٹ چھڈ سکدے او، پر زومبی اوتھوں ای اگے ودھدا رہندا اے جتھے اوہ سی، تے اک واری حل کیتی پلیٹ اوس درجے وچ فیر کدی نہیں آؤندی۔';

  @override
  String get close => 'بند کرو';

  @override
  String get chooseBattle => 'اپنی جنگ چُنو';

  @override
  String welcomeBack(String name) {
    return 'مُڑ جی آیاں نوں، $name!';
  }

  @override
  String get totalScore => 'کُل سکور';

  @override
  String get platesSolved => 'حل کیتیاں پلیٹاں';

  @override
  String get bestStreak => 'ودھیا سلسلہ';

  @override
  String get levelEasy => 'آسان';

  @override
  String get levelIntermediate => 'درمیانہ';

  @override
  String get levelAdvanced => 'اگیترا';

  @override
  String get levelHard => 'اوکھا';

  @override
  String get levelEasyDesc =>
      'پورا اسلحہ خانہ، بشمول فلور، سیلنگ تے اشاریہ والی تقسیم۔';

  @override
  String get levelIntermediateDesc =>
      'جذر، طاقتاں تے فیکٹوریل۔ تقسیم پوری پوری ہونی چاہیدی اے۔';

  @override
  String get levelAdvancedDesc =>
      'صرف مربع جذر تے فیکٹوریل۔ تقسیم پوری پوری ہونی چاہیدی اے۔';

  @override
  String get levelHardDesc => 'صرف چار بنیادی عمل، بریکٹاں تے مطلق قدر۔';

  @override
  String pointsPerPlate(int points) {
    return 'فی پلیٹ $points پوائنٹ';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹاں حل ہوئیاں',
      one: '1 پلیٹ حل ہوئی',
      zero: 'ہجے کوئی پلیٹ حل نہیں ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'لڑو';

  @override
  String get loadingGraveyard => 'اَن حل پلیٹاں پُٹ کے کڈھیاں جا رہیاں نیں…';

  @override
  String loadError(String error) {
    return 'تہاڈا ڈیٹا لوڈ نہیں ہو سکیا: $error';
  }

  @override
  String get retry => 'مُڑ کوشش کرو';

  @override
  String get score => 'سکور';

  @override
  String streak(int count) {
    return 'سلسلہ ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جاناں باقی',
      one: '1 جان باقی',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'زین موڈ: زومبی تہاڈی اڈیک کردا اے';

  @override
  String get fire => 'جانچو (Enter)';

  @override
  String get clear => 'صاف کرو';

  @override
  String get skip => 'چھڈو';

  @override
  String get hint => 'اشارہ';

  @override
  String get backToLevels => 'درجیاں ول واپس جاؤ';

  @override
  String get soundOn => 'آواز چالو کرو';

  @override
  String get soundOff => 'آواز بند کرو';

  @override
  String get aimHint =>
      'نشانہ لاؤن لئی خالی تھاں تے ٹیپ کرو · پاؤن لئی آپریٹر تے ٹیپ کرو · ہٹاؤن لئی پلیٹ والے آپریٹر تے ٹیپ کرو';

  @override
  String get verifyTooltip =>
      'جانچو کہ دوویں پاسے برابر نیں تے زومبی نوں گولی مارو (Enter)';

  @override
  String get latexPreview => 'LaTeX پیش نظارہ';

  @override
  String get yourEquation => 'تہاڈی مساوات';

  @override
  String plateLabel(String number) {
    return 'پلیٹ $number';
  }

  @override
  String get hintTitle => 'غیبی آواز سرگوشی کردی اے…';

  @override
  String get hintCost => 'اشارہ ورتن نال ایس پلیٹ دا انعام 75% گھٹ جاندا اے۔';

  @override
  String get hintThinking => 'غیبی علم توں پچھیا جا رہیا اے…';

  @override
  String get hintNone =>
      'غیبی علم نوں وی کوئی جواب نہیں لبھیا۔ ایہہ شاید بہت ای اوکھیاں پلیٹاں وچوں اک ہووے — ایہنوں چھڈن بارے سوچو۔';

  @override
  String get showHint => 'وکھاؤ';

  @override
  String get cancel => 'منسوخ کرو';

  @override
  String headshot(int points) {
    return 'ہیڈ شاٹ! +$points';
  }

  @override
  String get zombieGotYou => 'زومبی نے تہانوں پھڑ لیا!';

  @override
  String get youGotIt => 'شاباش، صحیح جواب!';

  @override
  String get nextZombie => 'اگلا زومبی';

  @override
  String get possibleSolution => 'اک ممکنہ حل:';

  @override
  String get noKnownSolution => 'ایس پلیٹ دا کوئی حل نہیں لبھیا۔';

  @override
  String get continueLabel => 'جاری رکھو';

  @override
  String get gameOver => 'کھیڈ ختم';

  @override
  String finalScore(int score) {
    return 'ایس دور دا سکور: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ایس دور وچ $count پلیٹاں',
      one: 'ایس دور وچ 1 پلیٹ',
      zero: 'ایس دور وچ کوئی پلیٹ نہیں',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'مُڑ کھیڈو';

  @override
  String get allSolved =>
      'تُسیں ایس درجے دیاں ساریاں پلیٹاں حل کر لئیاں نیں۔ کمال اے!';

  @override
  String get skipped => 'پلیٹ چھڈ دتی گئی';

  @override
  String saveFailed(String error) {
    return 'تہاڈی پیشرفت محفوظ نہیں ہو سکی: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'دوویں پاسے وکھرے نیں: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'پلیٹ خالی اے۔';

  @override
  String get errMissingEquals => 'اک \"=\" نشان جوڑو۔';

  @override
  String get errMultipleEquals => 'صرف اک \"=\" نشان ورتو۔';

  @override
  String get errEmptySide => '\"=\" دے دوویں پاسیاں تے ہندسے چاہیدے نیں۔';

  @override
  String get errMissingOperator => 'دو عدداں دے وچکار کوئی آپریٹر نہیں اے۔';

  @override
  String get errUnexpectedToken => 'ایہہ آپریٹر غلط تھاں تے اے۔';

  @override
  String get errMissingOperand => 'اک آپریٹر لئی عدد گھٹ اے۔';

  @override
  String get errUnclosedBracket => 'ایہہ بریکٹ کدی بند نہیں کیتی گئی۔';

  @override
  String get errUnmatchedClose =>
      'ایہہ بند کرن والی بریکٹ کسے شے نوں بند نہیں کردی (یا غلط قسم دی اے)۔';

  @override
  String get errOperatorNotAllowed =>
      'ایس درجے وچ ایہہ آپریٹر منیا نہیں جاندا۔';

  @override
  String get errDivisionByZero => 'صفر نال تقسیم۔';

  @override
  String get errNonIntegerDivision =>
      'ایس درجے وچ صرف پوری پوری (صحیح عددی) تقسیم دی اجازت اے۔';

  @override
  String get errNegativeSqrt => 'منفی عدد دا مربع جذر۔';

  @override
  String get errFactorialNotInteger =>
      'فیکٹوریل صرف پورے عدداں نال کم کردا اے۔';

  @override
  String get errFactorialNegative => 'منفی عدد دا فیکٹوریل۔';

  @override
  String get errFactorialTooLarge => 'ایہہ فیکٹوریل بہت وڈا اے۔';

  @override
  String get errPowerUndefined => 'ایہہ طاقت غیر متعین اے۔';

  @override
  String get errOutOfRange => 'نتیجہ بہت وڈا یا بہت چھوٹا اے۔';

  @override
  String get opPlus => 'جمع';

  @override
  String get opMinus => 'تفریق یا منفی نشان';

  @override
  String get opTimes => 'ضرب';

  @override
  String get opDivide => 'تقسیم';

  @override
  String get opLparen => 'کھلدی بریکٹ';

  @override
  String get opRparen => 'بند ہوندی بریکٹ';

  @override
  String get opPower => 'طاقت (**)';

  @override
  String get opSqrt => 'مربع جذر';

  @override
  String get opCbrt => 'مکعب جذر';

  @override
  String get opFactorial => 'فیکٹوریل';

  @override
  String get opAbs => 'مطلق قدر';

  @override
  String get opFloor => 'فلور';

  @override
  String get opCeil => 'سیلنگ';

  @override
  String get opEquals => 'برابر دا نشان';

  @override
  String get rankingTitle => 'بچن والیاں دا ہال';

  @override
  String get rankingEmpty => 'ہجے کوئی بچن والا نہیں۔ پہلے تُسیں بنو!';

  @override
  String get you => 'تُسیں';

  @override
  String pointsShort(int points) {
    return '$points پوائنٹ';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹاں',
      one: '1 پلیٹ',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'حل کیتیاں پلیٹاں دا قبرستان';

  @override
  String get historyEmpty =>
      'ہجے کوئی پلیٹ حل نہیں ہوئی۔ زومبیاں دی ٹولی اڈیک رہی اے۔';

  @override
  String get allLevels => 'سارے';

  @override
  String get withHint => 'اشارے نال';

  @override
  String get settingsTitle => 'ترتیباں';

  @override
  String get appearance => 'ظاہری شکل';

  @override
  String get themeMode => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'چانن';

  @override
  String get themeDark => 'ہنیرا';

  @override
  String get themePresets => 'تیار تھیم';

  @override
  String get presetClassic => 'کلاسک';

  @override
  String get presetToxic => 'زہریلا';

  @override
  String get presetBloodMoon => 'خونی چن';

  @override
  String get presetMidnight => 'ادھی رات';

  @override
  String get presetFog => 'قبرستان دی دھند';

  @override
  String get presetPumpkin => 'کدو';

  @override
  String get seedColor => 'بنیادی رنگ';

  @override
  String get customColor => 'من پسند رنگ';

  @override
  String get hue => 'رنگت';

  @override
  String get saturation => 'گہرائی';

  @override
  String get fontFamily => 'فونٹ';

  @override
  String get fontSize => 'فونٹ دا سائز';

  @override
  String get fontPreview => 'تیز زومبی 8 1 3 1 حل کردا اے۔';

  @override
  String get game => 'کھیڈ';

  @override
  String get soundEffects => 'آواز دے اثر';

  @override
  String get soundEffectsDesc =>
      'شروع وچ بند ہوندے نیں۔ گولیاں، کراہاں تے گھنٹیاں۔';

  @override
  String get zombieSpeed => 'زومبی دی رفتار';

  @override
  String get speedOff => 'زین';

  @override
  String get speedSlow => 'ہولی';

  @override
  String get speedNormal => 'عام';

  @override
  String get speedFast => 'تیز';

  @override
  String get account => 'کھاتہ';

  @override
  String signedInAs(String email) {
    return '$email دے طور تے لاگ ان او';
  }

  @override
  String get nickname => 'درجہ بندی وچ دسن والا عرفی ناں';

  @override
  String get save => 'محفوظ کرو';

  @override
  String get nicknameSaved => 'عرفی ناں محفوظ ہو گیا';

  @override
  String get signOut => 'لاگ آؤٹ';

  @override
  String get resetSettings => 'بنیادی ترتیباں بحال کرو';

  @override
  String get anonymousSurvivor => 'گمنام بچن والا';

  @override
  String get signIn => 'لاگ ان';

  @override
  String get signInSubtitle => 'اپنی ای میل نال لاگ ان کرو یا نواں کھاتہ بناؤ۔';

  @override
  String get emailLabel => 'ای میل';

  @override
  String get passwordLabel => 'پاس ورڈ';

  @override
  String get confirmPasswordLabel => 'پاس ورڈ دی تصدیق کرو';

  @override
  String get signInWithGoogle => 'Google نال جاری رکھو';

  @override
  String get continueAsGuest => 'لاگ ان کیتے بغیر کھیڈو';

  @override
  String get forgotPassword => 'پاس ورڈ بھُل گئے او؟';

  @override
  String get resetPasswordSent => 'پاس ورڈ بدلݨ والی ای میل گھل دتی گئی اے۔';

  @override
  String get authInvalidEmail => 'اک جائز ای میل پتہ لکھو۔';

  @override
  String get authWeakPassword =>
      'پاس ورڈ گھٹ توں گھٹ 6 حرفاں دا ہونا چاہیدا اے۔';

  @override
  String get authPasswordsMismatch => 'پاس ورڈ آپس وچ نہیں ملدے۔';

  @override
  String authErrorGeneric(String error) {
    return 'تصدیق ناکام رہی: $error';
  }

  @override
  String get orDivider => 'یا';

  @override
  String get accountTooltip => 'کھاتہ';

  @override
  String get guestModeTitle => 'مہمان موڈ';

  @override
  String get guestModeDesc =>
      'تہاڈی پیشرفت ایس ڈیوائس تے محفوظ اے۔ کلاؤڈ نال جوڑن تے درجہ بندی وچ شامل ہون لئی لاگ ان کرو۔';

  @override
  String get guestRankingNotice =>
      'عالمی درجہ بندی ویکھن تے اپنا سکور کلاؤڈ وچ محفوظ کرن لئی لاگ ان کرو۔';

  @override
  String get guestHistoryNotice =>
      'ایس ڈیوائس تے حل کیتیاں پلیٹاں وکھائیاں جا رہیاں نیں۔ کلاؤڈ وچ محفوظ کرن لئی لاگ ان کرو۔';

  @override
  String get signInToSync => 'لاگ ان / کھاتہ بناؤ';

  @override
  String get dragHint =>
      'آپریٹراں نوں ہندسیاں دے وچکار والیاں تھاواں وچ کھچو، یا کسے تھاں تے ٹیپ کر کے چُنو۔';

  @override
  String selectedLanguage(String name) {
    return 'بولی: $name';
  }
}
