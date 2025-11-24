@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 자동 빌드 스크립트
echo Launch4j 자동 다운로드 및 빌드
echo ========================================
echo.

REM Launch4j 포터블 버전 다운로드
set LAUNCH4J_DIR=launch4j-portable
set LAUNCH4J_URL=https://sourceforge.net/projects/launch4j/files/launch4j-3/3.50/launch4j-3.50-win32.zip/download

echo [1/5] Launch4j 확인 중...
if exist "%LAUNCH4J_DIR%\launch4j.exe" (
    echo Launch4j가 이미 다운로드되어 있습니다.
    goto :build_jar
)

echo Launch4j를 찾을 수 없습니다. 다운로드를 시도합니다...
echo.

REM Launch4j 다운로드 디렉토리 생성
if not exist "%LAUNCH4J_DIR%" mkdir "%LAUNCH4J_DIR%"

echo [2/5] Launch4j 다운로드 중...
echo 이 작업은 인터넷 연결이 필요합니다...
echo.

REM PowerShell을 사용하여 다운로드
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%LAUNCH4J_URL%' -OutFile '%LAUNCH4J_DIR%\launch4j.zip'}"

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 다운로드 실패
    echo ========================================
    echo.
    echo Launch4j 자동 다운로드에 실패했습니다.
    echo.
    echo 수동 다운로드 방법:
    echo 1. http://launch4j.sourceforge.net/ 방문
    echo 2. Launch4j 다운로드 및 설치
    echo 3. 또는 build-exe-single.bat 실행
    echo.
    pause
    exit /b 1
)

echo 다운로드 완료. 압축 해제 중...
powershell -Command "Expand-Archive -Path '%LAUNCH4J_DIR%\launch4j.zip' -DestinationPath '%LAUNCH4J_DIR%' -Force"

REM Launch4j 실행 파일 찾기
for /r "%LAUNCH4J_DIR%" %%f in (launch4j.exe) do set LAUNCH4J_EXE=%%f

if not exist "%LAUNCH4J_EXE%" (
    echo Launch4j 실행 파일을 찾을 수 없습니다.
    echo 수동으로 Launch4j를 설치하세요.
    pause
    exit /b 1
)

echo Launch4j 준비 완료!
echo.

:build_jar
REM Java 버전 확인
echo [3/5] Java 버전 확인 중...
java -version
if %errorlevel% neq 0 (
    echo 오류: Java가 설치되어 있지 않습니다.
    pause
    exit /b 1
)
echo.

REM Gradle로 fat JAR 빌드
echo [4/5] JAR 파일 빌드 중...
call gradlew.bat clean build
if %errorlevel% neq 0 (
    echo 오류: JAR 파일 빌드에 실패했습니다.
    pause
    exit /b 1
)
echo.

REM dist 디렉토리 생성
if not exist "dist" mkdir dist

REM Launch4j 실행 파일 찾기
if not defined LAUNCH4J_EXE (
    if exist "%LAUNCH4J_DIR%\launch4j.exe" (
        set LAUNCH4J_EXE=%LAUNCH4J_DIR%\launch4j.exe
    ) else (
        for /r "%LAUNCH4J_DIR%" %%f in (launch4j.exe) do set LAUNCH4J_EXE=%%f
    )
)

if not exist "%LAUNCH4J_EXE%" (
    REM 시스템 PATH에서 Launch4j 찾기
    where launch4j >nul 2>&1
    if %errorlevel% equ 0 (
        set LAUNCH4J_EXE=launch4j
    ) else (
        echo Launch4j를 찾을 수 없습니다.
        echo 수동으로 Launch4j를 설치하세요.
        pause
        exit /b 1
    )
)

REM Launch4j로 .exe 생성
echo [5/5] 실행 파일(.exe) 생성 중...
echo.

REM Launch4j를 명령줄에서 실행
"%LAUNCH4J_EXE%" launch4j-config.xml

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 빌드 실패
    echo ========================================
    echo.
    echo Launch4j 실행 중 오류가 발생했습니다.
    echo.
    echo 확인 사항:
    echo 1. launch4j-config.xml 파일이 올바른지
    echo 2. JAR 파일이 build\libs\FreeQrs-1.0.0.jar에 있는지
    echo 3. icon.ico 파일이 src\main\resources\icon.ico에 있는지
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
echo 단일 실행 파일이 성공적으로 생성되었습니다!
echo.
pause

