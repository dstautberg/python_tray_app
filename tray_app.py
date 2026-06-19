"""
Minimal Windows system tray application.

- Runs in the background with no console/window.
- Shows an icon in the system tray.
- Right-click menu with at least a Quit option.

Build to a standalone .exe with PyInstaller (see build.bat),
or run directly with: pythonw tray_app.py
"""

import threading
import webbrowser

from PIL import Image, ImageDraw
import pystray


APP_NAME = "MyTrayApp"


def create_icon_image():
    """
    Generate a simple icon at runtime so you don't need an external
    .ico/.png file. Replace this with Image.open('icon.png') if you
    have your own icon.
    """
    size = 64
    image = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)
    draw.ellipse((4, 4, size - 4, size - 4), fill=(60, 120, 220, 255))
    draw.text((22, 18), "T", fill=(255, 255, 255, 255))
    return image


def on_open(icon, item):
    # Example action - replace with whatever your app should do
    webbrowser.open("https://example.com")


def on_quit(icon, item):
    icon.stop()


def main():
    icon = pystray.Icon(
        APP_NAME,
        icon=create_icon_image(),
        title=APP_NAME,
        menu=pystray.Menu(
            pystray.MenuItem("Open", on_open, default=True),
            pystray.MenuItem("Quit", on_quit),
        ),
    )
    icon.run()


if __name__ == "__main__":
    main()
