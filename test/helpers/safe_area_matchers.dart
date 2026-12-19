import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Every control on screen (buttons, pickers, fields) lies outside the system
/// UI, i.e. inside the window of [size] minus [padding].
void expectControlsInside(WidgetTester tester, Size size, EdgeInsets padding) {
  final safe = padding.deflateRect(Offset.zero & size);
  final controls = find.byWidgetPredicate(
    (widget) =>
        widget is ButtonStyleButton ||
        widget is IconButton ||
        widget is SegmentedButton ||
        widget is TextField,
  );
  expect(controls, findsWidgets);
  for (final element in controls.evaluate()) {
    final rect = tester.getRect(find.byWidget(element.widget));
    expect(
      rect.left >= safe.left &&
          rect.top >= safe.top &&
          rect.right <= safe.right &&
          rect.bottom <= safe.bottom,
      isTrue,
      reason: '${element.widget.runtimeType} at $rect is outside $safe',
    );
  }
}

/// Nothing in the screen scrolls: everything fits in the window.
void expectNoScroll(WidgetTester tester) {
  for (final state in tester.stateList<ScrollableState>(
    find.byType(Scrollable),
  )) {
    expect(state.position.maxScrollExtent, 0);
  }
}
