// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get numberDifficultyTitle => 'സംഖ്യയുടെ കഠിനത';

  @override
  String get numberDifficultyAny => 'ഏതും';

  @override
  String get numberDifficultyVeryHard => 'വളരെ കഠിനം';

  @override
  String get numberDifficultyBrutal => 'അതീവ കഠിനം';

  @override
  String get noPlatesForDifficulty =>
      'ഈ ഉപകരണ നിലയിൽ ഈ സംഖ്യാ കഠിനതയുള്ള പരിഹരിക്കാത്ത പ്ലേറ്റുകളില്ല. മറ്റൊരു സംയോജനം തിരഞ്ഞെടുക്കുക.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'ഓരോ സോംബിയും നിങ്ങളുടെ അടുത്തെത്തുന്നതിനു മുൻപ് അതിന്റെ നമ്പർ പ്ലേറ്റ് ഒരു ശരിയായ സമവാക്യമാക്കുക.';

  @override
  String get developedBy => 'വികസിപ്പിച്ചത്';

  @override
  String groupMember(int index, String name) {
    return 'അംഗം $index — $name';
  }

  @override
  String get professorCredit =>
      'പ്രൊഫ. വാൾട്ടർ കാർണിയേലിയുടെ Emplake-നെ ആസ്പദമാക്കി';

  @override
  String get language => 'ഭാഷ';

  @override
  String get languageName => 'മലയാളം';

  @override
  String get createAccount => 'അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get firebaseMissingTitle => 'Firebase കോൺഫിഗർ ചെയ്തിട്ടില്ല';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart സൃഷ്ടിക്കാൻ \"flutterfire configure\" പ്രവർത്തിപ്പിച്ച് ആപ്പ് പുനരാരംഭിക്കുക.';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase-ലേക്ക് കണക്റ്റ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String get navPlay => 'കളിക്കുക';

  @override
  String get navRanking => 'റാങ്കിംഗ്';

  @override
  String get navHistory => 'ശ്മശാനം';

  @override
  String get navSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get navHelp => 'സഹായം';

  @override
  String get helpTitle => 'എങ്ങനെ അതിജീവിക്കാം';

  @override
  String get helpGoalTitle => 'ലക്ഷ്യം';

  @override
  String get helpGoalBody =>
      'ഓരോ സോംബിയുടെയും പ്ലേറ്റിൽ നാല് അക്കങ്ങളുണ്ട്. അക്കങ്ങളുടെ ക്രമം മാറ്റാതെ ഓപ്പറേറ്ററുകളും ഒരു \"=\" ചിഹ്നവും ചേർത്ത് ശരിയായ സമവാക്യം ഉണ്ടാക്കുക. ഉദാഹരണം: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'പ്ലേറ്റിൽ നിറയ്ക്കൽ';

  @override
  String get helpBuildBody =>
      'ആമോ ബെൽറ്റിൽ നിന്ന് ഓപ്പറേറ്ററുകൾ അക്കങ്ങൾക്കിടയിലുള്ള ഇടങ്ങളിലേക്ക് (അല്ലെങ്കിൽ മുമ്പും ശേഷവും) വലിച്ചിടുക, അല്ലെങ്കിൽ ഒരു ഇടത്തിൽ ടാപ്പ് ചെയ്ത് ലക്ഷ്യം വയ്ക്കുക (തിളങ്ങുന്ന കഴ്സർ) തുടർന്ന് ഒരു ഓപ്പറേറ്റർ ബട്ടൺ ടാപ്പ് ചെയ്യുക. പ്ലേറ്റിലുള്ള ഒരു ഓപ്പറേറ്റർ മറ്റൊരു ഇടത്തേക്ക് വലിച്ചുനീക്കാനോ പ്ലേറ്റിന് പുറത്തേക്ക് വലിച്ചോ ടാപ്പ് ചെയ്തോ നീക്കംചെയ്യാനോ കഴിയും — കീബോർഡ് വഴി നേരിട്ടും ടൈപ്പ് ചെയ്യാം. അക്കങ്ങൾ ഒരിക്കലും ഒന്നിപ്പിക്കാൻ കഴിയില്ല: 1 2 എന്നത് പന്ത്രണ്ടല്ല. മുൻഗണന: × ഉം ÷ ഉം + നും − നും മുമ്പ് വരുന്നു; √ ഉം ∛ ഉം തൊട്ടുപിന്നിലുള്ള സംഖ്യയ്ക്കും ! തൊട്ടുമുമ്പുള്ളതിനും മാത്രമേ ബാധകമാകൂ (√9! = (√9)! = 6). ക്രമം മാറ്റാൻ ബ്രാക്കറ്റുകൾ ഉപയോഗിക്കുക. പൂർണ്ണസംഖ്യയല്ലാത്തതിന്റെ ! അതിന്റെ പൂർണ്ണസംഖ്യാ ഭാഗം ഉപയോഗിക്കുന്നു: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'കീബോർഡ് (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = നേരിട്ട് ടൈപ്പ് ചെയ്യുക. ** അല്ലെങ്കിൽ ^ ഘാതം, s എന്നത് √, c എന്നത് ∛, | കേവലമൂല്യം, [ ] ഫ്ലോർ, { } സീലിംഗ് എന്നിവയാണ്. അടുത്ത അക്കം ടൈപ്പ് ചെയ്യുമ്പോൾ അത് മറികടക്കും. ← → കഴ്സർ നീക്കുന്നു, Backspace മായ്ക്കുന്നു, Enter വെടിവയ്ക്കുന്നു, Esc എല്ലാം മായ്ക്കുന്നു.';

  @override
  String get helpLevelsTitle => 'ലെവലുകൾ';

  @override
  String get helpLevelsBody =>
      'എളുപ്പത്തിൽ എല്ലാ ഓപ്പറേറ്ററുകളുമുണ്ട്, കൂടാതെ 5/2 പോലുള്ള പൂർണ്ണസംഖ്യയല്ലാത്ത ഹരണങ്ങൾ അനുവദിക്കുന്ന ഏക ലെവലും ഇതാണ്. ഇടത്തരം ഫ്ലോറും സീലിംഗും ഒഴിവാക്കുന്നു, വിപുലത്തിൽ ഘാതവും ഘനമൂലവും കൂടി ഒഴിവാകുന്നു, കഠിനത്തിൽ + - × ÷, ബ്രാക്കറ്റുകൾ, കേവലമൂല്യം എന്നിവ മാത്രമേയുള്ളൂ.';

  @override
  String get helpScoreTitle => 'സ്കോർ';

  @override
  String get helpScoreBody =>
      'കഠിനമായ ലെവലുകൾക്ക് കൂടുതൽ പോയിന്റ് ലഭിക്കും. വേഗത്തിൽ ഉത്തരം നൽകുകയും തുടർച്ച (സ്ട്രീക്ക്) നിലനിർത്തുകയും ചെയ്താൽ ബോണസ് ലഭിക്കും. ഒരു സൂചനയ്ക്ക് പ്ലേറ്റിന്റെ 75% പോയിന്റ് ചെലവാകും. നിങ്ങൾക്ക് എപ്പോൾ വേണമെങ്കിലും ഒരു പ്ലേറ്റ് ഒഴിവാക്കാം, പക്ഷേ സോംബി നിന്ന സ്ഥലത്തുനിന്ന് തന്നെ തുടരും; ഒരിക്കൽ പരിഹരിച്ച പ്ലേറ്റ് ആ ലെവലിൽ വീണ്ടും വരില്ല.';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get chooseBattle => 'നിങ്ങളുടെ പോരാട്ടം തിരഞ്ഞെടുക്കുക';

  @override
  String welcomeBack(String name) {
    return 'വീണ്ടും സ്വാഗതം, $name!';
  }

  @override
  String get totalScore => 'ആകെ സ്കോർ';

  @override
  String get platesSolved => 'പരിഹരിച്ച പ്ലേറ്റുകൾ';

  @override
  String get bestStreak => 'മികച്ച തുടർച്ച';

  @override
  String get levelEasy => 'എളുപ്പം';

  @override
  String get levelIntermediate => 'ഇടത്തരം';

  @override
  String get levelAdvanced => 'വിപുലം';

  @override
  String get levelHard => 'കഠിനം';

  @override
  String get levelEasyDesc =>
      'ഫ്ലോർ, സീലിംഗ്, ഭിന്നസംഖ്യാ ഹരണം എന്നിവ ഉൾപ്പെടെയുള്ള മുഴുവൻ ആയുധശേഖരം.';

  @override
  String get levelIntermediateDesc =>
      'മൂലങ്ങൾ, ഘാതങ്ങൾ, ഫാക്ടോറിയലുകൾ. ഹരണങ്ങൾ കൃത്യമായിരിക്കണം.';

  @override
  String get levelAdvancedDesc =>
      'വർഗ്ഗമൂലവും ഫാക്ടോറിയലും മാത്രം. ഹരണങ്ങൾ കൃത്യമായിരിക്കണം.';

  @override
  String get levelHardDesc =>
      'നാല് അടിസ്ഥാന ക്രിയകൾ, ബ്രാക്കറ്റുകൾ, കേവലമൂല്യം എന്നിവ മാത്രം.';

  @override
  String pointsPerPlate(int points) {
    return 'ഓരോ പ്ലേറ്റിനും $points pts';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്ലേറ്റുകൾ പരിഹരിച്ചു',
      one: '1 പ്ലേറ്റ് പരിഹരിച്ചു',
      zero: 'ഇതുവരെ പ്ലേറ്റുകളൊന്നും പരിഹരിച്ചിട്ടില്ല',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'പോരാടുക';

  @override
  String get loadingGraveyard => 'പരിഹരിക്കാത്ത പ്ലേറ്റുകൾ കുഴിച്ചെടുക്കുന്നു…';

  @override
  String loadError(String error) {
    return 'നിങ്ങളുടെ ഡാറ്റ ലോഡ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get score => 'സ്കോർ';

  @override
  String streak(int count) {
    return 'തുടർച്ച ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ജീവൻ ബാക്കി',
      one: '1 ജീവൻ ബാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'സെൻ മോഡ്: സോംബി നിങ്ങൾക്കായി കാത്തിരിക്കുന്നു';

  @override
  String get fire => 'പരിശോധിക്കുക (Enter)';

  @override
  String get clear => 'മായ്ക്കുക';

  @override
  String get skip => 'ഒഴിവാക്കുക';

  @override
  String get hint => 'സൂചന';

  @override
  String get backToLevels => 'ലെവലുകളിലേക്ക് മടങ്ങുക';

  @override
  String get soundOn => 'ശബ്ദം ഓണാക്കുക';

  @override
  String get soundOff => 'ശബ്ദം ഓഫാക്കുക';

  @override
  String get aimHint =>
      'ലക്ഷ്യം വയ്ക്കാൻ ഇടത്തിൽ ടാപ്പ് ചെയ്യുക · ഇടാൻ ഓപ്പറേറ്റർ ടാപ്പ് ചെയ്യുക · നീക്കംചെയ്യാൻ പ്ലേറ്റിലെ ഓപ്പറേറ്റർ ടാപ്പ് ചെയ്യുക';

  @override
  String get verifyTooltip =>
      'രണ്ടു വശങ്ങളും തുല്യമാണോ എന്ന് പരിശോധിച്ച് സോംബിയെ വെടിവയ്ക്കുക (Enter)';

  @override
  String get latexPreview => 'LaTeX പ്രിവ്യൂ';

  @override
  String get yourEquation => 'നിങ്ങളുടെ സമവാക്യം';

  @override
  String plateLabel(String number) {
    return 'പ്ലേറ്റ് $number';
  }

  @override
  String get hintTitle => 'ദൈവവാണി മന്ത്രിക്കുന്നു…';

  @override
  String get hintCost => 'സൂചന ഉപയോഗിച്ചാൽ ഈ പ്ലേറ്റിന്റെ പ്രതിഫലം 75% കുറയും.';

  @override
  String get hintThinking => 'ദൈവവാണിയോട് ആരായുന്നു…';

  @override
  String get hintNone =>
      'ദൈവവാണിക്കുപോലും ഉത്തരം കണ്ടെത്താനായില്ല. ഇത് വളരെ കഠിനമായ പ്ലേറ്റുകളിൽ ഒന്നായിരിക്കാം — ഒഴിവാക്കാൻ ആലോചിക്കുക.';

  @override
  String get showHint => 'വെളിപ്പെടുത്തുക';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String headshot(int points) {
    return 'ഹെഡ്ഷോട്ട്! +$points';
  }

  @override
  String get zombieGotYou => 'സോംബി നിങ്ങളെ പിടിച്ചു!';

  @override
  String get youGotIt => 'ശരിയുത്തരം!';

  @override
  String get nextZombie => 'അടുത്ത സോംബി';

  @override
  String get possibleSolution => 'സാധ്യമായ ഒരു പരിഹാരം:';

  @override
  String get noKnownSolution => 'ഈ പ്ലേറ്റിന് പരിഹാരമൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get continueLabel => 'തുടരുക';

  @override
  String get gameOver => 'കളി കഴിഞ്ഞു';

  @override
  String finalScore(int score) {
    return 'ഈ റണ്ണിലെ സ്കോർ: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഈ റണ്ണിൽ $count പ്ലേറ്റുകൾ',
      one: 'ഈ റണ്ണിൽ 1 പ്ലേറ്റ്',
      zero: 'ഈ റണ്ണിൽ പ്ലേറ്റുകളൊന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'വീണ്ടും കളിക്കുക';

  @override
  String get allSolved =>
      'ഈ ലെവലിലെ എല്ലാ പ്ലേറ്റുകളും നിങ്ങൾ പരിഹരിച്ചു. ഇതിഹാസം!';

  @override
  String get skipped => 'പ്ലേറ്റ് ഒഴിവാക്കി';

  @override
  String saveFailed(String error) {
    return 'നിങ്ങളുടെ പുരോഗതി സേവ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'രണ്ടു വശങ്ങളും വ്യത്യസ്തമാണ്: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'പ്ലേറ്റ് ശൂന്യമാണ്.';

  @override
  String get errMissingEquals => 'ഒരു \"=\" ചിഹ്നം ചേർക്കുക.';

  @override
  String get errMultipleEquals => 'ഒരു \"=\" ചിഹ്നം മാത്രം ഉപയോഗിക്കുക.';

  @override
  String get errEmptySide => '\"=\" ചിഹ്നത്തിന്റെ ഇരുവശത്തും അക്കങ്ങൾ വേണം.';

  @override
  String get errMissingOperator => 'ഇടയിൽ ഓപ്പറേറ്ററില്ലാത്ത രണ്ട് സംഖ്യകൾ.';

  @override
  String get errUnexpectedToken => 'ഈ ഓപ്പറേറ്റർ തെറ്റായ സ്ഥലത്താണ്.';

  @override
  String get errMissingOperand => 'ഒരു ഓപ്പറേറ്ററിന് സംഖ്യ കുറവാണ്.';

  @override
  String get errUnclosedBracket => 'ഈ ബ്രാക്കറ്റ് അടച്ചിട്ടില്ല.';

  @override
  String get errUnmatchedClose =>
      'ഈ അടയ്ക്കൽ ബ്രാക്കറ്റ് ഒന്നിനെയും അടയ്ക്കുന്നില്ല (അല്ലെങ്കിൽ തെറ്റായ തരമാണ്).';

  @override
  String get errOperatorNotAllowed => 'ഈ ലെവലിൽ ഈ ഓപ്പറേറ്റർ അനുവദനീയമല്ല.';

  @override
  String get errDivisionByZero => 'പൂജ്യം കൊണ്ടുള്ള ഹരണം.';

  @override
  String get errNonIntegerDivision =>
      'ഈ ലെവലിൽ കൃത്യമായ (പൂർണ്ണസംഖ്യാ) ഹരണങ്ങൾ മാത്രമേ അനുവദിക്കൂ.';

  @override
  String get errNegativeSqrt => 'നെഗറ്റീവ് സംഖ്യയുടെ വർഗ്ഗമൂലം.';

  @override
  String get errFactorialNotInteger =>
      'ഫാക്ടോറിയൽ പൂർണ്ണസംഖ്യകളിൽ മാത്രമേ പ്രവർത്തിക്കൂ.';

  @override
  String get errFactorialNegative => 'നെഗറ്റീവ് സംഖ്യയുടെ ഫാക്ടോറിയൽ.';

  @override
  String get errFactorialTooLarge => 'ആ ഫാക്ടോറിയൽ വളരെ വലുതാണ്.';

  @override
  String get errPowerUndefined => 'ഈ ഘാതം നിർവചിക്കപ്പെട്ടിട്ടില്ല.';

  @override
  String get errOutOfRange => 'ഫലം വളരെ വലുതോ വളരെ ചെറുതോ ആണ്.';

  @override
  String get opPlus => 'സങ്കലനം';

  @override
  String get opMinus => 'വ്യവകലനം അല്ലെങ്കിൽ നെഗറ്റീവ് ചിഹ്നം';

  @override
  String get opTimes => 'ഗുണനം';

  @override
  String get opDivide => 'ഹരണം';

  @override
  String get opLparen => 'തുറക്കുന്ന ബ്രാക്കറ്റ്';

  @override
  String get opRparen => 'അടയ്ക്കുന്ന ബ്രാക്കറ്റ്';

  @override
  String get opPower => 'ഘാതം (**)';

  @override
  String get opSqrt => 'വർഗ്ഗമൂലം';

  @override
  String get opCbrt => 'ഘനമൂലം';

  @override
  String get opFactorial => 'ഫാക്ടോറിയൽ';

  @override
  String get opAbs => 'കേവലമൂല്യം';

  @override
  String get opFloor => 'ഫ്ലോർ';

  @override
  String get opCeil => 'സീലിംഗ്';

  @override
  String get opEquals => 'സമചിഹ്നം';

  @override
  String get rankingTitle => 'അതിജീവിച്ചവരുടെ ഹാൾ';

  @override
  String get rankingEmpty => 'ഇതുവരെ അതിജീവിച്ചവർ ആരുമില്ല. ആദ്യത്തെയാളാകൂ!';

  @override
  String get you => 'നിങ്ങൾ';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്ലേറ്റുകൾ',
      one: '1 പ്ലേറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'പരിഹരിച്ച പ്ലേറ്റുകളുടെ ശ്മശാനം';

  @override
  String get historyEmpty =>
      'ഇതുവരെ പ്ലേറ്റുകളൊന്നും പരിഹരിച്ചിട്ടില്ല. കൂട്ടം കാത്തിരിക്കുന്നു.';

  @override
  String get allLevels => 'എല്ലാം';

  @override
  String get withHint => 'സൂചനയോടെ';

  @override
  String get settingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get appearance => 'രൂപം';

  @override
  String get themeMode => 'തീം';

  @override
  String get themeSystem => 'സിസ്റ്റം';

  @override
  String get themeLight => 'ലൈറ്റ്';

  @override
  String get themeDark => 'ഡാർക്ക്';

  @override
  String get themePresets => 'തയ്യാറാക്കിയ തീമുകൾ';

  @override
  String get presetClassic => 'ക്ലാസിക്';

  @override
  String get presetToxic => 'ടോക്സിക്';

  @override
  String get presetBloodMoon => 'ബ്ലഡ് മൂൺ';

  @override
  String get presetMidnight => 'മിഡ്നൈറ്റ്';

  @override
  String get presetFog => 'ശ്മശാന മൂടൽമഞ്ഞ്';

  @override
  String get presetPumpkin => 'മത്തങ്ങ';

  @override
  String get seedColor => 'പ്രധാന നിറം';

  @override
  String get customColor => 'ഇഷ്ടാനുസൃത നിറം';

  @override
  String get hue => 'ഹ്യൂ';

  @override
  String get saturation => 'സാച്ചുറേഷൻ';

  @override
  String get fontFamily => 'ഫോണ്ട്';

  @override
  String get fontSize => 'ഫോണ്ട് വലുപ്പം';

  @override
  String get fontPreview => 'വേഗമുള്ള സോംബി 8 1 3 1 പരിഹരിക്കുന്നു.';

  @override
  String get game => 'ഗെയിം';

  @override
  String get soundEffects => 'ശബ്ദ ഇഫക്റ്റുകൾ';

  @override
  String get soundEffectsDesc => 'സ്വതവേ ഓഫാണ്. വെടിയൊച്ചകൾ, മുരൾച്ചകൾ, മണികൾ.';

  @override
  String get zombieSpeed => 'സോംബിയുടെ വേഗത';

  @override
  String get speedOff => 'സെൻ';

  @override
  String get speedSlow => 'സാവധാനം';

  @override
  String get speedNormal => 'സാധാരണം';

  @override
  String get speedFast => 'വേഗം';

  @override
  String get account => 'അക്കൗണ്ട്';

  @override
  String signedInAs(String email) {
    return '$email ആയി സൈൻ ഇൻ ചെയ്തിരിക്കുന്നു';
  }

  @override
  String get nickname => 'റാങ്കിംഗിൽ കാണിക്കുന്ന വിളിപ്പേര്';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String get nicknameSaved => 'വിളിപ്പേര് സേവ് ചെയ്തു';

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get resetSettings => 'സ്വതവേയുള്ള ക്രമീകരണങ്ങൾ പുനഃസ്ഥാപിക്കുക';

  @override
  String get anonymousSurvivor => 'അജ്ഞാത അതിജീവകൻ';

  @override
  String get signIn => 'സൈൻ ഇൻ';

  @override
  String get signInSubtitle =>
      'നിങ്ങളുടെ ഇ-മെയിൽ ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക അല്ലെങ്കിൽ അക്കൗണ്ട് സൃഷ്ടിക്കുക.';

  @override
  String get emailLabel => 'ഇ-മെയിൽ';

  @override
  String get passwordLabel => 'പാസ്‌വേഡ്';

  @override
  String get confirmPasswordLabel => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get signInWithGoogle => 'Google ഉപയോഗിച്ച് തുടരുക';

  @override
  String get continueAsGuest => 'സൈൻ ഇൻ ചെയ്യാതെ കളിക്കുക';

  @override
  String get forgotPassword => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get resetPasswordSent => 'പാസ്‌വേഡ് പുനഃസജ്ജീകരണ ഇ-മെയിൽ അയച്ചു.';

  @override
  String get authInvalidEmail => 'സാധുവായ ഒരു ഇ-മെയിൽ വിലാസം നൽകുക.';

  @override
  String get authWeakPassword =>
      'പാസ്‌വേഡിൽ കുറഞ്ഞത് 6 അക്ഷരങ്ങളെങ്കിലും വേണം.';

  @override
  String get authPasswordsMismatch => 'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല.';

  @override
  String authErrorGeneric(String error) {
    return 'പ്രാമാണീകരണം പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get orDivider => 'അല്ലെങ്കിൽ';

  @override
  String get accountTooltip => 'അക്കൗണ്ട്';

  @override
  String get guestModeTitle => 'അതിഥി മോഡ്';

  @override
  String get guestModeDesc =>
      'നിങ്ങളുടെ പുരോഗതി ഈ ഉപകരണത്തിൽ സേവ് ചെയ്തിരിക്കുന്നു. ക്ലൗഡുമായി സമന്വയിപ്പിക്കാനും റാങ്കിംഗിൽ ചേരാനും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get guestRankingNotice =>
      'ആഗോള റാങ്കിംഗ് കാണാനും നിങ്ങളുടെ സ്കോർ ക്ലൗഡിൽ സേവ് ചെയ്യാനും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get guestHistoryNotice =>
      'ഈ ഉപകരണത്തിൽ പരിഹരിച്ച പ്ലേറ്റുകൾ കാണിക്കുന്നു. ക്ലൗഡിൽ സേവ് ചെയ്യാൻ സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get signInToSync => 'സൈൻ ഇൻ / അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get dragHint =>
      'അക്കങ്ങൾക്കിടയിലുള്ള ഇടങ്ങളിലേക്ക് ഓപ്പറേറ്ററുകൾ വലിച്ചിടുക, അല്ലെങ്കിൽ ഒരു ഇടത്തിൽ ടാപ്പ് ചെയ്ത് തിരഞ്ഞെടുക്കുക.';

  @override
  String selectedLanguage(String name) {
    return 'ഭാഷ: $name';
  }
}
