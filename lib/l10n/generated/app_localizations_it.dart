// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Difficoltà del numero';

  @override
  String get numberDifficultyAny => 'Qualsiasi';

  @override
  String get numberDifficultyVeryHard => 'Molto difficile';

  @override
  String get numberDifficultyBrutal => 'Estremamente difficile';

  @override
  String get noPlatesForDifficulty =>
      'Nessuna targa non risolta con questa difficoltà del numero a questo livello di strumenti. Scegli un’altra combinazione.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Trasforma la targa di ogni zombi in un’uguaglianza vera prima che ti raggiunga.';

  @override
  String get developedBy => 'Sviluppato da';

  @override
  String groupMember(int index, String name) {
    return 'Componente $index — $name';
  }

  @override
  String get professorCredit => 'Basato su Emplake, del Prof. Walter Carnielli';

  @override
  String get language => 'Lingua';

  @override
  String get languageName => 'Italiano';

  @override
  String get createAccount => 'Crea account';

  @override
  String get firebaseMissingTitle => 'Firebase non è configurato';

  @override
  String get firebaseMissingBody =>
      'Esegui \"flutterfire configure\" per generare lib/firebase_options.dart e riavvia l’app.';

  @override
  String firebaseErrorBody(String error) {
    return 'Impossibile connettersi a Firebase: $error';
  }

  @override
  String get navPlay => 'Gioca';

  @override
  String get navRanking => 'Classifica';

  @override
  String get navHistory => 'Cimitero';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get navHelp => 'Aiuto';

  @override
  String get helpTitle => 'Come sopravvivere';

  @override
  String get helpGoalTitle => 'Obiettivo';

  @override
  String get helpGoalBody =>
      'Ogni zombi porta una targa con quattro cifre. Mantieni le cifre in ordine e aggiungi operatori e un \"=\" per costruire un’uguaglianza vera. Esempio: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Caricare la targa';

  @override
  String get helpBuildBody =>
      'Trascina gli operatori dalla cintura delle munizioni negli spazi tra le cifre (o prima/dopo di esse), oppure tocca uno spazio per mirare (il cursore luminoso) e tocca il pulsante di un operatore. Trascina un operatore sulla targa per spostarlo in un altro spazio oppure trascinalo fuori dalla targa (o toccalo) per rimuoverlo — puoi anche digitare direttamente dalla tastiera. Le cifre non si possono mai unire: 1 2 non è dodici. Precedenza: × e ÷ vengono prima di + e −; √ e ∛ si applicano solo al numero subito dopo e ! solo a ciò che viene prima (√9! = (√9)! = 6). Usa le parentesi per cambiarla. Il ! di un numero non intero usa la sua parte intera: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Tastiera (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Digita + - * / ( ) ! = direttamente. ** o ^ è la potenza, s è √, c è ∛, | è il valore assoluto, [ ] è floor e { } è ceiling. Digitando la cifra successiva ci si limita a superarla. ← → spostano il cursore, Backspace cancella, Enter spara ed Esc svuota.';

  @override
  String get helpLevelsTitle => 'Livelli';

  @override
  String get helpLevelsBody =>
      'Facile ha tutti gli operatori ed è l’unico livello che accetta divisioni non intere come 5/2. Intermedio rimuove floor e ceiling, Avanzato rimuove anche potenza e radice cubica, e Difficile mantiene solo + - × ÷, parentesi e valore assoluto.';

  @override
  String get helpScoreTitle => 'Punteggio';

  @override
  String get helpScoreBody =>
      'I livelli più difficili valgono più punti. Rispondere velocemente e mantenere una serie dà bonus. Un suggerimento costa il 75% dei punti della targa. Puoi saltare una targa in qualsiasi momento, ma lo zombi continua da dov’era, e una targa risolta non riappare più in quel livello.';

  @override
  String get close => 'Chiudi';

  @override
  String get chooseBattle => 'Scegli la tua battaglia';

  @override
  String welcomeBack(String name) {
    return 'Bentornato, $name!';
  }

  @override
  String get totalScore => 'Punteggio totale';

  @override
  String get platesSolved => 'Targhe risolte';

  @override
  String get bestStreak => 'Serie migliore';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelAdvanced => 'Avanzato';

  @override
  String get levelHard => 'Difficile';

  @override
  String get levelEasyDesc =>
      'L’intero arsenale, inclusi floor, ceiling e divisione frazionaria.';

  @override
  String get levelIntermediateDesc =>
      'Radici, potenze e fattoriali. Le divisioni devono essere esatte.';

  @override
  String get levelAdvancedDesc =>
      'Solo radice quadrata e fattoriale. Le divisioni devono essere esatte.';

  @override
  String get levelHardDesc =>
      'Solo le quattro operazioni, parentesi e valore assoluto.';

  @override
  String pointsPerPlate(int points) {
    return '$points pt per targa';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count targhe risolte',
      one: '1 targa risolta',
      zero: 'Nessuna targa risolta ancora',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Combatti';

  @override
  String get loadingGraveyard => 'Dissotterrando targhe irrisolte…';

  @override
  String loadError(String error) {
    return 'Impossibile caricare i tuoi dati: $error';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get score => 'Punteggio';

  @override
  String streak(int count) {
    return 'Serie ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vite rimaste',
      one: '1 vita rimasta',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Modalità zen: lo zombi ti aspetta';

  @override
  String get fire => 'Verifica (Enter)';

  @override
  String get clear => 'Svuota';

  @override
  String get skip => 'Salta';

  @override
  String get hint => 'Suggerimento';

  @override
  String get backToLevels => 'Torna ai livelli';

  @override
  String get soundOn => 'Attiva audio';

  @override
  String get soundOff => 'Disattiva audio';

  @override
  String get aimHint =>
      'Tocca uno spazio per mirare · tocca un operatore per caricarlo · tocca un operatore sulla targa per rimuoverlo';

  @override
  String get verifyTooltip =>
      'Controlla se entrambi i lati sono uguali e spara allo zombi (Enter)';

  @override
  String get latexPreview => 'Anteprima LaTeX';

  @override
  String get yourEquation => 'La tua equazione';

  @override
  String plateLabel(String number) {
    return 'Targa $number';
  }

  @override
  String get hintTitle => 'L’oracolo sussurra…';

  @override
  String get hintCost =>
      'Usare un suggerimento riduce la ricompensa di questa targa del 75%.';

  @override
  String get hintThinking => 'Consultando l’oracolo…';

  @override
  String get hintNone =>
      'Nemmeno l’oracolo ha trovato una risposta. Potrebbe essere una delle targhe davvero difficili — valuta di saltarla.';

  @override
  String get showHint => 'Rivela';

  @override
  String get cancel => 'Annulla';

  @override
  String headshot(int points) {
    return 'Colpo alla testa! +$points';
  }

  @override
  String get zombieGotYou => 'Lo zombi ti ha preso!';

  @override
  String get youGotIt => 'Preso!';

  @override
  String get nextZombie => 'Prossimo zombi';

  @override
  String get possibleSolution => 'Una soluzione possibile:';

  @override
  String get noKnownSolution => 'Nessuna soluzione trovata per questa targa.';

  @override
  String get continueLabel => 'Continua';

  @override
  String get gameOver => 'Fine partita';

  @override
  String finalScore(int score) {
    return 'Punteggio partita: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count targhe in questa partita',
      one: '1 targa in questa partita',
      zero: 'Nessuna targa in questa partita',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Gioca ancora';

  @override
  String get allSolved =>
      'Hai risolto tutte le targhe di questo livello. Leggendario!';

  @override
  String get skipped => 'Targa saltata';

  @override
  String saveFailed(String error) {
    return 'Impossibile salvare i tuoi progressi: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'I due lati sono diversi: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'La targa è vuota.';

  @override
  String get errMissingEquals => 'Aggiungi un segno \"=\".';

  @override
  String get errMultipleEquals => 'Usa un solo segno \"=\".';

  @override
  String get errEmptySide => 'Entrambi i lati di \"=\" richiedono cifre.';

  @override
  String get errMissingOperator => 'Due numeri senza operatore tra loro.';

  @override
  String get errUnexpectedToken => 'Questo operatore è nel posto sbagliato.';

  @override
  String get errMissingOperand => 'Manca un numero per questo operatore.';

  @override
  String get errUnclosedBracket =>
      'Questa parentesi (o barra) non è mai stata chiusa.';

  @override
  String get errUnmatchedClose =>
      'Questa chiusura non chiude nulla (o è del tipo sbagliato).';

  @override
  String get errOperatorNotAllowed =>
      'Questo operatore non è consentito a questo livello.';

  @override
  String get errDivisionByZero => 'Divisione per zero.';

  @override
  String get errNonIntegerDivision =>
      'A questo livello sono consentite solo divisioni esatte (intere).';

  @override
  String get errNegativeSqrt => 'Radice quadrata di un numero negativo.';

  @override
  String get errFactorialNotInteger =>
      'Il fattoriale funziona solo con numeri interi.';

  @override
  String get errFactorialNegative => 'Fattoriale di un numero negativo.';

  @override
  String get errFactorialTooLarge => 'Quel fattoriale è troppo grande.';

  @override
  String get errPowerUndefined => 'Questa potenza non è definita.';

  @override
  String get errOutOfRange => 'Il risultato è troppo grande o troppo piccolo.';

  @override
  String get opPlus => 'Addizione';

  @override
  String get opMinus => 'Sottrazione o segno negativo';

  @override
  String get opTimes => 'Moltiplicazione';

  @override
  String get opDivide => 'Divisione';

  @override
  String get opLparen => 'Parentesi aperta';

  @override
  String get opRparen => 'Parentesi chiusa';

  @override
  String get opPower => 'Potenza (**)';

  @override
  String get opSqrt => 'Radice quadrata';

  @override
  String get opCbrt => 'Radice cubica';

  @override
  String get opFactorial => 'Fattoriale';

  @override
  String get opAbs => 'Valore assoluto';

  @override
  String get opFloor => 'Parte intera inferiore';

  @override
  String get opCeil => 'Parte intera superiore';

  @override
  String get opEquals => 'Segno di uguale';

  @override
  String get rankingTitle => 'Albo dei Sopravvissuti';

  @override
  String get rankingEmpty => 'Nessun sopravvissuto ancora. Sii il primo!';

  @override
  String get you => 'Tu';

  @override
  String pointsShort(int points) {
    return '$points pt';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count targhe',
      one: '1 targa',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Cimitero delle targhe risolte';

  @override
  String get historyEmpty => 'Nessuna targa risolta ancora. L’orda ti aspetta.';

  @override
  String get allLevels => 'Tutti';

  @override
  String get withHint => 'con suggerimento';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get appearance => 'Aspetto';

  @override
  String get themeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themePresets => 'Temi pronti';

  @override
  String get presetClassic => 'Classico';

  @override
  String get presetToxic => 'Tossico';

  @override
  String get presetBloodMoon => 'Luna di sangue';

  @override
  String get presetMidnight => 'Mezzanotte';

  @override
  String get presetFog => 'Nebbia del cimitero';

  @override
  String get presetPumpkin => 'Zucca';

  @override
  String get seedColor => 'Colore base';

  @override
  String get customColor => 'Colore personalizzato';

  @override
  String get hue => 'Tonalità';

  @override
  String get saturation => 'Saturazione';

  @override
  String get fontFamily => 'Carattere';

  @override
  String get fontSize => 'Dimensione carattere';

  @override
  String get fontPreview => 'Lo zombi veloce risolve 8 1 3 1.';

  @override
  String get game => 'Gioco';

  @override
  String get soundEffects => 'Effetti sonori';

  @override
  String get soundEffectsDesc =>
      'Disattivati per impostazione predefinita. Spari, gemiti e campane.';

  @override
  String get zombieSpeed => 'Velocità degli zombi';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Lenta';

  @override
  String get speedNormal => 'Normale';

  @override
  String get speedFast => 'Veloce';

  @override
  String get account => 'Account';

  @override
  String signedInAs(String email) {
    return 'Accesso effettuato come $email';
  }

  @override
  String get nickname => 'Soprannome mostrato in classifica';

  @override
  String get save => 'Salva';

  @override
  String get nicknameSaved => 'Soprannome salvato';

  @override
  String get signOut => 'Esci';

  @override
  String get resetSettings => 'Ripristina impostazioni predefinite';

  @override
  String get anonymousSurvivor => 'Sopravvissuto anonimo';

  @override
  String get signIn => 'Accedi';

  @override
  String get signInSubtitle => 'Accedi o crea un account con la tua e-mail.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Conferma password';

  @override
  String get signInWithGoogle => 'Continua con Google';

  @override
  String get continueAsGuest => 'Gioca senza accedere';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String get resetPasswordSent => 'E-mail di reimpostazione password inviata.';

  @override
  String get authInvalidEmail => 'Inserisci un indirizzo e-mail valido.';

  @override
  String get authWeakPassword =>
      'La password deve contenere almeno 6 caratteri.';

  @override
  String get authPasswordsMismatch => 'Le password non corrispondono.';

  @override
  String authErrorGeneric(String error) {
    return 'Autenticazione non riuscita: $error';
  }

  @override
  String get orDivider => 'oppure';

  @override
  String get accountTooltip => 'Account';

  @override
  String get guestModeTitle => 'Modalità ospite';

  @override
  String get guestModeDesc =>
      'I tuoi progressi sono salvati su questo dispositivo. Accedi per sincronizzare nel cloud ed entrare in classifica.';

  @override
  String get guestRankingNotice =>
      'Accedi per vedere la classifica globale e salvare il tuo punteggio nel cloud.';

  @override
  String get guestHistoryNotice =>
      'Visualizzazione delle targhe risolte su questo dispositivo. Accedi per salvare nel cloud.';

  @override
  String get signInToSync => 'Accedi / Crea account';

  @override
  String get dragHint =>
      'Trascina gli operatori negli spazi tra le cifre, oppure tocca uno spazio e scegline uno.';

  @override
  String selectedLanguage(String name) {
    return 'Lingua: $name';
  }
}
