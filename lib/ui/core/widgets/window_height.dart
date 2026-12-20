import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Whether the window is short for its layout, so screens tighten margins
/// and gaps to fit: a narrow window (a phone in portrait) whose usable height
/// (without the system UI) is below [AppSpacing.tallHeight], or any window
/// below [AppSpacing.shortHeight] (a phone in landscape). Tablets never are.
///
/// Call it outside the screen's `SafeArea`, which takes the system UI out of
/// the `MediaQuery`. Inside it, use the layout constraints instead, as
/// `GameCompactLayout` does.
bool isTightWindow(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final usable = size.height - MediaQuery.paddingOf(context).vertical;
  final narrow = size.width < AppSpacing.compactBreakpoint;
  return (narrow && usable < AppSpacing.tallHeight) ||
      size.height < AppSpacing.shortHeight;
}
