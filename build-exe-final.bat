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

REM jpackage 버전 확인
echo [2/4] jpackage 확인 중...
jpackage --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 경고: jpackage를 찾을 수 없습니다.
    echo Java 14 이상이 필요합니다.
    echo.
    echo 대안: Launch4j를 사용하세요 (README-BUILD.md 참고)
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

REM jpackage로 앱 이미지 생성
echo [4/4] 실행 파일 생성 중...
echo 이 작업은 몇 분 정도 소요될 수 있습니다...
echo WiX 오류가 발생하면 app-image 타입을 사용합니다...
echo.

REM 먼저 app-image로 시도 (WiX 불필요)
jpackage ^
    --input build/libs ^
    --name FreeQrs_vfree1 ^
    --main-jar FreeQrs-1.0.0.jar ^
    --main-class com.freeqrs.Main ^
    --type app-image ^
    --dest dist ^
    --icon src\main\resources\icon.ico ^
    --app-version 1.0.0 ^
    --vendor "Rhee Creative" ^
    --copyright "Copyright © 2025 이호세 (Lee Ho Se / Rhee Hose / Rhee Creative)" ^
    --description "FreeQrs - 무료 QR 코드 생성기" ^
    --java-options "-Dfile.encoding=UTF-8"

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 빌드 실패
    echo ========================================
    echo.
    echo jpackage 실행 중 오류가 발생했습니다.
    echo.
    echo 대안:
    echo 1. Launch4j 사용 (README-BUILD.md 참고)
    echo 2. 수동으로 JAR 파일 사용: build\libs\FreeQrs-1.0.0.jar
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo 빌드 성공!
echo ========================================
echo.
echo 앱 이미지 위치: dist\FreeQrs_vfree1\
echo 실행 파일: dist\FreeQrs_vfree1\FreeQrs_vfree1.exe
echo.
echo 실행 파일을 .exe로 변환하려면:
echo 1. dist\FreeQrs_vfree1 폴더의 FreeQrs_vfree1.exe를 사용하거나
echo 2. Launch4j를 사용하여 단일 .exe 파일로 변환하세요
echo.
pause

