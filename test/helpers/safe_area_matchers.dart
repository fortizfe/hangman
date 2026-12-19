import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Nothing usable sits under the system UI: inside the window of [size] minus
/// [padding] lie every scrolling area and every control (button, picker,
/// field) that is not inside one. A scrolling area clips its own controls.
void expectControlsInside(WidgetTester tester, Size size, EdgeInsets padding) {
  final safe = padding.deflateRect(Offset.zero & size);
  void expectInside(Finder finder, String what) {
    final rect = tester.getRect(finder);
    expect(
      rect.left >= safe.left &&
          rect.top >= safe.top &&
          rect.right <= safe.right &&
          rect.bottom <= safe.bottom,
      isTrue,
      reason: '$what at $rect is outside $safe',
    );
  }

  final scrollables = find.byType(Scrollable);
  for (final element in scrollables.evaluate()) {
    expectInside(find.byElementPredicate((e) => e == element), 'Scrollable');
  }
  final controls = find.byWidgetPredicate(
    (widget) =>
        widget is ButtonStyleButton ||
        widget is IconButton ||
        widget is SegmentedButton ||
        widget is TextField,
  );
  expect(controls, findsWidgets);
  for (final element in controls.evaluate()) {
    var scrolled = false;
    element.visitAncestorElements((ancestor) {
      scrolled = ancestor.widget is Scrollable;
      return !scrolled;
    });
    if (!scrolled) {
      expectInside(
        find.byElementPredicate((e) => e == element),
        '${element.widget.runtimeType}',
      );
    }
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
