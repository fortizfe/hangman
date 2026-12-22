import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/stepped_border.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const rect = Rect.fromLTWH(0, 0, 40, 30);
  const side = BorderSide(width: 4);

  test('each corner loses a square notch, 3 px without an outline', () {
    final path = const SteppedBorder().getOuterPath(rect);
    for (final (x, y) in [(1.0, 1.0), (39.0, 1.0), (1.0, 29.0), (39.0, 29.0)]) {
      expect(path.contains(Offset(x, y)), isFalse, reason: '$x, $y');
    }
    expect(path.contains(const Offset(4, 1)), isTrue);
    expect(path.contains(const Offset(1, 4)), isTrue);
  });

  test('the notch is as wide as the outline, and so is the inner edge', () {
    const border = SteppedBorder(side: side);
    final outer = border.getOuterPath(rect);
    expect(outer.contains(const Offset(3, 3)), isFalse);
    expect(outer.contains(const Offset(5, 1)), isTrue);
    final inner = border.getInnerPath(rect);
    expect(inner.contains(const Offset(6, 6)), isFalse);
    expect(inner.contains(const Offset(9, 5)), isTrue);
    expect(border.dimensions, const EdgeInsets.all(4));
  });

  test('only the outline is painted over the fill', () {
    final canvas = TestRecordingCanvas();
    const SteppedBorder(side: side).paint(canvas, rect);
    final path = canvas.invocations.single.invocation.positionalArguments[0];
    expect((path as Path).contains(const Offset(2, 15)), isTrue);
    expect(path.contains(const Offset(20, 15)), isFalse);

    final blank = TestRecordingCanvas();
    const SteppedBorder().paint(blank, rect);
    expect(blank.invocations, isEmpty);
  });

  test('copies with another side and scales it', () {
    const border = SteppedBorder();
    expect(border.copyWith(side: side), const SteppedBorder(side: side));
    expect(border.copyWith(), border);
    expect(
      (const SteppedBorder(side: side).scale(2) as SteppedBorder).side.width,
      8,
    );
  });
}
