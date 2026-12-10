local window_default_settings = UISettings.game_start_windows
local window_frame = window_default_settings.frame
local window_size = window_default_settings.size
local window_spacing = window_default_settings.spacing

local window_frame_width = UIFrameSettings[window_frame].texture_sizes.vertical[1]
local window_text_width = window_size[1] - (window_frame_width*2 + 60)

local large_window_size = { window_size[1]*2 + window_spacing, window_size[2] }
local info_window_size = { window_size[1], window_size[2] }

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

local scenegraph_definition = {
	root = 					{ is_root = true,																						size = { 1920, 1080 },						position = { 0, 0, UILayer.default } },
	root_fit = 				{ scale = "fit",																						size = { 1920, 1080 },						position = { 0, 0, UILayer.default  } },
	menu_root = 			{ parent = "root",					horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },						position = { 0, 0, 0 } },

	window = 				{ parent = "menu_root",				horizontal_alignment = "center",	vertical_alignment = "center",	size = large_window_size,					position = { window_size[1]/2 + window_spacing/2, 0, 1 } },
	window_background = 	{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = {large_window_size[1], 770},			position = { 0, 0, 0 } },
	info_window = 			{ parent = "window",				horizontal_alignment = "right",		vertical_alignment = "center",	size = window_size,							position = { info_window_size[1] + window_spacing, 0, 1 } },
	act_root_node = 		{ parent = "window",				horizontal_alignment = "left",		vertical_alignment = "center",	size = { large_window_size[1] - 256, 256 },	position = { 0, 0, 1 } },
	end_act_root_node = 	{ parent = "window",				horizontal_alignment = "right",		vertical_alignment = "bottom",	size = { 256 + 5, 768 },					position = { 0, 0, 1 } },
	level_root_node = 		{ parent = "window",				horizontal_alignment = "left",		vertical_alignment = "center",	size = { 0, 0 },							position = { 106, -24, 10 } },
	end_level_root_node = 	{ parent = "window",				horizontal_alignment = "left",		vertical_alignment = "center",	size = { 0, 0 },							position = { 106, -24, 10 } },

	dlc_background = 		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "center",	size = { large_window_size[1], 200 },		position = { 0, -25, 1 } },

	title_divider = 		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { large_window_size[1], 0 },			position = { 0, 768, 14 } },
	mission_selection_title ={ parent = "title_divider",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { large_window_size[1], 52 },		position = { 0, 0, 1 } },
	
	description_text = 		{ parent = "info_window",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_text_width, window_size[2]/2 },	position = { 0, 0, 1 } },
	level_texture_frame = 	{ parent = "info_window",			horizontal_alignment = "center",	vertical_alignment = "top",		size = { 180, 180 },						position = { 0, -103, 2 } },
	level_texture = 		{ parent = "level_texture_frame",	horizontal_alignment = "center",	vertical_alignment = "center",	size = { 168, 168 },						position = { 0, 0, -1 } },
	level_texture_lock = 	{ parent = "level_texture_frame",	horizontal_alignment = "center",	vertical_alignment = "center",	size = { 146, 146 },						position = { 0, 0, 1 } },
	level_title_divider = 	{ parent = "level_texture_frame",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 264, 32 },							position = { 0, -90 , 1 } },
	level_title = 			{ parent = "level_title_divider",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_text_width, 50 },			position = { 0, 20, 1 } },
	helper_text = 			{ parent = "level_title_divider",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_text_width, 50 },			position = { 0, -50, 1 } },

	select_button = 		{ parent = "info_window",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 500 - 40,  72 },					position = { 0, 18, 20 } },
}

