import 'package:material_ui/material_ui.dart';

/// Colours of the Papel hangman drawing: the gallows strips, the grass mound
/// and the child. They are art, not interface roles, so only the Papel theme
/// carries them (`AppPalette` holds what screens and controls use).
@immutable
class PaperDrawingPalette extends ThemeExtension<PaperDrawingPalette> {
  const PaperDrawingPalette({
    required this.grass,
    required this.wood,
    required this.woodDark,
    required this.rope,
    required this.face,
    required this.hair,
    required this.body,
    required this.scarf,
    required this.legs,
    required this.cheek,
    required this.ink,
    required this.highlight,
    required this.shadow,
  });

  static const light = PaperDrawingPalette(
    grass: Color(0xFF8CCB9E),
    wood: Color(0xFF2F8F7A),
    woodDark: Color(0xFF226B5B),
    rope: Color(0xFFE2A22E),
    face: Color(0xFFFFD7B8),
    hair: Color(0xFF6B3E2E),
    body: Color(0xFFE8553E),
    scarf: Color(0xFFF4B63F),
    legs: Color(0xFF2E4A5C),
    cheek: Color(0xFFF59A8B),
    ink: Color(0xFF233130),
    highlight: Color(0xFFFFFFFF),
    shadow: Color(0x29233130),
  );

  static const dark = PaperDrawingPalette(
    grass: Color(0xFF3B7A5E),
    wood: Color(0xFF5CC7AE),
    woodDark: Color(0xFF3E9C86),
    rope: Color(0xFFF4B63F),
    face: Color(0xFFFFD7B8),
    hair: Color(0xFF6B3E2E),
    body: Color(0xFFFF8A73),
    scarf: Color(0xFFF4B63F),
    legs: Color(0xFF9FC3D6),
    cheek: Color(0xFFF59A8B),
    ink: Color(0xFF233130),
    highlight: Color(0xFFFFFFFF),
    shadow: Color(0x66000000),
  );

  /// The mound the gallows stands on.
  final Color grass;

  /// Gallows strips, and the darker strip of the brace.
  final Color wood;
  final Color woodDark;

  /// Rope.
  final Color rope;

  /// The child: skin, hair, body, scarf, legs, cheeks and the ink of the
  /// features.
  final Color face;
  final Color hair;
  final Color body;
  final Color scarf;
  final Color legs;
  final Color cheek;
  final Color ink;

  /// The sparks in the eyes.
  final Color highlight;

  /// Soft shadow every paper piece casts down and to the right.
  final Color shadow;

  @override
  PaperDrawingPalette copyWith({
    Color? grass,
    Color? wood,
    Color? woodDark,
    Color? rope,
    Color? face,
    Color? hair,
    Color? body,
    Color? scarf,
    Color? legs,
    Color? cheek,
    Color? ink,
    Color? highlight,
    Color? shadow,
  }) {
    return PaperDrawingPalette(
      grass: grass ?? this.grass,
      wood: wood ?? this.wood,
      woodDark: woodDark ?? this.woodDark,
      rope: rope ?? this.rope,
      face: face ?? this.face,
      hair: hair ?? this.hair,
      body: body ?? this.body,
      scarf: scarf ?? this.scarf,
      legs: legs ?? this.legs,
      cheek: cheek ?? this.cheek,
      ink: ink ?? this.ink,
      highlight: highlight ?? this.highlight,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  PaperDrawingPalette lerp(PaperDrawingPalette? other, double t) {
    if (other == null) return this;
    return PaperDrawingPalette(
      grass: Color.lerp(grass, other.grass, t)!,
      wood: Color.lerp(wood, other.wood, t)!,
      woodDark: Color.lerp(woodDark, other.woodDark, t)!,
      rope: Color.lerp(rope, other.rope, t)!,
      face: Color.lerp(face, other.face, t)!,
      hair: Color.lerp(hair, other.hair, t)!,
      body: Color.lerp(body, other.body, t)!,
      scarf: Color.lerp(scarf, other.scarf, t)!,
      legs: Color.lerp(legs, other.legs, t)!,
      cheek: Color.lerp(cheek, other.cheek, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}
