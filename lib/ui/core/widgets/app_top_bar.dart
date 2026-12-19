import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'sound_toggle_button.dart';

/// Top bar of every screen: an optional [leading] control on the left, then
/// [actions] and the sound button, always on the right. Wraps onto a second
/// line when the text is large.
class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key, this.leading, this.actions = const []});

  final Widget? leading;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final trailing = Wrap(
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.s,
      children: [...actions, const SoundToggleButton()],
    );
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: leading == null
            ? WrapAlignment.end
            : WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.m,
        children: [?leading, trailing],
      ),
    );
  }
}
