# My Hyprland config

> Personal Hyprland configuration for Arch Linux. The Lua migration lives on the `lua-migration` branch.

This repository contains my minimal desktop setup: Hyprland, Waybar and Kitty. The Lua configuration is modular, with one file per area of responsibility.

## Hyprland Lua configuration

Hyprland 0.55 and newer supports Lua configuration. The entry point is:

- `hypr/hyprland.lua` — loads the modules below
- `hypr/lua/monitors.lua` — monitor layout and rotation
- `hypr/lua/workspaces.lua` — workspace-to-monitor assignments and persistence
- `hypr/lua/environment.lua` — cursor environment variables
- `hypr/lua/settings.lua` — gaps, borders, rounding, blur and general options
- `hypr/lua/input.lua` — keyboard layouts and touchpad
- `hypr/lua/gestures.lua` — three-finger workspace gesture
- `hypr/lua/keybinds.lua` — applications, workspaces, window actions, screenshots, recording, volume and brightness
- `hypr/lua/autostart.lua` — session startup commands

The original Hyprland `.conf` files are intentionally retained as a reference. They are not sourced by the Lua entry point. Hypridle and Hyprlock keep their own configuration formats because they are separate programs.

## Other configuration

- `waybar/config.jsonc` — Waybar modules, including MPRIS music information
- `waybar/style.css` — Waybar styling
- `kitty/` — Kitty terminal configuration and theme
- `hypr/hypridle.conf` — idle and screen power behavior
- `hypr/hyprlock.conf` — lock screen appearance

## Requirements

### Required

- Hyprland 0.55+
- Waybar
- Kitty
- swaybg
- wofi
- hypridle
- polkit-gnome

### Optional

- grim, slurp and wl-clipboard — screenshots
- wf-recorder — screen recording
- pamixer — volume keys
- brightnessctl — brightness keys
- playerctl — media keys
- micro, htop and lm_sensors — terminal shortcuts

Some keybindings start applications such as Spotify, Brave, Firefox, Nautilus and Password Secure. Change the commands in `hypr/lua/keybinds.lua` to match the applications installed on your system.

## Installation

Back up your current Hyprland configuration before copying files. Copy the contents of the `hypr/` directory into `~/.config/hypr/`, preserving the `lua/` subdirectory. Ensure the wallpaper image exists at:

`~/Pictures/mPtWhZN-arch-linux-wallpaper.jpg`

The monitor names and modes in `hypr/lua/monitors.lua` are specific to my display setup. Adjust them to match the output of `hyprctl monitors all`.

Hyprland loads `hyprland.lua` instead of `hyprland.conf` when the Lua file is present. Use `hyprctl reload` to reload the configuration after changes.
