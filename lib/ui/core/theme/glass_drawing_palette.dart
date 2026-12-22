import 'package:material_ui/material_ui.dart';

/// Colours of the Cristal drawing and of its sky. They are art, not interface
/// roles, so only the Cristal theme carries them.
@immutable
class GlassDrawingPalette extends ThemeExtension<GlassDrawingPalette> {
  const GlassDrawingPalette({
    required this.cloud,
    required this.line,
    required this.rope,
    required this.face,
    required this.body,
    required this.cheek,
  });

  static const light = GlassDrawingPalette(
    cloud: Color(0xD9FFFFFF),
    line: Color(0xFF10233F),
    rope: Color(0xFFE0503F),
    face: Color(0xFFFFFFFF),
    body: Color(0xFF0A62E8),
    cheek: Color(0xFFFFB3AE),
  );

  static const dark = GlassDrawingPalette(
    cloud: Color(0x0AFFFFFF),
    line: Color(0xFFEEF4FF),
    rope: Color(0xFFFF8F82),
    face: Color(0xFFEEF4FF),
    body: Color(0xFF7DB2FF),
    cheek: Color(0xFFFF9E97),
  );

  /// The features of the face, dark in both modes: the head is always light.
  static const ink = Color(0xFF10233F);
  static const highlight = Color(0xFFFFFFFF);

  /// The clouds in the sky.
  final Color cloud;

  /// The gallows, the outline of the head and the limbs.
  final Color line;
  final Color rope;

  /// Head fill, body fill and cheeks.
  final Color face;
  final Color body;
  final Color cheek;

  @override
  GlassDrawingPalette copyWith({
    Color? cloud,
    Color? line,
    Color? rope,
    Color? face,
    Color? body,
    Color? cheek,
  }) {
    return GlassDrawingPalette(
      cloud: cloud ?? this.cloud,
      line: line ?? this.line,
      rope: rope ?? this.rope,
      face: face ?? this.face,
      body: body ?? this.body,
      cheek: cheek ?? this.cheek,
    );
  }

  @override
  GlassDrawingPalette lerp(GlassDrawingPalette? other, double t) {
    if (other == null) return this;
    return GlassDrawingPalette(
      cloud: Color.lerp(cloud, other.cloud, t)!,
      line: Color.lerp(line, other.line, t)!,
      rope: Color.lerp(rope, other.rope, t)!,
      face: Color.lerp(face, other.face, t)!,
      body: Color.lerp(body, other.body, t)!,
      cheek: Color.lerp(cheek, other.cheek, t)!,
    );
  }
}
