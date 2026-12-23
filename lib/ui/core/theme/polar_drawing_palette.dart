import 'package:material_ui/material_ui.dart';

/// Colours of the Polo Norte drawing and of its background. They are art, not
/// interface roles, so only the Polo Norte theme carries them.
@immutable
class PolarDrawingPalette extends ThemeExtension<PolarDrawingPalette> {
  const PolarDrawingPalette({
    required this.line,
    required this.ice,
    required this.suit,
    required this.scarf,
    required this.beak,
    required this.hill,
    required this.flake,
    required this.aurora,
    required this.auroraAlt,
  });

  static const light = PolarDrawingPalette(
    line: Color(0xFF44729B),
    ice: Color(0xFFBFE3F7),
    suit: Color(0xFF1A2336),
    scarf: Color(0xFFD7263D),
    beak: Color(0xFFFF8A3D),
    hill: Color(0xFFEFF7FD),
    flake: Color(0xFFFFFFFF),
    // No northern lights by day.
    aurora: Color(0x00000000),
    auroraAlt: Color(0x00000000),
  );

  /// At night the gallows turns to deep ice, under white snow.
  static const dark = PolarDrawingPalette(
    line: Color(0xFF7596C0),
    ice: Color(0xFF1F456C),
    suit: Color(0xFF2B3A55),
    scarf: Color(0xFFFF5D73),
    beak: Color(0xFFFF9A52),
    hill: Color(0xFF142846),
    flake: Color(0xFF304765),
    aurora: Color(0xFF1B3A48),
    auroraAlt: Color(0xFF28325C),
  );

  /// Snow and the white of the penguin, the same in both modes.
  static const snow = Color(0xFFFFFFFF);

  /// The edge under the snow on pieces, so it shows on a white key.
  static const frost = Color(0xFFA9CBEF);

  /// The penguin's eyes, the same in both modes.
  static const face = Color(0xFF17142B);

  /// The outline of the gallows and of the penguin.
  final Color line;

  /// The blocks of the gallows.
  final Color ice;

  /// The penguin's back, wings and legs.
  final Color suit;

  /// The scarf, and the rope that matches it.
  final Color scarf;

  /// The beak and the feet.
  final Color beak;

  /// The snowy hill behind every screen.
  final Color hill;

  /// The snowflakes behind every screen.
  final Color flake;

  /// The two bands of northern lights; clear by day.
  final Color aurora;
  final Color auroraAlt;

  @override
  PolarDrawingPalette copyWith({
    Color? line,
    Color? ice,
    Color? suit,
    Color? scarf,
    Color? beak,
    Color? hill,
    Color? flake,
    Color? aurora,
    Color? auroraAlt,
  }) => PolarDrawingPalette(
    line: line ?? this.line,
    ice: ice ?? this.ice,
    suit: suit ?? this.suit,
    scarf: scarf ?? this.scarf,
    beak: beak ?? this.beak,
    hill: hill ?? this.hill,
    flake: flake ?? this.flake,
    aurora: aurora ?? this.aurora,
    auroraAlt: auroraAlt ?? this.auroraAlt,
  );

  /// Switches at once between themes.
  @override
  PolarDrawingPalette lerp(PolarDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
