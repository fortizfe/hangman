# Plan 001 — Portada kawaii ES/EN publicada en Vercel

## Estructura (app en la raíz del repo)

```
pubspec.yaml                 name: hangman; deps: flutter_localizations, intl, go_router, flutter_web_plugins (sdk)
l10n.yaml                    gen-l10n: arb-dir lib/l10n, template app_es.arb, output-class AppLocalizations
analysis_options.yaml        flutter_lints (del template)
assets/fonts/                Fredoka (variable, OFL) + OFL.txt
lib/
  main.dart                  usePathUrlStrategy(); runApp(App(localeViewModel: LocaleViewModel()))
  app/
    app.dart                 MaterialApp.router: tema claro/oscuro, delegates, supportedLocales, locale = viewModel.override, localeResolutionCallback
    router.dart              buildRouter(LocaleViewModel) → GoRouter: '/', '/one-player', '/two-players'
    locale_resolver.dart     resolveLocale(List<Locale>?) → es | en  (función pura, testeable)
  l10n/
    app_locales.dart         constantes `spanish`/`english` (las usan app/ y ui/ sin que ui/ dependa de app/)
    app_es.arb, app_en.arb   textos de la portada, «Próximamente», «Volver», «Idioma», etiqueta de la ilustración
  ui/
    core/
      theme/
        app_palette.dart     ThemeExtension<AppPalette>: pink, mint, lavender, butter, ink, background, surface (claro y oscuro)
        app_spacing.dart     constantes de espaciado (escala de 4 pt) y radios
        motion_tokens.dart   duraciones y curvas (press 120 ms easeOut, fade 200 ms)
        app_theme.dart       light()/dark() → ThemeData con Fredoka, textTheme kawaii, FilledButton/SegmentedButton estilados, foco visible
      view_models/
        locale_view_model.dart  ChangeNotifier: Locale? override; select(Locale)
      widgets/
        pressable.dart       escala 0.97 en pointer-down (opacidad si reduce motion), cursor click
        kawaii_hangman.dart  CustomPaint + Semantics(label) del ahorcado kawaii completo y sonriente
        kawaii_hangman_painter.dart  CustomPainter con `stage` 0-12 (12 = completo); HU-01 pinta el 12 y HU-02 usa las fases
        language_selector.dart  SegmentedButton<Locale> ES | EN con Semantics «Idioma»
    home/widgets/
      home_screen.dart       elige layout por ancho (< 600 compacto)
      home_compact_layout.dart   columna: selector, título, ilustración, botones a todo el ancho
      home_expanded_layout.dart  dos columnas: ilustración | título + botones; ancho máximo 960
      mode_buttons.dart      los dos botones de modo (Pressable + FilledButton), compartidos por ambos layouts
    coming_soon/widgets/
      coming_soon_screen.dart  título del modo + «Próximamente» + «Volver» (context.go('/'))
web/
  index.html, manifest.json  título «Ahorcado / Hangman», descripción, theme_color de la paleta
  vercel.json                rewrites → /index.html; se copia a build/web
.github/workflows/ci.yml     checks + deploy (ver abajo)
README.md, CLAUDE.md
test/ … espejo de lib/ ; integration_test/home_flow_test.dart
```

`lib/ui/core/view_models/` porque el idioma es estado de toda la app (no de una
pantalla); no hay `data/` ni `domain/` en esta HU: no hay datos. Llegan en HU-02.

## Estado e inyección
- `LocaleViewModel` (único estado de la HU) se crea en `main.dart` y se pasa por
  constructor a `App` → `buildRouter` → `HomeScreen` → `LanguageSelector`.
  `App` escucha con `ListenableBuilder`.
- ponytail: sin `provider` todavía — un solo objeto compartido viaja por
  constructor. Techo: cuando HU-02 traiga repositorios y ViewModels por
  pantalla, se introduce `provider` en `app/dependencies.dart`.

## Idioma
- gen-l10n con ARB `es` (plantilla) y `en`.
- `resolveLocale(deviceLocales)`: primer `languageCode == 'es'` → `es`, si no → `en`.
- `MaterialApp.locale = viewModel.override` (null → resuelve el callback).
- Atributo `lang` de la página: el engine web de Flutter 3.50 ya lo actualiza al
  cambiar `locale` (verificado en Chrome con CDP: `en` → `es`). No hace falta
  servicio propio.

## Tema kawaii (tokens solo en `ui/core/theme/`)
| Rol | Claro | Oscuro |
|---|---|---|
| background | `#FFF6EC` (crema) | `#2A2233` |
| surface | `#FFFFFF` | `#3A3046` |
| ink (texto) | `#3D2C4A` | `#FFF6EC` |
| pink (1 jugador) | `#FFB3C8` | `#FFB3C8` |
| mint (2 jugadores) | `#A8E6CF` | `#A8E6CF` |
| lavender (selección / foco) | `#CDB4FF` | `#CDB4FF` |
| butter (acentos) | `#FFE08A` | `#FFE08A` |
Texto sobre pastel siempre en `#3D2C4A` (contraste ≥ 7:1). Un test unitario
calcula el contraste de cada par texto/fondo y exige ≥ 4.5:1.
Fredoka: título 40/44 w600 (tracking −0.4), botones 22 w600, cuerpo 17.
Radios grandes (24 en botones), sombras suaves; botones de al menos 64 px de alto.

