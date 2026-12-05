#!/usr/bin/env bash
# Vectorise le logo TC11 à partir du film de l'encre claire fourni à l'imprimeur
# et régénère les 3 SVG du site (public/assets/logo/).
#
# Usage : scripts/logo/trace-logo.sh <film-encre-claire.svg|pdf-rendu.svg>
#   ex.  scripts/logo/trace-logo.sh local/TC11-logo-2-couleurs-v3/1-vert-et-creme/films-par-encre/film-creme.svg
#
# Prérequis : potrace, rsvg-convert (librsvg), ImageMagick ou GraphicsMagick, python3.
#
# Principe : le badge est un cercle parfait (r = 260 dans un viewBox de 528) de la
# couleur foncée ; le film clair (texte, filets, terrain, colonne...) est rendu en
# 2000 px, vectorisé en courbes de Bézier par potrace, puis posé par-dessus. Les 3
# coloris partagent la même géométrie, seules les 2 couleurs changent.
set -euo pipefail

FILM=${1:?"usage: $0 <film-encre-claire.svg>"}
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
OUT="$ROOT/public/assets/logo"
SIZE=2000
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

if command -v magick >/dev/null; then IM=(magick)
elif command -v gm >/dev/null; then IM=(gm convert)
else IM=(convert); fi

rsvg-convert -w $SIZE -h $SIZE -b white "$FILM" -o "$TMP/film.png"
"${IM[@]}" "$TMP/film.png" -colorspace gray -threshold 50% "$TMP/film.pbm"
potrace -s -a 1 -O 0.4 -u 10 "$TMP/film.pbm" -o "$TMP/film.svg"

#             fichier                 foncé (badge)  clair (dessin)
build() { python3 -I "$ROOT/scripts/logo/assemble.py" "$TMP/film.svg" "$OUT/$1" "$2" "$3"; }
build tc11-vert-et-creme.svg   '#1E4A35'      '#F4EFE3'
build tc11-marine-et-blanc.svg '#1F2A44'      '#FFFFFF'
build tc11-blanc-et-vert.svg   '#FFFFFF'      '#1E4A35'

ls -l "$OUT"/*.svg
echo "Pensez à relancer scripts/logo/build-instagram.sh si le logo a changé."
