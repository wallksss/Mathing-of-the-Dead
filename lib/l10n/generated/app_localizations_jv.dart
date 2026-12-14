// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Tingkat kangelan angka';

  @override
  String get numberDifficultyAny => 'Kabeh';

  @override
  String get numberDifficultyVeryHard => 'Angel banget';

  @override
  String get numberDifficultyBrutal => 'Bangeet!';

  @override
  String get noPlatesForDifficulty =>
      'Ora ana piring sing durung rampung kanthi kangelan angka iki ing tingkat alat iki. Pilih kombinasi liyane.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Ubah plat nomer saben zombi dadi persamaan sing bener sadurunge zombine nyedhak.';

  @override
  String get developedBy => 'Dikembangake dening';

  @override
  String groupMember(int index, String name) {
    return 'Anggota $index — $name';
  }

  @override
  String get professorCredit =>
      'Adhedhasar Emplake, dening Prof. Walter Carnielli';

  @override
  String get language => 'Basa';

  @override
  String get languageName => 'Basa Jawa';

  @override
  String get createAccount => 'Gawe akun';

  @override
  String get firebaseMissingTitle => 'Firebase durung dikonfigurasi';

  @override
  String get firebaseMissingBody =>
      'Jalanake \"flutterfire configure\" kanggo nggawe lib/firebase_options.dart banjur uripake maneh aplikasi.';

  @override
  String firebaseErrorBody(String error) {
    return 'Ora bisa nyambung menyang Firebase: $error';
  }

  @override
  String get navPlay => 'Main';

  @override
  String get navRanking => 'Peringkat';

  @override
  String get navHistory => 'Kuburan';

  @override
  String get navSettings => 'Setelan';

  @override
  String get navHelp => 'Pitulung';

  @override
  String get helpTitle => 'Cara slamet';

  @override
  String get helpGoalTitle => 'Tujuan';

  @override
  String get helpGoalBody =>
      'Saben zombi nggawa plat kanthi patang angka. Jaga urutane angka lan tambahake operator sarta siji \"=\" kanggo nggawe persamaan sing bener. Conto: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Ngisi plat';

  @override
  String get helpBuildBody =>
      'Seret operator saka sabuk amunisi menyang sela-selane angka (utawa ing ngarep/mburine), utawa tutul sela kanggo ngarahake (kursor sing murub) banjur tutul tombol operator. Seret operator ing plat kanggo mindhah menyang sela liyane utawa seret metu saka plat (utawa tutul) kanggo mbusak — sampeyan uga bisa ngetik langsung nganggo keyboard. Angka ora tau bisa digabung: 1 2 dudu rolas. Urutan operasi: × lan ÷ luwih dhisik tinimbang + lan −; √ lan ∛ mung kanggo angka sakwise lan ! mung kanggo sing sadurunge (√9! = (√9)! = 6). Gunakake tanda kurung kanggo ngowahi. ! saka angka dudu wutuh nganggo bagean wutuhe: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Keyboard (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Ketik + - * / ( ) ! = langsung. ** utawa ^ kuwi pangkat, s kuwi √, c kuwi ∛, | kuwi nilai mutlak, [ ] kuwi floor lan { } kuwi ceiling. Ngetik angka sabanjure mung ngliwati angka kuwi. ← → ngobahake kursor, Backspace mbusak, Enter nembak lan Esc ngresiki.';

  @override
  String get helpLevelsTitle => 'Level';

  @override
  String get helpLevelsBody =>
      'Gampang nduweni kabeh operator lan mung siji-sijine level sing nampa pembagian ora wutuh kaya 5/2. Sedheng ngilangi floor lan ceiling, Lanjut uga ngilangi pangkat lan oyod pangkat telu, lan Angel mung nyisakake + - × ÷, tanda kurung lan nilai mutlak.';

  @override
  String get helpScoreTitle => 'Skor';

  @override
  String get helpScoreBody =>
      'Level sing luwih angel ngasilake poin luwih akeh. Mangsuli kanthi cepet lan njaga runtutan menehi bonus. Petunjuk mbutuhake 75% poin plat. Sampeyan bisa nglewati plat kapan wae, nanging zombine tetep maju saka panggonane mau, lan plat sing wis rampung ora bakal metu maneh ing level kuwi.';

  @override
  String get close => 'Tutup';

  @override
  String get chooseBattle => 'Pilih perangmu';

  @override
  String welcomeBack(String name) {
    return 'Sugeng rawuh maneh, $name!';
  }

  @override
  String get totalScore => 'Total skor';

  @override
  String get platesSolved => 'Plat rampung';

  @override
  String get bestStreak => 'Runtutan paling apik';

  @override
  String get levelEasy => 'Gampang';

  @override
  String get levelIntermediate => 'Sedheng';

  @override
  String get levelAdvanced => 'Lanjut';

  @override
  String get levelHard => 'Angel';

  @override
  String get levelEasyDesc =>
      'Kabeh gaman, kalebu floor, ceiling lan pembagian pecahan.';

  @override
  String get levelIntermediateDesc =>
      'Oyod, pangkat lan faktorial. Pembagian kudu pas.';

  @override
  String get levelAdvancedDesc =>
      'Mung oyod kuadrat lan faktorial. Pembagian kudu pas.';

  @override
  String get levelHardDesc =>
      'Mung papat operasi dhasar, tanda kurung lan nilai mutlak.';

  @override
  String pointsPerPlate(int points) {
    return '$points poin saben plat';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plat rampung',
      one: '1 plat rampung',
      zero: 'Durung ana plat sing rampung',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Tarung';

  @override
  String get loadingGraveyard => 'Nggali plat sing durung rampung…';

  @override
  String loadError(String error) {
    return 'Ora bisa mbukak datamu: $error';
  }

  @override
  String get retry => 'Coba maneh';

  @override
  String get score => 'Skor';

  @override
  String streak(int count) {
    return 'Runtutan ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Isih $count nyawa',
      one: 'Isih 1 nyawa',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Mode zen: zombine ngenteni sampeyan';

  @override
  String get fire => 'Priksa (Enter)';

  @override
  String get clear => 'Resiki';

  @override
  String get skip => 'Liwati';

  @override
  String get hint => 'Petunjuk';

  @override
  String get backToLevels => 'Bali menyang level';

  @override
  String get soundOn => 'Uripake swara';

  @override
  String get soundOff => 'Pateni swara';

  @override
  String get aimHint =>
      'Tutul sela kanggo ngarahake · tutul operator kanggo ngisi · tutul operator ing plat kanggo mbusak';

  @override
  String get verifyTooltip =>
      'Priksa apa loro-lorone padha banjur tembak zombine (Enter)';

  @override
  String get latexPreview => 'Pratinjau LaTeX';

  @override
  String get yourEquation => 'Persamaanmu';

  @override
  String plateLabel(String number) {
    return 'Plat $number';
  }

  @override
  String get hintTitle => 'Bisikane peramal…';

  @override
  String get hintCost => 'Nggunakake petunjuk nyuda ganjaran plat iki 75%.';

  @override
  String get hintThinking => 'Takon marang peramal…';

  @override
  String get hintNone =>
      'Peramale wae ora nemokake wangsulan. Iki mbokmenawa salah siji plat sing angel banget — coba lewati wae.';

  @override
  String get showHint => 'Tuduhake';

  @override
  String get cancel => 'Batal';

  @override
  String headshot(int points) {
    return 'Tepat sirah! +$points';
  }

  @override
  String get zombieGotYou => 'Sampeyan kecekel zombi!';

  @override
  String get youGotIt => 'Bener!';

  @override
  String get nextZombie => 'Zombi sabanjure';

  @override
  String get possibleSolution => 'Salah siji wangsulan sing bisa:';

  @override
  String get noKnownSolution =>
      'Ora ana wangsulan sing ditemokake kanggo plat iki.';

  @override
  String get continueLabel => 'Terusake';

  @override
  String get gameOver => 'Game rampung';

  @override
  String finalScore(int score) {
    return 'Skor babak iki: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plat ing babak iki',
      one: '1 plat ing babak iki',
      zero: 'Ora ana plat ing babak iki',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Main maneh';

  @override
  String get allSolved =>
      'Sampeyan wis ngrampungake kabeh plat ing level iki. Legendaris!';

  @override
  String get skipped => 'Plat diliwati';

  @override
  String saveFailed(String error) {
    return 'Ora bisa nyimpen progresmu: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Loro-lorone beda: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Plate isih kosong.';

  @override
  String get errMissingEquals => 'Tambahake tanda \"=\".';

  @override
  String get errMultipleEquals => 'Gunakake mung siji tanda \"=\".';

  @override
  String get errEmptySide => 'Loro-lorone sisih \"=\" butuh angka.';

  @override
  String get errMissingOperator =>
      'Ana rong angka tanpa operator ing antarane.';

  @override
  String get errUnexpectedToken => 'Operator iki salah panggonan.';

  @override
  String get errMissingOperand => 'Operator iki kurang angkane.';

  @override
  String get errUnclosedBracket => 'Kurung iki durung ditutup.';

  @override
  String get errUnmatchedClose =>
      'Panutup kurung iki ora nutup apa-apa (utawa salah jinis).';

  @override
  String get errOperatorNotAllowed => 'Operator iki ora diidini ing level iki.';

  @override
  String get errDivisionByZero => 'Pembagian karo nol.';

  @override
  String get errNonIntegerDivision =>
      'Mung pembagian pas (wutuh) sing diidini ing level iki.';

  @override
  String get errNegativeSqrt => 'Oyod kuadrat saka angka negatif.';

  @override
  String get errFactorialNotInteger =>
      'Faktorial mung mlaku kanggo angka wutuh.';

  @override
  String get errFactorialNegative => 'Faktorial saka angka negatif.';

  @override
  String get errFactorialTooLarge => 'Faktorial kuwi kegedhen.';

  @override
  String get errPowerUndefined => 'Pangkat iki ora kadefinisi.';

  @override
  String get errOutOfRange => 'Asile kegedhen utawa kecilik.';

  @override
  String get opPlus => 'Tambah';

  @override
  String get opMinus => 'Kurang utawa tanda negatif';

  @override
  String get opTimes => 'Ping';

  @override
  String get opDivide => 'Bagi';

  @override
  String get opLparen => 'Kurung bukak';

  @override
  String get opRparen => 'Kurung tutup';

  @override
  String get opPower => 'Pangkat (**)';

  @override
  String get opSqrt => 'Oyod kuadrat';

  @override
  String get opCbrt => 'Oyod pangkat telu';

  @override
  String get opFactorial => 'Faktorial';

  @override
  String get opAbs => 'Nilai mutlak';

  @override
  String get opFloor => 'Pambunderan mangisor';

  @override
  String get opCeil => 'Pambunderan mandhuwur';

  @override
  String get opEquals => 'Tanda padha karo';

  @override
  String get rankingTitle => 'Aula Para Slamet';

  @override
  String get rankingEmpty => 'Durung ana sing slamet. Dadi sing sepisanan!';

  @override
  String get you => 'Sampeyan';

  @override
  String pointsShort(int points) {
    return '$points poin';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plat',
      one: '1 plat',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Kuburan plat sing wis rampung';

  @override
  String get historyEmpty =>
      'Durung ana plat sing rampung. Gerombolan zombi wis ngenteni.';

  @override
  String get allLevels => 'Kabeh';

  @override
  String get withHint => 'nganggo petunjuk';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Padhang';

  @override
  String get themeDark => 'Peteng';

  @override
  String get themePresets => 'Tema siap pakai';

  @override
  String get presetClassic => 'Klasik';

  @override
  String get presetToxic => 'Beracun';

  @override
  String get presetBloodMoon => 'Rembulan getih';

  @override
  String get presetMidnight => 'Tengah wengi';

  @override
  String get presetFog => 'Kabut kuburan';

  @override
  String get presetPumpkin => 'Waluh';

  @override
  String get seedColor => 'Werna utama';

  @override
  String get customColor => 'Werna khusus';

  @override
  String get hue => 'Hue';

  @override
  String get saturation => 'Saturasi';

  @override
  String get fontFamily => 'Font';

  @override
  String get fontSize => 'Ukuran font';

  @override
  String get fontPreview => 'Zombi cepet ngrampungake 8 1 3 1.';

  @override
  String get game => 'Game';

  @override
  String get soundEffects => 'Efek swara';

  @override
  String get soundEffectsDesc =>
      'Mati kanthi gawan. Swara tembakan, gerengan lan lonceng.';

  @override
  String get zombieSpeed => 'Kacepetan zombi';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Alon';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Cepet';

  @override
  String get account => 'Akun';

  @override
  String signedInAs(String email) {
    return 'Mlebu minangka $email';
  }

  @override
  String get nickname => 'Jeneng julukan sing katon ing peringkat';

  @override
  String get save => 'Simpen';

  @override
  String get nicknameSaved => 'Jeneng julukan disimpen';

  @override
  String get signOut => 'Metu';

  @override
  String get resetSettings => 'Balikake setelan gawan';

  @override
  String get anonymousSurvivor => 'Slamet anonim';

  @override
  String get signIn => 'Mlebu';

  @override
  String get signInSubtitle => 'Mlebu utawa gawe akun nganggo emailmu.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Tembung sandi';

  @override
  String get confirmPasswordLabel => 'Konfirmasi tembung sandi';

  @override
  String get signInWithGoogle => 'Terusake nganggo Google';

  @override
  String get continueAsGuest => 'Main tanpa mlebu';

  @override
  String get forgotPassword => 'Lali tembung sandi?';

  @override
  String get resetPasswordSent =>
      'Email kanggo reset tembung sandi wis dikirim.';

  @override
  String get authInvalidEmail => 'Lebokake alamat email sing bener.';

  @override
  String get authWeakPassword => 'Tembung sandi paling sithik 6 karakter.';

  @override
  String get authPasswordsMismatch => 'Tembung sandi ora cocog.';

  @override
  String authErrorGeneric(String error) {
    return 'Autentikasi gagal: $error';
  }

  @override
  String get orDivider => 'utawa';

  @override
  String get accountTooltip => 'Akun';

  @override
  String get guestModeTitle => 'Mode tamu';

  @override
  String get guestModeDesc =>
      'Progresmu disimpen ing piranti iki. Mlebu kanggo sinkronisasi menyang awan lan melu peringkat.';

  @override
  String get guestRankingNotice =>
      'Mlebu kanggo ndeleng peringkat global lan nyimpen skormu ing awan.';

  @override
  String get guestHistoryNotice =>
      'Nuduhake plat sing rampung ing piranti iki. Mlebu kanggo nyimpen ing awan.';

  @override
  String get signInToSync => 'Mlebu / Gawe akun';

  @override
  String get dragHint =>
      'Seret operator menyang sela-selane angka, utawa tutul sela banjur pilih siji.';

  @override
  String selectedLanguage(String name) {
    return 'Basa: $name';
  }
}
