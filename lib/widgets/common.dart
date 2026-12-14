import 'package:country_flags/country_flags.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../game/engine/ast.dart';
import '../game/engine/difficulty.dart';
import '../game/engine/number_difficulty.dart';
import '../l10n/generated/app_localizations.dart';
import '../settings/app_settings.dart';

/// Non-default progress indicator used for every Firestore load.
class GraveLoader extends StatelessWidget {
  const GraveLoader({super.key, this.message, this.size = 56});

  final String? message;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LoadingAnimationWidget.staggeredDotsWave(
              color: scheme.primary,
              size: size,
            ),
            if (message != null) ...[
              const SizedBox(height: 16),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Error box with a retry button (used by FutureBuilders).
class ErrorRetry extends StatelessWidget {
  const ErrorRetry({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(l.loadError('$error'), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l.retry),
            ),
          ],
        ),
      ),
    );
  }
}

typedef SupportedLanguage = ({
  String code,
  String country,
  String shortCode,
  String nativeName,
});

/// All 23 supported languages, with country flag, short code and native name.
const supportedLanguages = <SupportedLanguage>[
  (code: 'ar', country: 'SA', shortCode: 'AR', nativeName: 'العربية'),
  (code: 'bn', country: 'BD', shortCode: 'BN', nativeName: 'বাংলা'),
  (code: 'zh', country: 'CN', shortCode: 'ZH', nativeName: '中文'),
  (code: 'de', country: 'DE', shortCode: 'DE', nativeName: 'Deutsch'),
  (code: 'en', country: 'US', shortCode: 'EN', nativeName: 'English'),
  (code: 'fil', country: 'PH', shortCode: 'FIL', nativeName: 'Filipino'),
  (code: 'fr', country: 'FR', shortCode: 'FR', nativeName: 'Français'),
  (code: 'hi', country: 'IN', shortCode: 'HI', nativeName: 'हिन्दी'),
  (code: 'id', country: 'ID', shortCode: 'ID', nativeName: 'Bahasa Indonesia'),
  (code: 'it', country: 'IT', shortCode: 'IT', nativeName: 'Italiano'),
  (code: 'jv', country: 'ID', shortCode: 'JV', nativeName: 'Basa Jawa'),
  (code: 'ja', country: 'JP', shortCode: 'JA', nativeName: '日本語'),
  (code: 'ko', country: 'KR', shortCode: 'KO', nativeName: '한국어'),
  (code: 'ml', country: 'IN', shortCode: 'ML', nativeName: 'മലയാളം'),
  (code: 'pa', country: 'PK', shortCode: 'PA', nativeName: 'پنجابی'),
  (code: 'pl', country: 'PL', shortCode: 'PL', nativeName: 'Polski'),
  (code: 'pt', country: 'BR', shortCode: 'PT', nativeName: 'Português'),
  (code: 'ru', country: 'RU', shortCode: 'RU', nativeName: 'Русский'),
  (code: 'es', country: 'ES', shortCode: 'ES', nativeName: 'Español'),
  (code: 'ta', country: 'LK', shortCode: 'TA', nativeName: 'தமிழ்'),
  (code: 'tr', country: 'TR', shortCode: 'TR', nativeName: 'Türkçe'),
  (code: 'ur', country: 'PK', shortCode: 'UR', nativeName: 'اردو'),
  (code: 'vi', country: 'VN', shortCode: 'VI', nativeName: 'Tiếng Việt'),
];

const _nativeLanguageNames = <String, String>{
  'ar': 'العربية',
  'bn': 'বাংলা',
  'zh': '中文',
  'de': 'Deutsch',
  'en': 'English',
  'fil': 'Filipino',
  'fr': 'Français',
  'hi': 'हिन्दी',
  'id': 'Bahasa Indonesia',
  'it': 'Italiano',
  'jv': 'Basa Jawa',
  'ja': '日本語',
  'ko': '한국어',
  'ml': 'മലയാളം',
  'pa': 'پنجابی',
  'pl': 'Polski',
  'pt': 'Português',
  'ru': 'Русский',
  'es': 'Español',
  'ta': 'தமிழ்',
  'tr': 'Türkçe',
  'ur': 'اردو',
  'vi': 'Tiếng Việt',
};

String languageName(String code) =>
    _nativeLanguageNames[code] ?? code.toUpperCase();

