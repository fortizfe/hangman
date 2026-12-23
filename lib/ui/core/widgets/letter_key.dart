import 'package:material_ui/material_ui.dart';

import '../../../domain/models/letter_state.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/app_shape.dart';
import '../theme/ticket_border.dart';
import 'block_pressable.dart';

/// One keyboard letter, a toy block that sinks when pressed. Once tried it is
/// disabled: a hit turns sunflower with a ✓, a miss grey and crossed out with
/// a ✗ (never colour alone), and screen readers hear its state.
class LetterKey extends StatelessWidget {
  const LetterKey({
    super.key,
    required this.letter,
    required this.state,
    required this.onPressed,
    this.size = maxSize,
  });

  /// Smallest and largest side of a key; the keyboard picks one in between.
  static const double minSize = 48;
  static const double maxSize = 56;
  static const double _badgeSize = 20;
  static const double _badgeIconSize = 14;
  static const double _badgeOffset = 5;

  final String letter;
  final LetterState state;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = Theme.of(context).extension<AppPalette>()!;
    final shape = AppShape.of(context);
    final (background, foreground, mark, stateLabel) = switch (state) {
      LetterState.untried => (palette.surface, palette.ink, null, null),
      LetterState.hit => (
        palette.hit,
        palette.onHit,
        Icons.check_rounded,
        l10n.keyHit,
      ),
      LetterState.miss => (
        palette.muted,
        palette.ink,
        Icons.close_rounded,
        l10n.keyMiss,
      ),
    };
    final radius = shape.radiusControl;
    Widget label = Text(
      letter,
      textScaler: MediaQuery.textScalerOf(context)
          .clamp(maxScaleFactor: shape.maxKeyTextScale),
      style: state == LetterState.miss
          ? TextStyle(
              decoration: TextDecoration.lineThrough,
              decorationColor: foreground,
              decorationThickness: 2,
            )
          : null,
    );
    // Between the notches of a punched key, a wide letter shrinks to fit; only
    // its width counts, as a tall line box holds no ink at top and bottom.
    if (state == LetterState.hit && shape.ticket) {
      label = SizedBox(
        width: size - 2 * (TicketBorder.notch + shape.outlineWidth),
        height: size,
        child: OverflowBox(
          maxHeight: double.infinity,
          child: FittedBox(fit: BoxFit.scaleDown, child: label),
        ),
      );
    }

    final button = SizedBox.square(
      dimension: size,
      child: FilledButton(
        onPressed: state == LetterState.untried ? onPressed : null,
        style: ButtonStyle(
          minimumSize: WidgetStatePropertyAll(Size.square(size)),
          padding: const WidgetStatePropertyAll(EdgeInsets.zero),
          backgroundColor: WidgetStatePropertyAll(background),
          foregroundColor: WidgetStatePropertyAll(foreground),
          splashFactory: NoSplash.splashFactory,
          shape: WidgetStatePropertyAll(
            state == LetterState.hit
                ? shape.hitBorder(radius)
                : shape.border(radius),
          ),
          // Always the outline: focus shows as BlockPressable's ring.
          side: WidgetStatePropertyAll(
            BorderSide(color: palette.outline, width: shape.outlineWidth),
          ),
        ),
        child: label,
      ),
    );

    final block = BlockPressable(
      borderRadius: radius,
      enabled: state == LetterState.untried,
      child: mark == null
          ? button
          : Stack(
              clipBehavior: Clip.none,
              children: [
                button,
                Positioned(
                  top: -_badgeOffset,
                  right: -_badgeOffset,
                  child: Container(
                    width: _badgeSize,
                    height: _badgeSize,
                    decoration: shape.decoration(color: palette.ink),
                    child: Icon(
                      mark,
                      size: _badgeIconSize,
                      color: palette.surface,
                    ),
                  ),
                ),
              ],
            ),
    );
    return MergeSemantics(
      child: Semantics(value: stateLabel, child: block),
    );
  }
}
