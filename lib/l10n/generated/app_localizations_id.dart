// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Tingkat kesulitan angka';

  @override
  String get numberDifficultyAny => 'Semua';

  @override
  String get numberDifficultyVeryHard => 'Sangat sulit';

  @override
  String get numberDifficultyBrutal => 'Sangat sulit sekali';

  @override
  String get noPlatesForDifficulty =>
      'Tidak ada pelat belum selesai dengan kesulitan angka ini pada tingkat alat ini. Pilih kombinasi lain.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Ubah pelat nomor setiap zombi menjadi persamaan yang benar sebelum ia mencapaimu.';

  @override
  String get developedBy => 'Dikembangkan oleh';

  @override
  String groupMember(int index, String name) {
    return 'Anggota $index — $name';
  }

  @override
  String get professorCredit =>
      'Berdasarkan Emplake karya Prof. Walter Carnielli';

  @override
  String get language => 'Bahasa';

  @override
  String get languageName => 'Bahasa Indonesia';

  @override
  String get createAccount => 'Buat akun';

  @override
  String get firebaseMissingTitle => 'Firebase belum dikonfigurasi';

  @override
  String get firebaseMissingBody =>
      'Jalankan \"flutterfire configure\" untuk membuat lib/firebase_options.dart lalu mulai ulang aplikasi.';

  @override
  String firebaseErrorBody(String error) {
    return 'Tidak dapat terhubung ke Firebase: $error';
  }

  @override
  String get navPlay => 'Main';

  @override
  String get navRanking => 'Peringkat';

  @override
  String get navHistory => 'Pemakaman';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get helpTitle => 'Cara bertahan hidup';

  @override
  String get helpGoalTitle => 'Tujuan';

  @override
  String get helpGoalBody =>
      'Setiap zombi membawa pelat berisi empat digit. Pertahankan urutan digit dan tambahkan operator serta satu tanda \"=\" untuk membentuk persamaan yang benar. Contoh: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Mengisi pelat';

  @override
  String get helpBuildBody =>
      'Seret operator dari sabuk amunisi ke celah di antara digit (atau sebelum/sesudahnya), atau ketuk celah untuk membidik (kursor bercahaya) lalu ketuk tombol operator. Seret operator di pelat untuk memindahkannya ke celah lain atau seret keluar dari pelat (atau ketuk) untuk menghapusnya — Anda juga bisa mengetik langsung di keyboard. Digit tidak pernah boleh digabungkan: 1 2 bukan dua belas. Urutan operasi: × dan ÷ didahulukan sebelum + dan −; √ dan ∛ hanya berlaku untuk angka tepat setelahnya dan ! hanya untuk yang sebelumnya (√9! = (√9)! = 6). Gunakan tanda kurung untuk mengubahnya. ! dari bilangan non-bulat menggunakan bagian bulatnya: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Keyboard (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Ketik + - * / ( ) ! = secara langsung. ** atau ^ adalah pangkat, s adalah √, c adalah ∛, | adalah nilai mutlak, [ ] adalah floor, dan { } adalah ceiling. Mengetik digit berikutnya hanya akan melewatinya. ← → menggerakkan kursor, Backspace menghapus, Enter menembak, dan Esc mengosongkan.';

  @override
  String get helpLevelsTitle => 'Level';

  @override
  String get helpLevelsBody =>
      'Mudah memiliki semua operator dan menjadi satu-satunya level yang menerima pembagian tak bulat seperti 5/2. Menengah menghapus floor dan ceiling, Lanjutan juga menghapus pangkat dan akar kubik, sedangkan Sulit hanya menyisakan + - × ÷, tanda kurung, dan nilai mutlak.';

  @override
  String get helpScoreTitle => 'Skor';

  @override
  String get helpScoreBody =>
      'Level yang lebih sulit bernilai lebih banyak poin. Menjawab cepat dan menjaga beruntun memberi bonus. Sebuah petunjuk memakan 75% poin pelat. Anda bisa melewati pelat kapan saja, tetapi zombi tetap maju dari posisinya, dan pelat yang sudah diselesaikan tidak akan muncul lagi di level tersebut.';

  @override
  String get close => 'Tutup';

  @override
  String get chooseBattle => 'Pilih pertempuranmu';

  @override
  String welcomeBack(String name) {
    return 'Selamat datang kembali, $name!';
  }

  @override
  String get totalScore => 'Total skor';

  @override
  String get platesSolved => 'Pelat terselesaikan';

  @override
  String get bestStreak => 'Beruntun terbaik';

  @override
  String get levelEasy => 'Mudah';

  @override
  String get levelIntermediate => 'Menengah';

  @override
  String get levelAdvanced => 'Lanjutan';

  @override
  String get levelHard => 'Sulit';

  @override
  String get levelEasyDesc =>
      'Seluruh persenjataan, termasuk floor, ceiling, dan pembagian pecahan.';

  @override
  String get levelIntermediateDesc =>
      'Akar, pangkat, dan faktorial. Pembagian harus habis dibagi.';

  @override
  String get levelAdvancedDesc =>
      'Hanya akar kuadrat dan faktorial. Pembagian harus habis dibagi.';

  @override
  String get levelHardDesc =>
      'Hanya empat operasi dasar, tanda kurung, dan nilai mutlak.';

  @override
  String pointsPerPlate(int points) {
    return '$points poin per pelat';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelat diselesaikan',
      one: '1 pelat diselesaikan',
      zero: 'Belum ada pelat yang diselesaikan',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Bertarung';

  @override
  String get loadingGraveyard => 'Menggali pelat yang belum terpecahkan…';

  @override
  String loadError(String error) {
    return 'Tidak dapat memuat data Anda: $error';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get score => 'Skor';

  @override
  String streak(int count) {
    return 'Beruntun ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nyawa tersisa',
      one: '1 nyawa tersisa',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Mode zen: zombi menunggumu';

  @override
  String get fire => 'Periksa (Enter)';

  @override
  String get clear => 'Hapus';

  @override
  String get skip => 'Lewati';

  @override
  String get hint => 'Petunjuk';

  @override
  String get backToLevels => 'Kembali ke level';

  @override
  String get soundOn => 'Nyalakan suara';

  @override
  String get soundOff => 'Matikan suara';

  @override
  String get aimHint =>
      'Ketuk celah untuk membidik · ketuk operator untuk memasang · ketuk operator di pelat untuk menghapus';

  @override
  String get verifyTooltip =>
      'Periksa apakah kedua sisi sama lalu tembak zombi (Enter)';

  @override
  String get latexPreview => 'Pratinjau LaTeX';

  @override
  String get yourEquation => 'Persamaan Anda';

  @override
  String plateLabel(String number) {
    return 'Pelat $number';
  }

  @override
  String get hintTitle => 'Sang peramal berbisik…';

  @override
  String get hintCost =>
      'Menggunakan petunjuk mengurangi hadiah pelat ini sebesar 75%.';

  @override
  String get hintThinking => 'Meminta petunjuk peramal…';

  @override
  String get hintNone =>
      'Bahkan sang peramal tidak menemukan jawaban. Ini mungkin salah satu pelat yang sangat sulit — pertimbangkan untuk melewatinya.';

  @override
  String get showHint => 'Tampilkan';

  @override
  String get cancel => 'Batal';

  @override
  String headshot(int points) {
    return 'Tembakan kepala! +$points';
  }

  @override
  String get zombieGotYou => 'Zombi menangkapmu!';

  @override
  String get youGotIt => 'Berhasil!';

  @override
  String get nextZombie => 'Zombi berikutnya';

  @override
  String get possibleSolution => 'Salah satu solusi:';

  @override
  String get noKnownSolution => 'Tidak ditemukan solusi untuk pelat ini.';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get gameOver => 'Permainan berakhir';

  @override
  String finalScore(int score) {
    return 'Skor ronde ini: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelat di ronde ini',
      one: '1 pelat di ronde ini',
      zero: 'Tidak ada pelat di ronde ini',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Main lagi';

  @override
  String get allSolved =>
      'Anda telah menyelesaikan semua pelat di level ini. Legendaris!';

  @override
  String get skipped => 'Pelat dilewati';

  @override
  String saveFailed(String error) {
    return 'Tidak dapat menyimpan progres Anda: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Kedua sisi berbeda: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Pelat kosong.';

  @override
  String get errMissingEquals => 'Tambahkan tanda \"=\".';

  @override
  String get errMultipleEquals => 'Gunakan hanya satu tanda \"=\".';

  @override
  String get errEmptySide => 'Kedua sisi \"=\" memerlukan digit.';

  @override
  String get errMissingOperator => 'Dua angka tanpa operator di antaranya.';

  @override
  String get errUnexpectedToken => 'Operator ini berada di tempat yang salah.';

  @override
  String get errMissingOperand => 'Sebuah operator kekurangan angka.';

  @override
  String get errUnclosedBracket => 'Kurung ini tidak pernah ditutup.';

  @override
  String get errUnmatchedClose =>
      'Penutup ini tidak menutup apa pun (atau jenisnya salah).';

  @override
  String get errOperatorNotAllowed =>
      'Operator ini tidak diizinkan di level ini.';

  @override
  String get errDivisionByZero => 'Pembagian dengan nol.';

  @override
  String get errNonIntegerDivision =>
      'Hanya pembagian bulat (habis dibagi) yang diizinkan di level ini.';

  @override
  String get errNegativeSqrt => 'Akar kuadrat dari bilangan negatif.';

  @override
  String get errFactorialNotInteger =>
      'Faktorial hanya berlaku untuk bilangan bulat.';

  @override
  String get errFactorialNegative => 'Faktorial dari bilangan negatif.';

  @override
  String get errFactorialTooLarge => 'Faktorial itu terlalu besar.';

  @override
  String get errPowerUndefined => 'Pangkat ini tidak terdefinisi.';

  @override
  String get errOutOfRange => 'Hasilnya terlalu besar atau terlalu kecil.';

  @override
  String get opPlus => 'Penjumlahan';

  @override
  String get opMinus => 'Pengurangan atau tanda negatif';

  @override
  String get opTimes => 'Perkalian';

  @override
  String get opDivide => 'Pembagian';

  @override
  String get opLparen => 'Kurung buka';

  @override
  String get opRparen => 'Kurung tutup';

  @override
  String get opPower => 'Pangkat (**)';

  @override
  String get opSqrt => 'Akar kuadrat';

  @override
  String get opCbrt => 'Akar kubik';

  @override
  String get opFactorial => 'Faktorial';

  @override
  String get opAbs => 'Nilai mutlak';

  @override
  String get opFloor => 'Pembulatan ke bawah';

  @override
  String get opCeil => 'Pembulatan ke atas';

  @override
  String get opEquals => 'Tanda sama dengan';

  @override
  String get rankingTitle => 'Aula Para Penyintas';

  @override
  String get rankingEmpty => 'Belum ada penyintas. Jadilah yang pertama!';

  @override
  String get you => 'Anda';

  @override
  String pointsShort(int points) {
    return '$points poin';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelat',
      one: '1 pelat',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Pemakaman pelat terselesaikan';

  @override
  String get historyEmpty =>
      'Belum ada pelat yang diselesaikan. Gerombolan sedang menunggu.';

  @override
  String get allLevels => 'Semua';

  @override
  String get withHint => 'dengan petunjuk';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get appearance => 'Tampilan';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themePresets => 'Tema siap pakai';

  @override
  String get presetClassic => 'Klasik';

  @override
  String get presetToxic => 'Beracun';

  @override
  String get presetBloodMoon => 'Bulan darah';

  @override
  String get presetMidnight => 'Tengah malam';

  @override
  String get presetFog => 'Kabut pemakaman';

  @override
  String get presetPumpkin => 'Labu';

  @override
  String get seedColor => 'Warna dasar';

  @override
  String get customColor => 'Warna kustom';

  @override
  String get hue => 'Rona';

  @override
  String get saturation => 'Saturasi';

  @override
  String get fontFamily => 'Font';

  @override
  String get fontSize => 'Ukuran font';

  @override
  String get fontPreview => 'Zombi cepat menyelesaikan 8 1 3 1.';

  @override
  String get game => 'Permainan';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get soundEffectsDesc =>
      'Mati secara default. Tembakan, erangan, dan lonceng.';

  @override
  String get zombieSpeed => 'Kecepatan zombi';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Lambat';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Cepat';

  @override
  String get account => 'Akun';

  @override
  String signedInAs(String email) {
    return 'Masuk sebagai $email';
  }

  @override
  String get nickname => 'Nama panggilan di peringkat';

  @override
  String get save => 'Simpan';

  @override
  String get nicknameSaved => 'Nama panggilan disimpan';

  @override
  String get signOut => 'Keluar';

  @override
  String get resetSettings => 'Pulihkan pengaturan default';

  @override
  String get anonymousSurvivor => 'Penyintas anonim';

  @override
  String get signIn => 'Masuk';

  @override
  String get signInSubtitle => 'Masuk atau buat akun dengan email Anda.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Kata sandi';

  @override
  String get confirmPasswordLabel => 'Konfirmasi kata sandi';

  @override
  String get signInWithGoogle => 'Lanjutkan dengan Google';

  @override
  String get continueAsGuest => 'Main tanpa masuk';

  @override
  String get forgotPassword => 'Lupa kata sandi?';

  @override
  String get resetPasswordSent =>
      'Email pengaturan ulang kata sandi telah dikirim.';

  @override
  String get authInvalidEmail => 'Masukkan alamat email yang valid.';

  @override
  String get authWeakPassword =>
      'Kata sandi harus terdiri dari minimal 6 karakter.';

  @override
  String get authPasswordsMismatch => 'Kata sandi tidak cocok.';

  @override
  String authErrorGeneric(String error) {
    return 'Autentikasi gagal: $error';
  }

  @override
  String get orDivider => 'atau';

  @override
  String get accountTooltip => 'Akun';

  @override
  String get guestModeTitle => 'Mode tamu';

  @override
  String get guestModeDesc =>
      'Progres Anda disimpan di perangkat ini. Masuk untuk menyinkronkan ke cloud dan bergabung dengan peringkat.';

  @override
  String get guestRankingNotice =>
      'Masuk untuk melihat peringkat global dan menyimpan skor Anda di cloud.';

  @override
  String get guestHistoryNotice =>
      'Menampilkan pelat yang diselesaikan di perangkat ini. Masuk untuk menyimpan di cloud.';

  @override
  String get signInToSync => 'Masuk / Buat akun';

  @override
  String get dragHint =>
      'Seret operator ke celah di antara digit, atau ketuk celah lalu pilih satu.';

  @override
  String selectedLanguage(String name) {
    return 'Bahasa: $name';
  }
}
