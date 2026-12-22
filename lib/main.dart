import 'package:flutter/services.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'data/repositories/sound_repository.dart';
import 'data/repositories/word_repository.dart';
import 'data/services/create_sound_effect_player.dart';
import 'data/services/sound_effect_player.dart';
import 'data/services/word_list_asset.dart';
import 'ui/core/view_models/locale_view_model.dart';
import 'ui/core/view_models/sound_view_model.dart';
import 'ui/core/view_models/theme_view_model.dart';

void main() {
  usePathUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();
  SoundEffectPlayer.configureAudioSession();
  runApp(
    App(
      localeViewModel: LocaleViewModel(),
      themeViewModel: ThemeViewModel(),
      soundViewModel: SoundViewModel(
        SoundRepository(createSoundEffectPlayer()),
      ),
      wordRepository: WordRepository(WordListAsset(rootBundle)),
    ),
  );
}
