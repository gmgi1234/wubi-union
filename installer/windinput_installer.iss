; WindInput 清风输入法 - 五笔大一统方案 安装脚本
; Inno Setup 6 脚本
; 功能: 安装文件 + 注册 TSF 输入法 (64位 + 32位) + 卸载清理
; TSF GUID:
;   TIP CLSID     = {99C2EE30-5C57-45A2-9C63-FB54B34FD90A}
;   Profile CLSID = {99C2EE31-5C57-45A2-9C63-FB54B34FD90A}
; Inno 中注册表路径的 { 必须写成 {{

#define MyAppName "清风输入法 WindInput"
#define MyAppNameShort "WindInput"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "WindInput"
#define MyAppExeName "wind_input.exe"

[Setup]
AppId={{8E4B2C5A-9F01-4B6A-B2A1-5D4E8C2F9A01}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={commonpf}\WindInput
DefaultGroupName=清风输入法
DisableProgramGroupPage=yes
OutputDir=C:\Users\10061\.qclaw\workspace\installer_output
OutputBaseFilename=WindInput_五笔大一统_Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
; TSF 输入法必须写 HKLM 注册表, 需要管理员权限
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesInstallIn64BitMode=x64compatible
ShowLanguageDialog=no
UninstallDisplayIcon={app}\wind_input.exe
UninstallDisplayName=清风输入法 (WindInput) 五笔大一统
CloseApplications=yes

[Languages]
Name: "chinesesimp"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"

[Files]
; 核心程序
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\wind_input.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\wind_portable.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\wind_setting.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\wind_tsf.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\wind_tsf_x86.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\config.toml"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\uninstall.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\wind_cli.bat"; DestDir: "{app}"; Flags: ignoreversion
; schemas (方案文件)
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\schemas\*"; DestDir: "{app}\schemas"; Flags: ignoreversion recursesubdirs createallsubdirs
; data (系统内置数据: opencc 简繁转换 / 内置方案 / 主题)
Source: "C:\Users\10061\.qclaw\workspace\windinput_pkg\data\*"; DestDir: "{app}\data"; Flags: ignoreversion recursesubdirs createallsubdirs

[Registry]
; === 64位视图 ===
; CLSID
Root: HKLM; Subkey: "SOFTWARE\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: ""; ValueData: "清风输入法 (WindInput)"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\InprocServer32"; ValueType: string; ValueName: ""; ValueData: "{app}\wind_tsf.dll"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\InprocServer32"; ValueType: string; ValueName: "ThreadingModel"; ValueData: "Both"; Check: Is64BitInstallMode

; TIP 主键
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode

; TIP Category\Category 子树
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{13A016DF-560B-46CD-947A-4C3AF1E0E35D}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{24AF3031-852D-40A2-BC09-8992898CE722}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{25504FB4-7BAB-4BC1-9C69-CF81890F0EF5}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{34745C63-B2F0-4784-8B67-5E12C8701A31}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{364215D9-75BC-11D7-A6EF-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{364215DA-75BC-11D7-A6EF-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{49D2F9CE-1F5E-11D7-A6D3-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{49D2F9CF-1F5E-11D7-A6D3-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{534C48C1-0607-4098-A521-4FC899C73E90}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{565FB8D8-6BD4-4CA1-B223-0F2CCB8F4F96}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{7C6A82AE-B0D7-4F14-A745-14F28B009D61}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{85F9794B-4D19-40D8-8864-4E747371A66D}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{9B7BE3A9-E8AB-4D47-A8FE-254FA423436D}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{B95F181B-EA4C-4AF1-8056-7C321ABBB091}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{CCF05DD7-4A87-11D7-A6E2-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode

; TIP Category\Item 子树
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{13A016DF-560B-46CD-947A-4C3AF1E0E35D}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{24AF3031-852D-40A2-BC09-8992898CE722}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{25504FB4-7BAB-4BC1-9C69-CF81890F0EF5}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{34745C63-B2F0-4784-8B67-5E12C8701A31}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{364215D9-75BC-11D7-A6EF-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{364215DA-75BC-11D7-A6EF-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{49D2F9CE-1F5E-11D7-A6D3-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{49D2F9CF-1F5E-11D7-A6D3-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{534C48C1-0607-4098-A521-4FC899C73E90}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{565FB8D8-6BD4-4CA1-B223-0F2CCB8F4F96}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{7C6A82AE-B0D7-4F14-A745-14F28B009D61}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{85F9794B-4D19-40D8-8864-4E747371A66D}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{9B7BE3A9-E8AB-4D47-A8FE-254FA423436D}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{B95F181B-EA4C-4AF1-8056-7C321ABBB091}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{CCF05DD7-4A87-11D7-A6E2-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}"; Flags: uninsdeletekey; Check: Is64BitInstallMode

; TIP LanguageProfile (64位)
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: "Description"; ValueData: "清风输入法"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: "IconFile"; ValueData: "{app}\wind_tsf_x86.dll"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: dword; ValueName: "IconIndex"; ValueData: 0; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: dword; ValueName: "Enable"; ValueData: 1; Flags: uninsdeletekey; Check: Is64BitInstallMode

; === 32位视图 (WOW6432Node) ===
; CLSID
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: ""; ValueData: "清风输入法 (WindInput)"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\InprocServer32"; ValueType: string; ValueName: ""; ValueData: "{app}\wind_tsf_x86.dll"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\InprocServer32"; ValueType: string; ValueName: "ThreadingModel"; ValueData: "Both"; Check: Is64BitInstallMode

; TIP 主键 (32位)
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{13A016DF-560B-46CD-947A-4C3AF1E0E35D}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{24AF3031-852D-40A2-BC09-8992898CE722}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{25504FB4-7BAB-4BC1-9C69-CF81890F0EF5}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{34745C63-B2F0-4784-8B67-5E12C8701A31}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{364215D9-75BC-11D7-A6EF-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{364215DA-75BC-11D7-A6EF-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{49D2F9CE-1F5E-11D7-A6D3-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{49D2F9CF-1F5E-11D7-A6D3-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{534C48C1-0607-4098-A521-4FC899C73E90}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{565FB8D8-6BD4-4CA1-B223-0F2CCB8F4F96}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{7C6A82AE-B0D7-4F14-A745-14F28B009D61}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{85F9794B-4D19-40D8-8864-4E747371A66D}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{9B7BE3A9-E8AB-4D47-A8FE-254FA423436D}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{B95F181B-EA4C-4AF1-8056-7C321ABBB091}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{CCF05DD7-4A87-11D7-A6E2-00065B84435C}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode

Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{13A016DF-560B-46CD-947A-4C3AF1E0E35D}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{24AF3031-852D-40A2-BC09-8992898CE722}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{25504FB4-7BAB-4BC1-9C69-CF81890F0EF5}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{34745C63-B2F0-4784-8B67-5E12C8701A31}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{364215D9-75BC-11D7-A6EF-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{364215DA-75BC-11D7-A6EF-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{49D2F9CE-1F5E-11D7-A6D3-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{49D2F9CF-1F5E-11D7-A6D3-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{534C48C1-0607-4098-A521-4FC899C73E90}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{565FB8D8-6BD4-4CA1-B223-0F2CCB8F4F96}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{7C6A82AE-B0D7-4F14-A745-14F28B009D61}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{85F9794B-4D19-40D8-8864-4E747371A66D}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{9B7BE3A9-E8AB-4D47-A8FE-254FA423436D}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{B95F181B-EA4C-4AF1-8056-7C321ABBB091}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\{{CCF05DD7-4A87-11D7-A6E2-00065B84435C}"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}"; Flags: uninsdeletekey; Check: Is64BitInstallMode

; TIP LanguageProfile (32位)
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: "Description"; ValueData: "清风输入法"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: "IconFile"; ValueData: "{app}\wind_tsf_x86.dll"; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: dword; ValueName: "IconIndex"; ValueData: 0; Flags: uninsdeletekey; Check: Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\WOW6432Node\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: dword; ValueName: "Enable"; ValueData: 1; Flags: uninsdeletekey; Check: Is64BitInstallMode

; === 32位系统 (非 64位) ===
Root: HKLM; Subkey: "SOFTWARE\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: ""; ValueData: "清风输入法 (WindInput)"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\InprocServer32"; ValueType: string; ValueName: ""; ValueData: "{app}\wind_tsf_x86.dll"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Classes\CLSID\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\InprocServer32"; ValueType: string; ValueName: "ThreadingModel"; ValueData: "Both"; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Category\{{046B8C80-1647-40F7-9B21-B93B81AABC1B}\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\Category\Item\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: "Description"; ValueData: "清风输入法"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: string; ValueName: "IconFile"; ValueData: "{app}\wind_tsf_x86.dll"; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: dword; ValueName: "IconIndex"; ValueData: 0; Flags: uninsdeletekey; Check: not Is64BitInstallMode
Root: HKLM; Subkey: "SOFTWARE\Microsoft\CTF\TIP\{{99C2EE30-5C57-45A2-9C63-FB54B34FD90A}\LanguageProfile\0x00000804\{{99C2EE31-5C57-45A2-9C63-FB54B34FD90A}"; ValueType: dword; ValueName: "Enable"; ValueData: 1; Flags: uninsdeletekey; Check: not Is64BitInstallMode

[Icons]
Name: "{group}\清风输入法"; Filename: "{app}\wind_input.exe"
Name: "{group}\卸载清风输入法"; Filename: "{uninstallexe}"

[Run]
; 安装完成后启动设置界面
Filename: "{app}\wind_input.exe"; Description: "启动清风输入法"; Flags: nowait postinstall skipifsilent

[UninstallRun]
; 卸载时尝试运行官方卸载器清理 TSF 残留 (忽略失败)
Filename: "{app}\uninstall.exe"; Parameters: "/S"; Flags: runhidden skipifdoesntexist; RunOnceId: "WindInputUninstall"

[Code]
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    // 创建 datadir.conf, 数据目录指向程序目录 (自包含模式, 与便携版一致)
    SaveStringToFile(ExpandConstant('{app}\datadir.conf'), ExpandConstant('{app}'), False);
    // 通知 TSF 重新扫描输入法
    // (通过重启 explorer 或 ctfmon 来让输入法生效)
  end;
end;

