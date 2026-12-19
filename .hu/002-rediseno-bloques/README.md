# Rediseño Bloques — Plan de desarrollo
Jira: [HANGMAN-7](https://fortizfe.atlassian.net/browse/HANGMAN-7)

## Objetivo
Rediseñar toda la app con el estilo **Bloques** (opción D de la exploración):
moderna, elegante, pensada para niños y cómoda en móviles como el iPhone 16, con
un dibujo nuevo del ahorcado hecho de piezas de construcción y un monstruito.
Señal de éxito: en un iPhone 16 en vertical (393×852, en Safari y desde la
pantalla de inicio), portada, partida y fin de palabra caben sin scroll, sin
nada tapado por la Dynamic Island ni por el indicador de inicio, y un niño juega
con una mano. Se comprueba con un test de layout a 393×852 y probando en el
dispositivo. — fuente: usuario (2026-12-19)

## Contexto del proyecto
- Flutter 3.50 / Dart 3.14, solo web publicada en Vercel (`CLAUDE.md`).
- Tokens en `lib/ui/core/theme/` (`app_palette.dart`, `app_spacing.dart`,
  `app_theme.dart`, `motion_tokens.dart`). Fredoka ya va en el bundle
  (`pubspec.yaml`), y es la tipografía de Bloques.
- Dibujo actual: `lib/ui/core/widgets/kawaii_hangman_painter.dart` (12 fases,
  humor feliz/dormido en `hangman_mood.dart`).
- Layouts compact/expanded con corte en 600 px (`AppSpacing.compactBreakpoint`).
  Pantallas: `ui/home`, `ui/one_player`, `ui/two_players` y la partida compartida
  `ui/core/widgets/hangman_round_view.dart`.
- iPhone: `web/index.html` tiene comentada la meta `viewport-fit=cover`;
  `theme-color` y `web/manifest.json` usan aún `#FFF6EC`; `SafeArea` solo en
  algunas pantallas.
- Maquetas: [Ahorcado — 4 propuestas de rediseño](https://claude.ai/artifact/Ek6vz4PDnzmivSbiVgnC26)
  (artboard «Opción D · Bloques»). Las opciones no elegidas están en
  [docs/temas-futuros.md](../../docs/temas-futuros.md).

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-tema-bloques-y-portada.md) | Tema Bloques y portada lista para iPhone | P1 | web | — | [HANGMAN-8](https://fortizfe.atlassian.net/browse/HANGMAN-8) |
| [HU-02](HU-02-dibujo-de-bloques.md) | Dibujo de bloques con el monstruito | P1 | web | HU-01 | [HANGMAN-9](https://fortizfe.atlassian.net/browse/HANGMAN-9) |
| [HU-03](HU-03-partida-un-jugador-bloques.md) | Partida de un jugador con el estilo Bloques | P1 | web | HU-01, HU-02 | [HANGMAN-10](https://fortizfe.atlassian.net/browse/HANGMAN-10) |
| [HU-04](HU-04-dos-jugadores-bloques.md) | Dos jugadores con el estilo Bloques | P2 | web | HU-03 | [HANGMAN-11](https://fortizfe.atlassian.net/browse/HANGMAN-11) |

## Orden de ejecución
HU-01 → HU-02 → HU-03 → HU-04, en secuencia, una rama y una PR por HU. Al
mergear HU-01 las demás pantallas toman ya los colores nuevos, con su
distribución antigua hasta HU-03 y HU-04 (`main` despliega a producción).

## Buenas prácticas del plan
- Tests: Test-First (`test-first`). Tests de widget por pantalla en compacto
  (393×852), expandido y horizontal (852×393), en claro y oscuro, con
  `meetsGuideline` (objetivos, etiquetas, contraste). Test de layout sin scroll
  a 393×852. Sin goldens.
- Diseño: `flutter-architecture` (View / ViewModel / Repository / Service) +
  `flutter-design`, una clase por fichero, SOLID, KISS, YAGNI. Tokens solo en
  `lib/ui/core/theme/` (ningún color, duración o curva fuera).
- Accesibilidad: WCAG 2.1 AA. Objetivos de 48 px o más (sin excepciones),
  contraste AA en claro y oscuro, `Semantics`, teclado en web, texto al 200 %,
  reducir movimiento.
- Seguridad y privacidad: sin cambios. Público infantil: sin analítica,
  cookies, datos personales ni red. Fuentes en el bundle, nada de Google Fonts
  en tiempo de ejecución.
- Errores y observabilidad: sin analítica ni monitorización.
- Documentación: `CLAUDE.md` (perfil: estilo Bloques) y README si cambia algo
  del arranque o del despliegue.
- Quality gates: `dart format --set-exit-if-changed`, `flutter analyze`,
  `flutter test` en local y CI.

## Fuera de alcance
- Temas Cristal, Papel y Constelación y un selector de tema: en
  `docs/temas-futuros.md`, por si se piden temas seleccionables.
- App nativa iOS (Xcode, firma, App Store): cuando se decida publicar en
  tiendas.
- Teclado QWERTY: descartado, porque no cabe con teclas de 48 px en 393 px.
- Cambiar los textos actuales: solo entran los nuevos que una pantalla
  necesite, en ES y EN.
- Tests golden: frágiles entre macOS y el CI de Linux. Si se repiten
  regresiones visuales, se valoran con un contenedor fijo.
- Sonidos nuevos: si el estilo los pide tras probarlo.
- Celebración animada del monstruo al ganar: si después se quiere más
  "delight".

## Decisiones confirmadas
- Se desarrolla la opción D · Bloques — usuario (2026-12-19)
- Las otras 3 opciones se guardan como temas futuros en markdown — usuario (2026-12-19)
- Claro y oscuro, con los tokens de la maqueta D — usuario (2026-12-19)
- Horca + personaje en lugar de otra metáfora; el personaje es el monstruito con cuernos de la maqueta D — usuario (2026-12-19)
- Rediseño en móvil y escritorio (compacto y expandido) — usuario (2026-12-19)
- iPhone = Safari + añadido a la pantalla de inicio (PWA); la app nativa queda fuera — usuario (2026-12-19)
- iPhone en horizontal: se adapta el layout ancho a poca altura — usuario (2026-12-19)
- Animación de pieza que encaja (muelle corto con rebote); con reducir movimiento, fundido; dormido al perder y sonriente al ganar — usuario (2026-12-19)
- Teclado en rejilla alfabética (7 columnas en móvil, teclas de 48 px o más); QWERTY descartado — usuario (2026-12-19)
- Se mantienen los textos actuales; solo se añaden los imprescindibles, en ES y EN — usuario (2026-12-19)
- Señal de éxito: cabe sin scroll en 393×852 y se juega con una mano — usuario (2026-12-19)
- Buenas prácticas del plan 001, sin goldens — usuario (2026-12-19)
- Plan nuevo 002 con su Epic en Jira HANGMAN — usuario (2026-12-19)

## Handoff
Siguiente paso: `architect` con `.hu/002-rediseno-bloques/HU-01-tema-bloques-y-portada.md`.
