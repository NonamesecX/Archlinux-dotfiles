## Installation

### Install all packages

Update the system and install all explicitly installed packages listed in `packages.txt`:

```bash
sudo pacman -Syu
sudo pacman -S --needed - < packages.txt
```

**Note:** Packages from the AUR or other foreign sources must be installed separately using an AUR helper such as `yay` or `paru`. Make sure the required repositories and helpers are configured before installation.

### AUR Packages

Install the Nordzy cursor theme:

```bash
yay -S --needed nordzy-cursors
```
