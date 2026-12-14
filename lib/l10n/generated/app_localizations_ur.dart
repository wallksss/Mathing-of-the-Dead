// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get numberDifficultyTitle => 'نمبر کی مشکل';

  @override
  String get numberDifficultyAny => 'کوئی بھی';

  @override
  String get numberDifficultyVeryHard => 'بہت مشکل';

  @override
  String get numberDifficultyBrutal => 'انتہائی مشکل';

  @override
  String get noPlatesForDifficulty =>
      'اس ٹول سطح پر اس نمبر مشکل کے کوئی حل نہ شدہ پلیٹ نہیں ہیں۔ دوسرا مجموعہ منتخب کریں۔';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'ہر زومبی کے آپ تک پہنچنے سے پہلے اس کی نمبر پلیٹ کو ایک درست مساوات میں تبدیل کریں۔';

  @override
  String get developedBy => 'تیار کردہ';

  @override
  String groupMember(int index, String name) {
    return 'رکن $index — $name';
  }

  @override
  String get professorCredit => 'پروفیسر والٹر کارنیئلی کے Emplake پر مبنی';

  @override
  String get language => 'زبان';

  @override
  String get languageName => 'اردو';

  @override
  String get createAccount => 'اکاؤنٹ بنائیں';

  @override
  String get firebaseMissingTitle => 'Firebase ترتیب نہیں دیا گیا';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart بنانے کے لیے \"flutterfire configure\" چلائیں اور ایپ کو دوبارہ شروع کریں۔';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase سے رابطہ نہیں ہو سکا: $error';
  }

  @override
  String get navPlay => 'کھیلیں';

  @override
  String get navRanking => 'درجہ بندی';

  @override
  String get navHistory => 'قبرستان';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get navHelp => 'مدد';

  @override
  String get helpTitle => 'بچنے کا طریقہ';

  @override
  String get helpGoalTitle => 'مقصد';

  @override
  String get helpGoalBody =>
      'ہر زومبی کے پاس چار ہندسوں کی ایک پلیٹ ہوتی ہے۔ ہندسوں کی ترتیب برقرار رکھیں اور درست مساوات بنانے کے لیے آپریٹرز اور ایک \"=\" کا نشان شامل کریں۔ مثال: 8 1 3 1 → √(8 + 1) = 3**1۔';

  @override
  String get helpBuildTitle => 'پلیٹ بھرنا';

  @override
  String get helpBuildBody =>
      'گولیوں کی بیلٹ سے آپریٹرز کو ہندسوں کے درمیان موجود جگہوں (یا ان سے پہلے/بعد) میں گھسیٹ کر ڈالیں، یا نشانہ لگانے کے لیے کسی جگہ پر ٹیپ کریں (چمکتا ہوا کرسر) اور پھر کسی آپریٹر بٹن پر ٹیپ کریں۔ پلیٹ پر موجود کسی آپریٹر کو دوسری جگہ منتقل کرنے کے لیے گھسیٹیں یا ہٹانے کے لیے پلیٹ سے باہر گھسیٹیں (یا اس پر ٹیپ کریں) — آپ اپنے کی بورڈ سے براہِ راست ٹائپ بھی کر سکتے ہیں۔ ہندسوں کو کبھی آپس میں جوڑا نہیں جا سکتا: 1 2 بارہ نہیں ہے۔ ترجیح: × اور ÷، + اور − سے پہلے آتے ہیں؛ √ اور ∛ صرف اپنے فوراً بعد آنے والے عدد پر لاگو ہوتے ہیں اور ! صرف اپنے سے پہلے آنے والی چیز پر (√9! = (√9)! = 6)۔ ترتیب بدلنے کے لیے قوسین (بریکٹس) استعمال کریں۔ غیر صحیح عدد کا ! اس کے صحیح حصے کو استعمال کرتا ہے: (√8)! = 2! = 2۔';

  @override
  String get helpKeyboardTitle => 'کی بورڈ (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = براہِ راست ٹائپ کریں۔ ** یا ^ طاقت ہے، s کا مطلب √ ہے، c کا مطلب ∛ ہے، | مطلق قدر ہے، [ ] فلور ہے اور { } سیلنگ ہے۔ اگلا ہندسہ ٹائپ کرنے سے کرسر اس سے آگے بڑھ جاتا ہے۔ ← → کرسر کو حرکت دیتے ہیں، Backspace حذف کرتا ہے، Enter فائر کرتا ہے اور Esc صاف کرتا ہے۔';

  @override
  String get helpLevelsTitle => 'درجات';

  @override
  String get helpLevelsBody =>
      'آسان میں تمام آپریٹرز موجود ہیں اور یہ واحد درجہ ہے جو 5/2 جیسی غیر صحیح تقسیم کو قبول کرتا ہے۔ درمیانہ میں فلور اور سیلنگ ہٹا دیے جاتے ہیں، اعلیٰ میں طاقت اور مکعب جذر بھی ہٹا دیے جاتے ہیں، اور مشکل میں صرف + - × ÷، قوسین اور مطلق قدر باقی رہتے ہیں۔';

  @override
  String get helpScoreTitle => 'اسکور';

  @override
  String get helpScoreBody =>
      'مشکل درجات زیادہ پوائنٹس دیتے ہیں۔ تیزی سے جواب دینے اور تسلسل (اسٹریک) برقرار رکھنے پر بونس ملتا ہے۔ اشارہ استعمال کرنے پر پلیٹ کے 75% پوائنٹس کم ہو جاتے ہیں۔ آپ کسی بھی وقت پلیٹ چھوڑ سکتے ہیں، لیکن زومبی وہیں سے آتا رہتا ہے جہاں وہ تھا، اور ایک بار حل کی گئی پلیٹ اس درجے میں دوبارہ کبھی نہیں آتی۔';

  @override
  String get close => 'بند کریں';

  @override
  String get chooseBattle => 'اپنی جنگ منتخب کریں';

  @override
  String welcomeBack(String name) {
    return 'دوبارہ خوش آمدید، $name!';
  }

  @override
  String get totalScore => 'کل اسکور';

  @override
  String get platesSolved => 'حل شدہ پلیٹیں';

  @override
  String get bestStreak => 'بہترین تسلسل';

  @override
  String get levelEasy => 'آسان';

  @override
  String get levelIntermediate => 'درمیانہ';

  @override
  String get levelAdvanced => 'اعلیٰ';

  @override
  String get levelHard => 'مشکل';

  @override
  String get levelEasyDesc =>
      'مکمل اسلحہ خانہ، بشمول فلور، سیلنگ اور کسری تقسیم۔';

  @override
  String get levelIntermediateDesc =>
      'جذر، طاقتیں اور فیکٹوریل۔ تقسیم کا پورا پورا ہونا ضروری ہے۔';

  @override
  String get levelAdvancedDesc =>
      'صرف مربع جذر اور فیکٹوریل۔ تقسیم کا پورا پورا ہونا ضروری ہے۔';

  @override
  String get levelHardDesc => 'صرف چار بنیادی اعمال، قوسین اور مطلق قدر۔';

  @override
  String pointsPerPlate(int points) {
    return 'فی پلیٹ $points پوائنٹس';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹیں حل ہوئیں',
      one: '1 پلیٹ حل ہوئی',
      zero: 'ابھی تک کوئی پلیٹ حل نہیں ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'لڑیں';

  @override
  String get loadingGraveyard => 'غیر حل شدہ پلیٹیں کھود کر نکالی جا رہی ہیں…';

  @override
  String loadError(String error) {
    return 'آپ کا ڈیٹا لوڈ نہیں ہو سکا: $error';
  }

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get score => 'اسکور';

  @override
  String streak(int count) {
    return 'تسلسل ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جانیں باقی',
      one: '1 جان باقی',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'زین موڈ: زومبی آپ کا انتظار کر رہا ہے';

  @override
  String get fire => 'تصدیق کریں (Enter)';

  @override
  String get clear => 'صاف کریں';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get hint => 'اشارہ';

  @override
  String get backToLevels => 'درجات پر واپس جائیں';

  @override
  String get soundOn => 'آواز آن کریں';

  @override
  String get soundOff => 'آواز آف کریں';

  @override
  String get aimHint =>
      'نشانہ لگانے کے لیے خالی جگہ پر ٹیپ کریں · لگانے کے لیے آپریٹر پر ٹیپ کریں · ہٹانے کے لیے پلیٹ پر موجود آپریٹر پر ٹیپ کریں';

  @override
  String get verifyTooltip =>
      'جانچیں کہ آیا دونوں اطراف برابر ہیں اور زومبی پر فائر کریں (Enter)';

  @override
  String get latexPreview => 'LaTeX پیش نظارہ';

  @override
  String get yourEquation => 'آپ کی مساوات';

  @override
  String plateLabel(String number) {
    return 'پلیٹ $number';
  }

  @override
  String get hintTitle => 'غیبی آواز سرگوشی کرتی ہے…';

  @override
  String get hintCost =>
      'اشارہ استعمال کرنے سے اس پلیٹ کا انعام 75% کم ہو جاتا ہے۔';

  @override
  String get hintThinking => 'غیبی علم سے مشورہ کیا جا رہا ہے…';

  @override
  String get hintNone =>
      'غیبی علم بھی جواب نہ ڈھونڈ سکا۔ یہ شاید واقعی مشکل پلیٹوں میں سے ایک ہے — اسے چھوڑنے پر غور کریں۔';

  @override
  String get showHint => 'دکھائیں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String headshot(int points) {
    return 'ہیڈ شاٹ! +$points';
  }

  @override
  String get zombieGotYou => 'زومبی نے آپ کو پکڑ لیا!';

  @override
  String get youGotIt => 'بالکل درست!';

  @override
  String get nextZombie => 'اگلا زومبی';

  @override
  String get possibleSolution => 'ایک ممکنہ حل:';

  @override
  String get noKnownSolution => 'اس پلیٹ کا کوئی حل نہیں ملا۔';

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String get gameOver => 'کھیل ختم';

  @override
  String finalScore(int score) {
    return 'اس راؤنڈ کا اسکور: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اس راؤنڈ میں $count پلیٹیں',
      one: 'اس راؤنڈ میں 1 پلیٹ',
      zero: 'اس راؤنڈ میں کوئی پلیٹ نہیں',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'دوبارہ کھیلیں';

  @override
  String get allSolved => 'آپ نے اس درجے کی تمام پلیٹیں حل کر لی ہیں۔ شاندار!';

  @override
  String get skipped => 'پلیٹ چھوڑ دی گئی';

  @override
  String saveFailed(String error) {
    return 'آپ کی پیش رفت محفوظ نہیں ہو سکی: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'دونوں اطراف مختلف ہیں: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'پلیٹ خالی ہے۔';

  @override
  String get errMissingEquals => 'ایک \"=\" نشان شامل کریں۔';

  @override
  String get errMultipleEquals => 'صرف ایک \"=\" نشان استعمال کریں۔';

  @override
  String get errEmptySide => '\"=\" کے دونوں اطراف میں ہندسے ہونے چاہئیں۔';

  @override
  String get errMissingOperator => 'دو اعداد کے درمیان کوئی آپریٹر نہیں ہے۔';

  @override
  String get errUnexpectedToken => 'یہ آپریٹر غلط جگہ پر ہے۔';

  @override
  String get errMissingOperand => 'ایک آپریٹر کے لیے عدد کم ہے۔';

  @override
  String get errUnclosedBracket => 'یہ بریکٹ کبھی بند نہیں ہوئی۔';

  @override
  String get errUnmatchedClose =>
      'یہ بند کرنے والی بریکٹ کسی چیز کو بند نہیں کرتی (یا غلط قسم کی ہے)۔';

  @override
  String get errOperatorNotAllowed => 'اس درجے میں اس آپریٹر کی اجازت نہیں ہے۔';

  @override
  String get errDivisionByZero => 'صفر سے تقسیم۔';

  @override
  String get errNonIntegerDivision =>
      'اس درجے میں صرف پوری (صحیح عددی) تقسیم کی اجازت ہے۔';

  @override
  String get errNegativeSqrt => 'منفی عدد کا مربع جذر۔';

  @override
  String get errFactorialNotInteger =>
      'فیکٹوریل صرف پورے اعداد کے ساتھ کام کرتا ہے۔';

  @override
  String get errFactorialNegative => 'منفی عدد کا فیکٹوریل۔';

  @override
  String get errFactorialTooLarge => 'یہ فیکٹوریل بہت بڑا ہے۔';

  @override
  String get errPowerUndefined => 'یہ طاقت غیر متعین ہے۔';

  @override
  String get errOutOfRange => 'نتیجہ بہت بڑا یا بہت چھوٹا ہے۔';

  @override
  String get opPlus => 'جمع';

  @override
  String get opMinus => 'تفریق یا منفی نشان';

  @override
  String get opTimes => 'ضرب';

  @override
  String get opDivide => 'تقسیم';

  @override
  String get opLparen => 'کھلنے والی بریکٹ';

  @override
  String get opRparen => 'بند ہونے والی بریکٹ';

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
  String get opEquals => 'برابر کا نشان';

  @override
  String get rankingTitle => 'بچنے والوں کا ہال';

  @override
  String get rankingEmpty => 'ابھی تک کوئی بچنے والا نہیں۔ پہلے بنیں!';

  @override
  String get you => 'آپ';

  @override
  String pointsShort(int points) {
    return '$points پوائنٹس';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پلیٹیں',
      one: '1 پلیٹ',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'حل شدہ پلیٹوں کا قبرستان';

  @override
  String get historyEmpty =>
      'ابھی تک کوئی پلیٹ حل نہیں ہوئی۔ ہجوم انتظار کر رہا ہے۔';

  @override
  String get allLevels => 'سب';

  @override
  String get withHint => 'اشارے کے ساتھ';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get appearance => 'ظاہری شکل';

  @override
  String get themeMode => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themePresets => 'تیار شدہ تھیمز';

  @override
  String get presetClassic => 'کلاسک';

  @override
  String get presetToxic => 'زہریلا';

  @override
  String get presetBloodMoon => 'خونی چاند';

  @override
  String get presetMidnight => 'آدھی رات';

  @override
  String get presetFog => 'قبرستان کی دھند';

  @override
  String get presetPumpkin => 'کدو';

  @override
  String get seedColor => 'بنیادی رنگ';

  @override
  String get customColor => 'حسبِ منشا رنگ';

  @override
  String get hue => 'رنگت';

  @override
  String get saturation => 'گہرائی';

  @override
  String get fontFamily => 'فونٹ';

  @override
  String get fontSize => 'فونٹ کا سائز';

  @override
  String get fontPreview => 'تیز زومبی 8 1 3 1 حل کرتا ہے۔';

  @override
  String get game => 'کھیل';

  @override
  String get soundEffects => 'آواز کے اثرات';

  @override
  String get soundEffectsDesc =>
      'پہلے سے بند ہوتے ہیں۔ گولیاں، کراہیں اور گھنٹیاں۔';

  @override
  String get zombieSpeed => 'زومبی کی رفتار';

  @override
  String get speedOff => 'زین';

  @override
  String get speedSlow => 'آہستہ';

  @override
  String get speedNormal => 'معمول';

  @override
  String get speedFast => 'تیز';

  @override
  String get account => 'اکاؤنٹ';

  @override
  String signedInAs(String email) {
    return '$email کے طور پر سائن ان ہیں';
  }

  @override
  String get nickname => 'درجہ بندی میں دکھایا جانے والا عرفی نام';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get nicknameSaved => 'عرفی نام محفوظ ہو گیا';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get resetSettings => 'طے شدہ ترتیبات بحال کریں';

  @override
  String get anonymousSurvivor => 'گمنام بچنے والا';

  @override
  String get signIn => 'سائن ان';

  @override
  String get signInSubtitle =>
      'اپنے ای میل سے سائن ان کریں یا نیا اکاؤنٹ بنائیں۔';

  @override
  String get emailLabel => 'ای میل';

  @override
  String get passwordLabel => 'پاس ورڈ';

  @override
  String get confirmPasswordLabel => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get signInWithGoogle => 'Google کے ساتھ جاری رکھیں';

  @override
  String get continueAsGuest => 'سائن ان کیے بغیر کھیلیں';

  @override
  String get forgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get resetPasswordSent => 'پاس ورڈ ری سیٹ ای میل بھیج دی گئی۔';

  @override
  String get authInvalidEmail => 'درست ای میل پتہ درج کریں۔';

  @override
  String get authWeakPassword => 'پاس ورڈ کم از کم 6 حروف کا ہونا چاہیے۔';

  @override
  String get authPasswordsMismatch => 'پاس ورڈ آپس میں میل نہیں کھاتے۔';

  @override
  String authErrorGeneric(String error) {
    return 'تصدیق ناکام رہی: $error';
  }

  @override
  String get orDivider => 'یا';

  @override
  String get accountTooltip => 'اکاؤنٹ';

  @override
  String get guestModeTitle => 'مہمان موڈ';

  @override
  String get guestModeDesc =>
      'آپ کی پیش رفت اس ڈیوائس پر محفوظ ہے۔ کلاؤڈ سے ہم آہنگ کرنے اور درجہ بندی میں شامل ہونے کے لیے سائن ان کریں۔';

  @override
  String get guestRankingNotice =>
      'عالمی درجہ بندی دیکھنے اور اپنا اسکور کلاؤڈ میں محفوظ کرنے کے لیے سائن ان کریں۔';

  @override
  String get guestHistoryNotice =>
      'اس ڈیوائس پر حل کی گئی پلیٹیں دکھائی جا رہی ہیں۔ کلاؤڈ میں محفوظ کرنے کے لیے سائن ان کریں۔';

  @override
  String get signInToSync => 'سائن ان / اکاؤنٹ بنائیں';

  @override
  String get dragHint =>
      'آپریٹرز کو ہندسوں کے درمیان جگہوں میں گھسیٹیں، یا کسی جگہ پر ٹیپ کر کے منتخب کریں۔';

  @override
  String selectedLanguage(String name) {
    return 'زبان: $name';
  }
}
