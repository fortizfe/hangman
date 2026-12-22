import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';

/// How the pieces of a theme are shaped: the width of their outline, how far
/// they sit above their shadow (small pieces such as keys, and big buttons)
/// and their corner radii. Colours live in `AppPalette`; spacing, which is
/// the same for every theme, in [AppSpacing].
@immutable
class AppShape extends ThemeExtension<AppShape> {
  const AppShape({
    required this.outlineWidth,
    required this.pieceDepth,
    required this.buttonDepth,
    required this.radiusControl,
    required this.radiusButton,
    this.pressedScale = 1,
  });

  /// Bloques: chunky toy blocks (the measures of [AppSpacing]).
  static const blocks = AppShape(
    outlineWidth: AppSpacing.outlineWidth,
    pieceDepth: AppSpacing.blockDepth,
    buttonDepth: AppSpacing.blockDepth,
    radiusControl: AppSpacing.radiusControl,
    radiusButton: AppSpacing.radiusButton,
  );

  /// Papel: cut cardboard with a thin outline and a short shadow.
  static const paper = AppShape(
    outlineWidth: 2,
    pieceDepth: 3,
    buttonDepth: 5,
    radiusControl: 12,
    radiusButton: 20,
  );

  /// Cristal: a hairline, no shadow and pill buttons; a press shrinks the
  /// piece instead of sinking it.
  static const glass = AppShape(
    outlineWidth: 1.5,
    pieceDepth: 0,
    buttonDepth: 0,
    radiusControl: 14,
    radiusButton: AppSpacing.buttonHeight / 2,
    pressedScale: 0.95,
  );

  /// Constelación: like Cristal, with tighter corners.
  static const constellation = AppShape(
    outlineWidth: 1.5,
    pieceDepth: 0,
    buttonDepth: 0,
    radiusControl: 12,
    radiusButton: AppSpacing.buttonHeight / 2,
    pressedScale: 0.95,
  );

  static AppShape of(BuildContext context) =>
      Theme.of(context).extension<AppShape>()!;

  /// Width of the contour around pieces, fields and chips.
  final double outlineWidth;

  /// Width of what marks keyboard focus: never a hairline, it has to be seen.
  double get focusWidth => math.max(2, outlineWidth);

  /// How far keys, chips, options and panels sit above their shadow, and how
  /// far they sink when pressed.
  final double pieceDepth;

  /// The same for the big buttons.
  final double buttonDepth;

  /// Corners of keys, chips, options and fields.
  final double radiusControl;

  /// Corners of the big buttons and dialogs.
  final double radiusButton;

  /// Size of a pressed piece, from its centre: 1 keeps it, below 1 shrinks it
  /// (for shapes whose pieces have no shadow to sink onto).
  final double pressedScale;

  @override
  AppShape copyWith({
    double? outlineWidth,
    double? pieceDepth,
    double? buttonDepth,
    double? radiusControl,
    double? radiusButton,
    double? pressedScale,
  }) {
    return AppShape(
      outlineWidth: outlineWidth ?? this.outlineWidth,
      pieceDepth: pieceDepth ?? this.pieceDepth,
      buttonDepth: buttonDepth ?? this.buttonDepth,
      radiusControl: radiusControl ?? this.radiusControl,
      radiusButton: radiusButton ?? this.radiusButton,
      pressedScale: pressedScale ?? this.pressedScale,
    );
  }

  @override
  AppShape lerp(AppShape? other, double t) {
    if (other == null) return this;
    return AppShape(
      outlineWidth: lerpDouble(outlineWidth, other.outlineWidth, t)!,
      pieceDepth: lerpDouble(pieceDepth, other.pieceDepth, t)!,
      buttonDepth: lerpDouble(buttonDepth, other.buttonDepth, t)!,
      radiusControl: lerpDouble(radiusControl, other.radiusControl, t)!,
      radiusButton: lerpDouble(radiusButton, other.radiusButton, t)!,
      pressedScale: lerpDouble(pressedScale, other.pressedScale, t)!,
    );
  }
}
