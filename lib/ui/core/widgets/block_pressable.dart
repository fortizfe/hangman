import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/motion_tokens.dart';

/// Makes [child] a toy block: it sits on a solid shadow one block deep and
/// sinks onto it the instant a pointer goes down (dims instead when the system
/// reduces motion). While keyboard focus is inside, a ring frames the block.
/// The child keeps its own semantics, focus and taps.
class BlockPressable extends StatefulWidget {
  const BlockPressable({
    super.key,
    required this.borderRadius,
    required this.child,
    this.enabled = true,
  });

  static const shadowKey = ValueKey('block-shadow');
  static const focusRingKey = ValueKey('block-focus-ring');

  /// Corners of [child], repeated by the shadow and, wider, by the ring.
  final BorderRadius borderRadius;
  final Widget child;

  /// A disabled block (a letter already tried) stays up when touched.
  final bool enabled;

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
    const depth = AppSpacing.blockDepth;
    const ringInset = -(AppSpacing.focusRingGap + AppSpacing.outlineWidth);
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
            duration: MotionTokens.press,
            curve: MotionTokens.pressCurve,
            transform: Matrix4.translationValues(0, _pressed ? depth : 0, 0),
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
            padding: const EdgeInsets.only(bottom: depth),
            child: Stack(
              clipBehavior: Clip.none,
              // The child keeps the size its parent asks for (full width).
              fit: StackFit.passthrough,
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: depth,
                  bottom: -depth,
                  child: DecoratedBox(
                    key: BlockPressable.shadowKey,
                    decoration: BoxDecoration(
                      color: palette.shadow,
                      borderRadius: widget.borderRadius,
                    ),
                  ),
                ),
                block,
                if (showRing)
                  Positioned(
                    left: ringInset,
                    right: ringInset,
                    top: ringInset,
                    bottom: ringInset - depth,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        key: BlockPressable.focusRingKey,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: palette.focusRing,
                            width: AppSpacing.outlineWidth,
                          ),
                          borderRadius:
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
