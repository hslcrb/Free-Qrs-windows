@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 단일 실행 파일(.exe) 빌드 스크립트
echo ========================================
echo.
echo 이 스크립트는 Launch4j를 사용하여
echo 단일 .exe 파일을 생성합니다.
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

REM Gradle로 fat JAR 빌드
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

REM Launch4j 확인
echo [3/4] Launch4j 확인 중...
where launch4j >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo Launch4j를 찾을 수 없습니다
    echo ========================================
    echo.
    echo Launch4j 설치 방법:
    echo 1. 다운로드: http://launch4j.sourceforge.net/
    echo 2. 설치 후 PATH에 추가하거나
    echo 3. 아래 경로에 launch4j.exe가 있는지 확인:
    echo    - C:\Program Files\Launch4j\launch4j.exe
    echo    - 또는 설치 경로를 직접 지정
    echo.
    echo 또는 수동으로:
    echo 1. Launch4j 실행
    echo 2. launch4j-config.xml 파일 열기
    echo 3. Build wrapper 클릭
    echo.
    
    REM Launch4j 기본 경로 확인
    if exist "C:\Program Files\Launch4j\launch4j.exe" (
        set LAUNCH4J="C:\Program Files\Launch4j\launch4j.exe"
        echo Launch4j를 기본 경로에서 찾았습니다.
        goto :build
    )
    
    if exist "C:\Program Files (x86)\Launch4j\launch4j.exe" (
        set LAUNCH4J="C:\Program Files (x86)\Launch4j\launch4j.exe"
        echo Launch4j를 기본 경로에서 찾았습니다.
        goto :build
    )
    
    echo Launch4j를 찾을 수 없습니다. 수동으로 빌드하세요.
    pause
    exit /b 1
) else (
    set LAUNCH4J=launch4j
)

:build
REM Launch4j로 .exe 생성
echo [4/4] 실행 파일(.exe) 생성 중...
echo.

%LAUNCH4J% launch4j-config.xml

if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo 빌드 실패
    echo ========================================
    echo.
    echo Launch4j 실행 중 오류가 발생했습니다.
    echo.
    echo 확인 사항:
    echo 1. Launch4j가 올바르게 설치되어 있는지
    echo 2. launch4j-config.xml 파일이 올바른지
    echo 3. JAR 파일이 build\libs\FreeQrs-1.0.0.jar에 있는지
    echo 4. icon.ico 파일이 src\main\resources\icon.ico에 있는지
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
echo 참고: 이 .exe 파일은 Java가 설치된 시스템에서만 실행됩니다.
echo       Java가 포함된 실행 파일을 원하면 jpackage를 사용하세요.
echo.
pause

