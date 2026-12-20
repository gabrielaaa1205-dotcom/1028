#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist/assets
cp index.html dist/index.html
cat familia-navidad.b64.* | base64 -d > dist/assets/familia-navidad.webp
cat fiesta-regalos.b64.* | base64 -d > dist/assets/fiesta-regalos.webp
test -s dist/index.html && test -s dist/assets/familia-navidad.webp && test -s dist/assets/fiesta-regalos.webp
