@echo off
setlocal enabledelayedexpansion
title Realme Narzo 30A (RMX3171) - Safe Debloat & OTA Blocker

echo ========================================================
echo  Realme Narzo 30A (RMX3171) - Realme UI 1.0 Debloater
echo  Keeps all Google apps and core system services intact.
echo ========================================================
echo.

where adb >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] adb not found in PATH.
    echo Place this script inside your platform-tools folder or add adb to PATH.
    pause
    exit /b 1
)

echo Checking connected device...
adb devices
echo.
set /p confirm="Continue with debloat for user 0? (Y/N): "
if /i not "%confirm%"=="Y" exit /b 0

echo.
echo [1/3] Uninstalling packages listed in debloat-list.txt...
for /f "usebackq tokens=* delims=" %%P in ("debloat-list.txt") do (
    set "line=%%P"
    if not "!line!"=="" (
        if not "!line:~0,1!"=="#" (
            echo   - Removing !line!
            adb shell pm uninstall -k --user 0 !line!
        )
    )
)

echo.
echo [2/3] Handling ColorOS-protected packages (suspend / disable)...
adb shell am force-stop com.coloros.sauhelper
adb shell pm suspend --user 0 com.coloros.sauhelper

adb shell am force-stop com.coloros.lockassistant
adb shell pm suspend --user 0 com.coloros.lockassistant

adb shell am force-stop com.heytap.themestore
adb shell pm disable-user --user 0 com.heytap.themestore
adb shell pm suspend --user 0 com.heytap.themestore

echo.
echo [3/3] Restricting background data for Theme Store...
for /f "tokens=2 delims==" %%U in ('adb shell "dumpsys package com.heytap.themestore | grep -m1 userId="') do (
    set "uid=%%U"
    set "uid=!uid: =!"
    if not "!uid!"=="" (
        echo   - Blacklisting background data for UID !uid!
        adb shell cmd netpolicy add restrict-background-blacklist !uid!
    )
)

echo.
echo Done! Please note:
echo  - ColorOS re-enables Theme Store on reboot, but suspend + background data block persist.
echo  - Use restore.bat if you ever want to revert these changes.
pause
