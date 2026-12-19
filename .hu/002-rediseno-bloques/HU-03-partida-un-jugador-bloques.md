# Partida de un jugador con el estilo Bloques — HU-03
Plan: [README](README.md) · Jira: [HANGMAN-10](https://fortizfe.atlassian.net/browse/HANGMAN-10) · Epic: [HANGMAN-7](https://fortizfe.atlassian.net/browse/HANGMAN-7)

## Contexto y valor
La partida es la pantalla donde el niño pasa más tiempo. Hoy, en móvil, es una
columna con scroll (`game_compact_layout.dart`), el dibujo está limitado a
190 px y el teclado es un `Wrap`. Esta HU rediseña la elección de dificultad, la
partida y el fin de palabra con el estilo Bloques, para que todo quepa en un
iPhone 16 sin scroll y se juegue con una mano.
Éxito: en 393×852 la partida cabe entera (barra, fallos, dibujo, palabra de
hasta 12 letras y teclado) sin scroll, con todos los controles de 48 px o más.

## Historias
- **HU-03.1** Como niño quiero elegir la dificultad con tres fichas grandes para empezar rápido. — P1, web
- **HU-03.2** Como niño quiero ver el dibujo, la palabra y todas las letras a la vez en mi móvil para jugar sin desplazar la pantalla. — P1, web
- **HU-03.3** Como niño quiero que al acabar la palabra vea claro si he ganado y pueda jugar otra con un toque. — P1, web

## Criterios de aceptación

### HU-03.1 Dificultad
- **Given** la pantalla de dificultad **When** se muestra **Then** «Fácil», «Medio» y «Difícil» son botones-ficha del estilo Bloques con su detalle («3-5 letras · 12 fallos»…), el título «Elige la dificultad» y el botón «Volver».
- **Given** 393×852 y 852×393 **When** se muestra **Then** cabe sin scroll y respeta las safe areas.

### HU-03.2 Partida
- **Given** una partida en 393×852 **When** se muestra **Then** se ven sin scroll, de arriba abajo: barra (Volver, pista si la hay, sonido), contador de fallos, dibujo (lo más grande que quepa), palabra y teclado.
- **Given** el contador de fallos **When** se muestra **Then** se ve el texto existente («Te quedan N fallos») y una fila de N puntos, uno por fallo restante, que se va vaciando; el texto, no el color, da la información.
- **Given** fácil o medio **When** se muestra la pista **Then** va en una ficha en la barra con el texto existente («Pista: {categoría}»); en difícil no hay ficha.
- **Given** el teclado en compacto **When** se muestra **Then** es una rejilla alfabética de 7 columnas (27 teclas con Ñ en español, 26 en inglés), con teclas de 48 px o más de alto y ancho, contorno de 3 px y sombra sólida.
- **Given** una tecla **When** se pulsa **Then** se hunde al instante (pointer-down) y queda marcada: acierto en girasol con ✓ y fallo en gris tachado con ✗ (estado no solo por color), deshabilitada.
- **Given** una palabra de 12 letras en 393 px **When** se muestran los huecos **Then** caben en una fila sin desbordar.
- **Given** expandido (≥ 600 px con altura suficiente) **When** se muestra la partida **Then** el dibujo va a un lado y palabra y teclado al otro.
- **Given** un iPhone en horizontal (852×393) **When** se muestra la partida **Then** cabe sin scroll: dibujo a la izquierda, palabra y teclado a la derecha, con teclas de 48 px o más.
- **Given** teclado físico en web **When** se pulsa una letra **Then** cuenta como pulsar su tecla, como hoy.
- **Given** un lector de pantalla **When** se prueba una letra **Then** se anuncia el resultado con los textos existentes (`letterHit` / `letterMiss`).
- **Given** texto al 200 % **When** se muestra la partida **Then** nada se corta (se permite scroll vertical).
- **Given** error al cargar las palabras **When** se muestra **Then** el panel de error («¡Uy! No hemos podido traer las palabras.» + «Reintentar») tiene el estilo Bloques y el reintento funciona.
- **Given** la carga de una palabra **When** tarda **Then** se ve el estado de carga existente con el estilo Bloques.

### HU-03.3 Fin de palabra
- **Given** una palabra adivinada **When** termina **Then** se ve «¡Muy bien!», la palabra, el monstruo sonriente y los botones «Otra palabra» (principal, con el foco) y «Menú» (secundario).
- **Given** una palabra perdida **When** termina **Then** se ve «¡Casi!», «La palabra era {palabra}» con las letras no adivinadas resaltadas (no solo por color: en otro estilo de hueco), y el monstruo dormido.
- **Given** 393×852 **When** se muestra el fin **Then** cabe sin scroll con los botones en la zona del pulgar.
- **Given** un usuario de teclado **When** termina la palabra **Then** el foco va a «Otra palabra» y el lector de pantalla anuncia el resultado.

## Dependencias
Bloqueada por: HU-01 (tema), HU-02 (dibujo) · Bloquea a: HU-04 (comparte `hangman_round_view`)

## Decisiones confirmadas
- Rejilla alfabética de 7 columnas en móvil, teclas de 48 px o más; QWERTY descartado — usuario (2026-12-19)
- Cabe sin scroll en 393×852 — usuario (2026-12-19)
- Horizontal adaptado — usuario (2026-12-19)
- Textos actuales sin cambios — usuario (2026-12-19)
- Acierto con ✓ y fallo con ✗ — plan 001, HU-05

## Buenas prácticas exigidas
- Tests: Test-First. Widget de dificultad, partida y fin en 393×852, 852×393 y expandido, en claro y oscuro: sin desbordes ni scroll, palabra de 12 letras, 7 columnas, `meetsGuideline` y texto al 200 %. Los tests existentes de flujo y anuncios siguen en verde. Se actualiza el `integration_test` del camino feliz si cambian los finders.
- Diseño: reutilizar `HangmanRoundView`, `LetterKeyboard`, `LetterKey`, `WordSlots` y `MissesLeft` adaptándolos antes que crear otros; sin cambios en ViewModels ni dominio.
- Accesibilidad: WCAG 2.1 AA, estados no solo por color, foco y anuncios.
- Seguridad: —
- Errores y observabilidad: panel de error con reintento accesible.
- Documentación: —

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Probado en iPhone real o simulador (Safari y PWA), vertical y horizontal

## Fuera de alcance
- Dos jugadores: HU-04 (su tablero cambia ya aquí porque comparte widgets).
- Mostrar la dificultad en la barra: no está en los textos actuales; si se pide.
- Cambiar reglas, palabras o número de fallos: no es parte del rediseño.

## Handoff
`architect` decide: cómo se reparte la altura en compacto (el dibujo flexible
y el teclado fijo), el corte de layout para horizontal (ancho ≥ 600 px pero
poca altura), el tamaño de las teclas en horizontal, y si el fin de palabra
sigue siendo un panel dentro de la partida o una vista propia.
