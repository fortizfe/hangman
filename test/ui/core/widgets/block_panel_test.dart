import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/widgets/block_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/shape_theme.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets('a still piece: fill, 3 px outline and a solid shadow below', (
    tester,
  ) async {
    final palette = AppTheme.light().extension<AppPalette>()!;
    await tester.pumpWidget(
      testApp(
        Center(
          child: BlockPanel(
            color: palette.lilac,
            child: const SizedBox(width: 80, height: 40),
          ),
        ),
      ),
    );

    final decoration =
        tester
                .widget<DecoratedBox>(
                  find.descendant(
                    of: find.byType(BlockPanel),
                    matching: find.byType(DecoratedBox),
                  ),
                )
                .decoration
            as BoxDecoration;
    expect(decoration.color, palette.lilac);
    expect(
      decoration.border,
      Border.all(color: palette.outline, width: AppSpacing.outlineWidth),
    );
    expect(decoration.boxShadow, [
      BoxShadow(
        color: palette.shadow,
        offset: const Offset(0, AppSpacing.blockDepth),
      ),
    ]);
    // The shadow gets its own room so nothing below covers it.
    expect(tester.getSize(find.byType(BlockPanel)).height, greaterThan(40));
  });

  testWidgets('with another shape: 2 px outline and a shadow of 3', (
    tester,
  ) async {
    final palette = AppTheme.light().extension<AppPalette>()!;
    await tester.pumpWidget(
      testApp(
        theme: themeWith(otherShape),
        Center(
          child: BlockPanel(
            color: palette.lilac,
            child: const SizedBox(width: 80, height: 40),
          ),
        ),
      ),
    );

    final decoration =
        tester
                .widget<DecoratedBox>(
                  find.descendant(
                    of: find.byType(BlockPanel),
                    matching: find.byType(DecoratedBox),
                  ),
                )
                .decoration
            as BoxDecoration;
    expect(decoration.border, Border.all(color: palette.outline, width: 2));
    expect(decoration.boxShadow, [
      BoxShadow(color: palette.shadow, offset: const Offset(0, 3)),
    ]);
  });

  testWidgets('a slanted shape casts the shadow down and to the right', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        theme: themeWith(otherShape.copyWith(pieceDepth: 4, slant: 0.5)),
        const Center(
          child: BlockPanel(color: Color(0xFFFFFFFF), child: Text('Pieza')),
        ),
      ),
    );

    final decoration =
        tester
                .widget<DecoratedBox>(
                  find.descendant(
                    of: find.byType(BlockPanel),
                    matching: find.byType(DecoratedBox),
                  ),
                )
                .decoration
            as BoxDecoration;
    expect(decoration.boxShadow!.single.offset, const Offset(2, 4));
  });
}
