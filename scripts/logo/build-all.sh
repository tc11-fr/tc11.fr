#!/usr/bin/env bash
# Régénère tous les logos depuis le fichier source versionné :
#   1. les 3 logos du site   -> public/assets/logo/*.svg      (versionnés)
#   2. la photo Instagram    -> branding/instagram/           (non versionnée)
# Usage : scripts/logo/build-all.sh [film-encre-claire.svg]
set -euo pipefail
DIR=$(cd "$(dirname "$0")" && pwd)
"$DIR/trace-logo.sh" "$@"
"$DIR/build-instagram.sh"
