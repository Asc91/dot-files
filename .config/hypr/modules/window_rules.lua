--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "superproductivity-widget",
	match = {
		initial_class = "^superproductivity-bin$",
		initial_title = "^Super Productivity Task Widget$",
	},

	-- geometry: bottom-right of whatever monitor it opens on
	float = true,
	size = "270 50",
	move = "(monitor_w-278) (monitor_h-60)", -- 8px right / 10px bottom gap
	no_max_size = true,

	-- visible on every workspace of that monitor
	pin = true,

	-- never steal focus
	no_initial_focus = true,
	focus_on_activate = false,

	-- looks
	opacity = "0.45 override 0.25 override",
	border_size = 0,
	rounding = 12,
	no_shadow = true,
	no_dim = true,
	no_anim = true,
})
