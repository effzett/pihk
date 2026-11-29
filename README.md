# pihk
Berechnungsprogramm für IHK-Hannover Prüfungen im Bereich Informationstechnik

[Dokumentation im PDF-Format](documentation/pihk3.pdf)

Binaries für Windows und OSX gibt es [hier](https://github.com/effzett/pihk/releases)

## Installation unter macOS (Apple Silicon)

Voraussetzung: Mac mit Apple Silicon (M1 oder neuer), macOS 12 oder neuer.

Die App ist nur ad hoc signiert (nicht von Apple notarisiert). Eine per Browser
geladene und in den Programme-Ordner gezogene Kopie startet nicht – das Symbol
hüpft nur im Dock. Installation daher im Terminal:

```
curl -fsSL https://raw.githubusercontent.com/effzett/pihk/master/install-macos.sh | bash
```

Das lädt die neueste Version, installiert sie nach `/Applications` (Admin-Benutzer)
bzw. `~/Applications` (ohne Admin-Rechte) und startet sie.

Manuell, mit der aus dem [Release](https://github.com/effzett/pihk/releases) geladenen und geöffneten DMG:
```
ditto --norsrc --noextattr --noacl /Volumes/PIHK*/PIHK.app ~/Applications/PIHK.app
codesign --force --deep -s - ~/Applications/PIHK.app
```

## Installation unter Windows

Windows 10/11, 64 Bit. Im [Release](https://github.com/effzett/pihk/releases) gibt es zwei Varianten:

- **Installer** `PIHK-x.y.z-win64-setup.exe`: installiert ohne Admin-Rechte für den
  eigenen Benutzer (nach `%LOCALAPPDATA%\Programs\PIHK`), mit Startmenü-Eintrag und
  Deinstallation. Wahlweise auch für alle Benutzer (dann mit Admin-Rechten).
  Da der Installer nicht signiert ist, warnt SmartScreen einmal:
  „Weitere Informationen“ → „Trotzdem ausführen“.
- **Portabel** `PIHK-x.y.z-win64.zip`: in einen beliebigen Ordner entpacken und
  `PIHK.exe` starten.
