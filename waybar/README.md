# Waybar Configuration

This directory contains my personal Waybar configuration used with Hyprland.

The configuration is designed to be lightweight and portable, but some modules require minor adjustments depending on your hardware and local environment.

---

## Requirements

### Font

This configuration uses:

- **JetBrainsMono Nerd Font**

Without a Nerd Font, many icons used by Waybar will not render correctly.

---

## NVIDIA GPU Module

The GPU utilization module relies on the `nvidia-smi` utility.

### Requirements

- NVIDIA GPU
- Proprietary NVIDIA drivers
- `nvidia-smi` available in your system PATH

If you are using AMD or Intel graphics, Waybar will continue to function normally, but the GPU usage module should be removed or replaced with an equivalent implementation.

The corresponding script is located at:


scripts/gpu.sh


---

## VPN Module

The VPN indicator uses a custom script that checks whether a VPN interface is active.

By default, the configuration expects:

tun0


If your VPN uses a different interface (for example `wg0`, `ppp0`, etc.), modify the script accordingly.

The corresponding script is located at:


scripts/tun0.sh


The VPN module is optional and may be disabled if not needed.

---

## Optional Modules

Some modules may require changes before being enabled.

For example:

- Update script paths.
- Adjust interface names.
- Replace hardware-specific scripts.

This keeps the configuration portable across different systems.

---

## Directory Structure


waybar/
├── config.jsonc
├── style.css
├── README.md
└── scripts/
    ├── gpu.sh
    └── tun0.sh

