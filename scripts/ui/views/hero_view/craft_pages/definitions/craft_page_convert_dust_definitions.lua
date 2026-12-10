local window_default_settings = UISettings.game_start_windows
local window_background = window_default_settings.background
local window_frame = window_default_settings.frame
local window_size = window_default_settings.size
local window_spacing = window_default_settings.spacing

local window_frame_width = UIFrameSettings[window_frame].texture_sizes.vertical[1]
local window_frame_height = UIFrameSettings[window_frame].texture_sizes.horizontal[2]
local window_text_width = window_size[1] - (window_frame_width*2 + 60)

NUM_CRAFT_SLOTS_X = 1
NUM_CRAFT_SLOTS_Y = 1
NUM_CRAFT_SLOTS = NUM_CRAFT_SLOTS_X*NUM_CRAFT_SLOTS_Y

local scenegraph_definition = {
	root = 					{ is_root = true,																					size = { 1920, 1080 },			position = { 0, 0, UILayer.default } },
	root_fit = 				{ scale = "fit",																					size = { 1920, 1080 },			position = { 0, 0, UILayer.default  } },
	menu_root = 			{ parent = "root",				horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },			position = { 0, 0, 0 } },

	window = 				{ parent = "menu_root",			horizontal_alignment = "center",	vertical_alignment = "center",	size = window_size,				position = { 0, 0, 1 } },
	item_grid = 			{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "center",	size = { 186, 186 },			position = { 0, 0, 6 } },

	item_grid_icon = 		{ parent = "item_grid",			horizontal_alignment = "center",	vertical_alignment = "center",	size = { 72, 62 },				position = { 0, 0, 0 } },

	material_bg = 			{ parent = "item_grid",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 284, 146 },			position = { 0, -160, 2 } },
	material_text_1 = 		{ parent = "material_bg",		horizontal_alignment = "center",	vertical_alignment = "center",	size = { 60, 100 },				position = { 0, -10, 2 } },
	material_text_2 = 		{ parent = "material_bg",		horizontal_alignment = "center",	vertical_alignment = "center",	size = { 60, 100 },				position = { 0, -10, 2 } },

	craft_button =	 		{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1] - 100, 60},	position = { 0, 20, 35 } },
	craft_bar_bg = 			{ parent = "craft_button",		horizontal_alignment = "center",	vertical_alignment = "top",		size = { 400,  6 },				position = { 0, 28, 5 } },
	craft_bar_fg = 			{ parent = "craft_bar_bg",		horizontal_alignment = "center",	vertical_alignment = "center",	size = { 424, 30 },				position = { 4, -4, 2 } },
	craft_bar = 			{ parent = "craft_bar_bg",		horizontal_alignment = "left",		vertical_alignment = "center",	size = { 400, 6 },				position = { 0, 0, 1 } },
}

local function create_craft_material_widget(scenegraph_id)
	return {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
				},
				{ 	pass_type = "rotated_texture",
					texture_id = "effect",
					style_id = "effect",
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content)
						return not content.warning
					end,
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text_warning",
					content_check_function = function(content)
						return content.warning
					end,
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{ 	pass_type = "rect",
					style_id = "text_bg",
					content_check_function = function(content)
						return content.draw_background
					end,
				},
				{ 	pass_type = "rect",
					style_id = "text_bg_2",
					content_check_function = function(content)
						return content.draw_background
					end,
				},
				{ 	pass_type = "item_tooltip",
					item_id = "item",
					content_check_function = function(content)
						return content.button_hotspot.is_hover and content.item
					end,
				},
			},
		},
		content = {
			button_hotspot = {},
			icon = "icon_crafting_dust_01_small",
			effect = "sparkle_effect",
			text = "0",
			warning = false,
			draw_background = true,
		},
		style = {
			text_bg = {
				texture_size = { 60, 80 },
				horizontal_alignment = "center",
				vertical_alignment = "bottom",
				color = { 0, 10, 10, 10 },
				offset = { 2, 12-2, 1 },
			},
			text_bg_2 = {
				texture_size = { 60, 25 },
				horizontal_alignment = "center",
				vertical_alignment = "bottom",
				color = { 180, 5, 5, 5 },
				offset = { 0, 12, 0 },
			},
			icon = {
				texture_size = { 50, 50 },
				horizontal_alignment = "center",
				vertical_alignment = "top",
				color = { 255, 255, 255, 255 },
				offset = { 0, 0, 3 },
			},
			effect = {
				angle = 0,
				offset = { 110, 120, 4 },
				pivot = { 256/2, 256/2 },
				texture_size = { 256, 256 },
				vertical_alignment = "top",
				horizontal_alignment = "right",
				color = Colors.get_color_table_with_alpha("white", 0),
			},
			text = {
				localize = false,
				font_size = 20,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
				offset = {0,10,3},
			},
			text_warning = {
				localize = false,
				font_size = 20,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("red", 255),
				offset = {0,10,3},
			},
			text_shadow = {
				localize = false,
				font_size = 20,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("black", 255),
				offset = {2,10-2,2},
			},
		},
		scenegraph_id = scenegraph_id,
		offset = { 0, 0, 0 },
	}
end

local disable_with_gamepad = true
local widgets = {
	item_grid_bg = UIWidgets.create_simple_texture("crafting_bg_02", "item_grid", nil, nil, nil, -1),

	item_grid = UIWidgets.create_grid("item_grid", scenegraph_definition.item_grid.size, NUM_CRAFT_SLOTS_Y, NUM_CRAFT_SLOTS_X, 20, 20),

	item_grid_icon = UIWidgets.create_simple_texture("crafting_icon_dust", "item_grid_icon"),

	craft_button = UIWidgets.create_default_button("craft_button", scenegraph_definition.craft_button.size, nil, nil, Localize("hero_view_crafting_convert"), 24, nil, "button_detail_02", nil, disable_with_gamepad),
	craft_bar_fg = UIWidgets.create_simple_texture("crafting_bar_fg", "craft_bar_fg"),
	craft_bar_bg = UIWidgets.create_simple_rect("craft_bar_bg", { 255, 0, 0, 0 }),
	craft_bar = UIWidgets.create_simple_texture("crafting_bar", "craft_bar", nil, nil, nil, 2),

	material_text_1 = create_craft_material_widget("material_text_1"),
	material_text_2 = create_craft_material_widget("material_text_2"),

	material_bg = UIWidgets.create_simple_texture("crafting_bg_conversion", "material_bg"),
}

local animation_definitions = {
	on_enter = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	on_exit = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = (1 - anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
	widgets = widgets,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
}