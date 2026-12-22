# Hangman — Ahorcado para niños

## Project profile

- **Product**: hangman game for kids, «Bloques» style (chunky toy blocks). 1 player (easy/medium/hard, ES/EN) and 2 players (one writes, the other guesses, scoreboard).
- **Difficulty** (plan `.hu/003-modos-de-dificultad/`): never by word length. Each language's words (4-12 letters) are scored by `guessingMisses` (misses of a frequency-order guesser) and split in thirds easy/medium/hard; misses 12/9/6; hint (`HintRule`): easy shows the category, medium asks for it with `HintButton` (costs 1 miss, once per word, disabled with 1 miss left), hard none. Words need ≥ 4 letters in 1 and 2 players.
- **Stack**: Flutter 3.50 / Dart 3.14. App at the repo root (`pubspec.yaml`), package `hangman`, application id `com.fortizfe.hangman`.
- **Clients**: web (published). `android/` and `ios/` exist but are not built in CI yet; never add web-only code outside a service in `lib/data/services/`.
- **Architecture**: `flutter-architecture` (View / ViewModel / Repository / Service), `flutter-design`, one class per file, Test-First (`test-first`).
- **Design**: «Bloques» (plan `.hu/002-rediseno-bloques/`): pieces with a 3 px outline on a solid shadow 6 px deep that sink on press (`BlockButton` / `BlockPressable`); in dark the outline and the shadow turn light (`#8C8CB8`): the outline keeps 3:1 and the shadow gives the relief against the dark background. Tokens only in `lib/ui/core/theme/`; font Fredoka bundled (no runtime Google Fonts). Breakpoint compact < 600 px ≤ expanded; short < 500 px tightens the expanded layout. Alternative themes for later: `docs/temas-futuros.md`.
- **Themes** (plans `.hu/002-rediseno-bloques/`, `.hu/005-temas/`): two styles, Bloques and «Papel» (cut cardboard: 2 px outline, shadows 3 px on keys and 5 px on buttons, radius 12/20, Baloo 2 bundled, mint board, paper child on a grass mound). A theme is a palette (`AppPalette`), a shape (`AppShape`: outline, depths, radii), a font and, for its drawing, an optional `PaperDrawingPalette`; widgets read colours and shape from the theme, never `AppSpacing` constants for them. `HangmanDrawing` picks the drawing by the theme. Every screen runs the no-scroll matrix on both styles (`layoutThemes` in `test/helpers/themes.dart`) and the contrast guidelines on all four themes (`allThemes`). `web/` colours stay Bloques.
- **iPhone / web**: full-screen (`viewport-fit=cover`) — every screen keeps its controls inside `SafeArea` (tested with `setPhone` + `expectControlsInside`); web colours in `web/` stay in sync with `AppPalette` (`test/web/web_config_test.dart`); icons are generated with `flutter test tool/generate_icons.dart`.
- **No scroll** (plan `.hu/004-sin-scroll-en-moviles/`): no screen scrolls, vertically or horizontally, in portrait ≥ 360×540 (browser toolbars included), landscape ≥ 640×320 and on tablets, with text at 100 %. Below that range or with enlarged text, scrolling is the safety net — nothing overflows and no key is cut off. Short windows tighten up (`isTightWindow` in `lib/ui/core/widgets/window_height.dart`: narrow with usable height < `AppSpacing.tallHeight` 740, or height < `shortHeight` 500); tall phones and tablets look as before. Every screen is tested on the viewports of `test/helpers/devices.dart` (`supportedDevices`, `belowRange`) with `expectNoScroll` + `expectControlsInside`; a new screen joins that matrix.
- **Theme picker** (plan `.hu/005-temas/`): the home top bar has a «Tema» button that opens `ThemePanel` — style (`AppThemeStyle.all`; adding a theme is declaring a constant and listing it there) and mode (Auto / Claro / Oscuro). `ThemeViewModel` keeps the choice in memory for the visit; Bloques and Auto on every load.
- **Accessibility**: WCAG 2.1 AA (contrast, ≥ 48 px targets, Semantics, keyboard on web, text scaling 200 %, reduced motion).
- **Privacy**: audience is children — no analytics, tracking, cookies or personal data; nothing persisted between visits.
- **Data**: words in local JSON assets (kid-safe, by language and category). No network calls.
- **Language**: docs, HUs and UI copy in Spanish (UI also in English via ARB); code identifiers in English.
- **Gates** (local and CI): `dart format --output=none --set-exit-if-changed .`, `flutter analyze`, `flutter test`.
- **CI/CD**: `.github/workflows/ci.yml` — checks, then `flutter build web` + `vercel deploy build/web` (preview on PR, `--prod` on `main`). Secrets: `VERCEL_TOKEN`, `VERCEL_ORG_ID`, `VERCEL_PROJECT_ID`. The Vercel project is not Git-connected.
- **Repo**: github.com/fortizfe/hangman (public), default branch `main`.
- **HUs**: `.hu/` · designs: `specs/<NNN>/`.
- **Branches**: `hu-<plan>-<hu>-<slug>-<KEY-NN>` (e.g. `hu-001-01-portada-y-despliegue-HANGMAN-2`).
- **PR title**: conventional commit + key, e.g. `feat: portada kawaii ES/EN publicada en Vercel (HANGMAN-2)`.
- **Jira**: site fortizfe.atlassian.net, project `HANGMAN`, Epic + `Historia` (Story) per HU.
- **Jira workflow**: Por hacer → En curso → En revisión → Listo
  - Sync → Por hacer · start of an HU's design (`architect`) → En curso · PR opened → En revisión · PR merged (Close HU) → Listo.
