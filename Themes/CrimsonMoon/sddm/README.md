# CrimsonMoon — SDDM Theme & Configuration

A customized version of the **Elarun SDDM theme**, adapted for the CrimsonMoon rice from the Archlinux-dotfiles project.

This setup includes a customized login screen, a matching CrimsonMoon wallpaper, themed login fields, session and keyboard layout selectors, and optional SDDM system configuration files.

The goal of this guide is to reproduce the same SDDM appearance and configuration used in the original CrimsonMoon setup.

---

## 1. Directory Structure

The `sddm` directory contains the following files:

```
sddm/
├── README.md
│
├── elarun/
│   ├── Main.qml
│   ├── metadata.desktop
│   ├── theme.conf
│   ├── README
│   ├── angle-down.png
│   ├── elarun.jpg
│   └── images/
│       ├── background.png
│       ├── lock.png
│       ├── login_active.png
│       ├── login_normal.png
│       ├── rectangle.png
│       ├── rectangle_overlay.png
│       ├── session_normal.png
│       ├── system_hibernate.png
│       ├── system_reboot.png
│       ├── system_shutdown.png
│       ├── system_suspend.png
│       ├── system_switch_user.png
│       └── user_icon.png
│
├── sddm.conf.d/
│   ├── cursor.conf
│   ├── display.conf
│   └── theme.conf
│
└── Wallpapers/
    └── Crimson.png
```

### What each directory contains

|File / Directory|Purpose|
|---|---|
|`elarun/`|Complete customized SDDM theme|
|`elarun/Main.qml`|Login screen layout and visual styling|
|`elarun/theme.conf`|Theme configuration, including wallpaper location|
|`elarun/metadata.desktop`|Theme metadata and original attribution|
|`elarun/images/`|Theme artwork and interface assets|
|`Wallpapers/Crimson.png`|CrimsonMoon login wallpaper|
|`sddm.conf.d/theme.conf`|Selects Elarun as the active SDDM theme|
|`sddm.conf.d/cursor.conf`|Optional cursor configuration|
|`sddm.conf.d/display.conf`|Display server and greeter environment configuration|

The original Elarun directory is kept complete, including image assets that are no longer used by the customized layout. This preserves the original theme resources.

---

## 2. Requirements

Before installing the theme, make sure you have:

- SDDM installed and configured.
    
- Qt 6 support for the SDDM greeter.
    
- A working graphical session.
    
- Administrative privileges (`sudo`).
    

On Arch Linux:

```
sudo pacman -S sddm
```

### Optional cursor theme

This configuration uses:

**Nordzy-cursors**

Install the cursor theme separately and make sure it is available system-wide or in a location accessible to SDDM.

The cursor configuration expects the exact theme name:

```
Nordzy-cursors
```

If you use another cursor theme, change `cursor.conf` accordingly.

---

## 3. Install the SDDM Theme

From the root of the cloned repository, copy the complete Elarun directory to the system SDDM themes location:

```
sudo mkdir -p /usr/share/sddm/themes

sudo cp -a sddm/elarun /usr/share/sddm/themes/
```

The resulting directory must be:

```
/usr/share/sddm/themes/elarun/
```

Do not copy only `Main.qml`. The theme requires its metadata, configuration, images and other assets to work correctly.

---

## 4. Install the CrimsonMoon Wallpaper

The login screen uses the wallpaper included in:

```
sddm/Wallpapers/Crimson.png
```

Since SDDM runs separately from your desktop session, the wallpaper must be stored somewhere the SDDM greeter can access.

Make sure the wallpaper is available at:

```
/usr/share/backgrounds/Crimson.png
```

Then make sure the SDDM theme configuration points to the installed wallpaper.

Edit:

```
sudo nano /usr/share/sddm/themes/elarun/theme.conf
```

Set its contents to:

```
[General]
background=/usr/share/backgrounds/Crimson.png
```

Save the file. The wallpaper should now be accessible to SDDM without changing the permissions of your home directory.

---

## 5. Select the Elarun Theme

The repository includes:

```
sddm/sddm.conf.d/theme.conf
```

Its contents are:

```
[Theme]
Current=elarun
```

This tells SDDM to use the customized Elarun theme.

Before installing, check whether you already have a configuration file at the destination:

```
ls /etc/sddm.conf.d/
```

If you have an existing `theme.conf`, back it up before replacing it.

Install the repository version:

```
sudo mkdir -p /etc/sddm.conf.d

sudo cp sddm/sddm.conf.d/theme.conf /etc/sddm.conf.d/theme.conf
```

The resulting file must be:

```
/etc/sddm.conf.d/theme.conf
```

---

## 6. Optional: Cursor Configuration

The repository also includes:

```
sddm/sddm.conf.d/cursor.conf
```

This configuration sets the Nordzy cursor theme:

```
[Theme]
CursorTheme=Nordzy-cursors
```

If Nordzy-cursors is installed and you want SDDM to use it, install the configuration:

```
sudo cp sddm/sddm.conf.d/cursor.conf /etc/sddm.conf.d/cursor.conf
```

If you use a different cursor theme, edit the file before installing it.

---

## 7. Optional: Display Server Configuration

