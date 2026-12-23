import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';
import '../theme/motion_tokens.dart';

/// Makes [child] a toy block: it sits on a solid shadow one block deep and
/// sinks onto it the instant a pointer goes down, shrinking and tilting too if
/// the theme's shape says so (dims instead when the system reduces motion). While keyboard focus is inside, a ring frames the block.
/// The child keeps its own semantics, focus and taps.
class BlockPressable extends StatefulWidget {
  const BlockPressable({
    super.key,
    required this.borderRadius,
    required this.child,
    this.enabled = true,
    this.depth,
  });

  static const shadowKey = ValueKey('block-shadow');
  static const focusRingKey = ValueKey('block-focus-ring');

  /// Corners of [child], repeated by the shadow and, wider, by the ring.
  final BorderRadius borderRadius;
  final Widget child;

  /// A disabled block (a letter already tried) stays up when touched.
  final bool enabled;

  /// How far the block sits above its shadow; the shape's piece depth if null.
  final double? depth;

  @override
  State<BlockPressable> createState() => _BlockPressableState();
}

class _BlockPressableState extends State<BlockPressable> {
  bool _pressed = false;
  bool _focused = false;
  FocusHighlightMode _highlightMode = FocusManager.instance.highlightMode;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addHighlightModeListener(_onHighlightMode);
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(_onHighlightMode);
    super.dispose();
  }

  void _onHighlightMode(FocusHighlightMode mode) =>
      setState(() => _highlightMode = mode);

  void _setPressed(bool value) {
    if (!widget.enabled) value = false;
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final shape = AppShape.of(context);
    final depth = widget.depth ?? shape.pieceDepth;
    final sink = shape.sink(depth);
    final ringInset = -(AppSpacing.focusRingGap + shape.outlineWidth);
    final showRing =
        _focused && _highlightMode == FocusHighlightMode.traditional;

    final block = reduceMotion
        ? AnimatedOpacity(
            opacity: _pressed ? MotionTokens.pressedOpacity : 1,
            duration: MotionTokens.press,
            curve: MotionTokens.pressCurve,
            child: widget.child,
          )
        : AnimatedContainer(
            duration: shape.pressDuration,
            curve: MotionTokens.pressCurve,
            transform: _pressed
                ? (Matrix4.rotationZ(shape.pressedTilt)
                    ..multiply(
                      Matrix4.diagonal3Values(
                        shape.pressedScaleX,
                        shape.pressedScale,
                        1,
                      ),
                    )
                    ..setTranslationRaw(sink.dx, sink.dy, 0))
                : Matrix4.identity(),
            transformAlignment: Alignment.center,
            child: widget.child,
          );

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (focused) => setState(() => _focused = focused),
      child: MouseRegion(
        cursor: widget.enabled ? SystemMouseCursors.click : MouseCursor.defer,
        child: Listener(
          onPointerDown: (_) => _setPressed(true),
          onPointerUp: (_) => _setPressed(false),
          onPointerCancel: (_) => _setPressed(false),
          child: Padding(
            padding: EdgeInsets.only(bottom: depth),
            child: Stack(
              clipBehavior: Clip.none,
              // The child keeps the size its parent asks for (full width).
              fit: StackFit.passthrough,
              children: [
                Positioned(
                  left: sink.dx,
                  right: -sink.dx,
                  top: depth,
                  bottom: -depth,
                  child: DecoratedBox(
                    key: BlockPressable.shadowKey,
                    decoration: shape.decoration(
                      color: palette.shadow,
                      radius: widget.borderRadius,
                    ),
                  ),
                ),
                block,
                if (showRing)
                  Positioned(
                    left: ringInset,
                    right: ringInset - sink.dx,
                    top: ringInset,
                    bottom: ringInset - depth,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        key: BlockPressable.focusRingKey,
                        decoration: shape.decoration(
                          side: BorderSide(
                            color: palette.focusRing,
                            width: shape.focusWidth,
                          ),
                          radius:
                              widget.borderRadius +
                              BorderRadius.circular(-ringInset),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
