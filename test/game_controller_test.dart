import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mathing_of_the_dead/core/prefs.dart';
import 'package:mathing_of_the_dead/data/models.dart';
import 'package:mathing_of_the_dead/data/user_repository.dart';
import 'package:mathing_of_the_dead/game/engine/difficulty.dart';
import 'package:mathing_of_the_dead/game/engine/unsolvable_plates.dart';
import 'package:mathing_of_the_dead/game/engine/tokens.dart';
import 'package:mathing_of_the_dead/game/game_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeRepo implements UserRepository {
  final saved = <SolveRecord>[];
  int runs = 0;

  @override
  Future<void> recordSolve(
    String uid,
    SolveRecord record, {
    required int streak,
  }) async {
    saved.add(record);
  }

  @override
  Future<void> recordRun(String uid, int runScore) async => runs++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoAuth implements FirebaseAuth {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

String plain(GameState s) => s.tokens.map((t) => t.plain).join();

void main() {
  late ProviderContainer container;
  late _FakeRepo repo;
  late SharedPreferences prefs;

  GameController c() => container.read(gameControllerProvider.notifier);
  GameState s() => container.read(gameControllerProvider)!;

  /// Starts a game and forces the plate to [plate].
  void startWith(String plate, Difficulty level) {
    final saved =
        '{"plate":"$plate","tokens":[${plate.split('').map((d) => '"$d"').join(',')}],'
        '"cursor":0,"score":0,"lives":3,"streak":0,"solvedThisRun":0,'
        '"usedHint":false,"progress":0,"serial":0}';
    prefs.setString(PrefKeys.game('u1', level.name), saved);
    c().start(level, {}, 'u1');
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _FakeRepo();
    container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        userRepositoryProvider.overrideWithValue(repo),
        firebaseAuthProvider.overrideWithValue(_NoAuth()),
      ],
    );
    container.listen(gameControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  test('new plate starts with "=" in the middle and four digits', () {
    c().start(Difficulty.easy, {}, 'u1');
    expect(s().tokens.whereType<DigitToken>(), hasLength(4));
    expect(s().tokens[2], isA<OpToken>());
    expect((s().tokens[2] as OpToken).op, Op.equals);
  });

  test('typing builds and solves √(8+1)=3**1', () async {
    startWith('8131', Difficulty.intermediate);
    for (final ch in 's(8+1)=3**1'.split('')) {
      c().type(ch);
    }
    expect(plain(s()), 's(8+1)=3**1');
    final result = c().fire();
    expect(result.isCorrect, isTrue);
    expect(s().score, greaterThan(0));
    expect(s().streak, 1);
    expect(s().plate, isNot('8131'));
    await Future<void>.delayed(Duration.zero);
    expect(repo.saved.single.plate, '8131');
    expect(repo.saved.single.latex, r'\sqrt{8 + 1} = 3^{1}');
  });

  test('the professor\'s compound expressions can be typed', () {
    for (final (plate, expr) in [
      ('3878', '--(c(-(3!-s(8)))+7!!)=c(s(8!))'),
      ('2681', 's(s(-(2-6)!!)!)=(s8)*1!'),
    ]) {
      startWith(plate, Difficulty.easy);
      for (final ch in expr.split('')) {
        c().type(ch);
      }
      expect(plain(s()), expr);
    }
  });

  test('clear keeps the "=" in its starting place', () {
    startWith('1234', Difficulty.easy);
    for (final ch in '(1+2)!=3!*4'.split('')) {
      c().type(ch);
    }
    c().clear();
    expect(plain(s()), '12=34');
  });

  test('an operator fits between any two delimiters', () {
    startWith('2681', Difficulty.easy);
    for (final ch in '((2))!!=6*8*1'.split('')) {
      c().type(ch);
    }
    expect(plain(s()), '((2))!!=6*8*1');
    c().setCursor(1); // between "(" and "("
    c().type('-');
    expect(plain(s()), '(-(2))!!=6*8*1');
    c().setCursor(5); // between ")" and ")"
    c().type('!');
    expect(plain(s()), '(-(2)!)!!=6*8*1');
    c().setCursor(8); // between the two closing factorials
    c().type('s');
    expect(plain(s()), '(-(2)!)!s!=6*8*1');
  });

  test('the four digits keep the given order and can never be removed', () {
    startWith('8131', Difficulty.easy);
    final digits = s().tokens.whereType<DigitToken>().toList();
    // Tapping a digit on the plate must not remove it.
    c().removeToken(digits.first.id);
    expect(
      s().tokens.whereType<DigitToken>().map((d) => d.value).join(),
      '8131',
    );
    // Backspace/Delete only move past digits, they never delete them.
    c().setCursor(1);
    c().backspace();
    c().deleteForward();
    expect(
      s().tokens.whereType<DigitToken>().map((d) => d.value).join(),
      '8131',
    );
    expect(s().tokens.whereType<DigitToken>().length, 4);
  });

  test('nested |x|, ⌊x⌋ and ⌈x⌉ can be typed', () {
    startWith('2681', Difficulty.easy);
    for (final ch in '|-[{2}]|=6-8+1*'.split('')) {
      c().type(ch);
    }
    expect(plain(s()).startsWith('|-[{2}]|'), isTrue, reason: plain(s()));
  });

  test('only one "=": loading it again moves it', () {
    startWith('1234', Difficulty.hard);
    c().type('=');
    c().setCursor(4); // between 3 and 4
    c().type('=');
    expect(plain(s()), '123=4');
  });

  test('smart abs inserts opening then closing bar', () {
    startWith('2534', Difficulty.hard);
    c().press(OpButton.abs); // |2
    c().type('2');
    c().type('-');
    c().type('5');
    c().press(OpButton.abs); // closes
    c().type('=');
    expect(plain(s()), '|2-5|=34');
    final ops = s().tokens.whereType<OpToken>().map((t) => t.op).toList();
    expect(ops.first, Op.absOpen);
    expect(ops[2], Op.absClose);
  });

  test('operators of other levels are rejected', () {
    startWith('1234', Difficulty.hard); // -1+2+3=4
    c().type('s');
    expect(s().event, isA<InvalidKeyEvent>());
    expect(plain(s()), '1234');
  });

  test('backspace removes operators but never digits', () {
    startWith('1234', Difficulty.easy);
    c().setCursor(3); // after "="
    c().backspace();
    expect(plain(s()), '1234');
    c().backspace();
    expect(plain(s()), '1234');
    expect(s().cursor, 1);
  });

  test('wrong answer keeps the plate and reports the error', () {
    startWith('1234', Difficulty.hard);
    final r = c().fire();
    expect(r.isCorrect, isFalse);
    expect(s().error, isNotNull);
    expect(s().plate, '1234');
    expect(s().event, isA<MissEvent>());
  });

  test('skip shows another plate; three bites end the run', () async {
    startWith('1234', Difficulty.easy);
    c().skip();
    expect(s().plate, isNot('1234'));
    expect(s().event, isA<SkipEvent>());
    c().zombieArrived();
    c().zombieArrived();
    expect(s().lives, 1);
    c().zombieArrived();
    expect(s().gameOver, isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(repo.runs, 1);
  });

  test('skip keeps the zombie where it is; a hit brings a fresh one', () {
    startWith('1234', Difficulty.easy);
    c().reportProgress(0.6);
    c().skip();
    expect(s().initialProgress, 0.6);
    c().reportProgress(0.7);
    c().zombieArrived();
    expect(s().initialProgress, 0);
  });

  test('solved plates are never offered again', () {
    final solved = {
      for (var i = 0; i < 10000; i++)
        if (i != 42) i.toString().padLeft(4, '0'),
    };
    c().start(Difficulty.hard, solved, 'u1');
    expect(s().plate, '0042');
  });

  test('plates with no solution at the level are never dealt', () {
    expect(unsolvablePlates(Difficulty.hard), contains('0124'));
    final solved = {
      for (var i = 0; i < 10000; i++)
        if (i != 42 && i != 124) i.toString().padLeft(4, '0'),
    };
    c().start(Difficulty.hard, solved, 'u1');
    expect(s().plate, '0042');
    expect(s().allSolved, isFalse);
  });

  test('every solvable plate solved ends the level', () {
    final solved = {
      for (var i = 0; i < 10000; i++) i.toString().padLeft(4, '0'),
    }..removeAll(unsolvablePlates(Difficulty.hard));
    c().start(Difficulty.hard, solved, 'u1');
    expect(s().allSolved, isTrue);
  });

  test('the generated lists match known plates', () {
    // With (√n)! truncating the root, every plate has a solution at the
    // levels that have the factorial; only Hard has impossible plates.
    expect(unsolvablePlates(Difficulty.easy), isEmpty);
    expect(unsolvablePlates(Difficulty.intermediate), isEmpty);
    expect(unsolvablePlates(Difficulty.advanced), isEmpty);
    // 8131 has √(8+1) = 3**1 at Intermediate.
    expect(unsolvablePlates(Difficulty.intermediate), isNot(contains('8131')));
  });

  test('game is saved per user and restored', () {
    startWith('8131', Difficulty.easy);
    c().type('s');
    final other = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        userRepositoryProvider.overrideWithValue(repo),
        firebaseAuthProvider.overrideWithValue(_NoAuth()),
      ],
    );
    addTearDown(other.dispose);
    other.listen(gameControllerProvider, (_, _) {});
    other
        .read(gameControllerProvider.notifier)
        .start(Difficulty.easy, {}, 'u1');
    expect(plain(other.read(gameControllerProvider)!), 's8131');
    other
        .read(gameControllerProvider.notifier)
        .start(Difficulty.easy, {}, 'u2');
    expect(other.read(gameControllerProvider)!.plate, isNot('8131'));
  });

  test('insertButtonAt inserts at gapIndex, handles smart brackets and "="', () {
    startWith('2534', Difficulty.easy);
    c().insertButtonAt(OpButton.abs, 0); // |2534
    c().insertButtonAt(OpButton.minus, 2); // |2-534
    c().insertButtonAt(OpButton.abs, 4); // |2-5|34
    c().insertButtonAt(OpButton.equals, 5); // |2-5|=34
    expect(plain(s()), '|2-5|=34');
    expect(s().cursor, 6);
    // Inserting "=" at another gap moves the existing "=".
    c().insertButtonAt(OpButton.equals, 7); // |2-5|3=4
    expect(plain(s()), '|2-5|3=4');
    expect(s().tokens.whereType<OpToken>().where((t) => t.op == Op.equals), hasLength(1));
  });

  test('moveToken moves before/after current index and preserves digits', () {
    startWith('1234', Difficulty.hard);
    c().insertButtonAt(OpButton.plus, 1); // 1+234
    c().insertButtonAt(OpButton.equals, 3); // 1+2=34
    final plus = s().tokens[1] as OpToken;
    expect(plus.op, Op.plus);

    // Adjacent gaps (1 and 2) are no-ops.
    c().moveToken(plus, 1);
    expect(plain(s()), '1+2=34');
    c().moveToken(plus, 2);
    expect(plain(s()), '1+2=34');

    // Move after current index (gap 5 is between 3 and 4).
    c().moveToken(plus, 5);
    expect(plain(s()), '12=3+4');
    expect(s().cursor, 5);
    expect(
      s().tokens.whereType<DigitToken>().map((d) => d.value).join(),
      '1234',
    );

    // Move before current index (gap 0 is before 1).
    final movedPlus = s().tokens[4] as OpToken;
    c().moveToken(movedPlus, 0);
    expect(plain(s()), '+12=34');
    expect(s().cursor, 1);
    expect(
      s().tokens.whereType<DigitToken>().map((d) => d.value).join(),
      '1234',
    );
  });

  test('guest mode saves solved plates, records, and profile to LocalGuestStore', () async {
    final saved =
        '{"plate":"8131","tokens":["8","1","3","1"],'
        '"cursor":0,"score":0,"lives":3,"streak":0,"solvedThisRun":0,'
        '"usedHint":false,"progress":0,"serial":0}';
    prefs.setString(PrefKeys.game('', Difficulty.intermediate.name), saved);
    c().start(Difficulty.intermediate, {}, null);
    for (final ch in 's(8+1)=3**1'.split('')) {
      c().type(ch);
    }
    final result = c().fire();
    expect(result.isCorrect, isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(repo.saved, isEmpty);
    expect(prefs.getString('guest_solved_intermediate'), contains('8131'));
    expect(prefs.getString('guest_records'), contains('8131'));
    expect(prefs.getString('guest_profile'), contains('"solved":1'));

    c().zombieArrived();
    c().zombieArrived();
    c().zombieArrived();
    await Future<void>.delayed(Duration.zero);
    expect(s().gameOver, isTrue);
    expect(prefs.getString('guest_profile'), contains('"bestRun":'));
  });
}
