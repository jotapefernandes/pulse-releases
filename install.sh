#!/bin/sh
# Installs (or updates) Pulse from the latest GitHub release.
#   curl -fsSL https://raw.githubusercontent.com/jotapefernandes/pulse-releases/main/install.sh | sh
set -e
URL="https://github.com/jotapefernandes/pulse-releases/releases/latest/download/Pulse.zip"

[ "$(uname)" = "Darwin" ] || { echo "Pulse only runs on macOS."; exit 1; }

echo "→ Downloading Pulse…"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
curl -fL --progress-bar "$URL" -o "$TMP/Pulse.zip"
ditto -x -k "$TMP/Pulse.zip" "$TMP"
[ -d "$TMP/Pulse.app" ] || { echo "The download doesn't contain Pulse.app."; exit 1; }
# only the real Pulse: code-signed with the Pulse certificate (anything else is refused)
codesign --verify --deep --strict -R '=identifier "io.github.jotapefernandes.pulse" and certificate root = H"FC549A1C739D73A4D1C4AC47817BADABAAA08FCA"' "$TMP/Pulse.app" 2>/dev/null \
  || { echo "The download isn't signed by Pulse. Nothing was installed."; exit 1; }

DEST="/Applications"
[ -w "$DEST" ] || DEST="$HOME/Applications"
mkdir -p "$DEST"

echo "→ Installing to $DEST…"
pkill -x Pulse 2>/dev/null && sleep 1 || true
rm -rf "$DEST/Pulse.app"
mv "$TMP/Pulse.app" "$DEST/"
xattr -dr com.apple.quarantine "$DEST/Pulse.app" 2>/dev/null || true

open "$DEST/Pulse.app"
V=$(defaults read "$DEST/Pulse.app/Contents/Info" CFBundleShortVersionString 2>/dev/null || echo "")
echo "✓ Pulse $V installed. It lives in the menu bar (and the notch)."
