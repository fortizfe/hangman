import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/block_choice.dart';
import 'package:hangman/ui/core/widgets/block_panel.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:hangman/ui/core/widgets/theme_panel.dart';
import 'package:hangman/ui/core/widgets/theme_style_pages.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/devices.dart';
import '../../../helpers/safe_area_matchers.dart';
import '../../../helpers/test_app.dart';
import '../../../helpers/themes.dart';

const _otherStyle = AppThemeStyle(
  label: _otherLabel,
  light: AppTheme.light,
  dark: AppTheme.dark,
);

String _otherLabel(AppLocalizations l10n) => 'Otro tema';

/// Plausible names for the themes to come, to fill the list up to [count].
const _futureNames = [
  'Océano',
  'Selva',
  'Dinosaurios',
  'Caramelo',
  'Pizarra',
  'Volcán',
  'Invierno',
  'Robots',
];

List<AppThemeStyle> _styles(int count) => [
  ...AppThemeStyle.all,
  for (final name in _futureNames.take(count - AppThemeStyle.all.length))
    AppThemeStyle(
      label: (_) => name,
      light: AppTheme.light,
      dark: AppTheme.dark,
    ),
];

void main() {
  final opener = FocusNode();

  Widget panelApp(
    ThemeViewModel viewModel, {
    ThemeData? theme,
    TextScaler? textScaler,
    Locale locale = const Locale('es'),
  }) => testApp(
    theme: theme,
    textScaler: textScaler,
    locale: locale,
    Builder(
      builder: (context) => SafeArea(
        child: Align(
          alignment: Alignment.topLeft,
          child: TextButton(
            focusNode: opener,
            onPressed: () => ThemePanel.show(context, viewModel),
            child: const Text('Abrir'),
          ),
        ),
      ),
    ),
  );

  Future<ThemeViewModel> open(
    WidgetTester tester, {
    ThemeViewModel? viewModel,
    ThemeData? theme,
    TextScaler? textScaler,
    Locale locale = const Locale('es'),
  }) async {
    final vm = viewModel ?? ThemeViewModel();
    await tester.pumpWidget(
      panelApp(vm, theme: theme, textScaler: textScaler, locale: locale),
    );
    opener.requestFocus();
    await tester.pump();
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    return vm;
  }

  Finder option(String label) =>
      find.ancestor(of: find.text(label), matching: find.byType(FilledButton));

  AppLocalizations l10nOf(WidgetTester tester) =>
      AppLocalizations.of(tester.element(find.byType(ThemePanel)));

  bool marked(String label) => find
      .descendant(of: option(label), matching: find.byIcon(Icons.check_rounded))
      .evaluate()
      .isNotEmpty;

  testWidgets('opens with Bloques and Auto marked, and a Listo button', (
    tester,
  ) async {
    await open(tester);

    expect(find.byType(ThemePanel), findsOneWidget);
    expect(find.text('Tema'), findsOneWidget);
    expect(find.text('Estilo'), findsWidgets);
    expect(find.text('Modo'), findsWidgets);
    expect(find.text('Bloques'), findsOneWidget);
    expect(marked('Bloques'), isTrue);
    for (final mode in ['Auto', 'Claro', 'Oscuro']) {
      expect(find.text(mode), findsOneWidget);
    }
    expect(marked('Auto'), isTrue);
    expect(marked('Claro'), isFalse);
    expect(find.text('Listo'), findsOneWidget);
  });

  testWidgets('its block is opaque even with a translucent theme', (
    tester,
  ) async {
    await open(tester, theme: AppTheme.glassLight());

    final block = tester.widget<BlockPanel>(find.byType(BlockPanel));
    expect(block.color, AppPalette.glassLight.solidSurface);
  });

  testWidgets('is written in English too', (tester) async {
    await open(tester, locale: const Locale('en'));

    for (final text in ['Theme', 'Style', 'Mode', 'Blocks', 'Light', 'Dark']) {
      expect(find.text(text), findsWidgets, reason: text);
    }
    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('choosing a mode applies it at once and keeps the panel open', (
    tester,
  ) async {
    final vm = await open(tester);

    await tester.tap(find.text('Oscuro'));
    await tester.pumpAndSettle();

    expect(vm.mode, ThemeMode.dark);
    expect(find.byType(ThemePanel), findsOneWidget);
    expect(marked('Oscuro'), isTrue);
    expect(marked('Auto'), isFalse);

    await tester.tap(find.text('Auto'));
    await tester.pumpAndSettle();
    expect(vm.mode, ThemeMode.system);
  });

  testWidgets('another style in the list appears and can be chosen', (
    tester,
  ) async {
    final vm = ThemeViewModel(
      styles: const [AppThemeStyle.blocks, _otherStyle],
    );
    await open(tester, viewModel: vm);

    expect(find.text('Otro tema'), findsOneWidget);
    expect(marked('Bloques'), isTrue);

    await tester.tap(find.text('Otro tema'));
    await tester.pumpAndSettle();

    expect(vm.style, _otherStyle);
    expect(marked('Otro tema'), isTrue);
    expect(marked('Bloques'), isFalse);
  });

  testWidgets('each style shows a sample key painted with its own theme', (
    tester,
  ) async {
    final vm = ThemeViewModel(
      styles: const [AppThemeStyle.blocks, _otherStyle],
    );
    await open(tester, viewModel: vm);

    expect(find.byType(LetterKey), findsNWidgets(2));
  });

  testWidgets('the sample follows the active mode and is decorative', (
    tester,
  ) async {
    await open(tester, theme: AppTheme.dark());

    final samples = find.byType(LetterKey).evaluate().toList();
    // Each sample has the colours of its style; a translucent one shows its
    // key as over its own background, not tinted by the option behind it.
    for (final (i, palette) in [
      AppPalette.dark,
      AppPalette.paperDark,
      AppPalette.glassDark,
      AppPalette.constellationDark,
    ].indexed) {
      final sample = Theme.of(samples[i]).extension<AppPalette>()!;
      expect(sample.ink, palette.ink);
      expect(sample.surface, palette.solidSurface);
    }
    expect(find.bySemanticsLabel('A'), findsNothing);
    final keyButton = find
        .descendant(
          of: find.byType(LetterKey),
          matching: find.byType(FilledButton),
        )
        .first;
    await tester.tap(keyButton, warnIfMissed: false);
    expect(tester.takeException(), isNull);
    expect(find.byType(ThemePanel), findsOneWidget);
  });

  testWidgets('the groups are read as "Estilo" and "Modo"', (tester) async {
    final handle = tester.ensureSemantics();
    await open(tester);

    expect(find.bySemanticsLabel('Estilo'), findsWidgets);
    expect(find.bySemanticsLabel('Modo'), findsWidgets);
    handle.dispose();
  });

  group('closing', () {
    testWidgets('Listo closes it and gives the focus back', (tester) async {
      await open(tester);

      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      expect(find.byType(ThemePanel), findsNothing);
      expect(opener.hasPrimaryFocus, isTrue);
    });

    testWidgets('Esc closes it', (tester) async {
      await open(tester);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      expect(find.byType(ThemePanel), findsNothing);
      expect(opener.hasPrimaryFocus, isTrue);
    });

    testWidgets('tapping outside closes it', (tester) async {
      await open(tester);

      await tester.tapAt(const Offset(790, 590));
      await tester.pumpAndSettle();

      expect(find.byType(ThemePanel), findsNothing);
    });

    testWidgets('what was chosen stays after closing', (tester) async {
      final vm = await open(tester);

      await tester.tap(find.text('Claro'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();

      expect(vm.mode, ThemeMode.light);
    });
  });

  group('keyboard', () {
    testWidgets('Tab reaches every option and Enter picks one', (tester) async {
      final vm = await open(tester);
      final claro = tester.widget<FilledButton>(option('Claro'));

      for (var i = 0; i < 12; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        final focused = FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<FilledButton>();
        if (identical(focused, claro)) {
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump();
          break;
        }
      }

      expect(vm.mode, ThemeMode.light);
    });

    testWidgets('the focus stays inside while it is open', (tester) async {
      await open(tester);

      for (var i = 0; i < 12; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        final focused = FocusManager.instance.primaryFocus!.context!;
        expect(
          focused.findAncestorWidgetOfExactType<ThemePanel>(),
          isNotNull,
          reason: 'Tab $i left the panel',
        );
      }
    });
  });

  group('accessibility', () {
    for (final (name, theme) in [...allThemes]) {
      testWidgets('$name: targets, labels and contrast', (tester) async {
        setWindowSize(tester, const Size(390, 844));
        await open(tester, theme: theme);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }

    testWidgets('the options are at least 48 px', (tester) async {
      await open(tester);

      for (final label in ['Bloques', 'Auto', 'Claro', 'Oscuro', 'Listo']) {
        final size = tester.getSize(option(label));
        expect(size.height, greaterThanOrEqualTo(48), reason: label);
        expect(size.width, greaterThanOrEqualTo(48), reason: label);
      }
    });

    testWidgets('with text at 200% nothing overflows', (tester) async {
      setWindowSize(tester, const Size(390, 844));
      await open(tester, textScaler: const TextScaler.linear(2));

      expect(tester.takeException(), isNull);
      expect(find.text('Listo'), findsOneWidget);
    });

    testWidgets('with reduced motion it closes without animating', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await open(tester);

      await tester.tap(find.text('Listo'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1));

      expect(find.byType(ThemePanel), findsNothing);
    });

    testWidgets('without reduced motion it fades out', (tester) async {
      await open(tester);

      await tester.tap(find.text('Listo'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1));

      expect(find.byType(ThemePanel), findsOneWidget);
    });
  });

  group('pages', () {
    Finder arrow(String tooltip) => find.ancestor(
      of: find.byTooltip(tooltip),
      matching: find.byType(IconButton),
    );
    final previous = arrow('Temas anteriores');
    final next = arrow('Temas siguientes');

    bool enabled(WidgetTester tester, Finder finder) =>
        tester.widget<IconButton>(finder).onPressed != null;

    bool focused(Finder finder) {
      final context = FocusManager.instance.primaryFocus?.context;
      final button = context?.findAncestorWidgetOfExactType<IconButton>();
      return identical(button, finder.evaluate().single.widget);
    }

    Future<void> press(WidgetTester tester, Finder finder) async {
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    testWidgets('four themes need no arrows nor position', (tester) async {
      await open(tester);

      expect(find.byType(ThemeStylePages), findsNothing);
      expect(previous, findsNothing);
      expect(next, findsNothing);
      expect(find.textContaining(' de '), findsNothing);
    });

    testWidgets('five themes make two pages, the last with one', (
      tester,
    ) async {
      await open(tester, viewModel: ThemeViewModel(styles: _styles(5)));

      expect(find.text('1 de 2'), findsOneWidget);
      expect(find.text('Océano'), findsNothing);

      await press(tester, next);

      expect(find.text('2 de 2'), findsOneWidget);
      expect(find.text('Océano'), findsOneWidget);
      expect(find.text('Bloques'), findsNothing);
    });

    testWidgets('opens on the page of the theme in use', (tester) async {
      final styles = _styles(12);
      final vm = ThemeViewModel(styles: styles)..selectStyle(styles[9]);
      await open(tester, viewModel: vm);

      expect(find.text('3 de 3'), findsOneWidget);
      expect(marked(styles[9].label(l10nOf(tester))), isTrue);
    });

    testWidgets('arrows turn the page, not the theme, and stop at the ends', (
      tester,
    ) async {
      final vm = ThemeViewModel(styles: _styles(12));
      await open(tester, viewModel: vm);

      expect(enabled(tester, previous), isFalse);
      expect(enabled(tester, next), isTrue);

      await press(tester, next);
      expect(find.text('2 de 3'), findsOneWidget);
      expect(enabled(tester, previous), isTrue);

      await press(tester, next);
      expect(enabled(tester, next), isFalse);
      expect(vm.style, AppThemeStyle.blocks);

      await press(tester, previous);
      expect(find.text('2 de 3'), findsOneWidget);
    });

    testWidgets('a theme of another page can be picked', (tester) async {
      final vm = ThemeViewModel(styles: _styles(12));
      await open(tester, viewModel: vm);

      await press(tester, next);
      await press(tester, find.text('Selva'));

      expect(vm.style.label(l10nOf(tester)), 'Selva');
      expect(marked('Selva'), isTrue);
      expect(find.text('2 de 3'), findsOneWidget);
    });

    testWidgets('turning the page moves neither the panel nor the arrows', (
      tester,
    ) async {
      setWindowSize(tester, const Size(393, 852));
      await open(tester, viewModel: ThemeViewModel(styles: _styles(5)));
      final panel = tester.getRect(find.byType(BlockPanel));
      final arrowRect = tester.getRect(next);

      await press(tester, next);

      expect(tester.getRect(find.byType(BlockPanel)), panel);
      expect(tester.getRect(next), arrowRect);
    });

    testWidgets('the arrows are at least 48 px', (tester) async {
      await open(tester, viewModel: ThemeViewModel(styles: _styles(12)));

      for (final finder in [previous, next]) {
        final size = tester.getSize(finder);
        expect(size.width, greaterThanOrEqualTo(48));
        expect(size.height, greaterThanOrEqualTo(48));
      }
    });

    testWidgets('Tab never reaches a theme of a hidden page', (tester) async {
      await open(tester, viewModel: ThemeViewModel(styles: _styles(12)));
      final seen = <String>{};

      for (var i = 0; i < 20; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        final button = FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<FilledButton>();
        if (button == null) continue;
        for (final text in tester.widgetList<Text>(
          find.descendant(
            of: find.byWidget(button),
            matching: find.byType(Text),
          ),
        )) {
          seen.add(text.data!);
        }
      }

      expect(seen, containsAll(['Bloques', 'Papel', 'Cristal']));
      expect(seen.intersection(_futureNames.toSet()), isEmpty);
    });

    testWidgets('at an end the focus moves to the other arrow', (tester) async {
      await open(tester, viewModel: ThemeViewModel(styles: _styles(5)));
      Focus.of(tester.element(find.byIcon(Icons.chevron_right_rounded)))
          .requestFocus();
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(focused(previous), isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(focused(next), isTrue);
    });

    testWidgets('the position is announced, in either language', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      for (final (locale, label) in [
        (const Locale('es'), 'Página 1 de 3'),
        (const Locale('en'), 'Page 1 of 3'),
      ]) {
        await tester.pumpWidget(const SizedBox());
        await open(
          tester,
          viewModel: ThemeViewModel(styles: _styles(12)),
          locale: locale,
        );

        expect(
          tester.getSemantics(find.bySemanticsLabel(label)),
          isSemantics(label: label, isLiveRegion: true),
        );
      }
      expect(find.byTooltip('Previous themes'), findsOneWidget);
      expect(find.byTooltip('Next themes'), findsOneWidget);
      handle.dispose();
    });

    for (final (name, theme) in [...allThemes]) {
      testWidgets('$name: arrows pass the guidelines', (tester) async {
        setWindowSize(tester, const Size(390, 844));
        await open(
          tester,
          theme: theme,
          viewModel: ThemeViewModel(styles: _styles(12)),
        );
        await press(tester, next);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }

    for (final (name, size, padding) in supportedDevices) {
      testWidgets('$name: twelve themes fit on every page', (tester) async {
        setPhone(tester, size, padding);
        for (final language in ['es', 'en']) {
          for (final style in AppThemeStyle.all) {
            final vm = ThemeViewModel(styles: _styles(12))..selectStyle(style);
            await tester.pumpWidget(const SizedBox());
            await open(
              tester,
              viewModel: vm,
              theme: style.light(),
              locale: Locale(language),
            );
            for (var page = 0; page < 3; page++) {
              expectNoScroll(tester);
              expectControlsInside(tester, size, padding);
              if (page < 2) {
                await press(tester, find.byIcon(Icons.chevron_right_rounded));
              }
            }
          }
        }
      });
    }

    testWidgets('below the range or at 200% nothing overflows', (tester) async {
      for (final (_, size, padding) in belowRange) {
        setPhone(tester, size, padding);
        await tester.pumpWidget(const SizedBox());
        await open(tester, viewModel: ThemeViewModel(styles: _styles(12)));
        expect(tester.takeException(), isNull);
      }
      setPhone(tester, const Size(390, 844), EdgeInsets.zero);
      await tester.pumpWidget(const SizedBox());
      await open(
        tester,
        viewModel: ThemeViewModel(styles: _styles(12)),
        textScaler: const TextScaler.linear(2),
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('layout', () {
    for (final (name, size, padding) in supportedDevices) {
      testWidgets('$name: the four themes fit whichever is picked', (
        tester,
      ) async {
        setPhone(tester, size, padding);
        for (final language in ['es', 'en']) {
          for (final style in AppThemeStyle.all) {
            final vm = ThemeViewModel()..selectStyle(style);
            await tester.pumpWidget(const SizedBox());
            await open(
              tester,
              viewModel: vm,
              theme: style.light(),
              locale: Locale(language),
            );
            expectNoScroll(tester);
            expectControlsInside(tester, size, padding);
          }
        }
      });
    }

    testWidgets('a phone in portrait stacks the groups without scrolling', (
      tester,
    ) async {
      setWindowSize(tester, const Size(360, 540));
      await open(tester);

      expect(
        tester.getTopLeft(find.byType(BlockChoice<ThemeMode>)).dy,
        greaterThan(
          tester.getBottomLeft(find.byType(BlockChoice<AppThemeStyle>)).dy,
        ),
      );
      expectNoScroll(tester);
      expectControlsInside(tester, const Size(360, 540), EdgeInsets.zero);
    });

    testWidgets('a tall window keeps each title above its options', (
      tester,
    ) async {
      setWindowSize(tester, const Size(820, 1180));
      await open(tester);

      expect(
        tester.getBottomLeft(find.text('Estilo')).dy,
        lessThanOrEqualTo(
          tester.getTopLeft(find.byType(BlockChoice<AppThemeStyle>)).dy,
        ),
      );
      expectNoScroll(tester);
    });

    testWidgets('a phone in landscape puts a title beside options that fit', (
      tester,
    ) async {
      setWindowSize(tester, const Size(640, 320));
      await open(tester);

      // Four styles do not fit beside their title, which goes above them.
      expect(
        tester.getBottomLeft(find.text('Estilo')).dy,
        lessThanOrEqualTo(
          tester.getTopLeft(find.byType(BlockChoice<AppThemeStyle>)).dy,
        ),
      );
      expect(
        tester.getCenter(find.text('Modo')).dy,
        closeTo(tester.getCenter(find.byType(BlockChoice<ThemeMode>)).dy, 1),
      );
      expectNoScroll(tester);
      expectControlsInside(tester, const Size(640, 320), EdgeInsets.zero);
    });
  });
}
