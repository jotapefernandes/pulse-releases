#!/bin/sh
# Installs (or updates) Pulse from the latest GitHub release.
#   curl -fsSL https://raw.githubusercontent.com/jotapefernandes/pulse-releases/main/install.sh | sh
set -e
URL="https://github.com/jotapefernandes/pulse-releases/releases/latest/download/Pulse.zip"

[ "$(uname)" = "Darwin" ] || { echo "Pulse only runs on macOS."; exit 1; }

# everything runs from main(), called on the last line: a download of this script cut in half does nothing
main() {
  echo "→ Downloading Pulse…"
  TMP=$(mktemp -d)
  trap 'rm -rf "$TMP"' EXIT
  curl -fL --proto '=https' --tlsv1.2 --max-filesize 60000000 --progress-bar "$URL" -o "$TMP/Pulse.zip"
  ditto -x -k "$TMP/Pulse.zip" "$TMP"
  [ -d "$TMP/Pulse.app" ] || { echo "The download doesn't contain Pulse.app."; exit 1; }
  # only the real Pulse: code-signed with the Pulse certificate (anything else is refused)
  codesign --verify --deep --strict -R '=identifier "io.github.jotapefernandes.pulse" and certificate root = H"FC549A1C739D73A4D1C4AC47817BADABAAA08FCA"' "$TMP/Pulse.app" 2>/dev/null \
    || { echo "The download isn't signed by Pulse. Nothing was installed."; exit 1; }

  # reinstall where it already is, so there are never two copies
  DEST="/Applications"
  [ -w "$DEST" ] || DEST="$HOME/Applications"
  [ -d "$HOME/Applications/Pulse.app" ] && DEST="$HOME/Applications"
  mkdir -p "$DEST"

  # never replace a newer Pulse with an older one (old releases are signed too)
  NEW=$(defaults read "$TMP/Pulse.app/Contents/Info" CFBundleShortVersionString)
  HAVE=$(defaults read "$DEST/Pulse.app/Contents/Info" CFBundleShortVersionString 2>/dev/null || echo 0)
  if [ "$NEW" != "$HAVE" ] && [ "$(printf '%s\n%s\n' "$NEW" "$HAVE" | sort -V | tail -1)" = "$HAVE" ]; then
    echo "You already have Pulse $HAVE, newer than the download ($NEW). Nothing was changed."; exit 1
  fi

  echo "→ Installing to $DEST…"
  pkill -x Pulse 2>/dev/null && sleep 1 || true
  # the current copy only goes away after the new one is in place
  OLD="$TMP/old"; mkdir "$OLD"
  [ ! -d "$DEST/Pulse.app" ] || mv "$DEST/Pulse.app" "$OLD/"
  if ! mv "$TMP/Pulse.app" "$DEST/"; then
    [ ! -d "$OLD/Pulse.app" ] || mv "$OLD/Pulse.app" "$DEST/"
    echo "Couldn't install to $DEST. Your previous version was kept."; exit 1
  fi
  xattr -dr com.apple.quarantine "$DEST/Pulse.app" 2>/dev/null || true

  open "$DEST/Pulse.app"
  V=$(defaults read "$DEST/Pulse.app/Contents/Info" CFBundleShortVersionString 2>/dev/null || echo "")
  echo "✓ Pulse $V installed. It lives in the menu bar (and the notch)."
}

main
