

# Dolphin — CrimsonMoon Theme

Custom Dolphin configuration and Qt styling for the **CrimsonMoon** rice.

This directory contains the configuration and visual resources required to reproduce the Dolphin appearance used in CrimsonMoon, including a customized Kvantum theme and KDE color scheme.

## Contents

```
dolphin/
├── dolphinrc
├── color-schemes/
│   └── CrimsonRed.colors
└── Kvantum/
    └── CrimsonRed/
        ├── CrimsonRed.kvconfig
        └── CrimsonRed.svg
```

|File|Purpose|
|---|---|
|`dolphinrc`|Dolphin preferences and interface settings.|
|`CrimsonRed.colors`|KDE color scheme used for application colors.|
|`CrimsonRed.kvconfig`|Kvantum theme configuration, including customized colors.|
|`CrimsonRed.svg`|SVG graphics used by the Kvantum engine.|
|`NOTICE.md`|Original theme attribution and licensing information.|

---

## Requirements

The following packages are required on Arch Linux:

```
sudo pacman -S dolphin kvantum qt6ct
```

- **Dolphin:** KDE file manager.
    
- **Kvantum:** Qt SVG-based theme engine.
    
- **Kvantum Manager:** Graphical application used to install, select and activate Kvantum themes. It is included with the Kvantum package.
    
- **qt6ct:** Qt6 configuration utility, used to select Kvantum as the application style.
    

> This setup targets Qt6 applications. Qt5 applications may require additional Qt5 Kvantum and configuration packages.

---

## Installation

### 1. Install the Dolphin configuration

Back up any existing Dolphin configuration first:

```
mkdir -p ~/.config/backups

[ -f ~/.config/dolphinrc ] && \
cp ~/.config/dolphinrc ~/.config/backups/dolphinrc.backup
```

Copy the configuration:

```
cp dolphinrc ~/.config/dolphinrc
```

Run these commands from this directory, or adjust the source path to match your cloned repository.

### 2. Install the KDE color scheme

Create the color-schemes directory:

```
mkdir -p ~/.local/share/color-schemes
```

Copy the theme:

```
cp color-schemes/CrimsonRed.colors \
~/.local/share/color-schemes/
```

Apply the color scheme:

```
kwriteconfig6 --file kdeglobals \
--group General \
--key ColorScheme CrimsonRed
```

This applies the CrimsonRed KDE color scheme to applications that respect KDE color settings.

### 3. Install the Kvantum theme

Kvantum themes require a directory containing both the `.kvconfig` and `.svg` files.

Create the destination directory:

```
mkdir -p ~/.config/Kvantum
```

Copy the complete theme folder:

```
cp -a Kvantum/CrimsonRed ~/.config/Kvantum/
```

The resulting structure should look like this:

```
~/.config/Kvantum/
├── kvantum.kvconfig
└── CrimsonRed/
    ├── CrimsonRed.kvconfig
    └── CrimsonRed.svg
```

If `kvantum.kvconfig` does not exist, create it:

```
printf '[General]\ntheme=CrimsonRed\n' \
> ~/.config/Kvantum/kvantum.kvconfig
```

**What do these files do?**

- `CrimsonRed.kvconfig` contains the theme's configuration and color definitions.
    
- `CrimsonRed.svg` contains the graphical elements rendered by Kvantum.
    
- `kvantum.kvconfig` tells Kvantum which theme should be active.
    

The `.kvconfig` file is not opened directly. Kvantum reads it when the theme is selected.

### 4. Activate Kvantum

Open Kvantum Manager:

```
kvantummanager
```

Then:

1. Open **Change/Delete Theme**.
    
2. Find `CrimsonRed` in the available themes.
    
3. Select it.
    
4. Click **Use this theme**.
    

The theme should now be active in Kvantum.

### 5. Configure Qt6 applications

Open Qt6 Configuration Tool:

```
qt6ct
```

Under the **Appearance** section:

1. Set the widget style to `kvantum`.
    
2. Apply the changes.
    
3. Keep the Qt color scheme configured according to your preferred setup.
    

For Hyprland, make sure Qt applications can find the Qt6 configuration tool.

Add the following environment variables to your Hyprland environment configuration:

```
env = QT_QPA_PLATFORMTHEME,qt6ct
```

If you prefer to select Kvantum through the environment instead of the style selector, you can also use:

```
env = QT_STYLE_OVERRIDE,kvantum
```

Avoid setting conflicting style overrides.

Restart your session or log out and back in so that applications inherit the updated environment.

### 6. Restart Dolphin

Close all running Dolphin windows and launch it again:

```
dolphin
```

The CrimsonMoon appearance should now be applied.

---

## Personal Configuration Disclaimer

The included `dolphinrc` file contains personal Dolphin preferences from the original author's system.

Depending on your KDE environment, installed plugins, Dolphin version and personal preferences, some settings may behave differently or may not apply as expected.

**Before installing:**

- Back up your existing `~/.config/dolphinrc`.
    
- Review the configuration before replacing your existing file.
    
- Feel free to adapt or remove settings that do not match your setup.
    

This configuration is provided as part of the CrimsonMoon rice for convenience. It is not intended to be a universal Dolphin configuration.

Your existing Dolphin settings may be overwritten when using this file.

---

## Troubleshooting

### Dolphin does not use the Kvantum theme

Check that the theme is installed in:

```
~/.config/Kvantum/CrimsonRed/
```

Make sure both files exist:

```
CrimsonRed.kvconfig
CrimsonRed.svg
```

Also verify that `kvantummanager` shows CrimsonRed as the active theme.

### Qt applications still look different

Open `qt6ct` and verify that the widget style is set to `kvantum`.

Check the environment variable:

```
echo "$QT_QPA_PLATFORMTHEME"
```

Expected output:

```
qt6ct
```

### The color scheme is not applied

Check that the file exists:

```
ls ~/.local/share/color-schemes/CrimsonRed.colors
```

You can reapply it with:

```
kwriteconfig6 --file kdeglobals \
--group General \
--key ColorScheme CrimsonRed
```

Restart the affected applications afterward.

---

## Credits and License

The CrimsonRed Kvantum theme is a modified version of **KvDarkRed**, originally distributed with the Kvantum project.

- **Original project:** [Kvantum](https://github.com/tsujan/Kvantum)
    
- **Original author:** Pedram Pourang (Tsu Jan)
    
- **Original theme:** KvDarkRed
    
- **License:** GPL-3.0-or-later
    

The original theme was adapted for the CrimsonMoon rice, including customized colors and renamed theme files.

The original author retains the copyright of their original work. Modifications and redistribution are subject to the applicable terms of the GPL-3.0-or-later license.

Please refer to the included `NOTICE.md` and license information for further details.

**All credit for the original Kvantum theme and its SVG assets belongs to their respective author.**
