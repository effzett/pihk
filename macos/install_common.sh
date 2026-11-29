# Gemeinsame Installationsroutine fuer PIHK (macOS, Apple Silicon).
# Wird von "PIHK installieren.command" und install-macos.sh eingebunden.
#
# Hintergrund: Eine aus dem Internet geladene, nur ad hoc signierte App
# haengt beim Start (Dock-Symbol huepft, kein Fenster). Eine frisch mit
# ditto geschriebene Kopie ohne Attribute, neu signiert, startet normal.

pihk_install() {
    local SRC="$1"
    local DEST_DIR DEST

    if [ "$(uname -m)" != "arm64" ]; then
        echo "PIHK benoetigt einen Mac mit Apple Silicon (M1 oder neuer)."
        return 1
    fi
    if [ ! -d "$SRC" ]; then
        echo "PIHK.app nicht gefunden: $SRC"
        return 1
    fi
    if pgrep -x PIHK >/dev/null 2>&1; then
        echo "PIHK laeuft noch. Bitte PIHK beenden und die Installation erneut starten."
        return 1
    fi

    # Ziel: /Applications, wenn beschreibbar (Admin), sonst ~/Applications
    if [ -w /Applications ]; then
        DEST_DIR="/Applications"
    else
        DEST_DIR="$HOME/Applications"
        mkdir -p "$DEST_DIR"
    fi
    DEST="$DEST_DIR/PIHK.app"

    if [ -e "$DEST" ]; then
        echo "Ersetze vorhandene Version in $DEST_DIR ..."
        if ! rm -rf "$DEST"; then
            echo "Die vorhandene Version in $DEST_DIR kann nicht ersetzt werden."
            echo "Bitte $DEST im Finder in den Papierkorb legen und erneut starten."
            return 1
        fi
    fi

    echo "Kopiere PIHK nach $DEST_DIR ..."
    ditto --norsrc --noextattr --noacl "$SRC" "$DEST"
    echo "Signiere ..."
    codesign --force --deep --sign - "$DEST" 2>/dev/null

    if [ "$DEST_DIR" != "/Applications" ] && [ -e /Applications/PIHK.app ]; then
        echo
        echo "Hinweis: In /Applications liegt noch eine aeltere PIHK-Version."
        echo "Diese bitte im Finder in den Papierkorb legen (Admin-Passwort noetig)."
    fi

    echo
    echo "PIHK wurde installiert: $DEST"
    open "$DEST"
}
