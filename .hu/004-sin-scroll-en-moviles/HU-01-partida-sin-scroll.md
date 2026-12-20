# Partida sin scroll en móviles bajos (1 y 2 jugadores) — HU-01
Plan: [README](README.md) · Jira: [HANGMAN-17](https://fortizfe.atlassian.net/browse/HANGMAN-17) · Epic: [HANGMAN-16](https://fortizfe.atlassian.net/browse/HANGMAN-16)

## Contexto y valor
La partida es la pantalla donde el niño pasa el tiempo, y es la única que
hace scroll en móviles corrientes: en un iPhone SE en Safari (375×553) le
sobran 151 px en 1 jugador y 230 px en 2 jugadores, y en un Android pequeño
en Chrome (360×560), 144 y 207 px. Así parte del teclado queda fuera de la
pantalla y hay que desplazarse para pulsar una letra. Con esta HU, la partida
cabe entera en todo el rango soportado y el niño ve el dibujo, la palabra y
todas las letras a la vez.
Éxito: en la matriz de viewports del rango (vertical ≥ 360×540, horizontal
≥ 640×320), la partida de 1J y la de 2J no hacen scroll ni se
desbordan, y en los móviles altos y las tablets se ven como hoy.

## Historias
- **HU-01.1** Como niño que juega solo en un móvil pequeño quiero ver todo el teclado, la palabra y el dibujo sin desplazar la pantalla, para jugar sin perder letras de vista. — P1, web (y android/ios)
- **HU-01.2** Como niños que juegan a dos en un móvil pequeño queremos ver el marcador, la palabra y el teclado sin desplazar la pantalla, para turnarnos sin liarnos. — P1, web (y android/ios)

## Criterios de aceptación
Rango soportado: vertical ≥ 360×540; horizontal ≥ 640×320. Matriz
mínima de los tests: 360×540, 360×560, 375×553, 360×680, 393×659, 412×780,
375×812, 393×852 (con su `SafeArea`), 440×956; horizontal 640×320, 720×320,
800×320, 667×375, 852×330 y 852×393 (con su `SafeArea`); tablets 744×1133, 1133×744, 820×1180,
1180×820. Texto al 100 %, ES y EN.

### HU-01.1 — Partida de 1 jugador
- **Given** cualquier viewport de la matriz **When** empieza una palabra de 12 letras en fácil (con la categoría visible) **Then** no hay scroll vertical ni horizontal, no hay desbordamiento y todos los controles quedan dentro del `SafeArea`.
- **Given** cualquier viewport de la matriz **When** se juega en medio, antes y después de pedir la pista **Then** se cumple lo mismo, con el botón de pista y con la pista visible.
- **Given** cualquier viewport de la matriz **When** se juega en difícil **Then** se cumple lo mismo.
- **Given** cualquier viewport de la matriz **When** la palabra termina (ganada o perdida) y se muestra el panel final **Then** no hay scroll y sus botones quedan dentro del `SafeArea`.
- **Given** un móvil bajo en vertical (360-375 px de ancho) **When** se muestra el teclado **Then** las teclas miden 48 px y hay 7 por fila (4 filas en ES y en EN).
- **Given** un móvil bajo **When** no cabe todo con el dibujo a su tamaño mínimo actual **Then** el dibujo se encoge, con un mínimo de unos 110-120 px, y se sigue viendo entero y centrado.
- **Given** un móvil en horizontal bajo (< 500 px de alto) **When** se juega **Then** «Te quedan N fallos» / «N misses left» va en la barra superior, y el lector de pantalla lo lee igual que hoy y anuncia cada fallo.
- **Given** un móvil en vertical (bajo o alto) **When** se juega **Then** los fallos restantes siguen debajo de la barra, como hoy.
- **Given** un móvil alto (393×852, 412×915, 440×956) **When** se juega **Then** el teclado, el dibujo y los fallos restantes se ven como hoy.
- **Given** una tablet o el layout expandido **When** se juega **Then** se ve como hoy y sin scroll.

### HU-01.2 — Partida de 2 jugadores
- **Given** cualquier viewport de la matriz **When** el segundo jugador adivina una palabra de 12 letras **Then** no hay scroll vertical ni horizontal, no hay desbordamiento y todos los controles quedan dentro del `SafeArea`.
- **Given** cualquier viewport de la matriz **When** termina la palabra y se muestra el panel de fin de ronda **Then** no hay scroll y sus botones quedan dentro del `SafeArea`.
- **Given** un móvil bajo **When** se muestra el marcador **Then** se ve en una sola fila con los dos nombres, sus puntos y quién adivina, y el lector de pantalla lo lee con la misma información que las dos tarjetas de hoy.
- **Given** un nombre largo (el máximo que admite la configuración) **When** el marcador va en una fila **Then** el nombre se recorta con puntos suspensivos sin desbordar, y el lector de pantalla lee el nombre completo.
- **Given** un móvil alto o una tablet **When** se juega **Then** el marcador se ve con las dos tarjetas de hoy.
- Los criterios de teclado, dibujo y fallos restantes de HU-01.1 también se cumplen en 2J.

### Comunes
- **Given** el texto al 200 % en cualquier viewport **When** se juega en 1J o 2J **Then** no hay desbordamiento ni teclas cortadas; se permite el scroll.
- **Given** un viewport por debajo del rango (320×568, 568×320, 800×290) **When** se juega **Then** no hay desbordamiento y, si hace falta, la columna hace scroll como hoy.
- **Given** los viewports de la matriz, en claro y oscuro **When** se juega **Then** se pasa `meetsGuideline` (objetivos de 48 px en Android e iOS, etiquetas y contraste de texto), también con los fallos en la barra y el marcador en una fila.
- **Given** un teclado físico en web **When** se juega en un móvil bajo **Then** las letras siguen funcionando y el foco no cambia respecto a hoy.
- **Given** reducir movimiento **When** cambia de tamaño la ventana (girar el móvil) **Then** el layout se recoloca sin animación de movimiento.
- **Given** se gira el móvil a mitad de partida **When** cambia el layout **Then** la partida (letras probadas, fallos, pista, marcador) no cambia.

## Dependencias
Bloqueada por: — · Bloquea a: HU-02 (reutiliza la matriz de viewports de los tests)

## Decisiones confirmadas
- Rango: vertical ≥ 360×540 y horizontal ≥ 640×320, con el texto al 100 % — usuario (2026-12-20); el ancho mínimo en horizontal, tras medir que 568×320 no cabe ni sin dibujo — usuario (2026-12-20, diseño)
- Teclado más denso en pantallas bajas: teclas de 48 px y 7 columnas en 360-375 px; nunca menos de 48 px — usuario (2026-12-20)
- Dibujo más pequeño en pantallas bajas, con un mínimo de unos 110-120 px — usuario (2026-12-20)
- Fallos restantes en la barra superior solo en horizontal bajo; en vertical no hace falta (medido: a 360×540 cabe sin moverlos) — usuario (2026-12-20, diseño)
- Marcador 2J en una fila, solo en pantallas bajas — usuario (2026-12-20)
- Texto ampliado: se permite el scroll — usuario (2026-12-20)
- El layout compacto ya reparte la altura con `FillColumn` (dibujo con mínimo) — `lib/ui/core/widgets/game_compact_layout.dart`
- Columnas del teclado según el ancho, teclas de 48 a 56 px — `lib/ui/core/widgets/letter_keyboard.dart`
- Matriz de tests sobre los helpers que ya existen (`setPhone`, `expectNoScroll`, `expectControlsInside`) — `test/helpers/`

## Buenas prácticas exigidas
- Tests: Test-First. Un helper de la matriz de viewports en `test/helpers/`. Tests de widget de la partida 1J (fácil, medio antes y después de la pista, difícil, fin) y 2J (adivinar, fin de ronda) en toda la matriz, con `expectNoScroll` y `expectControlsInside`; teclado (7 columnas de 48 px a 360 y 375 px de ancho); `meetsGuideline` en claro y oscuro; texto al 200 %; un viewport por debajo del rango sin desbordamiento. Los tests actuales del iPhone 16 se mantienen.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero; reutilizar `FillColumn`, `AppTopBar`, `MissesLeft` y `Scoreboard`; umbrales y medidas como tokens en `lib/ui/core/theme/`.
- Accesibilidad: WCAG 2.1 AA; objetivos ≥ 48 px; contraste AA del marcador en una fila y de los fallos en la barra; `Semantics` sin pérdida de información.
- Seguridad: —
- Errores y observabilidad: —
- Documentación: comentarios de clase de los layouts actualizados (qué cede en pantallas bajas).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Probado por el usuario en un móvil real en el navegador, en vertical y en horizontal

## Fuera de alcance
- Las demás pantallas (configuración 2J, inicio en horizontal, turno, fin de partida 2J, diálogo de salir): HU-02.
- Viewports por debajo del rango: siguen con scroll; entrarían si hubiera quejas.
- Teclado QWERTY u otra disposición: el alfabético es parte del diseño para niños; entraría si se pidiera.
- Rediseñar el layout expandido ancho o las tablets: hoy ya caben.

## Handoff
`architect` decide: cómo se define «pantalla baja» en vertical (umbral fijo
de altura o «no cabe con el diseño actual») y dónde vive ese cálculo; cómo
reparte la altura `GameCompactLayout`/`FillColumn` (mínimo del dibujo
adaptable); cómo consigue `LetterKeyboard` 7 columnas de 48 px a 360 px (hueco
y margen lateral); cómo entra `MissesLeft` en `AppTopBar` sin duplicar el
anuncio; el diseño del marcador en una fila (¿variante de `Scoreboard` o un
widget nuevo?); y cómo se ajusta el layout horizontal para 568×320 y 852×330.
