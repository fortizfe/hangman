/// `createSoundEffectPlayer()` for the platform being built.
library;

export 'create_sound_effect_player_native.dart'
    if (dart.library.js_interop) 'web_audio_sound_effect_player.dart';
