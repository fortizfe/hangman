# Ahorcado kawaii · Hangman

Juego del ahorcado para niños, con estilo kawaii, en español e inglés. Está
hecho con Flutter: hoy se publica la versión web en Vercel, y el proyecto ya
incluye Android e iOS para más adelante.

- Plan y HUs: [`.hu/001-ahorcado-kawaii/`](.hu/001-ahorcado-kawaii/README.md) · Jira: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)
- Diseño de cada HU: [`specs/`](specs/)
- Reglas del proyecto (arquitectura, gates, ramas, Jira): [`CLAUDE.md`](CLAUDE.md)

## Cómo se juega

- **1 jugador**: se elige fácil (12 fallos, con pista), medio (9 fallos, pista
  por 1 fallo) o difícil (6 fallos, sin pista) y se adivinan palabras al azar.
  Cada modo tiene sus palabras: fácil, las de letras comunes; difícil, las de
  letras raras (ver abajo).
- **Pista en medio**: el botón «Pista (−1 fallo)» enseña la categoría y cuenta
  como un fallo. Se puede pedir una vez por palabra y nunca hace perder: con
  1 fallo restante se desactiva y dice «Te queda solo 1 fallo».
- **2 jugadores**: nombres opcionales y meta de 3, 5 o 7 puntos. Uno escribe una
  palabra secreta de 4 a 12 letras, pasa el dispositivo y el otro la adivina
  (10 fallos, sin pista). Si la acierta, el punto es suyo; si no, de quien la escribió. Los
  papeles se cambian tras cada palabra y gana quien llega antes a la meta.
- Las tildes no hacen falta (la A descubre la á) y la Ñ tiene su propia tecla en
  español. Se juega con el teclado en pantalla o con el del ordenador.
- Suena un efecto al acertar, al fallar, al terminar cada palabra y al ganar una
  partida de dos jugadores. El botón del altavoz, arriba a la derecha en todas
  las pantallas, silencia o reactiva todos los sonidos.
- No se guarda nada: al recargar la página se empieza de cero (con sonido).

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
tool/test_web_audio.sh
```

El último ejecuta en Chrome headless los tests del audio web, que `flutter
test` salta. Necesita Chrome (o `CHROME_EXECUTABLE`) y `python3`.

Pruebas de partidas completas (1 y 2 jugadores) en un simulador o dispositivo
(no corren en CI):

```bash
flutter test integration_test -d <id del simulador de iOS o Android>
```

## Añadir palabras

Las listas están en `assets/words/es.json` y `assets/words/en.json`, agrupadas
por categoría (el nombre de la categoría es la pista que ve el niño):

```json
{ "categories": [ { "name": "Animales", "words": ["gato", "ratón"] } ] }
```

- Solo letras, en minúscula, de 4 a 12 letras; las tildes y la ñ se escriben tal cual.
- Unas 630 por idioma, en 11 categorías (de 45 a 80 cada una): animales,
  frutas y verduras, comida, juguetes y juegos, naturaleza, cosas de casa,
  transportes, ropa y complementos, colegio, profesiones, y deportes y música.
  Las listas de ES y EN son independientes, no traducciones.
- La dificultad no sale de la longitud (en español, una palabra corta cuesta
  más), sino de las letras: cada palabra se puntúa con los fallos de alguien
  que prueba las letras del idioma de la más a la menos frecuente
  (`guessingMisses` en `lib/domain/models/word_difficulty.dart`). Las palabras
  de cada idioma se ordenan por esa puntuación y se parten en tercios: fácil,
  medio y difícil. Una palabra con k, z, ñ o j, o con pocas letras distintas
  («kiwi», «pizza»), acaba en difícil.
- Que sean palabras aptas para niños.

`test/data/word_lists_test.dart` comprueba estas reglas, que no haya
repetidas, que haya al menos 45 por categoría, y que cada dificultad tenga al
menos 200 palabras por idioma y cueste más de media que la anterior.

## Sonidos

`assets/sounds/*.wav` son obra propia: los genera
`tool/generate_sounds.dart` con tonos suaves (sin muestras de terceros) y se
publican con licencia CC0 (ver `assets/sounds/LICENSE.md`). Para cambiarlos,
edita las notas del script y regenera:

```sh
dart run tool/generate_sounds.dart
```

Son WAV PCM mono de 16 bits, porque los reproducen todos los navegadores,
Android e iOS sin códecs. `test/assets/sounds_test.dart` comprueba el formato,
que cada efecto dure menos de 1 s y que esté la licencia. En la web se
reproducen con Web Audio (un solo `AudioContext`, con los efectos decodificados
al arrancar); en Android e iOS, con `audioplayers`. Si un sonido falla (por ejemplo, porque el navegador bloquea el
audio), el juego sigue sin él.

## Estructura

```
lib/
  main.dart            arranque (URLs sin #)
  app/                 App, router (go_router) y resolución de idioma
  domain/models/       reglas del juego (Dart puro): dificultad, partida, letras,
                       palabra secreta y marcador de 2 jugadores
  data/                lectura de las listas de palabras, reproductores de
                       sonidos (Web Audio y audioplayers) y repositorios
  l10n/                textos ES/EN (ARB) y código generado
  ui/core/             tema kawaii, estado de idioma y de sonido, widgets
                       compartidos (barra superior con el botón de sonido)
  ui/core/widgets/     tablero compartido (HangmanRoundView, teclado, huecos…)
  ui/<modo>/           one_player/ y two_players/ (view_models/ + widgets/)
assets/fonts/          Fredoka (licencia SIL OFL 1.1, ver OFL.txt)
assets/sounds/         efectos de sonido (CC0, generados por tool/)
assets/words/          palabras por idioma y categoría
tool/                  generate_sounds.dart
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
