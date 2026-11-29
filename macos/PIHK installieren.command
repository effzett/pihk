#!/bin/bash
# Doppelklick-Installer fuer PIHK aus der DMG.
# Beim allerersten Oeffnen blockiert macOS dieses Skript (Download aus dem
# Internet): Systemeinstellungen > Datenschutz & Sicherheit > "Dennoch oeffnen".

HERE="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=install_common.sh
source "$HERE/.install_common.sh"

echo "=== PIHK-Installation ==="
echo
pihk_install "$HERE/PIHK.app"
RC=$?
echo
read -r -n 1 -p "Taste druecken, um dieses Fenster zu schliessen ..."
exit $RC
