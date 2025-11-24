@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 빌드 (Java 포함)
echo ========================================
echo.
echo 이 스크립트는 jpackage를 사용하여
echo Java 런타임이 포함된 단일 .exe 파일을 생성합니다.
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
    echo Java 14 이상이 필요합니다.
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

REM jpackage로 단일 .exe 생성 (WiX 사용)
echo [4/4] 실행 파일(.exe) 생성 중...
echo 이 작업은 몇 분 정도 소요될 수 있습니다...
echo WiX Toolset이 필요합니다...
echo.

REM jpackage 실행 (--type exe - 단일 실행 파일)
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
    echo WiX Toolset 오류가 발생했습니다.
    echo.
    echo 해결 방법:
    echo 1. WiX Toolset 3.11 이상 설치: https://wixtoolset.org/
    echo 2. 또는 build-exe-single.bat 사용 (Launch4j - Java 필요)
    echo 3. 또는 build-exe-appimage.bat 사용 (폴더 구조)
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
echo 별도의 Java 설치가 필요 없습니다.
echo.
pause

