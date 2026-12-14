// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get numberDifficultyTitle => 'সংখ্যার কঠিনতা';

  @override
  String get numberDifficultyAny => 'যেকোনো';

  @override
  String get numberDifficultyVeryHard => 'খুব কঠিন';

  @override
  String get numberDifficultyBrutal => 'অত্যন্ত কঠিন';

  @override
  String get noPlatesForDifficulty =>
      'এই টুল স্তরে এই সংখ্যা কঠিনতার কোনো অসমাধান প্লেট নেই। অন্য সমন্বয় বেছে নিন।';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'প্রতিটি জোম্বির নম্বর প্লেট তোমার কাছে পৌঁছানোর আগেই সঠিক সমীকরণে পরিণত করো।';

  @override
  String get developedBy => 'উন্নয়নে';

  @override
  String groupMember(int index, String name) {
    return 'সদস্য $index — $name';
  }

  @override
  String get professorCredit => 'প্রফেসর Walter Carnielli-এর Emplake অবলম্বনে';

  @override
  String get language => 'ভাষা';

  @override
  String get languageName => 'বাংলা';

  @override
  String get createAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get firebaseMissingTitle => 'Firebase কনফিগার করা নেই';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart তৈরি করতে \"flutterfire configure\" চালান এবং অ্যাপটি পুনরায় চালু করুন।';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase-এ সংযোগ করা যায়নি: $error';
  }

  @override
  String get navPlay => 'খেলুন';

  @override
  String get navRanking => 'র‍্যাঙ্কিং';

  @override
  String get navHistory => 'কবরস্থান';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get navHelp => 'সহায়তা';

  @override
  String get helpTitle => 'কীভাবে টিকে থাকবেন';

  @override
  String get helpGoalTitle => 'লক্ষ্য';

  @override
  String get helpGoalBody =>
      'প্রতিটি জোম্বি চারটি অঙ্কের একটি প্লেট বহন করে। অঙ্কগুলোর ক্রম ঠিক রেখে অপারেটর ও একটি \"=\" যোগ করে সঠিক সমীকরণ তৈরি করুন। উদাহরণ: 8 1 3 1 → √(8 + 1) = 3**1।';

  @override
  String get helpBuildTitle => 'প্লেট লোড করা';

  @override
  String get helpBuildBody =>
      'অ্যামো বেল্ট থেকে অপারেটর টেনে এনে অঙ্কগুলোর মাঝের ফাঁকা স্থানে (অথবা আগে/পরে) ছাড়ুন, অথবা একটি ফাঁকা স্থানে ট্যাপ করে লক্ষ্য নির্ধারণ করুন (উজ্জ্বল কার্সার) এবং একটি অপারেটর বোতামে ট্যাপ করুন। প্লেটের কোনো অপারেটর অন্য ফাঁকা স্থানে নিতে টেনে সরান অথবা সরাতে প্লেটের বাইরে টেনে আনুন (বা তাতে ট্যাপ করুন) — সরাসরি কীবোর্ডেও টাইপ করতে পারেন। অঙ্কগুলো কখনো জোড়া দেওয়া যাবে না: 1 2 মানে বারো নয়। অগ্রাধিকার: + ও − এর আগে × ও ÷ আসে; √ ও ∛ কেবল ঠিক পরের সংখ্যার ওপর এবং ! কেবল ঠিক আগের অংশের ওপর প্রযোজ্য (√9! = (√9)! = 6)। এটি বদলাতে বন্ধনী ব্যবহার করুন। পূর্ণসংখ্যা নয় এমন সংখ্যার ! তার পূর্ণ অংশ ব্যবহার করে: (√8)! = 2! = 2।';

  @override
  String get helpKeyboardTitle => 'কীবোর্ড (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'সরাসরি + - * / ( ) ! = টাইপ করুন। ** বা ^ হলো ঘাত, s হলো √, c হলো ∛, | হলো পরম মান, [ ] হলো ফ্লোর এবং { } হলো সিলিং। পরের অঙ্ক টাইপ করলে শুধু সেটি পেরিয়ে যাবে। ← → কার্সার সরায়, Backspace মুছে ফেলে, Enter গুলি করে এবং Esc পরিষ্কার করে।';

  @override
  String get helpLevelsTitle => 'লেভেল';

  @override
  String get helpLevelsBody =>
      'সহজ লেভেলে সব অপারেটর আছে এবং এটিই একমাত্র লেভেল যা 5/2-এর মতো অপূর্ণসংখ্যা ভাগ গ্রহণ করে। মাঝারি লেভেলে ফ্লোর ও সিলিং বাদ যায়, উন্নত লেভেলে ঘাত ও ঘনমূলও বাদ যায় এবং কঠিন লেভেলে কেবল + - × ÷, বন্ধনী ও পরম মান থাকে।';

  @override
  String get helpScoreTitle => 'স্কোর';

  @override
  String get helpScoreBody =>
      'কঠিন লেভেলে বেশি পয়েন্ট পাওয়া যায়। দ্রুত উত্তর দিলে ও ধারা বজায় রাখলে বোনাস মেলে। একটি ইঙ্গিতের জন্য প্লেটের পয়েন্টের 75% খরচ হয়। আপনি যেকোনো সময় প্লেট এড়িয়ে যেতে পারেন, তবে জোম্বি যেখান থেকে আসছিল সেখান থেকেই এগিয়ে আসবে এবং সমাধান করা প্লেট ওই লেভেলে আর আসবে না।';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get chooseBattle => 'আপনার যুদ্ধ বেছে নিন';

  @override
  String welcomeBack(String name) {
    return 'স্বাগতম, $name!';
  }

  @override
  String get totalScore => 'মোট স্কোর';

  @override
  String get platesSolved => 'সমাধান করা প্লেট';

  @override
  String get bestStreak => 'সেরা ধারা';

  @override
  String get levelEasy => 'সহজ';

  @override
  String get levelIntermediate => 'মাঝারি';

  @override
  String get levelAdvanced => 'উন্নত';

  @override
  String get levelHard => 'কঠিন';

  @override
  String get levelEasyDesc =>
      'সম্পূর্ণ অস্ত্রাগার, ফ্লোর, সিলিং ও ভগ্নাংশ ভাগসহ।';

  @override
  String get levelIntermediateDesc =>
      'মূল, ঘাত ও ফ্যাক্টোরিয়াল। ভাগ অবশ্যই নিঃশেষে বিভাজ্য হতে হবে।';

  @override
  String get levelAdvancedDesc =>
      'কেবল বর্গমূল ও ফ্যাক্টোরিয়াল। ভাগ অবশ্যই নিঃশেষে বিভাজ্য হতে হবে।';

  @override
  String get levelHardDesc => 'শুধু চারটি মৌলিক প্রক্রিয়া, বন্ধনী ও পরম মান।';

  @override
  String pointsPerPlate(int points) {
    return 'প্রতি প্লেটে $points পয়েন্ট';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্লেট সমাধান হয়েছে',
      one: '১টি প্লেট সমাধান হয়েছে',
      zero: 'এখনো কোনো প্লেট সমাধান হয়নি',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'লড়াই শুরু';

  @override
  String get loadingGraveyard => 'অসমাধিত প্লেট খুঁড়ে তোলা হচ্ছে…';

  @override
  String loadError(String error) {
    return 'আপনার ডেটা লোড করা যায়নি: $error';
  }

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get score => 'স্কোর';

  @override
  String streak(int count) {
    return 'ধারা ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি জীবন বাকি',
      one: '১টি জীবন বাকি',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'জেন মোড: জোম্বি আপনার জন্য অপেক্ষা করছে';

  @override
  String get fire => 'যাচাই করুন (Enter)';

  @override
  String get clear => 'পরিষ্কার';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get hint => 'ইঙ্গিত';

  @override
  String get backToLevels => 'লেভেলে ফিরুন';

  @override
  String get soundOn => 'শব্দ চালু করুন';

  @override
  String get soundOff => 'শব্দ বন্ধ করুন';

  @override
  String get aimHint =>
      'লক্ষ্য করতে ফাঁকা স্থানে ট্যাপ করুন · বসাতে অপারেটরে ট্যাপ করুন · সরাতে প্লেটের অপারেটরে ট্যাপ করুন';

  @override
  String get verifyTooltip =>
      'দুই পাশ সমান কি না যাচাই করে জোম্বিকে গুলি করুন (Enter)';

  @override
  String get latexPreview => 'LaTeX প্রিভিউ';

  @override
  String get yourEquation => 'আপনার সমীকরণ';

  @override
  String plateLabel(String number) {
    return 'প্লেট $number';
  }

  @override
  String get hintTitle => 'দৈববাণী ফিসফিস করে বলছে…';

  @override
  String get hintCost =>
      'ইঙ্গিত ব্যবহার করলে এই প্লেটের পুরস্কার 75% কমে যাবে।';

  @override
  String get hintThinking => 'দৈববাণীর পরামর্শ নেওয়া হচ্ছে…';

  @override
  String get hintNone =>
      'দৈববাণীও কোনো উত্তর খুঁজে পায়নি। এটি খুব কঠিন প্লেটগুলোর একটি হতে পারে — এড়িয়ে যাওয়ার কথা ভাবুন।';

  @override
  String get showHint => 'দেখান';

  @override
  String get cancel => 'বাতিল';

  @override
  String headshot(int points) {
    return 'হেডশট! +$points';
  }

  @override
  String get zombieGotYou => 'জোম্বি আপনাকে ধরে ফেলেছে!';

  @override
  String get youGotIt => 'সঠিক হয়েছে!';

  @override
  String get nextZombie => 'পরবর্তী জোম্বি';

  @override
  String get possibleSolution => 'একটি সম্ভাব্য সমাধান:';

  @override
  String get noKnownSolution => 'এই প্লেটের জন্য কোনো সমাধান পাওয়া যায়নি।';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get gameOver => 'খেলা শেষ';

  @override
  String finalScore(int score) {
    return 'এই পর্বের স্কোর: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এই পর্বে $countটি প্লেট',
      one: 'এই পর্বে ১টি প্লেট',
      zero: 'এই পর্বে কোনো প্লেট নয়',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'আবার খেলুন';

  @override
  String get allSolved => 'আপনি এই লেভেলের সব প্লেট সমাধান করেছেন। কিংবদন্তি!';

  @override
  String get skipped => 'প্লেট এড়িয়ে যাওয়া হয়েছে';

  @override
  String saveFailed(String error) {
    return 'আপনার অগ্রগতি সংরক্ষণ করা যায়নি: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'দুই পাশ ভিন্ন: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'প্লেটটি খালি।';

  @override
  String get errMissingEquals => 'একটি \"=\" চিহ্ন যোগ করুন।';

  @override
  String get errMultipleEquals => 'কেবল একটি \"=\" চিহ্ন ব্যবহার করুন।';

  @override
  String get errEmptySide => '\"=\"-এর উভয় পাশে অঙ্ক থাকা প্রয়োজন।';

  @override
  String get errMissingOperator => 'মাঝে অপারেটর ছাড়া দুটি সংখ্যা।';

  @override
  String get errUnexpectedToken => 'এই অপারেটরটি ভুল জায়গায় রয়েছে।';

  @override
  String get errMissingOperand => 'একটি অপারেটরের সংখ্যা নেই।';

  @override
  String get errUnclosedBracket => 'এই বন্ধনীটি কখনো বন্ধ করা হয়নি।';

  @override
  String get errUnmatchedClose =>
      'এই সমাপ্তি চিহ্নটি কিছু বন্ধ করে না (বা ভুল ধরন)।';

  @override
  String get errOperatorNotAllowed => 'এই লেভেলে এই অপারেটরটি অনুমোদিত নয়।';

  @override
  String get errDivisionByZero => 'শূন্য দিয়ে ভাগ করা যায় না।';

  @override
  String get errNonIntegerDivision =>
      'এই লেভেলে কেবল নিঃশেষে বিভাজ্য (পূর্ণসংখ্যা) ভাগ অনুমোদিত।';

  @override
  String get errNegativeSqrt => 'ঋণাত্মক সংখ্যার বর্গমূল।';

  @override
  String get errFactorialNotInteger =>
      'ফ্যাক্টোরিয়াল কেবল পূর্ণসংখ্যার ক্ষেত্রে কাজ করে।';

  @override
  String get errFactorialNegative => 'ঋণাত্মক সংখ্যার ফ্যাক্টোরিয়াল।';

  @override
  String get errFactorialTooLarge => 'এই ফ্যাক্টোরিয়ালটি অনেক বড়।';

  @override
  String get errPowerUndefined => 'এই ঘাতটি অসংজ্ঞায়িত।';

  @override
  String get errOutOfRange => 'ফলাফলটি অনেক বড় বা অনেক ছোট।';

  @override
  String get opPlus => 'যোগ';

  @override
  String get opMinus => 'বিয়োগ বা ঋণাত্মক চিহ্ন';

  @override
  String get opTimes => 'গুণ';

  @override
  String get opDivide => 'ভাগ';

  @override
  String get opLparen => 'শুরুর বন্ধনী';

  @override
  String get opRparen => 'শেষের বন্ধনী';

  @override
  String get opPower => 'ঘাত (**)';

  @override
  String get opSqrt => 'বর্গমূল';

  @override
  String get opCbrt => 'ঘনমূল';

  @override
  String get opFactorial => 'ফ্যাক্টোরিয়াল';

  @override
  String get opAbs => 'পরম মান';

  @override
  String get opFloor => 'ফ্লোর';

  @override
  String get opCeil => 'সিলিং';

  @override
  String get opEquals => 'সমান চিহ্ন';

  @override
  String get rankingTitle => 'টিকে থাকাদের হল';

  @override
  String get rankingEmpty => 'এখনো কেউ টিকে নেই। প্রথম হোন!';

  @override
  String get you => 'আপনি';

  @override
  String pointsShort(int points) {
    return '$points পয়েন্ট';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্লেট',
      one: '১টি প্লেট',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'সমাধান করা প্লেটের কবরস্থান';

  @override
  String get historyEmpty => 'এখনো কোনো প্লেট সমাধান হয়নি। দল অপেক্ষা করছে।';

  @override
  String get allLevels => 'সব';

  @override
  String get withHint => 'ইঙ্গিতসহ';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get appearance => 'চেহারা';

  @override
  String get themeMode => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get themePresets => 'প্রস্তুত থিম';

  @override
  String get presetClassic => 'ক্লাসিক';

  @override
  String get presetToxic => 'বিষাক্ত';

  @override
  String get presetBloodMoon => 'রক্তচাঁদ';

  @override
  String get presetMidnight => 'মধ্যরাত';

  @override
  String get presetFog => 'কবরস্থানের কুয়াশা';

  @override
  String get presetPumpkin => 'কুমড়া';

  @override
  String get seedColor => 'মূল রঙ';

  @override
  String get customColor => 'কাস্টম রঙ';

  @override
  String get hue => 'রঙের আভা';

  @override
  String get saturation => 'সম্পৃক্তি';

  @override
  String get fontFamily => 'ফন্ট';

  @override
  String get fontSize => 'ফন্টের আকার';

  @override
  String get fontPreview => 'দ্রুতগতির জোম্বি 8 1 3 1 সমাধান করে।';

  @override
  String get game => 'খেলা';

  @override
  String get soundEffects => 'শব্দের প্রভাব';

  @override
  String get soundEffectsDesc =>
      'ডিফল্টভাবে বন্ধ। গুলি, গোঙানি এবং ঘণ্টাধ্বনি।';

  @override
  String get zombieSpeed => 'জোম্বির গতি';

  @override
  String get speedOff => 'জেন';

  @override
  String get speedSlow => 'ধীর';

  @override
  String get speedNormal => 'স্বাভাবিক';

  @override
  String get speedFast => 'দ্রুত';

  @override
  String get account => 'অ্যাকাউন্ট';

  @override
  String signedInAs(String email) {
    return '$email হিসেবে সাইন ইন করা আছে';
  }

  @override
  String get nickname => 'র‍্যাঙ্কিংয়ে প্রদর্শিত ডাকনাম';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get nicknameSaved => 'ডাকনাম সংরক্ষিত হয়েছে';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get resetSettings => 'ডিফল্ট সেটিংস পুনরুদ্ধার করুন';

  @override
  String get anonymousSurvivor => 'অজ্ঞাত টিকে থাকা ব্যক্তি';

  @override
  String get signIn => 'সাইন ইন';

  @override
  String get signInSubtitle =>
      'আপনার ইমেইল দিয়ে সাইন ইন করুন বা নতুন অ্যাকাউন্ট তৈরি করুন।';

  @override
  String get emailLabel => 'ইমেইল';

  @override
  String get passwordLabel => 'পাসওয়ার্ড';

  @override
  String get confirmPasswordLabel => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get signInWithGoogle => 'Google দিয়ে চালিয়ে যান';

  @override
  String get continueAsGuest => 'সাইন ইন না করেই খেলুন';

  @override
  String get forgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get resetPasswordSent => 'পাসওয়ার্ড রিসেট ইমেইল পাঠানো হয়েছে।';

  @override
  String get authInvalidEmail => 'একটি বৈধ ইমেইল ঠিকানা লিখুন।';

  @override
  String get authWeakPassword => 'পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে।';

  @override
  String get authPasswordsMismatch => 'পাসওয়ার্ড দুটি মেলেনি।';

  @override
  String authErrorGeneric(String error) {
    return 'প্রমাণীকরণ ব্যর্থ হয়েছে: $error';
  }

  @override
  String get orDivider => 'অথবা';

  @override
  String get accountTooltip => 'অ্যাকাউন্ট';

  @override
  String get guestModeTitle => 'অতিথি মোড';

  @override
  String get guestModeDesc =>
      'আপনার অগ্রগতি এই ডিভাইসে সংরক্ষিত আছে। ক্লাউডে সিঙ্ক করতে ও র‍্যাঙ্কিংয়ে যোগ দিতে সাইন ইন করুন।';

  @override
  String get guestRankingNotice =>
      'বৈশ্বিক র‍্যাঙ্কিং দেখতে এবং ক্লাউডে স্কোর সংরক্ষণ করতে সাইন ইন করুন।';

  @override
  String get guestHistoryNotice =>
      'এই ডিভাইসে সমাধান করা প্লেট দেখানো হচ্ছে। ক্লাউডে সংরক্ষণ করতে সাইন ইন করুন।';

  @override
  String get signInToSync => 'সাইন ইন / অ্যাকাউন্ট তৈরি';

  @override
  String get dragHint =>
      'অঙ্কগুলোর মাঝের ফাঁকা স্থানে অপারেটর টেনে আনুন, অথবা ফাঁকা স্থানে ট্যাপ করে বেছে নিন।';

  @override
  String selectedLanguage(String name) {
    return 'ভাষা: $name';
  }
}
