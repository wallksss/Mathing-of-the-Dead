// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get numberDifficultyTitle => 'संख्या कठिनाई';

  @override
  String get numberDifficultyAny => 'कोई भी';

  @override
  String get numberDifficultyVeryHard => 'बहुत कठिन';

  @override
  String get numberDifficultyBrutal => 'अत्यंत कठिन';

  @override
  String get noPlatesForDifficulty =>
      'इस टूल स्तर पर इस संख्या कठिनाई वाली कोई अनसुलझी प्लेट नहीं है। दूसरा संयोजन चुनें।';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'इससे पहले कि ज़ॉम्बी आप तक पहुंचे, उसकी नंबर प्लेट को एक सही समीकरण में बदल दें।';

  @override
  String get developedBy => 'निर्माता';

  @override
  String groupMember(int index, String name) {
    return 'सदस्य $index — $name';
  }

  @override
  String get professorCredit => 'प्रो. Walter Carnielli के Emplake पर आधारित';

  @override
  String get language => 'भाषा';

  @override
  String get languageName => 'हिन्दी';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get firebaseMissingTitle => 'Firebase कॉन्फ़िगर नहीं है';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart बनाने के लिए \"flutterfire configure\" चलाएं और ऐप को पुनः आरंभ करें।';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase से कनेक्ट नहीं हो सका: $error';
  }

  @override
  String get navPlay => 'खेलें';

  @override
  String get navRanking => 'रैंकिंग';

  @override
  String get navHistory => 'कब्रिस्तान';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get navHelp => 'सहायता';

  @override
  String get helpTitle => 'कैसे बचें';

  @override
  String get helpGoalTitle => 'लक्ष्य';

  @override
  String get helpGoalBody =>
      'प्रत्येक ज़ॉम्बी के पास चार अंकों की एक प्लेट होती है। अंकों का क्रम बनाए रखें और सही समीकरण बनाने के लिए ऑपरेटर तथा एक \"=\" जोड़ें। उदाहरण: 8 1 3 1 → √(8 + 1) = 3**1।';

  @override
  String get helpBuildTitle => 'प्लेट लोड करना';

  @override
  String get helpBuildBody =>
      'एमो बेल्ट से ऑपरेटरों को खींचकर अंकों के बीच के खाली स्थानों में (या उनसे पहले/बाद में) रखें, या निशाना लगाने के लिए किसी खाली स्थान पर टैप करें (चमकता कर्सर) और फिर ऑपरेटर बटन दबाएं। प्लेट पर लगे किसी ऑपरेटर को दूसरे स्थान पर ले जाने के लिए खींचें या हटाने के लिए प्लेट से बाहर खींचें (या उस पर टैप करें) — आप सीधे अपने कीबोर्ड से भी टाइप कर सकते हैं। अंकों को कभी जोड़ा नहीं जा सकता: 1 2 का मतलब बारह नहीं है। वरीयता: + और − से पहले × और ÷ आते हैं; √ और ∛ केवल अपने ठीक बाद वाली संख्या पर और ! केवल अपने पहले वाले भाग पर लागू होता है (√9! = (√9)! = 6)। इसे बदलने के लिए कोष्ठकों का उपयोग करें। गैर-पूर्णांक का ! उसके पूर्णांक भाग का उपयोग करता है: (√8)! = 2! = 2।';

  @override
  String get helpKeyboardTitle => 'कीबोर्ड (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = सीधे टाइप करें। ** या ^ घात है, s का अर्थ √, c का अर्थ ∛, | का अर्थ निरपेक्ष मान, [ ] का अर्थ फ्लोर और { } का अर्थ सीलिंग है। अगला अंक टाइप करने से वह बस आगे बढ़ जाता है। ← → कर्सर हिलाते हैं, Backspace हटाता है, Enter फायर करता है और Esc साफ़ करता है।';

  @override
  String get helpLevelsTitle => 'स्तर';

  @override
  String get helpLevelsBody =>
      'आसान स्तर में सभी ऑपरेटर हैं और यही एकमात्र स्तर है जो 5/2 जैसे गैर-पूर्णांक भाग स्वीकार करता है। मध्यम स्तर फ्लोर और सीलिंग को हटाता है, उन्नत स्तर घात और घनमूल को भी हटाता है, और कठिन स्तर में केवल + - × ÷, कोष्ठक और निरपेक्ष मान रहते हैं।';

  @override
  String get helpScoreTitle => 'स्कोर';

  @override
  String get helpScoreBody =>
      'कठिन स्तरों में अधिक अंक मिलते हैं। तेज़ी से उत्तर देने और लगातार सही करने पर बोनस मिलता है। एक संकेत की कीमत प्लेट के अंकों का 75% होती है। आप किसी भी समय प्लेट छोड़ सकते हैं, लेकिन ज़ॉम्बी वहीं से आगे बढ़ता रहेगा जहाँ वह था, और एक बार हल की गई प्लेट उस स्तर में दोबारा नहीं आएगी।';

  @override
  String get close => 'बंद करें';

  @override
  String get chooseBattle => 'अपना युद्ध चुनें';

  @override
  String welcomeBack(String name) {
    return 'वापसी पर स्वागत है, $name!';
  }

  @override
  String get totalScore => 'कुल स्कोर';

  @override
  String get platesSolved => 'हल की गई प्लेटें';

  @override
  String get bestStreak => 'सर्वश्रेष्ठ स्ट्रीक';

  @override
  String get levelEasy => 'आसान';

  @override
  String get levelIntermediate => 'मध्यम';

  @override
  String get levelAdvanced => 'उन्नत';

  @override
  String get levelHard => 'कठिन';

  @override
  String get levelEasyDesc =>
      'फ्लोर, सीलिंग और भिन्नात्मक भाग सहित पूरा शस्त्रागार।';

  @override
  String get levelIntermediateDesc =>
      'मूल, घात और फ़ैक्टोरियल। भाग पूर्णांक होना आवश्यक है।';

  @override
  String get levelAdvancedDesc =>
      'केवल वर्गमूल और फ़ैक्टोरियल। भाग पूर्णांक होना आवश्यक है।';

  @override
  String get levelHardDesc =>
      'केवल चार मूल संक्रियाएं, कोष्ठक और निरपेक्ष मान।';

  @override
  String pointsPerPlate(int points) {
    return 'प्रति प्लेट $points अंक';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लेटें हल हुईं',
      one: '1 प्लेट हल हुई',
      zero: 'अभी तक कोई प्लेट हल नहीं हुई',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'लड़ें';

  @override
  String get loadingGraveyard => 'अनसुलझी प्लेटें खोदी जा रही हैं…';

  @override
  String loadError(String error) {
    return 'आपका डेटा लोड नहीं हो सका: $error';
  }

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get score => 'स्कोर';

  @override
  String streak(int count) {
    return 'स्ट्रीक ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जीवन शेष',
      one: '1 जीवन शेष',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'ज़ेन मोड: ज़ॉम्बी आपका इंतज़ार कर रहा है';

  @override
  String get fire => 'सत्यापित करें (Enter)';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get skip => 'छोड़ें';

  @override
  String get hint => 'संकेत';

  @override
  String get backToLevels => 'स्तरों पर वापस जाएं';

  @override
  String get soundOn => 'ध्वनि चालू करें';

  @override
  String get soundOff => 'ध्वनि बंद करें';

  @override
  String get aimHint =>
      'निशाना लगाने के लिए खाली स्थान पर टैप करें · लोड करने के लिए ऑपरेटर पर टैप करें · हटाने के लिए प्लेट पर ऑपरेटर पर टैप करें';

  @override
  String get verifyTooltip =>
      'जांचें कि दोनों पक्ष बराबर हैं या नहीं और ज़ॉम्बी पर फायर करें (Enter)';

  @override
  String get latexPreview => 'LaTeX पूर्वावलोकन';

  @override
  String get yourEquation => 'आपका समीकरण';

  @override
  String plateLabel(String number) {
    return 'प्लेट $number';
  }

  @override
  String get hintTitle => 'भविष्यवक्ता फुसफुसाता है…';

  @override
  String get hintCost =>
      'संकेत का उपयोग करने से इस प्लेट का इनाम 75% कम हो जाता है।';

  @override
  String get hintThinking => 'भविष्यवक्ता से परामर्श किया जा रहा है…';

  @override
  String get hintNone =>
      'भविष्यवक्ता भी कोई उत्तर नहीं खोज सका। यह वाकई कठिन प्लेटों में से एक हो सकती है — इसे छोड़ने पर विचार करें।';

  @override
  String get showHint => 'दिखाएं';

  @override
  String get cancel => 'रद्द करें';

  @override
  String headshot(int points) {
    return 'हेडशॉट! +$points';
  }

  @override
  String get zombieGotYou => 'ज़ॉम्बी ने आपको पकड़ लिया!';

  @override
  String get youGotIt => 'सही जवाब!';

  @override
  String get nextZombie => 'अगला ज़ॉम्बी';

  @override
  String get possibleSolution => 'एक संभावित हल:';

  @override
  String get noKnownSolution => 'इस प्लेट के लिए कोई हल नहीं मिला।';

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get gameOver => 'खेल समाप्त';

  @override
  String finalScore(int score) {
    return 'इस राउंड का स्कोर: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस राउंड में $count प्लेटें',
      one: 'इस राउंड में 1 प्लेट',
      zero: 'इस राउंड में कोई प्लेट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'फिर से खेलें';

  @override
  String get allSolved => 'आपने इस स्तर की सभी प्लेटें हल कर ली हैं। अद्भुत!';

  @override
  String get skipped => 'प्लेट छोड़ी गई';

  @override
  String saveFailed(String error) {
    return 'आपकी प्रगति सहेजी नहीं जा सकी: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'दोनों पक्ष अलग हैं: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'प्लेट खाली है।';

  @override
  String get errMissingEquals => 'एक \"=\" चिह्न जोड़ें।';

  @override
  String get errMultipleEquals => 'केवल एक \"=\" चिह्न का उपयोग करें।';

  @override
  String get errEmptySide => '\"=\" के दोनों ओर अंक आवश्यक हैं।';

  @override
  String get errMissingOperator => 'दो संख्याओं के बीच कोई ऑपरेटर नहीं है।';

  @override
  String get errUnexpectedToken => 'यह ऑपरेटर गलत स्थान पर है।';

  @override
  String get errMissingOperand => 'एक ऑपरेटर में उसकी संख्या गायब है।';

  @override
  String get errUnclosedBracket => 'यह कोष्ठक कभी बंद नहीं किया गया।';

  @override
  String get errUnmatchedClose =>
      'यह समापन चिह्न कुछ भी बंद नहीं करता (या गलत प्रकार का है)।';

  @override
  String get errOperatorNotAllowed => 'इस स्तर में यह ऑपरेटर अनुमत नहीं है।';

  @override
  String get errDivisionByZero => 'शून्य से भाग।';

  @override
  String get errNonIntegerDivision =>
      'इस स्तर में केवल सटीक (पूर्णांक) भाग की अनुमति है।';

  @override
  String get errNegativeSqrt => 'ऋणात्मक संख्या का वर्गमूल।';

  @override
  String get errFactorialNotInteger =>
      'फ़ैक्टोरियल केवल पूर्ण संख्याओं के साथ काम करता है।';

  @override
  String get errFactorialNegative => 'ऋणात्मक संख्या का फ़ैक्टोरियल।';

  @override
  String get errFactorialTooLarge => 'वह फ़ैक्टोरियल बहुत बड़ा है।';

  @override
  String get errPowerUndefined => 'यह घात अपरिभाषित है।';

  @override
  String get errOutOfRange => 'परिणाम बहुत बड़ा या बहुत छोटा है।';

  @override
  String get opPlus => 'जोड़';

  @override
  String get opMinus => 'घटाव या ऋण चिह्न';

  @override
  String get opTimes => 'गुणा';

  @override
  String get opDivide => 'भाग';

  @override
  String get opLparen => 'खुला कोष्ठक';

  @override
  String get opRparen => 'बंद कोष्ठक';

  @override
  String get opPower => 'घात (**)';

  @override
  String get opSqrt => 'वर्गमूल';

  @override
  String get opCbrt => 'घनमूल';

  @override
  String get opFactorial => 'फ़ैक्टोरियल';

  @override
  String get opAbs => 'निरपेक्ष मान';

  @override
  String get opFloor => 'फ्लोर';

  @override
  String get opCeil => 'सीलिंग';

  @override
  String get opEquals => 'बराबर चिह्न';

  @override
  String get rankingTitle => 'उत्तरजीवियों का हॉल';

  @override
  String get rankingEmpty => 'अभी तक कोई उत्तरजीवी नहीं। पहले बनें!';

  @override
  String get you => 'आप';

  @override
  String pointsShort(int points) {
    return '$points अंक';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्लेटें',
      one: '1 प्लेट',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'हल की गई प्लेटों का कब्रिस्तान';

  @override
  String get historyEmpty =>
      'अभी तक कोई प्लेट हल नहीं हुई। झुंड इंतज़ार कर रहा है।';

  @override
  String get allLevels => 'सभी';

  @override
  String get withHint => 'संकेत के साथ';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get appearance => 'दिखावट';

  @override
  String get themeMode => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeDark => 'गहरा';

  @override
  String get themePresets => 'तैयार थीम';

  @override
  String get presetClassic => 'क्लासिक';

  @override
  String get presetToxic => 'विषैला';

  @override
  String get presetBloodMoon => 'ब्लड मून';

  @override
  String get presetMidnight => 'मध्यरात्रि';

  @override
  String get presetFog => 'कब्रिस्तान का कोहरा';

  @override
  String get presetPumpkin => 'कद्दू';

  @override
  String get seedColor => 'मुख्य रंग';

  @override
  String get customColor => 'कस्टम रंग';

  @override
  String get hue => 'रंगत';

  @override
  String get saturation => 'संतृप्ति';

  @override
  String get fontFamily => 'फ़ॉन्ट';

  @override
  String get fontSize => 'फ़ॉन्ट आकार';

  @override
  String get fontPreview => 'तेज़ ज़ॉम्बी 8 1 3 1 को हल करता है।';

  @override
  String get game => 'खेल';

  @override
  String get soundEffects => 'ध्वनि प्रभाव';

  @override
  String get soundEffectsDesc =>
      'डिफ़ॉल्ट रूप से बंद। गोलियां, कराहें और घंटियां।';

  @override
  String get zombieSpeed => 'ज़ॉम्बी की गति';

  @override
  String get speedOff => 'ज़ेन';

  @override
  String get speedSlow => 'धीमी';

  @override
  String get speedNormal => 'सामान्य';

  @override
  String get speedFast => 'तेज़';

  @override
  String get account => 'खाता';

  @override
  String signedInAs(String email) {
    return '$email के रूप में साइन इन';
  }

  @override
  String get nickname => 'रैंकिंग में दिखाया जाने वाला उपनाम';

  @override
  String get save => 'सहेजें';

  @override
  String get nicknameSaved => 'उपनाम सहेजा गया';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get resetSettings => 'डिफ़ॉल्ट सेटिंग्स बहाल करें';

  @override
  String get anonymousSurvivor => 'अनाम उत्तरजीवी';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get signInSubtitle => 'अपने ई-मेल से साइन इन करें या नया खाता बनाएं।';

  @override
  String get emailLabel => 'ई-मेल';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्ड की पुष्टि करें';

  @override
  String get signInWithGoogle => 'Google के साथ जारी रखें';

  @override
  String get continueAsGuest => 'साइन इन किए बिना खेलें';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get resetPasswordSent => 'पासवर्ड रीसेट ई-मेल भेज दिया गया है।';

  @override
  String get authInvalidEmail => 'एक मान्य ई-मेल पता दर्ज करें।';

  @override
  String get authWeakPassword => 'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए।';

  @override
  String get authPasswordsMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String authErrorGeneric(String error) {
    return 'प्रमाणीकरण विफल रहा: $error';
  }

  @override
  String get orDivider => 'या';

  @override
  String get accountTooltip => 'खाता';

  @override
  String get guestModeTitle => 'अतिथि मोड';

  @override
  String get guestModeDesc =>
      'आपकी प्रगति इस डिवाइस पर सहेजी गई है। क्लाउड से सिंक करने और रैंकिंग में शामिल होने के लिए साइन इन करें।';

  @override
  String get guestRankingNotice =>
      'वैश्विक रैंकिंग देखने और अपना स्कोर क्लाउड में सहेजने के लिए साइन इन करें।';

  @override
  String get guestHistoryNotice =>
      'इस डिवाइस पर हल की गई प्लेटें दिखाई जा रही हैं। क्लाउड में सहेजने के लिए साइन इन करें।';

  @override
  String get signInToSync => 'साइन इन करें / खाता बनाएं';

  @override
  String get dragHint =>
      'ऑपरेटरों को अंकों के बीच के खाली स्थानों में खींचें, या किसी स्थान पर टैप करके चुनें।';

  @override
  String selectedLanguage(String name) {
    return 'भाषा: $name';
  }
}
