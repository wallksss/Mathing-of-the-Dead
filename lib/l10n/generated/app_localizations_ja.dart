// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get numberDifficultyTitle => '数字の難易度';

  @override
  String get numberDifficultyAny => 'すべて';

  @override
  String get numberDifficultyVeryHard => 'とても難しい';

  @override
  String get numberDifficultyBrutal => '極めて難しい';

  @override
  String get noPlatesForDifficulty =>
      'このツールレベルには、この数字難易度の未解決のプレートはありません。別の組み合わせを選んでください。';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline => 'ゾンビが迫る前に、ナンバープレートを正しい等式に変えよう。';

  @override
  String get developedBy => '開発';

  @override
  String groupMember(int index, String name) {
    return 'メンバー $index — $name';
  }

  @override
  String get professorCredit => 'ウォルター・カルニエリ教授の『Emplake』に基づく';

  @override
  String get language => '言語';

  @override
  String get languageName => '日本語';

  @override
  String get createAccount => 'アカウント作成';

  @override
  String get firebaseMissingTitle => 'Firebaseが設定されていません';

  @override
  String get firebaseMissingBody =>
      '\"flutterfire configure\" を実行して lib/firebase_options.dart を生成し、アプリを再起動してください。';

  @override
  String firebaseErrorBody(String error) {
    return 'Firebaseに接続できませんでした: $error';
  }

  @override
  String get navPlay => 'プレイ';

  @override
  String get navRanking => 'ランキング';

  @override
  String get navHistory => '墓地';

  @override
  String get navSettings => '設定';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get helpTitle => '生き残る方法';

  @override
  String get helpGoalTitle => '目標';

  @override
  String get helpGoalBody =>
      '各ゾンビは4つの数字が並んだプレートを持っています。数字の順番を保ったまま演算子と「=」を1つ追加し、正しい等式を作ってください。例: 8 1 3 1 → √(8 + 1) = 3**1。';

  @override
  String get helpBuildTitle => 'プレートへの入力';

  @override
  String get helpBuildBody =>
      '弾薬ベルトから演算子を数字の間の隙間（または前後）にドラッグするか、隙間をタップして狙いを定め（光るカーソル）、演算子ボタンをタップします。プレート上の演算子をドラッグして別の隙間へ移動したり、プレートの外へドラッグ（またはタップ）して削除したりできます。キーボードから直接入力することも可能です。数字同士をくっつけることはできません（1 2 は 12 になりません）。優先順位: × と ÷ は + と − より先、√ と ∛ は直後の数のみに、! は直前のもののみに作用します（√9! = (√9)! = 6）。順序を変えるには括弧を使います。整数でない数の ! は整数部分を使います: (√8)! = 2! = 2。';

  @override
  String get helpKeyboardTitle => 'キーボード（Typing of the Dead!）';

  @override
  String get helpKeyboardBody =>
      '+ - * / ( ) ! = をそのまま入力します。** または ^ は累乗、s は √、c は ∛、| は絶対値、[ ] は床関数（切り捨て）、{ } は天井関数（切り上げ）です。次の数字キーを押すとその数字を飛ばして進みます。← → でカーソル移動、Backspace で削除、Enter で発射、Esc で全消去です。';

  @override
  String get helpLevelsTitle => 'レベル';

  @override
  String get helpLevelsBody =>
      '「かんたん」ではすべての演算子が使え、5/2 のような割り切れない割り算が認められる唯一のレベルです。「ふつう」では床・天井関数がなくなり、「上級」ではさらに累乗と立方根がなくなります。「むずかしい」では + - × ÷、括弧、絶対値のみが使えます。';

  @override
  String get helpScoreTitle => 'スコア';

  @override
  String get helpScoreBody =>
      '難しいレベルほど高い得点になります。素早く答え、連続正解（ストリーク）を保つとボーナスが付きます。ヒントを使うとプレートの得点が75%減少します。いつでもプレートをスキップできますが、ゾンビはその位置から迫り続けます。一度解いたプレートはそのレベルでは二度と出ません。';

  @override
  String get close => '閉じる';

  @override
  String get chooseBattle => '戦場を選ぶ';

  @override
  String welcomeBack(String name) {
    return 'おかえりなさい、$nameさん！';
  }

  @override
  String get totalScore => '合計スコア';

  @override
  String get platesSolved => '解いたプレート';

  @override
  String get bestStreak => '最高連続記録';

  @override
  String get levelEasy => 'かんたん';

  @override
  String get levelIntermediate => 'ふつう';

  @override
  String get levelAdvanced => '上級';

  @override
  String get levelHard => 'むずかしい';

  @override
  String get levelEasyDesc => '床・天井関数や割り切れない割り算を含む全演算子。';

  @override
  String get levelIntermediateDesc => '累乗根、累乗、階乗。割り算は割り切れる必要があります。';

  @override
  String get levelAdvancedDesc => '平方根と階乗のみ。割り算は割り切れる必要があります。';

  @override
  String get levelHardDesc => '四則演算、括弧、絶対値のみ。';

  @override
  String pointsPerPlate(int points) {
    return '1プレート $points pts';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚のプレートを解決',
      one: '1枚のプレートを解決',
      zero: 'まだ解いたプレートはありません',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => '戦う';

  @override
  String get loadingGraveyard => '未解決のプレートを掘り起こしています…';

  @override
  String loadError(String error) {
    return 'データを読み込めませんでした: $error';
  }

  @override
  String get retry => '再試行';

  @override
  String get score => 'スコア';

  @override
  String streak(int count) {
    return '連続 ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残りライフ $count',
      one: '残りライフ 1',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => '禅モード: ゾンビは待ってくれます';

  @override
  String get fire => '確認して撃つ (Enter)';

  @override
  String get clear => 'クリア';

  @override
  String get skip => 'スキップ';

  @override
  String get hint => 'ヒント';

  @override
  String get backToLevels => 'レベル選択へ戻る';

  @override
  String get soundOn => 'サウンドをオンにする';

  @override
  String get soundOff => 'サウンドをオフにする';

  @override
  String get aimHint => '隙間をタップして狙う · 演算子をタップして装着 · プレート上の演算子をタップして外す';

  @override
  String get verifyTooltip => '両辺が等しいか確認してゾンビを撃つ (Enter)';

  @override
  String get latexPreview => 'LaTeX プレビュー';

  @override
  String get yourEquation => 'あなたの式';

  @override
  String plateLabel(String number) {
    return 'プレート $number';
  }

  @override
  String get hintTitle => '神託のささやき…';

  @override
  String get hintCost => 'ヒントを使うと、このプレートの獲得ポイントが75%減ります。';

  @override
  String get hintThinking => '神託に問い合わせ中…';

  @override
  String get hintNone =>
      '神託でも答えを見つけられませんでした。非常に難しいプレートかもしれません — スキップを検討してください。';

  @override
  String get showHint => '表示する';

  @override
  String get cancel => 'キャンセル';

  @override
  String headshot(int points) {
    return 'ヘッドショット！ +$points';
  }

  @override
  String get zombieGotYou => 'ゾンビに捕まった！';

  @override
  String get youGotIt => '正解！';

  @override
  String get nextZombie => '次のゾンビ';

  @override
  String get possibleSolution => '解答例:';

  @override
  String get noKnownSolution => 'このプレートの解答は見つかりませんでした。';

  @override
  String get continueLabel => '続ける';

  @override
  String get gameOver => 'ゲームオーバー';

  @override
  String finalScore(int score) {
    return '今回のスコア: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今回は$count枚',
      one: '今回は1枚',
      zero: '今回は0枚',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'もう一度プレイ';

  @override
  String get allSolved => 'このレベルの全プレートを制覇しました。伝説的！';

  @override
  String get skipped => 'プレートをスキップしました';

  @override
  String saveFailed(String error) {
    return '進行状況を保存できませんでした: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return '両辺が一致しません: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'プレートが空です。';

  @override
  String get errMissingEquals => '「=」記号を追加してください。';

  @override
  String get errMultipleEquals => '「=」記号は1つだけ使ってください。';

  @override
  String get errEmptySide => '「=」の両側に数字が必要です。';

  @override
  String get errMissingOperator => '間に演算子のない2つの数字があります。';

  @override
  String get errUnexpectedToken => 'この演算子の位置が正しくありません。';

  @override
  String get errMissingOperand => '演算子に対応する数字が足りません。';

  @override
  String get errUnclosedBracket => '閉じられていない括弧があります。';

  @override
  String get errUnmatchedClose => '対応する開き括弧がない（または種類が合わない）閉じ括弧です。';

  @override
  String get errOperatorNotAllowed => 'この演算子はこのレベルでは使えません。';

  @override
  String get errDivisionByZero => '0で割ることはできません。';

  @override
  String get errNonIntegerDivision => 'このレベルでは割り切れる（整数の）割り算のみ許可されています。';

  @override
  String get errNegativeSqrt => '負の数の平方根です。';

  @override
  String get errFactorialNotInteger => '階乗は整数にのみ使えます。';

  @override
  String get errFactorialNegative => '負の数の階乗です。';

  @override
  String get errFactorialTooLarge => '階乗の値が大きすぎます。';

  @override
  String get errPowerUndefined => 'この累乗は定義されていません。';

  @override
  String get errOutOfRange => '結果が大きすぎるか小さすぎます。';

  @override
  String get opPlus => '加算';

  @override
  String get opMinus => '減算または負号';

  @override
  String get opTimes => '乗算';

  @override
  String get opDivide => '除算';

  @override
  String get opLparen => '開き丸括弧';

  @override
  String get opRparen => '閉じ丸括弧';

  @override
  String get opPower => '累乗 (**)';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFactorial => '階乗';

  @override
  String get opAbs => '絶対値';

  @override
  String get opFloor => '床関数（切り捨て）';

  @override
  String get opCeil => '天井関数（切り上げ）';

  @override
  String get opEquals => '等号';

  @override
  String get rankingTitle => '生存者の殿堂';

  @override
  String get rankingEmpty => 'まだ生存者がいません。最初の一人になろう！';

  @override
  String get you => 'あなた';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count枚',
      one: '1枚',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => '解決済みプレートの墓地';

  @override
  String get historyEmpty => 'まだ解決したプレートがありません。ゾンビの群れが待っています。';

  @override
  String get allLevels => 'すべて';

  @override
  String get withHint => 'ヒント使用';

  @override
  String get settingsTitle => '設定';

  @override
  String get appearance => '外観';

  @override
  String get themeMode => 'テーマ';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themePresets => 'プリセットテーマ';

  @override
  String get presetClassic => 'クラシック';

  @override
  String get presetToxic => 'トキシック';

  @override
  String get presetBloodMoon => 'ブラッドムーン';

  @override
  String get presetMidnight => 'ミッドナイト';

  @override
  String get presetFog => '墓地の霧';

  @override
  String get presetPumpkin => 'パンプキン';

  @override
  String get seedColor => 'シードカラー';

  @override
  String get customColor => 'カスタムカラー';

  @override
  String get hue => '色相';

  @override
  String get saturation => '彩度';

  @override
  String get fontFamily => 'フォント';

  @override
  String get fontSize => 'フォントサイズ';

  @override
  String get fontPreview => '素早いゾンビが 8 1 3 1 を解く。';

  @override
  String get game => 'ゲーム';

  @override
  String get soundEffects => '効果音';

  @override
  String get soundEffectsDesc => '初期設定ではオフです。銃声、うめき声、チャイム。';

  @override
  String get zombieSpeed => 'ゾンビの速度';

  @override
  String get speedOff => '禅';

  @override
  String get speedSlow => '遅い';

  @override
  String get speedNormal => '普通';

  @override
  String get speedFast => '速い';

  @override
  String get account => 'アカウント';

  @override
  String signedInAs(String email) {
    return '$email としてログイン中';
  }

  @override
  String get nickname => 'ランキングに表示されるニックネーム';

  @override
  String get save => '保存';

  @override
  String get nicknameSaved => 'ニックネームを保存しました';

  @override
  String get signOut => 'ログアウト';

  @override
  String get resetSettings => '初期設定に戻す';

  @override
  String get anonymousSurvivor => '名無しの生存者';

  @override
  String get signIn => 'ログイン';

  @override
  String get signInSubtitle => 'メールアドレスでログインまたは新規登録してください。';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get confirmPasswordLabel => 'パスワードの確認';

  @override
  String get signInWithGoogle => 'Googleで続ける';

  @override
  String get continueAsGuest => 'ログインせずにプレイ';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get resetPasswordSent => 'パスワード再設定用のメールを送信しました。';

  @override
  String get authInvalidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get authWeakPassword => 'パスワードは6文字以上にしてください。';

  @override
  String get authPasswordsMismatch => 'パスワードが一致しません。';

  @override
  String authErrorGeneric(String error) {
    return '認証に失敗しました: $error';
  }

  @override
  String get orDivider => 'または';

  @override
  String get accountTooltip => 'アカウント';

  @override
  String get guestModeTitle => 'ゲストモード';

  @override
  String get guestModeDesc =>
      '進行状況はこの端末に保存されます。クラウドに同期してランキングに参加するにはログインしてください。';

  @override
  String get guestRankingNotice => 'グローバルランキングを表示し、スコアをクラウドに保存するにはログインしてください。';

  @override
  String get guestHistoryNotice =>
      'この端末で解いたプレートを表示しています。クラウドに保存するにはログインしてください。';

  @override
  String get signInToSync => 'ログイン / アカウント作成';

  @override
  String get dragHint => '演算子を数字の間の隙間にドラッグするか、隙間をタップして選んでください。';

  @override
  String selectedLanguage(String name) {
    return '言語: $name';
  }
}
