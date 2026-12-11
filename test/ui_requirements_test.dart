import 'dart:async';

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mathing_of_the_dead/app.dart';
import 'package:mathing_of_the_dead/auth/account_button.dart';
import 'package:mathing_of_the_dead/auth/login_page.dart';
import 'package:mathing_of_the_dead/config/app_config.dart';
import 'package:mathing_of_the_dead/core/prefs.dart';
import 'package:mathing_of_the_dead/data/local_guest_store.dart';
import 'package:mathing_of_the_dead/data/models.dart';
import 'package:mathing_of_the_dead/data/user_repository.dart';
import 'package:mathing_of_the_dead/game/engine/difficulty.dart';
import 'package:mathing_of_the_dead/game/engine/tokens.dart';
import 'package:mathing_of_the_dead/game/game_controller.dart';
import 'package:mathing_of_the_dead/game/pages/game_page.dart';
import 'package:mathing_of_the_dead/game/pages/level_select_page.dart';
import 'package:mathing_of_the_dead/game/widgets/ammo_belt.dart';
import 'package:mathing_of_the_dead/game/widgets/plate_editor.dart';
import 'package:mathing_of_the_dead/game/widgets/zombie_scene.dart';
import 'package:mathing_of_the_dead/history/history_page.dart';
import 'package:mathing_of_the_dead/l10n/generated/app_localizations.dart';
import 'package:mathing_of_the_dead/ranking/ranking_page.dart';
import 'package:mathing_of_the_dead/routing/routes.dart';
import 'package:mathing_of_the_dead/settings/app_settings.dart';
import 'package:mathing_of_the_dead/settings/settings_page.dart';
import 'package:mathing_of_the_dead/theme/app_theme.dart';
import 'package:mathing_of_the_dead/widgets/common.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuth implements FirebaseAuth {
  @override
  User? get currentUser => null;

  @override
  Stream<User?> authStateChanges() => Stream<User?>.value(null);

  @override
  Stream<User?> userChanges() => Stream<User?>.value(null);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeRepo implements UserRepository {
  @override
  Future<List<RankingEntry>> ranking({int limit = 50}) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<SharedPreferences> _initPrefs([Map<String, Object> initial = const {}]) {
  SharedPreferences.setMockInitialValues(initial);
  return SharedPreferences.getInstance();
}

void _setSurface(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

Widget _wrapPage(
  Widget child,
  SharedPreferences prefs, {
  String locale = 'en',
  double textScale = 1.0,
  ThemeData? theme,
}) {
  return ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      firebaseAuthProvider.overrideWithValue(_FakeAuth()),
      userRepositoryProvider.overrideWithValue(_FakeRepo()),
    ],
    child: MaterialApp(
      locale: Locale(locale),
      theme: theme,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      builder: (context, appChild) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
        ),
        child: appChild!,
      ),
      home: child,
    ),
  );
}

