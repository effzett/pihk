; Inno-Setup-Skript fuer PIHK (Windows x64)
; Wird im GitHub-Workflow gebaut:
;   ISCC.exe /DMyAppVersion=x.y.z /DDistDir=<Ordner mit PIHK.exe + DLLs> windows\pihk.iss
; Standard: Installation nur fuer den aktuellen Benutzer (keine Admin-Rechte),
; nach %LOCALAPPDATA%\Programs\PIHK. Im Dialog kann man alternativ
; "fuer alle Benutzer" waehlen (dann mit Admin-Rechten nach Program Files).

#ifndef MyAppVersion
  #define MyAppVersion "0.0.0"
#endif
#ifndef DistDir
  #error DistDir muss per /DDistDir=... angegeben werden
#endif

#define MyAppName "PIHK"
#define MyAppExe  "PIHK.exe"

[Setup]
; AppId nie aendern, sonst erkennt Windows Updates nicht als dieselbe Anwendung
AppId={{49C6C006-710D-4810-87B6-EAE6EB05C98A}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher=zenmeister
AppPublisherURL=https://github.com/effzett/pihk
AppSupportURL=https://github.com/effzett/pihk/issues
AppUpdatesURL=https://github.com/effzett/pihk/releases
VersionInfoVersion={#MyAppVersion}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
SetupIconFile=..\myLogoPIHK3a.ico
UninstallDisplayIcon={app}\{#MyAppExe}
UninstallDisplayName={#MyAppName} {#MyAppVersion}
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
OutputBaseFilename=PIHK-{#MyAppVersion}-win64-setup

[Languages]
Name: "de"; MessagesFile: "compiler:Languages\German.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#DistDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExe}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent
