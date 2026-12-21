# 014 · Selector de tema y modo — plan

## Estructura (ficheros)

**Nuevos** (una clase por fichero):

| Fichero | Qué es | Por qué existe |
|---|---|---|
| `lib/ui/core/theme/app_theme_style.dart` | `AppThemeStyle`: un tema elegible = `id`, `label` (`String Function(AppLocalizations)`), `light` y `dark` (`ThemeData Function()`). Estático: `blocks` y `all = [blocks]`. | La «lista de temas»: añadir uno (HU-02) es declarar otra constante y ponerla en `all`. |
| `lib/ui/core/view_models/theme_view_model.dart` | `ThemeViewModel extends ChangeNotifier`: `styles` (por constructor, por defecto `AppThemeStyle.all`), `style` (la primera), `mode` (`ThemeMode.system`), `selectStyle`, `selectMode` (no notifican si no cambia). | Estado en memoria como `LocaleViewModel`; el test inyecta una lista con un tema de prueba. |
| `lib/ui/core/widgets/theme_button.dart` | `ThemeButton(viewModel)`: icono de paleta de 48 px, `tooltip` + `Semantics` («Tema»), abre el panel. | Control de la barra, como `SoundToggleButton`. |
| `lib/ui/core/widgets/theme_panel.dart` | `ThemePanel(viewModel)` + `static show(context, viewModel)`: `Dialog` + `BlockPanel`, grupos Estilo y Modo, botón «Listo». | El panel. Sigue el patrón de `ExitMatchDialog`. |
| `lib/ui/core/widgets/theme_style_sample.dart` | `ThemeStyleSample(style)`: la tecla de muestra (`LetterKey` pequeña dentro del `Theme` del estilo, decorativa). | Un widget privado de ayuda va a su propio fichero. |

**Cambian:**
- `lib/ui/core/widgets/block_choice.dart`: parámetro opcional
  `Widget Function(T)? sample`; si existe, la etiqueta es muestra + texto (el ✓
  de la marcada se queda). El resto de usos no cambia.
- `lib/app/app.dart`: recibe `themeViewModel`; escucha `locale` y `theme`
  (`Listenable.merge`) y pasa `theme: style.light()`, `darkTheme: style.dark()`,
  `themeMode: mode`.
- `lib/app/router.dart` (`buildRouter`) y `lib/main.dart`: crean y pasan el view
  model, igual que `LocaleViewModel`.
- `lib/ui/home/widgets/home_screen.dart`, `home_compact_layout.dart`,
  `home_expanded_layout.dart`: reciben `themeViewModel` y añaden
  `ThemeButton` a las `actions` de la `AppTopBar`.
- `lib/ui/core/theme/app_theme.dart`: sin cambios (sigue construyendo Bloques);
  `AppThemeStyle.blocks` apunta a `AppTheme.light` y `AppTheme.dark`.
- `lib/l10n/app_es.arb` y `app_en.arb` (+ generados): `theme` («Tema»),
  `themeStyle` («Estilo»), `themeMode` («Modo»), `themeBlocks` («Bloques»),
  `modeAuto`, `modeLight`, `modeDark`. «Listo» ya existe (`done`).
- `CLAUDE.md`: línea del perfil sobre el selector y que nada se persiste.

## Decisiones

- **Capas**: todo es UI (`ui/core`) + composición (`app/`); no hay dominio, ni
  repositorio, ni servicio, porque no hay datos que guardar. El estado vive en
  un `ChangeNotifier` como el de idioma.
- **Lista de temas**: una clase con constantes, no un `enum`, para poder
  inyectar un tema de prueba en el test de ampliabilidad. Añadir un tema =
  declarar `AppThemeStyle.paper` y meterlo en `all`; ni el panel ni la app se
  tocan. No hay registro, plugin ni fábrica.
- **Tecla de muestra**: `LetterKey` (ya existe) dentro de
  `Theme(data: style.light() | style.dark() según el brillo activo)`, con
  `size` pequeño y envuelta en `ExcludeSemantics` + `ExcludeFocus` +
  `IgnorePointer` (decorativa). Sirve para cualquier tema sin código por tema.
- **Panel como diálogo**: `showDialog` da Esc, tocar fuera, foco atrapado y
  devuelto al botón, sin código propio. «Listo» tiene el foco al abrir (como
  «Seguir jugando» en `ExitMatchDialog`). Reducir movimiento:
  `animationStyle: AnimationStyle.noAnimation` cuando
  `MediaQuery.disableAnimationsOf` (el SDK lo admite en `showDialog`).