Finder _plateGaps() => find.descendant(
  of: find.byType(PlateEditor),
  matching: find.byWidgetPredicate((w) => w.runtimeType.toString() == '_Gap'),
);

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('LoginPage UI requirements', () {
    for (final size in const [Size(390, 844), Size(1280, 800)]) {
      testWidgets('renders unified auth, 23 flags & credits at $size with 0 overflow', (
        tester,
      ) async {
        _setSurface(tester, size);
        final prefs = await _initPrefs();
        await tester.pumpWidget(_wrapPage(const LoginPage(), prefs));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(tester.takeException(), isNull);
        final l = lookupAppLocalizations(const Locale('en'));

        // Unified sign-in / create-account toggle.
        expect(
          find.byWidgetPredicate((w) => w is SegmentedButton),
          findsOneWidget,
        );
        expect(find.text(l.signIn), findsWidgets);
        expect(find.text(l.createAccount), findsOneWidget);

        // E-mail and password fields.
        expect(find.byType(TextFormField), findsNWidgets(2));

        // Switch to create-account mode reveals confirm password field.
        await tester.tap(find.text(l.createAccount));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.byType(TextFormField), findsNWidgets(3));
        expect(tester.takeException(), isNull);

        // Google Sign-In & Play without signing in.
        expect(find.text(l.signInWithGoogle), findsOneWidget);
        expect(find.text(l.continueAsGuest), findsOneWidget);

        // All 23 flags in LanguagePicker.
        expect(find.byType(LanguagePicker), findsOneWidget);
        for (final lang in supportedLanguages) {
          expect(find.text(lang.shortCode), findsOneWidget);
        }

        // Both group members.
        for (final member in AppConfig.groupMembers) {
          expect(find.textContaining(member), findsOneWidget);
        }
      });
    }
  });

  group('PlateEditor + AmmoBelt Drag & Drop', () {
    testWidgets('dragging + onto a gap inserts it and dragging placed OpToken moves it', (
      tester,
    ) async {
      _setSurface(tester, const Size(900, 800));
      final prefs = await _initPrefs();
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          firebaseAuthProvider.overrideWithValue(_FakeAuth()),
          userRepositoryProvider.overrideWithValue(_FakeRepo()),
        ],
      );
      addTearDown(container.dispose);

      container.listen(gameControllerProvider, (_, _) {});
      final controller = container.read(gameControllerProvider.notifier);
      controller.start(Difficulty.hard, {}, null);
      final tokenKeys = <int, GlobalKey>{};
      final buttonKeys = <OpButton, GlobalKey>{};

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) {
                  final s = ref.watch(gameControllerProvider)!;
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        PlateEditor(
                          tokens: s.tokens,
                          cursor: s.cursor,
                          header: 'Test',
                          tokenKeys: tokenKeys,
                          onGapTap: controller.setCursor,
                          onOperatorTap: (t) => controller.removeToken(t.id),
                          onButtonDropped: controller.insertButtonAt,
                          onTokenMoved: controller.moveToken,
                          onOperatorDragRemoved: (t) =>
                              controller.removeToken(t.id),
                        ),
                        const SizedBox(height: 16),
                        AmmoBelt(
                          level: Difficulty.hard,
                          buttonKeys: buttonKeys,
                          onPressed: controller.press,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      String plain() => container
          .read(gameControllerProvider)!
          .tokens
          .map((t) => t.plain)
          .join();
      final digits = container
          .read(gameControllerProvider)!
          .tokens
          .whereType<DigitToken>()
          .map((d) => '${d.value}')
          .toList();
      expect(plain(), '${digits[0]}${digits[1]}=${digits[2]}${digits[3]}');

      // Drag '+' cartridge onto gap index 1 (between digit 0 and digit 1).
      final plusCartridge = find.descendant(
        of: find.byType(AmmoBelt),
        matching: find.text('+'),
      ).first;
      final gaps = _plateGaps();
      expect(gaps, findsNWidgets(6)); // 5 tokens -> 6 gaps

      final from = tester.getCenter(plusCartridge);
      final gap1Center = tester.getCenter(gaps.at(1));
      final gesture = await tester.startGesture(from);
      await tester.pump(const Duration(milliseconds: 50));
      await gesture.moveTo(gap1Center);
      await tester.pump(const Duration(milliseconds: 100));
      await gesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));

      expect(
        plain(),
        '${digits[0]}+${digits[1]}=${digits[2]}${digits[3]}',
      );

      // Now drag the placed '+' token to gap 5 (between digit 2 and digit 3).
      final placedPlus = find.descendant(
        of: find.byType(PlateEditor),
        matching: find.text('+'),
      );
      expect(placedPlus, findsOneWidget);
      final updatedGaps = _plateGaps();
      expect(updatedGaps, findsNWidgets(7)); // 6 tokens -> 7 gaps

      final plusCenter = tester.getCenter(placedPlus);
      final gap5Center = tester.getCenter(updatedGaps.at(5));
      final moveGesture = await tester.startGesture(plusCenter);
      await tester.pump(const Duration(milliseconds: 50));
      await moveGesture.moveTo(gap5Center);
      await tester.pump(const Duration(milliseconds: 100));
      await moveGesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));

      expect(
        plain(),
        '${digits[0]}${digits[1]}=${digits[2]}+${digits[3]}',
      );
    });

    testWidgets('dropping onto left and right half of a DigitToken inserts into gap i vs i + 1', (
      tester,
    ) async {
      _setSurface(tester, const Size(900, 800));
      final prefs = await _initPrefs();
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          firebaseAuthProvider.overrideWithValue(_FakeAuth()),
          userRepositoryProvider.overrideWithValue(_FakeRepo()),
        ],
      );
      addTearDown(container.dispose);

      container.listen(gameControllerProvider, (_, _) {});
      final controller = container.read(gameControllerProvider.notifier);
      controller.start(Difficulty.hard, {}, null);
      final tokenKeys = <int, GlobalKey>{};
      final buttonKeys = <OpButton, GlobalKey>{};

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) {
                  final s = ref.watch(gameControllerProvider)!;
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        PlateEditor(
                          tokens: s.tokens,
                          cursor: s.cursor,
                          header: 'Test',
                          tokenKeys: tokenKeys,
                          onGapTap: controller.setCursor,
                          onOperatorTap: (t) => controller.removeToken(t.id),
                          onButtonDropped: controller.insertButtonAt,
                          onTokenMoved: controller.moveToken,
                          onOperatorDragRemoved: (t) =>
                              controller.removeToken(t.id),
                        ),
                        const SizedBox(height: 16),
                        AmmoBelt(
                          level: Difficulty.hard,
                          buttonKeys: buttonKeys,
                          onPressed: controller.press,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      String plain() => container
          .read(gameControllerProvider)!
          .tokens
          .map((t) => t.plain)
          .join();
      final digitTokens = container
          .read(gameControllerProvider)!
          .tokens
          .whereType<DigitToken>()
          .toList();
      final digits = digitTokens.map((d) => '${d.value}').toList();

      // Verify AmmoBelt tooltips do not contain the broken glyph '⌨'.
      for (final tooltip in tester.widgetList<Tooltip>(
        find.descendant(
          of: find.byType(AmmoBelt),
          matching: find.byType(Tooltip),
        ),
      )) {
        expect(tooltip.message, isNot(contains('⌨')));
      }

      // Drop '-' onto the LEFT half of digitTokens[2] (at token index 3 -> gap 3).
      final d2RectBefore = tester.getRect(
        find.byKey(tokenKeys[digitTokens[2].id]!),
      );
      final minusCartridge = find.byKey(buttonKeys[OpButton.minus]!);
      final leftDropGesture = await tester.startGesture(
        tester.getCenter(minusCartridge),
      );
      await tester.pump(const Duration(milliseconds: 50));
      await leftDropGesture.moveTo(
        Offset(d2RectBefore.left + d2RectBefore.width * 0.2, d2RectBefore.center.dy),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await leftDropGesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));

      expect(
        plain(),
        '${digits[0]}${digits[1]}=-${digits[2]}${digits[3]}',
      );

      // Drop '+' onto the RIGHT half of digitTokens[2] (now at token index 4 -> gap 5).
      final d2RectAfter = tester.getRect(
        find.byKey(tokenKeys[digitTokens[2].id]!),
      );
      final plusCartridge = find.byKey(buttonKeys[OpButton.plus]!);
      final rightDropGesture = await tester.startGesture(
        tester.getCenter(plusCartridge),
      );
      await tester.pump(const Duration(milliseconds: 50));
      await rightDropGesture.moveTo(
        Offset(d2RectAfter.right - d2RectAfter.width * 0.2, d2RectAfter.center.dy),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await rightDropGesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));

      expect(
        plain(),
        '${digits[0]}${digits[1]}=-${digits[2]}+${digits[3]}',
      );
    });
  });

  group('AppShell responsive layout & AccountButton', () {
    testWidgets('shows NavigationRail at 1280x800 and CurvedNavigationBar at 390x844', (
      tester,
    ) async {
      final prefs = await _initPrefs({
        PrefKeys.guestMode: true,
        PrefKeys.lastLocation: Routes.play,
        PrefKeys.locale: 'en',
      });

      _setSurface(tester, const Size(1280, 800));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            firebaseAuthProvider.overrideWithValue(_FakeAuth()),
            userRepositoryProvider.overrideWithValue(_FakeRepo()),
          ],
          child: const MathingApp(),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(CurvedNavigationBar), findsNothing);
      expect(find.byType(AccountButton), findsWidgets);

      // Tap AccountButton and verify guest account dialog opens.
      await tester.tap(find.byType(AccountButton).first);
      await tester.pumpAndSettle();
      final l = lookupAppLocalizations(const Locale('en'));
      expect(find.text(l.guestModeTitle), findsWidgets);
      expect(find.text(l.signInToSync), findsWidgets);
      await tester.tap(find.text(l.close));
      await tester.pumpAndSettle();

      // Switch to mobile viewport 390x844.
      _setSurface(tester, const Size(390, 844));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(CurvedNavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(AccountButton), findsOneWidget);
    });

    testWidgets('AppShell renders with zero overflow at short-wide 900x380 with textScale 1.5', (
      tester,
    ) async {
      final prefs = await _initPrefs({
        PrefKeys.guestMode: true,
        PrefKeys.lastLocation: Routes.play,
        PrefKeys.locale: 'en',
        PrefKeys.textScale: 1.5,
      });

      _setSurface(tester, const Size(900, 380));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            firebaseAuthProvider.overrideWithValue(_FakeAuth()),
            userRepositoryProvider.overrideWithValue(_FakeRepo()),
          ],
          child: const MathingApp(),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(
        find.ancestor(
          of: find.byType(NavigationRail),
          matching: find.byType(SingleChildScrollView),
        ),
        findsWidgets,
      );
    });
  });

  group('Guest mode pages & GamePage layout', () {
    testWidgets('LevelSelectPage, HistoryPage, RankingPage render via FutureBuilder cleanly', (
      tester,
    ) async {
      final prefs = await _initPrefs({PrefKeys.guestMode: true});
      final store = LocalGuestStore(prefs);
      await store.recordSolve(
        SolveRecord(
          level: Difficulty.intermediate,
          plate: '8131',
          expression: 's(8+1)=3**1',
          latex: r'\sqrt{8 + 1} = 3^{1}',
          points: 25,
          usedHint: false,
          solvedAt: DateTime(2026, 5, 1, 12, 0),
        ),
        streak: 1,
      );

      for (final size in const [Size(390, 844), Size(1280, 800)]) {
        _setSurface(tester, size);

        await tester.pumpWidget(_wrapPage(const LevelSelectPage(), prefs));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('25'), findsOneWidget);

        await tester.pumpWidget(_wrapPage(const HistoryPage(), prefs));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('8 1 3 1'), findsOneWidget);

        await tester.pumpWidget(_wrapPage(const RankingPage(), prefs));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('25 pts'), findsOneWidget);
      }
    });

    testWidgets('GamePage renders with AccountButton and 0 overflow at 390x844, 900x480, 1280x800, and textScale 1.5', (
      tester,
    ) async {
      final prefs = await _initPrefs({
        PrefKeys.guestMode: true,
        PrefKeys.textScale: 1.5,
      });

      for (final size in const [
        Size(390, 844),
        Size(900, 480),
        Size(1280, 800),
      ]) {
        _setSurface(tester, size);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              firebaseAuthProvider.overrideWithValue(_FakeAuth()),
              userRepositoryProvider.overrideWithValue(_FakeRepo()),
            ],
            child: MaterialApp(
              locale: const Locale('pt'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: const TextScaler.linear(1.5),
                ),
                child: child!,
              ),
              home: const GamePage(level: Difficulty.intermediate),
            ),
          ),
        );
        // Pump enough frames for FutureBuilder and initial layout (ZombieScene ticks continuously).
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
        expect(find.byType(AccountButton), findsOneWidget);
        expect(find.byType(PlateEditor), findsOneWidget);
        expect(find.byType(AmmoBelt), findsOneWidget);
        expect(find.byType(ZombieScene), findsOneWidget);

        final l = lookupAppLocalizations(const Locale('pt'));
        expect(find.text(l.fire), findsOneWidget);

        if (size.width >= 760) {
          // 2-column side-by-side layout: PlateEditor sits to the right of ZombieScene.
          expect(
            tester.getTopLeft(find.byType(PlateEditor)).dx,
            greaterThan(tester.getCenter(find.byType(ZombieScene)).dx),
          );
        }
      }
    });

    testWidgets('SettingsPage renders with zero overflow at 1280x800 and 390x844 with textScale 1.5 and Source Code Pro', (
      tester,
    ) async {
      final prefs = await _initPrefs({
        PrefKeys.guestMode: true,
        PrefKeys.textScale: 1.5,
        PrefKeys.fontFamily: 'Source Code Pro',
      });
      const settings = AppSettings(
        fontFamily: 'Source Code Pro',
        textScale: 1.5,
      );
      final theme = buildTheme(settings, Brightness.light);

      for (final size in const [Size(1280, 800), Size(390, 844)]) {
        _setSurface(tester, size);
        await tester.pumpWidget(
          _wrapPage(
            const SettingsPage(),
            prefs,
            textScale: 1.5,
            theme: theme,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(SettingsPage), findsOneWidget);
      }
    });

    testWidgets('HistoryPage renders SolveRecord across all 23 locales and at 390x844 with textScale 1.5', (
      tester,
    ) async {
      final prefs = await _initPrefs({PrefKeys.guestMode: true});
      final store = LocalGuestStore(prefs);
      await store.recordSolve(
        SolveRecord(
          level: Difficulty.intermediate,
          plate: '8131',
          expression: 's(8+1)=3**1',
          latex: r'\sqrt{8 + 1} = 3^{1}',
          points: 25,
          usedHint: false,
          solvedAt: DateTime(2026, 5, 1, 12, 0),
        ),
        streak: 1,
      );

      // All 23 locales including jv, ar, pa, ur.
      _setSurface(tester, const Size(900, 800));
      for (final lang in supportedLanguages) {
        await tester.pumpWidget(
          _wrapPage(const HistoryPage(), prefs, locale: lang.code),
        );
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: 'HistoryPage threw or overflowed for locale ${lang.code}',
        );
        expect(find.text('8 1 3 1'), findsOneWidget);
      }

      // Narrow mobile viewport 390x844 with textScale 1.5 and wrapped filter chips.
      _setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(
        _wrapPage(const HistoryPage(), prefs, textScale: 1.5),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('8 1 3 1'), findsOneWidget);

      final chipYs = tester
          .widgetList<ChoiceChip>(find.byType(ChoiceChip))
          .map((chip) => tester.getTopLeft(find.byWidget(chip)).dy)
          .toSet();
      expect(chipYs.length, greaterThan(1));
    });
  });
}
