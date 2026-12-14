// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Zahlenschwierigkeit';

  @override
  String get numberDifficultyAny => 'Alle';

  @override
  String get numberDifficultyVeryHard => 'Sehr schwer';

  @override
  String get numberDifficultyBrutal => 'Extrem schwer';

  @override
  String get noPlatesForDifficulty =>
      'Keine ungelöste Plakette mit dieser Zahlenschwierigkeit auf diesem Werkzeug-Niveau. Wählen Sie eine andere Kombination.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Verwandle das Kennzeichen jedes Zombies in eine wahre Gleichung, bevor er dich erreicht.';

  @override
  String get developedBy => 'Entwickelt von';

  @override
  String groupMember(int index, String name) {
    return 'Mitglied $index — $name';
  }

  @override
  String get professorCredit =>
      'Basierend auf Emplake von Prof. Walter Carnielli';

  @override
  String get language => 'Sprache';

  @override
  String get languageName => 'Deutsch';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get firebaseMissingTitle => 'Firebase ist nicht konfiguriert';

  @override
  String get firebaseMissingBody =>
      'Führe \"flutterfire configure\" aus, um lib/firebase_options.dart zu erzeugen, und starte die App neu.';

  @override
  String firebaseErrorBody(String error) {
    return 'Verbindung zu Firebase fehlgeschlagen: $error';
  }

  @override
  String get navPlay => 'Spielen';

  @override
  String get navRanking => 'Rangliste';

  @override
  String get navHistory => 'Friedhof';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get helpTitle => 'So überlebst du';

  @override
  String get helpGoalTitle => 'Ziel';

  @override
  String get helpGoalBody =>
      'Jeder Zombie trägt ein Kennzeichen mit vier Ziffern. Behalte die Reihenfolge der Ziffern bei und füge Operatoren sowie ein \"=\" hinzu, um eine wahre Gleichung zu bilden. Beispiel: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Kennzeichen laden';

  @override
  String get helpBuildBody =>
      'Ziehe Operatoren aus dem Munitionsgürtel in die Lücken zwischen den Ziffern (oder davor/dahinter), oder tippe auf eine Lücke zum Zielen (leuchtender Cursor) und dann auf eine Operatortaste. Ziehe einen Operator auf dem Kennzeichen in eine andere Lücke oder ziehe ihn vom Kennzeichen herunter (oder tippe ihn an), um ihn zu entfernen — du kannst auch direkt auf deiner Tastatur tippen. Ziffern lassen sich niemals zusammenfügen: 1 2 ist nicht zwölf. Rangfolge: × und ÷ kommen vor + und −; √ und ∛ wirken nur auf die Zahl direkt dahinter und ! nur auf das, was davor steht (√9! = (√9)! = 6). Nutze Klammern, um das zu ändern. Das ! einer Nicht-Ganzzahl verwendet ihren ganzzahligen Anteil: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Tastatur (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Tippe + - * / ( ) ! = direkt. ** oder ^ ist eine Potenz, s ist √, c ist ∛, | ist der Betrag, [ ] ist Abrunden und { } ist Aufrunden. Das Tippen der nächsten Ziffer springt einfach über sie hinweg. ← → bewegen den Cursor, Backspace löscht, Enter feuert und Esc leert.';

  @override
  String get helpLevelsTitle => 'Stufen';

  @override
  String get helpLevelsBody =>
      'Leicht enthält alle Operatoren und erlaubt als einzige Stufe nicht-ganzzahlige Divisionen wie 5/2. Mittel entfernt Abrunden und Aufrunden, Fortgeschritten entfernt außerdem Potenzen und die Kubikwurzel, und Schwer behält nur + - × ÷, Klammern und den Betrag.';

  @override
  String get helpScoreTitle => 'Punkte';

  @override
  String get helpScoreBody =>
      'Schwerere Stufen bringen mehr Punkte. Schnelles Antworten und eine Serie geben Boni. Ein Hinweis kostet 75% der Punkte des Kennzeichens. Du kannst ein Kennzeichen jederzeit überspringen, aber der Zombie kommt von seiner aktuellen Position weiter, und ein gelöstes Kennzeichen erscheint in dieser Stufe nie wieder.';

  @override
  String get close => 'Schließen';

  @override
  String get chooseBattle => 'Wähle deinen Kampf';

  @override
  String welcomeBack(String name) {
    return 'Willkommen zurück, $name!';
  }

  @override
  String get totalScore => 'Gesamtpunkte';

  @override
  String get platesSolved => 'Gelöste Kennzeichen';

  @override
  String get bestStreak => 'Beste Serie';

  @override
  String get levelEasy => 'Leicht';

  @override
  String get levelIntermediate => 'Mittel';

  @override
  String get levelAdvanced => 'Fortgeschritten';

  @override
  String get levelHard => 'Schwer';

  @override
  String get levelEasyDesc =>
      'Das gesamte Arsenal, inklusive Abrunden, Aufrunden und Bruchdivision.';

  @override
  String get levelIntermediateDesc =>
      'Wurzeln, Potenzen und Fakultäten. Divisionen müssen aufgehen.';

  @override
  String get levelAdvancedDesc =>
      'Nur Quadratwurzel und Fakultät. Divisionen müssen aufgehen.';

  @override
  String get levelHardDesc =>
      'Nur die vier Grundrechenarten, Klammern und der Betrag.';

  @override
  String pointsPerPlate(int points) {
    return '$points Pkt. pro Kennzeichen';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kennzeichen gelöst',
      one: '1 Kennzeichen gelöst',
      zero: 'Noch kein Kennzeichen gelöst',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Kämpfen';

  @override
  String get loadingGraveyard => 'Ungelöste Kennzeichen werden ausgegraben…';

  @override
  String loadError(String error) {
    return 'Deine Daten konnten nicht geladen werden: $error';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get score => 'Punkte';

  @override
  String streak(int count) {
    return 'Serie ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Leben',
      one: 'Noch 1 Leben',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Zen-Modus: Der Zombie wartet auf dich';

  @override
  String get fire => 'Prüfen (Enter)';

  @override
  String get clear => 'Leeren';

  @override
  String get skip => 'Überspringen';

  @override
  String get hint => 'Hinweis';

  @override
  String get backToLevels => 'Zurück zu den Stufen';

  @override
  String get soundOn => 'Ton einschalten';

  @override
  String get soundOff => 'Ton ausschalten';

  @override
  String get aimHint =>
      'Tippe auf eine Lücke zum Zielen · tippe auf einen Operator zum Laden · tippe auf einen Operator auf dem Kennzeichen zum Entfernen';

  @override
  String get verifyTooltip =>
      'Prüfen, ob beide Seiten gleich sind, und auf den Zombie feuern (Enter)';

  @override
  String get latexPreview => 'LaTeX-Vorschau';

  @override
  String get yourEquation => 'Deine Gleichung';

  @override
  String plateLabel(String number) {
    return 'Kennzeichen $number';
  }

  @override
  String get hintTitle => 'Das Orakel flüstert…';

  @override
  String get hintCost =>
      'Ein Hinweis verringert die Belohnung dieses Kennzeichens um 75%.';

  @override
  String get hintThinking => 'Das Orakel wird befragt…';

  @override
  String get hintNone =>
      'Selbst das Orakel konnte keine Antwort finden. Dies könnte eines der wirklich schweren Kennzeichen sein — erwäge es zu überspringen.';

  @override
  String get showHint => 'Aufdecken';

  @override
  String get cancel => 'Abbrechen';

  @override
  String headshot(int points) {
    return 'Kopfschuss! +$points';
  }

  @override
  String get zombieGotYou => 'Der Zombie hat dich erwischt!';

  @override
  String get youGotIt => 'Geschafft!';

  @override
  String get nextZombie => 'Nächster Zombie';

  @override
  String get possibleSolution => 'Eine mögliche Lösung:';

  @override
  String get noKnownSolution =>
      'Für dieses Kennzeichen wurde keine Lösung gefunden.';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get gameOver => 'Spiel vorbei';

  @override
  String finalScore(int score) {
    return 'Rundenpunkte: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kennzeichen in dieser Runde',
      one: '1 Kennzeichen in dieser Runde',
      zero: 'Keine Kennzeichen in dieser Runde',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Nochmal spielen';

  @override
  String get allSolved =>
      'Du hast jedes Kennzeichen dieser Stufe gelöst. Legendär!';

  @override
  String get skipped => 'Kennzeichen übersprungen';

  @override
  String saveFailed(String error) {
    return 'Dein Fortschritt konnte nicht gespeichert werden: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Beide Seiten unterscheiden sich: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Das Kennzeichen ist leer.';

  @override
  String get errMissingEquals => 'Füge ein \"=\"-Zeichen hinzu.';

  @override
  String get errMultipleEquals => 'Verwende nur ein \"=\"-Zeichen.';

  @override
  String get errEmptySide => 'Beide Seiten des \"=\" benötigen Ziffern.';

  @override
  String get errMissingOperator => 'Zwei Zahlen ohne Operator dazwischen.';

  @override
  String get errUnexpectedToken =>
      'Dieser Operator steht an der falschen Stelle.';

  @override
  String get errMissingOperand => 'Einem Operator fehlt seine Zahl.';

  @override
  String get errUnclosedBracket => 'Diese Klammer wurde nie geschlossen.';

  @override
  String get errUnmatchedClose =>
      'Diese schließende Klammer schließt nichts (oder die falsche Art).';

  @override
  String get errOperatorNotAllowed =>
      'Dieser Operator ist auf dieser Stufe nicht erlaubt.';

  @override
  String get errDivisionByZero => 'Division durch Null.';

  @override
  String get errNonIntegerDivision =>
      'Auf dieser Stufe sind nur ganzzahlige Divisionen ohne Rest erlaubt.';

  @override
  String get errNegativeSqrt => 'Quadratwurzel einer negativen Zahl.';

  @override
  String get errFactorialNotInteger =>
      'Die Fakultät funktioniert nur mit ganzen Zahlen.';

  @override
  String get errFactorialNegative => 'Fakultät einer negativen Zahl.';

  @override
  String get errFactorialTooLarge => 'Diese Fakultät ist zu groß.';

  @override
  String get errPowerUndefined => 'Diese Potenz ist nicht definiert.';

  @override
  String get errOutOfRange => 'Das Ergebnis ist zu groß oder zu klein.';

  @override
  String get opPlus => 'Addition';

  @override
  String get opMinus => 'Subtraktion oder Minuszeichen';

  @override
  String get opTimes => 'Multiplikation';

  @override
  String get opDivide => 'Division';

  @override
  String get opLparen => 'Öffnende Klammer';

  @override
  String get opRparen => 'Schließende Klammer';

  @override
  String get opPower => 'Potenz (**)';

  @override
  String get opSqrt => 'Quadratwurzel';

  @override
  String get opCbrt => 'Kubikwurzel';

  @override
  String get opFactorial => 'Fakultät';

  @override
  String get opAbs => 'Betrag';

  @override
  String get opFloor => 'Abrunden (Floor)';

  @override
  String get opCeil => 'Aufrunden (Ceil)';

  @override
  String get opEquals => 'Gleichheitszeichen';

  @override
  String get rankingTitle => 'Halle der Überlebenden';

  @override
  String get rankingEmpty => 'Noch keine Überlebenden. Sei der Erste!';

  @override
  String get you => 'Du';

  @override
  String pointsShort(int points) {
    return '$points Pkt.';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kennzeichen',
      one: '1 Kennzeichen',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Friedhof gelöster Kennzeichen';

  @override
  String get historyEmpty => 'Noch keine Kennzeichen gelöst. Die Horde wartet.';

  @override
  String get allLevels => 'Alle';

  @override
  String get withHint => 'mit Hinweis';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get themeMode => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themePresets => 'Vorgefertigte Designs';

  @override
  String get presetClassic => 'Klassisch';

  @override
  String get presetToxic => 'Toxisch';

  @override
  String get presetBloodMoon => 'Blutmond';

  @override
  String get presetMidnight => 'Mitternacht';

  @override
  String get presetFog => 'Friedhofsnebel';

  @override
  String get presetPumpkin => 'Kürbis';

  @override
  String get seedColor => 'Grundfarbe';

  @override
  String get customColor => 'Eigene Farbe';

  @override
  String get hue => 'Farbton';

  @override
  String get saturation => 'Sättigung';

  @override
  String get fontFamily => 'Schriftart';

  @override
  String get fontSize => 'Schriftgröße';

  @override
  String get fontPreview => 'Der flinke Zombie löst 8 1 3 1.';

  @override
  String get game => 'Spiel';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get soundEffectsDesc =>
      'Standardmäßig aus. Schüsse, Stöhnen und Glocken.';

  @override
  String get zombieSpeed => 'Zombie-Geschwindigkeit';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Langsam';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Schnell';

  @override
  String get account => 'Konto';

  @override
  String signedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get nickname => 'Spitzname in der Rangliste';

  @override
  String get save => 'Speichern';

  @override
  String get nicknameSaved => 'Spitzname gespeichert';

  @override
  String get signOut => 'Abmelden';

  @override
  String get resetSettings => 'Standardeinstellungen wiederherstellen';

  @override
  String get anonymousSurvivor => 'Anonymer Überlebender';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signInSubtitle =>
      'Melde dich mit deiner E-Mail an oder erstelle ein Konto.';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get confirmPasswordLabel => 'Passwort bestätigen';

  @override
  String get signInWithGoogle => 'Mit Google fortfahren';

  @override
  String get continueAsGuest => 'Ohne Anmeldung spielen';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get resetPasswordSent =>
      'E-Mail zum Zurücksetzen des Passworts gesendet.';

  @override
  String get authInvalidEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get authWeakPassword =>
      'Das Passwort muss mindestens 6 Zeichen lang sein.';

  @override
  String get authPasswordsMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String authErrorGeneric(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get orDivider => 'oder';

  @override
  String get accountTooltip => 'Konto';

  @override
  String get guestModeTitle => 'Gastmodus';

  @override
  String get guestModeDesc =>
      'Dein Fortschritt wird auf diesem Gerät gespeichert. Melde dich an, um mit der Cloud zu synchronisieren und der Rangliste beizutreten.';

  @override
  String get guestRankingNotice =>
      'Melde dich an, um die globale Rangliste zu sehen und deine Punkte in der Cloud zu speichern.';

  @override
  String get guestHistoryNotice =>
      'Zeigt auf diesem Gerät gelöste Kennzeichen. Melde dich an, um in der Cloud zu speichern.';

  @override
  String get signInToSync => 'Anmelden / Konto erstellen';

  @override
  String get dragHint =>
      'Ziehe Operatoren in die Lücken zwischen den Ziffern oder tippe auf eine Lücke und wähle einen aus.';

  @override
  String selectedLanguage(String name) {
    return 'Sprache: $name';
  }
}
