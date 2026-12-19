# Plan 004 — Efectos de sonido con botón de silencio

## Estructura

```
tool/generate_sounds.dart        (nuevo) genera assets/sounds/*.wav (síntesis de senos + envolvente, sin dependencias)
assets/sounds/                   (nuevo) hit.wav, miss.wav, win.wav, lose.wav, celebration.wav + LICENSE.md (CC0, obra propia)
pubspec.yaml                     (cambia) audioplayers ^6.8.1; assets/sounds/
lib/
  domain/models/sound_effect.dart        (nuevo) enum SoundEffect { hit, miss, win, lose, celebration }
  data/services/sound_effect_player.dart (nuevo) envuelve audioplayers: un AudioPlayer por efecto
                                         (AssetSource('sounds/<name>.wav'), ReleaseMode.stop), stop+play al repetir,
                                         contexto de audio «ambient» en iOS/Android. Cualquier error → debugPrint y nada más.
  data/repositories/sound_repository.dart (nuevo) fuente de verdad del sonido en la visita: `muted` y play(effect),
                                         que no hace nada si está silenciado.
  ui/core/
    view_models/sound_view_model.dart    (nuevo) ChangeNotifier: muted, toggle(), play(effect) → repositorio
    widgets/sound_scope.dart             (nuevo) InheritedWidget con el SoundViewModel; SoundScope.of(context) (sin dependencia:
                                         quien deba repintarse escucha el ViewModel con ListenableBuilder)
    widgets/sound_toggle_button.dart     (nuevo) IconButton 48×48, icono + tooltip + Semantics (estado y acción)
    widgets/app_top_bar.dart             (renombra game_top_bar.dart) leading opcional (Volver/Salir), estado opcional
                                         (fallos) y SIEMPRE el SoundToggleButton a la derecha
    widgets/hangman_round_view.dart      (cambia) tras cada intento: Hit → hit, Miss → miss; al terminar → win/lose,
                                         o lo que devuelva `endSound` (2 jugadores: celebration si hay ganador)
  ui/home, one_player/difficulty_screen, two_players/* (cambian) usan AppTopBar (la portada pone el botón junto al idioma;
                                         MatchOverView gana una barra superior solo con el botón)
  app/app.dart, main.dart               (cambian) SoundViewModel(SoundRepository(SoundEffectPlayer())) creado en main;
                                         `App` envuelve el MaterialApp.router en SoundScope (todas las rutas y diálogos)
  l10n/app_es.arb, app_en.arb            (cambian) soundOn, soundOff, mute, unmute
README.md                                (cambia) sonidos: origen, licencia, cómo regenerarlos
```

## Decisiones
- **Paquete `audioplayers` 6.8.1**: es el más simple para efectos cortos de assets y funciona en web, Android e iOS (además de escritorio). `just_audio` está pensado para listas y streaming, y `flutter_soloud` trae un motor nativo (FFI/wasm) excesivo para cinco efectos. Las dependencias que arrastra (`http`, `path_provider`…) solo se usan con fuentes por URL o ficheros, y aquí solo reproducimos assets. Se comprobará en el build web que no hay peticiones a otros hosts.
- **Capas**: la regla de dependencias impide que `ui/` llame a un servicio, así que hay servicio → repositorio → ViewModel. El repositorio guarda la lógica real (el silencio). El ViewModel es lo que escucha el botón. El dominio solo tiene el enum; el motor del juego no sabe nada de audio.
- **Compartir el ViewModel**: con un `InheritedWidget` del SDK, que es el peldaño del SDK antes que un paquete. `of` no crea dependencia (se puede llamar desde un callback) y el botón escucha el ViewModel con `ListenableBuilder`. Así se cierra el techo anotado en el plan 002 («cuando una pantalla profunda necesite algo compartido… `provider`»): el SDK lo cubre para un objeto y no hace falta `provider`. `LocaleViewModel` y `WordRepository` siguen pasándose por constructor, sin migrarlos. ponytail: un único `InheritedWidget`. Techo: un tercer objeto compartido por pantallas profundas. Salida: `provider` en `app/` y migrar los tres.
- **Dónde suena**: solo en `HangmanRoundView`, el único punto por donde pasan todas las letras de los dos modos y los finales de palabra. La celebración la decide `TwoPlayerScreen` a través de `endSound`.
- **Desbloqueo del audio en web**: el primer sonido siempre llega tras una pulsación (tecla o clic), así que el navegador ya lo permite. Si aun así falla, el error se traga y se registra con `debugPrint`. No se precarga nada antes de la primera interacción.
- **Accesibilidad**: el sonido nunca es la única señal, porque los anuncios y las marcas ✓/✗ de HU-02 y HU-03 ya cubren cada evento. El botón expone `toggled`, una etiqueta con el estado y una pista con la acción, y se usa con Tab + Enter/Espacio como cualquier `IconButton`.

## Tests (test-first)
| Capa | Fichero | Prueba |
|---|---|---|
| unit | `test/assets/sounds_test.dart` | cada `SoundEffect` tiene su WAV (RIFF/WAVE, PCM mono 16 bits), dura < 1 s y existe la licencia |
| unit | `test/data/repositories/sound_repository_test.dart` | play pasa el efecto al reproductor; silenciado no reproduce nada; arranca con sonido |
| unit | `test/data/services/sound_effect_player_test.dart` | un fallo del reproductor no lanza (con un player falso inyectado) |
| unit | `test/ui/core/view_models/sound_view_model_test.dart` | toggle cambia y notifica; play respeta el silencio |
| widget | `test/ui/core/widgets/sound_toggle_button_test.dart` | icono y semántica en cada estado, Enter/Espacio con el foco, 48×48 |
| widget | `test/ui/core/widgets/app_top_bar_test.dart` | el botón siempre está; leading y estado opcionales; 200 % sin overflow |
| widget | `test/ui/core/widgets/hangman_round_view_test.dart` (cambia) | acierto/fallo/fin suenan; `endSound` sustituye; silenciado no suena |
| widget | `test/ui/two_players/two_player_screen_test.dart` (cambia) | la última ronda suena a celebración |
| widget | tests de portada, dificultad, preparación y partidas (cambian poco) | el botón de sonido está en cada pantalla |
| helper | `test/helpers/test_app.dart` (cambia) | envuelve en `SoundScope` con un reproductor falso que registra los efectos |

Reproducción real: a mano en Chrome y Safari, tal como dice la DoD de la HU.

## Alternativas descartadas
- Sonidos descargados de un banco CC0: habría que descargar ficheros de terceros y auditarlos; generarlos es reproducible y la licencia está clara.
- Web Audio directo con `dart:js_interop`: solo funciona en web y obligaría a otra implementación para Android e iOS.
- `provider`: ver el ponytail de arriba.
- Silenciar con el volumen del reproductor: seguiría cargando y ejecutando reproducciones sin necesidad.
