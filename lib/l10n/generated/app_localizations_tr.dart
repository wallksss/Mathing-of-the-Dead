// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Sayı zorluğu';

  @override
  String get numberDifficultyAny => 'Herhangi';

  @override
  String get numberDifficultyVeryHard => 'Çok zor';

  @override
  String get numberDifficultyBrutal => 'Aşırı zor';

  @override
  String get noPlatesForDifficulty =>
      'Bu araç seviyesinde bu sayı zorluğuna sahip çözülmemiş plaka yok. Başka bir kombinasyon seçin.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Zombiler sana ulaşmadan önce her birinin plakasını doğru bir denkleme dönüştür.';

  @override
  String get developedBy => 'Geliştiren';

  @override
  String groupMember(int index, String name) {
    return 'Üye $index — $name';
  }

  @override
  String get professorCredit =>
      'Prof. Walter Carnielli\'nin Emplake oyunundan uyarlanmıştır';

  @override
  String get language => 'Dil';

  @override
  String get languageName => 'Türkçe';

  @override
  String get createAccount => 'Hesap oluştur';

  @override
  String get firebaseMissingTitle => 'Firebase yapılandırılmamış';

  @override
  String get firebaseMissingBody =>
      'lib/firebase_options.dart dosyasını oluşturmak için \"flutterfire configure\" komutunu çalıştırın ve uygulamayı yeniden başlatın.';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase\'e bağlanılamadı: $error';
  }

  @override
  String get navPlay => 'Oyna';

  @override
  String get navRanking => 'Sıralama';

  @override
  String get navHistory => 'Mezarlık';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get navHelp => 'Yardım';

  @override
  String get helpTitle => 'Nasıl hayatta kalınır';

  @override
  String get helpGoalTitle => 'Amaç';

  @override
  String get helpGoalBody =>
      'Her zombi dört rakamlı bir plaka taşır. Rakamların sırasını koruyun ve doğru bir denklem kurmak için işleçler ile bir \"=\" işareti ekleyin. Örnek: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Plakayı doldurma';

  @override
  String get helpBuildBody =>
      'Mühimmat kemerinden işleçleri rakamların arasındaki boşluklara (veya öncesine/sonrasına) sürükleyin ya da nişan almak için bir boşluğa dokunun (parlayan imleç) ve bir işleç düğmesine dokunun. Plakadaki bir işleci başka bir boşluğa taşımak için sürükleyin ya da kaldırmak için plakanın dışına sürükleyin (veya üzerine dokunun) — klavyenizden doğrudan da yazabilirsiniz. Rakamlar asla birleştirilemez: 1 2 on iki değildir. İşlem önceliği: × ve ÷, + ve −\'den önce gelir; √ ve ∛ yalnızca hemen ardından gelen sayıya, ! ise yalnızca kendinden önce gelene uygulanır (√9! = (√9)! = 6). Sırayı değiştirmek için parantez kullanın. Tam sayı olmayan bir sayının ! işlemi tam kısmını kullanır: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Klavye (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = tuşlarını doğrudan yazın. ** veya ^ üs alma, s √, c ∛, | mutlak değer, [ ] taban (aşağı yuvarlama) ve { } tavan (yukarı yuvarlama) içindir. Sonraki rakamı yazmak onun üzerinden geçer. ← → imleci hareket ettirir, Backspace siler, Enter ateş eder ve Esc temizler.';

  @override
  String get helpLevelsTitle => 'Seviyeler';

  @override
  String get helpLevelsBody =>
      'Kolay seviyesinde tüm işleçler vardır ve 5/2 gibi tam olmayan bölmeleri kabul eden tek seviyedir. Orta taban ve tavanı kaldırır, İleri üs ve küpkökü de kaldırır, Zor ise yalnızca + - × ÷, parantezler ve mutlak değeri bırakır.';

  @override
  String get helpScoreTitle => 'Puan';

  @override
  String get helpScoreBody =>
      'Daha zor seviyeler daha fazla puan kazandırır. Hızlı yanıt vermek ve seri yakalamak bonus verir. İpucu kullanmak plakanın puanının %75\'ine mal olur. İstediğiniz zaman bir plakayı atlayabilirsiniz ancak zombi kaldığı yerden gelmeye devam eder ve çözülen bir plaka o seviyede bir daha çıkmaz.';

  @override
  String get close => 'Kapat';

  @override
  String get chooseBattle => 'Savaşını seç';

  @override
  String welcomeBack(String name) {
    return 'Tekrar hoş geldin, $name!';
  }

  @override
  String get totalScore => 'Toplam puan';

  @override
  String get platesSolved => 'Çözülen plakalar';

  @override
  String get bestStreak => 'En iyi seri';

  @override
  String get levelEasy => 'Kolay';

  @override
  String get levelIntermediate => 'Orta';

  @override
  String get levelAdvanced => 'İleri';

  @override
  String get levelHard => 'Zor';

  @override
  String get levelEasyDesc =>
      'Taban, tavan ve kesirli bölme dahil tüm cephane.';

  @override
  String get levelIntermediateDesc =>
      'Kökler, üsler ve faktöriyeller. Bölmeler tam olmalıdır.';

  @override
  String get levelAdvancedDesc =>
      'Yalnızca karekök ve faktöriyel. Bölmeler tam olmalıdır.';

  @override
  String get levelHardDesc => 'Sadece dört işlem, parantezler ve mutlak değer.';

  @override
  String pointsPerPlate(int points) {
    return 'Plaka başına $points puan';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaka çözüldü',
      one: '1 plaka çözüldü',
      zero: 'Henüz çözülen plaka yok',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Savaş';

  @override
  String get loadingGraveyard => 'Çözülmemiş plakalar kazılıyor…';

  @override
  String loadError(String error) {
    return 'Verileriniz yüklenemedi: $error';
  }

  @override
  String get retry => 'Tekrar dene';

  @override
  String get score => 'Puan';

  @override
  String streak(int count) {
    return 'Seri ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count can kaldı',
      one: '1 can kaldı',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Zen modu: zombi seni bekliyor';

  @override
  String get fire => 'Doğrula (Enter)';

  @override
  String get clear => 'Temizle';

  @override
  String get skip => 'Atla';

  @override
  String get hint => 'İpucu';

  @override
  String get backToLevels => 'Seviyelere dön';

  @override
  String get soundOn => 'Sesi aç';

  @override
  String get soundOff => 'Sesi kapat';

  @override
  String get aimHint =>
      'Nişan almak için boşluğa dokun · yerleştirmek için işlece dokun · kaldırmak için plakadaki işlece dokun';

  @override
  String get verifyTooltip =>
      'İki tarafın eşit olup olmadığını kontrol et ve zombiye ateş et (Enter)';

  @override
  String get latexPreview => 'LaTeX önizlemesi';

  @override
  String get yourEquation => 'Denklemin';

  @override
  String plateLabel(String number) {
    return 'Plaka $number';
  }

  @override
  String get hintTitle => 'Kâhin fısıldıyor…';

  @override
  String get hintCost => 'İpucu kullanmak bu plakanın ödülünü %75 azaltır.';

  @override
  String get hintThinking => 'Kâhine danışılıyor…';

  @override
  String get hintNone =>
      'Kâhin bile bir yanıt bulamadı. Bu gerçekten zor plakalardan biri olabilir — atlamayı düşünebilirsin.';

  @override
  String get showHint => 'Göster';

  @override
  String get cancel => 'İptal';

  @override
  String headshot(int points) {
    return 'Tam isabet! +$points';
  }

  @override
  String get zombieGotYou => 'Zombi seni yakaladı!';

  @override
  String get youGotIt => 'Doğru bildin!';

  @override
  String get nextZombie => 'Sonraki zombi';

  @override
  String get possibleSolution => 'Olası bir çözüm:';

  @override
  String get noKnownSolution => 'Bu plaka için bir çözüm bulunamadı.';

  @override
  String get continueLabel => 'Devam et';

  @override
  String get gameOver => 'Oyun bitti';

  @override
  String finalScore(int score) {
    return 'Tur puanı: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu turda $count plaka',
      one: 'Bu turda 1 plaka',
      zero: 'Bu turda plaka yok',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Tekrar oyna';

  @override
  String get allSolved => 'Bu seviyedeki tüm plakaları çözdün. Efsanevi!';

  @override
  String get skipped => 'Plaka atlandı';

  @override
  String saveFailed(String error) {
    return 'İlerlemeniz kaydedilemedi: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'İki taraf farklı: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Plaka boş.';

  @override
  String get errMissingEquals => 'Bir \"=\" işareti ekleyin.';

  @override
  String get errMultipleEquals => 'Yalnızca bir tane \"=\" işareti kullanın.';

  @override
  String get errEmptySide =>
      '\"=\" işaretinin her iki tarafında da rakamlar olmalıdır.';

  @override
  String get errMissingOperator => 'Aralarında işleç olmayan iki sayı var.';

  @override
  String get errUnexpectedToken => 'Bu işleç yanlış yerde.';

  @override
  String get errMissingOperand => 'Bir işlecin sayısı eksik.';

  @override
  String get errUnclosedBracket => 'Bu parantez hiç kapatılmamış.';

  @override
  String get errUnmatchedClose =>
      'Bu kapatma parantezi hiçbir şeyi kapatmıyor (veya yanlış türde).';

  @override
  String get errOperatorNotAllowed => 'Bu seviyede bu işlece izin verilmiyor.';

  @override
  String get errDivisionByZero => 'Sıfıra bölme.';

  @override
  String get errNonIntegerDivision =>
      'Bu seviyede yalnızca tam (kalansız) bölmelere izin verilir.';

  @override
  String get errNegativeSqrt => 'Negatif sayının karekökü.';

  @override
  String get errFactorialNotInteger =>
      'Faktöriyel yalnızca tam sayılarla çalışır.';

  @override
  String get errFactorialNegative => 'Negatif sayının faktöriyeli.';

  @override
  String get errFactorialTooLarge => 'Bu faktöriyel çok büyük.';

  @override
  String get errPowerUndefined => 'Bu üs tanımsız.';

  @override
  String get errOutOfRange => 'Sonuç çok büyük veya çok küçük.';

  @override
  String get opPlus => 'Toplama';

  @override
  String get opMinus => 'Çıkarma veya eksi işareti';

  @override
  String get opTimes => 'Çarpma';

  @override
  String get opDivide => 'Bölme';

  @override
  String get opLparen => 'Parantez aç';

  @override
  String get opRparen => 'Parantez kapat';

  @override
  String get opPower => 'Üs alma (**)';

  @override
  String get opSqrt => 'Karekök';

  @override
  String get opCbrt => 'Küpkök';

  @override
  String get opFactorial => 'Faktöriyel';

  @override
  String get opAbs => 'Mutlak değer';

  @override
  String get opFloor => 'Taban';

  @override
  String get opCeil => 'Tavan';

  @override
  String get opEquals => 'Eşittir işareti';

  @override
  String get rankingTitle => 'Hayatta Kalanlar Salonu';

  @override
  String get rankingEmpty => 'Henüz hayatta kalan yok. İlk sen ol!';

  @override
  String get you => 'Sen';

  @override
  String pointsShort(int points) {
    return '$points puan';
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
  String get historyTitle => 'Çözülen plakalar mezarlığı';

  @override
  String get historyEmpty => 'Henüz çözülen plaka yok. Sürü bekliyor.';

  @override
  String get allLevels => 'Tümü';

  @override
  String get withHint => 'ipucu ile';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get appearance => 'Görünüm';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themePresets => 'Hazır temalar';

  @override
  String get presetClassic => 'Klasik';

  @override
  String get presetToxic => 'Toksik';

  @override
  String get presetBloodMoon => 'Kanlı ay';

  @override
  String get presetMidnight => 'Gece yarısı';

  @override
  String get presetFog => 'Mezarlık sisi';

  @override
  String get presetPumpkin => 'Bal kabağı';

  @override
  String get seedColor => 'Ana renk';

  @override
  String get customColor => 'Özel renk';

  @override
  String get hue => 'Ton';

  @override
  String get saturation => 'Doygunluk';

  @override
  String get fontFamily => 'Yazı tipi';

  @override
  String get fontSize => 'Yazı tipi boyutu';

  @override
  String get fontPreview => 'Hızlı zombi 8 1 3 1\'i çözer.';

  @override
  String get game => 'Oyun';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get soundEffectsDesc =>
      'Varsayılan olarak kapalı. Silah sesleri, inlemeler ve çanlar.';

  @override
  String get zombieSpeed => 'Zombi hızı';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Yavaş';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Hızlı';

  @override
  String get account => 'Hesap';

  @override
  String signedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get nickname => 'Sıralamada gösterilen takma ad';

  @override
  String get save => 'Kaydet';

  @override
  String get nicknameSaved => 'Takma ad kaydedildi';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get resetSettings => 'Varsayılan ayarları geri yükle';

  @override
  String get anonymousSurvivor => 'Adsız hayatta kalan';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get signInSubtitle =>
      'E-postanızla giriş yapın veya bir hesap oluşturun.';

  @override
  String get emailLabel => 'E-posta';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get confirmPasswordLabel => 'Şifreyi onayla';

  @override
  String get signInWithGoogle => 'Google ile devam et';

  @override
  String get continueAsGuest => 'Giriş yapmadan oyna';

  @override
  String get forgotPassword => 'Şifremi unuttum';

  @override
  String get resetPasswordSent => 'Şifre sıfırlama e-postası gönderildi.';

  @override
  String get authInvalidEmail => 'Geçerli bir e-posta adresi girin.';

  @override
  String get authWeakPassword => 'Şifre en az 6 karakter olmalıdır.';

  @override
  String get authPasswordsMismatch => 'Şifreler eşleşmiyor.';

  @override
  String authErrorGeneric(String error) {
    return 'Kimlik doğrulama başarısız: $error';
  }

  @override
  String get orDivider => 'veya';

  @override
  String get accountTooltip => 'Hesap';

  @override
  String get guestModeTitle => 'Misafir modu';

  @override
  String get guestModeDesc =>
      'İlerlemeniz bu cihaza kaydedilir. Bulutla eşitlemek ve sıralamaya katılmak için giriş yapın.';

  @override
  String get guestRankingNotice =>
      'Küresel sıralamayı görmek ve puanınızı buluta kaydetmek için giriş yapın.';

  @override
  String get guestHistoryNotice =>
      'Bu cihazda çözülen plakalar gösteriliyor. Buluta kaydetmek için giriş yapın.';

  @override
  String get signInToSync => 'Giriş yap / Hesap oluştur';

  @override
  String get dragHint =>
      'İşleçleri rakamların arasındaki boşluklara sürükleyin veya bir boşluğa dokunup seçin.';

  @override
  String selectedLanguage(String name) {
    return 'Dil: $name';
  }
}
