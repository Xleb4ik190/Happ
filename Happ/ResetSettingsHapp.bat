@echo off
setlocal

set "username=%USERNAME%"
set "target_dir=%USERPROFILE%\AppData\Local\Happ"

echo Starting Happ settings reset...
echo.

if exist "%target_dir%" (
    echo Cleaning AppData cache and settings...
    del /q "%target_dir%\*" 2>nul
    for /d %%d in ("%target_dir%\*") do rd /s /q "%%d" 2>nul
    echo - AppData cleaned
) else (
    echo - AppData dir not found (already clean)
)

echo.
echo Cleaning Registry settings...

reg delete "HKCU\Software\Happ" /f 2>nul
if %errorlevel% equ 0 (
    echo - Happ settings removed
) else (
    echo - Happ settings not found (already clean)
)

reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "Happ" /f 2>nul
if %errorlevel% equ 0 (
    echo - Autostart entry removed
) else (
    echo - Autostart entry not found (already clean)
)

echo.
echo Settings reset complete!
echo.

endlocal
