import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/one_player/widgets/hint_chip.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('the hint sits on paper with a hairline, not on a colour', (
    tester,
  ) async {
    await tester.pumpWidget(testApp(const HintChip(category: 'Animales')));

    expect(find.text('Pista: Animales'), findsOneWidget);
    final box = tester.widget<Container>(
      find.ancestor(
        of: find.text('Pista: Animales'),
        matching: find.byType(Container),
      ),
    );
    final decoration = box.decoration! as BoxDecoration;
    const palette = AppPalette.light;
    expect(decoration.color, palette.surface);
    expect(
      decoration.border,
      Border.all(color: palette.outline, width: AppSpacing.outlineWidth),
    );
  });

  testWidgets('dark theme: the hint text is the ink, readable on paper', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        Theme(
          data: AppTheme.dark(),
          child: const HintChip(category: 'Animales'),
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('Pista: Animales'));
    expect(text.style!.color, AppPalette.dark.ink);
  });
}
