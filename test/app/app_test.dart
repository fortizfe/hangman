import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hangman/ui/core/widgets/clay_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/pixel_landscape_painter.dart';
import 'package:hangman/ui/core/widgets/reef_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/halftone_painter.dart';
import 'package:hangman/ui/core/widgets/jungle_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/polar_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/circus_scenery_painter.dart';
import 'package:hangman/app/app.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/chalkboard_painter.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:hangman/ui/core/widgets/theme_button.dart';
import 'package:hangman/ui/home/widgets/home_screen.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/ui/one_player/widgets/difficulty_screen.dart';
import 'package:hangman/ui/one_player/widgets/game_screen.dart';
import 'package:hangman/ui/two_players/widgets/two_player_screen.dart';
import 'package:hangman/ui/two_players/widgets/two_player_setup_screen.dart';
import 'package:hangman/ui/core/widgets/theme_style_dropdown.dart';
import 'package:material_ui/material_ui.dart';

import '../fakes/fake_word_repository.dart';
import '../helpers/fake_sound_effect_player.dart';
import '../helpers/test_app.dart';

void main() {
  Future<void> pumpApp(
    WidgetTester tester,
    List<Locale> deviceLocales, {
    ThemeViewModel? themeViewModel,
  }) async {
    setWindowSize(tester, const Size(390, 844));
    tester.platformDispatcher.localesTestValue = deviceLocales;
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(
      App(
        localeViewModel: LocaleViewModel(),
        themeViewModel: themeViewModel ?? ThemeViewModel(),
        soundViewModel: SoundViewModel(
          SoundRepository(FakeSoundEffectPlayer()),
        ),
        wordRepository: FakeWordRepository(const [
          Word(text: 'oso', category: 'Animales'),
        ]),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('sound is shared by every screen: muted stays muted', (
    tester,
  ) async {
    await pumpApp(tester, const [Locale('es')]);
    expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);

    await tester.tap(find.byType(SoundToggleButton));
    await tester.pump();
    await tester.tap(find.text('1 jugador'));
    await tester.pumpAndSettle();

    expect(find.byType(DifficultyScreen), findsOneWidget);
    expect(find.byIcon(Icons.volume_off_rounded), findsOneWidget);
  });

  group('theme', () {
    Brightness brightness(WidgetTester tester) =>
        Theme.of(tester.element(find.byType(HomeScreen))).brightness;

    testWidgets(
      'the mode picked overrides the system and lasts across screens',
      (tester) async {
        final themeViewModel = ThemeViewModel();
        await pumpApp(tester, const [
          Locale('es'),
        ], themeViewModel: themeViewModel);
        expect(brightness(tester), Brightness.light);

        themeViewModel.selectMode(ThemeMode.dark);
        await tester.pumpAndSettle();
        expect(brightness(tester), Brightness.dark);

        await tester.tap(find.text('1 jugador'));
        await tester.pumpAndSettle();
        expect(
          Theme.of(tester.element(find.byType(DifficultyScreen))).brightness,
          Brightness.dark,
        );
      },
    );

    testWidgets(
      'picking Pizarra changes the whole app: palette, font, screens',
      (tester) async {
        final themeViewModel = ThemeViewModel();
        await pumpApp(tester, const [
          Locale('es'),
        ], themeViewModel: themeViewModel);
        ThemeData theme(Type screen) =>
            Theme.of(tester.element(find.byType(screen)));
        expect(theme(HomeScreen).extension<AppPalette>(), AppPalette.light);

        themeViewModel.selectStyle(AppThemeStyle.chalk);
        await tester.pumpAndSettle();
        expect(
          theme(HomeScreen).extension<AppPalette>(),
          AppPalette.chalkLight,
        );
        expect(
          theme(HomeScreen).textTheme.bodyLarge!.fontFamily,
          'Playpen Sans',
        );

        await tester.tap(find.text('1 jugador'));
        await tester.pumpAndSettle();
        expect(
          theme(DifficultyScreen).extension<AppPalette>(),
          AppPalette.chalkLight,
        );

        themeViewModel.selectMode(ThemeMode.dark);
        await tester.pumpAndSettle();
        expect(
          theme(DifficultyScreen).extension<AppPalette>(),
          AppPalette.chalkDark,
        );
      },
    );

    testWidgets('picking Pizarra brings its font and the notebook', (
      tester,
    ) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final board = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is ChalkboardPainter,
      );
      expect(board, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pizarra').hitTestable());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.chalkLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Playpen Sans');
      expect(board, findsOneWidget);
    });

    testWidgets('picking Píxel brings its font and the landscape', (
      tester,
    ) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final hills = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is PixelLandscapePainter,
      );
      expect(hills, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Píxel').hitTestable());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.pixelLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Jersey 10');
      expect(hills, findsOneWidget);
    });

    testWidgets('picking Plastilina brings its font and the clay', (
      tester,
    ) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is ClaySceneryPainter,
      );
      expect(scenery, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      final option = find.text('Plastilina').hitTestable();
      await tester.tap(option);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.clayLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Sniglet');
      expect(scenery, findsOneWidget);
    });

    testWidgets('picking Arrecife brings its font and the sea', (tester) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is ReefSceneryPainter,
      );
      expect(scenery, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      final option = find.text('Arrecife').hitTestable();
      await tester.tap(option);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.reefLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Quicksand');
      expect(scenery, findsOneWidget);
    });

    testWidgets('picking Cómic brings its font and the dots', (tester) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is HalftonePainter,
      );
      expect(scenery, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      final option = find.text('Cómic').hitTestable();
      await tester.tap(option);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.comicLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Comic Neue');
      expect(scenery, findsOneWidget);
    });

    testWidgets('picking Selva brings its font and the leaves', (tester) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is JungleSceneryPainter,
      );
      expect(scenery, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      final option = find.text('Selva').hitTestable();
      await tester.tap(option);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.jungleLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Chewy');
      expect(scenery, findsOneWidget);
    });

    testWidgets('picking Polo Norte brings its font and the snow', (
      tester,
    ) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is PolarSceneryPainter,
      );
      expect(scenery, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      final option = find.text('Polo Norte').hitTestable();
      await tester.tap(option);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.polarLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Baloo 2');
      expect(scenery, findsOneWidget);
    });

    testWidgets('picking Circo brings its font and the tent', (tester) async {
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: ThemeViewModel());
      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is CircusSceneryPainter,
      );
      expect(scenery, findsNothing);

      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ThemeStyleDropdown));
      await tester.pumpAndSettle();
      final option = find.text('Circo').hitTestable();
      await tester.tap(option);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(HomeScreen)));
      expect(theme.extension<AppPalette>(), AppPalette.circusLight);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Lilita One');
      expect(scenery, findsOneWidget);
    });

    for (final (from, to) in [
      (AppThemeStyle.blocks, 'Pizarra'),
      (AppThemeStyle.chalk, 'Bloques'),
      (AppThemeStyle.blocks, 'Píxel'),
    ]) {
      testWidgets('keyboard: picking $to gives the focus back to Tema', (
        tester,
      ) async {
        await pumpApp(tester, const [
          Locale('es'),
        ], themeViewModel: ThemeViewModel()..selectStyle(from));
        bool onThemeButton() {
          final focused = FocusManager.instance.primaryFocus?.context;
          return focused != null &&
              focused.findAncestorWidgetOfExactType<ThemeButton>() != null;
        }

        for (var i = 0; i < 10 && !onThemeButton(); i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pump();
        }
        expect(onThemeButton(), isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        await tester.tap(find.byType(ThemeStyleDropdown));
        await tester.pumpAndSettle();
        await tester.tap(find.text(to).hitTestable());
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(onThemeButton(), isTrue);
      });
    }

    testWidgets('Auto follows the system again', (tester) async {
      final themeViewModel = ThemeViewModel()..selectMode(ThemeMode.dark);
      await pumpApp(tester, const [
        Locale('es'),
      ], themeViewModel: themeViewModel);
      expect(brightness(tester), Brightness.dark);

      themeViewModel.selectMode(ThemeMode.system);
      await tester.pumpAndSettle();

      expect(brightness(tester), Brightness.light);
    });
  });

  group('starting language', () {
    testWidgets('Spanish device opens in Spanish', (tester) async {
      await pumpApp(tester, const [Locale('es', 'ES')]);
      expect(find.text('Ahorcado'), findsOneWidget);
    });

    testWidgets('English device opens in English', (tester) async {
      await pumpApp(tester, const [Locale('en', 'GB')]);
      expect(find.text('Hangman'), findsOneWidget);
    });

    testWidgets('unsupported language opens in English', (tester) async {
      await pumpApp(tester, const [Locale('fr', 'FR')]);
      expect(find.text('Hangman'), findsOneWidget);
    });
  });

  group('routes', () {
    testWidgets('1 player opens the difficulty picker and Back returns', (
      tester,
    ) async {
      await pumpApp(tester, const [Locale('es')]);

      await tester.tap(find.text('1 jugador'));
      await tester.pumpAndSettle();
      expect(find.byType(DifficultyScreen), findsOneWidget);

      await tester.tap(find.text('Volver'));
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('2 players opens the setup and Back returns', (tester) async {
      await pumpApp(tester, const [Locale('es')]);

      await tester.tap(find.text('2 jugadores'));
      await tester.pumpAndSettle();
      expect(find.byType(TwoPlayerSetupScreen), findsOneWidget);

      await tester.tap(find.text('Volver'));
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('a difficulty opens its game; Exit goes back to the picker', (
      tester,
    ) async {
      await pumpApp(tester, const [Locale('es')]);
      await tester.tap(find.text('1 jugador'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Fácil'));
      await tester.pumpAndSettle();
      expect(find.byType(GameScreen), findsOneWidget);
      expect(find.text('Pista: Animales'), findsOneWidget);

      await tester.tap(find.text('Salir'));
      await tester.pumpAndSettle();
      expect(find.byType(DifficultyScreen), findsOneWidget);
    });

    testWidgets('Start opens the match with the setup names', (tester) async {
      await pumpApp(tester, const [Locale('es')]);
      await tester.tap(find.text('2 jugadores'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, 'Ana');
      await tester.ensureVisible(find.text('Empezar'));
      await tester.tap(find.text('Empezar'));
      await tester.pumpAndSettle();

      expect(find.byType(TwoPlayerScreen), findsOneWidget);
      expect(find.text('Ana, escribe una palabra secreta'), findsOneWidget);
    });

    testWidgets('the match address without a match (reload) shows home', (
      tester,
    ) async {
      await pumpApp(tester, const [Locale('es')]);

      GoRouter.of(tester.element(find.byType(HomeScreen)))
          .go('/two-players/play');
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('an unknown difficulty shows the home page', (tester) async {
      await pumpApp(tester, const [Locale('es')]);

      GoRouter.of(tester.element(find.byType(HomeScreen)))
          .go('/one-player/impossible');
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('an unknown address shows the home page', (tester) async {
      await pumpApp(tester, const [Locale('es')]);

      GoRouter.of(tester.element(find.byType(HomeScreen))).go('/nope');
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });

  testWidgets('changing language on the home page updates the whole app', (
    tester,
  ) async {
    await pumpApp(tester, const [Locale('es')]);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Hangman'), findsOneWidget);
    expect(find.text('1 player'), findsOneWidget);
  });
}