## Interacción y movimiento
- `Pressable`: escala 0.97 en pointer-down, vuelta con 120 ms easeOut; con
  `MediaQuery.disableAnimationsOf` → solo baja la opacidad.
- La ilustración es estática en esta HU (no hay animación decorativa que
  apagar); el criterio de movimiento reducido se cubre con `Pressable`.
- Foco visible: borde de 3 px lavanda + ink en botones y selector (tema).

## Accesibilidad
- `Semantics(header: true)` en el título; ilustración con `semanticLabel`.
- Orden de foco: selector de idioma → 1 jugador → 2 jugadores.
- Tests de widget en compacto (390×844) y expandido (1280×800) con
  `androidTapTargetGuideline`, `iOSTapTargetGuideline`,
  `labeledTapTargetGuideline`, `textContrastGuideline`, y con `TextScaler.linear(2)`
  sin overflow.

## CI y despliegue — `.github/workflows/ci.yml`
- Disparadores: `pull_request` y `push` a `main`.
- Job `checks` (ubuntu-latest, `subosito/flutter-action` con 3.50.1 y caché):
  `flutter pub get` → `dart format --output=none --set-exit-if-changed .` →
  `flutter analyze` → `flutter test`.
- Job `deploy` (`needs: checks`; solo PRs del mismo repo, no forks):
  `flutter build web --release --no-web-resources-cdn` (CanvasKit servido desde
  Vercel, sin peticiones a gstatic.com: privacidad infantil) → `npm i -g vercel@<versión fijada>` (`VERCEL_CLI_VERSION`, porque corre con `VERCEL_TOKEN`) →
  `vercel deploy build/web --yes --token $VERCEL_TOKEN` (+ `--prod` en `main`),
  con `VERCEL_ORG_ID` y `VERCEL_PROJECT_ID` como secrets. En PR publica la URL
  con `gh pr comment --edit-last --create-if-none` (un solo comentario que se actualiza).
- Si falta `VERCEL_TOKEN`: un paso previo falla con «Falta el secret VERCEL_TOKEN».
- `web/vercel.json` va dentro de `build/web`: `rewrites` de `/(.*)` a `/index.html`.
- El proyecto de Vercel **no** se conecta al repo por Git (si no, Vercel
  intentaría compilar sin Flutter); solo despliega GitHub Actions.
- Decisión del usuario: «`vercel deploy --prebuilt`». Lo que se sube es la web
  ya compilada en Actions; para una web estática basta con
  `vercel deploy build/web`, sin generar `.vercel/output` (mismo resultado,
  menos pasos).

## Preparación externa (fuera del código)
1. Crear el repo `fortizfe/hangman` (público) y subir `main` con los documentos de planificación — al abrir la PR.
2. Vercel: `vercel login` (el usuario, CLI desactualizada → recomendable `npm i -g vercel@latest`), crear y enlazar el proyecto `hangman`, sin Git.
3. Secrets en GitHub: `VERCEL_TOKEN` (lo crea el usuario en vercel.com/account/tokens), `VERCEL_ORG_ID`, `VERCEL_PROJECT_ID` (salen de `.vercel/project.json`, que no se commitea).

## Tests (test-first)
| Capa | Fichero | Prueba |
|---|---|---|
| unit | `test/app/locale_resolver_test.dart` | es-ES/es-MX → es; en-US, fr, null, vacío → en |
| unit | `test/ui/core/view_models/locale_view_model_test.dart` | override inicial null; `select` notifica y cambia |
| unit | `test/ui/core/theme/app_palette_contrast_test.dart` | contraste ≥ 4.5:1 de cada par texto/fondo, claro y oscuro |
| widget | `test/ui/home/home_screen_test.dart` | título, ilustración etiquetada y dos botones; compacto apilado / expandido en dos columnas; guidelines de a11y; texto al 200 % sin overflow; orden de foco |
| widget | `test/ui/core/widgets/language_selector_test.dart` | cambiar a EN cambia los textos sin recargar; semántica «Idioma» |
| widget | `test/ui/coming_soon/coming_soon_screen_test.dart` | guidelines de a11y y texto al 200 % en compacto y expandido; «Volver»; título como cabecera |
| widget | `test/ui/core/widgets/pressable_test.dart` | escala en pointer-down; con animaciones desactivadas no escala |
| widget (flujo) | `test/app/app_test.dart` | idioma inicial; botones → `/one-player` y `/two-players`; «Volver» → `/`; ruta desconocida → `/`; cambiar idioma. ponytail: sin `integration_test` web (necesita chromedriver); se añade cuando HU-02 tenga un flujo de juego que lo justifique |
El CI (format, analyze, test, deploy) se verifica en la propia PR.

## Alternativas descartadas
- Vercel compilando con Git integration — descargar Flutter en cada build, lento y frágil (decisión del usuario).
- Hash URLs (`/#/`) — evitarían el rewrite, pero las URLs feas no encajan con una app compartible.
- `google_fonts` — pide las fuentes a Google en tiempo de ejecución (privacidad infantil, sin conexión).
- Ilustración en SVG (`flutter_svg`) — una dependencia más, y HU-02 necesita dibujar por fases; un CustomPainter cubre ambas cosas.
- `provider` ya en HU-01 — con un solo objeto compartido no hace falta (ver ponytail).
- `.vercel/output` + `--prebuilt` — innecesario para una web estática.
