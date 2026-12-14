// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get numberDifficultyTitle => 'Độ khó của số';

  @override
  String get numberDifficultyAny => 'Bất kỳ';

  @override
  String get numberDifficultyVeryHard => 'Rất khó';

  @override
  String get numberDifficultyBrutal => 'Cực khó';

  @override
  String get noPlatesForDifficulty =>
      'Không có biển số chưa giải nào với độ khó số này ở cấp công cụ này. Hãy chọn tổ hợp khác.';

  @override
  String get appTitle => 'Mathing of the Dead';

  @override
  String get tagline =>
      'Biến biển số của mỗi thây ma thành một đẳng thức đúng trước khi nó tiến tới chỗ bạn.';

  @override
  String get developedBy => 'Phát triển bởi';

  @override
  String groupMember(int index, String name) {
    return 'Thành viên $index — $name';
  }

  @override
  String get professorCredit =>
      'Dựa trên trò chơi Emplake của GS. Walter Carnielli';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageName => 'Tiếng Việt';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get firebaseMissingTitle => 'Firebase chưa được cấu hình';

  @override
  String get firebaseMissingBody =>
      'Hãy chạy \"flutterfire configure\" để tạo tệp lib/firebase_options.dart rồi khởi động lại ứng dụng.';

  @override
  String firebaseErrorBody(String error) {
    return 'Không thể kết nối tới Firebase: $error';
  }

  @override
  String get navPlay => 'Chơi';

  @override
  String get navRanking => 'Bảng xếp hạng';

  @override
  String get navHistory => 'Nghĩa địa';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get navHelp => 'Trợ giúp';

  @override
  String get helpTitle => 'Cách sinh tồn';

  @override
  String get helpGoalTitle => 'Mục tiêu';

  @override
  String get helpGoalBody =>
      'Mỗi thây ma mang một tấm biển gồm bốn chữ số. Hãy giữ nguyên thứ tự các chữ số, thêm các toán tử và một dấu \"=\" để tạo thành đẳng thức đúng. Ví dụ: 8 1 3 1 → √(8 + 1) = 3**1.';

  @override
  String get helpBuildTitle => 'Lắp ghép tấm biển';

  @override
  String get helpBuildBody =>
      'Kéo các toán tử từ băng đạn vào các khoảng trống giữa các chữ số (hoặc trước/sau chúng), hoặc chạm vào một khoảng trống để nhắm (con trỏ phát sáng) rồi chạm vào nút toán tử. Kéo một toán tử trên biển để chuyển sang khoảng trống khác hoặc kéo ra ngoài biển (hay chạm vào nó) để xóa — bạn cũng có thể gõ trực tiếp bằng bàn phím. Không bao giờ được ghép liền các chữ số: 1 2 không phải là mười hai. Thứ tự ưu tiên: × và ÷ trước + và −; √ và ∛ chỉ áp dụng cho số ngay sau nó và ! chỉ áp dụng cho phần ngay trước nó (√9! = (√9)! = 6). Dùng dấu ngoặc đơn để thay đổi thứ tự. Giai thừa ! của số không nguyên sẽ lấy phần nguyên: (√8)! = 2! = 2.';

  @override
  String get helpKeyboardTitle => 'Bàn phím (typing of the dead!)';

  @override
  String get helpKeyboardBody =>
      'Gõ trực tiếp + - * / ( ) ! =. ** hoặc ^ là lũy thừa, s là √, c là ∛, | là giá trị tuyệt đối, [ ] là hàm sàn (floor) và { } là hàm trần (ceiling). Gõ chữ số tiếp theo sẽ chỉ nhảy qua chữ số đó. ← → di chuyển con trỏ, Backspace xóa, Enter bắn và Esc xóa hết.';

  @override
  String get helpLevelsTitle => 'Cấp độ';

  @override
  String get helpLevelsBody =>
      'Dễ có đầy đủ mọi toán tử và là cấp độ duy nhất chấp nhận phép chia không nguyên như 5/2. Trung bình bỏ hàm sàn và hàm trần, Nâng cao bỏ thêm lũy thừa và căn bậc ba, còn Khó chỉ giữ lại + - × ÷, dấu ngoặc đơn và giá trị tuyệt đối.';

  @override
  String get helpScoreTitle => 'Điểm số';

  @override
  String get helpScoreBody =>
      'Cấp độ khó hơn cho nhiều điểm hơn. Trả lời nhanh và giữ chuỗi đúng liên tiếp sẽ có điểm thưởng. Dùng gợi ý tốn 75% số điểm của tấm biển. Bạn có thể bỏ qua một tấm biển bất kỳ lúc nào, nhưng thây ma vẫn tiếp tục tiến từ vị trí cũ, và một tấm biển đã giải sẽ không bao giờ xuất hiện lại ở cấp độ đó.';

  @override
  String get close => 'Đóng';

  @override
  String get chooseBattle => 'Chọn trận chiến';

  @override
  String welcomeBack(String name) {
    return 'Chào mừng trở lại, $name!';
  }

  @override
  String get totalScore => 'Tổng điểm';

  @override
  String get platesSolved => 'Biển đã giải';

  @override
  String get bestStreak => 'Chuỗi tốt nhất';

  @override
  String get levelEasy => 'Dễ';

  @override
  String get levelIntermediate => 'Trung bình';

  @override
  String get levelAdvanced => 'Nâng cao';

  @override
  String get levelHard => 'Khó';

  @override
  String get levelEasyDesc =>
      'Đầy đủ kho vũ khí, bao gồm hàm sàn, hàm trần và phép chia thập phân.';

  @override
  String get levelIntermediateDesc =>
      'Căn thức, lũy thừa và giai thừa. Phép chia phải chia hết.';

  @override
  String get levelAdvancedDesc =>
      'Chỉ có căn bậc hai và giai thừa. Phép chia phải chia hết.';

  @override
  String get levelHardDesc =>
      'Chỉ bốn phép tính cơ bản, ngoặc đơn và giá trị tuyệt đối.';

  @override
  String pointsPerPlate(int points) {
    return '$points điểm mỗi biển';
  }

  @override
  String solvedAtLevel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã giải $count biển',
      one: 'Đã giải 1 biển',
      zero: 'Chưa giải được biển nào',
    );
    return '$_temp0';
  }

  @override
  String get startLevel => 'Chiến đấu';

  @override
  String get loadingGraveyard => 'Đang đào lên các tấm biển chưa giải…';

  @override
  String loadError(String error) {
    return 'Không thể tải dữ liệu của bạn: $error';
  }

  @override
  String get retry => 'Thử lại';

  @override
  String get score => 'Điểm';

  @override
  String streak(int count) {
    return 'Chuỗi ×$count';
  }

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count mạng',
      one: 'Còn 1 mạng',
    );
    return '$_temp0';
  }

  @override
  String get zenMode => 'Chế độ Zen: thây ma đang chờ bạn';

  @override
  String get fire => 'Kiểm tra (Enter)';

  @override
  String get clear => 'Xóa';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get hint => 'Gợi ý';

  @override
  String get backToLevels => 'Quay lại cấp độ';

  @override
  String get soundOn => 'Bật âm thanh';

  @override
  String get soundOff => 'Tắt âm thanh';

  @override
  String get aimHint =>
      'Chạm vào khoảng trống để nhắm · chạm toán tử để lắp · chạm toán tử trên biển để gỡ';

  @override
  String get verifyTooltip =>
      'Kiểm tra xem hai vế có bằng nhau không và bắn thây ma (Enter)';

  @override
  String get latexPreview => 'Xem trước LaTeX';

  @override
  String get yourEquation => 'Phương trình của bạn';

  @override
  String plateLabel(String number) {
    return 'Biển $number';
  }

  @override
  String get hintTitle => 'Nhà tiên tri thì thầm…';

  @override
  String get hintCost => 'Dùng gợi ý sẽ giảm 75% phần thưởng của tấm biển này.';

  @override
  String get hintThinking => 'Đang hỏi ý kiến nhà tiên tri…';

  @override
  String get hintNone =>
      'Ngay cả nhà tiên tri cũng không tìm ra đáp án. Đây có thể là một trong những tấm biển cực khó — hãy cân nhắc bỏ qua.';

  @override
  String get showHint => 'Tiết lộ';

  @override
  String get cancel => 'Hủy';

  @override
  String headshot(int points) {
    return 'Phát bắn chí mạng! +$points';
  }

  @override
  String get zombieGotYou => 'Thây ma đã tóm được bạn!';

  @override
  String get youGotIt => 'Chính xác!';

  @override
  String get nextZombie => 'Thây ma tiếp theo';

  @override
  String get possibleSolution => 'Một lời giải khả dĩ:';

  @override
  String get noKnownSolution => 'Không tìm thấy lời giải cho tấm biển này.';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get gameOver => 'Trò chơi kết thúc';

  @override
  String finalScore(int score) {
    return 'Điểm lượt này: $score';
  }

  @override
  String platesThisRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biển lượt này',
      one: '1 biển lượt này',
      zero: 'Chưa có biển nào lượt này',
    );
    return '$_temp0';
  }

  @override
  String get playAgain => 'Chơi lại';

  @override
  String get allSolved =>
      'Bạn đã giải hết mọi tấm biển ở cấp độ này. Huyền thoại!';

  @override
  String get skipped => 'Đã bỏ qua tấm biển';

  @override
  String saveFailed(String error) {
    return 'Không thể lưu tiến trình của bạn: $error';
  }

  @override
  String valuesDiffer(String left, String right) {
    return 'Hai vế khác nhau: $left ≠ $right';
  }

  @override
  String get errEmptyPlate => 'Tấm biển đang trống.';

  @override
  String get errMissingEquals => 'Hãy thêm một dấu \"=\".';

  @override
  String get errMultipleEquals => 'Chỉ sử dụng một dấu \"=\".';

  @override
  String get errEmptySide => 'Cả hai vế của dấu \"=\" đều cần có chữ số.';

  @override
  String get errMissingOperator =>
      'Hai số đứng cạnh nhau mà không có toán tử ở giữa.';

  @override
  String get errUnexpectedToken => 'Toán tử này đặt sai vị trí.';

  @override
  String get errMissingOperand => 'Một toán tử đang thiếu số hạng.';

  @override
  String get errUnclosedBracket => 'Dấu ngoặc này chưa được đóng.';

  @override
  String get errUnmatchedClose =>
      'Dấu ngoặc đóng này không khớp với dấu mở nào (hoặc sai loại).';

  @override
  String get errOperatorNotAllowed =>
      'Toán tử này không được phép ở cấp độ hiện tại.';

  @override
  String get errDivisionByZero => 'Chia cho 0.';

  @override
  String get errNonIntegerDivision =>
      'Ở cấp độ này chỉ cho phép phép chia hết (số nguyên).';

  @override
  String get errNegativeSqrt => 'Căn bậc hai của số âm.';

  @override
  String get errFactorialNotInteger => 'Giai thừa chỉ dùng cho số nguyên.';

  @override
  String get errFactorialNegative => 'Giai thừa của số âm.';

  @override
  String get errFactorialTooLarge => 'Giai thừa đó quá lớn.';

  @override
  String get errPowerUndefined => 'Lũy thừa này không xác định.';

  @override
  String get errOutOfRange => 'Kết quả quá lớn hoặc quá nhỏ.';

  @override
  String get opPlus => 'Phép cộng';

  @override
  String get opMinus => 'Phép trừ hoặc dấu âm';

  @override
  String get opTimes => 'Phép nhân';

  @override
  String get opDivide => 'Phép chia';

  @override
  String get opLparen => 'Mở ngoặc đơn';

  @override
  String get opRparen => 'Đóng ngoặc đơn';

  @override
  String get opPower => 'Lũy thừa (**)';

  @override
  String get opSqrt => 'Căn bậc hai';

  @override
  String get opCbrt => 'Căn bậc ba';

  @override
  String get opFactorial => 'Giai thừa';

  @override
  String get opAbs => 'Giá trị tuyệt đối';

  @override
  String get opFloor => 'Hàm sàn (floor)';

  @override
  String get opCeil => 'Hàm trần (ceiling)';

  @override
  String get opEquals => 'Dấu bằng';

  @override
  String get rankingTitle => 'Đại sảnh Người sống sót';

  @override
  String get rankingEmpty =>
      'Chưa có người sống sót nào. Hãy là người đầu tiên!';

  @override
  String get you => 'Bạn';

  @override
  String pointsShort(int points) {
    return '$points điểm';
  }

  @override
  String platesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biển',
      one: '1 biển',
    );
    return '$_temp0';
  }

  @override
  String get historyTitle => 'Nghĩa địa các biển đã giải';

  @override
  String get historyEmpty => 'Chưa giải được biển nào. Bầy thây ma đang chờ.';

  @override
  String get allLevels => 'Tất cả';

  @override
  String get withHint => 'có gợi ý';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get appearance => 'Giao diện';

  @override
  String get themeMode => 'Chủ đề';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get themePresets => 'Chủ đề có sẵn';

  @override
  String get presetClassic => 'Cổ điển';

  @override
  String get presetToxic => 'Độc hại';

  @override
  String get presetBloodMoon => 'Trăng máu';

  @override
  String get presetMidnight => 'Nửa đêm';

  @override
  String get presetFog => 'Sương mù nghĩa địa';

  @override
  String get presetPumpkin => 'Bí ngô';

  @override
  String get seedColor => 'Màu gốc';

  @override
  String get customColor => 'Màu tùy chỉnh';

  @override
  String get hue => 'Sắc độ';

  @override
  String get saturation => 'Độ bão hòa';

  @override
  String get fontFamily => 'Phông chữ';

  @override
  String get fontSize => 'Cỡ chữ';

  @override
  String get fontPreview => 'Thây ma nhanh nhẹn giải 8 1 3 1.';

  @override
  String get game => 'Trò chơi';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get soundEffectsDesc =>
      'Mặc định tắt. Tiếng súng, tiếng rên và tiếng chuông.';

  @override
  String get zombieSpeed => 'Tốc độ thây ma';

  @override
  String get speedOff => 'Zen';

  @override
  String get speedSlow => 'Chậm';

  @override
  String get speedNormal => 'Bình thường';

  @override
  String get speedFast => 'Nhanh';

  @override
  String get account => 'Tài khoản';

  @override
  String signedInAs(String email) {
    return 'Đã đăng nhập với $email';
  }

  @override
  String get nickname => 'Biệt danh hiển thị trên bảng xếp hạng';

  @override
  String get save => 'Lưu';

  @override
  String get nicknameSaved => 'Đã lưu biệt danh';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get resetSettings => 'Khôi phục cài đặt mặc định';

  @override
  String get anonymousSurvivor => 'Người sống sót ẩn danh';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signInSubtitle =>
      'Đăng nhập hoặc tạo tài khoản bằng email của bạn.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get confirmPasswordLabel => 'Xác nhận mật khẩu';

  @override
  String get signInWithGoogle => 'Tiếp tục với Google';

  @override
  String get continueAsGuest => 'Chơi không cần đăng nhập';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get resetPasswordSent => 'Đã gửi email đặt lại mật khẩu.';

  @override
  String get authInvalidEmail => 'Nhập một địa chỉ email hợp lệ.';

  @override
  String get authWeakPassword => 'Mật khẩu phải có ít nhất 6 ký tự.';

  @override
  String get authPasswordsMismatch => 'Mật khẩu không khớp.';

  @override
  String authErrorGeneric(String error) {
    return 'Xác thực thất bại: $error';
  }

  @override
  String get orDivider => 'hoặc';

  @override
  String get accountTooltip => 'Tài khoản';

  @override
  String get guestModeTitle => 'Chế độ khách';

  @override
  String get guestModeDesc =>
      'Tiến trình của bạn được lưu trên thiết bị này. Đăng nhập để đồng bộ lên đám mây và tham gia bảng xếp hạng.';

  @override
  String get guestRankingNotice =>
      'Đăng nhập để xem bảng xếp hạng toàn cầu và lưu điểm của bạn lên đám mây.';

  @override
  String get guestHistoryNotice =>
      'Đang hiển thị các biển đã giải trên thiết bị này. Đăng nhập để lưu lên đám mây.';

  @override
  String get signInToSync => 'Đăng nhập / Tạo tài khoản';

  @override
  String get dragHint =>
      'Kéo các toán tử vào khoảng trống giữa các chữ số, hoặc chạm vào khoảng trống và chọn.';

  @override
  String selectedLanguage(String name) {
    return 'Ngôn ngữ: $name';
  }
}
