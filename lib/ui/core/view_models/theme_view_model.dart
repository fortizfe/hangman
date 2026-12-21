import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../theme/app_theme_style.dart';

/// Theme and light/dark mode picked by the player for this visit. Starts with
/// the first of [styles] and the system mode; nothing is stored.
class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel({this.styles = AppThemeStyle.all}) : _style = styles.first;

  /// The themes the player can choose from.
  final List<AppThemeStyle> styles;

  AppThemeStyle _style;
  ThemeMode _mode = ThemeMode.system;

  AppThemeStyle get style => _style;
  ThemeMode get mode => _mode;

  void selectStyle(AppThemeStyle style) {
    if (style == _style) return;
    _style = style;
    notifyListeners();
  }

  void selectMode(ThemeMode mode) {
    if (mode == _mode) return;
    _mode = mode;
    notifyListeners();
  }
}
