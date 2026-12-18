# Tasks 001 — Portada kawaii ES/EN publicada en Vercel
Rama: `hu-001-01-portada-y-despliegue-HANGMAN-2` · PR: `feat: portada kawaii ES/EN publicada en Vercel (HANGMAN-2)`

Commit por tarea (conventional commit), con los gates en verde.

0. **Repo y planificación** — en `main`: `git init`, `.gitignore`, `.hu/`, `specs/`, `CLAUDE.md` (Project profile). Commit `docs: plan HUs y diseño de HU-01`. Después, rama de la HU.
1. **Proyecto Flutter** — `flutter-platforms` — `flutter create --platforms=web,android,ios --org com.fortizfe --project-name hangman .`; limpiar el contador del template; añadir `flutter_localizations`, `intl`, `go_router`; test smoke en verde. `chore: crear proyecto Flutter (web, android, ios)`
2. **Idioma** — `test-first` + `flutter-architecture` — tests de `resolveLocale` y `LocaleViewModel` → implementación; `l10n.yaml` + ARB es/en. `feat: resolución de idioma ES/EN`
3. **Tema kawaii** — `test-first` + `flutter-design` — test de contraste de la paleta → `AppPalette`, `AppSpacing`, `MotionTokens`, `AppTheme` (claro/oscuro) + Fredoka en assets con su OFL. `feat: tema kawaii con Fredoka`
4. **Widgets compartidos** — `test-first` + `flutter-design` — tests de `Pressable` y `LanguageSelector` → implementación; `KawaiiHangman` + painter. `feat: Pressable, selector de idioma e ilustración kawaii`
5. **Portada y rutas** — `test-first` + `flutter-architecture` + `flutter-design` — tests de `HomeScreen` (compacto/expandido, a11y, texto al 200 %, foco) y del router → `HomeScreen`, layouts, `ModeButtons`, `ComingSoonScreen`, `router.dart`, `app.dart`, `usePathUrlStrategy`; `integration_test` del flujo. `feat: portada con modos y selector de idioma`
6. **Web** — `flutter-platforms` — `web/index.html` y `manifest.json` (título, descripción, color), `web/vercel.json` con rewrite; comprobar `lang` en Chrome y, si hace falta, `DocumentLanguageService` con test. `chore: configuración web para Vercel`
7. **CI/CD** — `flutter-platforms` — `.github/workflows/ci.yml` (checks + deploy); `actionlint` si está disponible. `ci: gates y despliegue en Vercel`
8. **Docs** — `README.md` (ejecutar, testear, desplegar, secrets, cómo crear el proyecto de Vercel). `docs: README de desarrollo`
9. **Gates finales** — `dart format`, `flutter analyze`, `flutter test`, `flutter build web`, comprobaciones de dependencias y de una clase por fichero; prueba manual en Chrome (compacto y expandido).

Preparación externa (con el usuario, antes de la PR): crear el repo de GitHub, el proyecto de Vercel (`vercel login`) y los tres secrets.
