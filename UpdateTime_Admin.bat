@echo off
setlocal

:: ============================================================
:: Windows Time Update - Self Elevating Admin Script
:: This requests temporary Administrator elevation via UAC.
:: It does NOT add/change any user account privileges.
:: ============================================================

:: Check for administrative privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo Administrator access is required.
    echo Requesting temporary elevation via UAC...
    echo.
    powershell.exe -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: ------------------------------------------------------------
:: Script is now running elevated
:: ------------------------------------------------------------

echo Configuring Windows Time Service...
sc config w32time start= auto >nul

if errorlevel 1 (
    echo Failed to configure Windows Time Service.
    pause
    exit /b 1
)

echo Starting Windows Time Service...
net start w32time >nul 2>&1

:: Starting an already-running service can return an error, so continue.

echo Configuring NTP Servers...
w32tm /config /manualpeerlist:"time.windows.com time.nist.gov pool.ntp.org" /syncfromflags:manual /update

if errorlevel 1 (
    echo Failed to configure NTP servers.
    pause
    exit /b 1
)

echo.
echo Forcing clock synchronization...
w32tm /resync /force

if errorlevel 1 (
    echo Clock synchronization could not be completed.
    echo Check network connectivity and Windows Time Service status.
    pause
    exit /b 1
)

echo.
echo ============================================================
echo Time update complete!
echo Current System Time: %time%
echo ============================================================
pause

endlocal
