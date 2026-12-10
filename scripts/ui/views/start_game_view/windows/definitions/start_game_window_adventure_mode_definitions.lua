local window_default_settings = UISettings.game_start_windows
local window_frame = window_default_settings.frame
local window_size = window_default_settings.size

local window_frame_width = UIFrameSettings[window_frame].texture_sizes.vertical[1]
local window_text_width = window_size[1] - (window_frame_width*2 + 60)

local scenegraph_definition = {
	root = 						{ is_root = true,																			size = { 1920, 1080 },		position = { 0, 0, UILayer.default } },
	root_fit = 					{ scale = "fit",																			size = { 1920, 1080 },		position = { 0, 0, UILayer.default  } },
	menu_root = 				{ parent = "root",		horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },		position = { 0, 0, 0 } },

	window = 					{ parent = "menu_root",	horizontal_alignment = "center",	vertical_alignment = "center",	size = window_size,									position = { 0, 0, 1 } },

	description_text = 			{ parent = "window",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_text_width, window_size[2]/2 },		position = { 0, 0, 1 } },

	adventure_texture = 		{ parent = "window",					horizontal_alignment = "center",	vertical_alignment = "top",		size = { 383, 383 },				position = { 0, 0, 1 } },
	adventure_title_divider = 	{ parent = "adventure_texture",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 264, 32 },					position = { 0, -20, 1 } },
	adventure_title = 			{ parent = "adventure_title_divider",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_text_width, 50 },	position = { 0, 20, 1 } },
}

local adventure_title_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 36,
	word_wrap = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local description_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 22,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local widgets = {
	background_fade = UIWidgets.create_simple_texture("options_window_fade_01", "window"),
	background_mask = UIWidgets.create_simple_texture("mask_rect", "window"),
	window = UIWidgets.create_frame("window", window_size, window_frame, 20),

	description_text = UIWidgets.create_simple_text( Localize("start_game_window_adventure_mode_desc"), "description_text", nil, nil, description_text_style),
	adventure_title = UIWidgets.create_simple_text( Localize("start_game_window_adventure_mode_title"), "adventure_title", nil, nil, adventure_title_text_style),
	
	adventure_texture = UIWidgets.create_simple_texture("adventure_icon", "adventure_texture"),
	adventure_title_divider = UIWidgets.create_simple_texture("divider_01_top", "adventure_title_divider"),
}

return {
	widgets = widgets,
	scenegraph_definition = scenegraph_definition,
}