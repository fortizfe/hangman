# Ahorcado kawaii · Hangman

Juego del ahorcado para niños, con estilo kawaii, en español e inglés. Está
hecho con Flutter: hoy se publica la versión web en Vercel, y el proyecto ya
incluye Android e iOS para más adelante.

- Plan y HUs: [`.hu/001-ahorcado-kawaii/`](.hu/001-ahorcado-kawaii/README.md) · Jira: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)
- Diseño de cada HU: [`specs/`](specs/)
- Reglas del proyecto (arquitectura, gates, ramas, Jira): [`CLAUDE.md`](CLAUDE.md)

## Requisitos

- Flutter 3.50.1 (stable) · Dart 3.14
- Chrome para ejecutar la web en local

## Ejecutar

```bash
flutter pub get
flutter run -d chrome
```

Los textos se generan a partir de `lib/l10n/app_es.arb` (plantilla) y
`lib/l10n/app_en.arb`. Después de editarlos, ejecuta `flutter gen-l10n`; el
código generado va en `lib/l10n/generated/` y se commitea.

## Tests y gates

Los mismos que exige el CI:

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

## Estructura

```
lib/
  main.dart            arranque (URLs sin #)
  app/                 App, router (go_router) y resolución de idioma
  l10n/                textos ES/EN (ARB) y código generado
  ui/core/             tema kawaii, estado de idioma y widgets compartidos
  ui/<pantalla>/       una carpeta por pantalla
assets/fonts/          Fredoka (licencia SIL OFL 1.1, ver OFL.txt)
web/vercel.json        rewrite de cualquier ruta a index.html
```

## Despliegue (GitHub Actions → Vercel)

`.github/workflows/ci.yml`:

- Cada PR: gates → `flutter build web --no-web-resources-cdn` → `vercel deploy build/web` (preview)
  y un comentario en la PR con la URL.
- Cada push a `main`: lo mismo con `--prod` (producción).
- Las PRs desde forks solo pasan los gates; sin secrets no se despliegan.

Configuración (una vez):

1. Crea el proyecto en Vercel **sin conectarlo a Git**: si lo conectas,
   Vercel intentaría compilar sin Flutter. Por ejemplo, en la raíz del repo:
   `vercel login` y después `vercel link --yes --project hangman`.
2. Crea un token en <https://vercel.com/account/tokens>.
3. Añade en GitHub (Settings → Secrets and variables → Actions):
   - `VERCEL_TOKEN`: el token del paso 2.
   - `VERCEL_ORG_ID` y `VERCEL_PROJECT_ID`: los valores `orgId` y `projectId`
     de `.vercel/project.json`, que crea `vercel link` (está en `.gitignore`).

Si falta alguno, el job de despliegue falla con un mensaje que dice cuál.

## Privacidad

Es una app para niños: no tiene analítica ni cookies, y no guarda nada entre
visitas. Se compila con `--no-web-resources-cdn` para que CanvasKit se sirva
desde nuestro dominio y no desde gstatic.com.
