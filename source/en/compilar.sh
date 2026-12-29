#!/bin/bash
# Needs XeLaTeX (TeX Live) and, for the links inside the annexes, Python with pymupdf.
set -e
cd "$(dirname "$0")"
xelatex -interaction=nonstopmode -halt-on-error libro.tex
xelatex -interaction=nonstopmode -halt-on-error libro.tex
if python3 -c "import pymupdf" 2>/dev/null; then python3 enlaces_anexos.py libro.pdf
else cp libro.pdf The_Horizon_of_Existence_1_28.pdf; echo "Without pymupdf the internal links of the annexes are left out."; fi
