@echo off
chcp 65001 >nul
echo ========================================
echo FreeQrs 실행 파일 생성
echo ========================================
echo.

REM dist 디렉토리 확인
if not exist "dist\FreeQrs_vfree1\FreeQrs_vfree1.exe" (
    echo 오류: dist\FreeQrs_vfree1\FreeQrs_vfree1.exe를 찾을 수 없습니다.
    echo 먼저 build-exe-alternative.bat를 실행하세요.
    pause
    exit /b 1
)

REM 실행 파일을 dist 루트로 복사
copy "dist\FreeQrs_vfree1\FreeQrs_vfree1.exe" "dist\FreeQrs_vfree1.exe" /Y

REM 실행용 배치 파일 생성
echo @echo off > "dist\FreeQrs_vfree1-RUN.bat"
echo cd /d "%%~dp0FreeQrs_vfree1" >> "dist\FreeQrs_vfree1-RUN.bat"
echo FreeQrs_vfree1.exe >> "dist\FreeQrs_vfree1-RUN.bat"

echo.
echo ========================================
echo 완료!
echo ========================================
echo.
echo 실행 방법:
echo 1. dist\FreeQrs_vfree1-RUN.bat 실행 (권장)
echo 2. 또는 dist\FreeQrs_vfree1\FreeQrs_vfree1.exe 직접 실행
echo.
echo 참고: FreeQrs_vfree1 폴더 전체가 필요합니다.
echo.
pause

