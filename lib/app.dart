import 'package:flutter_localizations/flutter_localizations.dart'
    as legacy
    show
        GlobalCupertinoLocalizations,
        GlobalMaterialLocalizations,
        GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/generated/app_localizations.dart';
import 'routing/router.dart';
import 'settings/app_settings.dart';
import 'theme/app_theme.dart';
import 'theme/legacy_theme.dart';
import 'widgets/common.dart';

const _rtlLanguageCodes = <String>{'ar', 'ur', 'pa'};

Locale _fallbackLocaleFor(
  LocalizationsDelegate<dynamic> base,
  Locale locale,
) {
  if (base.isSupported(locale)) return locale;
  const id = Locale('id');
  if (base.isSupported(id)) return id;
  return const Locale('en');
}

bool _isSupportedOrKnown(
  LocalizationsDelegate<dynamic> base,
  Locale locale,
) =>
    base.isSupported(locale) ||
    supportedLanguages.any((l) => l.code == locale.languageCode);

class _FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _FallbackMaterialLocalizationsDelegate(this._base);

  final LocalizationsDelegate<MaterialLocalizations> _base;

  @override
  bool isSupported(Locale locale) => _isSupportedOrKnown(_base, locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      _base.load(_fallbackLocaleFor(_base, locale));

  @override
  bool shouldReload(_FallbackMaterialLocalizationsDelegate old) => false;
}

class _FallbackWidgetsLocalizationsDelegate
    extends LocalizationsDelegate<WidgetsLocalizations> {
  const _FallbackWidgetsLocalizationsDelegate(this._base);

  final LocalizationsDelegate<WidgetsLocalizations> _base;

  @override
  bool isSupported(Locale locale) => _isSupportedOrKnown(_base, locale);

  @override
  Future<WidgetsLocalizations> load(Locale locale) =>
      _base.load(_fallbackLocaleFor(_base, locale));

  @override
  bool shouldReload(_FallbackWidgetsLocalizationsDelegate old) => false;
}

class _FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<dynamic> {
  const _FallbackCupertinoLocalizationsDelegate(this._base);

  final LocalizationsDelegate<dynamic> _base;

  @override
  Type get type => _base.type;

  @override
  bool isSupported(Locale locale) => _isSupportedOrKnown(_base, locale);

  @override
  Future<dynamic> load(Locale locale) =>
      _base.load(_fallbackLocaleFor(_base, locale));

  @override
  bool shouldReload(_FallbackCupertinoLocalizationsDelegate old) => false;
}

final appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  const _FallbackMaterialLocalizationsDelegate(
    GlobalMaterialLocalizations.delegate,
  ),
  const _FallbackWidgetsLocalizationsDelegate(
    legacy.GlobalWidgetsLocalizations.delegate,
  ),
  for (final d in GlobalMaterialLocalizations.delegates)
    if (d != GlobalMaterialLocalizations.delegate &&
        d is! LocalizationsDelegate<WidgetsLocalizations>)
      _FallbackCupertinoLocalizationsDelegate(d),
  const _FallbackCupertinoLocalizationsDelegate(
    legacy.GlobalMaterialLocalizations.delegate,
  ),
  const _FallbackCupertinoLocalizationsDelegate(
    legacy.GlobalCupertinoLocalizations.delegate,
  ),
];

/// Applies the font size chosen in the settings to the whole app.
Widget _scaled(BuildContext context, Widget? child, double scale) {
  final media = MediaQuery.of(context);
  return MediaQuery(
    data: media.copyWith(textScaler: TextScaler.linear(scale)),
    child: child ?? const SizedBox.shrink(),
  );
}

Widget _appWrapper(
  BuildContext context,
  Widget? child,
  AppSettings settings,
) {
  final lang =
      Localizations.maybeLocaleOf(context)?.languageCode ?? settings.localeCode;
  final dir = _rtlLanguageCodes.contains(lang)
      ? TextDirection.rtl
      : TextDirection.ltr;
  return Directionality(
    textDirection: dir,
    child: LegacyThemeBridge(
      settings: settings,
      child: _scaled(context, child, settings.textScale),
    ),
  );
}

class MathingApp extends ConsumerWidget {
  const MathingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: buildTheme(settings, Brightness.light),
      darkTheme: buildTheme(settings, Brightness.dark),
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: router,
      builder: (context, child) => _appWrapper(context, child, settings),
    );
  }
}

/// Shown when Firebase has not been configured (or failed to start).
class FirebaseSetupApp extends ConsumerWidget {
  const FirebaseSetupApp({super.key, this.error});

  final Object? error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: buildTheme(settings, Brightness.light),
      darkTheme: buildTheme(settings, Brightness.dark),
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      builder: (context, child) => _appWrapper(context, child, settings),
      home: Builder(
        builder: (context) {
          final l = AppLocalizations.of(context);
          return Scaffold(
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.cloud_off_rounded,
                          size: 64,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l.firebaseMissingTitle,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          error == null
                              ? l.firebaseMissingBody
                              : l.firebaseErrorBody('$error'),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        const LanguagePicker(compact: true),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
