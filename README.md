# My Hyprland config
> ⚠️ This README is still a work in progress.

This is my personal Hyprland configuration.

I wanted a simple, minimal and comfortable setup without too many visual effects or unnecessary customization. When I was looking for existing Hyprland configurations, I found that many of them were heavily customized or focused on a very specific aesthetic.

``$mainMod`` is used instead of ``SUPER`` throughout the configuration. It is a variable that allows the main modifier key to be changed easily.

## Disclaimer
This configuration can be not plug-and-play, due the setting specific for my use, for example for the ``binds``, or for the ``exec``. 

## Requirements
### Required
- **Hyprland** — Window manager
- **Waybar** — Status bar
- **Kitty** — Terminal emulator
- **swaybg** — Wallpaper
- **wofi** — Application launcher
- **hypridle** — Idle management
- **polkit-gnome** — Authentication agent

### Optional

These packages are only required if you want to use the related functionality.

- **grim** — Screenshot utility
- **slurp** — Region selector for screenshots and screen recording
- **wl-clipboard** — Clipboard utilities
- **wf-recorder** — Screen recording utility
- **pamixer** — Volume control
- **brightnessctl** — Brightness control
- **playerctl** — Media player control

> **Note:** Some keybinds launch applications such as Firefox, Brave, Spotify, Nautilus and Kitty. These applications are not required and can be changed in `binds.conf` to match your setup.

## Waybar

Waybar is used as the status bar at the top of the screen.

### Music

The left side of Waybar includes the currently playing music using the **MPRIS** module. It displays the player, artist and title, with a small tooltip containing additional information when hovering over the music module.

The music module works with MPRIS-compatible players such as Spotify, Firefox and VLC.

The Waybar configuration for this is located in:
- `waybar/config.jsonc` — music module configuration
- `waybar/style.css` — module styling

## Hyprland.conf
The ``hyprland.conf`` is the main Hyprland configuration file, with basic things, and command for the source of the others files of config. 

### Wallpaper
For the wallpaper i used ``swaybg``, because it was the only one that worked properly on my system.

> **Note:** You will need to change the wallpaper path in `hyprland.conf` to match your own system. 

### Monitors
Basically, in this section there is my config of the monitors position. 

### Workspace
Here there is the different workspaces assigned to each monitor.

### Session startup

Hyprland starts Kitty, the polkit authentication agent, Waybar, swaybg and hypridle when the session begins.

#### Dark mode

Apps that follow the desktop color preference use their dark appearance. This line in `hypr/hyprland.conf` sets the preference at login using `gsettings` and the `org.gnome.desktop.interface` schema:

```ini
exec-once = gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
```

### General commands
The sections ``general commands`` there are commands that i used to configure ``animations``, ``blur``, etc.


## Binds
To set up the binds i made the file ``binds.conf`` with all binds divided by sectors. 

The following subtitles are details about what i used for different things about the binds. 

### Screenshots - Screen recording 
To do screenshots i use ``slurp`` with a bind assigned to it, with assigned also the location of the screenshot taken.
The same for screenshot only a part of the screen.
And the same also for do a recording of the screen.

> **Note:** Some keybinds launch applications such as Firefox, Brave, Spotify, Nautilus and Kitty. These applications are not required and can be changed in `binds.conf` to match your setup.

### Workspaces
The workspaces are configured that there are nine, and you select which one use using ``$mainMod + (number of the workspace)``

### Windows Binds
#### Windows move focus
With: ``$mainMod + arrow``.

#### Windows movement
With: ``$mainMod + SHIFT + arrow``.

### Windows movement between workspace
With: ``$mainMod + SHIFT + (number of the workspace)``.
