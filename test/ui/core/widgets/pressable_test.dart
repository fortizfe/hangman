import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/core/widgets/pressable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  Widget pressable() => testApp(
    const Center(
      child: Pressable(
        child: ColoredBox(
          color: Color(0xFF000000),
          child: SizedBox(width: 100, height: 100),
        ),
      ),
    ),
  );

  testWidgets('shrinks on pointer down and recovers on release', (
    tester,
  ) async {
    await tester.pumpWidget(pressable());
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(Pressable)),
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
      MotionTokens.pressedScale,
    );

    await gesture.up();
    await tester.pumpAndSettle();
    expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
  });

  testWidgets('with reduced motion it dims instead of scaling', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: pressable(),
      ),
    );
    await tester.startGesture(tester.getCenter(find.byType(Pressable)));
    await tester.pumpAndSettle();

    expect(find.byType(AnimatedScale), findsNothing);
    expect(
      tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity,
      MotionTokens.pressedOpacity,
    );
  });
}
