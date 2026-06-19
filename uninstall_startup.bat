@echo off
REM Removes the startup shortcut created by install_startup.bat

set "SHORTCUT_PATH=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\MyTrayApp.lnk"

if exist "%SHORTCUT_PATH%" (
    del "%SHORTCUT_PATH%"
    echo Removed startup shortcut.
) else (
    echo No startup shortcut found.
)
pause
