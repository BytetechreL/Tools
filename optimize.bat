@echo off
title Zenrof Optimizer
color 05

echo [01] Clear Temp Files
echo [02] Flush DNS Cache
echo [03] Purge Clipboard
echo [04] Clean Prefetch Data
echo [05] Clean Thumbnail Cache
echo [06] Reset Network Adapter
echo [07] Optimize Power Plan
echo [08] Restart Explorer
echo [09] Kill Notepad
echo [10] Clean Internet Cache
echo [11] Disable Startup Apps
echo [12] Disable Superfetch
echo [13] Disable Search Indexing
echo [14] Disable Xbox Game Bar
echo [15] Disable Cortana
echo [16] Disable Telemetry
echo [17] Disable Error Reporting
echo [18] Disable Remote Assistance
echo [19] Disable Background Apps
echo [20] Disable Location Tracking
echo [21] Disable Feedback Requests
echo [22] Disable Automatic Maintenance
echo [23] Disable Windows Tips
echo [24] Disable SmartScreen
echo [25] Disable OneDrive Sync
echo.

set /p opt=Enter optimization number: 
if not defined opt goto main

if "%opt%"=="01" call :opt1
if "%opt%"=="02" call :opt2
if "%opt%"=="03" call :opt3
if "%opt%"=="04" call :opt4
if "%opt%"=="05" call :opt5
if "%opt%"=="06" call :opt6
if "%opt%"=="07" call :opt7
if "%opt%"=="08" call :opt8
if "%opt%"=="09" call :opt9
if "%opt%"=="10" call :opt10
if "%opt%"=="11" call :opt11
if "%opt%"=="12" call :opt12
if "%opt%"=="13" call :opt13
if "%opt%"=="14" call :opt14
if "%opt%"=="15" call :opt15
if "%opt%"=="16" call :opt16
if "%opt%"=="17" call :opt17
if "%opt%"=="18" call :opt18
if "%opt%"=="19" call :opt19
if "%opt%"=="20" call :opt20
if "%opt%"=="21" call :opt21
if "%opt%"=="22" call :opt22
if "%opt%"=="23" call :opt23
if "%opt%"=="24" call :opt24
if "%opt%"=="25" call :opt25
goto main

:opt1
echo Clearing temp files...
del /q /f "%TEMP%\*.*"
goto pause

:opt2
echo Flushing DNS cache...
ipconfig /flushdns
goto pause

:opt3
echo Purging clipboard...
echo off | clip
goto pause

:opt4
echo Cleaning prefetch data...
del /q /f C:\Windows\Prefetch\*.*
goto pause

:opt5
echo Cleaning thumbnail cache...
del /q /f "%APPDATA%\Microsoft\Windows\Explorer\thumbcache_*.db"
goto pause

:opt6
echo Resetting network adapter...
netsh interface set interface "Ethernet" admin=disable
ping localhost -n 2 >nul
netsh interface set interface "Ethernet" admin=enable
goto pause

:opt7
echo Optimizing power plan...
powercfg -setactive SCHEME_MAX
goto pause

:opt8
echo Restarting Explorer...
taskkill /f /im explorer.exe >nul
start explorer.exe
goto pause

:opt9
echo Killing Notepad...
taskkill /f /im notepad.exe >nul
goto pause

:opt10
echo Cleaning Internet cache...
RunDll32.exe InetCpl.cpl,ClearMyTracksByProcess 8
goto pause

:opt11
echo Disabling startup apps...
reg delete HKCU\Software\Microsoft\Windows\CurrentVersion\Run /f
goto pause

:opt12
echo Disabling Superfetch...
sc stop "SysMain"
goto pause

:opt13
echo Disabling Search Indexing...
sc stop "WSearch"
goto pause

:opt14
echo Disabling Xbox Game Bar...
reg add HKCU\Software\Microsoft\Windows\GameBar /v AllowAutoGameMode /t REG_DWORD /d 0 /f
goto pause

:opt15
echo Disabling Cortana...
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\Search /v CortanaConsent /t REG_DWORD /d 0 /f
goto pause

:opt16
echo Disabling telemetry...
reg add HKLM\Software\Policies\Microsoft\Windows\DataCollection /v AllowTelemetry /t REG_DWORD /d 0 /f
goto pause

:opt17
echo Disabling error reporting...
reg add HKLM\Software\Microsoft\Windows\Windows Error Reporting /v Disabled /t REG_DWORD /d 1 /f
goto pause

:opt18
echo Disabling remote assistance...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v fAllowToGetHelp /t REG_DWORD /d 0 /f
goto pause

:opt19
echo Disabling background apps...
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications /v GlobalUserDisabled /t REG_DWORD /d 1 /f
goto pause

:opt20
echo Disabling location tracking...
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location /v Value /t REG_SZ /d Deny /f
goto pause

:opt21
echo Disabling feedback requests...
reg add HKCU\Software\Microsoft\Siuf\Rules /v NumberOfSIUFInPeriod /t REG_DWORD /d 0 /f
goto pause

:opt22
echo Disabling automatic maintenance...
reg add HKLM\Software\Microsoft\Windows\CurrentVersion\Reliability /v MaintenanceDisabled /t REG_DWORD /d 1 /f
goto pause

:opt23
echo Disabling Windows tips...
reg add HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager /v SubscribedContent-310093Enabled /t REG_DWORD /d 0 /f
goto pause

:opt24
echo Disabling SmartScreen...
reg add HKLM\Software\Microsoft\Windows\CurrentVersion\Explorer /v SmartScreenEnabled /t REG_SZ /d Off /f
goto pause

:opt25
echo Disabling OneDrive sync...
taskkill /f /im OneDrive.exe
goto pause

:pause
echo.
pause >nul
goto main
