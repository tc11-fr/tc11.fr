# Logo TC11

| Fichier | Rôle | Versionné |
|---|---|---|
| `branding/source/tc11-film-encre-claire.svg` | **Source** : film de l'encre claire fourni par le graphiste (texte, filets, terrain, colonne) | oui |
| `public/assets/logo/tc11-vert-et-creme.svg` | Logo du site (thèmes Club house, Nocturne) | oui |
| `public/assets/logo/tc11-marine-et-blanc.svg` | Logo du site (thème Marine) | oui |
| `public/assets/logo/tc11-blanc-et-vert.svg` | Logo du site (thème Gazon) | oui |
| `branding/instagram/tc11-instagram.svg` | Photo de profil Instagram, vectorielle | non, générée |
| `branding/instagram/tc11-instagram-1080.png` | Photo de profil Instagram, à envoyer (Instagram n'accepte pas le SVG) | non, générée |

Couleurs officielles : vert `#1E4A35`, crème `#F4EFE3`, marine `#1F2A44`, blanc `#FFFFFF`.

## Régénérer

Prérequis : `potrace`, `rsvg-convert` (paquet `librsvg2-bin`), ImageMagick ou GraphicsMagick, `python3`.

```bash
scripts/logo/build-all.sh          # tout : logos du site + photo Instagram
scripts/logo/trace-logo.sh         # seulement les 3 logos du site
scripts/logo/build-instagram.sh    # seulement la photo Instagram
```

Si le graphiste livre un nouveau logo, remplacer `branding/source/tc11-film-encre-claire.svg`
par le nouveau film de l'encre claire (ou le passer en argument), puis lancer `build-all.sh`.

## Comment ça marche

- `trace-logo.sh` rend le film en 2000 px, le vectorise en courbes de Bézier avec potrace,
  puis `assemble.py` produit un cercle (le badge, couleur foncée) et un tracé (le dessin,
  couleur claire). Les 3 coloris partagent la même géométrie, seules les 2 couleurs changent.
- `build-instagram.sh` reprend le logo vert et crème, ajoute un fond crème et ~9 % de marge
  (Instagram recadre la photo de profil en cercle), puis l'exporte en PNG 1080 px.
- Les SVG du graphiste (480 Ko, tracé point par point) sont parfaits pour l'impression mais
  trop lourds pour le web ; ceux-ci font environ 31 Ko.
