import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/widgets/misses_left.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  const palette = AppPalette.light;

  Finder dots({required bool full}) => find.byWidgetPredicate(
    (w) =>
        w is DecoratedBox &&
        w.decoration is BoxDecoration &&
        (w.decoration as BoxDecoration).shape == BoxShape.circle &&
        ((w.decoration as BoxDecoration).color == palette.tomato) == full,
  );

  Widget misses(int remaining, int total, {double width = 393}) => testApp(
    Center(
      child: SizedBox(
        width: width,
        child: MissesLeft(remaining: remaining, total: total),
      ),
    ),
  );

  testWidgets('the text says how many are left; one dot per miss allowed', (
    tester,
  ) async {
    await tester.pumpWidget(misses(7, 10));

    expect(find.text('Te quedan 7 fallos'), findsOneWidget);
    expect(dots(full: true), findsNWidgets(7));
    expect(dots(full: false), findsNWidgets(3));
  });

  testWidgets('used dots are outlined, so the shape tells, not the colour', (
    tester,
  ) async {
    await tester.pumpWidget(misses(1, 8));

    for (final dot in [dots(full: true).first, dots(full: false).first]) {
      final decoration =
          tester.widget<DecoratedBox>(dot).decoration as BoxDecoration;
      expect(decoration.border!.top.color, palette.outline);
    }
  });

  testWidgets('screen readers hear the text only', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(misses(7, 10));
    expect(find.bySemanticsLabel('Te quedan 7 fallos'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(MissesLeft)).childrenCount,
      lessThanOrEqualTo(1),
    );
    handle.dispose();
  });

  testWidgets('12 dots and the text fit an iPhone, and wrap at 200 %', (
    tester,
  ) async {
    await tester.pumpWidget(misses(12, 12, width: 369));
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(
      testApp(
        textScaler: const TextScaler.linear(2),
        const Center(
          child: SizedBox(
            width: 369,
            child: MissesLeft(remaining: 12, total: 12),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('the count uses tabular figures', (tester) async {
    await tester.pumpWidget(misses(7, 10));
    final text = tester.widget<Text>(find.text('Te quedan 7 fallos'));
    expect(
      text.style!.fontFeatures,
      contains(const FontFeature.tabularFigures()),
    );
  });

  testWidgets('stacked: the dots above the text, under 48 px, as narrow as '
      'the dots', (tester) async {
    await tester.pumpWidget(
      testApp(
        const Center(
          child: MissesLeft(remaining: 12, total: 12, stacked: true),
        ),
      ),
    );

    final text = tester.getRect(find.text('Te quedan 12 fallos'));
    final dot = tester.getRect(dots(full: true).first);
    expect(dot.bottom, lessThanOrEqualTo(text.top));
    final size = tester.getSize(find.byType(MissesLeft));
    expect(size.height, lessThan(48));
    expect(size.width, lessThan(200));
  });
}
