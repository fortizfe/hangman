# Tasks 005 — Tema Bloques y portada lista para iPhone

Rama: `hu-002-01-tema-bloques-y-portada-HANGMAN-8` · PR: `feat: tema Bloques y portada lista para iPhone (HANGMAN-8)`

0. **Plan en la rama** — los ficheros sin commitear del plan 002 y `docs/temas-futuros.md`, junto con este `specs/005-…`. `docs: plan 002 rediseño Bloques, temas futuros y diseño de HU-01 (HANGMAN-8)`
1. **Tokens Bloques** — `flutter-design` + `test-first` — test de contraste y de tema en rojo → `AppPalette` con roles Bloques, `AppTheme` (escala, botones, selector, campos), `AppSpacing`, `MotionTokens`; migrar colores de los widgets existentes según la tabla del plan; ajustar tests de pantallas que esperaban pastel. `feat: tokens Bloques en claro y oscuro (HANGMAN-8)`
2. **Botón-ficha** — `flutter-design` + `test-first` — `BlockPressable` y su test → `KawaiiButton` → `BlockButton` (fichero, test y 8 usuarios). `feat: botones-ficha que se hunden al pulsar (HANGMAN-8)`
3. **Portada** — `flutter-design` + `test-first` — tests de 393×852, 852×393, ancho, 200 %, guías y foco → compacto con `SliverFillRemaining`, ancho con altura baja, título 56/44. `feat: portada Bloques sin scroll en iPhone (HANGMAN-8)`
4. **Safe areas en todas las pantallas** — `flutter-design` + `test-first` — helper `expectControlsInside` y test de la preparación de 2 jugadores → `SafeArea` en `TwoPlayerSetupScreen`. `fix: la preparación de 2 jugadores respeta las safe areas (HANGMAN-8)`
5. **Web para iPhone** — `flutter-platforms` + `test-first` — `web_config_test` → `index.html` y `manifest.json`. `feat: web lista para iPhone y pantalla de inicio (HANGMAN-8)`
6. **Icono** — `flutter-platforms` + `test-first` — `icons_test` → `MonsterIconPainter`, `tool/generate_icons.dart` y PNG generados (revisados a ojo). `feat: icono del monstruito para la PWA (HANGMAN-8)`
7. **Docs y gates** — `CLAUDE.md` (Design: Bloques; contorno claro en oscuro), README si menciona el estilo; gates completos, comprobaciones de arquitectura (regla de dependencias, una clase por fichero, ningún hex fuera de `ui/core/theme/`), `flutter build web`, portada en el simulador iOS (Safari y PWA, vertical y horizontal). `docs: estilo Bloques en el perfil del proyecto (HANGMAN-8)`
