import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/guest_provider.dart';
import '../auth/login_page.dart';
import '../core/prefs.dart';
import '../data/user_repository.dart';
import '../game/engine/difficulty.dart';
import '../game/engine/number_difficulty.dart';
import '../game/pages/game_page.dart';
import '../game/pages/level_select_page.dart';
import '../history/history_page.dart';
import '../ranking/ranking_page.dart';
import '../settings/settings_page.dart';
import '../shell/app_shell.dart';
import 'routes.dart';

export 'routes.dart';

/// Fade + slide transition used by every page.
Page<void> _page(GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 280),
      transitionsBuilder: (context, animation, secondary, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );

/// Notifies go_router whenever the signed-in user or guest mode changes.
class _RouterRefresh extends ChangeNotifier {
  _RouterRefresh(Stream<User?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<User?> _sub;

  void notify() => notifyListeners();

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final prefs = ref.read(sharedPreferencesProvider);
  final auth = ref.read(firebaseAuthProvider);
  final refresh = _RouterRefresh(auth.authStateChanges());

  ref.listen<bool>(guestModeProvider, (_, _) => refresh.notify());
  ref.listen<AsyncValue<User?>>(authStateProvider, (_, next) {
    if (next.value != null && ref.read(guestModeProvider)) {
      ref.read(guestModeProvider.notifier).exit();
    }
  });

  String savedOrHome() {
    final saved = prefs.getString(PrefKeys.lastLocation);
    return Routes.isRestorable(saved) ? saved! : Routes.play;
  }

  final router = GoRouter(
    initialLocation: savedOrHome(),
    refreshListenable: refresh,
    // Unknown links go back to the home page.
    onException: (context, state, router) => router.go(Routes.play),
    redirect: (context, state) {
      final signedIn = auth.currentUser != null;
      final isGuest = ref.read(guestModeProvider);
      final path = state.uri.path;
      if (!signedIn && !isGuest) {
        return path == Routes.login ? null : Routes.login;
      }
      // Signed in or playing as guest: leave the login page / root and go
      // back to where the player was the last time the app was open.
      if (path == Routes.login || path == '/' || path.isEmpty) {
        return savedOrHome();
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Routes.play),
      GoRoute(
        path: Routes.login,
        pageBuilder: (context, state) => _page(state, const LoginPage()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.play,
                pageBuilder: (context, state) =>
                    _page(state, const LevelSelectPage()),
                routes: [
                  GoRoute(
                    path: 'game/:level',
                    pageBuilder: (context, state) {
                      final level = Difficulty.fromName(
                        state.pathParameters['level'],
                      );
                      final nd = numberDifficultyFromName(
                        state.uri.queryParameters['nd'],
                      );
                      return _page(
                        state,
                        GamePage(
                          key: ValueKey('${level.name}-${nd?.name}'),
                          level: level,
                          numberDifficulty: nd,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.ranking,
                pageBuilder: (context, state) =>
                    _page(state, const RankingPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.history,
                pageBuilder: (context, state) =>
                    _page(state, const HistoryPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settings,
                pageBuilder: (context, state) =>
                    _page(state, const SettingsPage()),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  // Remember the current page so the app reopens on it (SharedPreferences).
  void remember() {
    final location = router.routerDelegate.currentConfiguration.uri.toString();
    if (Routes.isRestorable(location)) {
      prefs.setString(PrefKeys.lastLocation, location);
    }
  }

  router.routerDelegate.addListener(remember);
  ref.onDispose(() {
    router.routerDelegate.removeListener(remember);
    router.dispose();
    refresh.dispose();
  });
  return router;
});
