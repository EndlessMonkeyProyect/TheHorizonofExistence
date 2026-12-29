#!/usr/bin/env python3
"""Devuelve a los anexos (pp. 68 a 128) los enlaces que LaTeX no copia al incluir un PDF."""
import json, sys
import pymupdf
F = sys.argv[1] if len(sys.argv) > 1 else 'libro.pdf'
d = pymupdf.open(F)
for e in json.load(open('anexos/enlaces.json', encoding='utf-8')):
    p = d[e['pagina'] - 1]; zona = pymupdf.Rect(e['zona'])
    if 'url' in e: p.insert_link({'kind': pymupdf.LINK_URI, 'from': zona, 'uri': e['url']})
    else: p.insert_link({'kind': pymupdf.LINK_GOTO, 'from': zona, 'page': e['destino'] - 1, 'to': pymupdf.Point(0, 0)})
sal = 'The_Horizon_of_Existence_1_28.pdf'
d.save(sal, garbage=3, deflate=True)
print(sal, len(d), 'páginas')
