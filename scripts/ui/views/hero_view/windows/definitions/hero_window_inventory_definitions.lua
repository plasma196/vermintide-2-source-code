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
	menu_root = 			{ parent = "root",					horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },		position = { 0, 0, 0 } },

	window = 				{ parent = "menu_root",				horizontal_alignment = "center",	vertical_alignment = "center",	size = window_size,		position = { 0, 0, 1 } },
	window_fade = 			{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = {window_size[1], window_size[2] - 100},		position = { 0, 0, 0 } },
	material_icons_bg =		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { window_size[1], 100 },		position = { 0, 0, 1 } },
	material_icons_divider ={ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1], 0 },		position = { 0, 0, 2 } },
	
	material_text_1 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { -210, 0, 2 } },
	material_text_2 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { -140, 0, 2 } },
	material_text_3 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { -70, 0, 2 } },
	material_text_4 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { 0, 0, 2 } },
	material_text_5 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { 70, 0, 2 } },
	material_text_6 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { 140, 0, 2 } },
	material_text_7 = 		{ parent = "material_icons_bg",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1]/7 - 5, 100 },		position = { 210, 0, 2 } },
	
	item_grid = 			{ parent = "page_button_divider",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1], window_size[2] - 130 },		position = { 0, -5, -10 } },
	item_grid_divider =		{ parent = "item_grid",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { window_size[1], 0 },		position = { 0, 25, 7 } },

	page_button_next = 		{ parent = "window",				horizontal_alignment = "right",		vertical_alignment = "bottom",		size = { window_size[1]*0.4,  42 },		position = { 0, 0, 1 } },
	page_button_edge_right = { parent = "page_button_next",		horizontal_alignment = "left",		vertical_alignment = "center",		size = { 0,  42 },						position = { 0, 0, 10 } },
	page_button_previous = 	{ parent = "window",				horizontal_alignment = "left",		vertical_alignment = "bottom",		size = { window_size[1]*0.4,  42 },		position = { 0, 0, 1 } },
	page_button_edge_left = { parent = "page_button_previous",	horizontal_alignment = "right",		vertical_alignment = "center",		size = { 0,  42 },						position = { 0, 0, 10 } },
	page_button_divider = 	{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { window_size[1],  0 },			position = { 0, 42, 14 } },
	page_text_area = 		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { window_size[1]*0.2,  42 },		position = { 0, 0, 3 } },
}

local page_number_left_text_style = {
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
				offset = { 5, 0, 6 },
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
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{ 	pass_type = "rect",
					style_id = "text_bg",
				},
				{ 	pass_type = "rect",
					style_id = "text_bg_2",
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
				offset = { 0, -10, 3 },
			},
			hover = {
				texture_size = { 140, 89 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 255, 255 },
				offset = { 0, 0, 1 },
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
	}
end


local widgets = {
	item_grid = UIWidgets.create_grid("item_grid", scenegraph_definition.item_grid.size, 7, 5, 16, 10, false),

	window_frame = UIWidgets.create_frame("window", scenegraph_definition.window.size, window_frame, 10),
	window = UIWidgets.create_background("window", scenegraph_definition.window.size, "background_leather_02"),
	window_background_fade = UIWidgets.create_simple_texture("options_window_fade_01", "window_fade", nil, nil, nil, 1),
	
	material_icons_bg = UIWidgets.create_background("material_icons_bg", scenegraph_definition.material_icons_bg.size, "crafting_bg_top"),
	material_icons_divider = create_window_divider("material_icons_divider", scenegraph_definition.material_icons_divider.size),
	
	material_text_1 = create_craft_material_widget("material_text_1"),
	material_text_2 = create_craft_material_widget("material_text_2"),
	material_text_3 = create_craft_material_widget("material_text_3"),
	material_text_4 = create_craft_material_widget("material_text_4"),
	material_text_5 = create_craft_material_widget("material_text_5"),
	material_text_6 = create_craft_material_widget("material_text_6"),
	material_text_7 = create_craft_material_widget("material_text_7"),
	
	page_button_next = UIWidgets.create_simple_window_button("page_button_next", scenegraph_definition.page_button_next.size, Localize("menu_next"), 16),
	page_button_previous = UIWidgets.create_simple_window_button("page_button_previous", scenegraph_definition.page_button_previous.size, Localize("menu_previous"), 16),
	page_button_divider = create_window_divider("page_button_divider", scenegraph_definition.page_button_divider.size),
	page_button_edge_left = create_vertical_window_divider("page_button_edge_left", scenegraph_definition.page_button_edge_left.size),
	page_button_edge_right = create_vertical_window_divider("page_button_edge_right", scenegraph_definition.page_button_edge_right.size),

	page_text_center = UIWidgets.create_simple_text( "/", "page_text_area", nil, nil, page_number_center_text_style),
	page_text_left = UIWidgets.create_simple_text( "0", "page_text_area", nil, nil, page_number_left_text_style),
	page_text_right = UIWidgets.create_simple_text( "0", "page_text_area", nil, nil, page_number_right_text_style),
	page_text_area = UIWidgets.create_simple_rect("page_text_area", {255,0,0,0}),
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
}