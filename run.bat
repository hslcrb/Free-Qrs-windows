@echo off
chcp 65001 >nul
echo FreeQrs 실행 중...
echo.

if not exist "gradlew.bat" (
    echo Gradle Wrapper가 없습니다. Gradle Wrapper를 생성합니다...
    gradle wrapper
    if errorlevel 1 (
        echo Gradle Wrapper 생성 실패!
        echo Gradle이 설치되어 있는지 확인하세요.
        pause
        exit /b 1
    )
)

echo 빌드 및 실행 중...
call gradlew.bat run

if errorlevel 1 (
    echo 실행 중 오류가 발생했습니다.
    pause
)
