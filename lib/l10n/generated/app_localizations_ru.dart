// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Сложность числа';

  @override
  String get numberDifficultyAny => 'Любая';

  @override
  String get numberDifficultyVeryHard => 'Очень сложная';

  @override
  String get numberDifficultyBrutal => 'Предельно сложная';

  @override
  String get noPlatesForDifficulty =>
      'Нет нерешённых пластин с такой сложностью числа на этом уровне инструментов. Выберите другую комбинацию.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Превратите номерной знак каждого зомби в верное равенство, пока он не добрался до вас.';

  @override
  String get developedBy => 'Разработчики';

  @override
  String groupMember(int index, String name) {
    return 'Участник $index — $name';
  }

  @override
  String get professorCredit =>
      'На основе игры Emplake проф. Уолтера Карниелли';

  @override
  String get language => 'Язык';

  @override
  String get languageName => 'Русский';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get firebaseMissingTitle => 'Firebase не настроен';

  @override
  String get firebaseMissingBody =>
      'Выполните \"flutterfire configure\", чтобы создать lib/firebase_options.dart, и перезапустите приложение.';

  @override
  String firebaseErrorBody(String error) {
    return 'Не удалось подключиться к Firebase: $error';
  }

  @override
  String get navPlay => 'Играть';

  @override
  String get navRanking => 'Рейтинг';

  @override
  String get navHistory => 'Кладбище';

  @override
  String get navSettings => 'Настройки';

  @override
  String get navHelp => 'Помощь';

  @override
  String get helpTitle => 'Как выжить';

  @override
  String get helpGoalTitle => 'Цель';

  @override
  String get helpGoalBody =>
      'У каждого зомби табличка с четырьмя цифрами. Сохраните порядок цифр и добавьте операторы и один знак \"=\", чтобы получилось верное равенство. Пример: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Заполнение таблички';

  @override
  String get helpBuildBody =>
      'Перетащите операторы с патронташа в промежутки между цифрами (или до/после них) либо нажмите на промежуток, чтобы прицелиться (светящийся курсор), и нажмите кнопку оператора. Перетащите оператор на табличке, чтобы переместить его в другой промежуток, или стяните его за пределы таблички (либо нажмите на него), чтобы удалить — также можно вводить прямо с клавиатуры. Цифры нельзя склеивать: 1 2 — это не двенадцать. Приоритет: × и ÷ выполняются раньше + и −; √ и ∛ относятся только к числу сразу после них, а ! — только к тому, что перед ним (√9! = (√9)! = 6). Используйте скобки, чтобы изменить порядок. Факториал ! нецелого числа берёт его целую часть: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Клавиатура (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Вводите + - * / ( ) ! = напрямую. ** или ^ — степень, s — √, c — ∛, | — модуль, [ ] — пол (округление вниз), { } — потолок (округление вверх). Ввод следующей цифры просто переходит через неё. ← → двигают курсор, Backspace удаляет, Enter стреляет, а Esc очищает.';

  @override
  String get helpLevelsTitle => 'Уровни';

  @override
  String get helpLevelsBody =>
      'На Лёгком доступны все операторы, и это единственный уровень, где разрешено нецелочисленное деление вроде 5/2. На Среднем убираются пол и потолок, на Продвинутом — также степень и кубический корень, а на Сложном остаются только + - × ÷, скобки и модуль.';

  @override
  String get helpScoreTitle => 'Очки';

  @override
  String get helpScoreBody =>
      'Более сложные уровни приносят больше очков. Быстрые ответы и серия попаданий дают бонусы. Подсказка стоит 75% очков за табличку. Табличку можно пропустить в любой момент, но зомби продолжает идти с того места, где был, а решённая табличка больше никогда не появится на этом уровне.';

  @override
  String get close => 'Закрыть';

  @override
  String get chooseBattle => 'Выберите сражение';

  @override
  String welcomeBack(String name) {
    return 'С возвращением, $name!';
  }

  @override
  String get totalScore => 'Общий счёт';

  @override
  String get platesSolved => 'Решено табличек';

  @override
  String get bestStreak => 'Лучшая серия';

  @override
  String get levelEasy => 'Лёгкий';

  @override
  String get levelIntermediate => 'Средний';

  @override
  String get levelAdvanced => 'Продвинутый';

  @override
  String get levelHard => 'Сложный';

  @override
  String get levelEasyDesc =>
      'Весь арсенал, включая пол, потолок и дробное деление.';

  @override
  String get levelIntermediateDesc =>
      'Корни, степени и факториалы. Деление должно быть точным.';

  @override
  String get levelAdvancedDesc =>
      'Только квадратный корень и факториал. Деление должно быть точным.';

  @override
  String get levelHardDesc => 'Только четыре действия, скобки и модуль.';

  @override
  String pointsPerPlate(int points) {
    return '$points очк. за табличку';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено $count табличек',
      many: 'Решено $count табличек',
      few: 'Решены $count таблички',
      one: 'Решена $count табличка',
      zero: 'Пока не решено ни одной таблички',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'В бой';

  @override
  String get loadingGraveyard => 'Выкапываем нерешённые таблички…';

  @override
  String loadError(String error) {
    return 'Не удалось загрузить ваши данные: $error';
  }

  @override
  String get retry => 'Повторить';

  @override
  String get score => 'Счёт';

  @override
  String streak(int count) {
    return 'Серия ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count жизней',
      many: 'Осталось $count жизней',
      few: 'Осталось $count жизни',
      one: 'Осталась $count жизнь',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Режим дзен: зомби ждёт вас';

  @override
  String get fire => 'Проверить (Enter)';

  @override
  String get clear => 'Очистить';

  @override
  String get skip => 'Пропустить';

  @override
  String get hint => 'Подсказка';

  @override
  String get backToLevels => 'Назад к уровням';

  @override
  String get soundOn => 'Включить звук';

  @override
  String get soundOff => 'Выключить звук';

  @override
  String get aimHint =>
      'Нажмите на промежуток для прицела · нажмите на оператор для загрузки · нажмите на оператор на табличке для удаления';

  @override
  String get verifyTooltip =>
      'Проверить равенство обеих частей и выстрелить в зомби (Enter)';

  @override
  String get latexPreview => 'Предпросмотр LaTeX';

  @override
  String get yourEquation => 'Ваше уравнение';

  @override
  String plateLabel(String number) {
    return 'Табличка $number';
  }

  @override
  String get hintTitle => 'Оракул шепчет…';

  @override
  String get hintCost =>
      'Использование подсказки снижает награду за эту табличку на 75%.';

  @override
  String get hintThinking => 'Советуемся с оракулом…';

  @override
  String get hintNone =>
      'Даже оракул не нашёл ответа. Возможно, это одна из самых трудных табличек — подумайте о том, чтобы пропустить её.';

  @override
  String get showHint => 'Показать';

  @override
  String get cancel => 'Отмена';

  @override
  String headshot(int points) {
    return 'Хедшот! +$points';
  }

  @override
  String get zombieGotYou => 'Зомби добрался до вас!';

  @override
  String get youGotIt => 'Верно!';

  @override
  String get nextZombie => 'Следующий зомби';

  @override
  String get possibleSolution => 'Возможное решение:';

  @override
  String get noKnownSolution => 'Для этой таблички решение не найдено.';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get gameOver => 'Игра окончена';

  @override
  String finalScore(int score) {
    return 'Счёт за забег: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count табличек за этот забег',
      many: '$count табличек за этот забег',
      few: '$count таблички за этот забег',
      one: '$count табличка за этот забег',
      zero: 'Нет табличек за этот забег',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Играть снова';

  @override
  String get allSolved => 'Вы решили все таблички на этом уровне. Легендарно!';

  @override
  String get skipped => 'Табличка пропущена';

  @override
  String saveFailed(String error) {
    return 'Не удалось сохранить прогресс: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Части не равны: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Табличка пуста.';

  @override
  String get errMissingEquals => 'Добавьте знак \"=\".';

  @override
  String get errMultipleEquals => 'Используйте только один знак \"=\".';

  @override
  String get errEmptySide => 'Обе стороны от \"=\" должны содержать цифры.';

  @override
  String get errMissingOperator => 'Два числа без оператора между ними.';

  @override
  String get errUnexpectedToken => 'Этот оператор находится не на своём месте.';

  @override
  String get errMissingOperand => 'Оператору не хватает числа.';

  @override
  String get errUnclosedBracket => 'Эта скобка не была закрыта.';

  @override
  String get errUnmatchedClose =>
      'Эта закрывающая скобка ничего не закрывает (или не того типа).';

  @override
  String get errOperatorNotAllowed =>
      'Этот оператор запрещён на данном уровне.';

  @override
  String get errDivisionByZero => 'Деление на ноль.';

  @override
  String get errNonIntegerDivision =>
      'На этом уровне разрешено только точное (целочисленное) деление.';

  @override
  String get errNegativeSqrt => 'Квадратный корень из отрицательного числа.';

  @override
  String get errFactorialNotInteger =>
      'Факториал работает только с целыми числами.';

  @override
  String get errFactorialNegative => 'Факториал отрицательного числа.';

  @override
  String get errFactorialTooLarge => 'Этот факториал слишком велик.';

  @override
  String get errPowerUndefined => 'Эта степень не определена.';

  @override
  String get errOutOfRange => 'Результат слишком велик или слишком мал.';

  @override
  String get opPlus => 'Сложение';

  @override
  String get opMinus => 'Вычитание или знак минус';

  @override
  String get opTimes => 'Умножение';

  @override
  String get opDivide => 'Деление';

  @override
  String get opLparen => 'Открывающая скобка';

  @override
  String get opRparen => 'Закрывающая скобка';

  @override
  String get opPower => 'Степень (**)';

  @override
  String get opSqrt => 'Квадратный корень';

  @override
  String get opCbrt => 'Кубический корень';

  @override
  String get opFactorial => 'Факториал';

  @override
  String get opAbs => 'Модуль';

  @override
  String get opFloor => 'Пол (округление вниз)';

  @override
  String get opCeil => 'Потолок (округление вверх)';

  @override
  String get opEquals => 'Знак равенства';

  @override
  String get rankingTitle => 'Зал Выживших';

  @override
  String get rankingEmpty => 'Выживших пока нет. Станьте первым!';

  @override
  String get you => 'Вы';

  @override
  String pointsShort(int points) {
    return '$points очк.';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count табличек',
      many: '$count табличек',
      few: '$count таблички',
      one: '$count табличка',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Кладбище решённых табличек';

  @override
  String get historyEmpty => 'Пока нет решённых табличек. Орда ждёт.';

  @override
  String get allLevels => 'Все';

  @override
  String get withHint => 'с подсказкой';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get themeMode => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themePresets => 'Готовые темы';

  @override
  String get presetClassic => 'Классика';

  @override
  String get presetToxic => 'Токсик';

  @override
  String get presetBloodMoon => 'Кровавая луна';

  @override
  String get presetMidnight => 'Полночь';

  @override
  String get presetFog => 'Кладбищенский туман';

  @override
  String get presetPumpkin => 'Тыква';

  @override
  String get seedColor => 'Базовый цвет';

  @override
  String get customColor => 'Свой цвет';

  @override
  String get hue => 'Оттенок';

  @override
  String get saturation => 'Насыщенность';

  @override
  String get fontFamily => 'Шрифт';

  @override
  String get fontSize => 'Размер шрифта';

  @override
  String get fontPreview => 'Быстрый зомби решает 8 1 3 1.';

  @override
  String get game => 'Игра';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get soundEffectsDesc =>
      'Выключены по умолчанию. Выстрелы, стоны и звонки.';

  @override
  String get zombieSpeed => 'Скорость зомби';

  @override
  String get speedOff => 'Дзен';

  @override
  String get speedSlow => 'Медленно';

  @override
  String get speedNormal => 'Обычно';

  @override
  String get speedFast => 'Быстро';

  @override
  String get account => 'Аккаунт';

  @override
  String signedInAs(String email) {
    return 'Вход выполнен как $email';
  }

  @override
  String get nickname => 'Имя в рейтинге';

  @override
  String get save => 'Сохранить';

  @override
  String get nicknameSaved => 'Имя сохранено';

  @override
  String get signOut => 'Выйти';

  @override
  String get resetSettings => 'Сбросить настройки по умолчанию';

  @override
  String get anonymousSurvivor => 'Анонимный выживший';

  @override
  String get signIn => 'Войти';

  @override
  String get signInSubtitle =>
      'Войдите или создайте аккаунт с помощью электронной почты.';

  @override
  String get emailLabel => 'Эл. почта';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get confirmPasswordLabel => 'Подтвердите пароль';

  @override
  String get signInWithGoogle => 'Продолжить с Google';

  @override
  String get continueAsGuest => 'Играть без входа';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get resetPasswordSent => 'Письмо для сброса пароля отправлено.';

  @override
  String get authInvalidEmail => 'Введите действительный адрес эл. почты.';

  @override
  String get authWeakPassword => 'Пароль должен содержать не менее 6 символов.';

  @override
  String get authPasswordsMismatch => 'Пароли не совпадают.';

  @override
  String authErrorGeneric(String error) {
    return 'Ошибка входа: $error';
  }

  @override
  String get orDivider => 'или';

  @override
  String get accountTooltip => 'Аккаунт';

  @override
  String get guestModeTitle => 'Гостевой режим';

  @override
  String get guestModeDesc =>
      'Ваш прогресс сохраняется на этом устройстве. Войдите, чтобы синхронизировать его с облаком и участвовать в рейтинге.';

  @override
  String get guestRankingNotice =>
      'Войдите, чтобы видеть общий рейтинг и сохранять очки в облаке.';

  @override
  String get guestHistoryNotice =>
      'Показаны таблички, решённые на этом устройстве. Войдите, чтобы сохранять в облаке.';

  @override
  String get signInToSync => 'Войти / Создать аккаунт';

  @override
  String get dragHint =>
      'Перетащите операторы в промежутки между цифрами или нажмите на промежуток и выберите.';

  @override
  String selectedLanguage(String name) {
    return 'Язык: $name';
  }
}
