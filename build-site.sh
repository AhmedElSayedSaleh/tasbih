#!/usr/bin/env bash
# Assembles the website (landing page + installable web app) into docs/ for GitHub Pages.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf docs && mkdir -p docs/app
cp -r web/site/. docs/
cp -r app/assets/. docs/app/
cp -r web/icons web/manifest.webmanifest docs/app/

# Give the service worker a cache name tied to the content, so users get updates.
HASH=$(cat app/assets/index.html web/manifest.webmanifest web/sw.js | sha1sum | cut -c1-10)
sed "s/const VERSION = \"tasbih-v1\";/const VERSION = \"tasbih-$HASH\";/" web/sw.js > docs/app/sw.js
touch docs/.nojekyll
echo "✓ Site assembled in $(pwd)/docs (cache $HASH)"
