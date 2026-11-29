# pihk
Berechnungsprogramm für IHK-Hannover Prüfungen im Bereich Informationstechnik

[Dokumentation im PDF-Format](documentation/pihk3.pdf)

Binaries für Windows und OSX gibt es [hier](https://github.com/effzett/pihk/releases)

## Installation unter macOS (Apple Silicon)

Voraussetzung: Mac mit Apple Silicon (M1 oder neuer), macOS 12 oder neuer.

1. `PIHK-x.y.z-macos-arm64.dmg` aus dem [Release](https://github.com/effzett/pihk/releases) laden und öffnen.
2. **„PIHK installieren"** doppelklicken.
   Beim allerersten Mal blockiert macOS das Skript, weil es aus dem Internet stammt:
   Systemeinstellungen → Datenschutz & Sicherheit → unten „Dennoch öffnen", dann erneut doppelklicken.
3. Das Skript installiert PIHK nach `/Applications` (Admin-Benutzer) bzw.
   `~/Applications` (ohne Admin-Rechte) und startet es.

**Wichtig:** PIHK nicht direkt aus der DMG in den Programme-Ordner ziehen.
Die App ist nur ad hoc signiert (nicht von Apple notarisiert); eine so kopierte
Download-Version startet nicht – das Symbol hüpft nur im Dock.

Alternative für das Terminal (lädt automatisch die neueste Version):
```
curl -fsSL https://raw.githubusercontent.com/effzett/pihk/master/install-macos.sh | bash
```

Manuell (falls die Skripte nicht gehen):
```
ditto --norsrc --noextattr --noacl /Volumes/PIHK*/PIHK.app ~/Applications/PIHK.app
codesign --force --deep -s - ~/Applications/PIHK.app
```

## Installation unter Windows

ZIP aus dem Release herunterladen, in einen beliebigen Ordner entpacken und
`PIHK.exe` starten. Eine Installation ist nicht nötig (Windows 10/11, 64 Bit).
