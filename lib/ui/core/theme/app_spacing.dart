/// 4-pt spacing scale, corner radii and block measures of the Bloques theme.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double radiusControl = 14;
  static const double radiusButton = 20;

  /// Buttons are big, friendly blocks for small fingers.
  static const double buttonHeight = 64;

  /// Width of the contour around blocks, fields and chips.
  static const double outlineWidth = 3;

  /// How far a block sits above its solid shadow, and how far it sinks when
  /// pressed.
  static const double blockDepth = 6;

  /// Gap between a control and its keyboard focus ring.
  static const double focusRingGap = 3;

  /// Width below which screens use their compact layout.
  static const double compactBreakpoint = 600;

  /// Window height below which wide layouts tighten up (phone in landscape).
  static const double shortHeight = 500;

  /// Usable height (inside the safe area) below which narrow layouts tighten
  /// up: phones in the browser and phones shorter than an iPhone 16.
  static const double tallHeight = 740;

  /// The game drawing never gets shorter than this: below it, the column
  /// scrolls instead.
  static const double minDrawingHeight = 112;

  /// Beside the board (a phone in landscape) the drawing may get a bit
  /// smaller: at 640×320 the scoreboard cards leave it 100 px.
  static const double minSideDrawingHeight = 96;

  /// Maximum width of the expanded home content.
  static const double maxContentWidth = 960;
}
