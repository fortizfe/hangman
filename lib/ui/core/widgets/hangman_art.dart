import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/chalk_drawing_palette.dart';
import '../theme/clay_drawing_palette.dart';
import '../theme/constellation_drawing_palette.dart';
import '../theme/glass_drawing_palette.dart';
import '../theme/paper_drawing_palette.dart';
import '../theme/pixel_drawing_palette.dart';
import '../theme/reef_drawing_palette.dart';
import 'block_hangman_painter.dart';
import 'chalk_hangman_painter.dart';
import 'clay_hangman_painter.dart';
import 'constellation_hangman_painter.dart';
import 'glass_hangman_painter.dart';
import 'hangman_mood.dart';
import 'paper_hangman_painter.dart';
import 'piece_arrival.dart';
import 'pixel_hangman_painter.dart';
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
    if (theme.extension<PaperDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationPaper,
        painter: (stage, mood, drop, opacity, drawn) => PaperHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceDrop: drop,
          newPieceOpacity: opacity,
        ),
      );
    }
    if (theme.extension<GlassDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationGlass,
        painter: (stage, mood, drop, opacity, drawn) => GlassHangmanPainter(
          stage: stage,
          mood: mood,
          palette: palette,
          newPieceDrop: drop,
          newPieceOpacity: opacity,
        ),
      );
    }
    if (theme.extension<ConstellationDrawingPalette>() case final palette?) {
      return HangmanArt._(
        description: l10n.hangmanIllustrationConstellation,
        arrival: PieceArrival.lightUp,
        painter: (stage, mood, drop, opacity, drawn) =>
            ConstellationHangmanPainter(
              stage: stage,
              mood: mood,
              palette: palette,
              newPieceDrop: drop,
              newPieceOpacity: opacity,
            ),
      );
    }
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
  /// its place, [opacity] opaque and, where pieces are drawn, [drawn] of it on
  /// the board.
  final CustomPainter Function(
    int stage,
    HangmanMood mood,
    double drop,
    double opacity,
    double drawn,
  )
  painter;
}
