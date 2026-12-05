"""Assemble un SVG de badge TC11 à partir d'une sortie potrace.

Usage : python3 assemble.py <potrace.svg> <sortie.svg> <couleur-foncée> <couleur-claire>

Produit : un <circle> (le badge, couleur foncée) + un <path> (le dessin, couleur claire),
dans un viewBox -264 -264 528 528 centré sur le badge.
"""
import re
import sys

src, out, dark, light = sys.argv[1:5]
s = open(src, encoding="utf-8").read()
m = re.search(
    r'<g transform="translate\(0\.000000,(\d+)\.000000\) scale\(([\d.]+),-([\d.]+)\)"[^>]*>(.*?)</g>',
    s,
    re.S,
)
if not m:
    sys.exit(f"{src}: sortie potrace inattendue")
size = int(m.group(1))
k = float(m.group(2)) * 528 / size
d = " ".join(re.sub(r"\s+", " ", p).strip() for p in re.findall(r'd="([^"]+)"', m.group(4)))
svg = (
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="-264 -264 528 528">'
    f'<circle r="260" fill="{dark}"/>'
    f'<path fill="{light}" transform="matrix({k:g} 0 0 -{k:g} -264 264)" d="{d}"/></svg>\n'
)
open(out, "w", encoding="utf-8").write(svg)
