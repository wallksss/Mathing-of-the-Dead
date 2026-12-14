// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get numberDifficultyTitle => '숫자 난이도';

  @override
  String get numberDifficultyAny => '모두';

  @override
  String get numberDifficultyVeryHard => '매우 어려움';

  @override
  String get numberDifficultyBrutal => '극도로 어려움';

  @override
  String get noPlatesForDifficulty =>
      '이 도구 레벨에는 이 숫자 난이도의 미해결 플레이트가 없습니다. 다른 조합을 선택하세요.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline => '좀비가 다가오기 전에 각 좀비의 번호판을 참인 등식으로 바꾸세요.';

  @override
  String get developedBy => '개발';

  @override
  String groupMember(int index, String name) {
    return '팀원 $index — $name';
  }

  @override
  String get professorCredit =>
      '발테르 카르니엘리(Prof. Walter Carnielli) 교수의 Emplake 기반';

  @override
  String get language => '언어';

  @override
  String get languageName => '한국어';

  @override
  String get createAccount => '계정 만들기';

  @override
  String get firebaseMissingTitle => 'Firebase가 설정되지 않았습니다';

  @override
  String get firebaseMissingBody =>
      '\"flutterfire configure\"를 실행하여 lib/firebase_options.dart를 생성한 후 앱을 다시 시작하세요.';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebase에 연결할 수 없습니다: $error';
  }

  @override
  String get navPlay => '플레이';

  @override
  String get navRanking => '랭킹';

  @override
  String get navHistory => '묘지';

  @override
  String get navSettings => '설정';

  @override
  String get navHelp => '도움말';

  @override
  String get helpTitle => '생존 방법';

  @override
  String get helpGoalTitle => '목표';

  @override
  String get helpGoalBody =>
      '각 좀비는 네 자리 숫자가 적힌 번호판을 들고 있습니다. 숫자의 순서를 유지하면서 연산자와 \"=\" 하나를 추가해 참인 등식을 만드세요. 예: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => '번호판 채우기';

  @override
  String get helpBuildBody =>
      '탄약 벨트에서 연산자를 숫자 사이의 빈칸(또는 앞/뒤)으로 드래그하거나, 빈칸을 탭해 조준(빛나는 커서)한 뒤 연산자 버튼을 탭하세요. 번호판 위의 연산자를 드래그해 다른 빈칸으로 옮기거나 번호판 밖으로 드래그(또는 탭)하여 제거할 수 있습니다. 키보드로 직접 입력할 수도 있습니다. 숫자는 절대 이어 붙일 수 없습니다(1 2는 12가 아닙니다). 우선순위: ×와 ÷가 +와 −보다 먼저 계산되며, √와 ∛은 바로 뒤의 수에만, !는 바로 앞의 것에만 적용됩니다(√9! = (√9)! = 6). 순서를 바꾸려면 괄호를 사용하세요. 정수가 아닌 수의 !는 정수 부분만 사용합니다: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => '키보드 (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = 를 직접 입력하세요. ** 또는 ^ 는 거듭제곱, s 는 √, c 는 ∛, | 는 절댓값, [ ] 는 바닥 함수(내림), { } 는 천장 함수(올림)입니다. 다음 숫자를 입력하면 그 숫자를 건너뜁니다. ← → 로 커서 이동, Backspace 로 삭제, Enter 로 발사, Esc 로 초기화합니다.';

  @override
  String get helpLevelsTitle => '레벨';

  @override
  String get helpLevelsBody =>
      '쉬움에서는 모든 연산자를 사용할 수 있으며, 5/2처럼 나누어떨어지지 않는 나눗셈을 허용하는 유일한 레벨입니다. 보통에서는 바닥·천장 함수가 빠지고, 고급에서는 거듭제곱과 세제곱근도 빠지며, 어려움에서는 + - × ÷, 괄호, 절댓값만 남습니다.';

  @override
  String get helpScoreTitle => '점수';

  @override
  String get helpScoreBody =>
      '어려운 레벨일수록 더 높은 점수를 얻습니다. 빠르게 답하고 연속 정답을 유지하면 보너스를 받습니다. 힌트를 쓰면 해당 번호판 점수의 75%가 차감됩니다. 언제든 번호판을 건너뛸 수 있지만 좀비는 있던 위치에서 계속 다가오며, 한 번 푼 번호판은 그 레벨에 다시 나오지 않습니다.';

  @override
  String get close => '닫기';

  @override
  String get chooseBattle => '전장 선택';

  @override
  String welcomeBack(String name) {
    return '다시 오신 것을 환영합니다, $name님!';
  }

  @override
  String get totalScore => '총점';

  @override
  String get platesSolved => '해결한 번호판';

  @override
  String get bestStreak => '최고 연속 기록';

  @override
  String get levelEasy => '쉬움';

  @override
  String get levelIntermediate => '보통';

  @override
  String get levelAdvanced => '고급';

  @override
  String get levelHard => '어려움';

  @override
  String get levelEasyDesc => '바닥·천장 함수와 소수 나눗셈을 포함한 모든 무기고.';

  @override
  String get levelIntermediateDesc => '거듭제곱근, 거듭제곱, 팩토리얼. 나눗셈은 딱 나누어떨어져야 합니다.';

  @override
  String get levelAdvancedDesc => '제곱근과 팩토리얼만 사용. 나눗셈은 딱 나누어떨어져야 합니다.';

  @override
  String get levelHardDesc => '사칙연산, 괄호, 절댓값만 사용.';

  @override
  String pointsPerPlate(int points) {
    return '번호판당 $points pts';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '번호판 $count개 해결',
      one: '번호판 1개 해결',
      zero: '아직 해결한 번호판이 없습니다',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => '전투 시작';

  @override
  String get loadingGraveyard => '미해결 번호판을 파내는 중…';

  @override
  String loadError(String error) {
    return '데이터를 불러올 수 없습니다: $error';
  }

  @override
  String get retry => '다시 시도';

  @override
  String get score => '점수';

  @override
  String streak(int count) {
    return '연속 ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '남은 목숨 $count개',
      one: '남은 목숨 1개',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => '젠 모드: 좀비가 기다려 줍니다';

  @override
  String get fire => '확인 (Enter)';

  @override
  String get clear => '지우기';

  @override
  String get skip => '건너뛰기';

  @override
  String get hint => '힌트';

  @override
  String get backToLevels => '레벨로 돌아가기';

  @override
  String get soundOn => '소리 켜기';

  @override
  String get soundOff => '소리 끄기';

  @override
  String get aimHint => '빈칸을 탭해 조준 · 연산자를 탭해 장착 · 번호판의 연산자를 탭해 제거';

  @override
  String get verifyTooltip => '양변이 같은지 확인하고 좀비에게 발사 (Enter)';

  @override
  String get latexPreview => 'LaTeX 미리보기';

  @override
  String get yourEquation => '내 방정식';

  @override
  String plateLabel(String number) {
    return '번호판 $number';
  }

  @override
  String get hintTitle => '신탁의 속삭임…';

  @override
  String get hintCost => '힌트를 사용하면 이 번호판의 보상이 75% 줄어듭니다.';

  @override
  String get hintThinking => '신탁에 묻는 중…';

  @override
  String get hintNone => '신탁조차 답을 찾지 못했습니다. 매우 어려운 번호판일 수 있으니 건너뛰기를 고려하세요.';

  @override
  String get showHint => '보기';

  @override
  String get cancel => '취소';

  @override
  String headshot(int points) {
    return '헤드샷! +$points';
  }

  @override
  String get zombieGotYou => '좀비에게 당했습니다!';

  @override
  String get youGotIt => '정답입니다!';

  @override
  String get nextZombie => '다음 좀비';

  @override
  String get possibleSolution => '가능한 해답:';

  @override
  String get noKnownSolution => '이 번호판에 대한 해답을 찾지 못했습니다.';

  @override
  String get continueLabel => '계속';

  @override
  String get gameOver => '게임 오버';

  @override
  String finalScore(int score) {
    return '이번 판 점수: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이번 판 $count개',
      one: '이번 판 1개',
      zero: '이번 판 0개',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => '다시 플레이';

  @override
  String get allSolved => '이 레벨의 모든 번호판을 풀었습니다. 전설입니다!';

  @override
  String get skipped => '번호판을 건너뛰었습니다';

  @override
  String saveFailed(String error) {
    return '진행 상황을 저장할 수 없습니다: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return '양변의 값이 다릅니다: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => '번호판이 비어 있습니다.';

  @override
  String get errMissingEquals => '\"=\" 기호를 추가하세요.';

  @override
  String get errMultipleEquals => '\"=\" 기호는 하나만 사용하세요.';

  @override
  String get errEmptySide => '\"=\" 양쪽에 숫자가 필요합니다.';

  @override
  String get errMissingOperator => '사이에 연산자가 없는 두 숫자가 있습니다.';

  @override
  String get errUnexpectedToken => '이 연산자의 위치가 잘못되었습니다.';

  @override
  String get errMissingOperand => '연산자에 필요한 숫자가 빠졌습니다.';

  @override
  String get errUnclosedBracket => '닫히지 않은 괄호가 있습니다.';

  @override
  String get errUnmatchedClose => '여는 괄호와 맞지 않는 닫는 괄호입니다.';

  @override
  String get errOperatorNotAllowed => '이 연산자는 현재 레벨에서 허용되지 않습니다.';

  @override
  String get errDivisionByZero => '0으로 나눌 수 없습니다.';

  @override
  String get errNonIntegerDivision => '이 레벨에서는 나누어떨어지는(정수) 나눗셈만 허용됩니다.';

  @override
  String get errNegativeSqrt => '음수의 제곱근입니다.';

  @override
  String get errFactorialNotInteger => '팩토리얼은 정수에만 사용할 수 있습니다.';

  @override
  String get errFactorialNegative => '음수의 팩토리얼입니다.';

  @override
  String get errFactorialTooLarge => '팩토리얼 값이 너무 큽니다.';

  @override
  String get errPowerUndefined => '이 거듭제곱은 정의되지 않습니다.';

  @override
  String get errOutOfRange => '결과가 너무 크거나 작습니다.';

  @override
  String get opPlus => '덧셈';

  @override
  String get opMinus => '뺄셈 또는 음수 부호';

  @override
  String get opTimes => '곱셈';

  @override
  String get opDivide => '나눗셈';

  @override
  String get opLparen => '여는 괄호';

  @override
  String get opRparen => '닫는 괄호';

  @override
  String get opPower => '거듭제곱 (**)';

  @override
  String get opSqrt => '제곱근';

  @override
  String get opCbrt => '세제곱근';

  @override
  String get opFactorial => '팩토리얼';

  @override
  String get opAbs => '절댓값';

  @override
  String get opFloor => '바닥 함수(내림)';

  @override
  String get opCeil => '천장 함수(올림)';

  @override
  String get opEquals => '등호';

  @override
  String get rankingTitle => '생존자 명예의 전당';

  @override
  String get rankingEmpty => '아직 생존자가 없습니다. 첫 번째가 되어 보세요!';

  @override
  String get you => '나';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
      one: '1개',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => '해결한 번호판 묘지';

  @override
  String get historyEmpty => '아직 해결한 번호판이 없습니다. 좀비 떼가 기다리고 있습니다.';

  @override
  String get allLevels => '전체';

  @override
  String get withHint => '힌트 사용';

  @override
  String get settingsTitle => '설정';

  @override
  String get appearance => '화면';

  @override
  String get themeMode => '테마';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get themePresets => '기본 제공 테마';

  @override
  String get presetClassic => '클래식';

  @override
  String get presetToxic => '독성';

  @override
  String get presetBloodMoon => '블러드 문';

  @override
  String get presetMidnight => '미드나잇';

  @override
  String get presetFog => '묘지의 안개';

  @override
  String get presetPumpkin => '호박';

  @override
  String get seedColor => '시드 색상';

  @override
  String get customColor => '사용자 지정 색상';

  @override
  String get hue => '색상';

  @override
  String get saturation => '채도';

  @override
  String get fontFamily => '글꼴';

  @override
  String get fontSize => '글꼴 크기';

  @override
  String get fontPreview => '재빠른 좀비가 8 1 3 1 을 풉니다.';

  @override
  String get game => '게임';

  @override
  String get soundEffects => '효과음';

  @override
  String get soundEffectsDesc => '기본값은 꺼짐입니다. 총성, 신음 소리, 차임벨.';

  @override
  String get zombieSpeed => '좀비 속도';

  @override
  String get speedOff => '젠';

  @override
  String get speedSlow => '느림';

  @override
  String get speedNormal => '보통';

  @override
  String get speedFast => '빠름';

  @override
  String get account => '계정';

  @override
  String signedInAs(String email) {
    return '$email로 로그인됨';
  }

  @override
  String get nickname => '랭킹에 표시될 닉네임';

  @override
  String get save => '저장';

  @override
  String get nicknameSaved => '닉네임이 저장되었습니다';

  @override
  String get signOut => '로그아웃';

  @override
  String get resetSettings => '기본 설정 복원';

  @override
  String get anonymousSurvivor => '익명의 생존자';

  @override
  String get signIn => '로그인';

  @override
  String get signInSubtitle => '이메일로 로그인하거나 새 계정을 만드세요.';

  @override
  String get emailLabel => '이메일';

  @override
  String get passwordLabel => '비밀번호';

  @override
  String get confirmPasswordLabel => '비밀번호 확인';

  @override
  String get signInWithGoogle => 'Google로 계속하기';

  @override
  String get continueAsGuest => '로그인 없이 플레이';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get resetPasswordSent => '비밀번호 재설정 이메일을 보냈습니다.';

  @override
  String get authInvalidEmail => '올바른 이메일 주소를 입력하세요.';

  @override
  String get authWeakPassword => '비밀번호는 6자 이상이어야 합니다.';

  @override
  String get authPasswordsMismatch => '비밀번호가 일치하지 않습니다.';

  @override
  String authErrorGeneric(String error) {
    return '인증 실패: $error';
  }

  @override
  String get orDivider => '또는';

  @override
  String get accountTooltip => '계정';

  @override
  String get guestModeTitle => '게스트 모드';

  @override
  String get guestModeDesc =>
      '진행 상황이 이 기기에 저장됩니다. 클라우드에 동기화하고 랭킹에 참여하려면 로그인하세요.';

  @override
  String get guestRankingNotice => '전체 랭킹을 보고 점수를 클라우드에 저장하려면 로그인하세요.';

  @override
  String get guestHistoryNotice => '이 기기에서 해결한 번호판을 표시합니다. 클라우드에 저장하려면 로그인하세요.';

  @override
  String get signInToSync => '로그인 / 계정 만들기';

  @override
  String get dragHint => '연산자를 숫자 사이 빈칸으로 드래그하거나, 빈칸을 탭해 선택하세요.';

  @override
  String selectedLanguage(String name) {
    return '언어: $name';
  }
}
