@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 빌드 (대안 방법)
echo ========================================
echo.
echo WiX 오류를 우회하여 실행 파일을 생성합니다.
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

REM jpackage로 app-image 생성 후 단일 실행 파일 추출
echo [3/3] 실행 파일 생성 중...
echo app-image 타입으로 생성 후 실행 파일을 추출합니다...
echo.

REM 먼저 app-image로 생성 (WiX 불필요)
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
    pause
    exit /b 1
)

REM 실행 파일을 dist 루트로 복사
if exist "dist\FreeQrs_vfree1\FreeQrs_vfree1.exe" (
    copy "dist\FreeQrs_vfree1\FreeQrs_vfree1.exe" "dist\FreeQrs_vfree1.exe"
    echo.
    echo ========================================
    echo 빌드 성공!
    echo ========================================
    echo.
    echo 실행 파일 위치: dist\FreeQrs_vfree1.exe
    echo.
    echo 참고: 이 파일은 dist\FreeQrs_vfree1\ 폴더의 런타임을 필요로 합니다.
    echo       완전한 단일 .exe를 원하면 Launch4j를 사용하세요.
    echo.
) else (
    echo 실행 파일을 찾을 수 없습니다.
    pause
    exit /b 1
)

pause