- **Modo**: `BlockChoice<ThemeMode>` con tres opciones; **estilo**:
  `BlockChoice<AppThemeStyle>` con `sample`. Cada uno es un grupo con su
  `Semantics` (etiquetas «Estilo» y «Modo»).
- **Layout del panel** (como quedó): ancho máx. 560 y los dos grupos en un
  `Wrap`, así van lado a lado cuando caben (horizontal) y apilados cuando no
  (vertical), sin ramas por orientación; en pantalla baja (< `AppSpacing.shortHeight`)
  solo se estrechan márgenes y huecos. `SingleChildScrollView` como red bajo el
  rango o con el texto ampliado.
- **Barra de la portada**: `ThemeButton` va en las `actions`, antes del idioma.
  Medido en la tarea 3: a
  360 px el `Wrap` de la barra pasa algún botón a una segunda línea, pero el
  dibujo de la portada compacta es `Expanded` y absorbe esa altura: toda la matriz
  (con la portada cerrada y con el panel abierto) pasa sin scroll sin tocar nada
  más.
- **Colores de `web/`**: sin tocar (`theme-color` y su test siguen con Bloques).

## Rechazado
- `enum AppThemeStyle`: no permite inyectar un tema de prueba y obliga a
  `switch` en varios sitios; la clase con constantes lo evita.
- Ampliar `LocaleViewModel` con el tema: dos razones para cambiar.
- `InheritedWidget` tipo `SoundScope` para el tema: el proyecto reparte
  `LocaleViewModel` por parámetro; mismo patrón.
- Hoja inferior (`showModalBottomSheet`) o pantalla de ajustes: el diálogo ya
  existe como patrón y no añade ruta ni pantalla a la matriz.
- Persistir (`shared_preferences`): prohibido por el perfil.
- Una caché de `ThemeData` para las muestras: `AppTheme.light()` es barato y se
  construye solo con el panel abierto.

## ponytail
- `AppThemeStyle.all` es una lista estática: el límite es que no hay temas
  cargados en ejecución; si algún día los hubiera (descargables), pasaría a ser
  un repositorio. No hace falta hoy.
- La muestra reconstruye `ThemeData` en cada `build` del panel; si el panel se
  repinta por animación y se nota, se guarda en el `State`.

## Pruebas (Test-First)
- `test/ui/core/view_models/theme_view_model_test.dart`: valores iniciales
  (primer estilo, `ThemeMode.system`), `selectMode`/`selectStyle` notifican y
  no notifican si no cambian, la lista inyectada manda.
- `test/ui/core/theme/app_theme_style_test.dart`: `blocks` construye
  `AppTheme.light()`/`dark()`, su etiqueta sale de las cadenas, `all` lo contiene.
- `test/ui/core/widgets/block_choice_test.dart`: con `sample`, muestra la
  muestra y el texto, mantiene ✓ y semántica; sin `sample`, igual que hoy.
- `test/ui/core/widgets/theme_panel_test.dart`: filas y valores iniciales;
  elegir modo cambia el modo; «Listo», Esc y tocar fuera cierran y devuelven el
  foco; un tema de prueba inyectado aparece con su nombre y su muestra sin tocar
  el panel; `Semantics` (grupos y marcada); objetivos ≥ 48 px;
  `meetsGuideline` en claro y oscuro; texto al 200 %; reducir movimiento (sin
  transición).
- `test/ui/core/widgets/theme_button_test.dart`: 48 px, etiqueta, abre el panel.
- `test/app/app_test.dart`: elegir Oscuro con el sistema en claro pone el tema
  oscuro, Auto vuelve al sistema, y se mantiene al ir a otra pantalla.
- `test/ui/home/home_screen_test.dart`: el botón está junto al idioma y al
  sonido; la matriz (`supportedPortrait`, `supportedLandscape`, `tablets`,
  `belowRange`) con el panel abierto, en claro y oscuro, con `expectNoScroll` y
  `expectControlsInside`; la portada cerrada sigue sin scroll.
- Sin goldens. Sin test de web: `web/` no cambia.

## Contratos / datos
Ninguno: sin red, sin persistencia, sin modelos nuevos de dominio.
