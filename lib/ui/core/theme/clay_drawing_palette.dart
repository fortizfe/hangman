import 'package:material_ui/material_ui.dart';

/// The clay of one roll or ball: its darker edge, itself and its shine.
typedef Clay = ({Color edge, Color fill, Color shine});

/// Colours of the Plastilina drawing and of its scenery. They are art, not
/// interface roles, so only the Plastilina theme carries them.
@immutable
class ClayDrawingPalette extends ThemeExtension<ClayDrawingPalette> {
  const ClayDrawingPalette({
    required this.wave,
    required this.waveLine,
    required this.balls,
    required this.ballShade,
    required this.ballShine,
  });

  /// Pink waves and pastel balls.
  static const light = ClayDrawingPalette(
    wave: Color(0xFFFBC9D3),
    waveLine: Color(0x8CFFFFFF),
    balls: [
      Color(0xFFFFE09A),
      Color(0xFFA6E3BC),
      Color(0xFFA9CEFB),
      Color(0xFFFFAEA3),
    ],
    ballShade: Color(0x1A000000),
    ballShine: Color(0xB3FFFFFF),
  );

  /// Cocoa waves and deep balls.
  static const dark = ClayDrawingPalette(
    wave: Color(0xFF452E28),
    waveLine: Color(0x8C6B4A40),
    balls: [
      Color(0xFF5E3E00),
      Color(0xFF1B4C31),
      Color(0xFF1F4679),
      Color(0xFF7A2620),
    ],
    ballShade: Color(0x33000000),
    ballShine: Color(0x0FFFFFFF),
  );

  /// The drawing is the same clay in both modes.
  static const Clay green = (
    edge: Color(0xFF2F7F51),
    fill: Color(0xFF4FB477),
    shine: Color(0xFFA6E3BC),
  );
  static const Clay yellow = (
    edge: Color(0xFF9A6200),
    fill: Color(0xFFF7B733),
    shine: Color(0xFFFFE09A),
  );
  static const Clay blue = (
    edge: Color(0xFF2A60A6),
    fill: Color(0xFF4C8FE0),
    shine: Color(0xFFA9CEFB),
  );
  static const Clay red = (
    edge: Color(0xFFA6322A),
    fill: Color(0xFFE8574A),
    shine: Color(0xFFFFAEA3),
  );
  static const Clay purple = (
    edge: Color(0xFF5D3592),
    fill: Color(0xFF9A6AD4),
    shine: Color(0xFFCBAAF0),
  );
  static const Clay orange = (
    edge: Color(0xFFB4571A),
    fill: Color(0xFFF58A3C),
    shine: Color(0xFFFFC691),
  );

  /// The bear's muzzle, belly and inner ears.
  static const cream = Color(0xFFFFD9B0);

  /// Its eyes, nose and mouth.
  static const face = Color(0xFF33180F);
  static const cheek = Color(0x8CF0605A);
  static const eyeShine = Color(0xFFFFFFFF);

  /// The thumbprints left on the clay.
  static const print = Color(0x30000000);

  final Color wave;

  /// The thread of clay laid along the lower wave.
  final Color waveLine;

  /// The four balls, pale enough for text to read over them.
  final List<Color> balls;

  final Color ballShade;
  final Color ballShine;

  @override
  ClayDrawingPalette copyWith({
    Color? wave,
    Color? waveLine,
    List<Color>? balls,
    Color? ballShade,
    Color? ballShine,
  }) => ClayDrawingPalette(
    wave: wave ?? this.wave,
    waveLine: waveLine ?? this.waveLine,
    balls: balls ?? this.balls,
    ballShade: ballShade ?? this.ballShade,
    ballShine: ballShine ?? this.ballShine,
  );

  /// Switches at once between themes.
  @override
  ClayDrawingPalette lerp(ClayDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
