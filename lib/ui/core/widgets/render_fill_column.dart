import 'dart:math' as math;

import 'package:flutter/rendering.dart';

/// Lays its children out top to bottom at full width. Every child takes its
/// own height except the one at [fillIndex], which gets what is left of
/// [height] — never less than [minFillHeight]. So the column fills [height]
/// exactly when everything fits, and grows taller (to scroll) when it doesn't.
class RenderFillColumn extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, MultiChildLayoutParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, MultiChildLayoutParentData> {
  /// Positional, in this order: fill index, minimum fill height, height.
  RenderFillColumn(this._fillIndex, this._minFillHeight, this._height);

  int get fillIndex => _fillIndex;
  int _fillIndex;
  set fillIndex(int value) {
    if (value == _fillIndex) return;
    _fillIndex = value;
    markNeedsLayout();
  }

  double get minFillHeight => _minFillHeight;
  double _minFillHeight;
  set minFillHeight(double value) {
    if (value == _minFillHeight) return;
    _minFillHeight = value;
    markNeedsLayout();
  }

  double get height => _height;
  double _height;
  set height(double value) {
    if (value == _height) return;
    _height = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! MultiChildLayoutParentData) {
      child.parentData = MultiChildLayoutParentData();
    }
  }

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    final children = getChildrenAsList();
    var rest = 0.0;
    for (var i = 0; i < children.length; i++) {
      if (i == fillIndex) continue;
      children[i].layout(
        BoxConstraints.tightFor(width: width),
        parentUsesSize: true,
      );
      rest += children[i].size.height;
    }
    final fillHeight = math.max(minFillHeight, height - rest);
    if (fillIndex < children.length) {
      children[fillIndex].layout(
        BoxConstraints.tightFor(width: width, height: fillHeight),
        parentUsesSize: true,
      );
    }
    var y = 0.0;
    for (final child in children) {
      (child.parentData! as MultiChildLayoutParentData).offset = Offset(0, y);
      y += child.size.height;
    }
    size = constraints.constrain(Size(width, y));
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
