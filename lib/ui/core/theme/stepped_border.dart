import 'package:material_ui/material_ui.dart';

/// A rectangle with a square notch cut from each corner, as wide as its
/// outline: the pixel-art version of a rounded corner.
class SteppedBorder extends OutlinedBorder {
  const SteppedBorder({super.side});

  /// Notch of a piece drawn without an outline, such as its shadow.
  static const double _defaultNotch = 3;

  double get _notch =>
      side.style == BorderStyle.none ? _defaultNotch : side.width;

  Path _path(Rect r) {
    final n = _notch;
    return Path()..addPolygon([
      Offset(r.left + n, r.top),
      Offset(r.right - n, r.top),
      Offset(r.right - n, r.top + n),
      Offset(r.right, r.top + n),
      Offset(r.right, r.bottom - n),
      Offset(r.right - n, r.bottom - n),
      Offset(r.right - n, r.bottom),
      Offset(r.left + n, r.bottom),
      Offset(r.left + n, r.bottom - n),
      Offset(r.left, r.bottom - n),
      Offset(r.left, r.top + n),
      Offset(r.left + n, r.top + n),
    ], true);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect.deflate(side.strokeInset));

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;
    canvas.drawPath(
      _path(rect)
        ..fillType = PathFillType.evenOdd
        ..addPath(getInnerPath(rect), Offset.zero),
      Paint()
        ..color = side.color
        ..isAntiAlias = false,
    );
  }

  @override
  SteppedBorder copyWith({BorderSide? side}) =>
      SteppedBorder(side: side ?? this.side);

  @override
  ShapeBorder scale(double t) => SteppedBorder(side: side.scale(t));

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) => a is SteppedBorder
      ? SteppedBorder(side: BorderSide.lerp(a.side, side, t))
      : super.lerpFrom(a, t);

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) => b is SteppedBorder
      ? SteppedBorder(side: BorderSide.lerp(side, b.side, t))
      : super.lerpTo(b, t);

  @override
  bool operator ==(Object other) =>
      other is SteppedBorder && other.side == side;

  @override
  int get hashCode => side.hashCode;
}
