# Logo TC11

| Fichier | Usage |
|---|---|
| `public/assets/logo/tc11-vert-et-creme.svg` | Logo du site (thèmes Club house, Nocturne) |
| `public/assets/logo/tc11-marine-et-blanc.svg` | Logo du site (thème Marine) |
| `public/assets/logo/tc11-blanc-et-vert.svg` | Logo du site (thème Gazon) |
| `branding/instagram/tc11-instagram.svg` | Photo de profil Instagram, version vectorielle |
| `branding/instagram/tc11-instagram-1080.png` | Photo de profil Instagram, à envoyer (Instagram n'accepte pas le SVG) |

Couleurs officielles : vert `#1E4A35`, crème `#F4EFE3`, marine `#1F2A44`, blanc `#FFFFFF`.

## Régénérer

Prérequis : `potrace`, `rsvg-convert` (paquet `librsvg2-bin`), ImageMagick ou GraphicsMagick, `python3`.

```bash
# Photo de profil Instagram, à partir du logo du site
scripts/logo/build-instagram.sh

# Logos du site, à partir du film de l'encre claire fourni à l'imprimeur
# (fichiers sources non versionnés, à demander au bureau / au graphiste)
scripts/logo/trace-logo.sh <dossier-logo>/1-vert-et-creme/films-par-encre/film-creme.svg
scripts/logo/build-instagram.sh
```

`trace-logo.sh` vectorise le film en courbes de Bézier avec potrace, puis assemble
un cercle (badge, couleur foncée) et un tracé (dessin, couleur claire). Les 3 coloris
partagent la même géométrie. Les SVG du graphiste (480 Ko, tracé point par point) sont
parfaits pour l'impression mais trop lourds pour le web ; ceux-ci font environ 31 Ko.
