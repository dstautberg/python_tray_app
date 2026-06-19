# MyTrayApp

A minimal Python system tray application for Windows. It does nothing but
show an icon in the tray with an "Open" and "Quit" menu item — a clean
starting point for you to build on.

## Files

| File                    | Purpose                                              |
|--------------------------|-------------------------------------------------------|
| `tray_app.py`            | The application itself                                |
| `requirements.txt`       | Python dependencies                                   |
| `build.bat`               | Packages the script into a standalone `.exe`          |
| `install_startup.bat`     | Adds the exe to Windows startup (current user only)   |
| `uninstall_startup.bat`   | Removes it from startup                               |

## Setup (run on Windows)

1. Install Python 3.9+ from python.org if you don't already have it
   (tick "Add Python to PATH" during install).
2. Open this folder in a terminal (PowerShell or cmd).
3. (Optional but recommended) create a virtual environment:
   ```
   python -m venv venv
   venv\Scripts\activate
   ```
4. Run `build.bat`. This installs dependencies and produces
   `dist\MyTrayApp.exe` — a single file with no console window.
5. Run `install_startup.bat`. This creates a shortcut to the exe in:
   ```
   %APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
   ```
   Anything in that folder launches automatically when you log in —
   no admin rights, no registry editing, no scheduled task needed.

That's it. Log out and back in (or restart), and the icon should appear
in your system tray (you may need to click the "^" arrow to show hidden
icons, then optionally drag it onto the visible tray).

## Testing without building an exe

While developing, you can just run:
```
pythonw tray_app.py
```
`pythonw` (not `python`) suppresses the console window. Right-click the
tray icon and choose "Quit" to stop it, or find `pythonw.exe` in Task
Manager.

## Customizing

- **Icon**: `create_icon_image()` draws a simple circle+letter at
  runtime. Swap it for `Image.open("icon.png")` if you have your own
  `.png`/`.ico` (place it next to `tray_app.py` and add it as a
  PyInstaller data file with `--add-data "icon.png;."` in `build.bat`).
- **Menu items / actions**: edit the `pystray.Menu(...)` block and add
  your own functions like `on_open`.
- **Background work**: if you want the app to do something continuously
  (e.g. poll an API, watch a folder), start a `threading.Thread` in
  `main()` before `icon.run()`. Don't block the main thread — `icon.run()`
  must own it for the tray icon to stay responsive.

## Uninstalling

Run `uninstall_startup.bat` to remove the startup shortcut. Delete the
project folder to remove everything else.

## Notes

- This uses the Windows Startup-folder approach rather than the Registry
  `Run` key or Task Scheduler. It's the simplest reliable method, is
  visible/editable by just opening the folder, and doesn't require admin
  rights. If you specifically want it to start even before login (e.g. on
  a shared machine) or to run as SYSTEM, Task Scheduler is the right tool
  instead — let me know if you'd like that version.
- Antivirus/SmartScreen sometimes flags freshly-built PyInstaller exes
  since they're unsigned and not "well known" yet. This is a common false
  positive for small PyInstaller apps, not a sign of a problem with the
  code.
