# Arch Linux Dotfiles

My personal Arch Linux configuration, built with a focus on a clean workflow, lightweight performance, and offensive security.

This setup is designed to provide a fast and comfortable environment for penetration testing, software development, and daily use.

## Current Status

> 🚧 This repository is still under active development.

Although the current configuration is fully usable, some components are still being documented and organized.

Future updates may include:

- Additional configuration files
- Installation scripts
- Improved documentation
- Better restoration process
- New desktop customizations

## Features

- Hyprland (Lua configuration)
- Waybar
- Kitty
- Fastfetch
- SDDM (Wayland)
- GTK configuration
- Dolphin
- Bash
- Git configuration
- Package lists
- Custom scripts

------------------- 

## Compatibility

These dotfiles are designed to be portable across different systems.

However, some components may require minor adjustments depending on your hardware or local environment.

For example:

- Some Hyprland keybindings use placeholder paths and should be updated before enabling them.
- The Waybar GPU module currently uses `nvidia-smi`, which is only available when using the proprietary NVIDIA drivers. On systems with AMD or Intel graphics, Waybar will still work normally, but the GPU utilization module should be replaced or disabled.

-------------------

## Notes

This setup uses the **Lua configuration format (`hyprland.lua`)** instead of the traditional `hyprland.conf`.

If your system uses the legacy `.conf` format, you may need to manually translate or adapt some configuration options.

---

## Wallpaper Directory

Hyprland uses `~/Wallpapers` as the default directory for wallpapers. Make sure this directory exists and contains the images referenced by the configuration.

------------------- 

## Goal

This repository serves as both:

- A backup of my personal Linux environment.
- A reference for anyone interested in building a lightweight Arch Linux setup focused on>
