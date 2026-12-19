[Setup]
AppId=NeckPlay
AppName=NeckPlay
AppVersion=1.0.0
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
Name: "{autoprograms}\NeckPlay"; Filename: "{app}\NeckPlay.exe"
[Registry]
Root: HKCU; Subkey: "Software\Classes\NeckPlay.Video"; ValueType: string; ValueData: "NeckPlay Video"; Flags: uninsdeletekey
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
[Run]
Filename: "{app}\NeckPlay.exe"; Description: "Abrir NeckPlay"; Flags: nowait postinstall skipifsilent
