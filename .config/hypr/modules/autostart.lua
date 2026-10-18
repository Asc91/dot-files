-------------------
---- AUTOSTART ----
-------------------
local UserScripts = "$HOME/.config/hypr/UserScripts/"
local scriptsDir = "$HOME/.config/hypr/scripts/"
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("nm-applet --indicator")
  hl.exec_cmd("awww-daemon --format xrgb")
  hl.exec_cmd("swaync")
  hl.exec_cmd("blueman-applet")
  hl.exec_cmd("waybar")
  hl.exec_cmd("qs")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("/etc/acpi/check-lid-on-startup.sh")
  hl.exec_cmd(scriptsDir .. "low_battery.sh")
end)
