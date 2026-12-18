import 'package:flutter/widgets.dart';

/// Language picked by the player for this visit; null follows the device.
class LocaleViewModel extends ChangeNotifier {
  Locale? _override;

  Locale? get override => _override;

  void select(Locale locale) {
    if (locale == _override) return;
    _override = locale;
    notifyListeners();
  }
}
