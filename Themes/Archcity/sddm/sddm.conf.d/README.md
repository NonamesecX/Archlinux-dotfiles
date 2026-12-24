# SDDM

This directory contains my SDDM configuration files.

## Technical Notes

When using Wayland, SDDM launches a minimal Weston session to render the login screen.

```
CompositorCommand=env XCURSOR_THEME=Nordzy-cursors XCURSOR_SIZE=28 weston --shell=kiosk
```

This keeps the login screen consistent with the desktop cursor theme.

