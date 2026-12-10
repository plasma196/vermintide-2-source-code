local window_default_settings = UISettings.game_start_windows
local window_background = window_default_settings.background
local window_frame = window_default_settings.frame
local window_size = window_default_settings.size
local window_spacing = window_default_settings.spacing

local window_frame_width = UIFrameSettings[window_frame].texture_sizes.vertical[1]
local window_frame_height = UIFrameSettings[window_frame].texture_sizes.horizontal[2]
local window_text_width = window_size[1] - (window_frame_width*2 + 60)

local scenegraph_definition = {
	root = 					{ is_root = true,																		size = { 1920, 1080 },		position = { 0, 0, UILayer.default } },
	root_fit = 				{ scale = "fit",																		size = { 1920, 1080 },		position = { 0, 0, UILayer.default  } },
	menu_root = 			{ parent = "root",					horizontal_alignment = "center",	vertical_alignment = "center",		size = { 1920, 1080 },		position = { 0, 0, 0 } },

	window = 				{ parent = "menu_root",				horizontal_alignment = "center",	vertical_alignment = "center",		size = window_size,						position = { 0, 0, 1 } },
	window_top = 			{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "top",			size = {window_size[1], 221},			position = { 0, 0, 25 } },
	window_top_edge = 		{ parent = "window_top",			horizontal_alignment = "center",	vertical_alignment = "bottom",		size = {window_size[1], 78},			position = { 0, -78, 10 } },
	window_center = 		{ parent = "window_top",			horizontal_alignment = "center",	vertical_alignment = "bottom",		size = {window_size[1], 400},			position = { 0, -(415 + 42), -25 } },
	window_bottom = 		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",		size = {window_size[1], 167},			position = { 0, 0, 25 } },
	title_text = 			{ parent = "window_top",			horizontal_alignment = "center",	vertical_alignment = "top",			size = {window_size[1] - 40, 50},		position = { 0, -10, 1 } },
	title_text_divider = 	{ parent = "title_text",			horizontal_alignment = "center",	vertical_alignment = "bottom",		size = {264, 32},						position = { 0, -28, 1 } },
	description_text = 		{ parent = "title_text_divider",	horizontal_alignment = "center",	vertical_alignment = "top",			size = {window_size[1] - 40, 50},		position = { 0, -36, 1 } },

	page_button_next = 		{ parent = "window_top",			horizontal_alignment = "right",		vertical_alignment = "bottom",		size = { window_size[1]*0.4,  42 },		position = { 0, -42, 1 } },
	page_button_previous = 	{ parent = "window_top",			horizontal_alignment = "left",		vertical_alignment = "bottom",		size = { window_size[1]*0.4,  42 },		position = { 0, -42, 1 } },
	page_button_divider = 	{ parent = "window_top",			horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { window_size[1],  0 },			position = { 0, 0, 9 } },
	page_text_area = 		{ parent = "window_top",			horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { window_size[1]*0.2,  42 },		position = { 0, -42, 5 } },
	page_button_edge_right = { parent = "page_button_next",		horizontal_alignment = "left",		vertical_alignment = "center",		size = { 0,  42 },						position = { 0, 0, 10 } },
	page_button_edge_left = { parent = "page_button_previous",	horizontal_alignment = "right",		vertical_alignment = "center",		size = { 0,  42 },						position = { 0, 0, 10 } },
	
	recipes = 				{ parent = "page_button_divider",	horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { window_size[1], window_size[2]/2 - 40 },		position = { 0, 5, 5 } },
	recipes_top_divider = 	{ parent = "recipes",				horizontal_alignment = "center",	vertical_alignment = "top",			size = { window_size[1],  0 },			position = { 0, 0, 1 } },

	item_grid_fg = 			{ parent = "window_center",			horizontal_alignment = "center",	vertical_alignment = "top",		size = { window_size[1], 440 },		position = { 0, 0, 20 } },
}

local title_text_style = {
	dynamic_font_size = true,
	upper_case = true,
	use_shadow = true,
	localize = false,
	font_size = 36,
	word_wrap = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local description_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}
local page_number_left_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "right",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {-(window_size[1]*0.1 + 5),4,2},
}
local page_number_right_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {(window_size[1]*0.1 + 4),4,2},
}
local page_number_center_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,4,2},
}

