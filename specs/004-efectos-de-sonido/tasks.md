# Tasks 004 — Efectos de sonido con botón de silencio

Rama: `hu-001-04-efectos-de-sonido-HANGMAN-5` · PR: `feat: efectos de sonido con botón de silencio (HANGMAN-5)`

1. **Sonidos** — `test-first` — test de los assets → `tool/generate_sounds.dart`, WAV generados, licencia, pubspec. `feat: efectos de sonido kawaii generados (CC0)`
2. **Datos** — `flutter-architecture` + `test-first` — `SoundEffect`, `SoundEffectPlayer` (audioplayers), `SoundRepository`. `feat: reproductor de efectos con silencio`
3. **Estado y botón** — `flutter-design` + `test-first` — `SoundViewModel`, `SoundScope`, `SoundToggleButton`, textos ES/EN, `testApp` con sonido falso. `feat: botón de sonido y silencio`
4. **Barra superior en todas las pantallas** — `flutter-design` + `test-first` — `GameTopBar` → `AppTopBar` con el botón; portada, dificultad, preparación, fases de 2 jugadores y ganador. `feat: botón de silencio en todas las pantallas`
5. **Eventos** — `test-first` — sonidos en `HangmanRoundView` y celebración en 2 jugadores; cableado en `main`/`App`. `feat: sonidos al acertar, fallar, ganar y perder`
6. **Docs y gates** — `user-docs` — README (sonidos y licencia); gates, comprobaciones de arquitectura, `flutter build web`, sin peticiones a otros hosts, reproducción real comprobada en Chrome headless (eventos de audio) y pendiente de oído en Chrome/Safari por el usuario.
