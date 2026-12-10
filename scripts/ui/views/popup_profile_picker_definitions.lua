local scenegraph_definition = {
	screen =						{ scale = "fit",																								size = { 1920, 1080 },	position = { 0, 0, UILayer.matchmaking } },
	window = 						{ parent = "screen",				horizontal_alignment = "center",	vertical_alignment = "center",			size = { 900, 670 },	position = { 0, 10, 1 } },
	inner_window = 					{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "center",			size = { 606, 250 },	position = { 0, 60, 3 } },
	
	title = 						{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { 658,  60 },										position = { 0, 34, 22 } },
	title_bg = 						{ parent = "title",					horizontal_alignment = "center",	vertical_alignment = "top",		size = { 410,  40 },										position = { 0, -15, -1 } },
	title_text = 					{ parent = "title",					horizontal_alignment = "center",	vertical_alignment = "center",	size = { 350,  50 },										position = { 0, -3, 2 } },


	window_sub_title = 				{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "top",				size = { 500, 50 },		position = { 0, -75, 3 } },


	hero_info_panel = 				{ parent = "inner_window",			horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { 441, 118 },			position = { 55+150, -130, 1 } }, 
	hero_info_level_bg = 			{ parent = "hero_info_panel",		horizontal_alignment = "left",		vertical_alignment = "center",	size = { 124, 138 },			position = { -62, 0, 2 } },

	info_career_name = 				{ parent = "hero_info_panel",		horizontal_alignment = "left",		vertical_alignment = "top",		size = { 480, 25 },				position = { 76, -40, 1 } },
	info_hero_name = 				{ parent = "info_career_name",		horizontal_alignment = "left",		vertical_alignment = "top",		size = { 480, 25 },				position = { 0, -16, 1 } },
	info_hero_level = 				{ parent = "hero_info_level_bg",	horizontal_alignment = "center",	vertical_alignment = "center",	size = { 450, 25 },				position = { 0, 0, 1 } },
	

	hero_root = 					{ parent = "inner_window",			horizontal_alignment = "left",		vertical_alignment = "top",		size = { 110,  130 },			position = { 0, -100, 1 } },
	hero_icon_root = 				{ parent = "hero_root",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { 80,  80 },				position = { 0, 100, 1 } },

	timer_title_text = 				{ parent = "window",				horizontal_alignment = "right",		vertical_alignment = "top",		size = { 500, 20 },				position = { -30, -20, 1 } },
	timer_text = 					{ parent = "window",				horizontal_alignment = "right",		vertical_alignment = "top",		size = { 500, 20 },				position = { -30, -50, 1 } },

	select_button = 				{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 300,  70 },			position = { -170, 40, 3 } },
	cancel_button = 				{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 300,  70 },			position = { 170, 40, 3 } },
	center_button = 				{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 300,  70 },			position = { 0, 40, 3 } },
}

local title_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = false,
	font_size = 28,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}

local window_sub_title_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 24,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,1},
}

local hero_career_style = {
	use_shadow = true,
	upper_case = false,
	localize = false,
	font_size = 40,
	word_wrap = true,
	dynamic_font_size = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local hero_name_style = {
	use_shadow = true,
	localize = false,
	font_size = 30,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local hero_level_style = {
	use_shadow = true,
	localize = false,
	font_size = 52,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local timer_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 46,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "right",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,1},
}
local timer_title_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 28,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "right",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,1},
}


local function create_gamepad_button(input_action, text, scenegraph_id)
	return {
		element = {
			passes = {
				{	pass_type = "text",
					style_id = "text",
					text_id = "text",
					content_check_function = function( content )
						return content.is_gamepad_active
					end,
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
					content_check_function = function( content )
						return content.is_gamepad_active
					end,
				},
			},
		},
		content = {
			input_action = input_action,
			text = text or "",
		},
		style = {
			text = {
				font_size = 28,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0,0,1},
			},
			icon = {
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = {34,34},
				offset = {0,0,1},
			},
		},

		scenegraph_id = scenegraph_id,
	}
end

