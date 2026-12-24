# Wallust – CrimsonMoon

This directory contains the Wallust configuration and templates used to generate and apply the **CrimsonMoon** color scheme across selected applications.

Wallust extracts a color palette from an image and uses it to generate configuration files for supported applications. This makes it possible to update the visual appearance of the rice by changing the source image, without manually editing every application's color configuration.

## Features

The CrimsonMoon Wallust setup generates color configurations for:

- **Kitty** – Terminal colors.
    
- **Waybar** – Status bar colors.
    
- **Fastfetch** – Terminal system information colors.
    

Hyprland is intentionally configured separately. Its colors are edited manually in `hyprland.lua` and are not managed by Wallust.

## Requirements

- Arch Linux
    
- [Wallust](https://codeberg.org/explosion-mental/wallust)
    
- Kitty
    
- Waybar
    
- Fastfetch
    

Install the required packages:

```
sudo pacman -S kitty waybar fastfetch
```

Install Wallust using your preferred AUR helper:

```
yay -S wallust
```

## Directory Structure

```
wallust/
├── README.md
├── wallust.toml
├── palette/
│   └── crimson-palette.png
└── templates/
    ├── fastfetch.jsonc
    ├── kitty.conf
    └── waybar.css
```

### Files and their purpose

|File|Purpose|
|---|---|
|`wallust.toml`|Main Wallust configuration|
|`palette/crimson-palette.png`|Reference image used to generate the CrimsonMoon palette|
|`templates/kitty.conf`|Kitty color template|
|`templates/waybar.css`|Waybar color template|
|`templates/fastfetch.jsonc`|Fastfetch color template|

The reference palette image is used for color extraction. It is not necessarily the wallpaper displayed on the desktop.

## Installation

### 1. Install the Wallust configuration

Create the Wallust configuration directory:

```
mkdir -p ~/.config/wallust/templates
```

Copy the configuration file:

```
cp wallust.toml ~/.config/wallust/wallust.toml
```

Copy the templates:

```
cp templates/* ~/.config/wallust/templates/
```

Make sure the files are placed in the correct locations:

```
~/.config/wallust/
├── wallust.toml
└── templates/
    ├── fastfetch.jsonc
    ├── kitty.conf
    └── waybar.css
```

### 2. Configure Kitty

Wallust generates the file:

```
~/.config/kitty/wallust.conf
```

The main Kitty configuration must include the generated file:

```
include wallust.conf
```

If you have additional color overrides in `kitty.conf`, place them after the include statement so they take priority over the generated colors.

For example:

```
include wallust.conf
foreground #FFF1E6
```

This allows Wallust to update the terminal palette while preserving manually configured settings.

### 3. Configure Waybar

Wallust generates:

```
~/.config/waybar/wallust-colors.css
```

The main Waybar stylesheet must import the generated file:

```
@import "wallust-colors.css";
```

The generated stylesheet provides color variables that can be used throughout the Waybar CSS.

For example:

```
@define-color wall_bg #16090D;
@define-color wall_fg #FFF1E6;
@define-color wall_color1 #FF4058;
```

The actual values are generated dynamically by Wallust.

### 4. Configure Fastfetch

Wallust generates the Fastfetch configuration at:

```
~/.config/fastfetch/config.jsonc
```

The template preserves the existing module layout while replacing fixed colors with Wallust variables.

**Important:** The generated file overwrites the existing `config.jsonc`.

Keep a backup of your original configuration before running Wallust for the first time:

```
cp ~/.config/fastfetch/config.jsonc \
   ~/.config/fastfetch/config.jsonc.original
```

The original CrimsonMoon Fastfetch configuration is also kept separately in the dotfiles repository.

## Generate the CrimsonMoon Palette

From this directory, run:

```
wallust run --skip-sequences "$PWD/palette/crimson-palette.png"
```

Wallust will:

1. Analyze the reference image.
    
2. Extract its dominant colors.
    
3. Generate a color palette.
    
4. Apply the palette to the configured templates.
    
5. Write the generated configuration files to their respective destinations.
    

The selected palette settings are:

```
backend = "fastresize"
color_space = "salience"
palette = "saliencedark"
```

These settings determine how Wallust analyzes the image and selects colors.

## Hyprland – Manual Configuration

Hyprland is deliberately excluded from the automated Wallust integration.

Its appearance is configured directly in:

```
~/.config/hypr/hyprland.lua
```

The CrimsonMoon border colors and other visual settings are manually defined in that file.

This is intentional: the Hyprland configuration is kept independent from Wallust to avoid unnecessary changes to the working window manager setup.

When creating another rice, update the relevant visual values manually in its Hyprland configuration.

## Applying Changes

After generating the palette, reload the applications to apply the updated colors.

- **Kitty:** Open a new terminal window or reload its configuration.
    
- **Waybar:** Restart Waybar.
    
- **Fastfetch:** Run `fastfetch` again.
    

For example, Waybar can be restarted with:

```
pkill waybar
waybar &
```

## Important Notes

- Wallust templates are source files; generated files should not be committed as part of this directory.
    
- The original Fastfetch configuration should be preserved separately because Wallust overwrites its target.
    
- Hyprland colors are managed manually.
    
- The reference palette image is included for reproducibility.
    
- Application-specific settings unrelated to colors should remain untouched when switching themes.
    

## Version Control

The following files belong in the repository:

- `wallust.toml`
    
- `palette/crimson-palette.png`
    
- `templates/kitty.conf`
    
- `templates/waybar.css`
    
- `templates/fastfetch.jsonc`
    
- `README.md`
    

Generated files and Wallust cache data should not be included:

- `~/.cache/wallust/`
    
- `~/.config/kitty/wallust.conf`
    
- `~/.config/waybar/wallust-colors.css`
    
- `~/.config/fastfetch/config.jsonc` (keep the original application configuration in its appropriate dotfiles directory instead).
    

## Credits

- **Wallust** – Created by [explosion-mental](https://codeberg.org/explosion-mental/wallust).
    
- **Kitty** – [kovidgoyal/kitty](https://github.com/kovidgoyal/kitty).
    
- **Waybar** – [Alexays/Waybar](https://github.com/Alexays/Waybar).
    
- **Fastfetch** – [fastfetch-cli/fastfetch](https://github.com/fastfetch-cli/fastfetch).
    

All application names, projects and trademarks belong to their respective authors.

---

**CrimsonMoon** – A red-themed Arch Linux rice.
