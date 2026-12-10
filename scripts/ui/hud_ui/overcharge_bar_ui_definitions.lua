local DEFAULT_BAR_SIZE = { 250, 16 } 
local DEFAULT_DARK_PACT_BAR_SIZE = { 200 * 1.25, 56 * 1.25 }

local scenegraph_definition = {
	screen = {
		position = {0,0,UILayer.hud_inventory},
		size = {1920, 1080},
		scale = "fit",
	},
	screen_bottom_pivot_parent = {
		position = {0,0,0},
		size = {0, 0},
		parent = "screen",
	},
	screen_bottom_pivot = {
		position = {0,0,1},
		size = {0, 0},
		parent = "screen_bottom_pivot_parent",
	},
	charge_bar = {
		parent = "screen_bottom_pivot",
		size = DEFAULT_BAR_SIZE,
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -220, 1 },
	},
	charge_bar_dark_pact = {
		parent = "screen_bottom_pivot",
		size = DEFAULT_DARK_PACT_BAR_SIZE,
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -120, 1 },
	},
}

local frame_settings = UIFrameSettings.frame_outer_glow_01
local frame_corner = frame_settings.texture_sizes.corner
local frame_width = frame_corner[1]

local widget_definitions = {
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	DEFAULT_BAR_SIZE = DEFAULT_BAR_SIZE,
	DEFAULT_DARK_PACT_BAR_SIZE = DEFAULT_DARK_PACT_BAR_SIZE,
}