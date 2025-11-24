@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 빌드 스크립트 (App Image)
echo ========================================
echo.
echo 이 스크립트는 설치 프로그램 없이
echo 바로 실행 가능한 앱 이미지를 생성합니다.
echo.

REM Java 버전 확인
echo [1/3] Java 버전 확인 중...
java -version
if %errorlevel% neq 0 (
    echo 오류: Java가 설치되어 있지 않습니다.
    pause
    exit /b 1
)
echo.

REM Gradle로 fat JAR 빌드
echo [2/3] JAR 파일 빌드 중...
call gradlew.bat clean build
if %errorlevel% neq 0 (
    echo 오류: JAR 파일 빌드에 실패했습니다.
    pause
    exit /b 1
)
echo.

REM dist 디렉토리 생성
if not exist "dist" mkdir dist

REM jpackage로 앱 이미지 생성 (설치 프로그램 없이)
echo [3/3] 앱 이미지 생성 중...
echo 이 작업은 몇 분 정도 소요될 수 있습니다...
echo.

REM jpackage 실행 (app-image 타입 - WiX 불필요)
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
    echo 가능한 원인:
    echo 1. jpackage가 없습니다 (Java 14+ 필요)
    echo 2. JavaFX 모듈 경로 문제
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
echo 실행 파일이 성공적으로 생성되었습니다!
echo.
pause

