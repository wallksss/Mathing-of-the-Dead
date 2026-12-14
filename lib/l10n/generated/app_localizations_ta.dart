// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get numberDifficultyTitle => 'எண் கடினத்தன்மை';

  @override
  String get numberDifficultyAny => 'எதுவும்';

  @override
  String get numberDifficultyVeryHard => 'மிகக் கடினம்';

  @override
  String get numberDifficultyBrutal => 'மிகவும் கடினம்';

  @override
  String get noPlatesForDifficulty =>
      'இந்த கருவி நிலையில் இந்த எண் கடினத்தன்மையுடன் தீர்க்கப்படாத பலகை இல்லை. வேறு கலவையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'ஒவ்வொரு ஜாம்பியும் உங்களை அடைவதற்கு முன் அதன் எண் பலகையைச் சரியான சமன்பாடாக மாற்றுங்கள்.';

  @override
  String get developedBy => 'உருவாக்கியவர்கள்';

  @override
  String groupMember(int index, String name) {
    return 'உறுப்பினர் $index — $name';
  }

  @override
  String get professorCredit =>
      'பேரா. வால்டர் கார்னியெல்லியின் Emplake அடிப்படையில்';

  @override
  String get language => 'மொழி';

  @override
  String get languageName => 'தமிழ்';

  @override
  String get createAccount => 'கணக்கை உருவாக்கு';

  @override
  String get firebaseMissingTitle => 'Firebase கட்டமைக்கப்படவில்லை';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart கோப்பை உருவாக்க \"flutterfire configure\" இயக்கி, செயலியை மறுதொடக்கம் செய்யவும்.';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase உடன் இணைக்க முடியவில்லை: $error';
  }

  @override
  String get navPlay => 'விளையாடு';

  @override
  String get navRanking => 'தரவரிசை';

  @override
  String get navHistory => 'கல்லறை';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get navHelp => 'உதவி';

  @override
  String get helpTitle => 'உயிர் பிழைப்பது எப்படி';

  @override
  String get helpGoalTitle => 'இலக்கு';

  @override
  String get helpGoalBody =>
      'ஒவ்வொரு ஜாம்பியும் நான்கு இலக்கங்கள் கொண்ட பலகையைச் சுமக்கிறது. இலக்கங்களின் வரிசையை மாற்றாமல், குறியீடுகளையும் ஒரு \"=\" குறியையும் சேர்த்துச் சரியான சமன்பாட்டை உருவாக்குங்கள். எடுத்துக்காட்டு: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'பலகையை நிரப்புதல்';

  @override
  String get helpBuildBody =>
      'வெடிமருந்து பட்டியிலிருந்து குறியீடுகளை இலக்கங்களுக்கு இடையேயான இடைவெளிகளில் (அல்லது அவற்றின் முன்/பின்) இழுத்து விடுங்கள், அல்லது ஒரு இடைவெளியைத் தட்டி குறிவைத்து (ஒளிரும் கர்சர்) ஒரு குறியீட்டுப் பொத்தானைத் தட்டுங்கள். பலகையில் உள்ள குறியீட்டை வேறு இடைவெளிக்கு நகர்த்த இழுக்கலாம், அல்லது நீக்கப் பலகைக்கு வெளியே இழுக்கலாம் (அல்லது தட்டலாம்) — விசைப்பலகையிலும் நேரடியாகத் தட்டச்சு செய்யலாம். இலக்கங்களை ஒருபோதும் இணைக்க முடியாது: 1 2 என்பது பன்னிரண்டு அல்ல. முன்னுரிமை: + மற்றும் − விட × மற்றும் ÷ முதலில் வரும்; √ மற்றும் ∛ தமக்குப் பின் வரும் எண்ணுக்கு மட்டுமே, ! தமக்கு முன் வருவதற்கு மட்டுமே பொருந்தும் (√9! = (√9)! = 6). வரிசையை மாற்ற அடைப்புக்குறிகளைப் பயன்படுத்துங்கள். முழுமையற்ற எண்ணின் ! அதன் முழு எண் பகுதியைப் பயன்படுத்தும்: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'விசைப்பலகை (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = ஆகியவற்றை நேரடியாகத் தட்டச்சு செய்யுங்கள். ** அல்லது ^ என்பது அடுக்கு, s என்பது √, c என்பது ∛, | என்பது தனி மதிப்பு, [ ] என்பது ஃப்ளோர் (கீழ் முழு எண்), { } என்பது சீலிங் (மேல் முழு எண்). அடுத்த இலக்கத்தைத் தட்டச்சு செய்தால் அதைக் கடந்து செல்லும். ← → கர்சரை நகர்த்தும், Backspace நீக்கும், Enter சுடும், Esc அழிக்கும்.';

  @override
  String get helpLevelsTitle => 'நிலைகள்';

  @override
  String get helpLevelsBody =>
      'எளிதில் அனைத்துக் குறியீடுகளும் உள்ளன; 5/2 போன்ற முழுமையற்ற வகுத்தல்களை ஏற்கும் ஒரே நிலை இதுவே. நடுத்தரம் ஃப்ளோர் மற்றும் சீலிங்கை நீக்குகிறது, மேம்பட்டது அடுக்கு மற்றும் கன மூலத்தையும் நீக்குகிறது, கடினம் + - × ÷, அடைப்புக்குறிகள் மற்றும் தனி மதிப்பை மட்டுமே வைத்திருக்கிறது.';

  @override
  String get helpScoreTitle => 'மதிப்பெண்';

  @override
  String get helpScoreBody =>
      'கடினமான நிலைகளுக்கு அதிகப் புள்ளிகள் கிடைக்கும். வேகமாக விடையளிப்பதும் தொடர்ச்சியைப் (ஸ்ட்ரீக்) பேணுவதும் போனஸ் தரும். ஒரு குறிப்பு பலகையின் 75% புள்ளிகளைக் குறைக்கும். எப்போது வேண்டுமானாலும் ஒரு பலகையைத் தவிர்க்கலாம், ஆனால் ஜாம்பி இருந்த இடத்திலிருந்தே தொடர்ந்து வரும்; ஒருமுறை தீர்த்த பலகை அந்த நிலையில் மீண்டும் வராது.';

  @override
  String get close => 'மூடு';

  @override
  String get chooseBattle => 'உங்கள் போரைத் தேர்ந்தெடுக்கவும்';

  @override
  String welcomeBack(String name) {
    return 'மீண்டும் வருக, $name!';
  }

  @override
  String get totalScore => 'மொத்த மதிப்பெண்';

  @override
  String get platesSolved => 'தீர்த்த பலகைகள்';

  @override
  String get bestStreak => 'சிறந்த தொடர்ச்சி';

  @override
  String get levelEasy => 'எளிது';

  @override
  String get levelIntermediate => 'நடுத்தரம்';

  @override
  String get levelAdvanced => 'மேம்பட்டது';

  @override
  String get levelHard => 'கடினம்';

  @override
  String get levelEasyDesc =>
      'ஃப்ளோர், சீலிங் மற்றும் பின்ன வகுத்தல் உள்ளிட்ட முழு ஆயுதக் கிடங்கு.';

  @override
  String get levelIntermediateDesc =>
      'மூலங்கள், அடுக்குகள் மற்றும் காரணீயம். வகுத்தல்கள் மீதியின்றி இருக்க வேண்டும்.';

  @override
  String get levelAdvancedDesc =>
      'வர்க்க மூலம் மற்றும் காரணீயம் மட்டும். வகுத்தல்கள் மீதியின்றி இருக்க வேண்டும்.';

  @override
  String get levelHardDesc =>
      'நான்கு அடிப்படைச் செயல்கள், அடைப்புக்குறிகள் மற்றும் தனி மதிப்பு மட்டும்.';

  @override
  String pointsPerPlate(int points) {
    return 'ஒரு பலகைக்கு $points புள்ளிகள்';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பலகைகள் தீர்க்கப்பட்டன',
      one: '1 பலகை தீர்க்கப்பட்டது',
      zero: 'இதுவரை எந்தப் பலகையும் தீர்க்கப்படவில்லை',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'போரிடு';

  @override
  String get loadingGraveyard => 'தீர்க்கப்படாத பலகைகளைத் தோண்டி எடுக்கிறது…';

  @override
  String loadError(String error) {
    return 'உங்கள் தரவை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String get retry => 'மீண்டும் முயற்சி';

  @override
  String get score => 'மதிப்பெண்';

  @override
  String streak(int count) {
    return 'தொடர்ச்சி ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உயிர்கள் மீதம்',
      one: '1 உயிர் மீதம்',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'ஜென் பயன்முறை: ஜாம்பி உங்களுக்காகக் காத்திருக்கிறது';

  @override
  String get fire => 'சரிபார் (Enter)';

  @override
  String get clear => 'அழி';

  @override
  String get skip => 'தவிர்';

  @override
  String get hint => 'குறிப்பு';

  @override
  String get backToLevels => 'நிலைகளுக்குத் திரும்பு';

  @override
  String get soundOn => 'ஒலியை இயக்கு';

  @override
  String get soundOff => 'ஒலியை நிறுத்து';

  @override
  String get aimHint =>
      'குறிவைக்க இடைவெளியைத் தட்டவும் · சேர்க்க குறியீட்டைத் தட்டவும் · நீக்க பலகையில் உள்ள குறியீட்டைத் தட்டவும்';

  @override
  String get verifyTooltip =>
      'இரு பக்கங்களும் சமமா எனச் சரிபார்த்து ஜாம்பியைச் சுடு (Enter)';

  @override
  String get latexPreview => 'LaTeX முன்னோட்டம்';

  @override
  String get yourEquation => 'உங்கள் சமன்பாடு';

  @override
  String plateLabel(String number) {
    return 'பலகை $number';
  }

  @override
  String get hintTitle => 'அருள்வாக்கு கிசுகிசுக்கிறது…';

  @override
  String get hintCost =>
      'குறிப்பைப் பயன்படுத்தினால் இந்தப் பலகையின் வெகுமதி 75% குறையும்.';

  @override
  String get hintThinking => 'அருள்வாக்கைக் கேட்கிறது…';

  @override
  String get hintNone =>
      'அருள்வாக்காலும் விடையைக் கண்டறிய முடியவில்லை. இது மிகவும் கடினமான பலகைகளில் ஒன்றாக இருக்கலாம் — தவிர்க்கவும்.';

  @override
  String get showHint => 'வெளிப்படுத்து';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String headshot(int points) {
    return 'ஹெட்ஷாட்! +$points';
  }

  @override
  String get zombieGotYou => 'ஜாம்பி உங்களைப் பிடித்துவிட்டது!';

  @override
  String get youGotIt => 'சரியான விடை!';

  @override
  String get nextZombie => 'அடுத்த ஜாம்பி';

  @override
  String get possibleSolution => 'சாத்தியமான தீர்வு:';

  @override
  String get noKnownSolution =>
      'இந்தப் பலகைக்குத் தீர்வு எதுவும் கிடைக்கவில்லை.';

  @override
  String get continueLabel => 'தொடர்க';

  @override
  String get gameOver => 'ஆட்டம் முடிந்தது';

  @override
  String finalScore(int score) {
    return 'இந்த ஆட்ட மதிப்பெண்: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இந்த ஆட்டத்தில் $count பலகைகள்',
      one: 'இந்த ஆட்டத்தில் 1 பலகை',
      zero: 'இந்த ஆட்டத்தில் பலகைகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'மீண்டும் விளையாடு';

  @override
  String get allSolved =>
      'இந்த நிலையில் உள்ள அனைத்துப் பலகைகளையும் தீர்த்துவிட்டீர்கள். அபாரம்!';

  @override
  String get skipped => 'பலகை தவிர்க்கப்பட்டது';

  @override
  String saveFailed(String error) {
    return 'உங்கள் முன்னேற்றத்தைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'இரு பக்கங்களும் வேறுபடுகின்றன: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'பலகை காலியாக உள்ளது.';

  @override
  String get errMissingEquals => 'ஒரு \"=\" குறியைச் சேர்க்கவும்.';

  @override
  String get errMultipleEquals => 'ஒரு \"=\" குறியை மட்டும் பயன்படுத்தவும்.';

  @override
  String get errEmptySide =>
      '\"=\" குறியின் இரு பக்கங்களிலும் இலக்கங்கள் தேவை.';

  @override
  String get errMissingOperator =>
      'இடையே குறியீடு இல்லாமல் இரண்டு எண்கள் உள்ளன.';

  @override
  String get errUnexpectedToken => 'இந்தக் குறியீடு தவறான இடத்தில் உள்ளது.';

  @override
  String get errMissingOperand => 'ஒரு குறியீட்டிற்கு எண் விடுபட்டுள்ளது.';

  @override
  String get errUnclosedBracket => 'இந்த அடைப்புக்குறி மூடப்படவில்லை.';

  @override
  String get errUnmatchedClose =>
      'இந்த மூடும் அடைப்புக்குறி எதையும் மூடவில்லை (அல்லது தவறான வகை).';

  @override
  String get errOperatorNotAllowed =>
      'இந்த நிலையில் இந்தக் குறியீடு அனுமதிக்கப்படாது.';

  @override
  String get errDivisionByZero => 'பூச்சியத்தால் வகுத்தல்.';

  @override
  String get errNonIntegerDivision =>
      'இந்த நிலையில் மீதியற்ற (முழு எண்) வகுத்தல்கள் மட்டுமே அனுமதிக்கப்படுகின்றன.';

  @override
  String get errNegativeSqrt => 'எதிர்மறை எண்ணின் வர்க்க மூலம்.';

  @override
  String get errFactorialNotInteger =>
      'காரணீயம் முழு எண்களுக்கு மட்டுமே செயல்படும்.';

  @override
  String get errFactorialNegative => 'எதிர்மறை எண்ணின் காரணீயம்.';

  @override
  String get errFactorialTooLarge => 'அந்தக் காரணீயம் மிகப் பெரியது.';

  @override
  String get errPowerUndefined => 'இந்த அடுக்கு வரையறுக்கப்படவில்லை.';

  @override
  String get errOutOfRange => 'முடிவு மிகப் பெரியது அல்லது மிகச் சிறியது.';

  @override
  String get opPlus => 'கூட்டல்';

  @override
  String get opMinus => 'கழித்தல் அல்லது எதிர்மறை குறி';

  @override
  String get opTimes => 'பெருக்கல்';

  @override
  String get opDivide => 'வகுத்தல்';

  @override
  String get opLparen => 'திறக்கும் அடைப்புக்குறி';

  @override
  String get opRparen => 'மூடும் அடைப்புக்குறி';

  @override
  String get opPower => 'அடுக்கு (**)';

  @override
  String get opSqrt => 'வர்க்க மூலம்';

  @override
  String get opCbrt => 'கன மூலம்';

  @override
  String get opFactorial => 'காரணீயம்';

  @override
  String get opAbs => 'தனி மதிப்பு';

  @override
  String get opFloor => 'ஃப்ளோர்';

  @override
  String get opCeil => 'சீலிங்';

  @override
  String get opEquals => 'சமக்குறி';

  @override
  String get rankingTitle => 'உயிர் பிழைத்தவர்களின் மண்டபம்';

  @override
  String get rankingEmpty =>
      'இதுவரை யாரும் உயிர் பிழைக்கவில்லை. முதலாவதாக இருங்கள்!';

  @override
  String get you => 'நீங்கள்';

  @override
  String pointsShort(int points) {
    return '$points புள்ளிகள்';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பலகைகள்',
      one: '1 பலகை',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'தீர்த்த பலகைகளின் கல்லறை';

  @override
  String get historyEmpty =>
      'இதுவரை எந்தப் பலகையும் தீர்க்கப்படவில்லை. கூட்டம் காத்திருக்கிறது.';

  @override
  String get allLevels => 'அனைத்தும்';

  @override
  String get withHint => 'குறிப்புடன்';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get appearance => 'தோற்றம்';

  @override
  String get themeMode => 'தீம்';

  @override
  String get themeSystem => 'கணினி';

  @override
  String get themeLight => 'வெளிச்சம்';

  @override
  String get themeDark => 'இருள்';

  @override
  String get themePresets => 'தயார் தீம்கள்';

  @override
  String get presetClassic => 'கிளாசிக்';

  @override
  String get presetToxic => 'நச்சு';

  @override
  String get presetBloodMoon => 'ரத்த நிலவு';

  @override
  String get presetMidnight => 'நள்ளிரவு';

  @override
  String get presetFog => 'கல்லறைப் பனி';

  @override
  String get presetPumpkin => 'பூசணி';

  @override
  String get seedColor => 'அடிப்படை நிறம்';

  @override
  String get customColor => 'தனிப்பயன் நிறம்';

  @override
  String get hue => 'சாயல்';

  @override
  String get saturation => 'செறிவு';

  @override
  String get fontFamily => 'எழுத்துரு';

  @override
  String get fontSize => 'எழுத்துரு அளவு';

  @override
  String get fontPreview => 'வேகமான ஜாம்பி 8 1 3 1 ஐத் தீர்க்கிறது.';

  @override
  String get game => 'விளையாட்டு';

  @override
  String get soundEffects => 'ஒலி விளைவுகள்';

  @override
  String get soundEffectsDesc =>
      'இயல்புநிலையில் அணைக்கப்பட்டிருக்கும். துப்பாக்கிச் சூடுகள், முனகல்கள் மற்றும் மணிகள்.';

  @override
  String get zombieSpeed => 'ஜாம்பியின் வேகம்';

  @override
  String get speedOff => 'ஜென்';

  @override
  String get speedSlow => 'மெதுவு';

  @override
  String get speedNormal => 'சாதாரணம்';

  @override
  String get speedFast => 'வேகம்';

  @override
  String get account => 'கணக்கு';

  @override
  String signedInAs(String email) {
    return '$email ஆக உள்நுழைந்துள்ளீர்கள்';
  }

  @override
  String get nickname => 'தரவரிசையில் காட்டப்படும் புனைபெயர்';

  @override
  String get save => 'சேமி';

  @override
  String get nicknameSaved => 'புனைபெயர் சேமிக்கப்பட்டது';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get resetSettings => 'இயல்புநிலை அமைப்புகளை மீட்டமை';

  @override
  String get anonymousSurvivor => 'அடையாளம் தெரியாத வீரர்';

  @override
  String get signIn => 'உள்நுழை';

  @override
  String get signInSubtitle =>
      'உங்கள் மின்னஞ்சல் மூலம் உள்நுழையவும் அல்லது கணக்கை உருவாக்கவும்.';

  @override
  String get emailLabel => 'மின்னஞ்சல்';

  @override
  String get passwordLabel => 'கடவுச்சொல்';

  @override
  String get confirmPasswordLabel => 'கடவுச்சொல்லை உறுதிப்படுத்து';

  @override
  String get signInWithGoogle => 'Google மூலம் தொடரவும்';

  @override
  String get continueAsGuest => 'உள்நுழையாமல் விளையாடு';

  @override
  String get forgotPassword => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get resetPasswordSent =>
      'கடவுச்சொல் மீட்டமைப்பு மின்னஞ்சல் அனுப்பப்பட்டது.';

  @override
  String get authInvalidEmail => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String get authWeakPassword =>
      'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்.';

  @override
  String get authPasswordsMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String authErrorGeneric(String error) {
    return 'அங்கீகாரம் தோல்வியடைந்தது: $error';
  }

  @override
  String get orDivider => 'அல்லது';

  @override
  String get accountTooltip => 'கணக்கு';

  @override
  String get guestModeTitle => 'விருந்தினர் பயன்முறை';

  @override
  String get guestModeDesc =>
      'உங்கள் முன்னேற்றம் இந்தச் சாதனத்தில் சேமிக்கப்பட்டுள்ளது. மேகக்கணியுடன் ஒத்திசைக்கவும் தரவரிசையில் சேரவும் உள்நுழையவும்.';

  @override
  String get guestRankingNotice =>
      'உலகளாவிய தரவரிசையைப் பார்க்கவும் உங்கள் மதிப்பெண்ணை மேகக்கணியில் சேமிக்கவும் உள்நுழையவும்.';

  @override
  String get guestHistoryNotice =>
      'இந்தச் சாதனத்தில் தீர்த்த பலகைகள் காட்டப்படுகின்றன. மேகக்கணியில் சேமிக்க உள்நுழையவும்.';

  @override
  String get signInToSync => 'உள்நுழை / கணக்கை உருவாக்கு';

  @override
  String get dragHint =>
      'குறியீடுகளை இலக்கங்களுக்கு இடையேயான இடைவெளிகளில் இழுத்து விடுங்கள், அல்லது இடைவெளியைத் தட்டித் தேர்ந்தெடுங்கள்.';

  @override
  String selectedLanguage(String name) {
    return 'மொழி: $name';
  }
}
