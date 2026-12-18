import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'ui/core/view_models/locale_view_model.dart';

void main() {
  usePathUrlStrategy();
  runApp(App(localeViewModel: LocaleViewModel()));
}
