import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';

void main() {
  test('starts without an override so the device locale applies', () {
    expect(LocaleViewModel().override, isNull);
  });

  test('select sets the override and notifies listeners', () {
    final viewModel = LocaleViewModel();
    var notifications = 0;
    viewModel.addListener(() => notifications++);

    viewModel.select(const Locale('en'));

    expect(viewModel.override, const Locale('en'));
    expect(notifications, 1);
  });

  test('selecting the same locale again does not notify', () {
    final viewModel = LocaleViewModel()..select(const Locale('es'));
    var notifications = 0;
    viewModel.addListener(() => notifications++);

    viewModel.select(const Locale('es'));

    expect(notifications, 0);
  });
}
