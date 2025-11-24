@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 빌드 스크립트
echo ========================================
echo.

REM Java 버전 확인
echo [1/4] Java 버전 확인 중...
java -version
if %errorlevel% neq 0 (
    echo 오류: Java가 설치되어 있지 않습니다.
    pause
    exit /b 1
)
echo.

REM Gradle로 JAR 파일 빌드
echo [2/4] JAR 파일 빌드 중...
call gradlew.bat clean build
if %errorlevel% neq 0 (
    echo 오류: JAR 파일 빌드에 실패했습니다.
    pause
    exit /b 1
)
echo.

REM dist 디렉토리 생성
if not exist "dist" mkdir dist

REM jpackage로 실행 파일 생성
echo [3/4] 실행 파일(.exe) 생성 중...
echo 이 작업은 몇 분 정도 소요될 수 있습니다...
echo.

REM JavaFX 모듈 경로 찾기
for /f "tokens=*" %%i in ('where /r "%USERPROFILE%\.m2\repository" javafx-controls*.jar 2^>nul') do set JAVAFX_PATH=%%~dpi
if "%JAVAFX_PATH%"=="" (
    echo JavaFX 모듈을 찾을 수 없습니다. Maven 로컬 저장소에서 확인 중...
    for /f "tokens=*" %%i in ('dir /s /b "%USERPROFILE%\.m2\repository\org\openjfx\javafx-controls\21\*.jar" 2^>nul') do set JAVAFX_PATH=%%~dpi
)

REM jpackage 실행
jpackage ^
    --input build/libs ^
    --name FreeQrs_vfree1 ^
    --main-jar FreeQrs-1.0.0.jar ^
    --main-class com.freeqrs.Main ^
    --type exe ^
    --dest dist ^
    --icon src\main\resources\icon.ico ^
    --app-version 1.0.0 ^
    --vendor "Rhee Creative" ^
    --copyright "Copyright © 2025 이호세 (Lee Ho Se / Rhee Hose / Rhee Creative)" ^
    --description "FreeQrs - 무료 QR 코드 생성기" ^
    --win-dir-chooser ^
    --win-menu ^
    --win-menu-group "FreeQrs" ^
    --win-shortcut

if %errorlevel% neq 0 (
    echo.
    echo 오류: 실행 파일 생성에 실패했습니다.
    echo.
    echo 가능한 원인:
    echo 1. jpackage가 설치되어 있지 않습니다 (Java 14+ 필요)
    echo 2. WiX Toolset이 설치되어 있지 않습니다 (Windows에서 .exe 생성에 필요)
    echo    - WiX Toolset 다운로드: https://wixtoolset.org/
    echo    - 또는 JavaFX를 포함한 다른 방법 사용
    echo.
    pause
    exit /b 1
)

echo.
echo [4/4] 빌드 완료!
echo.
echo 실행 파일 위치: dist\FreeQrs_vfree1.exe
echo.
echo 빌드가 성공적으로 완료되었습니다!
echo.
pause

