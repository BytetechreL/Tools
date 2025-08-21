@echo off
title Zenrof Game Optimizer
color 0D
:MENU
cls
echo ================================
echo     ZENROF GAME OPTIMIZER
echo ================================
echo.
echo [1] Optimize a Running Game
echo [2] Exit
echo.
set /p choice=Select an option: 

if "%choice%"=="1" goto ASKNAME
if "%choice%"=="2" exit
goto MENU

:ASKNAME
cls
echo Enter the game's process name (e.g., valorant.exe):
set /p gameproc=Process name: 
echo.
echo Checking for %gameproc%...
timeout /t 1 >nul
tasklist /FI "IMAGENAME eq %gameproc%" | find /i "%gameproc%" >nul
if errorlevel 1 (
    echo Game not detected. Please make sure it's running.
    timeout /t 2 >nul
    goto MENU
) else (
    echo Game detected! Applying Zenrof optimizations...
    echo.
    echo - Clearing temp files...
    del /q /f "%temp%\*.*" >nul 2>&1
    echo - Setting game priority to HIGH...
    powershell -command "Get-Process '%gameproc:.exe=%' | ForEach-Object { $_.PriorityClass = 'High' }"
    echo - Disabling SysMain service...
    net stop "SysMain" >nul 2>&1
    echo.
    echo Optimization complete. Game should run smoother now!
    echo.
    pause
    goto MENU
)
