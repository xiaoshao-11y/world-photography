@echo off
rem ====================================================
rem  Push update to GitHub Pages (double-click to run)
rem  Uses absolute git path; no interactions needed.
rem ====================================================
set "GIT=C:\Program Files\Git\cmd\git.exe"
if not exist "%GIT%" set "GIT=C:\Program Files (x86)\Git\cmd\git.exe"
if not exist "%GIT%" (
    echo [ERROR] git.exe not found. Please install Git for Windows.
    pause
    exit /b 1
)
cd /d "%~dp0"
echo [1/3] Adding changes...
"%GIT%" add -A
echo [2/3] Committing...
"%GIT%" commit -m "update site content" >nul 2>&1
if errorlevel 1 echo (nothing new to commit)
echo [3/3] Pushing to GitHub...
"%GIT%" push
if errorlevel 1 (
    echo.
    echo [FAILED] see error above.
) else (
    echo.
    echo ============================================
    echo  PUSH OK! Site refreshes in 1-2 minutes.
    echo  https://xiaoshao-11y.github.io/world-photography/
    echo ============================================
)
pause