@echo off
setlocal enabledelayedexpansion
title Realme Narzo 30A (RMX3171) - Safe Debloat (RUI 1.0 & RUI 2.0)

echo ========================================================
echo  Realme Narzo 30A (RMX3171) - Safe Debloat & OTA Blocker
echo  Supports Realme UI 1.0 (Android 10) & 2.0 (Android 11)
echo ========================================================
echo.

where adb >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] adb not found in PATH.
    echo Place this script inside your platform-tools folder.
    pause
    exit /b 1
)

echo Checking connected device...
adb devices
echo.
echo Select your Realme UI version:
echo   1 = Realme UI 1.0 (Android 10 - RMX3171_11_A.17)
echo   2 = Realme UI 2.0 (Android 11 - RMX3171_11_C.07)
set /p rui="Enter 1 or 2: "

if "%rui%"=="1" (
    set "listfile=debloat-list.txt"
) else if "%rui%"=="2" (
    set "listfile=rui2-debloat-list.txt"
) else (
    echo Invalid choice.
    pause
    exit /b 1
)

echo.
set /p gmode="Also remove extra Google apps for Minimal Google setup? (Y/N): "
echo.
set /p confirm="Continue debloat using %listfile%? (Y/N): "
if /i not "%confirm%"=="Y" exit /b 0

echo.
echo [1/3] Removing OEM bloat & OTA packages from %listfile%...
for /f "usebackq tokens=* delims=" %%P in ("%listfile%") do (
    set "line=%%P"
    if not "!line!"=="" (
        if not "!line:~0,1!"=="#" (
            echo   - Removing !line!
            adb shell pm uninstall -k --user 0 !line!
        )
    )
)

if /i "%gmode%"=="Y" (
    echo.
    echo [2/3] Removing extra Google apps (Minimal Google mode)...
    for /f "usebackq tokens=* delims=" %%G in ("google-minimal-remove.txt") do (
        set "gline=%%G"
        if not "!gline!"=="" (
            if not "!gline:~0,1!"=="#" (
                echo   - Removing !gline!
                adb shell pm uninstall -k --user 0 !gline!
            )
        )
    )
)

echo.
echo [3/3] Suspending ColorOS-protected packages...
adb shell am force-stop com.coloros.sauhelper
adb shell pm suspend --user 0 com.coloros.sauhelper
adb shell am force-stop com.coloros.lockassistant
adb shell pm suspend --user 0 com.coloros.lockassistant

if "%rui%"=="1" (
    adb shell am force-stop com.heytap.themestore
    adb shell pm disable-user --user 0 com.heytap.themestore
    adb shell pm suspend --user 0 com.heytap.themestore
)

echo.
echo Done! Please reboot your phone once to verify everything runs smoothly.
echo Use restore.bat if you ever want to restore removed packages.
pause
