// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Trudność liczby';

  @override
  String get numberDifficultyAny => 'Dowolna';

  @override
  String get numberDifficultyVeryHard => 'Bardzo trudna';

  @override
  String get numberDifficultyBrutal => 'Ekstremalnie trudna';

  @override
  String get noPlatesForDifficulty =>
      'Brak nierozwiązanych tablic o tej trudności liczby na tym poziomie narzędzi. Wybierz inną kombinację.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Zamień tablicę każdego zombie w prawdziwe równanie, zanim do ciebie dotrze.';

  @override
  String get developedBy => 'Opracowane przez';

  @override
  String groupMember(int index, String name) {
    return 'Członek $index — $name';
  }

  @override
  String get professorCredit =>
      'Na podstawie gry Emplake prof. Waltera Carniellego';

  @override
  String get language => 'Język';

  @override
  String get languageName => 'Polski';

  @override
  String get createAccount => 'Utwórz konto';

  @override
  String get firebaseMissingTitle => 'Firebase nie jest skonfigurowany';

  @override
  String get firebaseMissingBody =>
      'Uruchom \"flutterfire configure\", aby wygenerować plik lib/firebase_options.dart, i uruchom aplikację ponownie.';

  @override
  String firebaseErrorBody(String error) {
    return 'Nie udało się połączyć z Firebase: $error';
  }

  @override
  String get navPlay => 'Graj';

  @override
  String get navRanking => 'Ranking';

  @override
  String get navHistory => 'Cmentarz';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get navHelp => 'Pomoc';

  @override
  String get helpTitle => 'Jak przetrwać';

  @override
  String get helpGoalTitle => 'Cel';

  @override
  String get helpGoalBody =>
      'Każdy zombie niesie tablicę z czterema cyframi. Zachowaj kolejność cyfr oraz dodaj operatory i jeden znak \"=\", aby utworzyć prawdziwe równanie. Przykład: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Wypełnianie tablicy';

  @override
  String get helpBuildBody =>
      'Przeciągnij operatory z pasa z amunicją w luki między cyframi (albo przed nimi/po nich) lub stuknij lukę, aby wycelować (świecący kursor), a następnie stuknij przycisk operatora. Przeciągnij operator na tablicy, aby przenieść go w inną lukę, albo przeciągnij poza tablicę (lub stuknij go), aby go usunąć — możesz też pisać bezpośrednio na klawiaturze. Cyfr nigdy nie wolno łączyć: 1 2 to nie dwanaście. Kolejność działań: × i ÷ przed + i −; √ i ∛ działają tylko na liczbę tuż po nich, a ! tylko na to, co przed nim (√9! = (√9)! = 6). Użyj nawiasów, aby ją zmienić. Silnia ! liczby niecałkowitej używa jej części całkowitej: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Klawiatura (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Wpisuj + - * / ( ) ! = bezpośrednio. ** lub ^ to potęga, s to √, c to ∛, | to wartość bezwzględna, [ ] to podłoga, a { } to sufit. Wpisanie kolejnej cyfry po prostu ją mija. ← → przesuwają kursor, Backspace usuwa, Enter strzela, a Esc czyści.';

  @override
  String get helpLevelsTitle => 'Poziomy';

  @override
  String get helpLevelsBody =>
      'Łatwy ma wszystkie operatory i jako jedyny akceptuje dzielenia niecałkowite, np. 5/2. Średni usuwa podłogę i sufit, Zaawansowany usuwa też potęgę i pierwiastek sześcienny, a Trudny zostawia tylko + - × ÷, nawiasy i wartość bezwzględną.';

  @override
  String get helpScoreTitle => 'Wynik';

  @override
  String get helpScoreBody =>
      'Trudniejsze poziomy dają więcej punktów. Szybkie odpowiedzi i utrzymywanie serii zapewniają bonusy. Podpowiedź kosztuje 75% punktów za tablicę. Możesz pominąć tablicę w dowolnym momencie, ale zombie idzie dalej z miejsca, w którym był, a raz rozwiązana tablica już nie wróci na tym poziomie.';

  @override
  String get close => 'Zamknij';

  @override
  String get chooseBattle => 'Wybierz swoją walkę';

  @override
  String welcomeBack(String name) {
    return 'Witaj ponownie, $name!';
  }

  @override
  String get totalScore => 'Łączny wynik';

  @override
  String get platesSolved => 'Rozwiązane tablice';

  @override
  String get bestStreak => 'Najlepsza seria';

  @override
  String get levelEasy => 'Łatwy';

  @override
  String get levelIntermediate => 'Średni';

  @override
  String get levelAdvanced => 'Zaawansowany';

  @override
  String get levelHard => 'Trudny';

  @override
  String get levelEasyDesc =>
      'Cały arsenał, w tym podłoga, sufit i dzielenie ułamkowe.';

  @override
  String get levelIntermediateDesc =>
      'Pierwiastki, potęgi i silnie. Dzielenia muszą być całkowite.';

  @override
  String get levelAdvancedDesc =>
      'Tylko pierwiastek kwadratowy i silnia. Dzielenia muszą być całkowite.';

  @override
  String get levelHardDesc =>
      'Tylko cztery działania, nawiasy i wartość bezwzględna.';

  @override
  String pointsPerPlate(int points) {
    return '$points pkt za tablicę';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiązano $count tablic',
      many: 'Rozwiązano $count tablic',
      few: 'Rozwiązano $count tablice',
      one: 'Rozwiązano 1 tablicę',
      zero: 'Nie rozwiązano jeszcze żadnej tablicy',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Walcz';

  @override
  String get loadingGraveyard => 'Wykopywanie nierozwiązanych tablic…';

  @override
  String loadError(String error) {
    return 'Nie udało się wczytać twoich danych: $error';
  }

  @override
  String get retry => 'Ponów';

  @override
  String get score => 'Wynik';

  @override
  String streak(int count) {
    return 'Seria ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozostało $count żyć',
      many: 'Pozostało $count żyć',
      few: 'Pozostały $count życia',
      one: 'Pozostało 1 życie',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Tryb zen: zombie na ciebie czeka';

  @override
  String get fire => 'Sprawdź (Enter)';

  @override
  String get clear => 'Wyczyść';

  @override
  String get skip => 'Pomiń';

  @override
  String get hint => 'Podpowiedź';

  @override
  String get backToLevels => 'Wróć do poziomów';

  @override
  String get soundOn => 'Włącz dźwięk';

  @override
  String get soundOff => 'Wyłącz dźwięk';

  @override
  String get aimHint =>
      'Stuknij lukę, aby wycelować · stuknij operator, aby go załadować · stuknij operator na tablicy, aby go usunąć';

  @override
  String get verifyTooltip =>
      'Sprawdź, czy obie strony są równe, i strzel do zombie (Enter)';

  @override
  String get latexPreview => 'Podgląd LaTeX';

  @override
  String get yourEquation => 'Twoje równanie';

  @override
  String plateLabel(String number) {
    return 'Tablica $number';
  }

  @override
  String get hintTitle => 'Wyrocznia szepcze…';

  @override
  String get hintCost =>
      'Użycie podpowiedzi zmniejsza nagrodę za tę tablicę o 75%.';

  @override
  String get hintThinking => 'Konsultacja z wyrocznią…';

  @override
  String get hintNone =>
      'Nawet wyrocznia nie znalazła odpowiedzi. To może być jedna z naprawdę trudnych tablic — rozważ jej pominięcie.';

  @override
  String get showHint => 'Odkryj';

  @override
  String get cancel => 'Anuluj';

  @override
  String headshot(int points) {
    return 'Strzał w głowę! +$points';
  }

  @override
  String get zombieGotYou => 'Zombie cię dopadł!';

  @override
  String get youGotIt => 'Trafione!';

  @override
  String get nextZombie => 'Następny zombie';

  @override
  String get possibleSolution => 'Przykładowe rozwiązanie:';

  @override
  String get noKnownSolution => 'Nie znaleziono rozwiązania dla tej tablicy.';

  @override
  String get continueLabel => 'Kontynuuj';

  @override
  String get gameOver => 'Koniec gry';

  @override
  String finalScore(int score) {
    return 'Wynik podejścia: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tablic w tym podejściu',
      many: '$count tablic w tym podejściu',
      few: '$count tablice w tym podejściu',
      one: '1 tablica w tym podejściu',
      zero: 'Brak tablic w tym podejściu',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Zagraj ponownie';

  @override
  String get allSolved =>
      'Rozwiązałeś wszystkie tablice na tym poziomie. Legendarne!';

  @override
  String get skipped => 'Pominięto tablicę';

  @override
  String saveFailed(String error) {
    return 'Nie udało się zapisać postępów: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Obie strony się różnią: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Tablica jest pusta.';

  @override
  String get errMissingEquals => 'Dodaj znak \"=\".';

  @override
  String get errMultipleEquals => 'Użyj tylko jednego znaku \"=\".';

  @override
  String get errEmptySide => 'Obie strony znaku \"=\" potrzebują cyfr.';

  @override
  String get errMissingOperator => 'Dwie liczby bez operatora między nimi.';

  @override
  String get errUnexpectedToken => 'Ten operator jest w złym miejscu.';

  @override
  String get errMissingOperand => 'Operatorowi brakuje liczby.';

  @override
  String get errUnclosedBracket => 'Ten nawias nigdy nie został zamknięty.';

  @override
  String get errUnmatchedClose =>
      'Ten nawias zamykający niczego nie zamyka (albo jest złego typu).';

  @override
  String get errOperatorNotAllowed =>
      'Ten operator jest niedozwolony na tym poziomie.';

  @override
  String get errDivisionByZero => 'Dzielenie przez zero.';

  @override
  String get errNonIntegerDivision =>
      'Na tym poziomie dozwolone jest tylko dzielenie całkowite (bez reszty).';

  @override
  String get errNegativeSqrt => 'Pierwiastek kwadratowy z liczby ujemnej.';

  @override
  String get errFactorialNotInteger =>
      'Silnia działa tylko dla liczb całkowitych.';

  @override
  String get errFactorialNegative => 'Silnia z liczby ujemnej.';

  @override
  String get errFactorialTooLarge => 'Ta silnia jest zbyt duża.';

  @override
  String get errPowerUndefined => 'Ta potęga jest nieokreślona.';

  @override
  String get errOutOfRange => 'Wynik jest zbyt duży lub zbyt mały.';

  @override
  String get opPlus => 'Dodawanie';

  @override
  String get opMinus => 'Odejmowanie lub znak minus';

  @override
  String get opTimes => 'Mnożenie';

  @override
  String get opDivide => 'Dzielenie';

  @override
  String get opLparen => 'Nawias otwierający';

  @override
  String get opRparen => 'Nawias zamykający';

  @override
  String get opPower => 'Potęga (**)';

  @override
  String get opSqrt => 'Pierwiastek kwadratowy';

  @override
  String get opCbrt => 'Pierwiastek sześcienny';

  @override
  String get opFactorial => 'Silnia';

  @override
  String get opAbs => 'Wartość bezwzględna';

  @override
  String get opFloor => 'Podłoga';

  @override
  String get opCeil => 'Sufit';

  @override
  String get opEquals => 'Znak równości';

  @override
  String get rankingTitle => 'Sala Ocalałych';

  @override
  String get rankingEmpty => 'Nie ma jeszcze ocalałych. Bądź pierwszy!';

  @override
  String get you => 'Ty';

  @override
  String pointsShort(int points) {
    return '$points pkt';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tablic',
      many: '$count tablic',
      few: '$count tablice',
      one: '1 tablica',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Cmentarz rozwiązanych tablic';

  @override
  String get historyEmpty =>
      'Nie rozwiązano jeszcze żadnej tablicy. Horda czeka.';

  @override
  String get allLevels => 'Wszystkie';

  @override
  String get withHint => 'z podpowiedzią';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get appearance => 'Wygląd';

  @override
  String get themeMode => 'Motyw';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themePresets => 'Gotowe motywy';

  @override
  String get presetClassic => 'Klasyczny';

  @override
  String get presetToxic => 'Toksyczny';

  @override
  String get presetBloodMoon => 'Krwawy księżyc';

  @override
  String get presetMidnight => 'Północ';

  @override
  String get presetFog => 'Mgła cmentarna';

  @override
  String get presetPumpkin => 'Dynia';

  @override
  String get seedColor => 'Kolor bazowy';

  @override
  String get customColor => 'Własny kolor';

  @override
  String get hue => 'Odcień';

  @override
  String get saturation => 'Nasycenie';

  @override
  String get fontFamily => 'Czcionka';

  @override
  String get fontSize => 'Rozmiar czcionki';

  @override
  String get fontPreview => 'Szybki zombie rozwiązuje 8 1 3 1.';

  @override
  String get game => 'Gra';

  @override
  String get soundEffects => 'Efekty dźwiękowe';

  @override
  String get soundEffectsDesc =>
      'Domyślnie wyłączone. Strzały, jęki i dzwonki.';

  @override
  String get zombieSpeed => 'Prędkość zombie';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Wolna';

  @override
  String get speedNormal => 'Normalna';

  @override
  String get speedFast => 'Szybka';

  @override
  String get account => 'Konto';

  @override
  String signedInAs(String email) {
    return 'Zalogowano jako $email';
  }

  @override
  String get nickname => 'Pseudonim wyświetlany w rankingu';

  @override
  String get save => 'Zapisz';

  @override
  String get nicknameSaved => 'Zapisano pseudonim';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get resetSettings => 'Przywróć ustawienia domyślne';

  @override
  String get anonymousSurvivor => 'Anonimowy ocalały';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signInSubtitle =>
      'Zaloguj się lub utwórz konto za pomocą adresu e-mail.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get confirmPasswordLabel => 'Potwierdź hasło';

  @override
  String get signInWithGoogle => 'Kontynuuj przez Google';

  @override
  String get continueAsGuest => 'Graj bez logowania';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get resetPasswordSent => 'Wysłano e-mail do resetowania hasła.';

  @override
  String get authInvalidEmail => 'Wpisz prawidłowy adres e-mail.';

  @override
  String get authWeakPassword => 'Hasło musi mieć co najmniej 6 znaków.';

  @override
  String get authPasswordsMismatch => 'Hasła nie są zgodne.';

  @override
  String authErrorGeneric(String error) {
    return 'Logowanie nie powiodło się: $error';
  }

  @override
  String get orDivider => 'lub';

  @override
  String get accountTooltip => 'Konto';

  @override
  String get guestModeTitle => 'Tryb gościa';

  @override
  String get guestModeDesc =>
      'Twoje postępy są zapisywane na tym urządzeniu. Zaloguj się, aby zsynchronizować je w chmurze i dołączyć do rankingu.';

  @override
  String get guestRankingNotice =>
      'Zaloguj się, aby zobaczyć globalny ranking i zapisać swój wynik w chmurze.';

  @override
  String get guestHistoryNotice =>
      'Wyświetlanie tablic rozwiązanych na tym urządzeniu. Zaloguj się, aby zapisywać w chmurze.';

  @override
  String get signInToSync => 'Zaloguj się / Utwórz konto';

  @override
  String get dragHint =>
      'Przeciągnij operatory w luki między cyframi albo stuknij lukę i wybierz operator.';

  @override
  String selectedLanguage(String name) {
    return 'Język: $name';
  }
}
