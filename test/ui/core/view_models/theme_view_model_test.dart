import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const other = AppThemeStyle(
    id: 'other',
    label: _otherLabel,
    light: AppTheme.light,
    dark: AppTheme.dark,
  );

  test('starts with the first style and the system mode', () {
    final viewModel = ThemeViewModel();

    expect(viewModel.style, AppThemeStyle.blocks);
    expect(viewModel.mode, ThemeMode.system);
    expect(viewModel.styles, AppThemeStyle.all);
  });

  test('the first of the given styles is the starting one', () {
    final viewModel = ThemeViewModel(
      styles: const [other, AppThemeStyle.blocks],
    );

    expect(viewModel.style, other);
    expect(viewModel.styles, const [other, AppThemeStyle.blocks]);
  });

  test('selectMode sets the mode and notifies listeners', () {
    final viewModel = ThemeViewModel();
    var notifications = 0;
    viewModel.addListener(() => notifications++);

    viewModel.selectMode(ThemeMode.dark);

    expect(viewModel.mode, ThemeMode.dark);
    expect(notifications, 1);
  });

  test('selecting the same mode again does not notify', () {
    final viewModel = ThemeViewModel()..selectMode(ThemeMode.light);
    var notifications = 0;
    viewModel.addListener(() => notifications++);

    viewModel.selectMode(ThemeMode.light);

    expect(notifications, 0);
  });

  test('selectStyle sets the style and notifies listeners', () {
    final viewModel = ThemeViewModel(
      styles: const [AppThemeStyle.blocks, other],
    );
    var notifications = 0;
    viewModel.addListener(() => notifications++);

    viewModel.selectStyle(other);

    expect(viewModel.style, other);
    expect(notifications, 1);
  });

  test('selecting the same style again does not notify', () {
    final viewModel = ThemeViewModel();
    var notifications = 0;
    viewModel.addListener(() => notifications++);

    viewModel.selectStyle(AppThemeStyle.blocks);

    expect(notifications, 0);
  });
}

String _otherLabel(AppLocalizations l10n) => 'Other';
