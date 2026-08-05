@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo   로컬 작업 결과를 기존 GitHub 로 커밋/푸시합니다.
echo   작업 경로: G:\새 폴더\project\test
echo   GitHub:    https://github.com/loel0827/Test01.git
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\finish-and-push.ps1"
if errorlevel 1 (
  echo.
  echo   오류가 발생했습니다. 위 메시지를 확인하세요.
  echo.
)
pause
