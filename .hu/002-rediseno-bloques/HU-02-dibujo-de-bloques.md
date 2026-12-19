# Dibujo de bloques con el monstruito — HU-02
Plan: [README](README.md) · Jira: [HANGMAN-9](https://fortizfe.atlassian.net/browse/HANGMAN-9) · Epic: [HANGMAN-7](https://fortizfe.atlassian.net/browse/HANGMAN-7)

## Contexto y valor
El dibujo actual (`kawaii_hangman_painter.dart`) es una horca lavanda con un
muñeco kawaii. El rediseño lo sustituye por una horca hecha de piezas de
construcción gruesas con contorno y un monstruito lila con cuernos, como en el
artboard «Opción D · Bloques». Cada fallo encaja una pieza nueva con un muelle
corto, para que el fallo se sienta como montar un juguete y no como un castigo.
El monstruo nunca se asusta: se duerme al perder y sonríe al ganar.
Éxito: las 12 fases se distinguen a simple vista en claro y oscuro, y el niño
ve encajar cada pieza nueva en el momento del fallo.

## Historias
- **HU-02.1** Como niño quiero que cada fallo añada una pieza de construcción al dibujo para entender cuánto me queda. — P1, web
- **HU-02.2** Como niño quiero ver la pieza nueva encajar en su sitio para notar que he fallado sin asustarme. — P1, web
- **HU-02.3** Como niño quiero que el monstruito sonría si gano y se duerma si pierdo para saber cómo ha acabado. — P1, web

## Criterios de aceptación

### HU-02.1 Las 12 fases
- **Given** el dibujo en la fase N (0-12) **When** se pinta **Then** se ven las N primeras piezas en este orden: base (tomate), poste (girasol), travesaño (cobalto), refuerzo diagonal (menta), cuerda, cabeza con cuernos (lila), cara, cuerpo (menta con barriga clara), brazo izquierdo, brazo derecho, pierna izquierda y pierna derecha (lila); todas con contorno.
- **Given** fase 0 **When** se pinta **Then** no se dibuja nada.
- **Given** fallos y fallos máximos de cada dificultad (12/10/8) **When** se calcula la fase **Then** cada fallo añade al menos una pieza y el último fallo permitido completa el dibujo (se conserva `stageFor` actual).
- **Given** tema claro y oscuro **When** se pinta **Then** usa solo tokens del tema (contorno, colores de pieza) y cada pieza contrasta ≥ 3:1 con el fondo o tiene contorno que lo hace.
- **Given** cualquier tamaño disponible **When** se pinta **Then** el dibujo escala manteniendo la proporción, sin cortarse.
- **Given** un lector de pantalla **When** llega al dibujo de la partida **Then** oye «Dibujo del ahorcado: N de 12 partes» (texto existente `drawingProgress`).
- **Given** el dibujo de la portada **When** lo lee un lector de pantalla **Then** oye una descripción del monstruito (texto nuevo en ES y EN que sustituye a la mención «kawaii» de `hangmanIllustration`).

### HU-02.2 Pieza que encaja
- **Given** una partida **When** se falla una letra **Then** cada pieza nueva aparece cayendo unos píxeles y encaja con un muelle corto con algo de rebote, a la vez que suena el efecto de fallo.
- **Given** reducir movimiento activado **When** se falla una letra **Then** la pieza nueva aparece con un fundido corto, sin desplazamiento ni rebote.
- **Given** dos fallos seguidos muy rápidos **When** la primera pieza aún se mueve **Then** la animación no bloquea el teclado y las dos piezas terminan en su sitio.
- **Given** la portada o la vuelta a una partida **When** el dibujo ya está en una fase **Then** se muestra quieto, sin animar las piezas existentes.

### HU-02.3 Humor del monstruo
- **Given** una partida en curso **When** se pinta la cara **Then** tiene los ojos abiertos y sonríe.
- **Given** una palabra adivinada **When** termina la partida **Then** el monstruo sigue sonriendo.
- **Given** una palabra perdida **When** termina la partida **Then** el monstruo cierra los ojos (dormido) y nunca muestra miedo.

## Dependencias
Bloqueada por: HU-01 (tokens Bloques) · Bloquea a: HU-03

## Decisiones confirmadas
- Horca + personaje; el personaje es el monstruito con cuernos de la maqueta D — usuario (2026-12-19)
- Animación de pieza que encaja; fundido con reducir movimiento — usuario (2026-12-19)
- Sonriente al ganar, dormido al perder, nunca asustado — usuario (2026-12-19), `hangman_mood.dart`
- 12 fases como mínimo y fórmula `stageFor` — plan 001, `kawaii_hangman_painter.dart`

## Buenas prácticas exigidas
- Tests: Test-First. Unit de `stageFor` para 12/10/8 fallos. Widget: número de piezas por fase (vía el estado del painter), semántica del dibujo, ojos según el humor, y reducir movimiento sin animación de desplazamiento. Las fases no se comprueban por píxel.
- Diseño: un painter por fichero; colores y curvas/duraciones de muelle en tokens (`motion_tokens.dart`); el painter no conoce el juego (recibe fase y humor).
- Accesibilidad: semántica del dibujo, reducir movimiento, sin destellos.
- Seguridad: —
- Errores y observabilidad: —
- Documentación: texto nuevo de la ilustración en ARB ES/EN.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Las 12 fases revisadas a ojo en claro y oscuro frente a la maqueta D

## Fuera de alcance
- Celebración del monstruo al ganar (saltito): si se quiere más "delight" tras probarlo.
- Sonidos nuevos para el encaje: se reutiliza el efecto de fallo actual.
- Dibujos de los otros temas: en `docs/temas-futuros.md`.

## Handoff
`architect` decide: si el painter recibe un progreso de animación por pieza o
se componen las piezas como widgets, los parámetros del muelle (respuesta y
amortiguación), y cómo exponen los tests el número de piezas pintadas.
