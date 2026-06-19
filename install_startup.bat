@echo off
REM Adds a shortcut to MyTrayApp.exe in the current user's Startup folder,
REM so it launches automatically when Windows starts (no admin rights needed).
REM Run this AFTER build.bat has produced dist\MyTrayApp.exe.

setlocal
set "EXE_PATH=%~dp0dist\MyTrayApp.exe"
set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT_PATH=%STARTUP_DIR%\MyTrayApp.lnk"

if not exist "%EXE_PATH%" (
    echo Could not find %EXE_PATH%
    echo Run build.bat first.
    pause
    exit /b 1
)

powershell -NoProfile -Command ^
    "$s = (New-Object -ComObject WScript.Shell).CreateShortcut('%SHORTCUT_PATH%'); ^
     $s.TargetPath = '%EXE_PATH%'; ^
     $s.WorkingDirectory = '%~dp0dist'; ^
     $s.Save()"

echo.
echo Shortcut created at:
echo %SHORTCUT_PATH%
echo MyTrayApp will now start automatically on login.
pause
