import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mathing_of_the_dead/core/prefs.dart';
import 'package:mathing_of_the_dead/data/user_repository.dart';
import 'package:mathing_of_the_dead/game/engine/difficulty.dart';
import 'package:mathing_of_the_dead/game/engine/number_difficulty.dart';
import 'package:mathing_of_the_dead/game/game_controller.dart';
import 'package:mathing_of_the_dead/routing/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('professor complexity data', () {
    test('matches the four examples from the statement', () {
      expect(plateComplexity('7565'), 12);
      expect(plateComplexity('7566'), 2);
      expect(plateComplexity('7567'), 7);
      expect(plateComplexity('7568'), 2);
    });

    test('maps complexity bands to number difficulties', () {
      for (var c = 1; c <= 6; c++) {
        expect(
          numberDifficultyOfComplexity(c),
          NumberDifficulty.easy,
          reason: 'complexity $c',
        );
      }
      for (var c = 7; c <= 11; c++) {
        expect(
          numberDifficultyOfComplexity(c),
          NumberDifficulty.intermediate,
          reason: 'complexity $c',
        );
      }
      for (var c = 12; c <= 15; c++) {
        expect(
          numberDifficultyOfComplexity(c),
          NumberDifficulty.hard,
          reason: 'complexity $c',
        );
      }
      for (var c = 16; c <= 17; c++) {
        expect(
          numberDifficultyOfComplexity(c),
          NumberDifficulty.veryHard,
          reason: 'complexity $c',
        );
      }
      expect(numberDifficultyOfComplexity(0), NumberDifficulty.brutal);
    });

    test('has exactly the distribution given by the professor', () {
      final counts = <int, int>{};
      for (var i = 0; i < 10000; i++) {
        final c = plateComplexity(i.toString().padLeft(4, '0'));
        counts[c] = (counts[c] ?? 0) + 1;
      }
      expect(counts[0], 324);
      expect(counts[1], isNull);
      const expected = {
        2: 2014,
        3: 1438,
        4: 1104,
        5: 1214,
        6: 1602,
        7: 655,
        8: 547,
        9: 552,
        10: 184,
        11: 80,
        12: 159,
        13: 66,
        14: 7,
        15: 28,
        16: 18,
        17: 8,
      };
      for (final entry in expected.entries) {
        expect(counts[entry.key], entry.value, reason: 'complexity ${entry.key}');
      }
    });
  });

  test('game route carries the number difficulty and is restorable', () {
    final route = Routes.game(
      Difficulty.intermediate,
      numberDifficulty: NumberDifficulty.hard,
    );
    expect(route, '/play/game/intermediate?nd=hard');
    expect(Routes.isRestorable(route), isTrue);
    expect(Routes.isRestorable('/play/game/intermediate?nd=bogus'), isFalse);
  });

  group('game controller number-difficulty filter', () {
    late ProviderContainer container;
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          userRepositoryProvider.overrideWithValue(_FakeRepo()),
          firebaseAuthProvider.overrideWithValue(_NoAuth()),
        ],
      );
      container.listen(gameControllerProvider, (_, _) {});
    });

    tearDown(() => container.dispose());

    test('only deals plates of the chosen number difficulty', () {
      final c = container.read(gameControllerProvider.notifier);
      for (final nd in NumberDifficulty.values) {
        c.start(Difficulty.easy, {}, 'u1', numberDifficulty: nd);
        final s = container.read(gameControllerProvider)!;
        expect(s.numberDifficulty, nd);
        expect(s.filterEmpty, isFalse);
        if (nd == NumberDifficulty.brutal) {
          expect(plateComplexity(s.plate), 0, reason: s.plate);
        } else {
          expect(plateComplexity(s.plate), greaterThan(0), reason: s.plate);
        }
        expect(numberDifficultyOfPlate(s.plate), nd, reason: s.plate);
      }
    });

    test('skipping keeps the number-difficulty filter', () {
      final c = container.read(gameControllerProvider.notifier);
      c.start(
        Difficulty.intermediate,
        {},
        'u1',
        numberDifficulty: NumberDifficulty.hard,
      );
      for (var i = 0; i < 10; i++) {
        c.skip();
        final s = container.read(gameControllerProvider)!;
        expect(numberDifficultyOfPlate(s.plate), NumberDifficulty.hard);
      }
    });

    test('solved plates of the filter are not dealt again', () {
      final c = container.read(gameControllerProvider.notifier);
      final brutal = {
        for (var i = 0; i < 10000; i++)
          if (plateComplexity(i.toString().padLeft(4, '0')) == 0)
            i.toString().padLeft(4, '0'),
      };
      expect(brutal, hasLength(324));
      c.start(
        Difficulty.easy,
        brutal,
        'u1',
        numberDifficulty: NumberDifficulty.brutal,
      );
      final s = container.read(gameControllerProvider)!;
      expect(s.allSolved, isTrue);
      expect(s.filterEmpty, isFalse);
    });
  });
}

class _FakeRepo implements UserRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoAuth implements FirebaseAuth {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
