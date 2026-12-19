import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/two_players/widgets/confetti_painter.dart';
import 'package:hangman/ui/two_players/widgets/confetti.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('falls once and stops', (tester) async {
    await tester.pumpWidget(testApp(const Confetti()));
    expect(tester.hasRunningAnimations, isTrue);

    await tester.pump(MotionTokens.celebration);
    await tester.pump(
      const Duration(milliseconds: 16),
    ); // ticker starts a frame late
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('stays still with reduced motion', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: testApp(const Confetti()),
      ),
    );

    expect(tester.hasRunningAnimations, isFalse);
    expect(find.byType(CustomPaint), findsWidgets);
  });

  testWidgets('is decoration: hidden from screen readers', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(testApp(const Confetti()));

    expect(find.byType(ExcludeSemantics), findsWidgets);
    handle.dispose();
  });

  testWidgets('uses the five piece colours', (tester) async {
    await tester.pumpWidget(testApp(const Confetti()));

    final palette = AppTheme.light().extension<AppPalette>()!;
    final painter =
        tester
                .widget<CustomPaint>(
                  find.descendant(
                    of: find.byType(Confetti),
                    matching: find.byType(CustomPaint),
                  ),
                )
                .painter!
            as ConfettiPainter;
    expect(painter.colors, {
      palette.tomato,
      palette.sunflower,
      palette.mint,
      palette.lilac,
      palette.cobalt,
    });
  });
}
