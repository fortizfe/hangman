# Pizarra — valores de la maqueta

Letra: **Playpen Sans**, peso 700 en la interfaz y 800 en los títulos.

## Paleta

| Rol (`AppPalette`) | Claro | Oscuro |
|---|---|---|
| background | `#FFFFFF` | `#234A3E` |
| surface | `#FFFFFF` | `#234A3E` |
| ink | `#26304A` | `#FAFBF4` |
| inkSoft | `#505C7A` | `#CFE0D5` |
| accent, focusRing | `#2450C8` | `#FFE98A` |
| onAccent | `#FFFFFF` | `#2B2A10` |
| outline | `#5B6788` | `#A9C4B6` |
| hit | `#FFE45C` | `#FAFBF4` |
| onHit | `#26304A` | `#1C3D33` |
| muted (tecla fallada) | `#E6EBF4` | `#1C3D33` |
| tomato (fallos que quedan) | `#E8483F` | `#FFA9B8` |
| fondo: segunda capa del escenario | `#D3E3F6` | `#2C5749` |
| borde o canto del botón principal | `#26304A` | `#FFE98A` |
| borde o canto de la tecla acertada | `#26304A` | `#FAFBF4` |

La maqueta no define `sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error` ni `onError`: se derivan en el diseño.

## Contraste del dibujo con el fondo

Fases en las que ningún color de la pieza llega a 3:1 con el fondo, y que por tanto hay que ajustar. En las demás al menos un color (a menudo el borde oscuro) sí llega:

- claro, cuerda: 2.8:1 en su mejor color

## Forma, pulsación y llegada de piezas (CSS exacto)

### Claro

```css
.btn,.key,.chip{font-family:inherit;color:#26304A;background:#FFFFFF;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#2450C8;color:#FFFFFF}
.key.hit{background:#FFE45C;color:#26304A}
.key.miss{background:#E6EBF4;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #2450C8;outline-offset:3px}
.key{border-radius:14px 5px 12px 6px / 6px 13px 5px 14px;box-shadow:inset 0 0 0 2px #5B6788}
.chip{border-radius:14px 5px 12px 6px / 6px 13px 5px 14px;box-shadow:inset 0 0 0 2px #5B6788}
.btn{border-radius:26px 9px 22px 10px / 10px 24px 9px 26px;box-shadow:inset 0 0 0 2.5px #5B6788}
.btn.acc{box-shadow:inset 0 0 0 2.5px #26304A}
.key.hit{box-shadow:inset 0 0 0 2px #26304A}
.key:active:not([disabled]),.btn:active,.chip:active{transform:rotate(-2deg) scale(.95)}
.pc{transition:opacity .12s}
.dr{stroke-dasharray:1;stroke-dashoffset:0;transition:stroke-dashoffset .5s cubic-bezier(.4,0,.2,1)}
.off{opacity:0}
.off .dr{stroke-dashoffset:1}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

### Oscuro

```css
.btn,.key,.chip{font-family:inherit;color:#FAFBF4;background:#234A3E;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#FFE98A;color:#2B2A10}
.key.hit{background:#FAFBF4;color:#1C3D33}
.key.miss{background:#1C3D33;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #FFE98A;outline-offset:3px}
.key{border-radius:14px 5px 12px 6px / 6px 13px 5px 14px;box-shadow:inset 0 0 0 2px #A9C4B6}
.chip{border-radius:14px 5px 12px 6px / 6px 13px 5px 14px;box-shadow:inset 0 0 0 2px #A9C4B6}
.btn{border-radius:26px 9px 22px 10px / 10px 24px 9px 26px;box-shadow:inset 0 0 0 2.5px #A9C4B6}
.btn.acc{box-shadow:inset 0 0 0 2.5px #FFE98A}
.key.hit{box-shadow:inset 0 0 0 2px #FAFBF4}
.key:active:not([disabled]),.btn:active,.chip:active{transform:rotate(-2deg) scale(.95)}
.pc{transition:opacity .12s}
.dr{stroke-dasharray:1;stroke-dashoffset:0;transition:stroke-dashoffset .5s cubic-bezier(.4,0,.2,1)}
.off{opacity:0}
.off .dr{stroke-dashoffset:1}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

`.key` tecla, `.chip` botón pequeño, `.btn` botón grande, `.btn.acc` botón principal, `.pc` pieza del dibujo, `.off` pieza que aún no ha llegado.