/// Grid/wrap of all 23 clickable flag buttons to change the language.
class LanguagePicker extends ConsumerWidget {
  const LanguagePicker({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final current = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.secondaryContainer.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.translate_rounded,
                size: 16,
                color: scheme.onSecondaryContainer,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  l.selectedLanguage(languageName(current)),
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSecondaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: compact ? 6 : 8,
          runSpacing: compact ? 6 : 8,
          alignment: WrapAlignment.center,
          children: [
            for (final lang in supportedLanguages)
              Tooltip(
                message: lang.nativeName,
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () =>
                      ref.read(settingsProvider.notifier).setLocale(lang.code),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: EdgeInsets.symmetric(
                      horizontal: compact ? 8 : 12,
                      vertical: compact ? 6 : 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: current == lang.code
                          ? scheme.primaryContainer
                          : scheme.surfaceContainerHighest.withValues(
                              alpha: 0.5,
                            ),
                      border: Border.all(
                        color: current == lang.code
                            ? scheme.primary
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CountryFlag.fromCountryCode(
                          lang.country,
                          theme: ImageTheme(
                            width: compact ? 22 : 26,
                            height: compact ? 16 : 19,
                            shape: const RoundedRectangle(3),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          compact ? lang.shortCode : lang.nativeName,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: current == lang.code
                                ? FontWeight.w800
                                : FontWeight.w600,
                            color: current == lang.code
                                ? scheme.onPrimaryContainer
                                : scheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Renders LaTeX, always left-to-right so formulas never flip in RTL.
class MathView extends StatelessWidget {
  const MathView(this.tex, {super.key, this.fontSize = 22, this.color});

  final String tex;
  final double fontSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: fontSize,
      color: color ?? Theme.of(context).colorScheme.onSurface,
    );
    // Long compound formulas shrink to fit instead of hiding off-screen.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Math.tex(
          tex.isEmpty ? r'\square = \square' : tex,
          mathStyle: MathStyle.display,
          textStyle: style,
          onErrorFallback: (err) => Text(tex, style: style),
        ),
      ),
    );
  }
}

/// Localized level name.
String levelName(AppLocalizations l, Difficulty d) => switch (d) {
  Difficulty.easy => l.levelEasy,
  Difficulty.intermediate => l.levelIntermediate,
  Difficulty.advanced => l.levelAdvanced,
  Difficulty.hard => l.levelHard,
};

String levelDescription(AppLocalizations l, Difficulty d) => switch (d) {
  Difficulty.easy => l.levelEasyDesc,
  Difficulty.intermediate => l.levelIntermediateDesc,
  Difficulty.advanced => l.levelAdvancedDesc,
  Difficulty.hard => l.levelHardDesc,
};

IconData levelIcon(Difficulty d) => switch (d) {
  Difficulty.easy => Icons.sentiment_satisfied_alt_rounded,
  Difficulty.intermediate => Icons.local_fire_department_rounded,
  Difficulty.advanced => Icons.whatshot_rounded,
  Difficulty.hard => Icons.dangerous_rounded,
};

/// Localized number-difficulty (complexity) name.
String numberDifficultyName(AppLocalizations l, NumberDifficulty d) =>
    switch (d) {
      NumberDifficulty.easy => l.levelEasy,
      NumberDifficulty.intermediate => l.levelIntermediate,
      NumberDifficulty.hard => l.levelHard,
      NumberDifficulty.veryHard => l.numberDifficultyVeryHard,
      NumberDifficulty.brutal => l.numberDifficultyBrutal,
    };

/// Localized message for an engine error.
String mathErrorMessage(AppLocalizations l, MathError e) => switch (e.code) {
  MathErrorCode.emptyPlate => l.errEmptyPlate,
  MathErrorCode.missingEquals => l.errMissingEquals,
  MathErrorCode.multipleEquals => l.errMultipleEquals,
  MathErrorCode.emptySide => l.errEmptySide,
  MathErrorCode.missingOperator => l.errMissingOperator,
  MathErrorCode.unexpectedToken => l.errUnexpectedToken,
  MathErrorCode.missingOperand => l.errMissingOperand,
  MathErrorCode.unclosedBracket => l.errUnclosedBracket,
  MathErrorCode.unmatchedClose => l.errUnmatchedClose,
  MathErrorCode.operatorNotAllowed => l.errOperatorNotAllowed,
  MathErrorCode.divisionByZero => l.errDivisionByZero,
  MathErrorCode.nonIntegerDivision => l.errNonIntegerDivision,
  MathErrorCode.negativeSqrt => l.errNegativeSqrt,
  MathErrorCode.factorialNotInteger => l.errFactorialNotInteger,
  MathErrorCode.factorialNegative => l.errFactorialNegative,
  MathErrorCode.factorialTooLarge => l.errFactorialTooLarge,
  MathErrorCode.powerUndefined => l.errPowerUndefined,
  MathErrorCode.outOfRange => l.errOutOfRange,
  MathErrorCode.notEqual => l.valuesDiffer(
    formatNumber(e.left ?? 0),
    formatNumber(e.right ?? 0),
  ),
};

/// Short readable number (integers without decimals).
String formatNumber(double v) {
  if (isInteger(v) && v.abs() < 1e15) return v.round().toString();
  if (v.abs() >= 1e6 || v.abs() < 1e-3) return v.toStringAsExponential(4);
  return double.parse(v.toStringAsFixed(6)).toString();
}
