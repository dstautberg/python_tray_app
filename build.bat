@echo off
REM Builds tray_app.py into a single standalone .exe with no console window.
REM Run this on Windows, inside the project folder, with a Python venv active.

pip install pyinstaller pystray pillow

pyinstaller --noconfirm --onefile --windowed --name "MyTrayApp" tray_app.py

echo.
echo Build complete. Find your exe at: dist\MyTrayApp.exe
pause
