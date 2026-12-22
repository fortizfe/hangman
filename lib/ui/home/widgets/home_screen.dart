import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/view_models/locale_view_model.dart';
import '../../core/view_models/theme_view_model.dart';
import '../../core/widgets/screen_scaffold.dart';
import 'home_compact_layout.dart';
import 'home_expanded_layout.dart';

/// Home page: picks the compact or expanded layout by window width.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.localeViewModel,
    required this.themeViewModel,
    required this.onOnePlayer,
    required this.onTwoPlayers,
  });

  final LocaleViewModel localeViewModel;
  final ThemeViewModel themeViewModel;
  final VoidCallback onOnePlayer;
  final VoidCallback onTwoPlayers;

  @override
  Widget build(BuildContext context) {
    final isCompact =
        MediaQuery.sizeOf(context).width < AppSpacing.compactBreakpoint;
    return ScreenScaffold(
      body: SafeArea(
        child: isCompact
            ? HomeCompactLayout(
                localeViewModel: localeViewModel,
                themeViewModel: themeViewModel,
                onOnePlayer: onOnePlayer,
                onTwoPlayers: onTwoPlayers,
              )
            : HomeExpandedLayout(
                localeViewModel: localeViewModel,
                themeViewModel: themeViewModel,
                onOnePlayer: onOnePlayer,
                onTwoPlayers: onTwoPlayers,
              ),
      ),
    );
  }
}
