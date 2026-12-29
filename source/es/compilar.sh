#!/bin/bash
# Requiere XeLaTeX (TeX Live) y, para los enlaces de los anexos, Python con pymupdf.
set -e
cd "$(dirname "$0")"
xelatex -interaction=nonstopmode -halt-on-error libro.tex
xelatex -interaction=nonstopmode -halt-on-error libro.tex
if python3 -c "import pymupdf" 2>/dev/null; then python3 enlaces_anexos.py libro.pdf
else cp libro.pdf El_umbral_de_la_existencia.pdf; echo "Sin pymupdf: los enlaces internos de los anexos quedan fuera."; fi
