import 'package:material_ui/material_ui.dart';

/// A rounded rectangle punched like a ticket: a half-circle notch at the middle
/// of each side, which the outline follows.
class TicketBorder extends OutlinedBorder {
  const TicketBorder({required this.radius, super.side});

  /// Radius of each notch.
  static const double notch = 5;

  final BorderRadius radius;

  Path _path(Rect r, double inset) {
    final holes = Path();
    for (final centre in [r.centerLeft, r.centerRight]) {
      holes.addOval(Rect.fromCircle(center: centre, radius: notch + inset));
    }
    return Path.combine(
      PathOperation.difference,
      Path()..addRRect(radius.toRRect(r).deflate(inset)),
      holes,
    );
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect, 0);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect, side.strokeInset);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        getOuterPath(rect),
        getInnerPath(rect),
      ),
      Paint()..color = side.color,
    );
  }

  @override
  TicketBorder copyWith({BorderSide? side}) =>
      TicketBorder(radius: radius, side: side ?? this.side);

  @override
  ShapeBorder scale(double t) =>
      TicketBorder(radius: radius * t, side: side.scale(t));

  @override
  bool operator ==(Object other) =>
      other is TicketBorder && other.radius == radius && other.side == side;

  @override
  int get hashCode => Object.hash(radius, side);
}
