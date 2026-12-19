import 'package:material_ui/material_ui.dart';

import 'render_fill_column.dart';

/// A column whose child at [fillIndex] takes the room the others leave in
/// [height], down to [minFillHeight]: see [RenderFillColumn]. Unlike an
/// `Expanded` in a `Column`, it measures instead of overflowing, so it can sit
/// in a scroll view and only scroll when the content truly doesn't fit.
class FillColumn extends MultiChildRenderObjectWidget {
  const FillColumn({
    super.key,
    required this.fillIndex,
    required this.minFillHeight,
    required this.height,
    required super.children,
  });

  final int fillIndex;
  final double minFillHeight;
  final double height;

  @override
  RenderFillColumn createRenderObject(BuildContext context) =>
      RenderFillColumn(fillIndex, minFillHeight, height);

  @override
  void updateRenderObject(BuildContext context, RenderFillColumn renderObject) {
    renderObject
      ..fillIndex = fillIndex
      ..minFillHeight = minFillHeight
      ..height = height;
  }
}
