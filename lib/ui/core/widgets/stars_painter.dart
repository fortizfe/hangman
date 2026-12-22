import 'package:material_ui/material_ui.dart';

/// The still stars of the Constelación sky, spread over whatever size there
/// is.
class StarsPainter extends CustomPainter {
  const StarsPainter(this.star);

  final Color star;

  /// Centre and radius on the 393 × 852 home screen of the mockup.
  static const _design = Size(393, 852);
  static const _stars = [
    (311.0, 575.0, 1.6), (147.0, 167.0, 1.6), (12.0, 774.0, 0.9),
    (70.0, 284.0, 2.0), (143.0, 254.0, 1.2), (56.0, 282.0, 0.9),
    (192.0, 274.0, 1.2), (280.0, 246.0, 2.0), (270.0, 326.0, 2.0),
    (298.0, 173.0, 0.9), (376.0, 345.0, 0.9), (62.0, 708.0, 1.6),
    (85.0, 309.0, 2.0), (124.0, 139.0, 1.6), (227.0, 615.0, 2.0),
    (112.0, 781.0, 1.6), (291.0, 816.0, 1.2), (173.0, 713.0, 2.0),
    (151.0, 562.0, 2.0), (151.0, 803.0, 1.6), (328.0, 763.0, 1.6),
    (288.0, 673.0, 1.2), (366.0, 742.0, 1.2), (38.0, 601.0, 2.0),
    (96.0, 737.0, 1.6), (59.0, 177.0, 2.0), (319.0, 633.0, 1.2),
    (26.0, 279.0, 1.2), //
  ];

  /// Where each star goes on a screen of [size].
  Iterable<Offset> centres(Size size) => [
    for (final (x, y, _) in _stars)
      Offset(x / _design.width * size.width, y / _design.height * size.height),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = star;
    for (final (i, centre) in centres(size).indexed) {
      canvas.drawCircle(centre, _stars[i].$3, paint);
    }
  }

  @override
  bool shouldRepaint(StarsPainter oldDelegate) => oldDelegate.star != star;
}
