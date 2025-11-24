@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 빌드 (WiX 오류 해결 시도)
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

REM jpackage 확인
echo [2/4] jpackage 확인 중...
jpackage --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 오류: jpackage를 찾을 수 없습니다.
    pause
    exit /b 1
)
echo jpackage 확인 완료
echo.

REM Gradle로 fat JAR 빌드
echo [3/4] JAR 파일 빌드 중...
call gradlew.bat clean build
if %errorlevel% neq 0 (
    echo 오류: JAR 파일 빌드에 실패했습니다.
    pause
    exit /b 1
)
echo.

REM dist 디렉토리 생성
if not exist "dist" mkdir dist

REM WiX 경로 확인
echo WiX Toolset 경로 확인 중...
set "WIX_PATH="
if exist "C:\Program Files (x86)\WiX Toolset v3.14\bin\light.exe" (
    set "WIX_PATH=C:\Program Files (x86)\WiX Toolset v3.14\bin"
    echo WiX Toolset을 찾았습니다.
) else if exist "C:\Program Files\WiX Toolset v3.14\bin\light.exe" (
    set "WIX_PATH=C:\Program Files\WiX Toolset v3.14\bin"
    echo WiX Toolset을 찾았습니다.
) else (
    echo WiX Toolset을 찾을 수 없습니다.
    echo 기본 경로에서 검색 중...
)

echo.

REM jpackage로 단일 .exe 생성 (WiX 경로 명시)
echo [4/4] 실행 파일(.exe) 생성 중...
echo 이 작업은 몇 분 정도 소요될 수 있습니다...
echo.

REM WiX 경로가 있으면 환경 변수에 추가
if defined WIX_PATH (
    set "PATH=%WIX_PATH%;%PATH%"
)

REM jpackage 실행 (--win-per-user-install 옵션 추가)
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
    --java-options "-Dfile.encoding=UTF-8" ^
    --win-per-user-install ^
    --win-dir-chooser ^
    --win-menu ^
    --win-menu-group "FreeQrs" ^
    --win-shortcut

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 빌드 실패
    echo ========================================
    echo.
    echo WiX Toolset 오류가 계속 발생합니다.
    echo.
    echo 해결 방법:
    echo 1. WiX Toolset 재설치: https://wixtoolset.org/
    echo 2. 관리자 권한으로 실행
    echo 3. Launch4j 사용 (더 간단함)
    echo.
    echo Launch4j 사용 방법:
    echo 1. http://launch4j.sourceforge.net/ 에서 다운로드
    echo 2. 설치 후 build-exe-single.bat 실행
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo 빌드 성공!
echo ========================================
echo.
echo 실행 파일 위치: dist\FreeQrs_vfree1.exe
echo.
echo Java 런타임이 포함된 단일 실행 파일이 생성되었습니다!
echo.
pause

