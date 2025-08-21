@echo off
title ZENROF FPS BOOSTER
color 0D
:menu
cls
echo.
echo ================================
echo        ZENROF FPS BOOSTER      
echo ================================
echo.
echo [1] Boost FPS for a game
echo [2] Exit
echo.
set /p choice=Select an option: 

if "%choice%"=="1" goto boost
if "%choice%"=="2" exit
goto menu

:boost
cls
echo.
echo [ZENROF BOOSTER] Enter your game's process name (e.g. chrome.exe, RobloxPlayerBeta.exe):
set /p game=Game Process: 

tasklist | findstr /i "%game%" >nul
if %errorlevel%==0 (
    echo [✓] %game% detected. Boosting priority...
    wmic process where name="%game%" CALL setpriority 128
) else (
    echo [!] %game% not running. Launch your game first.
)

echo [✓] Disabling SysMain service...
sc stop SysMain >nul
sc config SysMain start= disabled >nul

echo [✓] Clearing temp files...
del /q /f "%TEMP%\*" >nul 2>&1

for %%A in (OneDrive.exe YourPhone.exe SearchApp.exe Cortana.exe) do (
    taskkill /f /im %%A >nul 2>&1
    echo [✓] Terminated %%A
)

echo [✓] Enabling GPU acceleration...
reg add "HKCU\Software\Microsoft\Avalon.Graphics" /v DisableHWAcceleration /t REG_DWORD /d 0 /f >nul

echo.
echo [ZENROF BOOSTER] Tweaks applied for %game%. Enjoy smoother gameplay!
pause
goto menu
