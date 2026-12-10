import '../game/engine/difficulty.dart';

/// Every location of the app. Kept separate from the router so pages can
/// reference routes without importing the whole router (and its providers).
abstract final class Routes {
  static const login = '/login';
  static const register = '/register';
  static const play = '/play';
  static const ranking = '/ranking';
  static const history = '/history';
  static const settings = '/settings';

  static String game(Difficulty level) => '/play/game/${level.name}';

  /// Pages that can be reopened when the app restarts.
  static bool isRestorable(String? location) {
    if (location == null) return false;
    final path = Uri.tryParse(location)?.path ?? '';
    if ([play, ranking, history, settings].contains(path)) return true;
    final match = RegExp(r'^/play/game/(\w+)$').firstMatch(path);
    return match != null &&
        Difficulty.values.any((d) => d.name == match.group(1));
  }
}
