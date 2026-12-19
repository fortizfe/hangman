import 'package:flutter/foundation.dart';

import '../../../data/repositories/sound_repository.dart';
import '../../../domain/models/sound_effect.dart';

/// Sound on or off for this visit, shared by every screen.
class SoundViewModel extends ChangeNotifier {
  SoundViewModel(this._repository);

  final SoundRepository _repository;

  bool get muted => _repository.muted;

  void toggle() {
    _repository.muted = !_repository.muted;
    notifyListeners();
  }

  Future<void> play(SoundEffect effect) => _repository.play(effect);
}
