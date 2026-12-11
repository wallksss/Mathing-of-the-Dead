import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../engine/difficulty.dart';
import '../engine/tokens.dart';
import 'plate_editor.dart';

String opButtonName(AppLocalizations l, OpButton b) => switch (b) {
  OpButton.plus => l.opPlus,
  OpButton.minus => l.opMinus,
  OpButton.times => l.opTimes,
  OpButton.divide => l.opDivide,
  OpButton.lparen => l.opLparen,
  OpButton.rparen => l.opRparen,
  OpButton.power => l.opPower,
  OpButton.sqrt => l.opSqrt,
  OpButton.cbrt => l.opCbrt,
  OpButton.factorial => l.opFactorial,
  OpButton.abs => l.opAbs,
  OpButton.floor => l.opFloor,
  OpButton.ceil => l.opCeil,
  OpButton.equals => l.opEquals,
};

/// Keyboard shortcut shown on each cartridge.
String opButtonShortcut(OpButton b) => switch (b) {
  OpButton.power => '**',
  OpButton.sqrt => 's',
  OpButton.cbrt => 'c',
  OpButton.floor => '[ ]',
  OpButton.ceil => '{ }',
  OpButton.abs => '|',
  OpButton.times => '*',
  OpButton.divide => '/',
  OpButton.minus => '-',
  _ => b.ops.first.plain,
};

/// The operators available at the level, as "cartridges" on an ammo belt.
class AmmoBelt extends StatelessWidget {
  const AmmoBelt({
    super.key,
    required this.level,
    required this.buttonKeys,
    required this.onPressed,
    this.onDragChanged,
    this.enabled = true,
  });

  final Difficulty level;
  final Map<OpButton, GlobalKey> buttonKeys;
  final ValueChanged<OpButton> onPressed;
  final ValueChanged<bool>? onDragChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final buttons = OpButton.values
        .where((b) => level.buttons.contains(b))
        .toList();
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final b in buttons)
            _Cartridge(
              key: buttonKeys.putIfAbsent(
                b,
                () => GlobalKey(debugLabel: b.name),
              ),
              button: b,
              enabled: enabled,
              onTap: () => onPressed(b),
              onDragChanged: onDragChanged,
            ),
        ],
      ),
    );
  }
}

class _Cartridge extends StatelessWidget {
  const _Cartridge({
    super.key,
    required this.button,
    required this.enabled,
    required this.onTap,
    this.onDragChanged,
  });

  final OpButton button;
  final bool enabled;
  final VoidCallback onTap;
  final ValueChanged<bool>? onDragChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Tooltip(
      message: '${opButtonName(l, button)}  ⌨ ${opButtonShortcut(button)}',
      child: Draggable<OpDragData>(
        data: OpDragData.button(button),
        maxSimultaneousDrags: enabled ? 1 : 0,
        dragAnchorStrategy: pointerDragAnchorStrategy,
        onDragStarted: () => onDragChanged?.call(true),
        onDragEnd: (_) => onDragChanged?.call(false),
        feedback: FractionalTranslation(
          translation: const Offset(-0.5, -0.5),
          child: Transform.scale(
            scale: 1.08,
            child: Material(
              color: Colors.transparent,
              child: _CartridgeFace(
                button: button,
                enabled: true,
                elevated: true,
              ),
            ),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.35,
          child: _CartridgeFace(button: button, enabled: enabled),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onTap : null,
            borderRadius: BorderRadius.circular(14),
            child: _CartridgeFace(button: button, enabled: enabled),
          ),
        ),
      ),
    );
  }
}

class _CartridgeFace extends StatelessWidget {
  const _CartridgeFace({
    required this.button,
    required this.enabled,
    this.elevated = false,
  });

  final OpButton button;
  final bool enabled;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isEquals = button == OpButton.equals;
    final top = isEquals ? scheme.tertiaryContainer : scheme.secondaryContainer;
    final fg = isEquals
        ? scheme.onTertiaryContainer
        : scheme.onSecondaryContainer;
    return Ink(
      width: 58,
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, Color.lerp(top, scheme.shadow, 0.12)!],
        ),
        border: Border.all(color: Color.lerp(top, scheme.shadow, 0.25)!),
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              button.label,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: enabled ? fg : fg.withValues(alpha: 0.4),
              ),
            ),
          ),
          Positioned(
            right: 5,
            bottom: 2,
            child: Text(
              opButtonShortcut(button),
              style: TextStyle(
                fontSize: 9,
                color: fg.withValues(alpha: 0.6),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
