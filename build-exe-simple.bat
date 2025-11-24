@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 빌드 스크립트 (간단 버전)
echo ========================================
echo.
echo 이 스크립트는 fat JAR를 생성하고,
echo jpackage를 사용하여 실행 파일을 만듭니다.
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

REM jpackage로 실행 파일 생성
echo [3/3] 실행 파일(.exe) 생성 중...
echo 이 작업은 몇 분 정도 소요될 수 있습니다...
echo.

REM jpackage 실행 (JavaFX 런타임 포함)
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
    echo 가능한 원인 및 해결 방법:
    echo.
    echo 1. jpackage가 없습니다
    echo    - Java 14 이상이 필요합니다
    echo    - java -version으로 버전 확인
    echo.
    echo 2. WiX Toolset이 없습니다 (Windows .exe 생성에 필요)
    echo    - 다운로드: https://wixtoolset.org/
    echo    - 설치 후 PATH에 추가
    echo.
    echo 3. JavaFX 모듈 경로 문제
    echo    - build.gradle에서 JavaFX 의존성 확인
    echo.
    echo 대안: Launch4j를 사용하여 JAR를 .exe로 변환할 수 있습니다.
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
echo 실행 파일이 성공적으로 생성되었습니다!
echo.
pause

