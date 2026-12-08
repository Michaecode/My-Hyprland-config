-- Hyprland Lua configuration entry point.
-- Hyprland 0.55+ loads this file instead of hyprland.conf.
-- Keep modules small so each part is easy to maintain.

require("lua.monitors")
require("lua.workspaces")
require("lua.environment")
require("lua.settings")
require("lua.input")
require("lua.gestures")
require("lua.keybinds")
require("lua.autostart")
