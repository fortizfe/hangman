# Portada kawaii ES/EN publicada en Vercel — HU-01
Plan: [README](README.md) · Jira: [HANGMAN-2](https://fortizfe.atlassian.net/browse/HANGMAN-2) · Epic: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)

## Contexto y valor
Antes de jugar hace falta una app que se abra en una URL pública, con el estilo
kawaii y en el idioma del niño. Esta HU deja la base sobre la que se construyen
los modos de juego: portada, tema, idioma y un despliegue automático que
publica cada cambio. Éxito: la URL de producción de Vercel muestra la portada en
español o inglés según el navegador, y cada PR obtiene su preview.

## Historias
- **HU-01.1** Como niño quiero ver una portada alegre con los modos «1 jugador» y «2 jugadores» para elegir a qué jugar. — P1, web
- **HU-01.2** Como niño o familia quiero cambiar entre español e inglés para jugar en mi idioma. — P1, web
- **HU-01.3** Como mantenedor quiero que cada PR se valide y despliegue en preview, y que `main` se publique en producción, para entregar sin pasos manuales. — P1, web (CI)

## Criterios de aceptación

### HU-01.1 Portada
- **Given** un navegador abre la URL de la app **When** termina de cargar **Then** se ve el título del juego, una ilustración kawaii del ahorcado y dos botones: «1 jugador» y «2 jugadores».
- **Given** la portada **When** se pulsa «1 jugador» o «2 jugadores» **Then** se navega a la pantalla del modo (en esta HU, una pantalla provisional «Próximamente» con botón «Volver» que regresa a la portada).
- **Given** una ventana compacta (< 600 px de ancho) **When** se muestra la portada **Then** los botones se apilan en vertical, ocupan el ancho disponible y miden al menos 48×48 px.
- **Given** una ventana expandida (≥ 600 px) **When** se muestra la portada **Then** el contenido queda centrado con un ancho máximo legible y sin estirarse.
- **Given** un usuario de teclado **When** pulsa Tab **Then** el foco recorre botones y selector de idioma en orden lógico con un indicador visible, y Enter/Espacio los activa.
- **Given** un lector de pantalla **When** recorre la portada **Then** anuncia el título, la ilustración con una etiqueta descriptiva y cada botón con su nombre y rol.
- **Given** el texto escalado al 200 % **When** se muestra la portada **Then** nada se corta ni se solapa (se puede hacer scroll).
- **Given** «reducir movimiento» activo en el sistema **When** se muestra la portada **Then** la ilustración no tiene animaciones decorativas.
- **Given** la paleta pastel kawaii **When** se mide el contraste **Then** texto y controles cumplen WCAG 2.1 AA (4,5:1 texto normal, 3:1 texto grande y componentes).

### HU-01.2 Idioma
- **Given** un navegador en español (`es-*`) **When** se abre la app **Then** la interfaz aparece en español.
- **Given** un navegador en inglés u otro idioma no soportado **When** se abre la app **Then** la interfaz aparece en inglés.
- **Given** la portada **When** se elige el otro idioma en el selector **Then** todos los textos cambian al momento sin recargar.
- **Given** se cambió el idioma **When** se recarga la página **Then** vuelve al idioma del navegador (no hay persistencia).
- **Given** un lector de pantalla **When** se enfoca el selector **Then** anuncia «Idioma» y el valor actual; al cambiar, la página expone el nuevo `lang`.

### HU-01.3 CI y despliegue
- **Given** se abre o actualiza una PR **When** corre el workflow **Then** ejecuta `dart format --set-exit-if-changed`, `flutter analyze` y `flutter test`, y si todo pasa construye la web y la despliega como preview en Vercel, publicando la URL en la PR.
- **Given** un gate falla **When** corre el workflow **Then** no se despliega y la PR muestra el check en rojo.
- **Given** un merge a `main` **When** corre el workflow **Then** con los gates en verde despliega a producción.
- **Given** falta el secret `VERCEL_TOKEN` **When** corre el workflow **Then** falla en el paso de despliegue con un mensaje claro, sin exponer secretos en los logs.
- **Given** una URL profunda (p.ej. recargar en una ruta interna) **When** se pide a Vercel **Then** sirve la app (rewrite a `index.html`), no un 404.

## Dependencias
Bloqueada por: — · Bloquea a: HU-02, HU-03, HU-04

## Decisiones confirmadas
- Flutter web ahora; estructura lista para Android/iOS — usuario (2026-12-18)
- Estilo kawaii apto para niños — usuario (2026-12-18)
- Un único selector de idioma (interfaz + palabras), arranque con el idioma del navegador, inglés si no es ES/EN — usuario (2026-12-18); fallback a inglés confirmado por el usuario (2026-12-18)
- Sin persistencia — usuario (2026-12-18)
- GitHub Actions → `vercel deploy --prebuilt`, preview en PR, producción en `main`, secret `VERCEL_TOKEN` — usuario (2026-12-18)
- Repo `fortizfe/hangman` público — usuario (2026-12-18)
- Sin analítica — usuario (2026-12-18)

## Buenas prácticas exigidas
- Tests: Test-First; widget tests de portada, navegación y cambio de idioma; test del layout compacto/expandido.
- Diseño: `flutter-architecture`, `flutter-design` (tokens del tema kawaii en `ThemeData`/`ThemeExtension`), una clase por fichero.
- Accesibilidad: WCAG 2.1 AA (criterios arriba).
- Seguridad: token de Vercel solo como secret de GitHub; ningún secreto en el repo.
- Errores y observabilidad: ninguna analítica; nada que medir.
- Documentación: README (ejecutar, testear, desplegar, configurar `VERCEL_TOKEN`/proyecto Vercel) y `CLAUDE.md` con el Project profile.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados (los de CI se verifican con una PR real)
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y en CI
- [ ] README y CLAUDE.md escritos
- [ ] Portada visible en la URL de producción de Vercel

## Fuera de alcance
- Pantallas de juego reales — HU-02 y HU-03.
- Builds de Android/iOS — al publicar en tiendas.
- Recordar el idioma elegido — si se añade persistencia.
- Dominio propio — si se quiere una URL bonita.

## Handoff
`architect` decide: estructura de carpetas y routing, gestión de estado e i18n
(ARB/gen-l10n), tokens del tema kawaii y tipografía, ilustración (CustomPainter
o assets), y el workflow de GitHub Actions + configuración de Vercel.
