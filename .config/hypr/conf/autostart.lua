--  █████╗ ██╗   ██╗████████╗ ██████╗ ███████╗████████╗ █████╗ ██████╗ ████████╗
-- ██╔══██╗██║   ██║╚══██╔══╝██╔═══██╗██╔════╝╚══██╔══╝██╔══██╗██╔══██╗╚══██╔══╝
-- ███████║██║   ██║   ██║   ██║   ██║███████╗   ██║   ███████║██████╔╝   ██║
-- ██╔══██║██║   ██║   ██║   ██║   ██║╚════██║   ██║   ██╔══██║██╔══██╗   ██║
-- ██║  ██║╚██████╔╝   ██║   ╚██████╔╝███████║   ██║   ██║  ██║██║  ██║   ██║
-- ╚═╝  ╚═╝ ╚═════╝    ╚═╝    ╚═════╝ ╚══════╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝
------------------------------------------------------------------------------

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- Fcitx5 input method environment

-- GTK_IM_MODULE intentionally unset for Wayland.

hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("INPUT_METHOD", "fcitx5")
hl.env("SDL_IM_MODULE", "fcitx")

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    -- Status bar and notification daemon.
    hl.exec_cmd("waybar -c ~/.config/waybar/config -s ~/.config/waybar/style.css")
    hl.exec_cmd("swaync")

    -- Wallpaper daemon and network applet.
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("nm-applet --indicator")

    -- Start Fcitx5.
    hl.exec_cmd("fcitx5")

    -- Set the D-Bus / systemd activation environment for screen sharing.
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Clipboard history watchers.
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Apply GTK theme settings.
    hl.exec_cmd("~/.config/viegphunt/gtkthemes.sh")
end)
