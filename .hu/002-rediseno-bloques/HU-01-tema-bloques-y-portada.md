# Tema Bloques y portada lista para iPhone — HU-01
Plan: [README](README.md) · Jira: [HANGMAN-8](https://fortizfe.atlassian.net/browse/HANGMAN-8) · Epic: [HANGMAN-7](https://fortizfe.atlassian.net/browse/HANGMAN-7)

## Contexto y valor
Hoy la app usa una paleta pastel kawaii y, en iPhone, no aprovecha la pantalla:
el contenido no llega a los bordes (`viewport-fit=cover` está comentado en
`web/index.html`) y las safe areas solo se respetan en algunas pantallas. Esta
HU pone la base del rediseño: el lenguaje visual Bloques (piezas gruesas con
contorno, colores primarios suavizados, sombras sólidas, Fredoka) en claro y
oscuro, la portada nueva y el soporte de iPhone para toda la app.
Éxito: la portada de un iPhone 16 (393×852) cabe sin scroll, con nada tapado
por la Dynamic Island ni el indicador de inicio, en Safari y desde la pantalla
de inicio, y coincide con el artboard «Opción D · Bloques».

## Historias
- **HU-01.1** Como niño quiero que el juego tenga colores vivos y botones gruesos que parezcan fichas para que apetezca tocarlos. — P1, web
- **HU-01.2** Como niño quiero ver la portada entera en mi iPhone, sin que nada quede debajo de la isla o de la barra de abajo, para empezar a jugar enseguida. — P1, web
- **HU-01.3** Como familia quiero añadir el juego a la pantalla de inicio del iPhone y que se vea como una app para que el niño lo abra solo. — P1, web

## Criterios de aceptación

### HU-01.1 Tema Bloques
- **Given** el tema claro **When** se pinta cualquier pantalla **Then** usa los tokens de la maqueta D: fondo `#F2F4FA`, superficie `#FFFFFF`, tinta `#1B1B3A`, secundaria `#4A4A6A`, acento cobalto `#2F5BEA` con texto blanco, contornos `#1B1B3A`, y los colores de pieza tomate `#FF5A4E`, girasol `#FFC83D`, menta `#34C79A` y lila `#8E6CF5`.
- **Given** el tema oscuro **When** se pinta cualquier pantalla **Then** usa fondo `#14142A`, superficie `#24244A`, tinta `#F4F4FF`, secundaria `#B8B8D6`, acento girasol `#FFC83D` con texto `#1B1B3A`, contornos `#8C8CB8` (5,6:1 sobre el fondo) y sombra sólida `#05050F`.
- **Given** cualquier par texto/fondo del tema **When** se mide el contraste **Then** es ≥ 4,5:1 (≥ 3:1 para texto ≥ 24 px y para bordes de controles) en claro y oscuro.
- **Given** un botón principal o secundario **When** se muestra **Then** tiene contorno de 3 px, esquinas de radio 20 y sombra sólida desplazada 6 px hacia abajo; **When** se pulsa (pointer-down) **Then** baja hasta tapar la sombra al instante y vuelve al soltar o cancelar.
- **Given** reducir movimiento activado **When** se pulsa un botón **Then** no se desplaza: solo se atenúa.
- **Given** la app **When** se carga **Then** sigue el tema del sistema (claro/oscuro), como hoy.
- **Given** el cambio de tema **When** se mergea esta HU **Then** las pantallas aún no rediseñadas siguen funcionando y pasan sus tests de contraste con los tokens nuevos.

### HU-01.2 Portada
- **Given** un iPhone 16 en vertical (393×852) **When** se abre la portada **Then** se ven, sin scroll, el selector de idioma y el botón de sonido arriba, el título «Ahorcado» con la frase «Adivina la palabra letra a letra», el dibujo completo y los botones «1 jugador» y «2 jugadores» abajo, en la zona del pulgar.
- **Given** safe areas (Dynamic Island arriba, indicador de inicio abajo) **When** se pinta la portada **Then** ningún control ni texto queda dentro de ellas, y el fondo sí llega a los bordes.
- **Given** una ventana expandida (≥ 600 px de ancho y altura suficiente) **When** se muestra la portada **Then** el dibujo va a un lado y título y botones al otro, con el estilo Bloques.
- **Given** un iPhone en horizontal (852×393) **When** se muestra la portada **Then** cabe sin scroll, con el dibujo a la izquierda y título y botones a la derecha.
- **Given** texto al 200 % **When** se muestra la portada **Then** nada se corta ni se solapa (se permite scroll vertical).
- **Given** un usuario de teclado en web **When** recorre la portada con Tab **Then** el orden es idioma → sonido → 1 jugador → 2 jugadores, con anillo de foco visible.
- **Given** un lector de pantalla **When** llega al dibujo **Then** oye su descripción, y los botones de icono tienen etiqueta.
- **Given** todos los controles de la portada **When** se miden **Then** son de 48×48 px o más.
- **Given** el dibujo de la portada **When** se muestra antes de HU-02 **Then** puede ser el actual con los colores nuevos (HU-02 lo sustituye).

### HU-01.3 iPhone y pantalla de inicio
- **Given** `web/index.html` **When** se carga en Safari iOS **Then** la meta viewport incluye `viewport-fit=cover` y las safe areas llegan a Flutter (`MediaQuery.padding`).
- **Given** cualquier pantalla de la app **When** se muestra en iPhone **Then** respeta las safe areas (no solo la portada).
- **Given** la PWA añadida a la pantalla de inicio **When** se abre **Then** se muestra en modo standalone con `theme-color` y `background_color` del tema Bloques (claro `#F2F4FA`, con `theme-color` oscuro `#14142A` vía `media="(prefers-color-scheme: dark)"`), y el icono nuevo en el estilo Bloques.
- **Given** un toque rápido o un doble toque en una tecla o botón **When** se juega en Safari **Then** la página no hace zoom ni se desplaza.

## Dependencias
Bloqueada por: — · Bloquea a: HU-02, HU-03, HU-04 (todas usan el tema)

## Decisiones confirmadas
- Estilo D · Bloques con sus tokens en claro y oscuro — usuario (2026-12-19)
- Fredoka se mantiene, ya en el bundle — `pubspec.yaml`, usuario (2026-12-19)
- iPhone = Safari + PWA en la pantalla de inicio; la app nativa queda fuera — usuario (2026-12-19)
- El horizontal se adapta, sin bloquear la orientación — usuario (2026-12-19)
- Móvil y escritorio — usuario (2026-12-19)
- Textos actuales sin cambios — usuario (2026-12-19)
- En oscuro, contorno claro `#8C8CB8` en lugar del casi negro de la maqueta (1,1:1) — usuario (2026-12-19)
- Icono de la PWA: cabeza del monstruito sobre cobalto — usuario (2026-12-19)

## Buenas prácticas exigidas
- Tests: Test-First. Unit de contraste de todos los pares del tema en claro y oscuro. Widget de la portada en 393×852, 852×393 y expandido (sin scroll, safe areas simuladas con `MediaQuery.padding`), con `meetsGuideline` (objetivos Android/iOS, etiquetas, contraste) y texto al 200 %. Widget del botón (pulsado / reducir movimiento).
- Diseño: tokens solo en `lib/ui/core/theme/` (`ThemeExtension`); reutilizar `Pressable` y `KawaiiButton` (renombrar o adaptar antes que duplicar); una clase por fichero.
- Accesibilidad: WCAG 2.1 AA, objetivos de 48 px o más, foco visible, `Semantics`, reducir movimiento.
- Seguridad: sin red; icono y fuentes como assets locales.
- Errores y observabilidad: sin cambios.
- Documentación: `CLAUDE.md` → perfil, «Design»: estilo Bloques en lugar de kawaii pastel.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Portada probada en un iPhone real (o simulador iOS) en Safari y como PWA, vertical y horizontal
- [ ] `CLAUDE.md` actualizado

## Fuera de alcance
- Dibujo nuevo: HU-02.
- Dificultad, partida y fin: HU-03. Dos jugadores: HU-04 (entretanto solo cambian de colores).
- Selector de tema manual: si se piden temas (ver `docs/temas-futuros.md`).
- Splash screen nativa de iOS: con la app nativa.

## Handoff
`architect` decide: estructura de los tokens Bloques (renombrar `AppPalette` o
crear uno nuevo; contornos y sombras como tokens), el widget de botón-ficha
reutilizable, cómo se reparte la portada en horizontal, y cómo se
generan los iconos de la PWA.
