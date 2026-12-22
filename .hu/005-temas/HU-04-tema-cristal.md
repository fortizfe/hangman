# Crear el tema «Cristal» de superficies translúcidas — HU-04
Plan: [README](README.md) · Jira: [HANGMAN-23](https://fortizfe.atlassian.net/browse/HANGMAN-23) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
El panel «Tema» ofrece Bloques y Papel. Esta HU añade «Cristal», basado en la
propuesta «A · Cristal» de `docs/temas-futuros.md`: cielo con nubes, piezas
translúcidas y botones píldora.
Éxito: Cristal es la tercera opción del panel y, al elegirla, toda la app
cambia en claro y oscuro, sin scroll en la matriz.

## Historias
- **HU-04.1** Como niño o niña que juega quiero elegir el tema «Cristal» para jugar con un estilo luminoso y tranquilo, distinto de Bloques y Papel. — P2, web (y android/ios sin build en CI)

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Cristal (tercera opción, con nombre ES/EN y tecla de muestra) **Then** toda la app cambia al instante, en claro y en oscuro: cielo con nubes fijas, superficies translúcidas sin desenfoque, contorno fino, botones píldora y tipografía Nunito incluida en la app.
- **Given** el tema Cristal **When** pulso una tecla o un botón **Then** se encoge ligeramente; con reducir movimiento activado, no se anima (se atenúa, como en los otros temas).
- **Given** una partida con el tema Cristal **When** fallo **Then** el dibujo avanza por las mismas 12 fases con trazo redondeado, cuerda coral y personaje de cuerpo azul, que al perder se duerme.
- **Given** la portada con el tema Cristal **When** un lector de pantalla llega al dibujo **Then** lee «Un personaje sonriente de cuerpo azul, junto a una horca de trazo redondeado» / «A smiling character with a blue body, next to a gallows drawn with rounded lines».
- **Given** el tema Cristal en claro u oscuro **When** se muestra cualquier pantalla en los dispositivos soportados **Then** no hay scroll, el texto tiene contraste ≥ 4,5:1 y los contornos de las piezas ≥ 3:1.
- **Given** el tema Cristal **When** se abre un diálogo (panel «Tema», salir de la partida) **Then** su fondo es opaco.
- **Given** Bloques o Papel **When** se usan **Then** se ven igual que hoy.

## Dependencias
Bloqueada por: — (HU-01 y HU-02 ya mergeadas) · Bloquea a: —

## Decisiones confirmadas
- Propuesta A completa: paletas, Nunito y dibujo propio — usuario (2026-12-22)
- Translúcido sin blur; contorno fino ≥ 3:1; cielo con nubes fijas — usuario (2026-12-22)
- La pieza se encoge al pulsarla — usuario (2026-12-22)
- Colores que no cumplen se ajustan; los que faltan se derivan: sol, menta y coral suaves — usuario (2026-12-22)
- Diálogos opacos — usuario (2026-12-22)
- La pieza nueva del dibujo cae con rebote, como en Bloques y Papel — usuario (2026-12-22)
- Feature de una HU, con las buenas prácticas de Papel — usuario (2026-12-22)
- Fuente de colores y geometría: maqueta «Opción A · Cristal» del artifact «Ahorcado — 4 propuestas de rediseño» — `docs/temas-futuros.md`

## Buenas prácticas exigidas
Las del plan (ver [README](README.md)): Test-First, matriz de dispositivos,
WCAG 2.1 AA, tokens solo en `lib/ui/core/theme/`, una clase por fichero, fuente
incluida en el bundle, nada persistido. Documentación: `CLAUDE.md` y
`docs/temas-futuros.md` (A pasa a implementado).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Documentación actualizada
- [ ] Probado por el usuario en un móvil real, en claro y oscuro

## Fuera de alcance
- Desenfoque real (blur): si el cristal translúcido no convence y el rendimiento en móviles lo permite.
- Nubes animadas: si se quiere más vida en el fondo.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos en versión Cristal: si desentonan con el tema.
- Tema «Constelación»: en su propia historia (HANGMAN-24).

## Handoff
Diseño en `specs/017-tema-cristal/`.
