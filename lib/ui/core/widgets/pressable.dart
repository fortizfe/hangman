import 'package:material_ui/material_ui.dart';

import '../theme/motion_tokens.dart';

/// Gives instant pointer-down feedback: a small shrink, or a dim when the
/// system asks for reduced motion. The child keeps its own semantics and taps.
class Pressable extends StatefulWidget {
  const Pressable({super.key, required this.child});

  final Widget child;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final feedback = reduceMotion
        ? AnimatedOpacity(
            opacity: _pressed ? MotionTokens.pressedOpacity : 1,
            duration: MotionTokens.press,
            curve: MotionTokens.pressCurve,
            child: widget.child,
          )
        : AnimatedScale(
            scale: _pressed ? MotionTokens.pressedScale : 1,
            duration: MotionTokens.press,
            curve: MotionTokens.pressCurve,
            child: widget.child,
          );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Listener(
        onPointerDown: (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: feedback,
      ),
    );
  }
}
