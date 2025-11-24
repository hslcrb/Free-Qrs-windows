; Inno Setup 스크립트
; FreeQrs 설치 프로그램 생성용

#define MyAppName "Free Qrs"
#define MyAppVersion "vfree1"
#define MyAppVersionNumber "1.0.0"
#define MyAppPublisher "Rhee Creative"
#define MyAppPublisherURL "https://www.linktr.ee/hslcrb"
#define MyAppSupportURL "https://www.linktr.ee/hslcrb"
#define MyAppUpdatesURL "https://www.linktr.ee/hslcrb"
#define MyAppCopyright "Copyright © 2025 이호세 (Lee Ho Se / Rhee Hose / Rhee Creative)"
#define MyAppDescription "무료 QR 코드 생성기"
#define MyAppExeName "FreeQrs_vfree1.exe"
#define MyAppContact "rheehose@proton.me"

[Setup]
; 기본 정보
AppId={{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppPublisherURL}
AppSupportURL={#MyAppSupportURL}
AppUpdatesURL={#MyAppUpdatesURL}
AppCopyright={#MyAppCopyright}
VersionInfoVersion={#MyAppVersionNumber}.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppDescription}
VersionInfoCopyright={#MyAppCopyright}
VersionInfoProductName={#MyAppName}
VersionInfoProductVersion={#MyAppVersionNumber}
VersionInfoProductTextVersion={#MyAppVersion}
VersionInfoOriginalFilename=FreeQrs_Setup_{#MyAppVersion}.exe
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
AllowNoIcons=yes
LicenseFile=
InfoBeforeFile=
InfoAfterFile=
OutputDir=dist
OutputBaseFilename=FreeQrs_Setup_{#MyAppVersion}
SetupIconFile=src/main/resources/icon.ico
; 배너 이미지 사용 안 함 (오류 방지)
; WizardImageFile=dist/banner.bmp
; WizardSmallImageFile=src/main/resources/icon.ico
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesInstallIn64BitMode=x64
ArchitecturesAllowed=x64

; 언어 설정
LanguageDetectionMethod=uilanguage
ShowLanguageDialog=no

[Languages]
Name: "korean"; MessagesFile: "compiler:Languages\Korean.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "quicklaunchicon"; Description: "{cm:CreateQuickLaunchIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked; OnlyBelowVersion: 6.1; Check: not IsAdminInstallMode
Name: "startmenu"; Description: "시작 메뉴에 바로가기 만들기"; GroupDescription: "추가 옵션:"; Flags: checkedonce
Name: "associate"; Description: "QR 코드 파일과 연결 (선택사항)"; GroupDescription: "추가 옵션:"; Flags: unchecked

[Files]
Source: "dist\FreeQrs_vfree1\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; FreeQrs_vfree1 폴더의 모든 내용을 app 폴더에 복사
; 실행 파일은 {app}\FreeQrs_vfree1.exe로 설치됨

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\FreeQrs_vfree1.ico"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon; IconFilename: "{app}\FreeQrs_vfree1.ico"
Name: "{userappdata}\Microsoft\Internet Explorer\Quick Launch\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: quicklaunchicon; IconFilename: "{app}\FreeQrs_vfree1.ico"; OnlyBelowVersion: 6.1; Check: not IsAdminInstallMode

[Registry]
; 파일 연결 (선택사항)
Root: HKA; Subkey: "Software\Classes\.qrcode"; ValueType: string; ValueName: ""; ValueData: "FreeQrsQRCode"; Flags: uninsdeletevalue; Tasks: associate
Root: HKA; Subkey: "Software\Classes\FreeQrsQRCode"; ValueType: string; ValueName: ""; ValueData: "FreeQrs QR Code"; Flags: uninsdeletekey; Tasks: associate
Root: HKA; Subkey: "Software\Classes\FreeQrsQRCode\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\FreeQrs_vfree1.ico"; Tasks: associate
Root: HKA; Subkey: "Software\Classes\FreeQrsQRCode\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" ""%1"""; Tasks: associate

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[Code]
procedure InitializeWizard;
begin
  // 설치 마법사 초기화 시 실행
end;

function InitializeSetup(): Boolean;
begin
  Result := True;
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  // 설치 단계 변경 시 실행
end;

function InitializeUninstall(): Boolean;
begin
  Result := True;
end;

