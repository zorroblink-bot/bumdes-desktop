; Script Inno Setup untuk BUMDes Pundung Wangi Desktop (Native Flutter)
#define MyAppName "BUMDes Pundung Wangi"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "BUMDes Pundung Wangi - Desa Kepundungan"
#define MyAppExeName "bumdes_desktop.exe"

[Setup]
AppId={{8F5E7B3A-2A41-4C9B-B7E2-9B8D6A5F4C11}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\BUMDes Pundung Wangi
DefaultGroupName={#MyAppName}
OutputBaseFilename=BUMDes_Pundung_Wangi_Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
DisableProgramGroupPage=yes

[Languages]
Name: "indonesian"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Buat ikon di Desktop"; GroupDescription: "Ikon Tambahan:"

[Files]
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Jalankan {#MyAppName}"; Flags: nowait postinstall skipifsilent
