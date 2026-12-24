@echo off
setlocal enabledelayedexpansion
title Realme Narzo 30A (RMX3171) - Restore Packages (RUI 1.0 & RUI 2.0)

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
set /p gmode="Also restore extra Google apps? (Y/N): "
echo.
set /p confirm="Restore packages from %listfile%? (Y/N): "
if /i not "%confirm%"=="Y" exit /b 0

echo.
echo [1/3] Reinstalling OEM & OTA packages...
for /f "usebackq tokens=* delims=" %%P in ("%listfile%") do (
    set "line=%%P"
    if not "!line!"=="" (
        if not "!line:~0,1!"=="#" (
            echo   - Restoring !line!
            adb shell cmd package install-existing --user 0 !line!
        )
    )
)

if /i "%gmode%"=="Y" (
    echo.
    echo [2/3] Reinstalling extra Google apps...
    for /f "usebackq tokens=* delims=" %%G in ("google-minimal-remove.txt") do (
        set "gline=%%G"
        if not "!gline!"=="" (
            if not "!gline:~0,1!"=="#" (
                echo   - Restoring !gline!
                adb shell cmd package install-existing --user 0 !gline!
            )
        )
    )
)

echo.
echo [3/3] Re-enabling / unsuspending protected packages...
adb shell pm unsuspend --user 0 com.coloros.sauhelper
adb shell pm enable --user 0 com.coloros.sauhelper
adb shell pm unsuspend --user 0 com.coloros.lockassistant
adb shell pm enable --user 0 com.coloros.lockassistant
adb shell cmd package install-existing --user 0 com.heytap.appplatform
adb shell cmd package install-existing --user 0 com.coloros.weather.service

if "%rui%"=="1" (
    adb shell pm unsuspend --user 0 com.heytap.themestore
    adb shell pm enable --user 0 com.heytap.themestore
)

echo.
echo Done! Reboot your phone to complete restoration.
pause
