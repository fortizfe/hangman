import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/ticket_border.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const rect = Rect.fromLTWH(0, 0, 48, 48);
  const side = BorderSide(width: 2);
  const radius = BorderRadius.all(Radius.circular(12));

  test('a notch is punched at the middle of each side', () {
    final path = const TicketBorder(radius: radius).getOuterPath(rect);
    expect(path.contains(const Offset(2, 24)), isFalse);
    expect(path.contains(const Offset(46, 24)), isFalse);
    expect(path.contains(const Offset(8, 24)), isTrue);
    expect(path.contains(const Offset(24, 2)), isTrue);
    // The corners stay round.
    expect(path.contains(const Offset(1, 1)), isFalse);
  });

  test('the outline follows the notches', () {
    const border = TicketBorder(radius: radius, side: side);
    final inner = border.getInnerPath(rect);
    expect(inner.contains(const Offset(6, 24)), isFalse);
    expect(inner.contains(const Offset(8, 24)), isTrue);
    expect(border.dimensions, const EdgeInsets.all(2));

    final canvas = TestRecordingCanvas();
    border.paint(canvas, rect);
    final path =
        canvas.invocations.single.invocation.positionalArguments[0] as Path;
    expect(path.contains(const Offset(6, 24)), isTrue);
    expect(path.contains(const Offset(24, 24)), isFalse);

    final blank = TestRecordingCanvas();
    const TicketBorder(radius: radius).paint(blank, rect);
    expect(blank.invocations, isEmpty);
  });

  test('copies with another side and scales it', () {
    const border = TicketBorder(radius: radius);
    expect(
      border.copyWith(side: side),
      const TicketBorder(radius: radius, side: side),
    );
    expect(border.copyWith(), border);
    final scaled =
        const TicketBorder(radius: radius, side: side).scale(2) as TicketBorder;
    expect(scaled.side.width, 4);
    expect(scaled.radius, radius * 2);
  });
}
