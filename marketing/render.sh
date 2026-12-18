#!/usr/bin/env bash
# Renders marketing/promo.html to PNG images in marketing/out/ (needs Playwright's headless Chromium).
set -euo pipefail
cd "$(dirname "$0")/.."
SHELL_BIN=$(ls -d ~/.cache/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-*/chrome-headless-shell 2>/dev/null | sort -V | tail -1)
[ -x "$SHELL_BIN" ] || { echo "headless_shell not found (run: npx playwright install chromium-headless-shell)"; exit 1; }

PORT=8799
python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null' EXIT
sleep 1

mkdir -p marketing/out
render() { # name format lang width height
  local profile; profile=$(mktemp -d)
  "$SHELL_BIN" --headless --no-sandbox --hide-scrollbars --force-device-scale-factor=1 \
    --user-data-dir="$profile" --window-size="$4,$5" --virtual-time-budget=10000 \
    --screenshot="marketing/out/$1.png" "http://127.0.0.1:$PORT/marketing/promo.html?format=$2&lang=$3" >/dev/null 2>&1
  rm -rf "$profile"
  echo "✓ marketing/out/$1.png ($4×$5)"
}
render post-ar   square ar 1080 1080
render post-en   square en 1080 1080
render banner-ar wide   ar 1200 630
render banner-en wide   en 1200 630
render story-ar  story  ar 1080 1920
render story-en  story  en 1080 1920