local function create_window_divider(scenegraph_id, size)
	local widget = {
		element = {
			passes = {
				{	pass_type = "tiled_texture",
					style_id = "bottom_edge",
					texture_id = "bottom_edge",
				},
				{	pass_type = "texture",
					style_id = "edge_holder_left",
					texture_id = "edge_holder_left",
				},
				{	pass_type = "texture",
					style_id = "edge_holder_right",
					texture_id = "edge_holder_right",
				},
			},
		},
		content = {
			edge_holder_left = "menu_frame_09_divider_left",
			edge_holder_right = "menu_frame_09_divider_right",
			bottom_edge = "menu_frame_09_divider",
		},
		style = {
			bottom_edge = {
				color = {255,255,255,255},
				offset = { 5, 0, 0 },
				size = { size[1] - 10, 5 },
				texture_tiling_size = { size[1] - 10, 5 },
			},
			edge_holder_left = {
				color = {255,255,255,255},
				offset = { 3, -6, 10 },
				size = { 9, 17 },
			},
			edge_holder_right = {
				color = {255,255,255,255},
				offset = { size[1] - 12, -6, 10 },
				size = { 9, 17 },
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}

	return widget
end

local function create_vertical_window_divider(scenegraph_id, size)
	local widget = {
		element = {
			passes = {
				{	pass_type = "tiled_texture",
					style_id = "edge",
					texture_id = "edge",
				},
				{	pass_type = "texture",
					style_id = "edge_holder_top",
					texture_id = "edge_holder_top",
				},
				{	pass_type = "texture",
					style_id = "edge_holder_bottom",
					texture_id = "edge_holder_bottom",
				},
			},
		},
		content = {
			edge_holder_top = "menu_frame_09_divider_top",
			edge_holder_bottom = "menu_frame_09_divider_bottom",
			edge = "menu_frame_09_divider_vertical",
		},
		style = {
			edge = {
				color = {255,255,255,255},
				offset = { 0, 6, 6 },
				size = { 5, size[2] - 9 },
				texture_tiling_size = { 5, size[2] - 9 },
			},
			edge_holder_top = {
				color = {255,255,255,255},
				offset = { -6, size[2] - 7, 10 },
				size = { 17, 9 },
			},
			edge_holder_bottom = {
				color = {255,255,255,255},
				offset = { -6, 3, 10 },
				size = { 17, 9 },
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}

	return widget
end

local widgets = {
	window_frame = UIWidgets.create_frame("window", scenegraph_definition.window.size, window_frame, 38),
	window_background_top = UIWidgets.create_simple_texture("crafting_bg_top", "window_top"),
	window_background_top_edge = UIWidgets.create_simple_texture("crafting_bg_top_edge", "window_top_edge"),
	window_background_bottom = UIWidgets.create_simple_texture("crafting_bg_bottom", "window_bottom"),
	window_background_center = UIWidgets.create_simple_texture("crafting_bg", "window_center"),
	

	page_button_next = UIWidgets.create_simple_window_button("page_button_next", scenegraph_definition.page_button_next.size, Localize("menu_next"), 16),
	page_button_previous = UIWidgets.create_simple_window_button("page_button_previous", scenegraph_definition.page_button_previous.size, Localize("menu_previous"), 16),
	page_button_divider = create_window_divider("page_button_divider", scenegraph_definition.page_button_divider.size),
	page_button_edge_left = create_vertical_window_divider("page_button_edge_left", scenegraph_definition.page_button_edge_left.size),
	page_button_edge_right = create_vertical_window_divider("page_button_edge_right", scenegraph_definition.page_button_edge_right.size),

	page_text_center = UIWidgets.create_simple_text( "/", "page_text_area", nil, nil, page_number_center_text_style),
	page_text_left = UIWidgets.create_simple_text( "0", "page_text_area", nil, nil, page_number_left_text_style),
	page_text_right = UIWidgets.create_simple_text( "0", "page_text_area", nil, nil, page_number_right_text_style),
	page_text_area = UIWidgets.create_simple_rect("page_text_area", {255,0,0,0}),

	title_text = UIWidgets.create_simple_text("n/a", "title_text", nil, nil, title_text_style),
	description_text = UIWidgets.create_simple_text("n/a", "description_text", nil, nil, description_text_style),
	title_text_divider = UIWidgets.create_simple_texture("divider_01_top", "title_text_divider"),
	
	

	crafting_fg = UIWidgets.create_simple_uv_texture("crafting_fg", { {0,0}, {1,1} }, "item_grid_fg"),
	crafting_fg_glow = UIWidgets.create_simple_texture("crafting_fg_glow", "item_grid_fg", nil, nil, nil, 1),


}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "l1_r1",
			ignore_keybinding = true,
			description_text = "input_description_toggle_forge_tab",
		},
		{
			priority = 4,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 5,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
}









local input_actions = {
	salvage = {
		actions = {
			{
				priority = 3,
				input_action = "y",
				ignore_keybinding = true,
				description_text = "hero_view_crafting_salvage",
			},
		},
	},
	craft_random_item = {
		actions = {
			{
				priority = 3,
				input_action = "y",
				ignore_keybinding = true,
				description_text = "hero_view_crafting_craft",
			},
		},
	},
	reroll_weapon_properties = {
		actions = {
			{
				priority = 3,
				input_action = "y",
				ignore_keybinding = true,
				description_text = "hero_view_crafting_properties",
			},
		},
	},
	reroll_weapon_traits = {
		actions = {
			{
				priority = 3,
				input_action = "y",
				ignore_keybinding = true,
				description_text = "hero_view_crafting_trait",
			},
		},
	},
	upgrade_item_rarity_common = {
		actions = {
			{
				priority = 3,
				input_action = "y",
				ignore_keybinding = true,
				description_text = "hero_view_crafting_upgrade",
			},
		},
	},
	apply_weapon_skin = {
		actions = {
			{
				priority = 3,
				input_action = "y",
				ignore_keybinding = true,
				description_text = "hero_view_crafting_apply_skin",
			},
		},
	},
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
	node_widgets = node_widgets,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	generic_input_actions = generic_input_actions,
	input_actions = input_actions,
}
