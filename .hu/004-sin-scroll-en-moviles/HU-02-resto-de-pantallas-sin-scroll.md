# Resto de pantallas sin scroll y rango soportado documentado — HU-02
Plan: [README](README.md) · Jira: [HANGMAN-18](https://fortizfe.atlassian.net/browse/HANGMAN-18) · Epic: [HANGMAN-16](https://fortizfe.atlassian.net/browse/HANGMAN-16)

## Contexto y valor
Tras HU-01, la partida cabe entera en todo el rango soportado. Quedan
pantallas que todavía hacen scroll en él: la configuración de 2 jugadores
(375×553: +43 px; 360×560: +98 px) y el inicio en horizontal bajo (852×330:
+6 px). Además, el turno («Estoy listo/a»), el fin de partida 2J y el diálogo
de salir no se han medido en móviles bajos. Con esta HU, ninguna pantalla de
la app hace scroll en el rango, y el rango queda escrito en el perfil del
proyecto para que las pantallas futuras lo respeten.
Éxito: la matriz de viewports de HU-01 pasa en todas las pantallas de la app,
y `CLAUDE.md` declara el rango.

## Historias
- **HU-02.1** Como niños que preparan una partida a dos en un móvil pequeño queremos escribir los nombres y elegir los puntos sin desplazar la pantalla, para empezar enseguida. — P2, web (y android/ios)
- **HU-02.2** Como niño que usa la app en un móvil en horizontal o pequeño quiero que el inicio, el cambio de turno, el final de la partida a dos y el aviso de salir se vean enteros, para no tener que buscar los botones. — P2, web (y android/ios)
- **HU-02.3** Como desarrollador del proyecto quiero el rango sin scroll escrito en el perfil y comprobado en los tests, para que una pantalla nueva no lo rompa. — P2

## Criterios de aceptación
Rango y matriz: los de HU-01 (vertical ≥ 360×540, horizontal ≥ 640×320, tablets; texto al 100 %; ES y EN).

### HU-02.1 — Configuración 2J
- **Given** cualquier viewport de la matriz **When** se abre la configuración de 2 jugadores **Then** no hay scroll vertical ni horizontal, no hay desbordamiento y todos los controles quedan dentro del `SafeArea`.
- **Given** un móvil bajo **When** se enfoca un campo de nombre **Then** el resto de la pantalla no se corta (con el teclado del sistema abierto se permite el scroll para ver el campo).
- **Given** un móvil alto o una tablet **When** se abre la configuración **Then** se ve como hoy.

### HU-02.2 — Inicio, turno, fin de partida 2J y diálogo de salir
- **Given** cualquier viewport de la matriz, incluido 852×330 y 640×320 **When** se abre el inicio **Then** no hay scroll y el título, el dibujo y los botones de modo se ven enteros.
- **Given** cualquier viewport de la matriz **When** se muestra el turno («Estoy listo/a» / «I'm ready») **Then** no hay scroll y el botón queda dentro del `SafeArea`.
- **Given** cualquier viewport de la matriz **When** se muestra el fin de partida 2J (con el confeti) **Then** no hay scroll y sus botones quedan dentro del `SafeArea`.
- **Given** cualquier viewport de la matriz **When** se abre el diálogo de salir de la partida 2J **Then** el diálogo cabe sin scroll y sus botones se ven enteros.
- **Given** la pantalla de dificultad y la de escribir la palabra (2J) **When** se recorre la matriz **Then** siguen sin scroll (hoy ya cumplen; el test lo vigila).

### HU-02.3 — Rango documentado y vigilado
- **Given** `CLAUDE.md` **When** se lee el perfil **Then** declara el rango sin scroll (vertical ≥ 360×540, horizontal ≥ 640×320, texto al 100 %) y el helper de tests que lo comprueba.
- **Given** la suite de tests **When** una pantalla de la app hace scroll en un viewport del rango **Then** algún test falla e indica la pantalla y el viewport.

### Comunes
- **Given** el texto al 200 % **When** se abre cualquiera de estas pantallas **Then** no hay desbordamiento; se permite el scroll.
- **Given** un viewport por debajo del rango **When** se abre cualquiera de estas pantallas **Then** no hay desbordamiento y, si hace falta, hace scroll.
- **Given** los viewports de la matriz, en claro y oscuro **When** se abren estas pantallas **Then** se pasa `meetsGuideline`.
- **Given** un teclado físico en web **When** se navega con Tab **Then** el orden de foco no cambia respecto a hoy.
- **Given** reducir movimiento **Then** no se añade ninguna animación.

## Dependencias
Bloqueada por: HU-01 (matriz de viewports de los tests, criterio de pantalla baja) · Bloquea a: —

## Decisiones confirmadas
- Rango: vertical ≥ 360×540 y horizontal ≥ 640×320, con el texto al 100 % — usuario (2026-12-20)
- Texto ampliado: se permite el scroll — usuario (2026-12-20)
- El rango se documenta en `CLAUDE.md` — usuario (2026-12-20, buenas prácticas del plan)
- En móviles altos y tablets las pantallas se ven como hoy — usuario (2026-12-20, concesiones solo en pantallas bajas)
- Medición de partida: configuración 2J, +43/+98 px a 375×553/360×560; inicio, +6 px a 852×330 — prueba de medición del 2026-12-20 (README del plan)

## Buenas prácticas exigidas
- Tests: Test-First. La matriz de HU-01 aplicada a inicio, dificultad, configuración 2J, escribir palabra, turno, fin de partida 2J y diálogo de salir, con `expectNoScroll`, `expectControlsInside` y `meetsGuideline` en claro y oscuro; texto al 200 %; un viewport por debajo del rango.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero; reutilizar lo que cree HU-01 para las pantallas bajas; tokens en `lib/ui/core/theme/`.
- Accesibilidad: WCAG 2.1 AA; objetivos ≥ 48 px.
- Seguridad: —
- Errores y observabilidad: —
- Documentación: `CLAUDE.md` (perfil: rango sin scroll y helper de tests).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] `CLAUDE.md` actualizado con el rango
- [ ] Probado por el usuario en un móvil real en el navegador, en vertical y en horizontal

## Fuera de alcance
- La partida 1J y 2J: HU-01.
- Sin scroll con el teclado del sistema abierto: el teclado tapa media pantalla; se permite el scroll para ver el campo.
- Viewports por debajo del rango.
- Pantallas de carga y error de palabras: son puntuales y ya centran su contenido; entrarían si se vieran cortadas.

## Handoff
`architect` decide: cómo compacta la configuración 2J en pantallas bajas
(huecos, tamaño del dibujo o del título, disposición de los puntos); qué cede
el inicio en horizontal bajo; si turno, fin de partida 2J y diálogo de salir
necesitan cambios o solo tests; y cómo se aplica la matriz a todas las
pantallas sin duplicar código de test.
