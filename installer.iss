[Setup]
AppId=NeckPlay
AppName=NeckPlay
AppVersion=1.0.0
AppPublisher=NeckPlay
AppPublisherURL=https://github.com/Dannfdezz/neckplay
SetupIconFile=bundle\neckplay.ico
UninstallDisplayIcon={app}\neckplay.ico
DefaultDirName={localappdata}\NeckPlay
PrivilegesRequired=lowest
OutputDir=dist
OutputBaseFilename=NeckPlay-Setup
Compression=lzma2
SolidCompression=yes
ChangesAssociations=yes
[Files]
Source: "bundle\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion
[Icons]
Name: "{autoprograms}\NeckPlay"; Filename: "{app}\NeckPlay.exe"; IconFilename: "{app}\neckplay.ico"
[Registry]
Root: HKCU; Subkey: "Software\Classes\NeckPlay.Video"; ValueType: string; ValueData: "NeckPlay Video"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\NeckPlay.Video\DefaultIcon"; ValueType: string; ValueData: "{app}\neckplay.ico,0"
Root: HKCU; Subkey: "Software\Classes\NeckPlay.Video\shell\open\command"; ValueType: string; ValueData: """{app}\NeckPlay.exe"" ""%1"""
Root: HKCU; Subkey: "Software\Classes\.mp4\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.mkv\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.avi\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.mov\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.webm\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.wmv\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.flv\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.m4v\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.ts\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.mpeg\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.mpg\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.ogv\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Classes\.3gp\OpenWithProgids"; ValueType: string; ValueName: "NeckPlay.Video"; ValueData: ""; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "NeckPlay"; ValueData: "Software\NeckPlay\Capabilities"; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "NeckPlay"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "Reproductor de video NeckPlay"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".mp4"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".mkv"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".avi"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".mov"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".webm"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".wmv"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".flv"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".m4v"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".ts"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".mpeg"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".mpg"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".ogv"; ValueData: "NeckPlay.Video"
Root: HKCU; Subkey: "Software\NeckPlay\Capabilities\FileAssociations"; ValueType: string; ValueName: ".3gp"; ValueData: "NeckPlay.Video"
[Run]
Filename: "{app}\NeckPlay.exe"; Description: "Abrir NeckPlay"; Flags: nowait postinstall skipifsilent
