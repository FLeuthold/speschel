; Inno Setup Script with variable for game name

#define MyAppName "Setup Guide In-Editor Tutorial"
#define MyAppExe  "Setup Guide In-Editor Tutorial.exe"
#define MyAppVer  "1.0"

[Setup]
AppName={#MyAppName}
AppVersion={#MyAppVer}
DefaultDirName={pf}\{#MyAppName}
DefaultGroupName={#MyAppName}
OutputDir=.
OutputBaseFilename={#MyAppName}Setup
Compression=lzma
SolidCompression=yes

[Files]
; Copy everything from your build folder
Source: "thebuild\*"; DestDir: "{app}"; Flags: recursesubdirs

[Icons]
; Shortcut in Start Menu
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"
; Optional desktop shortcut
Name: "{commondesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; Tasks: desktopicon

[Tasks]
; Let user choose desktop shortcut
Name: "desktopicon"; Description: "Create a desktop icon"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
; Launch game after install (optional)
Filename: "{app}\{#MyAppExe}"; Description: "Launch {#MyAppName}"; Flags: nowait postinstall skipifsilent
