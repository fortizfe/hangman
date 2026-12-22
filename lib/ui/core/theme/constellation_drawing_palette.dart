import 'package:material_ui/material_ui.dart';

/// Colours of the Constelación drawing and of its starry sky. They are art,
/// not interface roles, so only the Constelación theme carries them.
@immutable
class ConstellationDrawingPalette
    extends ThemeExtension<ConstellationDrawingPalette> {
  const ConstellationDrawingPalette({
    required this.sky,
    required this.line,
    required this.star,
    required this.glow,
    required this.face,
  });

  /// Dawn: the sky stars are very faint, the drawing ones a darker gold.
  static const light = ConstellationDrawingPalette(
    sky: Color(0x244B3FD1),
    line: Color(0xFF6C63D9),
    star: Color(0xFFA87200),
    glow: Color(0x47FFC400),
    face: Color(0x146C63D9),
  );

  /// Night.
  static const dark = ConstellationDrawingPalette(
    sky: Color(0x29FFFFFF),
    line: Color(0xFFB9B6FF),
    star: Color(0xFFFFE7A3),
    glow: Color(0x4DFFD66B),
    face: Color(0x0FFFFFFF),
  );

  /// The still stars of the background; text must read on top of them.
  final Color sky;

  /// The lines that join the stars of the drawing.
  final Color line;

  /// The stars of the drawing, its eyes and its smile.
  final Color star;

  /// The halo around each star of the drawing.
  final Color glow;

  /// The faint fill of the head.
  final Color face;

  @override
  ConstellationDrawingPalette copyWith({
    Color? sky,
    Color? line,
    Color? star,
    Color? glow,
    Color? face,
  }) {
    return ConstellationDrawingPalette(
      sky: sky ?? this.sky,
      line: line ?? this.line,
      star: star ?? this.star,
      glow: glow ?? this.glow,
      face: face ?? this.face,
    );
  }

  @override
  ConstellationDrawingPalette lerp(
    ConstellationDrawingPalette? other,
    double t,
  ) {
    if (other == null) return this;
    return ConstellationDrawingPalette(
      sky: Color.lerp(sky, other.sky, t)!,
      line: Color.lerp(line, other.line, t)!,
      star: Color.lerp(star, other.star, t)!,
      glow: Color.lerp(glow, other.glow, t)!,
      face: Color.lerp(face, other.face, t)!,
    );
  }
}
