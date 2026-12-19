# Modos de dificultad — Plan de desarrollo
Jira: [HANGMAN-12](https://fortizfe.atlassian.net/browse/HANGMAN-12)

## Objetivo
Que fácil, medio y difícil sean de verdad más fáciles o más difíciles. Hoy la
dificultad depende de la longitud de la palabra (fácil 3-5 letras, medio 6-8,
difícil 9-12; `lib/domain/models/difficulty.dart`), y eso va al revés: en
español, una palabra corta es más difícil de adivinar.

Análisis del banco actual (2026-12-19): se simuló a un niño que prueba letras
por orden de frecuencia del idioma (primero vocales y luego consonantes
comunes) sobre las palabras de 4 letras o más (134 en ES, 135 en EN).
- La correlación entre longitud y fallos es **negativa**: −0,26 en ES y −0,27 en
  EN. Las palabras de 4-6 letras cuestan 11,5-12 fallos de media y las de
  8-11, entre 8,5 y 9,5.
- Las más difíciles tienen **letras raras** (k, z, ñ, j) y **pocas letras
  distintas**: *kiwi* (24), *piña* (20), *taza*, *naranja* (19), *pizza*.
  Las más fáciles son largas y con letras comunes: *rana*, *sandía*,
  *ardilla*, *dinosaurio* (3-4).
- Con la pista de categoría hay muchas menos palabras posibles: un adivinador
  que conoce el vocabulario falla de media 2-3 veces menos si sabe la
  categoría.

Usuarios: niños que juegan solos (un jugador), en ES y en EN.

Señal de éxito: un test comprueba, en ES y en EN, que la media de fallos
simulados de las palabras de fácil < medio < difícil y que ningún modo se queda
sin palabras. Además, el usuario lo prueba jugando. — fuente: usuario (2026-12-19)

## Contexto del proyecto
- Flutter 3.50 / Dart 3.14, web publicada en Vercel (`CLAUDE.md`).
- Reglas: `Difficulty` (`lib/domain/models/difficulty.dart`) con
  `minLetters`/`maxLetters`/`maxMisses`/`showsHint`; `HangmanGame`
  (`lib/domain/models/hangman_game.dart`) cuenta los fallos por letras
  probadas.
- Palabras: `assets/words/{es,en}.json` (7 categorías), leídas por
  `WordListAsset` y repartidas sin repetir por `WordRepository`
  (`lib/data/repositories/word_repository.dart`).
- UI: `DifficultyScreen` (texto `difficultyDetails` «3-5 letras · 12
  fallos»), `HintChip` en `GameScreen`, contador `missesLeft` y dibujo de 12
  fases (`BlockHangmanPainter.stageFor` reparte las fases entre los fallos).
- Dos jugadores: `validateSecretWord` (`lib/domain/models/secret_word.dart`)
  acepta de 3 a 12 letras.

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-reglas-de-los-modos.md) | Modos con reglas que sí cambian la dificultad | P1 | web | — | [HANGMAN-13](https://fortizfe.atlassian.net/browse/HANGMAN-13) |
| [HU-02](HU-02-pista-a-peticion.md) | Pista a petición en el modo medio | P1 | web | HU-01 | [HANGMAN-14](https://fortizfe.atlassian.net/browse/HANGMAN-14) |
| [HU-03](HU-03-banco-ampliado.md) | Banco ampliado a unas 300 palabras por idioma | P2 | web | HU-01 | [HANGMAN-15](https://fortizfe.atlassian.net/browse/HANGMAN-15) |

## Orden de ejecución
HU-01 → luego HU-02 y HU-03, en el orden que se quiera (no dependen entre sí).
Una rama y una PR por HU. HU-01 ya aporta valor con el banco actual (unas 45
palabras por modo e idioma).

## Buenas prácticas del plan
- Tests: Test-First (`test-first`). Unit de dominio (puntuación, reparto,
  reglas de pista y fallos), tests del repositorio con un banco falso, tests
  de widget en 393×852, 852×393 y expandido, en claro y oscuro, con
  `meetsGuideline`. Test de layout sin scroll a 393×852 con el botón de pista.
  Sin goldens.
- Diseño: `flutter-architecture` (View / ViewModel / Repository / Service) +
  `flutter-design`, una clase por fichero, SOLID, KISS, YAGNI. La puntuación
  es lógica pura del dominio; nada de dificultad guardada en el JSON. Tokens
  solo en `lib/ui/core/theme/`.
- Accesibilidad: WCAG 2.1 AA. Objetivos de 48 px o más, contraste AA en claro
  y oscuro, `Semantics`, teclado en web, texto al 200 %, reducir movimiento.
- Seguridad y privacidad: sin cambios. Público infantil: sin analítica,
  cookies, datos personales ni red. Palabras aptas para niños.
- Errores y observabilidad: los existentes (si no hay palabras, la pantalla de
  error con «Reintentar»). Sin analítica.
- Documentación: `CLAUDE.md` (perfil: qué define cada modo).
- Quality gates: `dart format --set-exit-if-changed`, `flutter analyze`,
  `flutter test` en local y CI.

## Fuera de alcance
- Palabras de más de 12 letras: si se pide más variedad en difícil.
- Categorías nuevas o un selector de categoría: si el banco se queda corto.
- Dificultad en dos jugadores (allí la palabra la elige el otro jugador).
- Estadísticas o progreso entre visitas: por privacidad no se guarda nada.
- Dificultad adaptativa (que el modo se ajuste según cómo juega el niño): si
  los tres modos fijos no bastan.

## Decisiones confirmadas
- La dificultad no depende de la longitud; en español, una palabra corta es más difícil — usuario (2026-12-19)
- Las palabras tienen 4 letras o más, en todo el juego — usuario (2026-12-19)
- Hay más dificultad con menos intentos y sin pista — usuario (2026-12-19)
- Las palabras de cada modo se eligen por una puntuación de sus letras (simulación por frecuencia), calculada en el dominio — usuario (2026-12-19)
- Se amplía el banco a unas 300 palabras por idioma — usuario (2026-12-19)
- Fallos: fácil 12, medio 9, difícil 6 — usuario (2026-12-19)
- Pista: fácil muestra la categoría; medio, a petición (gasta 1 fallo); difícil sin pista — usuario (2026-12-19)
- La pista a petición se desactiva si solo queda 1 fallo; una vez por palabra — usuario (2026-12-19)
- Pedir la pista cuenta como un fallo: el contador baja, el dibujo avanza y suena el fallo — usuario (2026-12-19)
- Texto de cada modo: «12 fallos · con pista», «9 fallos · pista por 1 fallo», «6 fallos · sin pista» — usuario (2026-12-19)
- Dos jugadores: también mínimo 4 letras — usuario (2026-12-19)
- Desglose en 3 HUs: reglas, pista a petición, banco — usuario (2026-12-19)
- Señal de éxito: simulación ordenada por modo + prueba jugando — usuario (2026-12-19)
- Buenas prácticas del plan 002, más un test de layout con el botón de pista — usuario (2026-12-19)
- Plan nuevo 003 con su Epic en Jira HANGMAN — usuario (2026-12-19)

## Handoff
Siguiente paso: `architect` con `.hu/003-modos-de-dificultad/HU-01-reglas-de-los-modos.md`.
