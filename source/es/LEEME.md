# El umbral de la existencia. Fuente editable de la edición 1.28

Endless Monkey Project · Relational Geometry Program · 29 de diciembre de 2026

Esta fuente parte de la reconstruida a partir del PDF de la edición 1.27. La última fuente completa anterior era la de la 1.10.

## Qué contiene

| Archivo | Contenido |
| --- | --- |
| `libro.tex` | Archivo principal. Reúne las páginas en orden. |
| `libro.sty` | Estilo: letras, colores, medidas y órdenes. |
| `paginas/p001.tex` a `p067.tex` | Portada, epígrafe, guía de lectura y partes I a IX. |
| `paginas/p129.tex` a `p145.tex` | Nota final y epílogo. |
| `anexos/anexos.pdf` | Anexos A a E, pp. 68 a 128, incluidos como PDF. |
| `figuras/` | Figuras en PDF vectorial, y la fotografía de la p. 10. |
| `marcadores.tex` | Marcadores del PDF. |
| `fuentes_letra/` | Letras que usa el libro. |

El texto, las fórmulas, las tablas y las remisiones de las 84 páginas propias son editables. Los anexos y el dibujo de las figuras se incluyen ya compuestos.

## Compilar

`bash compilar.sh` produce `El_umbral_de_la_existencia.pdf`, de 145 páginas. En Overleaf, elegir XeLaTeX y `libro.tex` como archivo principal.

## Editar

Cada página es un archivo. El número del archivo es el de la página.

Las órdenes llevan primero la altura del renglón en la hoja, en puntos desde el borde superior:

| Orden | Uso |
| --- | --- |
| `\titulo{82.3}{…}` | Título de la página |
| `\entrada{109.9}{13.4}{16.9}{…}` | Entradilla: altura, tamaño, interlínea, texto |
| `\seccion{148.5}{13.6}{…}` | Subtítulo |
| `\cuerpo{11.6}{15.1}\y{323.8}` | Tamaño e interlínea del texto, y altura del párrafo que sigue |
| `\ecu{552.4}{…}` | Fórmula centrada. Con `[x]` se corre x puntos a la derecha |
| `\caja{alto}{filo}{izq}{der}{…}` | Recuadro con filo verde |
| `\tabla{…}{filas}` | Tabla: altura, izquierda, cuerpo, interlínea, dos separaciones y columnas |
| `\figura{alto}{izq}{archivo}` | Figura |
| `\nota{752.2}{9.1}{11.4}{…}` | Fuentes y pies |
| `\lb{…}`, `\es{…}` | Rótulo en negrita, cursiva |
| `\pr{36}` | Remisión con enlace a la p. 36 |
| `\pag{36}{texto}` | Enlace a la p. 36 con otro texto |
| `\ur{dirección}{texto}` | Enlace externo |
| `\fin` | Cierre de una demostración |

La altura es un punto de partida. Si un párrafo crece y la pasa, el siguiente baja y se acomoda debajo.

Para rehacer la composición sin alturas fijas, cambiar `\fijo` por `\fluido` en `libro.tex`.

Al cambiar de edición, actualizar el número en `p001.tex`, `p067.tex`, `p130.tex` y en los datos del PDF, dentro de `libro.tex`.

El archivo `NotoSerifCJK-epigrafe.otf` trae solo los caracteres chinos del epígrafe. Para agregar otros, instalar Noto Serif CJK TC y cambiar `\han` en `libro.sty`.

## Qué cambia frente a la 1.27

- Páginas propias: 1, 5, 32, 34 a 37, 59, 62, 64, 67, 130, 131, 134, 138 a 141 y 144.
- Anexos: 73, 74, 78, 79, 81, 85, 87, 90, 91, 93, 100 y 102, reescritas en `anexos/anexos.pdf`.
- Figura nueva: `figuras/p032.pdf`.

- Algunos renglones cortan en otra palabra. El texto y la numeración de páginas son los mismos.
- En la p. 5, el encabezado de la tabla queda en un solo renglón.
