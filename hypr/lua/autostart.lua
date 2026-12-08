-- Programs started with the Hyprland session.
-- Change the wallpaper path if the image is stored elsewhere.

hl.on("hyprland.start", function()
    hl.exec_cmd("kitty")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("waybar")
    hl.exec_cmd([[swaybg -i "$HOME/Pictures/mPtWhZN-arch-linux-wallpaper.jpg" -m fill]])
    hl.exec_cmd("hypridle")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
end)
