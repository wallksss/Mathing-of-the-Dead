// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Difficulté du nombre';

  @override
  String get numberDifficultyAny => 'Toute';

  @override
  String get numberDifficultyVeryHard => 'Très difficile';

  @override
  String get numberDifficultyBrutal => 'Extrêmement difficile';

  @override
  String get noPlatesForDifficulty =>
      'Aucune plaque non résolue avec cette difficulté de nombre à ce niveau d’outils. Choisissez une autre combinaison.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Transformez la plaque de chaque zombie en une égalité vraie avant qu’il ne vous atteigne.';

  @override
  String get developedBy => 'Développé par';

  @override
  String groupMember(int index, String name) {
    return 'Membre $index — $name';
  }

  @override
  String get professorCredit => 'Basé sur Emplake, du Prof. Walter Carnielli';

  @override
  String get language => 'Langue';

  @override
  String get languageName => 'Français';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get firebaseMissingTitle => 'Firebase n’est pas configuré';

  @override
  String get firebaseMissingBody =>
      'Exécutez \"flutterfire configure\" pour générer lib/firebase_options.dart et redémarrez l’application.';

  @override
  String firebaseErrorBody(String error) {
    return 'Impossible de se connecter à Firebase : $error';
  }

  @override
  String get navPlay => 'Jouer';

  @override
  String get navRanking => 'Classement';

  @override
  String get navHistory => 'Cimetière';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navHelp => 'Aide';

  @override
  String get helpTitle => 'Comment survivre';

  @override
  String get helpGoalTitle => 'Objectif';

  @override
  String get helpGoalBody =>
      'Chaque zombie porte une plaque à quatre chiffres. Gardez les chiffres dans l’ordre et ajoutez des opérateurs ainsi qu’un \"=\" pour former une égalité vraie. Exemple : 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Charger la plaque';

  @override
  String get helpBuildBody =>
      'Faites glisser des opérateurs depuis la ceinture de munitions vers les espaces entre les chiffres (ou avant/après eux), ou touchez un espace pour viser (le curseur lumineux) puis touchez le bouton d’un opérateur. Faites glisser un opérateur sur la plaque pour le déplacer vers un autre espace, ou faites-le glisser hors de la plaque (ou touchez-le) pour le retirer — vous pouvez aussi saisir directement au clavier. Les chiffres ne peuvent jamais être accolés : 1 2 n’est pas douze. Priorité : × et ÷ passent avant + et − ; √ et ∛ s’appliquent uniquement au nombre juste après eux et ! uniquement à ce qui précède (√9! = (√9)! = 6). Utilisez des parenthèses pour modifier l’ordre. Le ! d’un nombre non entier utilise sa partie entière : (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Clavier (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Tapez + - * / ( ) ! = directement. ** ou ^ est la puissance, s est √, c est ∛, | est la valeur absolue, [ ] est la partie entière inférieure (plancher) et { } est la partie entière supérieure (plafond). Taper le chiffre suivant passe simplement par-dessus. ← → déplacent le curseur, Backspace supprime, Enter tire et Esc efface.';

  @override
  String get helpLevelsTitle => 'Niveaux';

  @override
  String get helpLevelsBody =>
      'Facile dispose de tous les opérateurs et est le seul niveau qui accepte les divisions non entières comme 5/2. Intermédiaire retire plancher et plafond, Avancé retire aussi la puissance et la racine cubique, et Difficile ne garde que + - × ÷, les parenthèses et la valeur absolue.';

  @override
  String get helpScoreTitle => 'Score';

  @override
  String get helpScoreBody =>
      'Les niveaux plus difficiles rapportent plus de points. Répondre vite et maintenir une série donne des bonus. Un indice coûte 75% des points de la plaque. Vous pouvez passer une plaque à tout moment, mais le zombie continue d’avancer depuis sa position, et une plaque résolue ne réapparaît jamais dans ce niveau.';

  @override
  String get close => 'Fermer';

  @override
  String get chooseBattle => 'Choisissez votre bataille';

  @override
  String welcomeBack(String name) {
    return 'Bon retour, $name !';
  }

  @override
  String get totalScore => 'Score total';

  @override
  String get platesSolved => 'Plaques résolues';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermédiaire';

  @override
  String get levelAdvanced => 'Avancé';

  @override
  String get levelHard => 'Difficile';

  @override
  String get levelEasyDesc =>
      'Tout l’arsenal, y compris plancher, plafond et division fractionnaire.';

  @override
  String get levelIntermediateDesc =>
      'Racines, puissances et factorielles. Les divisions doivent être exactes.';

  @override
  String get levelAdvancedDesc =>
      'Racine carrée et factorielle uniquement. Les divisions doivent être exactes.';

  @override
  String get levelHardDesc =>
      'Seulement les quatre opérations, les parenthèses et la valeur absolue.';

  @override
  String pointsPerPlate(int points) {
    return '$points pts par plaque';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaques résolues',
      one: '1 plaque résolue',
      zero: 'Aucune plaque résolue pour l’instant',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Combattre';

  @override
  String get loadingGraveyard => 'Déterrement des plaques non résolues…';

  @override
  String loadError(String error) {
    return 'Impossible de charger vos données : $error';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get score => 'Score';

  @override
  String streak(int count) {
    return 'Série ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vies restantes',
      one: '1 vie restante',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Mode zen : le zombie vous attend';

  @override
  String get fire => 'Vérifier (Enter)';

  @override
  String get clear => 'Effacer';

  @override
  String get skip => 'Passer';

  @override
  String get hint => 'Indice';

  @override
  String get backToLevels => 'Retour aux niveaux';

  @override
  String get soundOn => 'Activer le son';

  @override
  String get soundOff => 'Couper le son';

  @override
  String get aimHint =>
      'Touchez un espace pour viser · touchez un opérateur pour le charger · touchez un opérateur sur la plaque pour le retirer';

  @override
  String get verifyTooltip =>
      'Vérifie si les deux côtés sont égaux et tire sur le zombie (Enter)';

  @override
  String get latexPreview => 'Aperçu LaTeX';

  @override
  String get yourEquation => 'Votre équation';

  @override
  String plateLabel(String number) {
    return 'Plaque $number';
  }

  @override
  String get hintTitle => 'L’oracle murmure…';

  @override
  String get hintCost =>
      'Utiliser un indice réduit la récompense de cette plaque de 75%.';

  @override
  String get hintThinking => 'Consultation de l’oracle…';

  @override
  String get hintNone =>
      'Même l’oracle n’a pas trouvé de réponse. C’est peut-être l’une des plaques vraiment difficiles — envisagez de la passer.';

  @override
  String get showHint => 'Révéler';

  @override
  String get cancel => 'Annuler';

  @override
  String headshot(int points) {
    return 'Tir en pleine tête ! +$points';
  }

  @override
  String get zombieGotYou => 'Le zombie vous a eu !';

  @override
  String get youGotIt => 'Bravo !';

  @override
  String get nextZombie => 'Zombie suivant';

  @override
  String get possibleSolution => 'Une solution possible :';

  @override
  String get noKnownSolution => 'Aucune solution trouvée pour cette plaque.';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get gameOver => 'Fin de partie';

  @override
  String finalScore(int score) {
    return 'Score de la partie : $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaques dans cette partie',
      one: '1 plaque dans cette partie',
      zero: 'Aucune plaque dans cette partie',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Rejouer';

  @override
  String get allSolved =>
      'Vous avez résolu toutes les plaques de ce niveau. Légendaire !';

  @override
  String get skipped => 'Plaque passée';

  @override
  String saveFailed(String error) {
    return 'Impossible d’enregistrer votre progression : $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Les deux côtés diffèrent : $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'La plaque est vide.';

  @override
  String get errMissingEquals => 'Ajoutez un signe \"=\".';

  @override
  String get errMultipleEquals => 'Utilisez un seul signe \"=\".';

  @override
  String get errEmptySide => 'Les deux côtés du \"=\" ont besoin de chiffres.';

  @override
  String get errMissingOperator => 'Deux nombres sans opérateur entre eux.';

  @override
  String get errUnexpectedToken => 'Cet opérateur est au mauvais endroit.';

  @override
  String get errMissingOperand => 'Il manque un nombre à cet opérateur.';

  @override
  String get errUnclosedBracket =>
      'Cette parenthèse (ou barre) n’a jamais été fermée.';

  @override
  String get errUnmatchedClose =>
      'Cette fermeture ne ferme rien (ou pas le bon type).';

  @override
  String get errOperatorNotAllowed =>
      'Cet opérateur n’est pas autorisé à ce niveau.';

  @override
  String get errDivisionByZero => 'Division par zéro.';

  @override
  String get errNonIntegerDivision =>
      'Seules les divisions exactes (entières) sont autorisées à ce niveau.';

  @override
  String get errNegativeSqrt => 'Racine carrée d’un nombre négatif.';

  @override
  String get errFactorialNotInteger =>
      'La factorielle ne fonctionne qu’avec des nombres entiers.';

  @override
  String get errFactorialNegative => 'Factorielle d’un nombre négatif.';

  @override
  String get errFactorialTooLarge => 'Cette factorielle est trop grande.';

  @override
  String get errPowerUndefined => 'Cette puissance n’est pas définie.';

  @override
  String get errOutOfRange => 'Le résultat est trop grand ou trop petit.';

  @override
  String get opPlus => 'Addition';

  @override
  String get opMinus => 'Soustraction ou signe négatif';

  @override
  String get opTimes => 'Multiplication';

  @override
  String get opDivide => 'Division';

  @override
  String get opLparen => 'Parenthèse ouvrante';

  @override
  String get opRparen => 'Parenthèse fermante';

  @override
  String get opPower => 'Puissance (**)';

  @override
  String get opSqrt => 'Racine carrée';

  @override
  String get opCbrt => 'Racine cubique';

  @override
  String get opFactorial => 'Factorielle';

  @override
  String get opAbs => 'Valeur absolue';

  @override
  String get opFloor => 'Plancher';

  @override
  String get opCeil => 'Plafond';

  @override
  String get opEquals => 'Signe égal';

  @override
  String get rankingTitle => 'Panthéon des Survivants';

  @override
  String get rankingEmpty =>
      'Aucun survivant pour l’instant. Soyez le premier !';

  @override
  String get you => 'Vous';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plaques',
      one: '1 plaque',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Cimetière des plaques résolues';

  @override
  String get historyEmpty =>
      'Aucune plaque résolue pour l’instant. La horde attend.';

  @override
  String get allLevels => 'Tous';

  @override
  String get withHint => 'avec indice';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get appearance => 'Apparence';

  @override
  String get themeMode => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themePresets => 'Thèmes prêts à l’emploi';

  @override
  String get presetClassic => 'Classique';

  @override
  String get presetToxic => 'Toxique';

  @override
  String get presetBloodMoon => 'Lune de sang';

  @override
  String get presetMidnight => 'Minuit';

  @override
  String get presetFog => 'Brouillard du cimetière';

  @override
  String get presetPumpkin => 'Citrouille';

  @override
  String get seedColor => 'Couleur de base';

  @override
  String get customColor => 'Couleur personnalisée';

  @override
  String get hue => 'Teinte';

  @override
  String get saturation => 'Saturation';

  @override
  String get fontFamily => 'Police';

  @override
  String get fontSize => 'Taille de police';

  @override
  String get fontPreview => 'Le zombie rapide résout 8 1 3 1.';

  @override
  String get game => 'Jeu';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get soundEffectsDesc =>
      'Désactivés par défaut. Coups de feu, grognements et cloches.';

  @override
  String get zombieSpeed => 'Vitesse des zombies';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Lente';

  @override
  String get speedNormal => 'Normale';

  @override
  String get speedFast => 'Rapide';

  @override
  String get account => 'Compte';

  @override
  String signedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get nickname => 'Pseudo affiché dans le classement';

  @override
  String get save => 'Enregistrer';

  @override
  String get nicknameSaved => 'Pseudo enregistré';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get resetSettings => 'Rétablir les paramètres par défaut';

  @override
  String get anonymousSurvivor => 'Survivant anonyme';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signInSubtitle =>
      'Connectez-vous ou créez un compte avec votre e-mail.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get signInWithGoogle => 'Continuer avec Google';

  @override
  String get continueAsGuest => 'Jouer sans se connecter';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get resetPasswordSent =>
      'E-mail de réinitialisation du mot de passe envoyé.';

  @override
  String get authInvalidEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get authWeakPassword =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get authPasswordsMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String authErrorGeneric(String error) {
    return 'Échec de l’authentification : $error';
  }

  @override
  String get orDivider => 'ou';

  @override
  String get accountTooltip => 'Compte';

  @override
  String get guestModeTitle => 'Mode invité';

  @override
  String get guestModeDesc =>
      'Votre progression est enregistrée sur cet appareil. Connectez-vous pour synchroniser dans le cloud et rejoindre le classement.';

  @override
  String get guestRankingNotice =>
      'Connectez-vous pour voir le classement mondial et enregistrer votre score dans le cloud.';

  @override
  String get guestHistoryNotice =>
      'Affichage des plaques résolues sur cet appareil. Connectez-vous pour enregistrer dans le cloud.';

  @override
  String get signInToSync => 'Se connecter / Créer un compte';

  @override
  String get dragHint =>
      'Faites glisser des opérateurs dans les espaces entre les chiffres, ou touchez un espace et choisissez-en un.';

  @override
  String selectedLanguage(String name) {
    return 'Langue : $name';
  }
}
