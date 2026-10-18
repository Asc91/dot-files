-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

require("modules.env")
require("modules.monitors")
require("modules.keybinds")
require("modules.autostart")
require("modules.decorations")
require("modules.layout")
require("modules.misc")
require("modules.input")
require("modules.window_rules")

hl.on("monitor.removed", function()
	if (hl.get_monitors()) == 0 then
		hl.exec_cmd("hyprctl reload")
	else
		hl.exec_cmd("./scripts/get_monitors.sh")
	end
end)
hl.animation({ leaf = "windows", enabled = true, speed = 2, bezier = "default", style = "slide" })