The `display.conf` file contains the display configuration used on the original CrimsonMoon setup.

Its contents are:

```
[General]
DisplayServer=x11
GreeterEnvironment=XCURSOR_THEME=Nordzy-cursors,XCURSOR_SIZE=28

[Wayland]
CompositorCommand=env XCURSOR_THEME=Nordzy-cursors XCURSOR_SIZE=28 weston --shell=kiosk
```

The original setup uses **X11 for the SDDM greeter**, while the desktop session runs **Hyprland on Wayland**.

The `DisplayServer=x11` setting was necessary to solve a black-screen issue on the original machine.

If you want to reproduce that exact display configuration, first review your existing SDDM settings and back them up.

Then install:

```
sudo cp sddm/sddm.conf.d/display.conf /etc/sddm.conf.d/display.conf
```

**Warning:** This configuration is hardware- and system-dependent. It is not required by the Elarun theme itself.

Do not install it blindly if your SDDM greeter already works correctly with another display server configuration. The Weston command is relevant only when using the Wayland greeter configuration.

---

## 8. Test the Theme

Before restarting SDDM, test the theme manually:

```
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/elarun
```

This opens a test instance of the login screen without ending your current desktop session.

Check the following:

- Wallpaper is displayed correctly.
    
- Login and password fields use the CrimsonMoon colors.
    
- Text is readable.
    
- Session selector has the correct appearance.
    
- Keyboard layout selector has the correct appearance.
    
- Buttons and interface elements are displayed correctly.
    

If the wallpaper does not appear, verify the absolute path in:

```
/usr/share/sddm/themes/elarun/theme.conf
```

Also check that the wallpaper file exists and is readable.

---

## 9. Apply the Theme

Once the test is successful, reboot the system to see the theme on the actual login screen:

```
sudo reboot
```

Alternatively, you can restart SDDM:

```
sudo systemctl restart sddm
```

**Warning:** Restarting SDDM terminates the current graphical session. Save your work before executing this command.

---

## 10. CrimsonMoon Color Palette

The customized theme follows the CrimsonMoon color palette:

|Element|Color|
|---|---|
|Background|`#16090D`|
|Panels|`#210D13`|
|Selection|`#641B2B`|
|Accent|`#FF4058`|
|Secondary|`#FF9A91`|
|Text|`#FFF1E6`|
|Muted|`#8A7378`|

The styling is applied directly in `Main.qml`.

The customized interface includes:

- Dark login and password fields.
    
- Cream-colored input text.
    
- Crimson borders and focus states.
    
- Matching session selector.
    
- Matching keyboard layout selector.
    
- Crimson-themed dropdown menus.
    
- Customized interface labels and action bar.
    

The original decorative rectangle elements were removed from the customized QML layout. The original image assets remain in the theme directory.

---

## 11. Customization

### Change the wallpaper

Edit:

```
/usr/share/sddm/themes/elarun/theme.conf
```

Change the `background` property to the absolute path of your preferred image.

Example:

```
[General]
background=/usr/share/backgrounds/MyWallpaper.png
```

### Change the theme colors

Edit:

```
/usr/share/sddm/themes/elarun/Main.qml
```

The main CrimsonMoon colors are defined in the component styling properties.

You can customize them while preserving the original layout.

### Change the cursor

Edit:

```
/etc/sddm.conf.d/cursor.conf
```

Set `CursorTheme` to the exact name of an installed cursor theme.

---

## 12. Uninstallation

To remove the customized theme:

```
sudo rm -rf /usr/share/sddm/themes/elarun
```

To remove the installed wallpaper:

```
rm -f "$HOME/Wallpapers/Crimson.png"
```

To remove the theme selection configuration:

```
sudo rm -f /etc/sddm.conf.d/theme.conf
```

If you installed the optional cursor and display configurations specifically for CrimsonMoon, you can remove them with:

```
sudo rm -f /etc/sddm.conf.d/cursor.conf
sudo rm -f /etc/sddm.conf.d/display.conf
```

**Important:** Only remove configuration files that you installed for this setup. Restore your previous SDDM configuration if you had one.

---

## 13. Credits and Licensing

### Original Elarun Theme

This project is based on the original **Elarun** SDDM theme.

Original author:

**Reza Fatahilah Shah**

The original theme metadata identifies the project as GPL-licensed. Original copyright and attribution information are retained in the theme files.

The original Elarun theme also includes work from other contributors. Their original notices should remain intact.

### CrimsonMoon Modifications

The following customizations were made for this rice:

- CrimsonMoon color palette.
    
- Customized login and password fields.
    
- Customized session and keyboard layout selectors.
    
- Customized dropdown menu colors.
    
- Updated interface text and accent colors.
    
- Removal of the original decorative rectangle elements.
    
- Integration of the CrimsonMoon wallpaper.
    

The original theme structure and attribution are preserved.

### Wallpaper

The wallpaper is included in this repository under:

```
sddm/Wallpapers/Crimson.png
```

Please check the applicable license and attribution requirements before redistributing the artwork separately.

---

**CrimsonMoon — SDDM configuration**

Part of the Archlinux-dotfiles project.
