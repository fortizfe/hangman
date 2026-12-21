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
    required this.body,
    required this.legs,
    required this.shadow,
  });

  static const light = PaperDrawingPalette(
    grass: Color(0xFF8CCB9E),
    wood: Color(0xFF2F8F7A),
    woodDark: Color(0xFF226B5B),
    rope: Color(0xFFE2A22E),
    body: Color(0xFFE8553E),
    legs: Color(0xFF2E4A5C),
    shadow: Color(0x29233130),
  );

  static const dark = PaperDrawingPalette(
    grass: Color(0xFF3B7A5E),
    wood: Color(0xFF5CC7AE),
    woodDark: Color(0xFF3E9C86),
    rope: Color(0xFFF4B63F),
    body: Color(0xFFFF8A73),
    legs: Color(0xFF9FC3D6),
    shadow: Color(0x66000000),
  );

  /// The mound the gallows stands on.
  final Color grass;

  /// Gallows strips, and the darker strip of the brace.
  final Color wood;
  final Color woodDark;

  /// Rope.
  final Color rope;

  /// The child's body and legs.
  final Color body;
  final Color legs;

  /// The sparks in the eyes.

  /// What does not change with the mode: the child's skin, hair, cheeks, the
  /// ink of the features and the sparks in the eyes.
  static const face = Color(0xFFFFD7B8);
  static const hair = Color(0xFF6B3E2E);
  static const cheek = Color(0xFFF59A8B);
  static const ink = Color(0xFF233130);
  static const highlight = Color(0xFFFFFFFF);

  /// Soft shadow every paper piece casts down and to the right.
  final Color shadow;

  @override
  PaperDrawingPalette copyWith({
    Color? grass,
    Color? wood,
    Color? woodDark,
    Color? rope,
    Color? body,
    Color? legs,
    Color? shadow,
  }) {
    return PaperDrawingPalette(
      grass: grass ?? this.grass,
      wood: wood ?? this.wood,
      woodDark: woodDark ?? this.woodDark,
      rope: rope ?? this.rope,
      body: body ?? this.body,
      legs: legs ?? this.legs,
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
      body: Color.lerp(body, other.body, t)!,
      legs: Color.lerp(legs, other.legs, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}
