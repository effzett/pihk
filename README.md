# pihk
Berechnungsprogramm für IHK-Hannover Prüfungen im Bereich Informationstechnik

[Dokumentation im PDF-Format](documentation/pihk3.pdf)

Binaries für Windows und OSX gibt es [hier](https://github.com/effzett/pihk/releases)

## Installation unter macOS (Apple Silicon)

Die macOS-Version ist nur ad hoc signiert (nicht von Apple notarisiert).
macOS blockiert eine aus dem Internet geladene Kopie deshalb beim Start:
Das Symbol hüpft im Dock, aber es erscheint kein Fenster. So wird sie lauffähig:

1. DMG aus dem Release herunterladen und per Doppelklick öffnen.
2. Im Terminal eine bereinigte, neu signierte Kopie auf dem Schreibtisch erzeugen:
   ```
   ditto --norsrc --noextattr --noacl /Volumes/PIHK*/PIHK.app ~/Desktop/PIHK.app
   codesign --force --deep -s - ~/Desktop/PIHK.app
   ```
3. `PIHK.app` vom Schreibtisch im Finder in den Programme-Ordner ziehen
   (ggf. Admin-Passwort eingeben) und per Doppelklick starten.

Voraussetzung: Mac mit Apple Silicon (M1 oder neuer), macOS 12 oder neuer.

## Installation unter Windows

ZIP aus dem Release herunterladen, in einen beliebigen Ordner entpacken und
`PIHK.exe` starten. Eine Installation ist nicht nötig (Windows 10/11, 64 Bit).
