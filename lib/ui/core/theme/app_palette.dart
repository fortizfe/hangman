import 'package:material_ui/material_ui.dart';

/// Colour roles of the Bloques theme: chunky outlined pieces on a calm ground.
/// Text on a piece always uses [onPiece]; text on the accent, [onAccent].
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.ink,
    required this.inkSoft,
    required this.accent,
    required this.onAccent,
    required this.outline,
    required this.shadow,
    required this.tomato,
    required this.sunflower,
    required this.mint,
    required this.lilac,
    required this.cobalt,
    required this.shine,
    required this.onPiece,
    required this.hit,
    required this.onHit,
    required this.muted,
    required this.focusRing,
    required this.error,
    required this.onError,
  });

  static const light = AppPalette(
    background: Color(0xFFF2F4FA),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF1B1B3A),
    inkSoft: Color(0xFF4A4A6A),
    accent: Color(0xFF2F5BEA),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF1B1B3A),
    shadow: Color(0xFF1B1B3A),
    tomato: Color(0xFFFF5A4E),
    sunflower: Color(0xFFFFC83D),
    mint: Color(0xFF34C79A),
    lilac: Color(0xFF8E6CF5),
    cobalt: Color(0xFF2F5BEA),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF1B1B3A),
    hit: Color(0xFFFFC83D),
    onHit: Color(0xFF1B1B3A),
    muted: Color(0xFFE1E4EE),
    focusRing: Color(0xFF2F5BEA),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
  );

  static const dark = AppPalette(
    background: Color(0xFF14142A),
    surface: Color(0xFF24244A),
    ink: Color(0xFFF4F4FF),
    inkSoft: Color(0xFFB8B8D6),
    accent: Color(0xFFFFC83D),
    onAccent: Color(0xFF1B1B3A),
    outline: Color(0xFF8C8CB8),
    shadow: Color(0xFF8C8CB8),
    tomato: Color(0xFFFF5A4E),
    sunflower: Color(0xFFFFC83D),
    mint: Color(0xFF34C79A),
    lilac: Color(0xFFA58BFF),
    cobalt: Color(0xFF5B7FFF),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF1B1B3A),
    hit: Color(0xFFFFC83D),
    onHit: Color(0xFF1B1B3A),
    muted: Color(0xFF1A1A33),
    focusRing: Color(0xFFFFC83D),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
  );

  /// Pizarra, light: felt-tip pens on a notebook.
  static const chalkLight = AppPalette(
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF26304A),
    inkSoft: Color(0xFF45506E),
    accent: Color(0xFF2450C8),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF5B6788),
    shadow: Color(0x00000000),
    tomato: Color(0xFFFF8A80),
    sunflower: Color(0xFFFFE45C),
    mint: Color(0xFF9ADBC0),
    lilac: Color(0xFFC9B8F5),
    cobalt: Color(0xFF2450C8),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF26304A),
    hit: Color(0xFFFFE45C),
    onHit: Color(0xFF26304A),
    muted: Color(0xFFE6EBF4),
    focusRing: Color(0xFF2450C8),
    error: Color(0xFFA31C15),
    onError: Color(0xFFFFFFFF),
  );

  /// Pizarra, dark: a green chalkboard.
  static const chalkDark = AppPalette(
    background: Color(0xFF234A3E),
    surface: Color(0xFF234A3E),
    ink: Color(0xFFFAFBF4),
    inkSoft: Color(0xFFDDEAE2),
    accent: Color(0xFFFFE98A),
    onAccent: Color(0xFF2B2A10),
    outline: Color(0xFFA9C4B6),
    shadow: Color(0x00000000),
    tomato: Color(0xFFFFA9B8),
    sunflower: Color(0xFFFFE98A),
    mint: Color(0xFF9ADBC0),
    lilac: Color(0xFFC9B8F5),
    cobalt: Color(0xFFA8D8FF),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF1C3D33),
    hit: Color(0xFFFAFBF4),
    onHit: Color(0xFF1C3D33),
    muted: Color(0xFF1C3D33),
    focusRing: Color(0xFFFFE98A),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Píxel, light: a yellow day in an old video game.
  static const pixelLight = AppPalette(
    background: Color(0xFFFFE37A),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF2E1440),
    inkSoft: Color(0xFF583A6B),
    accent: Color(0xFFA3216E),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF2E1440),
    shadow: Color(0xFF2E1440),
    tomato: Color(0xFFFF7B6B),
    sunflower: Color(0xFFFFD23F),
    mint: Color(0xFF7FE08A),
    lilac: Color(0xFFC9A2EE),
    cobalt: Color(0xFF7A3FB0),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF2E1440),
    hit: Color(0xFF5FD66B),
    onHit: Color(0xFF12331A),
    muted: Color(0xFFF1C34A),
    focusRing: Color(0xFFA3216E),
    error: Color(0xFF9C1D1D),
    onError: Color(0xFFFFFFFF),
  );

  /// Píxel, dark: a plum night.
  static const pixelDark = AppPalette(
    background: Color(0xFF2C1040),
    surface: Color(0xFF4A2768),
    ink: Color(0xFFFFF3FF),
    inkSoft: Color(0xFFDABFE8),
    accent: Color(0xFFFFD23F),
    onAccent: Color(0xFF2C1040),
    outline: Color(0xFFB184CF),
    shadow: Color(0xFFB184CF),
    tomato: Color(0xFFFF7B6B),
    sunflower: Color(0xFFFFD23F),
    mint: Color(0xFF7FE08A),
    lilac: Color(0xFFC9A2EE),
    cobalt: Color(0xFFC99BF5),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF2E1440),
    hit: Color(0xFF5FD66B),
    onHit: Color(0xFF12331A),
    muted: Color(0xFF231033),
    focusRing: Color(0xFFFFD23F),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Arrecife, light: a turquoise lagoon.
  static const reefLight = AppPalette(
    background: Color(0xFFC3F0EA),
    surface: Color(0xFFF2FFFD),
    ink: Color(0xFF07363F),
    inkSoft: Color(0xFF1A4C55),
    accent: Color(0xFF0B6670),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF246E75),
    shadow: Color(0x00000000),
    tomato: Color(0xFFF58A7A),
    sunflower: Color(0xFFFFD36B),
    mint: Color(0xFF7FDDB8),
    lilac: Color(0xFFB9B6FF),
    cobalt: Color(0xFF17758A),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF07363F),
    hit: Color(0xFFFFD36B),
    onHit: Color(0xFF3F2A00),
    muted: Color(0xFFA5E2DC),
    focusRing: Color(0xFF0B6670),
    error: Color(0xFF8E1616),
    onError: Color(0xFFFFFFFF),
  );

  /// Arrecife, dark: the deep sea.
  static const reefDark = AppPalette(
    background: Color(0xFF04232D),
    surface: Color(0xFF0D4152),
    ink: Color(0xFFE9FFFC),
    inkSoft: Color(0xFFA5D8D8),
    accent: Color(0xFF6FF0D0),
    onAccent: Color(0xFF00332B),
    outline: Color(0xFF4F9FA8),
    shadow: Color(0x00000000),
    tomato: Color(0xFFFF8A75),
    sunflower: Color(0xFFFFD36B),
    mint: Color(0xFF7FDDB8),
    lilac: Color(0xFFB9B6FF),
    cobalt: Color(0xFF6FC3D6),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF07363F),
    hit: Color(0xFFFFD36B),
    onHit: Color(0xFF3F2A00),
    muted: Color(0xFF062C38),
    focusRing: Color(0xFF6FF0D0),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Plastilina, light: soft pieces on pink.
  static const clayLight = AppPalette(
    background: Color(0xFFFFDCE3),
    surface: Color(0xFFFFF6F7),
    ink: Color(0xFF43202B),
    inkSoft: Color(0xFF6E3F4D),
    accent: Color(0xFFB8325A),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFFA0586C),
    shadow: Color(0xFFA0586C),
    tomato: Color(0xFFF0788F),
    sunflower: Color(0xFFFFCB5C),
    mint: Color(0xFF8FD9A8),
    lilac: Color(0xFFC9A2EE),
    cobalt: Color(0xFF2A60A6),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF43202B),
    hit: Color(0xFF8FD9A8),
    onHit: Color(0xFF143D24),
    muted: Color(0xFFF3C3CD),
    focusRing: Color(0xFFB8325A),
    error: Color(0xFF8E1616),
    onError: Color(0xFFFFFFFF),
  );

  /// Plastilina, dark: soft pieces on cocoa.
  static const clayDark = AppPalette(
    background: Color(0xFF36231F),
    surface: Color(0xFF5A3E36),
    ink: Color(0xFFFFF1EA),
    inkSoft: Color(0xFFE3C3B6),
    accent: Color(0xFFFFB44A),
    onAccent: Color(0xFF3A2000),
    outline: Color(0xFFB99080),
    shadow: Color(0xFFB99080),
    tomato: Color(0xFFFF8C7A),
    sunflower: Color(0xFFFFCB5C),
    mint: Color(0xFF8FD9A8),
    lilac: Color(0xFFC9A2EE),
    cobalt: Color(0xFF6FA8F0),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF43202B),
    hit: Color(0xFF8FD9A8),
    onHit: Color(0xFF143D24),
    muted: Color(0xFF412B26),
    focusRing: Color(0xFFFFB44A),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Cómic, light: ink and bright colours on cream paper.
  static const comicLight = AppPalette(
    background: Color(0xFFFFF4D6),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF17142B),
    inkSoft: Color(0xFF46405F),
    accent: Color(0xFFC8102E),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF17142B),
    shadow: Color(0xFF17142B),
    tomato: Color(0xFFFF7A85),
    sunflower: Color(0xFFFFD400),
    mint: Color(0xFF5BD6A0),
    lilac: Color(0xFFC3A6FF),
    cobalt: Color(0xFF1F63E0),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF17142B),
    hit: Color(0xFFFFD400),
    onHit: Color(0xFF17142B),
    muted: Color(0xFFEBDDB4),
    // Blue: a red ring would read as a mistake.
    focusRing: Color(0xFF1F63E0),
    error: Color(0xFFA31515),
    onError: Color(0xFFFFFFFF),
  );

  /// Cómic, dark: a night-time issue.
  static const comicDark = AppPalette(
    background: Color(0xFF1A1633),
    surface: Color(0xFF2D2752),
    ink: Color(0xFFFFF8E7),
    inkSoft: Color(0xFFC9C2E8),
    accent: Color(0xFFFFD400),
    onAccent: Color(0xFF17142B),
    outline: Color(0xFF9C94D6),
    shadow: Color(0xFF9C94D6),
    tomato: Color(0xFFFF7A85),
    sunflower: Color(0xFFFFD400),
    mint: Color(0xFF5BD6A0),
    lilac: Color(0xFFC3A6FF),
    cobalt: Color(0xFF5C9BFF),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF17142B),
    hit: Color(0xFF4FE0F0),
    onHit: Color(0xFF06282E),
    muted: Color(0xFF120F26),
    focusRing: Color(0xFFFFD400),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Selva, light: a clearing by day.
  static const jungleLight = AppPalette(
    background: Color(0xFFE4F3CF),
    surface: Color(0xFFFBFFF2),
    ink: Color(0xFF17331C),
    inkSoft: Color(0xFF38573A),
    accent: Color(0xFF1F6B33),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF3F7040),
    shadow: Color(0xFF3F7040),
    tomato: Color(0xFFFF8A70),
    sunflower: Color(0xFFFFC53D),
    mint: Color(0xFF6FD08C),
    lilac: Color(0xFFC9B0FF),
    cobalt: Color(0xFF1D4ED8),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF17331C),
    hit: Color(0xFFFFC53D),
    onHit: Color(0xFF2E2000),
    muted: Color(0xFFC9E0AC),
    focusRing: Color(0xFF1D4ED8),
    error: Color(0xFFA31515),
    onError: Color(0xFFFFFFFF),
  );

  /// Selva, dark: the jungle at night.
  static const jungleDark = AppPalette(
    background: Color(0xFF0E2418),
    surface: Color(0xFF1E4230),
    ink: Color(0xFFF0FBE6),
    inkSoft: Color(0xFFB9D9B5),
    accent: Color(0xFFFFC53D),
    onAccent: Color(0xFF2B1D00),
    outline: Color(0xFF7FB286),
    shadow: Color(0xFF7FB286),
    tomato: Color(0xFFFF8A70),
    sunflower: Color(0xFFFFC53D),
    mint: Color(0xFF6FD08C),
    lilac: Color(0xFFC9B0FF),
    cobalt: Color(0xFF6FA8FF),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF17331C),
    hit: Color(0xFF9BE15D),
    onHit: Color(0xFF14300A),
    muted: Color(0xFF0A1B12),
    focusRing: Color(0xFFFFC53D),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Polo Norte, light: a day on the snow.
  static const polarLight = AppPalette(
    background: Color(0xFFDCEEFB),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF0E2A47),
    inkSoft: Color(0xFF35526F),
    accent: Color(0xFF1259A7),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF44729B),
    shadow: Color(0xFF44729B),
    tomato: Color(0xFFFF8A70),
    sunflower: Color(0xFFFFC53D),
    mint: Color(0xFF6FD08C),
    lilac: Color(0xFFC9B0FF),
    cobalt: Color(0xFF1259A7),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF0E2A47),
    hit: Color(0xFFFFB347),
    onHit: Color(0xFF3A2100),
    muted: Color(0xFFC3DCEF),
    focusRing: Color(0xFF0E2A47),
    error: Color(0xFFA31515),
    onError: Color(0xFFFFFFFF),
  );

  /// Polo Norte, dark: the polar night.
  static const polarDark = AppPalette(
    background: Color(0xFF0B1B33),
    surface: Color(0xFF1B3356),
    ink: Color(0xFFEFF7FF),
    inkSoft: Color(0xFFB4CBE6),
    accent: Color(0xFF7FE7C4),
    onAccent: Color(0xFF06291F),
    outline: Color(0xFF7A9CC6),
    shadow: Color(0xFF7A9CC6),
    tomato: Color(0xFFFF8A70),
    sunflower: Color(0xFFFFC53D),
    mint: Color(0xFF6FD08C),
    lilac: Color(0xFFC9B0FF),
    cobalt: Color(0xFF6FA8FF),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF0E2A47),
    hit: Color(0xFFFFCE6B),
    onHit: Color(0xFF3A2600),
    muted: Color(0xFF081428),
    focusRing: Color(0xFF7FE7C4),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Circo, light: the tent in cream.
  static const circusLight = AppPalette(
    background: Color(0xFFFFF1E0),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF3B0D1E),
    inkSoft: Color(0xFF6A3346),
    accent: Color(0xFFB0102F),
    onAccent: Color(0xFFFFFFFF),
    outline: Color(0xFF7A2438),
    shadow: Color(0xFF7A2438),
    tomato: Color(0xFFFF8A70),
    sunflower: Color(0xFFFFC93C),
    mint: Color(0xFF6FD08C),
    lilac: Color(0xFFC9B0FF),
    cobalt: Color(0xFF1C7C8C),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF3B0D1E),
    hit: Color(0xFFFFC93C),
    onHit: Color(0xFF3B0D1E),
    muted: Color(0xFFF1D8BF),
    focusRing: Color(0xFF1C7C8C),
    error: Color(0xFFA31515),
    onError: Color(0xFFFFFFFF),
  );

  /// Circo, dark: the tent at night, in maroon.
  static const circusDark = AppPalette(
    background: Color(0xFF24091A),
    surface: Color(0xFF47162F),
    ink: Color(0xFFFFF1E0),
    inkSoft: Color(0xFFE5BFC9),
    accent: Color(0xFFFFC93C),
    onAccent: Color(0xFF3B0D1E),
    outline: Color(0xFFC9788F),
    shadow: Color(0xFFC9788F),
    tomato: Color(0xFFFF8A70),
    sunflower: Color(0xFFFFC93C),
    mint: Color(0xFF6FD08C),
    lilac: Color(0xFFC9B0FF),
    cobalt: Color(0xFF5FE0C8),
    shine: Color(0xFFFFFFFF),
    onPiece: Color(0xFF3B0D1E),
    hit: Color(0xFF5FE0C8),
    onHit: Color(0xFF05302A),
    muted: Color(0xFF180511),
    focusRing: Color(0xFFFFC93C),
    error: Color(0xFFFFD6D0),
    onError: Color(0xFF690005),
  );

  /// Screen background, also behind the web page and the PWA.
  final Color background;

  /// Secondary buttons, keys, fields and chips.
  final Color surface;

  /// Main text.
  final Color ink;

  /// Secondary text.
  final Color inkSoft;

  /// Main button and the chosen option.
  final Color accent;

  /// Text and icons on [accent].
  final Color onAccent;

  /// 3 px contour of blocks and fields; light in dark mode so controls stand out.
  final Color outline;

  /// Solid shadow under blocks.
  final Color shadow;

  /// Piece colour.
  final Color tomato;

  /// Piece colour.
  final Color sunflower;

  /// Piece colour.
  final Color mint;

  /// The monster and the icon. Never carries text (ink on it is 4.4:1).
  final Color lilac;

  /// Piece colour (the gallows beam); brighter in dark to stay apart from
  /// the sunflower post. Never carries text.
  final Color cobalt;

  /// Pure white on the drawing in both themes: shine on the blocks, the
  /// whites of the eyes, the tooth and the belly.
  final Color shine;

  /// Text on [tomato], [sunflower] and [mint], in both themes.
  final Color onPiece;

  /// A key that guessed a letter, and the text on it. In Bloques they are
  /// [sunflower] and [onPiece]; other themes pick their own.
  final Color hit;
  final Color onHit;

  /// Quiet fill for things already used, like a missed key.
  final Color muted;

  /// Keyboard focus ring.
  final Color focusRing;

  /// Validation errors.
  final Color error;

  /// Text on [error].
  final Color onError;

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? ink,
    Color? inkSoft,
    Color? accent,
    Color? onAccent,
    Color? outline,
    Color? shadow,
    Color? tomato,
    Color? sunflower,
    Color? mint,
    Color? lilac,
    Color? cobalt,
    Color? shine,
    Color? onPiece,
    Color? hit,
    Color? onHit,
    Color? muted,
    Color? focusRing,
    Color? error,
    Color? onError,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      ink: ink ?? this.ink,
      inkSoft: inkSoft ?? this.inkSoft,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      outline: outline ?? this.outline,
      shadow: shadow ?? this.shadow,
      tomato: tomato ?? this.tomato,
      sunflower: sunflower ?? this.sunflower,
      mint: mint ?? this.mint,
      lilac: lilac ?? this.lilac,
      cobalt: cobalt ?? this.cobalt,
      shine: shine ?? this.shine,
      onPiece: onPiece ?? this.onPiece,
      hit: hit ?? this.hit,
      onHit: onHit ?? this.onHit,
      muted: muted ?? this.muted,
      focusRing: focusRing ?? this.focusRing,
      error: error ?? this.error,
      onError: onError ?? this.onError,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkSoft: Color.lerp(inkSoft, other.inkSoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      tomato: Color.lerp(tomato, other.tomato, t)!,
      sunflower: Color.lerp(sunflower, other.sunflower, t)!,
      mint: Color.lerp(mint, other.mint, t)!,
      lilac: Color.lerp(lilac, other.lilac, t)!,
      cobalt: Color.lerp(cobalt, other.cobalt, t)!,
      shine: Color.lerp(shine, other.shine, t)!,
      onPiece: Color.lerp(onPiece, other.onPiece, t)!,
      hit: Color.lerp(hit, other.hit, t)!,
      onHit: Color.lerp(onHit, other.onHit, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
    );
  }
}
