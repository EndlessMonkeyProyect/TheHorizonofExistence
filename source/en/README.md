# The Horizon of Existence. Editable source of the English edition 1.28

Endless Monkey Project · Relational Geometry Program · 29 December 2026

English translation of *El umbral de la existencia*, edition 1.28. Pages, numbering, equations and figures match the Spanish edition. Annexes A to E are included in Spanish.

## Contents

| File | Contents |
| --- | --- |
| `libro.tex` | Main file. Gathers the pages in order. |
| `libro.sty` | Style: fonts, colors, measures and commands. |
| `paginas/p001.tex` to `p067.tex` | Cover, epigraph, reading guide and Parts I to IX. |
| `paginas/p129.tex` to `p145.tex` | Closing note and epilogue. |
| `anexos/anexos.pdf` | Annexes A to E, pp. 68 to 128, included as PDF, in Spanish. |
| `figuras/` | Figures as vector PDF, and the photograph on p. 10. |
| `marcadores.tex` | PDF bookmarks. |
| `fuentes_letra/` | Fonts used in the book. |

## Build

`bash compilar.sh` produces `The_Horizon_of_Existence_1_28.pdf`, 145 pages. In Overleaf, choose XeLaTeX and `libro.tex` as the main file.

## Edit

Each page is one file, and the number of the file is the number of the page. The commands take first the height of the line on the sheet, in points from the upper edge:

| Command | Use |
| --- | --- |
| `\titulo{82.3}{…}` | Page title |
| `\entrada{109.9}{13.4}{16.9}{…}` | Lead: height, size, leading, text |
| `\seccion{148.5}{13.6}{…}` | Section heading |
| `\cuerpo{11.6}{15.1}\y{323.8}` | Size and leading of the text, and height of the paragraph that follows |
| `\ecu{552.4}{…}` | Centered equation |
| `\caja{…}`, `\tabla{…}`, `\figura{…}` | Box, table, figure |
| `\nota{752.2}{9.1}{11.4}{…}` | Sources and captions |
| `\lb{…}`, `\es{…}` | Bold label, italics |
| `\pr{36}` | Linked reference to p. 36 |
| `\ur{address}{text}` | External link |
| `\fin` | End of a proof |

If a paragraph grows past the height of the next one, the next one moves down.
