import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// Layout of the steps without a board (write, hand-off, winner): the top
/// bar, then a centred column that scrolls when the text grows.
class CenteredPhase extends StatelessWidget {
  const CenteredPhase({super.key, this.topBar, required this.children});

  static const double _maxWidth = 480;

  final Widget? topBar;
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
                    constraints: const BoxConstraints(maxWidth: _maxWidth),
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
