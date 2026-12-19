import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// Layout of the steps without a board (write, hand-off, winner): the top
/// bar, then a centred column that scrolls when the text grows.
class CenteredPhase extends StatelessWidget {
  const CenteredPhase({
    super.key,
    this.topBar,
    required this.children,
    this.maxWidth = defaultMaxWidth,
  });

  static const double defaultMaxWidth = 480;

  final Widget? topBar;

  /// Wider for the steps that spread out in a wide, short window.
  final double maxWidth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ?topBar,
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: children,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
