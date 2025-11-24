@echo off
chcp 65001 >nul
echo ========================================
echo 배너 이미지 확인 및 수정
echo ========================================
echo.

if not exist "dist\banner.bmp" (
    echo 배너 이미지가 없습니다.
    echo.
    echo 배너 이미지 요구사항:
    echo - 위치: dist\banner.bmp
    echo - 크기: 164x314 픽셀 (권장)
    echo - 형식: 24비트 BMP
    echo.
    echo 배너 이미지를 준비한 후 다시 빌드하세요.
    echo 또는 FreeQrs_Setup.iss에서 WizardImageFile 줄을 주석 처리하세요.
    echo.
    pause
    exit /b 0
)

echo 배너 이미지가 존재합니다.
echo.
echo 배너 이미지가 유효하지 않다면:
echo 1. 24비트 BMP 형식인지 확인
echo 2. 크기가 164x314 픽셀인지 확인 (권장)
echo 3. 이미지 편집 프로그램으로 다시 저장
echo.
echo 또는 FreeQrs_Setup.iss에서 WizardImageFile 줄을 주석 처리하여
echo 배너 없이 설치 프로그램을 만들 수 있습니다.
echo.
pause

