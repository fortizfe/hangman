import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/chalk_drawing_palette.dart';
import '../theme/circus_drawing_palette.dart';
import '../theme/clay_drawing_palette.dart';
import '../theme/comic_drawing_palette.dart';
import '../theme/jungle_drawing_palette.dart';
import '../theme/pixel_drawing_palette.dart';
import '../theme/polar_drawing_palette.dart';
import '../theme/reef_drawing_palette.dart';
import 'block_hangman_painter.dart';
import 'chalk_hangman_painter.dart';
import 'circus_hangman_painter.dart';
import 'clay_hangman_painter.dart';
import 'comic_hangman_painter.dart';
import 'hangman_mood.dart';
import 'jungle_hangman_painter.dart';
import 'piece_arrival.dart';
import 'pixel_hangman_painter.dart';
import 'polar_hangman_painter.dart';
import 'reef_hangman_painter.dart';

/// What a theme decides about its hangman drawing, all in one place: what
/// screen readers hear, who paints it and how a new piece arrives.
class HangmanArt {
  const HangmanArt._({
    required this.description,
    required this.painter,
    this.arrival = PieceArrival.drop,
  });

  /// The art of [theme], told apart by the drawing colours it carries.
  factory HangmanArt.of(ThemeData theme, AppLocalizations l10n) {
    if (theme.extension<ChalkDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationChalk,
        arrival: PieceArrival.draw,
        painter: (stage, mood, drop, opacity, drawn) => ChalkHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceDrawn: drawn,
        ),
      );
    }
    if (theme.extension<PixelDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationPixel,
        arrival: PieceArrival.hop,
        painter: (stage, mood, drop, opacity, drawn) => PixelHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceDrop: drop,
        ),
      );
    }
    if (theme.extension<ClayDrawingPalette>() != null) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationClay,
        arrival: PieceArrival.plop,
        painter: (stage, mood, drop, opacity, drawn) =>
            ClayHangmanPainter(stage: stage, mood: mood, newPieceDrop: drop),
      );
    }
    if (theme.extension<ReefDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationReef,
        arrival: PieceArrival.floatUp,
        painter: (stage, mood, drop, opacity, drawn) => ReefHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceDrop: drop,
          newPieceOpacity: opacity,
        ),
      );
    }
    if (theme.extension<ComicDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationComic,
        arrival: PieceArrival.burst,
        painter: (stage, mood, drop, opacity, drawn) => ComicHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceGrown: drawn,
        ),
      );
    }
    if (theme.extension<JungleDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationJungle,
        arrival: PieceArrival.swing,
        painter: (stage, mood, drop, opacity, drawn) => JungleHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceSwung: drawn,
        ),
      );
    }
    if (theme.extension<PolarDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationPolar,
        arrival: PieceArrival.roll,
        painter: (stage, mood, drop, opacity, drawn) => PolarHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceRolled: drawn,
          newPieceOpacity: opacity,
        ),
      );
    }
    if (theme.extension<CircusDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationCircus,
        arrival: PieceArrival.inflate,
        painter: (stage, mood, drop, opacity, drawn) => CircusHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceInflated: drawn,
          newPieceOpacity: opacity,
        ),
      );
    }
    final palette = theme.extension<AppPalette>()!;
    return HangmanArt._(
      description: l10n.hangmanIllustration,
      painter: (stage, mood, drop, opacity, drawn) => BlockHangmanPainter(
        stage: stage,
        mood: mood,
        palette: palette,
        newPieceDrop: drop,
        newPieceOpacity: opacity,
      ),
    );
  }

  final String description;

  final PieceArrival arrival;

  /// The painter for [stage] pieces, the newest one [drop] design units above
  /// its place, [opacity] opaque and, where pieces are drawn or grow, [drawn] of
  /// it on the board, of its size, of its swing, of its roll or of its inflation.
  final CustomPainter Function(
    int stage,
    HangmanMood mood,
    double drop,
    double opacity,
    double drawn,
  )
  painter;
}
