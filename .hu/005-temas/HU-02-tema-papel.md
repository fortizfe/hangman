# Crear el tema «Papel» de cartulina recortada — HU-02
Plan: [README](README.md) · Jira: [HANGMAN-19](https://fortizfe.atlassian.net/browse/HANGMAN-19) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
Tras HU-01, el niño puede elegir tema y modo desde la portada, pero solo
existe Bloques. Esta HU añade el tema «Papel», basado en la propuesta
«B · Papel» de `docs/temas-futuros.md`: capas de cartulina con sombra corta,
teclas que se hunden, un estilo cálido de libro infantil.
Éxito: Papel aparece como segunda opción del control de HU-01 y, al elegirla,
toda la app cambia a Papel en claro y oscuro, sin scroll en la matriz.

## Historias
- **HU-02.1** Como niño o niña que juega quiero un tema de papel recortado, con piezas de cartulina, para jugar con un estilo cálido de libro infantil distinto de «Bloques». — P2, web (y android/ios)

## Criterios de aceptación
Matriz: `supportedDevices` y `belowRange`; texto al 100 %, ES y EN. Paletas y
medidas: la propuesta B de `docs/temas-futuros.md`.

- **Given** el panel de tema de HU-01 **When** se abre **Then** Papel aparece como opción de estilo, con su nombre traducido y su tecla de muestra, y al elegirla toda la app cambia a Papel al instante.
- **Given** el tema Papel en modo claro **When** se muestra cualquier pantalla (portada, partida de 1 y 2 jugadores, fin de partida) **Then** usa la paleta clara de la propuesta B y la tipografía Baloo 2 incluida en el bundle. Las teclas son blancas, con radio 12 y sombra sólida de 3 px; los botones tienen radio 20 y sombra de 5 px; los huecos de la palabra son fichas blancas, las piezas llevan un contorno fino de papel de 2 px (≥ 3:1 con el fondo) y se hunden al pulsarlas. La tecla acertada es verde (#23786A, texto blanco) y conserva sus marcas ✓ / ✗.
- **Given** el tema Papel en modo oscuro **When** se muestra cualquier pantalla **Then** usa la paleta oscura de la propuesta B, con texto ≥ 4.5:1 y contornos de piezas ≥ 3:1 en ambos modos.
- **Given** el tema Papel durante una partida **When** el jugador falla **Then** el dibujo avanza a la siguiente de las 12 fases con el estilo de papel: tiras verde azulado sobre un montículo de hierba, cuerda mostaza y un niño con bufanda, todo con sombra de papel. Al perder, el niño se duerme.
- **Given** el tema Papel en la portada **When** un lector de pantalla llega al dibujo **Then** oye «Un niño sonriente con bufanda mostaza, junto a una horca de tiras de papel sobre la hierba» / «A smiling child with a mustard scarf, next to a gallows made of paper strips on the grass».
- **Given** el tema Papel **When** se muestra cualquier pantalla **Then** el fondo es el menta liso de la paleta; las colinas y el sol solo aparecen dentro del dibujo (el montículo).
- **Given** el tema Papel **When** las pantallas se prueban en los viewports de `supportedDevices` y `belowRange` **Then** pasan `expectNoScroll` y `expectControlsInside`.
- **Given** reducir movimiento **When** se pulsa una pieza **Then** no anima el hundimiento.
- **Given** el tema Papel **When** se cambia de nuevo a Bloques **Then** toda la app vuelve a Bloques sin diferencias respecto a hoy.

## Dependencias
Bloqueada por: HU-01 (el control de tema donde se añade Papel) · Bloquea a: —

## Decisiones confirmadas
- Se basa en la propuesta «B · Papel» de `docs/temas-futuros.md` — usuario (2026-12-21)
- Claro y oscuro, siguiendo el modo de HU-01 — usuario (2026-12-21)
- Verificación con tests (matriz, contraste, movimiento reducido) y prueba en móvil real — usuario (2026-12-21)
- Papel se desarrolla después del selector y se añade como opción — usuario (2026-12-21)
- Las piezas llevan un contorno fino de 2 px en un tono de la paleta para cumplir 3:1 (la maqueta no tiene contorno) — usuario (2026-12-21)
- Colinas y montículo solo dentro del dibujo; fondo de pantalla liso — usuario (2026-12-21)
- Baloo 2 variable incluida en el bundle desde el repo oficial google/fonts (OFL) — usuario (2026-12-21)
- Una rama y una PR para toda la HU, con un commit por tarea — usuario (2026-12-21)
- Los colores que la maqueta no define (opción marcada, marcador 2J, confeti, error, foco) se derivan de la paleta B con su contraste medido y se enseñan en el plan — usuario (2026-12-21)
- Las teclas conservan las marcas ✓ / ✗ (nunca solo color) — usuario (2026-12-21)
- Descripción del dibujo para lectores de pantalla: la del criterio de arriba — usuario (2026-12-21)
- Fuente de colores y geometría: maqueta `OpcionB-Papel` del artifact «Ahorcado — 4 propuestas de rediseño» — `docs/temas-futuros.md`

## Buenas prácticas exigidas
- Tests: Test-First (`test-first`). Widget del tema en la matriz, en claro y oscuro, con `meetsGuideline`, `expectNoScroll`, `expectControlsInside`; unit de la lista de temas.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero; tokens solo en `lib/ui/core/theme/`; Baloo 2 incluida en el bundle (sin Google Fonts en tiempo de ejecución).
- Accesibilidad: WCAG 2.1 AA.
- Seguridad y privacidad: sin analítica ni persistencia.
- Errores y observabilidad: —
- Documentación: `CLAUDE.md` (perfil: temas disponibles) y `docs/temas-futuros.md` (B pasa a implementado).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Documentación actualizada
- [ ] Probado por el usuario en un móvil real, en claro y oscuro

## Fuera de alcance
- Recordar el tema entre visitas.
- Colores de `web/` (theme-color, manifest) e iconos en versión Papel.
- Temas «A · Cristal» y «C · Constelación».
- Colinas animadas o efectos de papel extra.

## Handoff
`architect` decide, con HU-01 ya mergeada: cómo se expresa Papel en los tokens
(`AppPalette` u otra extensión) y qué piezas comparte con Bloques
(`BlockPressable`, `LetterKey`, `BlockPanel`); el pintor del dibujo de papel
frente a `block_hangman_painter.dart`; cómo se incluye Baloo 2 en el bundle y
su licencia; y cómo se mantiene el sin-scroll con las medidas de papel.