local description_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 18,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local level_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = false,
	font_size = 36,
	word_wrap = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local mission_selection_title_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 36,
	word_wrap = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local helper_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 36,
	word_wrap = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local function create_level_widget(scenegraph_id, optional_offset)
	local size = { 180, 180 }

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			style_id = "icon",
			content_id = "button_hotspot",
			content_check_function = function(content)
				return not content.parent.locked
			end,
		},
		{	pass_type = "level_tooltip",
			style_id = "icon",
			level_id = "level_data",
			content_check_function = function(content)
				return content.button_hotspot.is_hover
			end,
		},

		{	pass_type = "texture",
			texture_id = "icon_glow",
			style_id = "icon_glow",
			content_check_function = function(content)
				return content.button_hotspot.is_hover or content.button_hotspot.is_selected
			end,
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon",
			content_check_function = function(content)
				return not content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon_locked",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "lock",
			style_id = "lock",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "lock_fade",
			style_id = "lock_fade",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture",
			texture_id = "glass",
			style_id = "glass",
		},
		{	pass_type = "rotated_texture",
			texture_id = "path",
			style_id = "path",
			content_check_function = function(content)
				return content.draw_path
			end,
		},
		{	pass_type = "rotated_texture",
			texture_id = "path_glow",
			style_id = "path_glow",
			content_check_function = function(content)
				return content.draw_path and content.draw_path_fill and not content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "boss_icon",
			style_id = "boss_icon",
			content_check_function = function(content)
				return content.boss_level
			end,
		},
	}
	local content = {
		button_hotspot = {},

		locked = true,
		boss_level = true,
		draw_path = false,
		draw_path_fill = false,

		path = "mission_select_screen_trail",
		path_glow = "mission_select_screen_trail_fill",
		frame = "map_frame_00",
		glass = "act_presentation_fg_glass",
		lock = "map_frame_lock",
		lock_fade = "map_frame_fade",
		icon = "level_icon_01",
		icon_glow = "map_frame_glow",
		boss_icon = "boss_icon",
	}
	local style = {
		path = {
			angle = 0,
			pivot = { 0, 6.5 },
			horizontal_alignment = "left",
			vertical_alignment = "center",
			texture_size = {216, 13},
			offset = {size[1]/2,0,1},
			color = { 255, 255, 255, 255},
		},
		path_glow = {
			angle = 0,
			pivot = { 0, 21.5 },
			horizontal_alignment = "left",
			vertical_alignment = "center",
			texture_size = {216, 43},
			offset = {size[1]/2,0,2},
			color = { 255, 255, 255, 255},
		},
		glass = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = {216, 216},
			offset = {0,0,7},
			color = { 255, 255, 255, 255},
		},
		frame = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = {180, 180},
			offset = {0,0,6},
			color = { 255, 255, 255, 255},
		},
		lock = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = {180, 180},
			offset = {0,0,9},
			color = { 255, 255, 255, 255},
		},
		lock_fade = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = {180, 180},
			offset = {0,0,5},
			color = { 255, 255, 255, 255},
		},
		icon = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { 168, 168 },
			color = { 255, 255, 255, 255},
			offset = {0,0,3},
		},
		icon_locked = {
			saturated = true,
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { 168, 168 },
			color = { 255, 100, 100, 100},
			offset = {0,0,3},
		},
		icon_glow = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { 318, 318 },
			offset = {0,0,0},
			color = { 255, 255, 255, 255},
		},
		boss_icon = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { 68, 68 },
			offset = {0,90,8},
			color = { 255, 255, 255, 255},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = optional_offset or {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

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

local disable_with_gamepad = true
local widgets = {
	background_fade = UIWidgets.create_simple_texture("options_window_fade_01", "info_window", nil, nil, nil, nil),
	background_mask = UIWidgets.create_simple_texture("mask_rect", "info_window"),
	info_window = UIWidgets.create_frame("info_window", window_size, window_frame, 10),
	window = UIWidgets.create_frame("window", large_window_size, window_frame, 10),

	level_title = UIWidgets.create_simple_text("level_title", "level_title", nil, nil, level_text_style),
	selected_level = create_level_widget("level_texture_frame"),

	window_background = UIWidgets.create_simple_texture("mission_select_screen_bg", "window_background"),
	level_title_divider = UIWidgets.create_simple_texture("divider_01_top", "level_title_divider"),
	description_text = UIWidgets.create_simple_text( "", "description_text", nil, nil, description_text_style),
	helper_text = UIWidgets.create_simple_text( Localize("tutorial_map"), "helper_text", nil, nil, helper_text_style),

	mission_selection_title = UIWidgets.create_simple_text(Localize("start_game_window_mission_selection_header"), "mission_selection_title", nil, nil, mission_selection_title_text_style),
	title_divider = create_window_divider("title_divider", scenegraph_definition.title_divider.size),
	select_button = UIWidgets.create_default_button("select_button", scenegraph_definition.select_button.size, nil, nil, Localize("menu_select"), 32, nil, nil, nil, disable_with_gamepad),
}

for i=1, 20 do
	local scenegraph_id = "level_root_" .. i
	scenegraph_definition[scenegraph_id] = {
		parent = "level_root_node",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 180, 180 },
		position = { 0, 0, 1 }
	}
end

return {
	widgets = widgets,
	large_window_size = large_window_size,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	create_level_widget = create_level_widget,
}