# Resaltar los bloques en el tema Bloques oscuro — HU-03
Plan: [README](README.md) · Jira: [HANGMAN-22](https://fortizfe.atlassian.net/browse/HANGMAN-22) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
En Bloques oscuro la sombra sólida de las piezas (`AppPalette.dark.shadow`,
`#05050F`) casi se confunde con el fondo (`#14142A`): contraste 1,12:1. La
profundidad de 6 px no se percibe y los bloques parecen planos. Ninguna sombra
más oscura que el fondo pasa de 1,16:1 (negro puro), así que el relieve solo
puede venir de una sombra más clara que el fondo.
Éxito: en Bloques oscuro las teclas, botones y paneles se ven con relieve,
igual que en Bloques claro, sin que cambie nada en los otros tres temas.

## Historias
- **HU-03.1** Como product owner quiero que en el tema Bloques en modo oscuro los bloques resalten sobre el fondo para que no parezcan planos. — P2, web (y android/ios sin build en CI)

## Criterios de aceptación
- **Given** el tema Bloques en modo oscuro **When** se muestra cualquier pantalla con teclas, botones o paneles (`BlockPressable`, `BlockPanel`) **Then** su sombra sólida es del color del contorno (`#8C8CB8`), igual que en Bloques claro sombra y contorno comparten color.
- **Given** la paleta de Bloques oscuro **When** se comprueba su contraste **Then** sombra y fondo tienen un ratio ≥ 1,5:1, verificado por test: la sombra es el contorno y el contorno ya se prueba a 3:1 con el fondo (con `#8C8CB8` sale 5,6:1).
- **Given** Bloques claro, Papel claro o Papel oscuro **When** se usan **Then** su sombra no cambia.
- **Given** Bloques oscuro **When** se pulsa una pieza **Then** sigue hundiéndose sobre su sombra como hoy (o sin animación con reducir movimiento).

## Dependencias
Bloqueada por: — (HU-01 y HU-02 ya mergeadas) · Bloquea a: —

## Decisiones confirmadas
- Solo cambia Bloques oscuro; Bloques claro y Papel siguen igual — usuario (2026-12-22, HANGMAN-22)
- Criterio medible: sombra/fondo ≥ 1,5:1 en un test; la sombra es decorativa, el contorno ya cumple 3:1 — usuario (2026-12-22, HANGMAN-22)
- La sombra de Bloques oscuro pasa a ser el color del contorno, `#8C8CB8` — usuario (2026-12-22)
- Se trata como feature, con HU y `specs/` — usuario (2026-12-22)
- Va como HU-03 del plan de temas y HANGMAN-22 cuelga del Epic HANGMAN-21 — usuario (2026-12-22)
- Buenas prácticas: las del plan 005-temas — usuario (2026-12-22)
- Validación: test de contraste y prueba del usuario en un móvil real en modo oscuro — usuario (2026-12-22)
- Sombra y fondo actuales — `lib/ui/core/theme/app_palette.dart`; la sombra se pinta en `BlockPressable` y `BlockPanel` desde `palette.shadow`

## Buenas prácticas exigidas
- Tests: Test-First (`test-first`). Test de contraste sombra/fondo en `test/ui/core/theme/app_palette_contrast_test.dart`; los tests de widget existentes siguen en verde.
- Diseño: `flutter-architecture` + `flutter-design`; tokens solo en `lib/ui/core/theme/`.
- Accesibilidad: WCAG 2.1 AA (los contrastes de las cuatro paletas siguen en verde).
- Seguridad y privacidad: sin cambios (sin analítica ni persistencia).
- Errores y observabilidad: —
- Documentación: `CLAUDE.md` (perfil, línea de diseño: en oscuro el contorno y la sombra son claros).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Documentación actualizada
- [ ] Probado por el usuario en un móvil real en modo oscuro (preview de la PR)

## Fuera de alcance
- Cambiar la profundidad (6 px) o el grosor del contorno (3 px): solo si el nuevo color no basta para dar relieve.
- Temas nuevos o cambios en los colores de las piezas: si se quiere una paleta nueva.
- Colores de `web/`: el fondo no cambia, así que no hace falta.
- Papel oscuro: si se confirma que tiene el mismo problema, en otra HU.

## Handoff
`architect` decide si basta con cambiar el valor de `AppPalette.dark.shadow`
o si la sombra debe derivarse del contorno, y qué test fija el ratio sin
duplicar los existentes.
