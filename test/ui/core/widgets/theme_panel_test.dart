import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations.dart';
import 'package:hangman/l10n/generated/app_localizations_es.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/block_choice.dart';
import 'package:hangman/ui/core/widgets/block_panel.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:hangman/ui/core/widgets/theme_panel.dart';
import 'package:hangman/ui/core/widgets/theme_style_dropdown.dart';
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

/// The four themes and eight plausible ones to come.
final _twelveStyles = [
  ...AppThemeStyle.all,
  for (final name in const [
    'Océano',
    'Selva',
    'Dinosaurios',
    'Caramelo',
    'Pizarra',
    'Volcán',
    'Invierno',
    'Robots',
  ])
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

  final dropdown = find.byType(DropdownButton<AppThemeStyle>);

  /// Whether the closed list shows [label] as the theme in use.
  bool shown(String label) => find
      .descendant(of: dropdown, matching: find.text(label))
      .hitTestable()
      .evaluate()
      .isNotEmpty;

  Future<void> unfold(WidgetTester tester) async {
    await tester.tap(dropdown);
    await tester.pumpAndSettle();
  }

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
    expect(shown('Bloques'), isTrue);
    expect(find.text('Papel').hitTestable(), findsNothing);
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
    await unfold(tester);

    await tester.tap(find.text('Otro tema').hitTestable());
    await tester.pumpAndSettle();

    expect(vm.style, _otherStyle);
    expect(shown('Otro tema'), isTrue);
    expect(find.byType(ThemePanel), findsOneWidget);
  });

  testWidgets('the open list marks the theme in use', (tester) async {
    await open(tester);
    await unfold(tester);

    Finder row(String label) => find.ancestor(
      of: find.text(label).hitTestable(),
      matching: find.byType(Row),
    );
    final check = find.byIcon(Icons.check_rounded);

    expect(
      find.descendant(of: row('Bloques').first, matching: check),
      findsOneWidget,
    );
    expect(
      find.descendant(of: row('Papel').first, matching: check),
      findsNothing,
    );
  });

  testWidgets('screen readers hear which theme is in use in the open list', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await open(tester);
    await unfold(tester);

    expect(
      tester.getSemantics(find.text('Bloques').hitTestable()),
      isSemantics(label: 'Bloques', isSelected: true),
    );
    expect(
      tester.getSemantics(find.text('Papel').hitTestable()),
      isSemantics(label: 'Papel', isSelected: false),
    );
    handle.dispose();
  });

  for (final size in const [Size(360, 540), Size(800, 600)]) {
    testWidgets('$size: at 200% text no theme name breaks in two', (
      tester,
    ) async {
      setWindowSize(tester, size);
      await open(
        tester,
        viewModel: ThemeViewModel()..selectStyle(AppThemeStyle.constellation),
        theme: AppTheme.constellationLight(),
        textScaler: const TextScaler.linear(2),
      );

      void expectOneLine() {
        final name = find.text('Constelación').hitTestable();
        final paragraph = tester.renderObject<RenderParagraph>(
          find.descendant(of: name, matching: find.byType(RichText)),
        );
        expect(
          paragraph
              .getBoxesForSelection(
                const TextSelection(baseOffset: 0, extentOffset: 12),
              )
              .map((box) => box.top)
              .toSet(),
          hasLength(1),
        );
        expect(tester.takeException(), isNull);
      }

      expectOneLine();
      await tester.ensureVisible(dropdown);
      await unfold(tester);
      expectOneLine();
    });
  }

  testWidgets('each theme has a sample key painted with its own theme, '
      'in the active mode and decorative', (tester) async {
    await open(tester, theme: AppTheme.dark());
    await unfold(tester);

    final samples = find.byType(LetterKey).hitTestable(at: Alignment.center);
    expect(samples, findsNothing, reason: 'a tap goes through to the option');
    final palettes = [
      for (final element in find.byType(LetterKey).evaluate())
        Theme.of(element).extension<AppPalette>()!,
    ];
    for (final expected in [
      AppPalette.dark,
      AppPalette.paperDark,
      AppPalette.glassDark,
      AppPalette.constellationDark,
    ]) {
      expect(
        palettes.any(
          (p) => p.ink == expected.ink && p.surface == expected.solidSurface,
        ),
        isTrue,
      );
    }
    expect(find.bySemanticsLabel('A'), findsNothing);
  });

  testWidgets('twelve themes: the list scrolls, the panel does not', (
    tester,
  ) async {
    setWindowSize(tester, const Size(640, 320));
    final vm = ThemeViewModel(styles: _twelveStyles);
    await open(tester, viewModel: vm);
    expectNoScroll(tester);

    await unfold(tester);
    await tester.scrollUntilVisible(
      find.text('Robots').hitTestable(),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Robots').hitTestable());
    await tester.pumpAndSettle();

    expect(vm.style.label(AppLocalizationsEs()), 'Robots');
    expect(shown('Robots'), isTrue);
  });

  testWidgets('the list opens with the theme in use in sight', (tester) async {
    setWindowSize(tester, const Size(360, 540));
    final vm = ThemeViewModel(styles: _twelveStyles)
      ..selectStyle(_twelveStyles.last);
    await open(tester, viewModel: vm);

    await unfold(tester);

    expect(find.text('Robots').hitTestable(), findsWidgets);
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

  testWidgets('the list opens, moves and picks without a pointer', (
    tester,
  ) async {
    final vm = await open(tester);
    for (var i = 0; i < 12; i++) {
      final context = FocusManager.instance.primaryFocus?.context;
      if (context?.findAncestorWidgetOfExactType<ThemeStyleDropdown>() !=
          null) {
        break;
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(vm.style.label(AppLocalizationsEs()), 'Papel');
    expect(find.byType(ThemePanel), findsOneWidget);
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

        await unfold(tester);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }

    testWidgets('the options are at least 48 px', (tester) async {
      await open(tester);

      expect(tester.getSize(dropdown).height, greaterThanOrEqualTo(48));
      for (final label in ['Auto', 'Claro', 'Oscuro', 'Listo']) {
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
        greaterThan(tester.getBottomLeft(find.byType(ThemeStyleDropdown)).dy),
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
          tester.getTopLeft(find.byType(ThemeStyleDropdown)).dy,
        ),
      );
      expectNoScroll(tester);
    });

    testWidgets('a phone in landscape puts a title beside options that fit', (
      tester,
    ) async {
      setWindowSize(tester, const Size(640, 320));
      await open(tester);

      expect(
        tester.getCenter(find.text('Estilo')).dy,
        closeTo(tester.getCenter(find.byType(ThemeStyleDropdown)).dy, 1),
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
