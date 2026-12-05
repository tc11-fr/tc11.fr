#!/usr/bin/env bash
# Génère la photo de profil Instagram à partir du logo du site.
#
# Usage : scripts/logo/build-instagram.sh
# Prérequis : rsvg-convert (librsvg).
#
# Entrée  : public/assets/logo/tc11-vert-et-creme.svg
# Sorties (non versionnées, cf. .gitignore) :
#           branding/instagram/tc11-instagram.svg       (vectoriel)
#           branding/instagram/tc11-instagram-1080.png  (à envoyer sur Instagram,
#                                                        qui n'accepte pas le SVG)
#
# Le badge est posé sur un fond crème avec ~9 % de marge : Instagram recadre la
# photo de profil en cercle, sans marge l'anneau extérieur serait coupé.
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/../.." && pwd)
SRC="$ROOT/public/assets/logo/tc11-vert-et-creme.svg"
OUT="$ROOT/branding/instagram"
BG='#F4EFE3'
mkdir -p "$OUT"

sed -e "s|viewBox=\"-264 -264 528 528\">|viewBox=\"-290 -290 580 580\"><rect x=\"-290\" y=\"-290\" width=\"580\" height=\"580\" fill=\"$BG\"/>|" \
  "$SRC" > "$OUT/tc11-instagram.svg"
grep -q '<rect' "$OUT/tc11-instagram.svg" || { echo "viewBox inattendu dans $SRC" >&2; exit 1; }

rsvg-convert -w 1080 -h 1080 "$OUT/tc11-instagram.svg" -o "$OUT/tc11-instagram-1080.png"
ls -l "$OUT"
