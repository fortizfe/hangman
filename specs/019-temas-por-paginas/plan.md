# 019 · Temas por páginas — plan

## Estructura (ficheros)

**Nuevo:**

| Fichero | Qué es | Por qué existe |
|---|---|---|
| `lib/ui/core/widgets/theme_style_pages.dart` | `ThemeStylePages(viewModel)`, `StatefulWidget`: las flechas, la posición y los temas de la página. Constante `pageSize = 4`. | Guarda la página visible; `ThemePanel` sigue sin estado. |

**Cambian:**
- `lib/ui/core/widgets/theme_panel.dart`: con más de `pageSize` temas usa
  `ThemeStylePages` en el grupo Estilo; si no, el `BlockChoice` de hoy. En
  ventana baja y con páginas, «Listo» pasa al `Wrap` de los grupos.
- `lib/l10n/app_es.arb` y `app_en.arb` (+ generados): `previousThemes`
  («Temas anteriores» / «Previous themes»), `nextThemes` («Temas siguientes» /
  «Next themes»), `pagePosition` («{page} de {total}» / «{page} of {total}») y
  `pagePositionLabel` («Página {page} de {total}» / «Page {page} of {total}»).
- `CLAUDE.md`: línea *Theme picker*.

`BlockChoice`, `ThemeStyleSample`, `ThemeViewModel` y `AppThemeStyle` no cambian.

## Decisiones
- **La página es estado del widget**, no del view model: solo importa con el
  panel abierto. Inicial: `styles.indexOf(style) ~/ pageSize`.
- **Panel de tamaño fijo**: las páginas van en un `IndexedStack`, que mide como
  la mayor; así las flechas no se mueven al pulsarlas seguidas. Las ocultas,
  con `ExcludeFocus`.
- **Flechas**: `IconButton` de 48 px con `tooltip`, como `SoundToggleButton`;
  `onPressed: null` en los extremos. Si la pulsada tenía el foco y se
  desactiva, el foco pasa a la otra (un `FocusNode` por flecha).
- **Posición**: `Text` con `semanticsLabel` dentro de `Semantics(liveRegion: true)`.
- **Sitio de las flechas**: en la fila del título «Estilo» (+24 px, medido con
  un prototipo y 12 temas). Cabe en todos los verticales y tablets.
- **Horizontal bajo**: ahí el prototipo se pasaba 1 px con Bloques y 33 px con
  Constelación a 640×320. «Listo» en la fila de «Modo» libera una fila entera.
- **Sin animación** al cambiar de página: nada que apagar con reducir movimiento.

## Rechazado
- Flechas a los lados de la cuadrícula: a 360 px dejan una sola columna.
- `PageView`: necesita altura fija, trae el gesto de deslizar (fuera de alcance) y es un scroll horizontal.
- Paginador genérico `PagedChoice<T>`: un solo uso.
- Menos temas por página en horizontal: cambiaría el panel de hoy y el total de páginas al girar el móvil.

## ponytail
- `pageSize = 4` y textos cortos: un nombre bastante más largo que
  «Constelación» puede romper el sin-scroll a 640×320 o 360×540. Los tests de la
  matriz lo detectan al añadir el tema; la salida es acortar el nombre.

## Pruebas (Test-First)
`test/ui/core/widgets/theme_panel_test.dart`, con una lista de 12 temas (los
cuatro reales y ocho de prueba con nombres verosímiles):
- Cuatro temas: sin flechas ni posición (los tests actuales siguen en verde sin tocarlos).
- Doce: abre por la página del tema activo; cinco: dos páginas, la última con uno.
- Las flechas cambian la página y no el tema; desactivadas en los extremos; elegir un tema de otra página lo aplica.
- El tamaño del panel y la posición de las flechas no cambian entre páginas.
- Teclado: Tab no entra en páginas ocultas; en el extremo el foco pasa a la otra flecha.
- `Semantics`: nombres ES/EN y región viva; `meetsGuideline` en los ocho temas.
- `supportedDevices` × cuatro estilos × ES/EN × tres páginas: `expectNoScroll` y `expectControlsInside`; `belowRange` y texto al 200 %: sin desbordes.

## Contratos / datos
Ninguno.
