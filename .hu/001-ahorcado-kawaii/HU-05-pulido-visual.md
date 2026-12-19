# Pulido visual de inicio y partida — HU-05
Plan: [README](README.md) · Jira: [HANGMAN-6](https://fortizfe.atlassian.net/browse/HANGMAN-6) · Epic: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)

## Contexto y valor
La auditoría [docs/unslop/informe-inicio-y-partida.md](../../docs/unslop/informe-inicio-y-partida.md)
encontró que el color pastel está repartido por los controles (botones, pista,
selector de idioma, borde de las teclas) y compite con el muñeco, que la palabra
es lo más pequeño del tablero y que hay medidas fuera de la rejilla de 4.
Éxito: en la portada y en la partida el color vive en el muñeco, la palabra es
lo primero que se lee y los controles comparten un único acento (rosa).

## Historias
- **HU-05.1** Como niño quiero que la portada me muestre el muñeco y dos botones claros para elegir modo sin distraerme. — P3, web
- **HU-05.2** Como niño quiero ver la palabra grande y un teclado tranquilo para centrarme en adivinar. — P3, web
- **HU-05.3** Como niño quiero que al acabar la palabra el botón para seguir jugando destaque sobre el de volver al menú. — P3, web

## Criterios de aceptación

### HU-05.1 Portada
- **Given** la portada **When** se muestra **Then** «1 jugador» y «2 jugadores» usan el mismo color de acento (rosa).
- **Given** el selector de idioma **When** un idioma está seleccionado **Then** se marca en rosa, el borde del selector es fino (tinta al 16 %, 1 px) y el foco de teclado sigue siendo un anillo de 3 px.
- **Given** la portada en español o inglés **When** se lee la frase bajo el título **Then** no lleva exclamaciones («Adivina la palabra letra a letra» / «Guess the word letter by letter»).
- **Given** ventana expandida (≥ 600 px) **When** se muestra **Then** el título mide 56 px; en compacta mantiene 40 px.
- **Given** ventana compacta **When** se muestra **Then** el margen de página es 24; en expandida es 32.

### HU-05.2 Partida
- **Given** una partida **When** se muestra el teclado **Then** las teclas sin probar tienen borde fino (tinta al 16 %, 1 px), el hueco entre teclas es 8 y el foco sigue siendo un anillo de 3 px; acierto (menta + ✓) y fallo (gris + ✗) no cambian.
- **Given** una ventana compacta de 390 px **When** se muestra el teclado **Then** caben 6 teclas por fila (margen de página 16).
- **Given** una palabra **When** se muestran los huecos **Then** cada hueco mide como mucho 56 px de ancho, la letra 32 px, el hueco entre huecos es 8 y la raya es de 4 px con puntas redondas.
- **Given** una palabra larga (12 letras) en 390 px **When** se muestran los huecos **Then** caben en una fila sin desbordar.
- **Given** fácil o medio **When** se muestra la pista **Then** va sobre fondo papel (`surface`) con borde fino, no en amarillo.
- **Given** el contador de fallos **When** cambia el número **Then** usa cifras tabulares y el corazón sigue en rosa.
- **Given** ventana expandida **When** se muestra la partida **Then** el margen de página es 32.
- **Given** texto al 200 % **When** se muestra la partida **Then** nada se desborda.

### HU-05.3 Final de palabra
- **Given** una palabra terminada **When** aparece el panel **Then** «Otra palabra» es rosa (principal, con el foco) y «Menú» es secundario: fondo papel con borde fino.
- **Given** un usuario de teclado **When** llega a «Menú» **Then** ve el anillo de foco de 3 px.

## Dependencias
Bloqueada por: — (HU-01 a HU-04 mergeadas) · Bloquea a: —

## Decisiones confirmadas
- Aplicar el informe unslop de inicio y partida — usuario (2026-12-19)
- Los dos botones de modo en rosa — usuario (2026-12-19)
- Margen móvil: 16 en partida (6 teclas por fila), 24 en portada; 32 en escritorio — usuario (2026-12-19)
- «¡Muy bien!» / «¡Casi!» conservan las exclamaciones — informe (2026-12-19)
- Historia en Jira bajo el Epic HANGMAN-1 — usuario (2026-12-19)
- El informe y sus capturas entran en la PR — usuario (2026-12-19)

## Buenas prácticas exigidas
- Tests: Test-First; widget tests de colores de botones de modo y del panel final, borde de tecla, medidas de huecos, teclas por fila en 390 px.
- Diseño: tokens solo en `lib/ui/core/theme/`; sin colores nuevos en la paleta.
- Accesibilidad: contraste AA (el test de paleta sigue en verde), foco visible, objetivos ≥ 48 px, texto al 200 %.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] format, analyze y test en verde en local y en CI
- [ ] Capturas después del cambio revisadas frente al informe

## Fuera de alcance
- Pantallas de dificultad y de dos jugadores (preparación, traspaso, marcador, final) — una HU propia si se quieren alinear; su tablero de juego sí cambia porque comparte widgets.
- Quitar la palabra repetida del panel final — si se valora tras ver el cambio.
- Revisión del tema oscuro en capturas — junto con la HU anterior.

## Handoff
Tarea pequeña: plan ligero en el chat, sin `specs/`.
