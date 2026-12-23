import 'package:material_ui/material_ui.dart';

/// Colours of the Circo drawing and of its background. They are art, not
/// interface roles, so only the Circo theme carries them.
@immutable
class CircusDrawingPalette extends ThemeExtension<CircusDrawingPalette> {
  const CircusDrawingPalette({
    required this.line,
    required this.skin,
    required this.ear,
    required this.awning,
    required this.awningAlt,
    required this.bulb,
  });

  static const light = CircusDrawingPalette(
    line: Color(0xFF3B0D1E),
    skin: Color(0xFF9AA7C7),
    ear: Color(0xFFC9D2EA),
    awning: Color(0xFFF8C9BE),
    awningAlt: Color(0xFFFFFFFF),
    bulb: Color(0xFFFFC93C),
  );

  /// At night the line is the background: the figure stands out by itself.
  static const dark = CircusDrawingPalette(
    line: Color(0xFF24091A),
    skin: Color(0xFF8D9AC0),
    ear: Color(0xFFC3CCE8),
    awning: Color(0xFF5A3A14),
    awningAlt: Color(0xFF47162F),
    bulb: Color(0xFF5A3A14),
  );

  /// The tent pole, the yellow of its trims and the white of its stripes, and
  /// the elephant's eyes: the same in both modes.
  static const red = Color(0xFFD02846);
  static const yellow = Color(0xFFFFC93C);
  static const white = Color(0xFFFFFFFF);
  static const face = Color(0xFF17142B);

  /// The outline of the pole and of the elephant.
  final Color line;

  /// The elephant's body, and its lighter ears and toes.
  final Color skin;
  final Color ear;

  /// The two stripes of the awning behind every screen. Text sits on them.
  final Color awning;
  final Color awningAlt;

  /// The row of bulbs at the foot of every screen.
  final Color bulb;

  @override
  CircusDrawingPalette copyWith({
    Color? line,
    Color? skin,
    Color? ear,
    Color? awning,
    Color? awningAlt,
    Color? bulb,
  }) => CircusDrawingPalette(
    line: line ?? this.line,
    skin: skin ?? this.skin,
    ear: ear ?? this.ear,
    awning: awning ?? this.awning,
    awningAlt: awningAlt ?? this.awningAlt,
    bulb: bulb ?? this.bulb,
  );

  /// Switches at once between themes.
  @override
  CircusDrawingPalette lerp(CircusDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
