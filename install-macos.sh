#!/bin/bash
# Installiert die neueste PIHK-Version (macOS, Apple Silicon) direkt aus
# dem GitHub-Release. Aufruf im Terminal:
#   curl -fsSL https://raw.githubusercontent.com/effzett/pihk/master/install-macos.sh | bash
set -u

REPO="effzett/pihk"
URL="https://github.com/$REPO/releases/latest/download/PIHK-macos-arm64.dmg"
COMMON="https://raw.githubusercontent.com/$REPO/master/macos/install_common.sh"

TMP="$(mktemp -d)"
cleanup() { hdiutil detach "$TMP/mnt" -quiet >/dev/null 2>&1; rm -rf "$TMP"; }
trap cleanup EXIT

echo "Lade PIHK herunter ..."
curl -fL --progress-bar -o "$TMP/PIHK.dmg" "$URL" || { echo "Download fehlgeschlagen."; exit 1; }
curl -fsSL -o "$TMP/install_common.sh" "$COMMON" || { echo "Download fehlgeschlagen."; exit 1; }
# shellcheck source=macos/install_common.sh
source "$TMP/install_common.sh"

mkdir -p "$TMP/mnt"
hdiutil attach "$TMP/PIHK.dmg" -nobrowse -readonly -mountpoint "$TMP/mnt" -quiet || { echo "DMG konnte nicht geoeffnet werden."; exit 1; }
pihk_install "$TMP/mnt/PIHK.app"
