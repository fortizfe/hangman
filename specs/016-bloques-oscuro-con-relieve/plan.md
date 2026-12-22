# 016 · Bloques oscuro con relieve — plan

## Estructura
| Fichero | Cambio |
|---|---|
| `lib/ui/core/theme/app_palette.dart` | `dark.shadow: Color(0xFF8C8CB8)` (un valor) |
| `test/ui/core/theme/app_palette_contrast_test.dart` | dos tests nuevos (abajo) |
| `CLAUDE.md` | perfil, línea *Design*: en oscuro el contorno y la sombra son claros (`#8C8CB8`) |

Sin ficheros nuevos ni cambios en widgets: `BlockPressable` y `BlockPanel`
pintan `palette.shadow` y su test de widget ya comprueba que la usan.

## Tests (test-first)
En `app_palette_contrast_test.dart`, junto al test «in Bloques a hit key is
sunflower…», que ya fija reglas de la paleta Bloques:
1. `in Bloques the shadow is the outline colour` — para `light` y `dark`,
   `palette.shadow == palette.outline`. Rojo hoy en `dark`.

El ratio sombra/fondo ≥ 1,5:1 no lleva test propio: como la sombra es el
contorno, lo cubre el test existente «outline and focus ring stand out from
background and surface (3:1)» (5,6:1 hoy). Un test aparte no podía fallar solo
(revisión de la PR #18).

Bloques claro y Papel quedan cubiertos por no tocarlos y por los tests de hoy.
Los tests de widget, la matriz sin scroll y `meetsGuideline` en los cuatro
temas tienen que seguir en verde.

## Diseño (flutter-design / apple-design)
- Relieve sin luz: en oscuro, la «sombra» se lee como el canto del bloque,
  igual que en Bloques claro (canto del color del contorno). Una sola fuente
  visual de profundidad, sin brillos ni blur.
- Al pulsar, la pieza se sigue hundiendo sobre el canto, y sin animación con
  reducir movimiento: `BlockPressable` no cambia.
- El anillo de foco (`#FFC83D`) sigue distinguiéndose del canto lila claro.

## Descartado
- Sombra más oscura que el fondo: ninguna pasa de 1,16:1 (negro puro).
- Aclarar el fondo: obliga a cambiar `web/` y a revisar todos los contrastes.
- `#4A4A80` o `#3A3A66`: más sutiles, pero sobre los paneles (`#24244A`) se
  quedan en 1,8:1 y 1,4:1 y siguen pareciendo planos.
- Derivar la sombra del contorno en el código (`shadow` como getter o
  `const` compartida): el test 1 ya fija la regla y es un solo valor.
