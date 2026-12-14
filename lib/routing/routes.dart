import '../game/engine/difficulty.dart';
import '../game/engine/number_difficulty.dart';

/// Every location of the app. Kept separate from the router so pages can
/// reference routes without importing the whole router (and its providers).
abstract final class Routes {
  static const login = '/login';
  static const play = '/play';
  static const ranking = '/ranking';
  static const history = '/history';
  static const settings = '/settings';

  static String game(Difficulty level, {NumberDifficulty? numberDifficulty}) {
    final base = '/play/game/${level.name}';
    return numberDifficulty == null
        ? base
        : '$base?nd=${numberDifficulty.name}';
  }

  /// Pages that can be reopened when the app restarts.
  static bool isRestorable(String? location) {
    if (location == null) return false;
    final uri = Uri.tryParse(location);
    final path = uri?.path ?? '';
    if ([play, ranking, history, settings].contains(path)) return true;
    final match = RegExp(r'^/play/game/(\w+)$').firstMatch(path);
    if (match == null) return false;
    if (!Difficulty.values.any((d) => d.name == match.group(1))) return false;
    final nd = uri?.queryParameters['nd'];
    return nd == null || numberDifficultyFromName(nd) != null;
  }
}
