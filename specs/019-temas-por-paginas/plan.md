# 019 · Temas en lista desplegable — plan

## Estructura
- **Nuevo** `lib/ui/core/widgets/theme_style_dropdown.dart`:
  `ThemeStyleDropdown(viewModel)`, un `DropdownButton<AppThemeStyle>` dentro de
  un bloque (`BlockPressable`: sombra y anillo de foco).
- `theme_panel.dart`: el grupo Estilo usa el desplegable.
- `block_choice.dart`: se quita `sample`, que solo usaban los estilos.

## Decisiones
- `DropdownButton` de la plataforma: trae teclado, Esc, scroll de la lista,
  apertura en el elemento activo y reducir movimiento.
- `itemHeight: null` para que el texto ampliado no se corte; mínimo 48 px.
- Lista opaca (`solidSurface`) para los temas translúcidos; marca ✓, no solo color.

## Rechazado
- Cuadrícula por páginas con flechas: implementada y descartada por el usuario.
- `DropdownMenu` (Material 3): trae un campo de texto, que aquí sobra.

## Pruebas
`theme_panel_test.dart`: tema activo visible, elegir, marca, teclado, 12 temas a
640×320 y 360×540, guías de accesibilidad con la lista abierta en los ocho temas
y la matriz de dispositivos existente.
