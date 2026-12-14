// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Hirap ng numero';

  @override
  String get numberDifficultyAny => 'Alinman';

  @override
  String get numberDifficultyVeryHard => 'Sobrang hirap';

  @override
  String get numberDifficultyBrutal => 'Sobrang hirap';

  @override
  String get noPlatesForDifficulty =>
      'Walang hindi pa lutas na plaka na may ganitong hirap ng numero sa antas ng kagamitang ito. Pumili ng ibang kombinasyon.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Gawing tamang ekwasyon ang plaka ng bawat zombie bago ka nito maabutan.';

  @override
  String get developedBy => 'Binuo nina';

  @override
  String groupMember(int index, String name) {
    return 'Miyembro $index — $name';
  }

  @override
  String get professorCredit => 'Batay sa Emplake ni Prof. Walter Carnielli';

  @override
  String get language => 'Wika';

  @override
  String get languageName => 'Filipino';

  @override
  String get createAccount => 'Gumawa ng account';

  @override
  String get firebaseMissingTitle => 'Hindi naka-configure ang Firebase';

  @override
  String get firebaseMissingBody =>
      'Patakbuhin ang \"flutterfire configure\" upang mabuo ang lib/firebase_options.dart at i-restart ang app.';

  @override
  String firebaseErrorBody(String error) {
    return 'Hindi makakonekta sa Firebase: $error';
  }

  @override
  String get navPlay => 'Maglaro';

  @override
  String get navRanking => 'Ranggo';

  @override
  String get navHistory => 'Sementeryo';

  @override
  String get navSettings => 'Mga Setting';

  @override
  String get navHelp => 'Tulong';

  @override
  String get helpTitle => 'Paano mabuhay';

  @override
  String get helpGoalTitle => 'Layunin';

  @override
  String get helpGoalBody =>
      'May dalang plaka na may apat na numero ang bawat zombie. Panatilihin ang pagkakasunod-sunod ng mga numero at magdagdag ng mga operator at isang \"=\" upang makabuo ng tamang ekwasyon. Halimbawa: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Pagkarga sa plaka';

  @override
  String get helpBuildBody =>
      'I-drag ang mga operator mula sa sinturon ng bala papunta sa mga puwang sa pagitan ng mga numero (o bago/pagkatapos ng mga ito), o i-tap ang isang puwang upang tumutok (ang kumikislap na cursor) at i-tap ang pindutan ng operator. I-drag ang isang operator sa plaka upang ilipat ito sa ibang puwang o i-drag ito palabas ng plaka (o i-tap ito) upang alisin — maaari ka ring mag-type nang direkta sa iyong keyboard. Hindi kailanman maaaring pagdugtungin ang mga numero: ang 1 2 ay hindi labindalawa. Pagkakasunod-sunod: nauuna ang × at ÷ kaysa sa + at −; ang √ at ∛ ay tumutukoy lamang sa numerong kasunod nito at ang ! ay sa nauna rito (√9! = (√9)! = 6). Gumamit ng panaklong upang baguhin ito. Ang ! ng hindi buong numero ay gumagamit ng buong bahagi nito: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Keyboard (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Direktang i-type ang + - * / ( ) ! =. Ang ** o ^ ay power, s ay √, c ay ∛, | ay absolute value, [ ] ay floor at { } ay ceiling. Ang pag-type ng susunod na numero ay lalaktaw lamang dito. Inililipat ng ← → ang cursor, nagbubura ang Backspace, pumuputok ang Enter at naglilinis ang Esc.';

  @override
  String get helpLevelsTitle => 'Mga Antas';

  @override
  String get helpLevelsBody =>
      'Nasa Madali ang lahat ng operator at ito lamang ang antas na tumatanggap ng hindi buong paghahati tulad ng 5/2. Tinatanggal ng Katamtaman ang floor at ceiling, tinatanggal din ng Mas Advance ang power at cube root, at tanging + - × ÷, panaklong at absolute value ang natitira sa Mahirap.';

  @override
  String get helpScoreTitle => 'Puntos';

  @override
  String get helpScoreBody =>
      'Mas maraming puntos ang mas mahihirap na antas. May bonus ang mabilis na pagsagot at pagpapanatili ng sunod-sunod na tama. Ang pahiwatig ay nagkakahalaga ng 75% ng puntos ng plaka. Maaari mong laktawan ang plaka anumang oras, ngunit magpapatuloy ang zombie mula sa kinaroroonan nito, at ang plakng nasagot mo ay hindi na lilitaw muli sa antas na iyon.';

  @override
  String get close => 'Isara';

  @override
  String get chooseBattle => 'Piliin ang iyong laban';

  @override
  String welcomeBack(String name) {
    return 'Maligayang pagbabalik, $name!';
  }

  @override
  String get totalScore => 'Kabuuang puntos';

  @override
  String get platesSolved => 'Mga plakng nasagot';

  @override
  String get bestStreak => 'Pinakamahabang sunod-sunod';

  @override
  String get levelEasy => 'Madali';

  @override
  String get levelIntermediate => 'Katamtaman';

  @override
  String get levelAdvanced => 'Mas Advance';

  @override
  String get levelHard => 'Mahirap';

  @override
  String get levelEasyDesc =>
      'Buong arsenal, kabilang ang floor, ceiling at may butal na paghahati.';

  @override
  String get levelIntermediateDesc =>
      'Mga ugat, power at factorial. Dapat eksakto ang mga paghahati.';

  @override
  String get levelAdvancedDesc =>
      'Square root at factorial lamang. Dapat eksakto ang mga paghahati.';

  @override
  String get levelHardDesc =>
      'Tanging ang apat na operasyon, panaklong at absolute value.';

  @override
  String pointsPerPlate(int points) {
    return '$points pts bawat plaka';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka ang nasagot',
      one: '1 plaka ang nasagot',
      zero: 'Wala pang plakng nasagot',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Lumaban';

  @override
  String get loadingGraveyard =>
      'Hinuhukay ang mga hindi pa nasasagot na plaka…';

  @override
  String loadError(String error) {
    return 'Hindi ma-load ang iyong data: $error';
  }

  @override
  String get retry => 'Subukan muli';

  @override
  String get score => 'Puntos';

  @override
  String streak(int count) {
    return 'Sunod-sunod ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buhay ang natitira',
      one: '1 buhay ang natitira',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Zen mode: hinihintay ka ng zombie';

  @override
  String get fire => 'Suriin (Enter)';

  @override
  String get clear => 'Linisin';

  @override
  String get skip => 'Laktawan';

  @override
  String get hint => 'Pahiwatig';

  @override
  String get backToLevels => 'Bumalik sa mga antas';

  @override
  String get soundOn => 'I-on ang tunog';

  @override
  String get soundOff => 'I-off ang tunog';

  @override
  String get aimHint =>
      'I-tap ang puwang upang tumutok · i-tap ang operator upang ikarga · i-tap ang operator sa plaka upang alisin';

  @override
  String get verifyTooltip =>
      'Suriin kung magkapantay ang magkabilang panig at barilin ang zombie (Enter)';

  @override
  String get latexPreview => 'Preview ng LaTeX';

  @override
  String get yourEquation => 'Iyong ekwasyon';

  @override
  String plateLabel(String number) {
    return 'Plaka $number';
  }

  @override
  String get hintTitle => 'Bumubulong ang orakulo…';

  @override
  String get hintCost =>
      'Ang paggamit ng pahiwatig ay nagbabawas ng 75% sa gantimpala ng plakng ito.';

  @override
  String get hintThinking => 'Kumokonsulta sa orakulo…';

  @override
  String get hintNone =>
      'Kahit ang orakulo ay walang mahanap na sagot. Maaaring isa ito sa talagang mahihirap na plaka — pag-isipang laktawan ito.';

  @override
  String get showHint => 'Ipakita';

  @override
  String get cancel => 'Kanselahin';

  @override
  String headshot(int points) {
    return 'Headshot! +$points';
  }

  @override
  String get zombieGotYou => 'Nahuli ka ng zombie!';

  @override
  String get youGotIt => 'Nakuha mo!';

  @override
  String get nextZombie => 'Susunod na zombie';

  @override
  String get possibleSolution => 'Isang posibleng solusyon:';

  @override
  String get noKnownSolution =>
      'Walang nahanap na solusyon para sa plakng ito.';

  @override
  String get continueLabel => 'Magpatuloy';

  @override
  String get gameOver => 'Tapos na ang laro';

  @override
  String finalScore(int score) {
    return 'Puntos sa larong ito: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka sa larong ito',
      one: '1 plaka sa larong ito',
      zero: 'Walang plaka sa larong ito',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Maglaro muli';

  @override
  String get allSolved =>
      'Nasagot mo na ang lahat ng plaka sa antas na ito. Alamat!';

  @override
  String get skipped => 'Nilaktawan ang plaka';

  @override
  String saveFailed(String error) {
    return 'Hindi mai-save ang iyong progreso: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Magkaiba ang magkabilang panig: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Walang laman ang plaka.';

  @override
  String get errMissingEquals => 'Magdagdag ng tandang \"=\".';

  @override
  String get errMultipleEquals => 'Gumamit lamang ng isang tandang \"=\".';

  @override
  String get errEmptySide =>
      'Kailangan ng mga numero sa magkabilang panig ng \"=\".';

  @override
  String get errMissingOperator =>
      'Dalawang numero na walang operator sa pagitan.';

  @override
  String get errUnexpectedToken => 'Nasa maling lugar ang operator na ito.';

  @override
  String get errMissingOperand => 'Kulang ng numero ang isang operator.';

  @override
  String get errUnclosedBracket =>
      'Hindi kailanman isinara ang panaklong o linyang ito.';

  @override
  String get errUnmatchedClose =>
      'Walang isinasara ang panarang ito (o maling uri).';

  @override
  String get errOperatorNotAllowed =>
      'Hindi pinapayagan ang operator na ito sa antas na ito.';

  @override
  String get errDivisionByZero => 'Paghahati sa zero.';

  @override
  String get errNonIntegerDivision =>
      'Tanging eksaktong (buong) paghahati lamang ang pinapayagan sa antas na ito.';

  @override
  String get errNegativeSqrt => 'Square root ng negatibong numero.';

  @override
  String get errFactorialNotInteger =>
      'Gumagana lamang ang factorial sa mga buong numero.';

  @override
  String get errFactorialNegative => 'Factorial ng negatibong numero.';

  @override
  String get errFactorialTooLarge => 'Masyadong malaki ang factorial na iyon.';

  @override
  String get errPowerUndefined => 'Hindi tukoy ang power na ito.';

  @override
  String get errOutOfRange =>
      'Masyadong malaki o masyadong maliit ang resulta.';

  @override
  String get opPlus => 'Pagdaragdag';

  @override
  String get opMinus => 'Pagbabawas o negatibong tanda';

  @override
  String get opTimes => 'Pagpaparami';

  @override
  String get opDivide => 'Paghahati';

  @override
  String get opLparen => 'Buksan ang panaklong';

  @override
  String get opRparen => 'Isara ang panaklong';

  @override
  String get opPower => 'Power (**)';

  @override
  String get opSqrt => 'Square root';

  @override
  String get opCbrt => 'Cube root';

  @override
  String get opFactorial => 'Factorial';

  @override
  String get opAbs => 'Absolute value';

  @override
  String get opFloor => 'Floor';

  @override
  String get opCeil => 'Ceiling';

  @override
  String get opEquals => 'Tandang katumbas';

  @override
  String get rankingTitle => 'Bulwagan ng mga Nakaligtas';

  @override
  String get rankingEmpty => 'Wala pang nakaligtas. Maging una!';

  @override
  String get you => 'Ikaw';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka',
      one: '1 plaka',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Sementeryo ng mga nasagot na plaka';

  @override
  String get historyEmpty => 'Wala pang plakng nasagot. Naghihintay ang kawan.';

  @override
  String get allLevels => 'Lahat';

  @override
  String get withHint => 'may pahiwatig';

  @override
  String get settingsTitle => 'Mga Setting';

  @override
  String get appearance => 'Hitsura';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Maliwanag';

  @override
  String get themeDark => 'Madilim';

  @override
  String get themePresets => 'Mga handang tema';

  @override
  String get presetClassic => 'Klasiko';

  @override
  String get presetToxic => 'Lason';

  @override
  String get presetBloodMoon => 'Pulang buwan';

  @override
  String get presetMidnight => 'Hatinggabi';

  @override
  String get presetFog => 'Hamog ng sementeryo';

  @override
  String get presetPumpkin => 'Kalabasa';

  @override
  String get seedColor => 'Pangunahing kulay';

  @override
  String get customColor => 'Pasadyang kulay';

  @override
  String get hue => 'Kulay';

  @override
  String get saturation => 'Satwrasyon';

  @override
  String get fontFamily => 'Font';

  @override
  String get fontSize => 'Laki ng font';

  @override
  String get fontPreview => 'Mabilis na sinasagot ng zombie ang 8 1 3 1.';

  @override
  String get game => 'Laro';

  @override
  String get soundEffects => 'Mga sound effect';

  @override
  String get soundEffectsDesc =>
      'Naka-off bilang default. Mga putok, ungol at kampana.';

  @override
  String get zombieSpeed => 'Bilis ng zombie';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Mabagal';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Mabilis';

  @override
  String get account => 'Account';

  @override
  String signedInAs(String email) {
    return 'Naka-sign in bilang $email';
  }

  @override
  String get nickname => 'Palayaw na ipinapakita sa ranggo';

  @override
  String get save => 'I-save';

  @override
  String get nicknameSaved => 'Na-save ang palayaw';

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get resetSettings => 'Ibalik ang mga default na setting';

  @override
  String get anonymousSurvivor => 'Hindi kilalang nakaligtas';

  @override
  String get signIn => 'Mag-sign in';

  @override
  String get signInSubtitle =>
      'Mag-sign in o gumawa ng account gamit ang iyong e-mail.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Kumpirmahin ang password';

  @override
  String get signInWithGoogle => 'Magpatuloy gamit ang Google';

  @override
  String get continueAsGuest => 'Maglaro nang hindi nag-sa-sign in';

  @override
  String get forgotPassword => 'Nakalimutan ang password?';

  @override
  String get resetPasswordSent =>
      'Naipadala na ang e-mail para sa pag-reset ng password.';

  @override
  String get authInvalidEmail => 'Maglagay ng wastong e-mail address.';

  @override
  String get authWeakPassword =>
      'Dapat may hindi bababa sa 6 na character ang password.';

  @override
  String get authPasswordsMismatch => 'Hindi magkatugma ang mga password.';

  @override
  String authErrorGeneric(String error) {
    return 'Nabigo ang pagpapatotoo: $error';
  }

  @override
  String get orDivider => 'o';

  @override
  String get accountTooltip => 'Account';

  @override
  String get guestModeTitle => 'Guest mode';

  @override
  String get guestModeDesc =>
      'Naka-save sa device na ito ang iyong progreso. Mag-sign in upang mag-sync sa cloud at sumali sa ranggo.';

  @override
  String get guestRankingNotice =>
      'Mag-sign in upang makita ang pandaigdigang ranggo at mai-save sa cloud ang iyong puntos.';

  @override
  String get guestHistoryNotice =>
      'Ipinapakita ang mga plakng nasagot sa device na ito. Mag-sign in upang mai-save sa cloud.';

  @override
  String get signInToSync => 'Mag-sign in / Gumawa ng account';

  @override
  String get dragHint =>
      'I-drag ang mga operator sa mga puwang sa pagitan ng mga numero, o i-tap ang isang puwang at pumili.';

  @override
  String selectedLanguage(String name) {
    return 'Wika: $name';
  }
}
