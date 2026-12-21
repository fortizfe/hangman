# Elegir tema y modo claro/oscuro desde la portada — HU-01
Plan: [README](README.md) · Jira: [HANGMAN-20](https://fortizfe.atlassian.net/browse/HANGMAN-20) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
Hoy la app tiene un solo aspecto («Bloques») y el modo claro u oscuro lo
decide el sistema: `MaterialApp.router` en `lib/app/app.dart` pasa `theme` y
`darkTheme` y no fija `themeMode`. El niño no puede cambiar ni lo uno ni lo
otro. Con esta HU, la portada tiene un botón «Tema» que abre un panel donde
elegir el estilo y el modo. Por ahora solo hay un estilo (Bloques), pero el
control está pensado para que se añadan más (HU-02 añade Papel).
Éxito: desde la portada se cambia el modo y toda la app lo respeta durante la
visita; el panel pasa la matriz de dispositivos sin scroll.

## Historias
- **HU-01.1** Como niño o niña que juega quiero elegir el modo claro u oscuro (o dejarlo en automático) desde la portada para jugar con la luz que me resulta cómoda. — P1, web (y android/ios)
- **HU-01.2** Como niño o niña que juega quiero un control para elegir el tema, con más opciones en el futuro, para cambiar el estilo del juego cuando haya más de uno. — P1, web (y android/ios)

## Criterios de aceptación
Matriz: `supportedDevices` y `belowRange` de `test/helpers/devices.dart`;
texto al 100 %, ES y EN.

### HU-01.1 — Modo claro / oscuro / automático
- **Given** la portada **When** se abre **Then** hay un botón «Tema» / «Theme» en la barra superior, junto al de idioma y el de sonido, de 48 px o más.
- **Given** el panel abierto por primera vez **When** se muestra la fila de modo **Then** ofrece Auto, Claro y Oscuro, con Auto marcado.
- **Given** el sistema en oscuro **When** se elige Claro **Then** toda la app se ve en claro al instante y sigue así en el resto de pantallas hasta que se cambie o se recargue.
- **Given** el sistema en claro **When** se elige Oscuro **Then** toda la app se ve en oscuro al instante, con la misma persistencia en la visita.
- **Given** Claro u Oscuro elegido **When** se elige Auto **Then** la app vuelve a seguir al sistema.
- **Given** la app recargada o abierta de nuevo **When** se abre la portada **Then** el modo es Auto (no se guarda nada).

### HU-01.2 — Control de tema ampliable
- **Given** el panel abierto **When** se muestra la fila de estilo **Then** ofrece una sola opción, Bloques (nombre traducido ES/EN, con una tecla de muestra pintada con ese tema, en el modo activo), marcada.
- **Given** Bloques marcado **When** se toca **Then** no cambia nada y sigue marcado.
- **Given** la lista de temas de la app **When** se añade un tema a esa lista **Then** aparece como opción en la fila de estilo, con su nombre y su tecla de muestra, sin tocar el código del panel (un test lo comprueba con un tema de prueba).
- **Given** varias opciones de estilo **When** no caben en una línea **Then** pasan a otra sin recortarse ni producir scroll horizontal.

### Panel
- **Given** el panel abierto **When** se toca una opción **Then** se aplica al instante, sin botón de confirmar.
- **Given** el panel abierto **When** se pulsa «Listo», se toca fuera o se pulsa Esc **Then** se cierra y el foco vuelve al botón «Tema».
- **Given** el panel abierto **When** cambia el idioma del sistema o de la app **Then** las etiquetas se muestran en el idioma activo (ES/EN).

### Comunes
- **Given** cualquier viewport de la matriz, en claro y oscuro **When** la portada tiene el panel abierto **Then** no hay scroll vertical ni horizontal, no hay desbordamiento y todos los controles quedan dentro del `SafeArea`.
- **Given** un viewport por debajo del rango o el texto al 200 % **When** se abre el panel **Then** no hay desbordamiento y, si hace falta, el panel hace scroll.
- **Given** un teclado físico en web **When** se navega con Tab **Then** cada opción es alcanzable, se activa con Enter o Espacio y el foco queda dentro del panel mientras está abierto.
- **Given** un lector de pantalla **When** se recorre el panel **Then** cada fila se lee como un grupo con su nombre («Estilo», «Modo»), y cada opción anuncia su nombre y si está marcada.
- **Given** las opciones del panel **Then** miden 48 px o más y pasan `meetsGuideline` de contraste y tamaño en claro y oscuro.
- **Given** reducir movimiento **When** se abre o se cierra el panel **Then** no hay animación.
- **Given** la portada **When** se mide en la matriz con el panel cerrado **Then** sigue sin scroll y su aspecto es el de hoy, salvo el botón nuevo en la barra.

## Dependencias
Bloqueada por: — · Bloquea a: HU-02 (añade Papel como opción del control)

## Decisiones confirmadas
- Botón «Tema» / «Theme» en la barra de la portada, que abre un panel — usuario (2026-12-21)
- Estilo y modo en el mismo panel; modo con Auto / Claro / Oscuro y Auto al entrar — usuario (2026-12-21)
- Se aplica al instante; «Listo», tocar fuera o Esc cierran el panel — usuario (2026-12-21)
- Nombre traducido y tecla de muestra por cada estilo — usuario (2026-12-21)
- Solo Bloques es elegible por ahora; el control admite más de dos temas a futuro — usuario (2026-12-21)
- Nada se guarda entre visitas — `CLAUDE.md` (Privacy)
- Rol: niño o niña que juega — usuario (2026-12-21)
- El estado en memoria sigue el patrón de `LocaleViewModel` (`lib/ui/core/view_models/`) — fichero

## Buenas prácticas exigidas
- Tests: Test-First (`test-first`). Unit del view model del tema; widget del botón y del panel en la matriz (claro y oscuro), con `meetsGuideline`, `expectNoScroll`, `expectControlsInside`, foco y `Semantics`; un test con un tema de prueba que demuestre que la lista es ampliable.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero, KISS/YAGNI (nada de registro ni plugins más allá de una lista de temas); reutilizar `BlockChoice`, `BlockPanel`, `AppTopBar`.
- Accesibilidad: WCAG 2.1 AA.
- Seguridad y privacidad: sin analítica, cookies ni persistencia.
- Errores y observabilidad: —
- Documentación: `CLAUDE.md` (perfil: selector de tema y modo; nada persistido).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] `CLAUDE.md` actualizado
- [ ] Probado por el usuario en un móvil real en el navegador, en vertical y en horizontal

## Fuera de alcance
- Cualquier tema distinto de Bloques: HU-02 añade Papel.
- Recordar la elección entre visitas.
- Cambiar el tema desde la partida u otras pantallas.
- Colores de `web/` (theme-color) según el tema elegido.
- Una pantalla de ajustes aparte: el panel basta.

## Handoff
`architect` decide: dónde vive el estado (un view model como `LocaleViewModel`
o ampliarlo) y cómo `App` construye `theme`, `darkTheme` y `themeMode` a partir
de él; cómo se modela la lista de temas para que añadir uno (HU-02) sea añadir
un elemento (nombre, builder del `ThemeData`, tecla de muestra); si el panel es
un diálogo con `BlockPanel`; dónde queda el botón «Tema» en la barra compacta
y la expandida sin romper el sin-scroll; el icono y la `Semantics` del botón.
