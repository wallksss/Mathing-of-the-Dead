// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get numberDifficultyTitle => '数字难度';

  @override
  String get numberDifficultyAny => '任意';

  @override
  String get numberDifficultyVeryHard => '非常难';

  @override
  String get numberDifficultyBrutal => '极难';

  @override
  String get noPlatesForDifficulty => '此工具级别没有该数字难度的未解车牌。请选择其他组合。';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline => '在僵尸靠近你之前，把它的车牌变成一个成立的等式。';

  @override
  String get developedBy => '开发团队';

  @override
  String groupMember(int index, String name) {
    return '成员 $index — $name';
  }

  @override
  String get professorCredit => '基于 Walter Carnielli 教授的 Emplake';

  @override
  String get language => '语言';

  @override
  String get languageName => '中文';

  @override
  String get createAccount => '创建账号';

  @override
  String get firebaseMissingTitle => '尚未配置 Firebase';

  @override
  String get firebaseMissingBody =>
      '请运行 \"flutterfire configure\" 生成 lib/firebase_options.dart，然后重启应用。';

  @override
  String firebaseErrorBody(String error) {
    return '无法连接到 Firebase：$error';
  }

  @override
  String get navPlay => '开始';

  @override
  String get navRanking => '排行榜';

  @override
  String get navHistory => '墓地';

  @override
  String get navSettings => '设置';

  @override
  String get navHelp => '帮助';

  @override
  String get helpTitle => '求生指南';

  @override
  String get helpGoalTitle => '目标';

  @override
  String get helpGoalBody =>
      '每只僵尸都带着一块有四个数字的车牌。保持数字顺序不变，添加运算符和一个 \"=\" 来组成成立的等式。示例：8 1 3 1 → √(8 + 1) = 3**1。';

  @override
  String get helpBuildTitle => '装填车牌';

  @override
  String get helpBuildBody =>
      '将运算符从弹药带拖入数字之间的空位（或数字前后），或者点击空位瞄准（发光光标）再点击运算符按钮。拖动车牌上的运算符可将其移至其他空位，拖出车牌外（或点击它）即可移除——你也可以直接用键盘输入。数字绝不能拼接：1 2 不是十二。运算优先级：× 和 ÷ 先于 + 和 −；√ 和 ∛ 仅作用于其紧邻后面的数，而 ! 仅作用于其前面的部分（√9! = (√9)! = 6）。可使用括号改变优先级。非整数的 ! 取其整数部分：(√8)! = 2! = 2。';

  @override
  String get helpKeyboardTitle => '键盘（typing of the dead!）';

  @override
  String get helpKeyboardBody =>
      '直接输入 + - * / ( ) ! =。** 或 ^ 表示乘方，s 为 √，c 为 ∛，| 为绝对值，[ ] 为向下取整，{ } 为向上取整。输入下一个数字只会跳过它。← → 移动光标，Backspace 删除，Enter 开火，Esc 清空。';

  @override
  String get helpLevelsTitle => '难度等级';

  @override
  String get helpLevelsBody =>
      '简单包含所有运算符，且是唯一允许非整数除法（如 5/2）的等级。中等移除了向下和向上取整，高级还会移除乘方和立方根，困难仅保留 + - × ÷、括号和绝对值。';

  @override
  String get helpScoreTitle => '得分';

  @override
  String get helpScoreBody =>
      '难度越高的等级分值越高。快速作答并保持连击可获得加成。使用提示会扣除该车牌 75% 的分数。你可以随时跳过车牌，但僵尸会从原位置继续逼近，且已解出的车牌不会在该等级再次出现。';

  @override
  String get close => '关闭';

  @override
  String get chooseBattle => '选择你的战场';

  @override
  String welcomeBack(String name) {
    return '欢迎回来，$name！';
  }

  @override
  String get totalScore => '总分';

  @override
  String get platesSolved => '已解车牌';

  @override
  String get bestStreak => '最高连击';

  @override
  String get levelEasy => '简单';

  @override
  String get levelIntermediate => '中等';

  @override
  String get levelAdvanced => '高级';

  @override
  String get levelHard => '困难';

  @override
  String get levelEasyDesc => '完整武器库，包含取整和分数除法。';

  @override
  String get levelIntermediateDesc => '方根、乘方与阶乘。除法必须整除。';

  @override
  String get levelAdvancedDesc => '仅含平方根与阶乘。除法必须整除。';

  @override
  String get levelHardDesc => '仅含四则运算、括号与绝对值。';

  @override
  String pointsPerPlate(int points) {
    return '每块车牌 $points 分';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已解出 $count 块车牌',
      one: '已解出 1 块车牌',
      zero: '尚未解出任何车牌',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => '开战';

  @override
  String get loadingGraveyard => '正在挖掘未解车牌…';

  @override
  String loadError(String error) {
    return '无法加载你的数据：$error';
  }

  @override
  String get retry => '重试';

  @override
  String get score => '得分';

  @override
  String streak(int count) {
    return '连击 ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩余 $count 条生命',
      one: '剩余 1 条生命',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => '禅模式：僵尸会等你';

  @override
  String get fire => '验证 (Enter)';

  @override
  String get clear => '清空';

  @override
  String get skip => '跳过';

  @override
  String get hint => '提示';

  @override
  String get backToLevels => '返回等级';

  @override
  String get soundOn => '开启音效';

  @override
  String get soundOff => '关闭音效';

  @override
  String get aimHint => '点击空位瞄准 · 点击运算符装填 · 点击车牌上的运算符移除';

  @override
  String get verifyTooltip => '检查等式两边是否相等并向僵尸开火 (Enter)';

  @override
  String get latexPreview => 'LaTeX 预览';

  @override
  String get yourEquation => '你的等式';

  @override
  String plateLabel(String number) {
    return '车牌 $number';
  }

  @override
  String get hintTitle => '神谕低语…';

  @override
  String get hintCost => '使用提示会使这块车牌的奖励减少 75%。';

  @override
  String get hintThinking => '正在请示神谕…';

  @override
  String get hintNone => '连神谕也没找到答案。这可能是极难的车牌之一——考虑跳过它吧。';

  @override
  String get showHint => '显示';

  @override
  String get cancel => '取消';

  @override
  String headshot(int points) {
    return '爆头！+$points';
  }

  @override
  String get zombieGotYou => '僵尸抓住你了！';

  @override
  String get youGotIt => '答对了！';

  @override
  String get nextZombie => '下一只僵尸';

  @override
  String get possibleSolution => '一种可行解法：';

  @override
  String get noKnownSolution => '未找到该车牌的解法。';

  @override
  String get continueLabel => '继续';

  @override
  String get gameOver => '游戏结束';

  @override
  String finalScore(int score) {
    return '本局得分：$score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本局 $count 块车牌',
      one: '本局 1 块车牌',
      zero: '本局 0 块车牌',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => '再玩一次';

  @override
  String get allSolved => '你已经解出了这个等级的所有车牌。传奇！';

  @override
  String get skipped => '已跳过车牌';

  @override
  String saveFailed(String error) {
    return '无法保存你的进度：$error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return '两边不相等：$left ≠ $right';
  }

  @override
  String get errEmptyPlate => '车牌为空。';

  @override
  String get errMissingEquals => '请添加一个 \"=\" 号。';

  @override
  String get errMultipleEquals => '只能使用一个 \"=\" 号。';

  @override
  String get errEmptySide => '\"=\" 两边都需要有数字。';

  @override
  String get errMissingOperator => '两个数字之间缺少运算符。';

  @override
  String get errUnexpectedToken => '此运算符放错了位置。';

  @override
  String get errMissingOperand => '运算符缺少运算数。';

  @override
  String get errUnclosedBracket => '此括号从未闭合。';

  @override
  String get errUnmatchedClose => '此闭合符号没有匹配的开启符号（或类型不匹配）。';

  @override
  String get errOperatorNotAllowed => '当前等级不允许使用此运算符。';

  @override
  String get errDivisionByZero => '不能除以零。';

  @override
  String get errNonIntegerDivision => '当前等级仅允许整除。';

  @override
  String get errNegativeSqrt => '负数不能开平方根。';

  @override
  String get errFactorialNotInteger => '阶乘仅适用于整数。';

  @override
  String get errFactorialNegative => '负数没有阶乘。';

  @override
  String get errFactorialTooLarge => '该阶乘结果过大。';

  @override
  String get errPowerUndefined => '该乘方无定义。';

  @override
  String get errOutOfRange => '结果过大或过小。';

  @override
  String get opPlus => '加法';

  @override
  String get opMinus => '减法或负号';

  @override
  String get opTimes => '乘法';

  @override
  String get opDivide => '除法';

  @override
  String get opLparen => '左括号';

  @override
  String get opRparen => '右括号';

  @override
  String get opPower => '乘方 (**)';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFactorial => '阶乘';

  @override
  String get opAbs => '绝对值';

  @override
  String get opFloor => '向下取整';

  @override
  String get opCeil => '向上取整';

  @override
  String get opEquals => '等号';

  @override
  String get rankingTitle => '幸存者大厅';

  @override
  String get rankingEmpty => '暂无幸存者。成为第一名吧！';

  @override
  String get you => '你';

  @override
  String pointsShort(int points) {
    return '$points 分';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 块车牌',
      one: '1 块车牌',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => '已解车牌墓地';

  @override
  String get historyEmpty => '尚未解出任何车牌。尸潮正在等待。';

  @override
  String get allLevels => '全部';

  @override
  String get withHint => '使用提示';

  @override
  String get settingsTitle => '设置';

  @override
  String get appearance => '外观';

  @override
  String get themeMode => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themePresets => '预设主题';

  @override
  String get presetClassic => '经典';

  @override
  String get presetToxic => '剧毒';

  @override
  String get presetBloodMoon => '血月';

  @override
  String get presetMidnight => '午夜';

  @override
  String get presetFog => '墓地迷雾';

  @override
  String get presetPumpkin => '南瓜';

  @override
  String get seedColor => '主题基准色';

  @override
  String get customColor => '自定义颜色';

  @override
  String get hue => '色相';

  @override
  String get saturation => '饱和度';

  @override
  String get fontFamily => '字体';

  @override
  String get fontSize => '字体大小';

  @override
  String get fontPreview => '敏捷的僵尸解出了 8 1 3 1。';

  @override
  String get game => '游戏';

  @override
  String get soundEffects => '音效';

  @override
  String get soundEffectsDesc => '默认关闭。枪声、低吼与提示音。';

  @override
  String get zombieSpeed => '僵尸速度';

  @override
  String get speedOff => '禅';

  @override
  String get speedSlow => '慢速';

  @override
  String get speedNormal => '正常';

  @override
  String get speedFast => '快速';

  @override
  String get account => '账号';

  @override
  String signedInAs(String email) {
    return '已登录：$email';
  }

  @override
  String get nickname => '排行榜显示的昵称';

  @override
  String get save => '保存';

  @override
  String get nicknameSaved => '昵称已保存';

  @override
  String get signOut => '退出登录';

  @override
  String get resetSettings => '恢复默认设置';

  @override
  String get anonymousSurvivor => '匿名幸存者';

  @override
  String get signIn => '登录';

  @override
  String get signInSubtitle => '使用你的电子邮箱登录或创建账号。';

  @override
  String get emailLabel => '电子邮箱';

  @override
  String get passwordLabel => '密码';

  @override
  String get confirmPasswordLabel => '确认密码';

  @override
  String get signInWithGoogle => '使用 Google 继续';

  @override
  String get continueAsGuest => '不登录直接游玩';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get resetPasswordSent => '密码重置邮件已发送。';

  @override
  String get authInvalidEmail => '请输入有效的电子邮箱地址。';

  @override
  String get authWeakPassword => '密码至少需要 6 个字符。';

  @override
  String get authPasswordsMismatch => '两次输入的密码不一致。';

  @override
  String authErrorGeneric(String error) {
    return '身份验证失败：$error';
  }

  @override
  String get orDivider => '或';

  @override
  String get accountTooltip => '账号';

  @override
  String get guestModeTitle => '游客模式';

  @override
  String get guestModeDesc => '你的进度保存在此设备上。登录即可同步到云端并加入排行榜。';

  @override
  String get guestRankingNotice => '登录即可查看全球排行榜并将你的分数保存到云端。';

  @override
  String get guestHistoryNotice => '当前显示此设备上已解出的车牌。登录即可保存到云端。';

  @override
  String get signInToSync => '登录 / 创建账号';

  @override
  String get dragHint => '将运算符拖入数字之间的空位，或点击空位后选择一个运算符。';

  @override
  String selectedLanguage(String name) {
    return '语言：$name';
  }
}
