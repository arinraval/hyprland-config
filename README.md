# Hyprland Configuration

A personal, modular Lua-based Hyprland configuration for Arch Linux, designed to work alongside a custom [Quickshell desktop shell](https://github.com/arinraval/quickshell-config). All compositor settings are managed directly through Lua files.

![Desktop](screenshots/preview.png)

## Features

- Modular Lua configuration for easy customisation and maintenance.
- Dwindle tiling layout with smart gaps, window rules, blur, shadows and custom animations.
- Quickshell integration for application search, window switching, on-screen displays and the power menu.
- Keyboard shortcuts for workspace navigation, media playback, audio and brightness control.
- Region and full-screen screenshots with automatic file naming and clipboard copying.
- Three-finger touchpad gestures for workspace switching.

## Repository structure

```text
.
├── config/
│   ├── appearance.lua       # Styling, animations and layout
│   ├── autostart.lua        # Startup applications and services
│   ├── input.lua            # Keyboard, mouse and touchpad settings
│   ├── keybinds.lua         # Keyboard and mouse shortcuts
│   ├── monitors.lua         # Display configuration
│   ├── programs.lua         # Default applications
│   └── rules.lua            # Window rules
├── hyprland.lua             # Main configuration entry point
├── hyprpaper.conf           # Wallpaper settings
├── .gitignore
└── README.md
```

## Dependencies

The configuration requires a Hyprland version supporting the Lua configuration API (`hl.config`, `hl.bind`, etc.). The exact minimum version has not been established here.

| Component                 | Purpose                                   |
| ------------------------- | ----------------------------------------- |
| Hyprland                  | Wayland compositor                        |
| Quickshell                | Custom desktop shell and IPC integrations |
| Hyprpaper                 | Wallpaper management                      |
| Kitty                     | Terminal emulator                         |
| xplr                      | Terminal file manager                     |
| Hyprlauncher              | Application launcher                      |
| Hyprpolkitagent           | Graphical authentication agent            |
| WirePlumber (`wpctl`)     | Audio and microphone controls             |
| brightnessctl             | Display brightness control                |
| playerctl                 | Media playback controls                   |
| grim, slurp, wl-clipboard | Screenshots and clipboard integration     |

Additional commands are referenced by the configuration: `hyprshutdown` (session exit with a fallback), `code` (configuration editing), `snappy-switcher` (autostart) and `nwg-dock-hyprland` (dock shortcut). Install these if you intend to use those integrations, or remove the corresponding startup entries or keybindings.

The custom Quickshell configuration and wallpaper are not included in this repository. Quickshell shortcuts and IPC calls require a separate shell configuration implementing the matching interfaces.

## Installation

> Back up your existing Hyprland configuration before installing. This configuration is tailored to a personal Arch Linux setup.

Install the required dependencies using your preferred package manager, then clone the repository.

```bash
git clone https://github.com/arinraval/hyprland-config.git
cd hyprland-config
```

Back up the existing configuration and copy the required files:

```bash
mkdir -p ~/.config
if [ -e ~/.config/hypr ]; then
    mv ~/.config/hypr ~/.config/hypr.backup-$(date +%Y%m%d-%H%M%S)
fi
mkdir -p ~/.config/hypr
cp -r config hyprland.lua hyprpaper.conf ~/.config/hypr/
```

Before starting or reloading Hyprland:

1. Edit `hyprpaper.conf` to point to your own wallpaper and display.
2. Adjust `config/input.lua` and `config/monitors.lua` if needed.
3. Set your preferred applications in `config/programs.lua`.
4. Install and configure the separate Quickshell shell, or remove its startup entry and associated bindings.
5. Review the optional startup programs and keybindings.

Then reload the configuration:

```bash
hyprctl reload
```

Restart your Hyprland session to run the startup programs.

## Keybindings

`Super` refers to the Windows key.

### Applications and system

| Shortcut            | Action                             |
| ------------------- | ---------------------------------- |
| `Super + Q`         | Open terminal                      |
| `Super + E`         | Open configured file manager       |
| `Super + W`         | Open xplr in Kitty                 |
| `Super + R`         | Open Hyprlauncher                  |
| `Super + Space`     | Open Quickshell Spotlight          |
| `Super + Escape`    | Open Quickshell power menu         |
| `Super + D`         | Signal nwg-dock-hyprland           |
| `Super + Shift + E` | Edit Hyprland modules in VS Code   |
| `Super + Shift + W` | Edit xplr configuration in VS Code |
| `Super + M`         | Exit Hyprland                      |

### Windows and workspaces

| Shortcut                      | Action                                |
| ----------------------------- | ------------------------------------- |
| `Super + C`                   | Close focused window                  |
| `Super + V`                   | Toggle floating mode                  |
| `Super + F`                   | Toggle fullscreen                     |
| `Super + P`                   | Toggle pseudotiling                   |
| `Super + J`                   | Toggle split direction (dwindle)      |
| `Super + Arrow keys`          | Move window focus                     |
| `Super + 1–9, 0`              | Switch to workspaces 1–10             |
| `Super + Shift + 1–9, 0`      | Move window to workspaces 1–10        |
| `Super + Scroll`              | Cycle through existing workspaces     |
| `Super + Left mouse drag`     | Move window                           |
| `Super + Right mouse drag`    | Resize window                         |
| `Alt + Tab`                   | Next window (Quickshell switcher)     |
| `Alt + Shift + Tab`           | Previous window (Quickshell switcher) |
| `Alt + Escape`                | Cancel window switching               |
| Three-finger horizontal swipe | Switch workspace                      |

### Media and screenshots

| Shortcut               | Action                           |
| ---------------------- | -------------------------------- |
| `Print Screen`         | Capture selected region          |
| `Super + Print Screen` | Capture full screen              |
| Volume keys            | Adjust or mute audio             |
| Microphone mute key    | Toggle microphone mute           |
| Brightness keys        | Adjust display brightness        |
| Media keys             | Control playback                 |
| `Caps Lock`            | Trigger Quickshell Caps Lock OSD |

Screenshots are saved to `~/pictures/screenshots/` by default and copied to the clipboard.

## Customisation

The main `hyprland.lua` file imports the individual modules in `config/`. Edit the relevant module rather than adding all settings to the entry point.

- **Appearance:** gaps, borders, rounding, blur, animation curves and layout.
- **Applications:** terminal, file manager and launcher.
- **Input:** keyboard layout, pointer sensitivity and gestures.
- **Monitors:** resolution, scaling and positioning.
- **Autostart:** desktop shell and background services.
- **Keybindings:** keyboard and mouse shortcuts.

All compositor settings, including the touchpad configuration, belong in the corresponding handwritten modules. No graphical configuration editor or generated settings files are required.

## Status

This is a personal configuration, not a standalone desktop environment or a universal installation. Hardware settings, wallpaper paths and optional integrations may require adjustment for other systems.

## References

- [Hyprland Wiki](https://wiki.hypr.land/)
- [Quickshell](https://quickshell.org/)
- [Quickshell Config](https://github.com/arinraval/quickshell-config) — My custom desktop shell, including a vertical taskbar, system applets, Spotlight search and power menu.
