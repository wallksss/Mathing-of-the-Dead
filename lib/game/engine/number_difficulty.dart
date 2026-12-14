import 'number_complexity_data.dart';

/// Number difficulty, independent of the tool level.
///
/// It comes from the complexity of the 4-digit plate in the professor's
/// `allSolutions-9676-rank.txt` file:
/// 1-6 easy, 7-11 intermediate, 12-15 hard, 16-17 very hard and plates not
/// listed in the file are "brutal" (dificílimo).
enum NumberDifficulty { easy, intermediate, hard, veryHard, brutal }

enum _Cost {
  easy(1, 6),
  intermediate(7, 11),
  hard(12, 15),
  veryHard(16, 17);

  const _Cost(this.min, this.max);
  final int min;
  final int max;
}

int _fromBase36(int code) {
  // '0'..'9'
  if (code >= 48 && code <= 57) return code - 48;
  // 'a'..'z'
  if (code >= 97 && code <= 122) return code - 87;
  return 0;
}

final List<int> _complexities = List<int>.unmodifiable([
  for (var i = 0; i < 10000; i++)
    _fromBase36(numberComplexityData.codeUnitAt(i)),
]);

/// The complexity of [plate] (0000..9999), or 0 when it is not listed in the
/// professor's file.
int plateComplexity(String plate) {
  if (plate.length != 4) return 0;
  final n = int.tryParse(plate);
  if (n == null || n < 0 || n > 9999) return 0;
  return _complexities[n];
}

NumberDifficulty numberDifficultyOfComplexity(int complexity) {
  if (complexity <= 0) return NumberDifficulty.brutal;
  for (final c in _Cost.values) {
    if (complexity >= c.min && complexity <= c.max) {
      return switch (c) {
        _Cost.easy => NumberDifficulty.easy,
        _Cost.intermediate => NumberDifficulty.intermediate,
        _Cost.hard => NumberDifficulty.hard,
        _Cost.veryHard => NumberDifficulty.veryHard,
      };
    }
  }
  return NumberDifficulty.brutal;
}

NumberDifficulty numberDifficultyOfPlate(String plate) =>
    numberDifficultyOfComplexity(plateComplexity(plate));

NumberDifficulty? numberDifficultyFromName(String? name) {
  if (name == null) return null;
  for (final d in NumberDifficulty.values) {
    if (d.name == name) return d;
  }
  return null;
}
