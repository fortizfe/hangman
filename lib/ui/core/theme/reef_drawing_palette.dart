import 'package:material_ui/material_ui.dart';

/// One painted colour of the drawing and the darker edge around it.
typedef Reef = ({Color edge, Color fill});

/// Colours of the Arrecife drawing and of its scenery. They are art, not
/// interface roles, so only the Arrecife theme carries them.
@immutable
class ReefDrawingPalette extends ThemeExtension<ReefDrawingPalette> {
  const ReefDrawingPalette({
    required this.coral,
    required this.coralDot,
    required this.sand,
    required this.suit,
    required this.suitShine,
    required this.brass,
    required this.depth,
    required this.ray,
    required this.weed,
    required this.fish,
    required this.fishAlt,
    required this.bubble,
    required this.glimmer,
  });

  /// A turquoise lagoon with shafts of light.
  static const light = ReefDrawingPalette(
    coral: (edge: Color(0xFFB63E37), fill: Color(0xFFF2685C)),
    coralDot: Color(0xFFFFB3A6),
    sand: (edge: Color(0xFF8A5F28), fill: Color(0xFFD9A766)),
    suit: (edge: Color(0xFF0B4C5C), fill: Color(0xFF17758A)),
    suitShine: Color(0xFF56B7C6),
    brass: (edge: Color(0xFF8A5C08), fill: Color(0xFFF4B93B)),
    depth: Color(0xFF8EDDD8),
    ray: Color(0x38FFFFFF),
    weed: Color(0xFF7DD6CC),
    fish: Color(0xFFFFC27A),
    fishAlt: Color(0xFFFFB3A6),
    bubble: Color(0xFFFFFFFF),
    glimmer: Color(0x00000000),
  );

  /// The deep sea, with points of light.
  static const dark = ReefDrawingPalette(
    coral: (edge: Color(0xFFB2443E), fill: Color(0xFFFF7D70)),
    coralDot: Color(0xFFFFC5BA),
    sand: (edge: Color(0xFF465C64), fill: Color(0xFF7F949B)),
    suit: (edge: Color(0xFF1C6879), fill: Color(0xFF3FA7BC)),
    suitShine: Color(0xFF9BE6EF),
    brass: (edge: Color(0xFFAD7710), fill: Color(0xFFF4B93B)),
    depth: Color(0xFF07394A),
    ray: Color(0x096FF0D0),
    weed: Color(0xFF0B4652),
    fish: Color(0xFF744E0F),
    fishAlt: Color(0xFF7A342E),
    bubble: Color(0xFF1A5F60),
    glimmer: Color(0xFF1A5F60),
  );

  /// The diver's helmet glass and face, the same in both modes.
  static const glass = Color(0xFFE3FBFF);
  static const face = Color(0xFF07363F);
  static const cheek = Color(0xFFFF9E8F);
  static const eyeShine = Color(0xFFFFFFFF);
  static const brassShine = Color(0xFFFFE6A1);

  /// The gallows.
  final Reef coral;
  final Color coralDot;

  /// The mound it stands on.
  final Reef sand;

  /// The diving suit.
  final Reef suit;
  final Color suitShine;

  /// The helmet, the air hose, the gloves and the belt.
  final Reef brass;

  /// The water at the bottom of the screen; the top is the theme background.
  final Color depth;

  /// The shafts of light.
  final Color ray;

  final Color weed;

  /// The two kinds of fish, faint enough for text to read over them.
  final Color fish;
  final Color fishAlt;

  final Color bubble;

  /// Points of light in the deep; transparent in the lagoon.
  final Color glimmer;

  @override
  ReefDrawingPalette copyWith({
    Reef? coral,
    Color? coralDot,
    Reef? sand,
    Reef? suit,
    Color? suitShine,
    Reef? brass,
    Color? depth,
    Color? ray,
    Color? weed,
    Color? fish,
    Color? fishAlt,
    Color? bubble,
    Color? glimmer,
  }) => ReefDrawingPalette(
    coral: coral ?? this.coral,
    coralDot: coralDot ?? this.coralDot,
    sand: sand ?? this.sand,
    suit: suit ?? this.suit,
    suitShine: suitShine ?? this.suitShine,
    brass: brass ?? this.brass,
    depth: depth ?? this.depth,
    ray: ray ?? this.ray,
    weed: weed ?? this.weed,
    fish: fish ?? this.fish,
    fishAlt: fishAlt ?? this.fishAlt,
    bubble: bubble ?? this.bubble,
    glimmer: glimmer ?? this.glimmer,
  );

  /// Switches at once between themes.
  @override
  ReefDrawingPalette lerp(ReefDrawingPalette? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
