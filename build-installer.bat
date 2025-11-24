@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 설치 프로그램 빌드 스크립트
echo ========================================
echo.

REM Inno Setup 확인
echo [1/4] Inno Setup 확인 중...
where iscc >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo Inno Setup을 찾을 수 없습니다.
    echo.
    echo 설치 방법:
    echo 1. https://jrsoftware.org/isdl.php 에서 다운로드
    echo 2. 설치 후 PATH에 추가
    echo.
    
    REM 기본 경로 확인
    if exist "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" (
        set "INNO_SETUP=C:\Program Files (x86)\Inno Setup 6\ISCC.exe"
        echo 기본 경로에서 찾았습니다.
        goto :check_files
    )
    
    if exist "C:\Program Files\Inno Setup 6\ISCC.exe" (
        set "INNO_SETUP=C:\Program Files\Inno Setup 6\ISCC.exe"
        echo 기본 경로에서 찾았습니다.
        goto :check_files
    )
    
    echo Inno Setup을 찾을 수 없습니다.
    echo 수동으로 빌드하세요.
    pause
    exit /b 1
) else (
    set "INNO_SETUP=iscc"
)

:check_files
REM 필수 파일 확인
echo [2/4] 필수 파일 확인 중...

if not exist "dist\FreeQrs_vfree1\FreeQrs_vfree1.exe" (
    echo 오류: dist\FreeQrs_vfree1\FreeQrs_vfree1.exe를 찾을 수 없습니다.
    echo 먼저 build-exe-alternative.bat를 실행하세요.
    pause
    exit /b 1
)

if not exist "src\main\resources\icon.ico" (
    echo 경고: icon.ico를 찾을 수 없습니다.
)

if not exist "dist\banner.bmp" (
    echo 경고: dist\banner.bmp가 없습니다. 기본 이미지가 사용됩니다.
)

echo 확인 완료
echo.

REM dist 디렉토리 생성
if not exist "dist" mkdir dist

REM 설치 프로그램 생성
echo [3/4] 설치 프로그램 생성 중...
echo.

"%INNO_SETUP%" "FreeQrs_Setup.iss"

if %errorlevel% neq 0 (
    echo.
    echo 빌드 실패
    echo.
    echo 확인 사항:
    echo 1. FreeQrs_Setup.iss 파일 확인
    echo 2. dist\FreeQrs_vfree1\ 폴더 확인
    echo.
    pause
    exit /b 1
)

echo.
echo [4/4] 빌드 완료!
echo.

REM 결과 확인
if exist "dist\FreeQrs_Setup_vfree1.exe" (
    echo ========================================
    echo 빌드 성공!
    echo ========================================
    echo.
    echo 설치 프로그램: dist\FreeQrs_Setup_vfree1.exe
    echo.
) else (
    echo 경고: 예상된 파일 이름과 다를 수 있습니다.
    echo dist 폴더를 확인하세요.
)

pause
