import 'package:material_ui/material_ui.dart';

/// Colours of the Píxel drawing and of its landscape. They are art, not
/// interface roles, so only the Píxel theme carries them.
@immutable
class PixelDrawingPalette extends ThemeExtension<PixelDrawingPalette> {
  const PixelDrawingPalette({
    required this.wood,
    required this.woodLight,
    required this.woodDark,
    required this.brace,
    required this.chain,
    required this.metal,
    required this.metalLight,
    required this.metalDark,
    required this.chest,
    required this.hill,
    required this.cloud,
    required this.moon,
    required this.star,
  });

  /// A yellow day with hills, clouds and a sun.
  static const light = PixelDrawingPalette(
    wood: Color(0xFF7A3FB0),
    woodLight: Color(0xFFAE78DC),
    woodDark: Color(0xFF51217D),
    brace: Color(0xFFA85A00),
    chain: Color(0xFF6B7090),
    metal: Color(0xFF1A7093),
    metalLight: Color(0xFF4CC3E8),
    metalDark: Color(0xFF0F4C66),
    chest: Color(0xFFD02F2F),
    hill: Color(0xFFFFD04F),
    cloud: Color(0xC7FFFFFF),
    moon: Color(0x00000000),
    star: Color(0x00000000),
  );

  /// A plum night with a moon and stars.
  static const dark = PixelDrawingPalette(
    wood: Color(0xFF9C5BD6),
    woodLight: Color(0xFFC99BF5),
    woodDark: Color(0xFF6A2FA3),
    brace: Color(0xFFF2A32B),
    chain: Color(0xFFC9CCE0),
    metal: Color(0xFF4CC3E8),
    metalLight: Color(0xFFB5F0FF),
    metalDark: Color(0xFF1F83AB),
    chest: Color(0xFFE23B3B),
    hill: Color(0xFF3C1A55),
    cloud: Color(0x00000000),
    moon: Color(0xFF573871),
    star: Color(0x33FFF3FF),
  );

  /// The same in both modes: the ground, the robot's screen and its chest.
  static const grass = Color(0xFF4DB857);
  static const grassLight = Color(0xFF8DEB8A);
  static const grassDark = Color(0xFF2C7F3A);
  static const soil = Color(0xFFC4552D);
  static const soilDark = Color(0xFF8A3416);
  static const screen = Color(0xFF1B2140);
  static const face = Color(0xFFFFE37A);
  static const chestLight = Color(0xFFFF8C7A);
  static const chestDark = Color(0xFF9C1D2B);

  /// The blocks of the post and the beam, with their lit and shaded edges.
  final Color wood;
  final Color woodLight;
  final Color woodDark;

  final Color brace;
  final Color chain;

  /// The robot's head and limbs.
  final Color metal;
  final Color metalLight;
  final Color metalDark;

  /// The robot's body and the tip of its antenna.
  final Color chest;

  final Color hill;

  /// The clouds and the sun; transparent at night.
  final Color cloud;

  /// Transparent by day.
  final Color moon;
  final Color star;

  @override
  PixelDrawingPalette copyWith({Color? hill, Color? cloud}) =>
      PixelDrawingPalette(
        wood: wood,
        woodLight: woodLight,
        woodDark: woodDark,
        brace: brace,
        chain: chain,
        metal: metal,
        metalLight: metalLight,
        metalDark: metalDark,
        chest: chest,
        hill: hill ?? this.hill,
        cloud: cloud ?? this.cloud,
        moon: moon,
        star: star,
      );

  /// Switches at once: pixel art does not blend.
  @override
  PixelDrawingPalette lerp(PixelDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
