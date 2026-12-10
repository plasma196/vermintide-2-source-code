local charge_bar_size = { 250, 16 }

local scenegraph_definition = {
	screen = {
		position = {0,0,UILayer.hud_inventory},
		size = {1920, 1080},
		scale = "fit",
	},
	screen_bottom_pivot = {
		position = {0,0,1},
		size = {0, 0},
		parent = "screen",
	},
	charge_bar = {
		parent = "screen_bottom_pivot",
		size = charge_bar_size,
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -220, 1 },
	},
}

local frame_settings = UIFrameSettings.frame_outer_glow_01
local frame_corner = frame_settings.texture_sizes.corner
local frame_width = frame_corner[1]

local widget_definitions = {
	charge_bar = {
		element = {
			passes = {
				{	pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon_shadow",
				},
				{	pass_type = "texture",
					texture_id = "bar_fg",
					style_id = "bar_fg",
				},
				{	pass_type = "rect",
					style_id = "bar_bg",
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "bar_1",
					style_id = "bar_1",
				},
				{	pass_type = "rect",
					style_id = "min_threshold",
				},
				{	pass_type = "rect",
					style_id = "max_threshold",
				},
			},
		},
		content = {
			icon = "tabs_icon_all_selected",
			bar_1 = "energy_bar",
			
			bar_fg = "overcharge_frame",
			size = {charge_bar_size[1]-6, charge_bar_size[2]},
			frame = frame_settings.texture,
		},
		style = {

			frame = {
				frame_margins = { -(frame_width - 1), -(frame_width - 1) },
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = {0,0,0},
				size = charge_bar_size,
			},
			bar_1 = {
				gradient_threshold = 0,
				color = {255,255,255,255},
				offset = {3,3,3},
				size = { charge_bar_size[1] - 6, charge_bar_size[2] - 6 },
			},
			icon = {
				size = { 34, 34 },
				offset = {charge_bar_size[1],charge_bar_size[2]/2 - 34/2,5},
				color = {100,0,0,1},
			},
			icon_shadow = {
				size = { 34, 34 },
				offset = {charge_bar_size[1] + 2, (charge_bar_size[2]/2 - 34/2) - 2 , 5},
				color = {0,0,0,0},
			},
			bar_fg = {
				offset = {0,0,5},
				color = {255*0.8,255,255,255},
			},
			bar_bg = {
				size = { charge_bar_size[1] - 6, charge_bar_size[2] - 6 },
				offset = {3,3,0},
				color = {0,0,100,0},
			},
			min_threshold = {
				pivot = {0, 0},
				offset = {0,3,4},
				color = {255*0.8,0,0,0},
				size = {2, charge_bar_size[2] - 6 },
			},
			max_threshold = {
				pivot = {0, 0},
				offset = {0,3,4},
				color = {255*0.8,0,0,0},
				size = {2, charge_bar_size[2] - 6 },
			},

		},
		offset = { 0, 0, 0 },
		scenegraph_id = "charge_bar",
	},



































}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}