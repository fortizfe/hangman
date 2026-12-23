import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/two_player_match.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/constellation_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/constellation_hangman_painter.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/glass_hangman_painter.dart';
import 'package:hangman/ui/core/theme/paper_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/paper_hangman_painter.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/hangman_drawing.dart';
import 'package:hangman/ui/core/widgets/block_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/chalk_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/clay_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/pixel_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/reef_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';

import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  testWidgets('draws the complete figure by default with a description', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      testApp(const HangmanDrawing(semanticLabel: 'Ahorcado sonriente')),
    );

    final paint = tester.widget<CustomPaint>(
      find.descendant(
        of: find.byType(HangmanDrawing),
        matching: find.byType(CustomPaint),
      ),
    );
    expect(
      (paint.painter! as BlockHangmanPainter).stage,
      StagedHangmanPainter.stages,
    );
    expect(find.bySemanticsLabel('Ahorcado sonriente'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('without a label it describes the character of the theme', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(testApp(const HangmanDrawing()));

    expect(
      find.bySemanticsLabel(
        'Un monstruito lila con cuernos y sonriente, junto a una horca de '
        'bloques de colores',
      ),
      findsOneWidget,
    );
    handle.dispose();
  });

  group('with the Papel theme', () {
    testWidgets('draws the paper figure, not the blocks', (tester) async {
      await tester.pumpWidget(
        testApp(const HangmanDrawing(stage: 5), theme: AppTheme.paperLight()),
      );

      final painters = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((p) => p.painter);
      expect(painters.whereType<PaperHangmanPainter>(), hasLength(1));
      expect(painters.whereType<BlockHangmanPainter>(), isEmpty);
    });

    testWidgets('the dark paper figure takes the dark colours', (tester) async {
      await tester.pumpWidget(
        testApp(const HangmanDrawing(stage: 5), theme: AppTheme.paperDark()),
      );

      final painter = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((p) => p.painter)
          .whereType<PaperHangmanPainter>()
          .single;
      expect(painter.palette, PaperDrawingPalette.dark);
    });

    testWidgets('describes the child, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testApp(const HangmanDrawing(), theme: AppTheme.paperLight()),
      );
      expect(
        find.bySemanticsLabel(
          'Un niño sonriente, junto a una horca de tiras de papel sobre la '
          'hierba',
        ),
        findsOneWidget,
      );

      await tester.pumpWidget(
        testApp(
          const HangmanDrawing(),
          theme: AppTheme.paperLight(),
          locale: const Locale('en'),
        ),
      );
      expect(
        find.bySemanticsLabel(
          'A smiling child, next to a gallows made of paper strips on the '
          'grass',
        ),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('a given label still wins over the description', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testApp(
          const HangmanDrawing(semanticLabel: 'Fallo 3 de 12'),
          theme: AppTheme.paperLight(),
        ),
      );

      expect(find.bySemanticsLabel('Fallo 3 de 12'), findsOneWidget);
      handle.dispose();
    });
  });

  group('with the Cristal theme', () {
    testWidgets('draws the rounded-line figure in the theme colours', (
      tester,
    ) async {
      await tester.pumpWidget(
        testApp(const HangmanDrawing(stage: 5), theme: AppTheme.glassDark()),
      );

      final painters = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((p) => p.painter);
      expect(
        painters.whereType<GlassHangmanPainter>().single.palette,
        GlassDrawingPalette.dark,
      );
      expect(painters.whereType<BlockHangmanPainter>(), isEmpty);
      expect(painters.whereType<PaperHangmanPainter>(), isEmpty);
    });

    testWidgets('describes the character, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testApp(const HangmanDrawing(), theme: AppTheme.glassLight()),
      );
      expect(
        find.bySemanticsLabel(
          'Un personaje sonriente de cuerpo azul, junto a una horca de trazo '
          'redondeado',
        ),
        findsOneWidget,
      );

      await tester.pumpWidget(
        testApp(
          const HangmanDrawing(),
          theme: AppTheme.glassLight(),
          locale: const Locale('en'),
        ),
      );
      expect(
        find.bySemanticsLabel(
          'A smiling character with a blue body, next to a gallows drawn with '
          'rounded lines',
        ),
        findsOneWidget,
      );
      handle.dispose();
    });
  });

  group('with the Constelación theme', () {
    Widget drawing(int stage) => testApp(
      HangmanDrawing(stage: stage),
      theme: AppTheme.constellationDark(),
    );

    ConstellationHangmanPainter painter(WidgetTester tester) => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<ConstellationHangmanPainter>()
        .single;

    testWidgets('draws the figure made of stars', (tester) async {
      await tester.pumpWidget(drawing(5));

      expect(painter(tester).palette, ConstellationDrawingPalette.dark);
    });

    testWidgets('a miss lights the new piece up where it is', (tester) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump();
      expect(painter(tester).newPieceOpacity, lessThan(0.1));

      await tester.pump(MotionTokens.fade ~/ 2);
      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, closeTo(0.5, 0.1));

      await tester.pumpAndSettle();
      expect(painter(tester).newPieceOpacity, 1);
    });

    testWidgets('describes the character, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      for (final (language, description) in [
        (
          'es',
          'Un personaje sonriente hecho de estrellas, junto a una horca '
              'dibujada como una constelación',
        ),
        (
          'en',
          'A smiling character made of stars, next to a gallows drawn as a '
              'constellation',
        ),
      ]) {
        await tester.pumpWidget(
          testApp(
            const HangmanDrawing(),
            theme: AppTheme.constellationLight(),
            locale: Locale(language),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.bySemanticsLabel(description), findsOneWidget);
      }
      handle.dispose();
    });
  });

  group('with the Pizarra theme', () {
    Widget drawing(int stage, {bool reduceMotion = false}) {
      final app = testApp(
        HangmanDrawing(stage: stage),
        theme: AppTheme.chalkLight(),
      );
      return reduceMotion
          ? MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: app,
            )
          : app;
    }

    ChalkHangmanPainter painter(WidgetTester tester) => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<ChalkHangmanPainter>()
        .single;

    testWidgets('a miss draws the new piece where it is', (tester) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump();
      expect(painter(tester).newPieceDrawn, lessThan(0.1));

      await tester.pump(MotionTokens.draw ~/ 2);
      expect(painter(tester).newPieceDrawn, inExclusiveRange(0.2, 0.9));
      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, 1);

      await tester.pumpAndSettle();
      expect(painter(tester).newPieceDrawn, 1);
    });

    testWidgets('with reduced motion the piece is there at once', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3, reduceMotion: true));
      await tester.pumpWidget(drawing(4, reduceMotion: true));
      await tester.pump();

      expect(painter(tester).newPieceDrawn, 1);
      expect(painter(tester).newPieceOpacity, 1);
    });

    testWidgets('describes the child, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      for (final (language, description) in [
        ('es', 'Un niño sonriente dibujado a mano, junto a una horca a trazos'),
        ('en', 'A smiling hand-drawn child, next to a sketched gallows'),
      ]) {
        await tester.pumpWidget(
          testApp(
            const HangmanDrawing(),
            theme: AppTheme.chalkLight(),
            locale: Locale(language),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.bySemanticsLabel(description), findsOneWidget);
      }
      handle.dispose();
    });
  });

  group('with the Píxel theme', () {
    Widget drawing(int stage, {bool reduceMotion = false, String? language}) {
      final app = testApp(
        HangmanDrawing(stage: stage),
        theme: AppTheme.pixelLight(),
        locale: Locale(language ?? 'es'),
      );
      return reduceMotion
          ? MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: app,
            )
          : app;
    }

    PixelHangmanPainter painter(WidgetTester tester) => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<PixelHangmanPainter>()
        .single;

    testWidgets('a miss brings the new piece down in four steps', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump();

      final drops = <double>[painter(tester).newPieceDrop];
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 10));
        final drop = painter(tester).newPieceDrop;
        if (drop != drops.last) drops.add(drop);
      }

      expect(drops, [20, 15, 10, 5, 0]);
    });

    testWidgets('with reduced motion the piece is there at once', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3, reduceMotion: true));
      await tester.pumpWidget(drawing(4, reduceMotion: true));
      await tester.pump();

      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, 1);
    });

    testWidgets('describes the robot, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      for (final (language, description) in [
        (
          'es',
          'Un robot sonriente hecho de píxeles, junto a una horca de bloques',
        ),
        ('en', 'A smiling pixel robot, next to a gallows made of blocks'),
      ]) {
        await tester.pumpWidget(drawing(12, language: language));
        await tester.pumpAndSettle();
        expect(find.bySemanticsLabel(description), findsOneWidget);
      }
      handle.dispose();
    });
  });

  group('with the Plastilina theme', () {
    Widget drawing(int stage, {bool reduceMotion = false, String? language}) {
      final app = testApp(
        HangmanDrawing(stage: stage),
        theme: AppTheme.clayLight(),
        locale: Locale(language ?? 'es'),
      );
      return reduceMotion
          ? MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: app,
            )
          : app;
    }

    ClayHangmanPainter painter(WidgetTester tester) => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<ClayHangmanPainter>()
        .single;

    testWidgets('a miss drops the new piece, which bounces into place', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump();
      expect(
        painter(tester).newPieceDrop,
        closeTo(ClayHangmanPainter.fallDistance, 0.5),
      );

      var lowest = 0.0;
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 10));
        final drop = painter(tester).newPieceDrop;
        if (drop < lowest) lowest = drop;
      }
      expect(lowest, lessThan(0));

      await tester.pumpAndSettle();
      expect(painter(tester).newPieceDrop, closeTo(0, 0.1));
    });

    testWidgets('with reduced motion the piece is there at once', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3, reduceMotion: true));
      await tester.pumpWidget(drawing(4, reduceMotion: true));
      await tester.pump();

      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, 1);
    });

    testWidgets('describes the bear, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      for (final (language, description) in [
        (
          'es',
          'Un osito sonriente de plastilina naranja, junto a una horca de '
              'churros de colores',
        ),
        (
          'en',
          'A smiling orange clay bear, next to a gallows made of colourful '
              'clay rolls',
        ),
      ]) {
        await tester.pumpWidget(drawing(12, language: language));
        await tester.pumpAndSettle();
        expect(find.bySemanticsLabel(description), findsOneWidget);
      }
      handle.dispose();
    });
  });

  group('with the Arrecife theme', () {
    Widget drawing(int stage, {bool reduceMotion = false, String? language}) {
      final app = testApp(
        HangmanDrawing(stage: stage),
        theme: AppTheme.reefLight(),
        locale: Locale(language ?? 'es'),
      );
      return reduceMotion
          ? MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: app,
            )
          : app;
    }

    ReefHangmanPainter painter(WidgetTester tester) => tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<ReefHangmanPainter>()
        .single;

    testWidgets('a miss floats the new piece up while it appears', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump();
      expect(
        painter(tester).newPieceDrop,
        closeTo(-ReefHangmanPainter.riseDistance, 0.5),
      );
      expect(painter(tester).newPieceOpacity, closeTo(0, 0.05));

      await tester.pump(const Duration(milliseconds: 100));
      expect(
        painter(tester).newPieceDrop,
        inExclusiveRange(-ReefHangmanPainter.riseDistance, 0),
      );
      expect(painter(tester).newPieceOpacity, inExclusiveRange(0, 1));

      await tester.pumpAndSettle();
      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, 1);
    });

    testWidgets('with reduced motion the piece is there at once', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3, reduceMotion: true));
      await tester.pumpWidget(drawing(4, reduceMotion: true));
      await tester.pump();

      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, 1);
    });

    testWidgets('describes the diver, in both languages', (tester) async {
      final handle = tester.ensureSemantics();
      for (final (language, description) in [
        (
          'es',
          'Un buzo sonriente colgado de su manguera de aire, junto a una '
              'horca de coral',
        ),
        (
          'en',
          'A smiling diver hanging from their air hose, next to a coral '
              'gallows',
        ),
      ]) {
        await tester.pumpWidget(drawing(12, language: language));
        await tester.pumpAndSettle();
        expect(find.bySemanticsLabel(description), findsOneWidget);
      }
      handle.dispose();
    });
  });

  test('the last allowed miss completes the drawing; every miss draws', () {
    expect(StagedHangmanPainter.stages, 12);
    // Every mode's misses: one player per difficulty, and two players.
    for (final maxMisses in [
      for (final difficulty in Difficulty.values) difficulty.maxMisses,
      TwoPlayerMatch.maxMisses,
    ]) {
      final stages = [
        for (var misses = 0; misses <= maxMisses; misses++)
          StagedHangmanPainter.stageFor(misses: misses, maxMisses: maxMisses),
      ];
      expect(stages.first, 0, reason: '$maxMisses misses');
      expect(stages.last, 12, reason: '$maxMisses misses');
      expect(stages.toSet().length, maxMisses + 1, reason: 'every miss draws');
      expect(stages, orderedEquals([...stages]..sort()));
    }
  });

  test('repaints when the stage changes', () {
    const palette = AppPalette.light;
    final a = BlockHangmanPainter(stage: 3, palette: palette);
    expect(
      a.shouldRepaint(BlockHangmanPainter(stage: 3, palette: palette)),
      isFalse,
    );
    expect(
      a.shouldRepaint(BlockHangmanPainter(stage: 4, palette: palette)),
      isTrue,
    );
  });

  test('rejects stages outside 0-12', () {
    expect(
      () => BlockHangmanPainter(stage: 13, palette: AppPalette.light),
      throwsAssertionError,
    );
  });

  test('repaints when the mood changes', () {
    const palette = AppPalette.light;
    expect(
      BlockHangmanPainter(stage: 12, palette: palette).shouldRepaint(
        BlockHangmanPainter(
          stage: 12,
          palette: palette,
          mood: HangmanMood.sleepy,
        ),
      ),
      isTrue,
    );
  });

  testWidgets('passes stage and mood to the painter', (tester) async {
    await tester.pumpWidget(
      testApp(
        const HangmanDrawing(
          semanticLabel: 'x',
          stage: 4,
          mood: HangmanMood.sleepy,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final painter = tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<BlockHangmanPainter>()
        .single;
    expect((painter.stage, painter.mood), (4, HangmanMood.sleepy));
  });

  test('paints every stage and mood in both themes', () {
    for (final palette in [AppPalette.light, AppPalette.dark]) {
      for (final mood in HangmanMood.values) {
        for (var stage = 0; stage <= StagedHangmanPainter.stages; stage++) {
          final recorder = ui.PictureRecorder();
          BlockHangmanPainter(
            stage: stage,
            palette: palette,
            mood: mood,
          ).paint(ui.Canvas(recorder), const Size(300, 360));
          recorder.endRecording().dispose();
        }
      }
    }
  });

  test('repaints when the palette changes (light ↔ dark)', () {
    expect(
      BlockHangmanPainter(
        stage: 5,
        palette: AppPalette.light,
      ).shouldRepaint(BlockHangmanPainter(stage: 5, palette: AppPalette.dark)),
      isTrue,
    );
  });

  group('a new piece snapping into place', () {
    Widget drawing(int stage, {bool reduceMotion = false, HangmanMood? mood}) {
      final app = testApp(
        SizedBox(
          width: 200,
          height: 240,
          child: HangmanDrawing(
            semanticLabel: 'Dibujo',
            stage: stage,
            mood: mood ?? HangmanMood.happy,
          ),
        ),
      );
      return reduceMotion
          ? MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: app,
            )
          : app;
    }

    BlockHangmanPainter painter(WidgetTester tester) =>
        tester
                .widget<CustomPaint>(
                  find.descendant(
                    of: find.byType(HangmanDrawing),
                    matching: find.byType(CustomPaint),
                  ),
                )
                .painter!
            as BlockHangmanPainter;

    void expectAtRest(WidgetTester tester) {
      expect(painter(tester).newPieceDrop, closeTo(0, 0.01));
      expect(painter(tester).newPieceOpacity, 1);
    }

    testWidgets('a drawing that appears already drawn does not animate', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(4));
      expectAtRest(tester);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('a miss drops the new piece, which bounces and settles', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump();
      expect(painter(tester).stage, 4);
      expect(
        painter(tester).newPieceDrop,
        closeTo(StagedHangmanPainter.dropDistance, 0.5),
      );
      expect(painter(tester).newPieceOpacity, 1);

      final drops = <double>[];
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        drops.add(painter(tester).newPieceDrop);
      }
      // It goes a little past its place (the bounce) and comes back.
      expect(drops.reduce((a, b) => a < b ? a : b), lessThan(-0.1));
      await tester.pumpAndSettle();
      expectAtRest(tester);
    });

    testWidgets('with reduced motion the new piece only fades in', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(3, reduceMotion: true));
      await tester.pumpWidget(drawing(4, reduceMotion: true));
      await tester.pump();
      expect(painter(tester).newPieceOpacity, lessThan(0.1));

      await tester.pump(MotionTokens.fade ~/ 2);
      expect(painter(tester).newPieceDrop, 0);
      expect(painter(tester).newPieceOpacity, closeTo(0.5, 0.1));

      await tester.pumpAndSettle();
      expectAtRest(tester);
    });

    testWidgets('two quick misses both end up in place', (tester) async {
      await tester.pumpWidget(drawing(3));
      await tester.pumpWidget(drawing(4));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpWidget(drawing(5));
      await tester.pumpAndSettle();

      expect(painter(tester).stage, 5);
      expectAtRest(tester);
    });

    testWidgets('a new word (fewer pieces) shows at once', (tester) async {
      await tester.pumpWidget(drawing(7));
      await tester.pumpWidget(drawing(0));
      await tester.pump();
      expect(painter(tester).stage, 0);
      expectAtRest(tester);
      await tester.pump(const Duration(milliseconds: 100));
      expectAtRest(tester);
    });

    testWidgets('the end of the game changes the face without moving pieces', (
      tester,
    ) async {
      await tester.pumpWidget(drawing(12));
      await tester.pumpWidget(drawing(12, mood: HangmanMood.sleepy));
      await tester.pump();
      expect(painter(tester).mood, HangmanMood.sleepy);
      expectAtRest(tester);
    });
  });

  test('repaints while the new piece moves or fades', () {
    const palette = AppPalette.light;
    final rest = BlockHangmanPainter(stage: 4, palette: palette);
    expect(
      rest.shouldRepaint(
        BlockHangmanPainter(stage: 4, palette: palette, newPieceDrop: 3),
      ),
      isTrue,
    );
    expect(
      rest.shouldRepaint(
        BlockHangmanPainter(stage: 4, palette: palette, newPieceOpacity: .5),
      ),
      isTrue,
    );
  });

  test('rejects an opacity outside 0-1', () {
    expect(
      () => BlockHangmanPainter(
        stage: 4,
        palette: AppPalette.light,
        newPieceOpacity: 1.5,
      ),
      throwsAssertionError,
    );
  });
}
