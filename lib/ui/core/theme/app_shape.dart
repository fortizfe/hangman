import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';
import 'motion_tokens.dart';
import 'stepped_border.dart';
import 'ticket_border.dart';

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
    this._pressedScaleX,
    this.pressedTilt = 0,
    this.slant = 0,
    this.stepped = false,
    this.ticket = false,
    this.pressDuration = MotionTokens.press,
    this.maxKeyTextScale = double.infinity,
  });

  /// Bloques: chunky toy blocks (the measures of [AppSpacing]).
  static const blocks = AppShape(
    outlineWidth: AppSpacing.outlineWidth,
    pieceDepth: AppSpacing.blockDepth,
    buttonDepth: AppSpacing.blockDepth,
    radiusControl: BorderRadius.all(Radius.circular(AppSpacing.radiusControl)),
    radiusButton: BorderRadius.all(Radius.circular(AppSpacing.radiusButton)),
  );

  /// Pizarra: corners drawn by hand, no shadow; a press tilts the piece.
  static const chalk = AppShape(
    outlineWidth: 2,
    pieceDepth: 0,
    buttonDepth: 0,
    radiusControl: BorderRadius.only(
      topLeft: Radius.elliptical(14, 6),
      topRight: Radius.elliptical(5, 13),
      bottomRight: Radius.elliptical(12, 5),
      bottomLeft: Radius.elliptical(6, 14),
    ),
    radiusButton: BorderRadius.only(
      topLeft: Radius.elliptical(26, 10),
      topRight: Radius.elliptical(9, 24),
      bottomRight: Radius.elliptical(22, 9),
      bottomLeft: Radius.elliptical(10, 26),
    ),
    pressedScale: 0.95,
    pressedTilt: -2 * math.pi / 180,
  );

  /// Píxel: notched corners on a short edge; a press snaps down.
  static const pixel = AppShape(
    outlineWidth: 3,
    pieceDepth: 3,
    buttonDepth: 5,
    radiusControl: BorderRadius.zero,
    radiusButton: BorderRadius.zero,
    stepped: true,
    pressDuration: Duration.zero,
  );

  /// Plastilina: uneven soft corners; a press squashes the piece.
  static const clay = AppShape(
    outlineWidth: 1.5,
    pieceDepth: 4,
    buttonDepth: 6,
    radiusControl: BorderRadius.only(
      topLeft: Radius.circular(18),
      topRight: Radius.circular(15),
      bottomRight: Radius.circular(19),
      bottomLeft: Radius.circular(16),
    ),
    radiusButton: BorderRadius.only(
      topLeft: Radius.circular(28),
      topRight: Radius.circular(24),
      bottomRight: Radius.circular(30),
      bottomLeft: Radius.circular(25),
    ),
    pressedScale: 0.88,
    pressedScaleX: 1.05,
  );

  /// Arrecife: bubbles. Round keys, pill buttons, no edge; a press shrinks
  /// the piece.
  static const reef = AppShape(
    outlineWidth: 1.5,
    pieceDepth: 0,
    buttonDepth: 0,
    // Half the biggest key, so every key is a circle.
    radiusControl: BorderRadius.all(Radius.circular(28)),
    radiusButton: BorderRadius.all(
      Radius.circular(AppSpacing.buttonHeight / 2),
    ),
    pressedScale: 0.92,
    // At 200 % the tail of Quicksand's Q hangs out of a 48 px circle.
    maxKeyTextScale: 1.7,
  );

  /// Cómic: nearly square panels with a thick ink line and a shadow cast
  /// down and to the right; a press sinks the piece along it.
  static const comic = AppShape(
    outlineWidth: 3.5,
    pieceDepth: 4,
    buttonDepth: 6,
    radiusControl: BorderRadius.all(Radius.circular(4)),
    radiusButton: BorderRadius.all(Radius.circular(6)),
    slant: 0.5,
  );

  /// Selva: leaves, with two wide corners and two tight ones, on a short
  /// edge; a press sways the leaf as it goes down.
  static const jungle = AppShape(
    outlineWidth: 2,
    pieceDepth: 4,
    buttonDepth: 4,
    radiusControl: BorderRadius.only(
      topLeft: Radius.circular(22),
      topRight: Radius.circular(6),
      bottomRight: Radius.circular(22),
      bottomLeft: Radius.circular(6),
    ),
    radiusButton: BorderRadius.only(
      topLeft: Radius.circular(30),
      topRight: Radius.circular(8),
      bottomRight: Radius.circular(30),
      bottomLeft: Radius.circular(8),
    ),
    pressedTilt: -3 * math.pi / 180,
  );

  /// Polo Norte: round blocks on a short edge; a press snaps down.
  static const polar = AppShape(
    outlineWidth: 2,
    pieceDepth: 4,
    buttonDepth: 4,
    radiusControl: BorderRadius.all(Radius.circular(16)),
    radiusButton: BorderRadius.all(Radius.circular(24)),
    pressDuration: Duration.zero,
  );

  /// Circo: a tent. Pill buttons on an edge; a press squashes the piece like
  /// a drum.
  static const circus = AppShape(
    outlineWidth: 2.5,
    pieceDepth: 5,
    buttonDepth: 5,
    radiusControl: BorderRadius.all(Radius.circular(12)),
    radiusButton: BorderRadius.all(
      Radius.circular(AppSpacing.buttonHeight / 2),
    ),
    pressedScale: 0.9,
    pressedScaleX: 1.05,
    ticket: true,
    // At 200 % a W would reach into the notches.
    maxKeyTextScale: 1.5,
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
  final BorderRadius radiusControl;

  /// Corners of the big buttons and dialogs.
  final BorderRadius radiusButton;

  /// Size of a pressed piece, from its centre: 1 keeps it, below 1 shrinks it
  /// (for shapes whose pieces have no shadow to sink onto).
  final double pressedScale;

  final double? _pressedScaleX;

  /// Width of a pressed piece: [pressedScale] unless it widens as it squashes.
  double get pressedScaleX => _pressedScaleX ?? pressedScale;

  /// How far a pressed piece turns about its centre, in radians.
  final double pressedTilt;

  /// How far the shadow goes right for each pixel it goes down; 0 keeps it
  /// straight below the piece.
  final double slant;

  /// Where the shadow of a piece [depth] deep lies, and where the piece goes
  /// when it sinks onto it.
  Offset sink(double depth) => Offset(depth * slant, depth);

  /// Inner padding a scroll view needs so its clip keeps the sideways shadow
  /// of the pieces; none where shadows go straight down.
  EdgeInsets get shadowRoom => EdgeInsets.only(right: sink(buttonDepth).dx);

  /// Whether corners are a square notch, as in pixel art, instead of round.
  final bool stepped;

  /// Whether a hit key is punched like a ticket.
  final bool ticket;

  /// How long a piece takes to sink; zero snaps it down.
  final Duration pressDuration;

  /// How far the letter of a key grows with the text size; the rest of the
  /// app always follows it.
  final double maxKeyTextScale;

  /// Outline of a button or key with corners [radius].
  OutlinedBorder border(BorderRadius radius) => stepped
      ? const SteppedBorder()
      : RoundedRectangleBorder(borderRadius: radius);

  /// Outline of a key already guessed right.
  OutlinedBorder hitBorder(BorderRadius radius) =>
      ticket ? TicketBorder(radius: radius) : border(radius);

  /// How a piece is painted: a box with corners [radius], a dot if null.
  Decoration decoration({
    Color? color,
    BorderRadius? radius,
    BorderSide side = BorderSide.none,
    List<BoxShadow>? shadows,
  }) => stepped
      ? ShapeDecoration(
          color: color,
          shape: SteppedBorder(side: side),
          shadows: shadows,
        )
      : BoxDecoration(
          color: color,
          shape: radius == null ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: radius,
          border: side == BorderSide.none ? null : Border.fromBorderSide(side),
          boxShadow: shadows,
        );

  @override
  AppShape copyWith({
    double? outlineWidth,
    double? pieceDepth,
    double? buttonDepth,
    BorderRadius? radiusControl,
    BorderRadius? radiusButton,
    double? pressedScale,
    double? pressedScaleX,
    double? pressedTilt,
    double? slant,
    bool? stepped,
    bool? ticket,
    Duration? pressDuration,
    double? maxKeyTextScale,
  }) {
    return AppShape(
      outlineWidth: outlineWidth ?? this.outlineWidth,
      pieceDepth: pieceDepth ?? this.pieceDepth,
      buttonDepth: buttonDepth ?? this.buttonDepth,
      radiusControl: radiusControl ?? this.radiusControl,
      radiusButton: radiusButton ?? this.radiusButton,
      pressedScale: pressedScale ?? this.pressedScale,
      pressedScaleX: pressedScaleX ?? _pressedScaleX,
      pressedTilt: pressedTilt ?? this.pressedTilt,
      slant: slant ?? this.slant,
      stepped: stepped ?? this.stepped,
      ticket: ticket ?? this.ticket,
      pressDuration: pressDuration ?? this.pressDuration,
      maxKeyTextScale: maxKeyTextScale ?? this.maxKeyTextScale,
    );
  }

  @override
  AppShape lerp(AppShape? other, double t) {
    if (other == null) return this;
    return AppShape(
      outlineWidth: lerpDouble(outlineWidth, other.outlineWidth, t)!,
      pieceDepth: lerpDouble(pieceDepth, other.pieceDepth, t)!,
      buttonDepth: lerpDouble(buttonDepth, other.buttonDepth, t)!,
      radiusControl: BorderRadius.lerp(radiusControl, other.radiusControl, t)!,
      radiusButton: BorderRadius.lerp(radiusButton, other.radiusButton, t)!,
      pressedScale: lerpDouble(pressedScale, other.pressedScale, t)!,
      pressedScaleX: lerpDouble(pressedScaleX, other.pressedScaleX, t),
      pressedTilt: lerpDouble(pressedTilt, other.pressedTilt, t)!,
      slant: lerpDouble(slant, other.slant, t)!,
      stepped: t < 0.5 ? stepped : other.stepped,
      ticket: t < 0.5 ? ticket : other.ticket,
      pressDuration: t < 0.5 ? pressDuration : other.pressDuration,
      maxKeyTextScale: t < 0.5 ? maxKeyTextScale : other.maxKeyTextScale,
    );
  }
}
