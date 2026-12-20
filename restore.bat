@echo off
setlocal enabledelayedexpansion
title Realme Narzo 30A (RMX3171) - Restore Packages

echo ========================================================
echo  Realme Narzo 30A (RMX3171) - Restore Debloated Packages
echo ========================================================
echo.

where adb >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] adb not found in PATH.
    pause
    exit /b 1
)

adb devices
echo.
set /p confirm="Restore all packages in debloat-list.txt? (Y/N): "
if /i not "%confirm%"=="Y" exit /b 0

echo.
echo [1/2] Reinstalling packages for user 0...
for /f "usebackq tokens=* delims=" %%P in ("debloat-list.txt") do (
    set "line=%%P"
    if not "!line!"=="" (
        if not "!line:~0,1!"=="#" (
            echo   - Restoring !line!
            adb shell cmd package install-existing --user 0 !line!
        )
    )
)

echo.
echo [2/2] Re-enabling / unsuspending protected packages...
adb shell pm unsuspend --user 0 com.coloros.sauhelper
adb shell pm enable --user 0 com.coloros.sauhelper

adb shell pm unsuspend --user 0 com.coloros.lockassistant
adb shell pm enable --user 0 com.coloros.lockassistant

adb shell pm unsuspend --user 0 com.heytap.themestore
adb shell pm enable --user 0 com.heytap.themestore

for /f "tokens=2 delims==" %%U in ('adb shell "dumpsys package com.heytap.themestore | grep -m1 userId="') do (
    set "uid=%%U"
    set "uid=!uid: =!"
    if not "!uid!"=="" (
        echo   - Removing background data blacklist for UID !uid!
        adb shell cmd netpolicy remove restrict-background-blacklist !uid!
    )
)

echo.
echo Done! Reboot your phone to complete restoration.
pause
