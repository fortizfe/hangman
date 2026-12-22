import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Colours of the Pizarra drawing and of its notebook or chalkboard. They are
/// art, not interface roles, so only the Pizarra theme carries them.
@immutable
class ChalkDrawingPalette extends ThemeExtension<ChalkDrawingPalette> {
  const ChalkDrawingPalette({
    required this.line,
    required this.yellow,
    required this.red,
    required this.blue,
    required this.doodle,
    required this.grain,
    required this.grid,
    required this.smudge,
    required this.doodleOpacity,
  });

  /// A squared notebook drawn on with felt-tip pens.
  static const light = ChalkDrawingPalette(
    line: Color(0xFF26304A),
    yellow: Color(0xFFC27A00),
    red: Color(0xFFD93A32),
    blue: Color(0xFF2450C8),
    doodle: Color(0xFF2450C8),
    grain: Color(0x00000000),
    grid: Color(0xFFD3E3F6),
    smudge: Color(0x00000000),
    doodleOpacity: 0.18,
  );

  /// A green chalkboard.
  static const dark = ChalkDrawingPalette(
    line: Color(0xFFFAFBF4),
    yellow: Color(0xFFFFE98A),
    red: Color(0xFFFFA9B8),
    blue: Color(0xFFA8D8FF),
    doodle: Color(0xFFFAFBF4),
    grain: Color(0xFF234A3E),
    grid: Color(0x00000000),
    smudge: Color(0x07FFFFFF),
    doodleOpacity: 0.15,
  );

  /// The gallows and the child's lines.
  final Color line;

  /// The rope, the hair and the sun.
  final Color yellow;

  /// The shirt, the cheeks and the heart.
  final Color red;

  /// The trousers.
  final Color blue;

  /// The cloud and the star of the background.
  final Color doodle;

  /// Specks that break a chalk stroke; transparent for a felt-tip pen.
  final Color grain;

  /// The squares of the notebook.
  final Color grid;

  /// The faint rubbed-out chalk on the board.
  final Color smudge;

  /// How visible the doodles of the background are; text must read on them.
  final double doodleOpacity;

  @override
  ChalkDrawingPalette copyWith({
    Color? line,
    Color? yellow,
    Color? red,
    Color? blue,
    Color? doodle,
    Color? grain,
    Color? grid,
    Color? smudge,
    double? doodleOpacity,
  }) {
    return ChalkDrawingPalette(
      line: line ?? this.line,
      yellow: yellow ?? this.yellow,
      red: red ?? this.red,
      blue: blue ?? this.blue,
      doodle: doodle ?? this.doodle,
      grain: grain ?? this.grain,
      grid: grid ?? this.grid,
      smudge: smudge ?? this.smudge,
      doodleOpacity: doodleOpacity ?? this.doodleOpacity,
    );
  }

  @override
  ChalkDrawingPalette lerp(ChalkDrawingPalette? other, double t) {
    if (other == null) return this;
    return ChalkDrawingPalette(
      line: Color.lerp(line, other.line, t)!,
      yellow: Color.lerp(yellow, other.yellow, t)!,
      red: Color.lerp(red, other.red, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      doodle: Color.lerp(doodle, other.doodle, t)!,
      grain: Color.lerp(grain, other.grain, t)!,
      grid: Color.lerp(grid, other.grid, t)!,
      smudge: Color.lerp(smudge, other.smudge, t)!,
      doodleOpacity: lerpDouble(doodleOpacity, other.doodleOpacity, t)!,
    );
  }
}
