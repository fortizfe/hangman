# Píxel — valores de la maqueta

Letra: **Jersey 10**, peso 400 en la interfaz y 400 en los títulos.

## Paleta

| Rol (`AppPalette`) | Claro | Oscuro |
|---|---|---|
| background | `#FFE37A` | `#2C1040` |
| surface | `#FFFFFF` | `#4A2768` |
| ink | `#2E1440` | `#FFF3FF` |
| inkSoft | `#583A6B` | `#DABFE8` |
| accent, focusRing | `#A3216E` | `#FFD23F` |
| onAccent | `#FFFFFF` | `#2C1040` |
| outline | `#2E1440` | `#B184CF` |
| hit | `#5FD66B` | `#5FD66B` |
| onHit | `#12331A` | `#12331A` |
| muted (tecla fallada) | `#F1C34A` | `#231033` |
| tomato (fallos que quedan) | `#E23B3B` | `#FF6B6B` |
| fondo: segunda capa del escenario | `#FFD04F` | `#3C1A55` |
| borde o canto del botón principal | `#2E1440` | `#B184CF` |
| borde o canto de la tecla acertada | `#2E1440` | `#B184CF` |

La maqueta no define `sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error` ni `onError`: se derivan en el diseño.

## Contraste del dibujo con el fondo

Fases en las que ningún color de la pieza llega a 3:1 con el fondo, y que por tanto hay que ajustar. En las demás al menos un color (a menudo el borde oscuro) sí llega:

- claro, refuerzo: 1.6:1 en su mejor color
- claro, cuerda: 2.5:1 en su mejor color

## Forma, pulsación y llegada de piezas (CSS exacto)

### Claro

```css
.btn,.key,.chip{font-family:inherit;color:#2E1440;background:#FFFFFF;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#A3216E;color:#FFFFFF}
.key.hit{background:#5FD66B;color:#12331A}
.key.miss{background:#F1C34A;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #A3216E;outline-offset:3px}
.key,.chip,.btn{border-radius:0;transition:none;margin:3px}
.key,.chip{box-shadow:0 -3px 0 #2E1440,0 3px 0 #2E1440,-3px 0 0 #2E1440,3px 0 0 #2E1440,0 6px 0 #2E1440,-3px 3px 0 #2E1440,3px 3px 0 #2E1440}
.btn{box-shadow:0 -4px 0 #2E1440,0 4px 0 #2E1440,-4px 0 0 #2E1440,4px 0 0 #2E1440,0 9px 0 #2E1440,-4px 5px 0 #2E1440,4px 5px 0 #2E1440}
.btn.acc{box-shadow:0 -4px 0 #2E1440,0 4px 0 #2E1440,-4px 0 0 #2E1440,4px 0 0 #2E1440,0 9px 0 #2E1440,-4px 5px 0 #2E1440,4px 5px 0 #2E1440}
.key.miss{box-shadow:0 -3px 0 #2E1440,0 3px 0 #2E1440,-3px 0 0 #2E1440,3px 0 0 #2E1440,0 3px 0 #2E1440,-3px 0px 0 #2E1440,3px 0px 0 #2E1440}
.key.hit{box-shadow:0 -3px 0 #2E1440,0 3px 0 #2E1440,-3px 0 0 #2E1440,3px 0 0 #2E1440,0 6px 0 #2E1440,-3px 3px 0 #2E1440,3px 3px 0 #2E1440}
.key:active:not([disabled]),.chip:active{transform:translateY(3px);box-shadow:0 -3px 0 #2E1440,0 3px 0 #2E1440,-3px 0 0 #2E1440,3px 0 0 #2E1440,0 3px 0 #2E1440,-3px 0px 0 #2E1440,3px 0px 0 #2E1440}
.btn:active{transform:translateY(5px);box-shadow:0 -4px 0 #2E1440,0 4px 0 #2E1440,-4px 0 0 #2E1440,4px 0 0 #2E1440,0 4px 0 #2E1440,-4px 0px 0 #2E1440,4px 0px 0 #2E1440}
.pc{transition:opacity .24s steps(3),transform .24s steps(4)}
.off{opacity:0;transform:translateY(-40px)}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

### Oscuro

```css
.btn,.key,.chip{font-family:inherit;color:#FFF3FF;background:#4A2768;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#FFD23F;color:#2C1040}
.key.hit{background:#5FD66B;color:#12331A}
.key.miss{background:#231033;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #FFD23F;outline-offset:3px}
.key,.chip,.btn{border-radius:0;transition:none;margin:3px}
.key,.chip{box-shadow:0 -3px 0 #B184CF,0 3px 0 #B184CF,-3px 0 0 #B184CF,3px 0 0 #B184CF,0 6px 0 #B184CF,-3px 3px 0 #B184CF,3px 3px 0 #B184CF}
.btn{box-shadow:0 -4px 0 #B184CF,0 4px 0 #B184CF,-4px 0 0 #B184CF,4px 0 0 #B184CF,0 9px 0 #B184CF,-4px 5px 0 #B184CF,4px 5px 0 #B184CF}
.btn.acc{box-shadow:0 -4px 0 #B184CF,0 4px 0 #B184CF,-4px 0 0 #B184CF,4px 0 0 #B184CF,0 9px 0 #B184CF,-4px 5px 0 #B184CF,4px 5px 0 #B184CF}
.key.miss{box-shadow:0 -3px 0 #B184CF,0 3px 0 #B184CF,-3px 0 0 #B184CF,3px 0 0 #B184CF,0 3px 0 #B184CF,-3px 0px 0 #B184CF,3px 0px 0 #B184CF}
.key.hit{box-shadow:0 -3px 0 #B184CF,0 3px 0 #B184CF,-3px 0 0 #B184CF,3px 0 0 #B184CF,0 6px 0 #B184CF,-3px 3px 0 #B184CF,3px 3px 0 #B184CF}
.key:active:not([disabled]),.chip:active{transform:translateY(3px);box-shadow:0 -3px 0 #B184CF,0 3px 0 #B184CF,-3px 0 0 #B184CF,3px 0 0 #B184CF,0 3px 0 #B184CF,-3px 0px 0 #B184CF,3px 0px 0 #B184CF}
.btn:active{transform:translateY(5px);box-shadow:0 -4px 0 #B184CF,0 4px 0 #B184CF,-4px 0 0 #B184CF,4px 0 0 #B184CF,0 4px 0 #B184CF,-4px 0px 0 #B184CF,4px 0px 0 #B184CF}
.pc{transition:opacity .24s steps(3),transform .24s steps(4)}
.off{opacity:0;transform:translateY(-40px)}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

`.key` tecla, `.chip` botón pequeño, `.btn` botón grande, `.btn.acc` botón principal, `.pc` pieza del dibujo, `.off` pieza que aún no ha llegado.
