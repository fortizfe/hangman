import 'package:material_ui/material_ui.dart';

/// Colours of the Cómic drawing and of its background. They are art, not
/// interface roles, so only the Cómic theme carries them.
@immutable
class ComicDrawingPalette extends ThemeExtension<ComicDrawingPalette> {
  const ComicDrawingPalette({
    required this.ink,
    required this.suit,
    required this.cape,
    required this.gold,
    required this.dot,
  });

  /// Bright colours on cream paper.
  static const light = ComicDrawingPalette(
    ink: Color(0xFF17142B),
    suit: Color(0xFF2F7BFF),
    cape: Color(0xFFE8354B),
    gold: Color(0xFFFFD400),
    dot: Color(0xFFF0DFB0),
  );

  /// A night-time issue: the line turns light.
  static const dark = ComicDrawingPalette(
    ink: Color(0xFF9C94D6),
    suit: Color(0xFF5C9BFF),
    cape: Color(0xFFFF5C70),
    gold: Color(0xFFFFD400),
    dot: Color(0xFF2A2450),
  );

  /// The hero's face, the same in both modes.
  static const skin = Color(0xFFFFD2A8);
  static const mask = Color(0xFF17142B);
  static const eye = Color(0xFFFFFFFF);

  /// The outline of the drawing and the hard shadow of the gallows.
  final Color ink;

  /// The hero's suit and the beam.
  final Color suit;

  /// The cape, the boots and the base.
  final Color cape;

  /// The post, the brace, the gloves and the emblem.
  final Color gold;

  /// The halftone dots behind every screen.
  final Color dot;

  @override
  ComicDrawingPalette copyWith({
    Color? ink,
    Color? suit,
    Color? cape,
    Color? gold,
    Color? dot,
  }) => ComicDrawingPalette(
    ink: ink ?? this.ink,
    suit: suit ?? this.suit,
    cape: cape ?? this.cape,
    gold: gold ?? this.gold,
    dot: dot ?? this.dot,
  );

  /// Switches at once between themes.
  @override
  ComicDrawingPalette lerp(ComicDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
