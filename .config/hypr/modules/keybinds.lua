---------------------
---- MY PROGRAMS ----
---------------------
local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "pkill rofi || true && rofi -show"


---------------------
----   Scripts   ----
---------------------
local scriptsDir = "$HOME/.config/hypr/scripts/"
local userScripts = "$HOME/.config/hypr/UserScripts/"

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- close hyprland
hl.bind(mainMod .. " + M",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- open app commands
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("swaync-client -t -sw"))

-- Misc window & layout commands
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd(scriptsDir .. "LockScreen.sh"))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd(scriptsDir .. "Wlogout.sh"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(scriptsDir .. "Hyprsunset.sh toggle"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd(scriptsDir .. "define.sh"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(scriptsDir .. "ClipManager.sh"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(userScripts .. "WallpaperSelect.sh"))

-- Move focus
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())

-- Move window
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.swap({ direction = "down" }))

-- resize windows
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x = "+50", y = "0", relative = "false" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x = "-50", y = "0", relative = "false" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.resize({ x = "0", y = "+50", relative = "false" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x = "0", y = "-50", relative = "false" }))

-- maximize windows
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = "1", client = "1", action = "toggle" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- screenshot
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(scriptsDir .. "ScreenShot.sh --now"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(scriptsDir .. "ScreenShot.sh --area"))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd(scriptsDir .. "ScreenShot.sh --active"))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Audio Control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(scriptsDir .. "Volume.sh --inc"),
  { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(scriptsDir .. "Volume.sh --dec"),
  { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(scriptsDir .. "Volume.sh --toggle"),
  { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(scriptsDir .. "Volume.sh --toggle-mic"),
  { locked = true })

-- Media Control
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(scriptsDir .. "MediaCtrl.sh --next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(scriptsDir .. "MediaCtrl.sh --pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(scriptsDir .. "MediaCtrl.sh --pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(scriptsDir .. "MediaCtrl.sh --prv"), { locked = true })

-- brightness controls
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "Brightness.sh --inc"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "Brightness.sh --dec"), { locked = true })

hl.bind("XF86KbdBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "BrightnessKbd.sh --inc"), { locked = true })
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "BrightnessKbd.sh --dec"), { locked = true })


-- Lid control
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd(scriptsDir .. "get_monitors.sh closed"))
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd(scriptsDir .. "get_monitors.sh open"))
