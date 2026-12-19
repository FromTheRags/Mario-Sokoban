; Inno Setup script for Mario Sokoban (Inno Setup 6 or 7).
;
; It packages the folder produced by the CMake build (build\package by
; default). Build the game in Release first, then from the repository root:
;   iscc installer\mario-sokoban.iss
; Optional defines: /DAppVersion=1.6 /DSDLVersion=3.4.18 /DSourceDir=<package folder> /DOutputDir=<folder>
; The GitHub workflow passes the version taken from the release tag.

#ifndef AppVersion
  #define AppVersion "1.6"
#endif
; SDL version bundled with the game (the SDL 3 SDK set in CMakeLists.txt).
#ifndef SDLVersion
  #define SDLVersion "3.4.18"
#endif
#ifndef SourceDir
  #define SourceDir "..\build\package"
#endif
#ifndef OutputDir
  #define OutputDir "..\build\installer"
#endif
#define AppName "Mario Sokoban"
#define AppExe "mario-sokoban.exe"
#define SetupName "setup_mario_sokoban_sdl3"
; Name of the Start menu and desktop shortcuts: game version and SDL version.
#define ShortcutName AppName + " " + AppVersion + " (SDL " + SDLVersion + ")"

[Setup]
; AppId identifies the application for upgrades and uninstall: keep it unchanged.
AppId={{A66AE347-E198-419A-9B99-D93A970EA031}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#ShortcutName}
AppPublisher=Rémi Fache
; Install for the current user only, without asking for administrator rights.
; {autopf} is then %LOCALAPPDATA%\Programs, a folder the user owns: the game
; can write its levels, best times and medals next to the executable.
PrivilegesRequired=lowest
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
AllowNoIcons=yes
InfoAfterFile={#SourceDir}\REGLES.md
OutputDir={#OutputDir}
OutputBaseFilename={#SetupName}-{#AppVersion}
SetupIconFile=..\caisse.ico
UninstallDisplayIcon={app}\{#AppExe}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Dirs]
; The game writes its levels, best times and medals next to the executable.
Name: "{app}\data"
Name: "{app}\niveaux perso"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Excludes: "\niveaux perso\*,\data\*"; Flags: ignoreversion recursesubdirs createallsubdirs
; Personal levels are user data: never overwrite or remove them on upgrade/uninstall.
Source: "{#SourceDir}\niveaux perso\*"; DestDir: "{app}\niveaux perso"; Flags: onlyifdoesntexist uninsneveruninstall

[InstallDelete]
; Shortcuts of a previous version carry its version number in their name:
; remove them so that an upgrade leaves only the new ones.
Type: files; Name: "{group}\{#AppName}*.lnk"
Type: files; Name: "{autodesktop}\{#AppName}*.lnk"

[Icons]
Name: "{group}\{#ShortcutName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#ShortcutName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; WorkingDir: "{app}"; Flags: nowait postinstall skipifsilent
