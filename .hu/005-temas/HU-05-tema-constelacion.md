# Crear el tema «Constelación» de cielo estrellado — HU-05
Plan: [README](README.md) · Jira: [HANGMAN-24](https://fortizfe.atlassian.net/browse/HANGMAN-24) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
El panel «Tema» ofrece Bloques, Papel y Cristal. Esta HU añade «Constelación»,
basado en la propuesta «C · Constelación» de `docs/temas-futuros.md`: cielo
nocturno (amanecer lila en claro) y un dibujo de estrellas unidas por líneas.
Éxito: Constelación es la cuarta opción del panel y, al elegirla, toda la app
cambia en claro y oscuro, sin scroll en la matriz.

## Historias
- **HU-05.1** Como niño o niña que juega quiero elegir el tema «Constelación» para jugar bajo un cielo estrellado y sereno, distinto de los demás temas. — P2, web (y android/ios sin build en CI)

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Constelación (cuarta opción, con nombre ES/EN y tecla de muestra) **Then** toda la app cambia al instante: cielo nocturno en oscuro y amanecer lila en claro, con estrellas fijas de fondo (muy tenues en claro), teclas de borde fino, botones píldora y tipografía Lexend incluida en la app.
- **Given** el tema Constelación **When** pulso una tecla o un botón **Then** se encoge ligeramente; con reducir movimiento activado, no se anima (se atenúa, como en los otros temas).
- **Given** una partida con el tema Constelación **When** fallo **Then** se enciende en su sitio, con un fundido corto y sin caer, la siguiente de las mismas 12 fases del dibujo, hecho de estrellas unidas por líneas finas; al perder, el personaje se duerme.
- **Given** la portada con el tema Constelación **When** un lector de pantalla llega al dibujo **Then** lee «Un personaje sonriente hecho de estrellas, junto a una horca dibujada como una constelación» / «A smiling character made of stars, next to a gallows drawn as a constellation».
- **Given** el tema Constelación en claro u oscuro **When** se muestra cualquier pantalla en los dispositivos soportados **Then** no hay scroll, el texto tiene contraste ≥ 4,5:1 (también sobre una estrella del fondo) y los contornos de las piezas y las líneas y estrellas del dibujo ≥ 3:1.
- **Given** el panel «Tema» con cuatro estilos **When** se abre en cualquier dispositivo soportado, con cualquier estilo elegido y en ES o EN **Then** cabe sin scroll.
- **Given** Bloques, Papel o Cristal **When** se usan **Then** se ven y se mueven igual que hoy; solo el panel se compacta en ventanas bajas.

## Dependencias
Bloqueada por: — (HU-01 a HU-04 ya mergeadas) · Bloquea a: —

## Decisiones confirmadas
- Feature de una HU, una sola PR — usuario (2026-12-22)
- El panel se compacta solo en ventanas bajas y conserva nombres y teclas de muestra — usuario (2026-12-22)
- Fondo solo con estrellas, sin la luna de la maqueta — usuario (2026-12-22)
- Piezas en oro, menta y coral suaves — usuario (2026-12-22)
- La fase nueva se enciende con un fundido, sin caer — HANGMAN-24
- Colores que no cumplen se ajustan; los que faltan se derivan — HANGMAN-24
- Se paga aquí la deuda de `HangmanDrawing`: descripción, pintor y animación juntos — review de la PR #19
- Fuente de colores y geometría: maqueta «Opción C · Constelación» del artifact «Ahorcado — 4 propuestas de rediseño» — `docs/temas-futuros.md`

## Buenas prácticas exigidas
Las del plan (ver [README](README.md)): Test-First, matriz de dispositivos,
WCAG 2.1 AA, tokens solo en `lib/ui/core/theme/`, una clase por fichero, fuente
incluida en el bundle, nada persistido. Documentación: `CLAUDE.md` y
`docs/temas-futuros.md` (C pasa a implementado).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Documentación actualizada
- [ ] Probado por el usuario en un móvil real, en claro y oscuro

## Fuera de alcance
- Estrellas animadas en el fondo: si se quiere más vida en el cielo.
- Luna: si el cielo queda soso.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos en versión Constelación: si desentonan con el tema.

## Handoff
Diseño en `specs/018-tema-constelacion/`.