local function create_hero_icon_widget(scenegraph_id, size)
	size = size or { 108, 108 }
	return {
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
				},
				{	pass_type = "texture",
					texture_id = "taken_texture",
					style_id = "taken_texture",
					content_check_function = function(content)
						return content.taken
					end,
				},
				{	pass_type = "texture",
					texture_id = "glow",
					style_id = "glow",
					content_check_function = function(content)
						return content.button_hotspot.is_selected
					end,
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
					content_change_function = function(content, style)
						local is_hover = content.button_hotspot.is_hover
						style.color[1] = is_hover and 255 or 230
					end,
				},
			},
		},
		content = {
			taken = false,

			button_hotspot = { is_selected = false },

			taken_texture = "hero_icon_unavailable",
			glow = "hero_icon_glow",
			icon = "hero_icon_es",
		},
		style = {
			taken_texture = {
				offset = {0,0,3},
				texture_size = { 100, 100 }, 
				vertical_alignment = "center",
				horizontal_alignment = "center",
			},
			glow = {
				offset = {0,0,1},
				texture_size = { (206/108)*size[1], (206/108)*size[1] },
				vertical_alignment = "center",
				horizontal_alignment = "center",
			},
			icon = {
				offset = {0,0,2},
				color = { 230, 255, 255, 255 },
			},
		},
	}
end

