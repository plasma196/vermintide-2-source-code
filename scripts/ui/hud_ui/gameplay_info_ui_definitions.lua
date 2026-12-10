local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = false

local scenegraph_definition = {
	screen = 						{										size = { SIZE_X, SIZE_Y },	position = { 0, 0, UILayer.hud },		scale = "hud_scale_fit",	},
	center_screen = 				{ parent = "screen",					size = { 512, 256 },		position = { 0, -SIZE_Y*0.3, 15 },	horizontal_alignment = "center",	vertical_alignment = "center",	},
	teleport_text = 				{ parent = "screen",					size = { 800, 50 },			position = { 0,  200, 2 },			horizontal_alignment = "center",	vertical_alignment = "bottom",	},
	spawn_text = 					{ parent = "teleport_text",				size = { 800, 50 },			position = { 0,  110, 2 },			horizontal_alignment = "center",	vertical_alignment = "bottom",	},
	spawn_reason = 					{ parent = "spawn_text",				size = { 800, 50 },			position = { 0,  -48, 2 },			horizontal_alignment = "center",	vertical_alignment = "bottom",	},
 
	spawn_info = 					{ parent = "screen", 					size = { 550, 200 }, 		position = { 0, 40, 2 },		 	horizontal_alignment = "center",	vertical_alignment = "bottom",	},
	spawn_info_text = 				{ parent = "spawn_info", 				size = { 400, 184 }, 		position = { 16 ,0 ,4 },			horizontal_alignment = "right",		vertical_alignment = "center",	}
}

local teleport_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 24,
	word_wrap = true,
	upper_case = false,
	dynamic_font_size = false,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("light_gray", 255),
	draw_text_rect = true,
	rect_color = Colors.get_color_table_with_alpha("black", 0),
	offset = {0,0,2},
	shadow_offset = {1,1,0},
}

local spawn_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 40,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("white", 255),
	draw_text_rect = true,
	rect_color = Colors.get_color_table_with_alpha("black", 0),
	offset = {0,0,10},
	shadow_offset = {1,1,0},
}

local spawn_reason_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 24,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("white", 255),
	draw_text_rect = true,
	rect_color = Colors.get_color_table_with_alpha("dark_red", 100),
	offset = {0,0,10},
	shadow_offset = {1,1,0},
}

local widgets = {
	teleport_text = UIWidgets.create_simple_text("", "teleport_text", nil, nil, teleport_text_style, nil, RETAINED_MODE_ENABLED),	
}

local spawn_info_widgets = { 
	spawn_text = UIWidgets.create_simple_text("", "spawn_text", nil, nil, spawn_text_style, nil, RETAINED_MODE_ENABLED),
	spawn_reason = UIWidgets.create_simple_text("", "spawn_reason", nil, nil, spawn_reason_text_style, nil, RETAINED_MODE_ENABLED),
}

local animation_definitions = {
}

return {
    scenegraph = scenegraph_definition,
	widgets = widgets,
	spawn_info_widgets = spawn_info_widgets,
	animation_definitions = animation_definitions,
}