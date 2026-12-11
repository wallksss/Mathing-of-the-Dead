import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/prefs.dart';

/// Whether the player chose to play locally without signing in.
class GuestModeNotifier extends Notifier<bool> {
  @override
  bool build() =>
      ref.watch(sharedPreferencesProvider).getBool(PrefKeys.guestMode) ??
      false;

  void enter() {
    ref.read(sharedPreferencesProvider).setBool(PrefKeys.guestMode, true);
    state = true;
  }

  void exit() {
    ref.read(sharedPreferencesProvider).setBool(PrefKeys.guestMode, false);
    state = false;
  }
}

final guestModeProvider = NotifierProvider<GuestModeNotifier, bool>(
  GuestModeNotifier.new,
);
