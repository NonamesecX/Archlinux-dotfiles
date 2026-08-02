import time
import subprocess

def matar(app):
    subprocess.run(["pkill", "-f", app], stderr=subprocess.DEVNULL)

def abrir(app, workspace):
    subprocess.run([
        "hyprctl",
        "dispatch",
        f'hl.dsp.exec_cmd("{app}", {{ workspace = "{workspace} silent" }})'
    ])

for app in [
    "firefox",
    "kitty",
    "BurpSuite",
    "Obsidian",
]:
    matar(app)

time.sleep(1)

abrir("firefox https://tryhackme.com/challenges https://claude.ai https://www.youtube.com/results?search_query=coding+music", 1)
abrir("BurpSuite/BurpSuite", 1)
abrir("kitty", 2)
abrir("kitty", 2)
abrir("kitty", 3)
abrir("~/Downloads/Obsidian-1.12.7.AppImage", 3)
