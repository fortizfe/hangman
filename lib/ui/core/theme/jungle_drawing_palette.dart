import 'package:material_ui/material_ui.dart';

/// Colours of the Selva drawing and of its background. They are art, not
/// interface roles, so only the Selva theme carries them.
@immutable
class JungleDrawingPalette extends ThemeExtension<JungleDrawingPalette> {
  const JungleDrawingPalette({
    required this.line,
    required this.bark,
    required this.leaf,
    required this.skin,
    required this.backdrop,
  });

  /// A very dark line: the bark and the mockup's green outline are equally
  /// light.
  static const light = JungleDrawingPalette(
    line: Color(0xFF17331C),
    bark: Color(0xFFA87040),
    leaf: Color(0xFF2F8F46),
    skin: Color(0xFFE7B98A),
    backdrop: Color(0xFFC3E1B6),
  );

  /// At night the line turns very light.
  static const dark = JungleDrawingPalette(
    line: Color(0xFFDDF5D0),
    bark: Color(0xFF9A6538),
    leaf: Color(0xFF2F8F46),
    skin: Color(0xFFEBC193),
    backdrop: Color(0xFF1E482C),
  );

  /// The monkey's eyes and mouth, the same in both modes.
  static const face = Color(0xFF17142B);

  /// The outline of the tree and of the monkey.
  final Color line;

  /// The tree and the monkey's fur.
  final Color bark;

  /// The grass, the leaves and the vine.
  final Color leaf;

  /// The monkey's face, ears, belly, hands and feet.
  final Color skin;

  /// The big leaves behind every screen.
  final Color backdrop;

  @override
  JungleDrawingPalette copyWith({
    Color? line,
    Color? bark,
    Color? leaf,
    Color? skin,
    Color? backdrop,
  }) => JungleDrawingPalette(
    line: line ?? this.line,
    bark: bark ?? this.bark,
    leaf: leaf ?? this.leaf,
    skin: skin ?? this.skin,
    backdrop: backdrop ?? this.backdrop,
  );

  /// Switches at once between themes.
  @override
  JungleDrawingPalette lerp(JungleDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
