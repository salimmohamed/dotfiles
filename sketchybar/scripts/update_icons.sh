#!/usr/bin/env bash
# Update sketchybar-app-font and its app-name -> icon map to the latest release.
# Both come from the same GitHub release so every mapped glyph exists in the font.
# Homebrew's cask lags behind the releases, so it is not used.
set -euo pipefail

DIR="$(cd "$(dirname "$0")/.." && pwd)"
REPO="kvndrsslr/sketchybar-app-font"
BASE="https://github.com/$REPO/releases/latest/download"
FONT="$HOME/Library/Fonts/sketchybar-app-font.ttf"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "$BASE/icon_map.lua" -o "$tmp/icon_map.lua"
curl -fsSL "$BASE/sketchybar-app-font.ttf" -o "$tmp/font.ttf"
grep -q '^return {' "$tmp/icon_map.lua" || { echo "Downloaded icon map looks wrong" >&2; exit 1; }
[ "$(head -c 4 "$tmp/font.ttf" | xxd -p)" = "00010000" ] || { echo "Downloaded font looks wrong" >&2; exit 1; }

mv "$tmp/icon_map.lua" "$DIR/helpers/app_icons.lua"
mv "$tmp/font.ttf" "$FONT"

echo "Updated to $(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/$REPO/releases/latest" | sed 's|.*/||')"
sketchybar --reload