local function create_hero_widget(scenegraph_id, size)

	local frame_style = "menu_frame_12"
	local frame_settings = UIFrameSettings[frame_style]

	local hover_frame_style = "frame_outer_glow_01"
	local hover_frame_settings = UIFrameSettings[hover_frame_style]
	local hover_frame_width = hover_frame_settings.texture_sizes.horizontal[2]

	return  {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					content_check_function = function(content)
						return content.parent.exists
					end,
				},
				{	pass_type = "texture",
					style_id = "portrait",
					texture_id = "portrait",
					content_check_function = function(content)
						return content.exists
					end,
				},
				{	pass_type = "rect",
					style_id = "rect",
					content_check_function = function(content)
						return content.exists
					end,
				},
				{	pass_type = "texture",
					style_id = "lock_texture",
					texture_id = "lock_texture",
					content_check_function = function(content)
						return content.locked and content.exists
					end,
				},
				{	pass_type = "texture",
					style_id = "taken_texture",
					texture_id = "taken_texture",
					content_check_function = function(content)
						return content.taken and not content.locked and content.exists
					end,
				},
				{	pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
					content_check_function = function(content)
						return content.exists
					end,
				},
				{	pass_type = "rect",
					style_id = "overlay",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not (button_hotspot.is_hover or button_hotspot.is_selected) and not content.locked and content.exists
					end,
				},
				{	pass_type = "rect",
					style_id = "overlay_locked",
					content_check_function = function(content)
						return content.locked and content.exists
					end,
				},
				{	pass_type = "texture_frame",
					texture_id = "hover_frame",
					style_id = "hover_frame",
					content_check_function = function(content)
						return content.button_hotspot.is_selected and content.exists
					end,
				},
				{	pass_type = "hover",
					content_id = "hover_hotspot",
					content_check_function = function(content)
						return not content.parent.exists
					end,
				},
				{	pass_type = "texture",
					texture_id = "empty_slot",
					style_id = "empty_slot",
					content_check_function = function(content)
						return not content.exists
					end,
				},
				{	pass_type = "texture",
					texture_id = "hourglass",
					style_id = "hourglass",
					content_check_function = function(content)
						return not content.exists
					end,
					content_change_function = function(content, style)
						local target = content.is_hover and 255 or 184
						style.color[1] = math.ceil(style.color[1] + 0.1*(target-style.color[1]))
					end,
				},
			},
		},
		content = {
			exists = false,
			taken = false,
			locked = false,
			button_hotspot = {},
			portrait = "icons_placeholder",
			lock_texture = "hero_icon_locked",
			taken_texture = "hero_icon_unavailable",
			frame = frame_settings.texture,
			hover_frame = hover_frame_settings.texture,
			hover_hotspot = {},
			empty_slot = "character_slot_empty",
			hourglass = "icon_hourglass",
		},
		style = {
			rect = {
				texture_size = size,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {200,0,0,0},
				offset = {0,0,0},
			},
			portrait = {
				texture_size = size,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255,255,255,255},
				offset = {0,0,1},
			},
			lock_texture = {
				texture_size = { 76, 87 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255,255,255,255},
				offset = {0,0,5},
			},
			taken_texture = {
				texture_size = { 112, 112 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255,255,255,255},
				offset = {0,0,6},
			},
			overlay = {
				texture_size = size,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {80,0,0,0},
				offset = {0,0,2},
			},
			overlay_locked = {
				texture_size = size,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {200,0,0,0},
				offset = {0,0,2},
			},
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = {0,0,4},
			},
			hover_frame = {
				size = { size[1] + hover_frame_width*2, size[2] + hover_frame_width*2 },
				texture_size = hover_frame_settings.texture_size,
				texture_sizes = hover_frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = {-hover_frame_width,-hover_frame_width,0},
			},
			empty_slot = {
				texture_size = size,
				offset = { 0, 0, 0 },
			},
			hourglass = {
				texture_size = { 76,87 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 184, 255, 255, 255 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id
	}
end

local hero_widget_definition = create_hero_widget("hero_root", scenegraph_definition.hero_root.size)
local hero_icon_widget_definition = create_hero_icon_widget("hero_icon_root", scenegraph_definition.hero_icon_root.size)

local disable_with_gamepad = true

local widget_definitions = {
	window = 					UIWidgets.create_background_with_frame("window", scenegraph_definition.window.size, "menu_frame_bg_02", "menu_frame_11"),
	window_shadow =				UIWidgets.create_simple_texture("options_window_fade_01", "window", nil, nil, nil, 1),

	title = 					UIWidgets.create_simple_texture("frame_title_bg", "title"),
	title_bg = 					UIWidgets.create_background("title_bg", scenegraph_definition.title_bg.size, "menu_frame_bg_02"),
	title_text = 				UIWidgets.create_simple_text( Localize("join_popup_title"), "title_text", nil, nil, title_text_style),

	window_sub_title = 			UIWidgets.create_simple_text( Localize("join_popup_sub_title"), "window_sub_title", nil, nil, window_sub_title_text_style),

	select_button = 			UIWidgets.create_default_button("select_button", scenegraph_definition.select_button.size, nil, nil, Localize("input_description_confirm"), nil, nil, nil, nil, disable_with_gamepad),
	cancel_button = 			UIWidgets.create_default_button("cancel_button", scenegraph_definition.cancel_button.size, nil, nil, Localize("input_description_cancel"), nil, nil, nil, nil, disable_with_gamepad),

	hero_info_panel =			UIWidgets.create_simple_texture("item_slot_side_fade", "hero_info_panel", nil, nil, {255,0,0,0}),
	hero_info_panel_glow =		UIWidgets.create_simple_texture("item_slot_side_effect", "hero_info_panel", nil, nil, Colors.get_color_table_with_alpha("font_title", 255), 1),
	hero_info_level_bg =		UIWidgets.create_simple_texture("hero_level_bg", "hero_info_level_bg"),

	info_career_name =			UIWidgets.create_simple_text("n/a", "info_career_name", nil, nil, hero_career_style),
	info_hero_name =			UIWidgets.create_simple_text("n/a", "info_hero_name", nil, nil, hero_name_style),
	info_hero_level =			UIWidgets.create_simple_text("n/a", "info_hero_level", nil, nil, hero_level_style),

	timer_text = 				UIWidgets.create_simple_text( "00:00", "timer_text", nil, nil, timer_text_style),
	
	timer_title_text = 			UIWidgets.create_simple_text( Localize("join_popup_timer_title"), "timer_title_text", nil, nil, timer_title_text_style),
}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "l1_r1",
			ignore_keybinding = true,
			description_text = "menu_select_profile",
		},
		{
			priority = 2, 
			input_action = "left_stick",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 4,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	confirm_available = {
		actions = {
			{
				priority = 3,
				input_action = "confirm",
				description_text = "menu_accept",
			},
		},
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	hero_widget_definition = hero_widget_definition,
	hero_icon_widget_definition = hero_icon_widget_definition,
	generic_input_actions = generic_input_actions,
}