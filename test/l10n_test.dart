import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mathing_of_the_dead/app.dart';
import 'package:mathing_of_the_dead/config/app_config.dart';
import 'package:mathing_of_the_dead/core/prefs.dart';
import 'package:mathing_of_the_dead/data/models.dart';
import 'package:mathing_of_the_dead/data/user_repository.dart';
import 'package:mathing_of_the_dead/game/engine/tokens.dart';
import 'package:mathing_of_the_dead/game/widgets/plate_editor.dart';
import 'package:mathing_of_the_dead/l10n/generated/app_localizations.dart';
import 'package:mathing_of_the_dead/widgets/common.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _expected23Codes = <String>{
  'ar',
  'bn',
  'zh',
  'de',
  'en',
  'fil',
  'fr',
  'hi',
  'id',
  'it',
  'jv',
  'ja',
  'ko',
  'ml',
  'pa',
  'pl',
  'pt',
  'ru',
  'es',
  'ta',
  'tr',
  'ur',
  'vi',
};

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

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('group members are labelled in the chosen language', () {
    final name = AppConfig.groupMembers.first;
    expect(name, isNot(contains('Integrante')));
    final pt = lookupAppLocalizations(const Locale('pt'));
    final en = lookupAppLocalizations(const Locale('en'));
    final es = lookupAppLocalizations(const Locale('es'));
    expect(pt.groupMember(1, name), 'Integrante 1 — $name');
    expect(en.groupMember(1, name), 'Member 1 — $name');
    expect(es.groupMember(1, name), 'Integrante 1 — $name');
  });

  test('all 23 languages are supported and return non-empty strings', () {
    final generatedCodes = AppLocalizations.supportedLocales
        .map((l) => l.languageCode)
        .toSet();
    final pickerCodes = supportedLanguages.map((l) => l.code).toSet();

    expect(generatedCodes, equals(_expected23Codes));
    expect(pickerCodes, equals(_expected23Codes));
    expect(AppLocalizations.supportedLocales, hasLength(23));
    expect(supportedLanguages, hasLength(23));

    for (final code in _expected23Codes) {
      final l = lookupAppLocalizations(Locale(code));
      expect(l.appTitle, isNotEmpty, reason: 'appTitle empty for $code');
      expect(l.languageName, isNotEmpty, reason: 'languageName empty for $code');
      expect(l.signIn, isNotEmpty, reason: 'signIn empty for $code');
      expect(l.createAccount, isNotEmpty, reason: 'createAccount empty for $code');
      expect(l.continueAsGuest, isNotEmpty, reason: 'continueAsGuest empty for $code');
      expect(l.dragHint, isNotEmpty, reason: 'dragHint empty for $code');
      expect(l.solvedAtLevel(0), isNotEmpty, reason: 'solvedAtLevel(0) for $code');
      expect(l.solvedAtLevel(1), isNotEmpty, reason: 'solvedAtLevel(1) for $code');
      expect(l.solvedAtLevel(5), isNotEmpty, reason: 'solvedAtLevel(5) for $code');
      expect(l.livesLeft(1), isNotEmpty, reason: 'livesLeft(1) for $code');
      expect(l.livesLeft(3), isNotEmpty, reason: 'livesLeft(3) for $code');
      expect(l.platesThisRun(2), isNotEmpty, reason: 'platesThisRun(2) for $code');
      expect(l.platesShort(2), isNotEmpty, reason: 'platesShort(2) for $code');
      expect(languageName(code), isNotEmpty);
    }
  });

  testWidgets('jv loads without crash; ar/pa/ur use RTL while MathView & PlateEditor stay LTR', (
    tester,
  ) async {
    Future<void> pumpLocale(String code, TextDirection expectedAppDir) async {
      SharedPreferences.setMockInitialValues({PrefKeys.locale: code});
      final prefs = await SharedPreferences.getInstance();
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
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull, reason: 'Failed for locale $code');

      final mathViewFinder = find.byType(MathView).first;
      expect(mathViewFinder, findsOneWidget);

      // App context outside MathView follows expectedAppDir.
      final scaffoldCtx = tester.element(find.byType(Scaffold).first);
      expect(
        Directionality.of(scaffoldCtx),
        expectedAppDir,
        reason: 'Wrong app Directionality for $code',
      );

      // MathView itself must force LTR inside its Directionality subtree.
      final mathLtrFinder = find.descendant(
        of: mathViewFinder,
        matching: find.byType(Directionality),
      );
      final mathDirWidget = tester.widget<Directionality>(mathLtrFinder.first);
      expect(mathDirWidget.textDirection, TextDirection.ltr);
    }

    await pumpLocale('jv', TextDirection.ltr);
    await pumpLocale('ar', TextDirection.rtl);
    await pumpLocale('pa', TextDirection.rtl);
    await pumpLocale('ur', TextDirection.rtl);

    // Also verify PlateEditor keeps TextDirection.ltr inside an RTL MaterialApp.
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: PlateEditor(
              tokens: [
                DigitToken(1, 8),
                DigitToken(2, 1),
                OpToken(3, Op.equals),
                DigitToken(4, 3),
                DigitToken(5, 1),
              ],
              cursor: 0,
              header: 'Test',
              tokenKeys: <int, GlobalKey>{},
              onGapTap: (_) {},
              onOperatorTap: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final plateWrapFinder = find.descendant(
      of: find.byType(PlateEditor),
      matching: find.byType(Wrap),
    );
    expect(
      Directionality.of(tester.element(plateWrapFinder)),
      TextDirection.ltr,
    );
  });
}
