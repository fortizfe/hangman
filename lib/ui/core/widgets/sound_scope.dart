import 'package:flutter/widgets.dart';

import '../view_models/sound_view_model.dart';

/// Makes the app's [SoundViewModel] reachable from any screen.
///
/// ponytail: a plain InheritedWidget for one shared object. Ceiling: a third
/// object shared by deep screens; then move to `provider` in `app/`.
class SoundScope extends InheritedWidget {
  const SoundScope({super.key, required this.viewModel, required super.child});

  final SoundViewModel viewModel;

  /// The shared view model. Listen to it to rebuild on mute changes.
  static SoundViewModel of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<SoundScope>();
    assert(scope != null, 'No SoundScope above this widget');
    return scope!.viewModel;
  }

  @override
  bool updateShouldNotify(SoundScope oldWidget) =>
      viewModel != oldWidget.viewModel;
}
