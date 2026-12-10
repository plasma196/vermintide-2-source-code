require "scripts/ui/views/deus_menu/ui_widgets_deus"

local full_size = { 1920, 1080 }
local radu_offset = 200

local ALLOW_BOON_REMOVAL = true

local scenegraph_definition = {
	root = 					{ is_root = true,																						size = full_size,					position = { 0, 0, UILayer.default } },
	screen =				{ scale = "fit",																						size = full_size,					position = { 0, 0, UILayer.default } },
	screen_center = 		{ parent = "screen",			horizontal_alignment = "center",	vertical_alignment = "center",		size = {0,0},						position = { 0, 0, 1 } },
	window = 				{ parent = "screen_center",		horizontal_alignment = "center",	vertical_alignment = "center",		size = full_size,					position = { 0, 0, 1 } },
	window_overlay = 		{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "center",		size = full_size,					position = { 0, 0, 5 } },
	window_frame = 			{ parent = "screen",			horizontal_alignment = "center",	vertical_alignment = "center",		size = full_size,					position = { 0, 0, 30 } },

	background_unit = 		{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "center",		size = { full_size[1], full_size[2] },	position = { 0, 0, 3 } },

	console_cursor = 		{ parent = "screen", 			horizontal_alignment = "center", 	vertical_alignment = "center", 		size = {1920, 1080}, 				position = {0, 0, 100} },

	bottom_glow = 			{ parent = "window",			horizontal_alignment = "center", 	vertical_alignment = "bottom", 		size = { full_size[1], 1200}, 		position = { 0, 0, 3 } },
	bottom_glow_short = 	{ parent = "window",			horizontal_alignment = "center", 	vertical_alignment = "bottom", 		size = { full_size[1], 500},  		position = { 0, 0, 4 } },
	bottom_glow_shortest = 	{ parent = "window",			horizontal_alignment = "center", 	vertical_alignment = "bottom", 		size = { full_size[1], 200},  		position = { 0, 0, 5 } },
	background_wheel_01 = 	{ parent = "screen_center",		horizontal_alignment = "center",	vertical_alignment = "center",		size = {188,188},					position = { (2/3)*radu_offset, 0, 6 } },
	background_wheel_02 = 	{ parent = "screen_center",		horizontal_alignment = "center",	vertical_alignment = "center",		size = {461,461},					position = { (2/3)*radu_offset, 0, 6 } },
	background_wheel_03 = 	{ parent = "screen_center",		horizontal_alignment = "center",	vertical_alignment = "center",		size = {1074,1074},					position = { (2/3)*radu_offset, 0, 6 } },

	bottom_corner_left = 	{ parent = "window",			horizontal_alignment = "left",		vertical_alignment = "bottom",		size = {110, 110},					position = { 0, 0, 20 } },
	bottom_corner_left_top = 	{ parent = "window",			horizontal_alignment = "left",		vertical_alignment = "top",		size = {110, 110},					position = { 0, 0, 20 } },

	options_background_mask = { parent = "window",			horizontal_alignment = "right",		vertical_alignment = "center",		size = {900, full_size[2]},			position = { 0, 0, 6 } },
	options_background = 	{ parent = "window",			horizontal_alignment = "right",		vertical_alignment = "center",		size = {900, full_size[2]},			position = { 0, 0, 6 } },
	options_window_edge = 	{ parent = "options_background",horizontal_alignment = "right",		vertical_alignment = "center",		size = {0, full_size[2]},			position = { 0, 0, 6 } },
	options_background_edge = { parent = "options_window_edge",horizontal_alignment = "right",	vertical_alignment = "center",		size = {126,full_size[2]},			position = { -(410 + 33), 0, 1 } },

	options_background_mask_left = 	{ parent = "window",			horizontal_alignment = "left",		vertical_alignment = "center",		size = {900 * 0.65, full_size[2]},			position = { -225, 0, 6 } },
	options_background_left = 		{ parent = "window",			horizontal_alignment = "left",		vertical_alignment = "center",		size = {350, full_size[2]},			position = { 0, 0, 1 } },
	options_window_edge_left = 		{ parent = "options_background_left",horizontal_alignment = "left",		vertical_alignment = "center",		size = {0, full_size[2]},			position = { -225, 0, 6 } },
	options_background_edge_left = 	{ parent = "options_window_edge_left",horizontal_alignment = "left",	vertical_alignment = "center",		size = {126,full_size[2]},			position = { (410 + 33), 0, -5 } },

	power_up_root = 		{ parent = "options_background",horizontal_alignment = "center",	vertical_alignment = "center",		size = {484, 194},					position = { 140, 60, 7 } },
	blessing_root = 		{ parent = "window",			horizontal_alignment = "left",		vertical_alignment = "center",		size = {484, 194},					position = { 70+radu_offset, 60, 10 } },

	own_power_up_root = 	{ parent = "window",			horizontal_alignment = "left",	vertical_alignment = "top",		size = {64, 64},					position = { 45, -90, 7 } },
	own_power_up_anchor = 	{ parent = "own_power_up_root", position = {0,0,0}},
	scrollbar_anchor = 		{ parent = "window", 			horizontal_alignment = "left", vertical_alignment = "top", position = {50, -90, 7}, size = { 200, 735}},
	own_power_up_window = 	{ parent = "scrollbar_anchor", position = { -20, 0, 0 }},

	top_options_background ={ parent = "options_window_edge",horizontal_alignment = "right",	vertical_alignment = "top",			size = {576, 111},					position = { 0, 0, 10 } },
	coins_text = 			{ parent = "top_options_background",horizontal_alignment = "center",vertical_alignment = "center",		size = { 100, 30 },					position = { 40, 20, 1 } },
	coins_icon = 			{ parent = "coins_text",		horizontal_alignment = "left",		vertical_alignment = "center",		size = { 30, 30 },					position = { -35, 2, 1 } },

	top_options_background_left ={ parent = "options_window_edge_left",horizontal_alignment = "left",	vertical_alignment = "top",			size = {576 - 225, 111},	position = { 225, 0, 10 } },
	boons_text = 			{ parent = "top_options_background_left",horizontal_alignment = "center",vertical_alignment = "center",			position = { 0, 0, 1 } },

	bottom_options_background =	{ parent = "options_window_edge",horizontal_alignment = "right",vertical_alignment = "bottom",		size = {576, 111},					position = { 0, 0, 10 } },
	bottom_options_background_left =	{ parent = "options_window_edge_left",horizontal_alignment = "left",vertical_alignment = "bottom",		size = {576 - 225, 111},					position = { 225, 0, 10 } },

	bottom_text = 			{ parent = "bottom_options_background",	horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 320, 30 },					position = { 0, 20, 1 } },
	ready_button = 			{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "bottom",		size = {300,60},					position = { 0, 75, 6 } },
	timer_text =			{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "center",		size = {350,150},					position = { 0, -500, 10 }  },

	player_pivot = 			{ parent = "window",			horizontal_alignment = "left",		vertical_alignment = "top",			size = {0, 0},						position = {0, -120, 6} },
	player_1 = 				{ parent = "window", 			horizontal_alignment = "left",		vertical_alignment = "bottom",		size = {0, 0},						position = {120, 150, 6} },
	player_2 = 				{ parent = "player_pivot", 		horizontal_alignment = "left",		vertical_alignment = "top",			size = {0, 0},						position = {120 - 400,-220*0, 1} },
	player_3 = 				{ parent = "player_pivot", 		horizontal_alignment = "left",		vertical_alignment = "top",			size = {0, 0},						position = {120 - 400,-220*1, 1} },
	player_4 = 				{ parent = "player_pivot", 		horizontal_alignment = "left",		vertical_alignment = "top",			size = {0, 0},						position = {120 - 400,-220*2, 1} },
	

	title_background = 		{ parent = "window_overlay",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 400, 150 },				position = { 0+(2/3)*radu_offset, 0, 3 } },
	shrine_title_text = 	{ parent = "title_background",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 400, 50 },					position = { 0, 50, 4 } },
	shrine_sub_title_text = { parent = "shrine_title_text",	horizontal_alignment = "center",	vertical_alignment = "top",			size = { 400, 100 },				position = { 0, -50, 4 } },
	hold_to_buy_text = 		{ parent = "ready_button",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 100, 50 },					position = { -100/4 , 50, 10 } },

	power_up_description_root =	{ size = {484, 194},				position = {0, 0, UILayer.end_screen + 200}, },
	blocker = 				{ parent = "window", size = { 500, 1080}, position = {-500, 0, 400}},
	input_helper_text = 	{ parent = "window", horizontal_alignment = "center", vertical_alignment = "top"}
}

local power_up_widget_size = {64, 64}
local power_up_widget_spacing = {20, 10}
local max_power_up_amount = 100
local max_height = 0
local sine_strength = 0
local offset = {50, 0}
































local shrine_title_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = true,
	font_size = 42,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}

local shrine_sub_title_text_style = {
	word_wrap = true,
	use_shadow = true,
	localize = true,
	font_size = 22,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local coins_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = false,
	font_size = 28,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}

local boons_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = true,
	font_size = 28,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
	offset = {80,15,2},
	area_size = { 576 - 250, 135 },
}

local bottom_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = false,
	font_size = 28,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}

local hold_text_style = {
	use_shadow = true,
	localize = true,
	font_size = 22,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}

local input_help_text_style = {
	use_shadow = true,
	localize = true,
	font_size = 35,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,-50,2},
}

local function create_frame(scenegraph_id, alpha)
	alpha = alpha or 255

	local frame_settings = UIFrameSettings["frame_outer_fade_02"]
	local edge_height = frame_settings.texture_sizes.horizontal[2]
	local size = scenegraph_definition[scenegraph_id].size
	local frame_size = { size[1] + edge_height*2, size[2] + edge_height*2 }

	
	frame_size = {
		frame_size[1],
		frame_size[2]
	}

	local frame_offset = { -edge_height, -edge_height, 0}
	frame_offset = {
		frame_offset[1] + 1,
		frame_offset[2]
	}

	return {
		element = {
			passes = {
				{
					pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
				},
				{
					pass_type = "rect",
					style_id = "rect",
					retained_mode = false,
				},
			},
		},
		content = {
			frame = frame_settings.texture,
		},
		style = {
			frame = {
				color = Colors.get_color_table_with_alpha("black", alpha),
				size = frame_size,
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				offset = frame_offset,
			},
			rect = {
				color = Colors.get_color_table_with_alpha("black", alpha),
				offset = { 0, 0, 0 },
			},
		},
		scenegraph_id = scenegraph_id,
	}
end

local coins_icon = {
	offset = {10, -30, 0},
	texture_size = {20,20},
}

local function create_player_texts(scenegraph_id)
	local name_text = {
		dynamic_font_size = true,
		font_size = 24,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {10, 0, 0},
		size = {180,24},
	}

	local name_text_shadow = table.clone(name_text)
	name_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	name_text_shadow.offset = {name_text.offset[1] + 2, name_text.offset[2] - 2, name_text.offset[3] - 1}

	local coins_text = {
		dynamic_font_size = true,
		font_size = 26,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {
			coins_icon.offset[1] + coins_icon.texture_size[1] + 5,
			coins_icon.offset[2] - 1,
			coins_icon.offset[3]
		},
		size = {100,20},
	}

	local coins_text_shadow = table.clone(coins_text)
	coins_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	coins_text_shadow.offset = {coins_text.offset[1] + 2, coins_text.offset[2] - 2, coins_text.offset[3] - 1}

	return {
		element = {
			passes = {
				{
					pass_type = "text",
					text_id = "name_text",
					style_id = "name_text",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "text",
					text_id = "name_text",
					style_id = "name_text_shadow",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "text",
					text_id = "coins_text",
					style_id = "coins_text",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "text",
					text_id = "coins_text",
					style_id = "coins_text_shadow",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "texture",
					texture_id = "coins_icon",
					style_id = "coins_icon",
					content_check_function = function(content)
						return content.visible
					end,
				}
			},
		},
		content = {
			coins_icon = "deus_icons_coin",
			visible = true,

			name_text = "",
			coins_text = "0",
		},
		style = {
			name_text = name_text,
			name_text_shadow = name_text_shadow,
			coins_text = coins_text,
			coins_text_shadow = coins_text_shadow,
			coins_icon = coins_icon,
		},
		scenegraph_id = scenegraph_id,
	}
end

local function create_power_up_shop_item(scenegraph_id, size, masked, is_rectangular_icon)

	local background_color = { 255, 255, 255, 255 }

	local icon = {
		masked = masked,
		color = {255, 138, 172, 235},
		offset = {7,0,5},
		texture_size = {66,66},
		vertical_alignment = "center",
		horizontal_alignment = "left",
	}

	local icon_disabled = table.clone(icon)
	icon_disabled.color = {255, 80, 80, 80}

	
	
	
	local title_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		upper_case = true,
		font_size = 20,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_title", 255),
		offset = {100,size[2] - 70,3},
		size = {size[1] - 260, 30},
	}

	local title_text_disabled = table.clone(title_text)
	title_text_disabled.text_color = {255, 100, 100, 100}

	local title_text_shadow = table.clone(title_text)
	title_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	title_text_shadow.offset = { title_text.offset[1] + 2, title_text.offset[2] - 2, title_text.offset[3] - 1 }


	
	
	
	local rarity_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		font_size = 20,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = Colors.get_color_table_with_alpha("font_title", 255),
		offset = {325,size[2] - 70,3},
		size = {100, 30},
	}

	local rarity_text_shadow = table.clone(rarity_text)
	rarity_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	rarity_text_shadow.offset = { rarity_text.offset[1] + 2, rarity_text.offset[2] - 2, rarity_text.offset[3] - 1 }

	
	
	
	local sub_text = {
		color = {150, 0, 255, 0},
		word_wrap = true,
		dynamic_font_size_word_wrap = true,
		font_size = 18,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {100,size[2] - 167,3},
		size = {size[1] - 160, 90},
	}

	local sub_text_disabled = table.clone(sub_text)
	sub_text_disabled.text_color = {255, 80, 80, 80}

	local sub_text_shadow = table.clone(sub_text)
	sub_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	sub_text_shadow.offset = { sub_text.offset[1] + 2, sub_text.offset[2] - 2, sub_text.offset[3] - 1 }

	
	
	
	local price_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		font_size = 22,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {-66,70,3},
		size = {55, 20},
		color_override = {},
		color_override_table = { start_index = 0, end_index = 0, color = {255, 121, 193, 229} },
	}

	local price_text_disabled = table.clone(price_text)
	price_text_disabled.text_color = Colors.get_color_table_with_alpha("red", 255)

	local price_text_shadow = table.clone(price_text)
	price_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	price_text_shadow.offset = { price_text.offset[1] + 2, price_text.offset[2] - 2, price_text.offset[3] - 1 }

	
	
	
	local current_value_title_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		font_size = 18,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = { 255, 150, 150, 150 },
		offset = {-155,40,3},
		size = {80, 20},
	}

	local current_value_title_text_shadow = table.clone(current_value_title_text)
	current_value_title_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	current_value_title_text_shadow.offset = { current_value_title_text.offset[1] + 2, current_value_title_text.offset[2] - 2, current_value_title_text.offset[3] - 1 }

	
	
	
	local current_value_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		font_size = 18,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = Colors.get_color_table_with_alpha("white", 255),
		offset = {-60,40,3},
		size = {30, 20},
	}

	local current_value_text_shadow = table.clone(current_value_text)
	current_value_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	current_value_text_shadow.offset = { current_value_text.offset[1] + 2, current_value_text.offset[2] - 2, current_value_text.offset[3] - 1 }

	
	
	
	local max_value_title_text = table.clone(current_value_title_text)
	max_value_title_text.offset[2] = 15

	local max_value_title_text_shadow = table.clone(max_value_title_text)
	max_value_title_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	max_value_title_text_shadow.offset = { max_value_title_text.offset[1] + 2, max_value_title_text.offset[2] - 2, max_value_title_text.offset[3] - 1 }

	
	
	
	local max_value_text = table.clone(current_value_text)
	max_value_text.offset[2] = 15
	max_value_text.text_color = Colors.get_color_table_with_alpha("font_title", 255)

	local max_value_text_shadow = table.clone(max_value_text)
	max_value_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	max_value_text_shadow.offset = { max_value_text.offset[1] + 2, max_value_text.offset[2] - 2, max_value_text.offset[3] - 1 }

	local passes = {


































		{	pass_type = "hotspot",
			 content_id = "button_hotspot",
		},
		{	pass_type = "texture_uv",
			 content_id = "background",
			 style_id = "background",
		},
		{	pass_type = "texture_uv",
			 content_id = "frame",
			 style_id = "frame",
		},
		{	pass_type = "texture",
			 texture_id = "icon_bought_frame",
			 style_id = "icon_bought_frame",
		},
		{	pass_type = "texture",
			 texture_id = "loading_frame",
			 style_id = "loading_frame",
			 content_check_function = function ( content )
			 	return not content.is_bought and not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "texture",
			 texture_id = "icon_discount_frame",
			 style_id = "icon_discount_frame",
			 content_check_function = function(content)
				 return content.has_discount
			 end,
		},
		{	pass_type = "texture",
			 texture_id = "icon_hover_frame",
			 style_id = "icon_hover_frame",
		},
		{	pass_type = "texture",
			 texture_id = "icon_background",
			 style_id = "icon_background",
		},
		{	pass_type = "texture",
			 texture_id = "icon",
			 style_id = "icon",
			 content_check_function = function(content)
				 return content.is_bought or not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "texture",
			 texture_id = "icon",
			 style_id = "icon_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "sub_text",
			 style_id = "sub_text_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "sub_text",
			 style_id = "sub_text",
			 content_check_function = function(content)
				 return content.is_bought or not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "text",
			 text_id = "sub_text",
			 style_id = "sub_text_shadow",
		},
		{	pass_type = "text",
			 text_id = "title_text",
			 style_id = "title_text_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "title_text",
			 style_id = "title_text",
			 content_check_function = function(content)
				 return content.is_bought or not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "text",
			 text_id = "title_text",
			 style_id = "title_text_shadow",
		},
		{	pass_type = "text",
			 text_id = "rarity_text",
			 style_id = "rarity_text",
		},
		{	pass_type = "text",
			 text_id = "rarity_text",
			 style_id = "rarity_text_shadow",
		},
		{	pass_type = "text",
			 text_id = "price_text",
			 style_id = "price_text",
			 content_check_function = function(content)
				 return not content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "price_text",
			 style_id = "price_text_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "price_text",
			 style_id = "price_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought
			 end,
		},
		{	pass_type = "texture",
			 texture_id = "price_icon",
			 style_id = "price_icon",
			 content_check_function = function(content)
				 return not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "current_value_title_text",
			 style_id = "current_value_title_text",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "current_value_title_text",
			 style_id = "current_value_title_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "current_value_text",
			 style_id = "current_value_text",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "current_value_text",
			 style_id = "current_value_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "max_value_title_text",
			 style_id = "max_value_title_text",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "max_value_title_text",
			 style_id = "max_value_title_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "max_value_text",
			 style_id = "max_value_text",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "max_value_text",
			 style_id = "max_value_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought and content.current_value_text and content.max_value_text
			 end,
		},
		{	pass_type = "text",
			 text_id = "unlocked_text",
			 style_id = "unlocked_text",
			 content_check_function = function(content)
				 return content.is_bought
			 end,
		},
		{	pass_type = "texture_uv",
			 content_id = "hover",
			 style_id = "hover",
		},
		{
			pass_type = "text",
			text_id = "set_progression",
			style_id = "set_progression",
			content_check_function = function(content)
				return content.is_part_of_set
			end
		}
	}
	local content = {
		button_hotspot = {},
		icon = "icon_property_attack_speed",
		icon_background = "button_frame_01",
		icon_discount_frame = "menu_frame_12_gold",
		icon_bought_frame = "frame_outer_glow_04_big",
		loading_frame = "deus_shop_square_gradient",
		icon_hover_frame = "frame_outer_glow_04",
		background = {
			texture_id = "shrine_blessing_bg",
			uvs = { {1,0}, {0,1} },
		},
		hover = {
			texture_id = "shrine_blessing_bg_hover",
			uvs = { {1,0}, {0,1} },
		},
		frame = {
			texture_id = "shrine_blessing_frame",
			uvs = { {1,0}, {0,1} },
		},
		price_icon = "deus_icons_coin",
		is_bought = false,
		has_discount = false,
		has_buying_animation_played = false,
		size = size,

		sub_text = "",
		title_text = "",
		rarity_text = "",
		price_text = "0",

		current_value_title_text = Localize("deus_shrine_current_value"),
		current_value_text = "10%",
		max_value_title_text = Localize("deus_shrine_max_value"),
		max_value_text = "20%",
		unlocked_text = Localize("deus_shrine_unlocked"),

		bought_glow_style_ids = {
			"icon_bought_frame",
		},
		set_progression = "%d/%d",
	}
	local style = {

























		icon_bought_frame = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {-39,0,2},
			texture_size = {158,158},
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		loading_frame = {
			masked = masked,
			color = {0,255, 152, 15},
			offset = {-6,0,3},
			texture_size = {92,92},
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		icon_discount_frame = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {0,0,6},
			texture_size = {80,80},
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		icon_hover_frame = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {-24,0,3},
			texture_size = {128,128},
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		icon_background = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {0,0,3},
			texture_size = {80,80},
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		icon = icon,
		icon_disabled = icon_disabled,
		background = {
			masked = masked,
			color = background_color,
			offset = {0,0,0},
			texture_size = size,
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		hover = {
			masked = masked,
			color = {0,255,255,255},
			offset = {0,0,1},
			texture_size = size,
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		frame = {
			masked = masked,
			color = background_color,
			offset = {0,0,2},
			texture_size = size,
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		price_icon = {
			masked = masked,
			color 	= {255, 255, 255, 255},
			offset = {-90,68},
			size = {20, 20},
		},
		price_text = price_text,
		price_text_shadow = price_text_shadow,
		price_text_disabled = price_text_disabled,
		title_text_disabled = title_text_disabled,
		title_text = title_text,
		title_text_shadow = title_text_shadow,
		rarity_text = rarity_text,
		rarity_text_shadow = rarity_text_shadow,
		sub_text_disabled = sub_text_disabled,
		sub_text = sub_text,
		sub_text_shadow = sub_text_shadow,
		current_value_title_text = current_value_title_text,
		current_value_title_text_shadow = current_value_title_text_shadow,
		current_value_text = current_value_text,
		current_value_text_shadow = current_value_text_shadow,
		max_value_title_text = max_value_title_text,
		max_value_title_text_shadow = max_value_title_text_shadow,
		max_value_text = max_value_text,
		max_value_text_shadow = max_value_text_shadow,
		unlocked_text = {
			color = {150, 255, 0, 0},
			word_wrap = true,
			dynamic_font_size = true,
			upper_case = true,
			font_size = 24,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "center",
			horizontal_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			offset = {-130,40,3},
			size = {120, 30},
		},
		set_progression = {
			progression_colors = {
				incomplete = Colors.get_color_table_with_alpha("font_default", 255),
				complete = Colors.get_color_table_with_alpha("lime_green", 255),
			},
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			font_size = 24,
			font_type = "hell_shark",
			horizontal_alignment = "right",
			vertical_alignment = "bottom",
			word_wrap = false,
			upper_case = false,
			size ={size[1]-66,30},
			offset = {0, 18, 5},
		},
	}

	local widget = {}
	local element = {}
	element.passes = passes
	widget.element = element
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_blessing_shop_item(scenegraph_id, size, masked)

	local background_color = { 255, 255, 255, 255 }

	local icon = {
		masked = masked,
		color = {255, 255, 255, 255},
		offset = {-1,-1,4},
		texture_size = {90,90},
		vertical_alignment = "center",
		horizontal_alignment = "right",
	}

	local icon_disabled = table.clone(icon)
	icon_disabled.color = {255, 80, 80, 80}

	
	
	
	local title_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		upper_case = true,
		font_size = 26,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = Colors.get_color_table_with_alpha("font_title", 255),
		offset = {60,size[2] - 58,3},
		size = {size[1] - 160, 40},
	}

	local title_text_disabled = table.clone(title_text)
	title_text_disabled.text_color = {255, 100, 100, 100}

	local title_text_shadow = table.clone(title_text)
	title_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	title_text_shadow.offset = { title_text.offset[1] + 2, title_text.offset[2] - 2, title_text.offset[3] - 1 }

	
	
	
	local sub_text = {
		color = {150, 0, 255, 0},
		word_wrap = true,
		dynamic_font_size_word_wrap = true,
		font_size = 18,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "top",
		horizontal_alignment = "right",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {55,size[2] - 173,3},
		size = {size[1] - 155, 120},
	}

	local sub_text_disabled = table.clone(sub_text)
	sub_text_disabled.text_color = {255, 80, 80, 80}

	local sub_text_shadow = table.clone(sub_text)
	sub_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	sub_text_shadow.offset = { sub_text.offset[1] + 2, sub_text.offset[2] - 2, sub_text.offset[3] - 1 }

	
	
	
	local price_text = {
		color = {150, 255, 0, 0},
		word_wrap = true,
		dynamic_font_size = true,
		font_size = 22,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {size[1] + 12,88,3},
		size = {55, 20},
	}

	local price_text_disabled = table.clone(price_text)
	price_text_disabled.text_color = Colors.get_color_table_with_alpha("red", 255)

	local price_text_shadow = table.clone(price_text)
	price_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	price_text_shadow.offset = { price_text.offset[1] + 2, price_text.offset[2] - 2, price_text.offset[3] - 1 }

	
	
	
	local shared_text = {
		color = {150, 255, 0, 0},
		dynamic_font_size = true,
		upper_case = true,
		font_size = 18,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {price_text.offset[1],price_text.offset[2] - 35,3},
		size = {80, 30},
	}

	local shared_text_shadow = table.clone(shared_text)
	shared_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	shared_text_shadow.offset = { shared_text.offset[1] + 2, shared_text.offset[2] - 2, shared_text.offset[3] - 1 }

	
	
	
	local bought_by_text = {
		color = {150, 255, 0, 0},
		dynamic_font_size = true,
		upper_case = true,
		font_size = 26,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {size[1] + 10,40,3},
		size = {100, 26},
	}

	local bought_by_text_shadow = table.clone(bought_by_text)
	bought_by_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	bought_by_text_shadow.offset = { bought_by_text.offset[1] + 2, bought_by_text.offset[2] - 2, bought_by_text.offset[3] - 1 }

	
	
	
	local player_name_text = {
		color = {150, 255, 0, 0},
		dynamic_font_size = true,
		upper_case = true,
		font_size = 26,
		font_type = masked and "hell_shark_masked" or "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("yellow", 255),
		offset = {size[1] + 10,18,3},
		size = {200, 26},
	}

	local player_name_text_shadow = table.clone(player_name_text)
	player_name_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	player_name_text_shadow.offset = { player_name_text.offset[1] + 2, player_name_text.offset[2] - 2, player_name_text.offset[3] - 1 }

	
	
	
	local portrait_offset = {496,80,9}

	local passes = {


























		{	pass_type = "hotspot",
			 content_id = "button_hotspot",
		},
		{	pass_type = "texture_uv",
			 content_id = "background",
			 style_id = "background",
		},
		{	pass_type = "texture_uv",
			 content_id = "frame",
			 style_id = "frame",
		},
		{	pass_type = "texture_uv",
			 content_id = "frame_glow",
			 style_id = "frame_glow",
		},
		{	pass_type = "texture",
			 texture_id = "icon_bought_frame",
			 style_id = "icon_bought_frame",
		},
		{	pass_type = "texture",
			 texture_id = "loading_frame",
			 style_id = "loading_frame",
			 content_check_function = function ( content )
			 	return not content.is_bought and not content.button_hotspot.disable_button
			 end
		},
		{	pass_type = "texture",
			 texture_id = "icon_hover_frame",
			 style_id = "icon_hover_frame",
		},
		{	pass_type = "texture",
			 texture_id = "icon_background",
			 style_id = "icon_background",
		},
		{	pass_type = "texture",
			 texture_id = "icon",
			 style_id = "icon",
			 content_check_function = function(content)
				 return content.is_bought or not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "texture",
			 texture_id = "icon",
			 style_id = "icon_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "sub_text",
			 style_id = "sub_text_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "sub_text",
			 style_id = "sub_text",
			 content_check_function = function(content)
				 return content.is_bought or not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "text",
			 text_id = "sub_text",
			 style_id = "sub_text_shadow",
		},
		{	pass_type = "text",
			 text_id = "shared_text",
			 style_id = "shared_text",
			 content_check_function = function(content)
				 return not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "shared_text",
			 style_id = "shared_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "title_text",
			 style_id = "title_text_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "title_text",
			 style_id = "title_text",
			 content_check_function = function(content)
				 return content.is_bought or not content.button_hotspot.disable_button
			 end,
		},
		{	pass_type = "text",
			 text_id = "title_text",
			 style_id = "title_text_shadow",
		},
		{	pass_type = "text",
			 text_id = "price_text",
			 style_id = "price_text",
			 content_check_function = function(content)
				 return not content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "price_text",
			 style_id = "price_text_disabled",
			 content_check_function = function(content)
				 return content.button_hotspot.disable_button and not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "price_text",
			 style_id = "price_text_shadow",
			 content_check_function = function(content)
				 return not content.is_bought
			 end,
		},
		{	pass_type = "texture",
			 texture_id = "price_icon",
			 style_id = "price_icon",
			 content_check_function = function(content)
				 return not content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "bought_by_text",
			 style_id = "bought_by_text",
			 content_check_function = function(content)
				 return content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "bought_by_text",
			 style_id = "bought_by_text_shadow",
			 content_check_function = function(content)
				 return content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "player_name_text",
			 style_id = "player_name_text",
			 content_check_function = function(content)
				 return content.is_bought
			 end,
		},
		{	pass_type = "text",
			 text_id = "player_name_text",
			 style_id = "player_name_text_shadow",
			 content_check_function = function(content)
				 return content.is_bought
			 end,
		},
		{
			pass_type = "texture",
			texture_id = "character_portrait",
			style_id = "character_portrait",
			content_check_function = function(content)
				return content.is_bought
			end,
		},
		{	pass_type = "texture_uv",
			 content_id = "hover",
			 style_id = "hover",
		},
	}
	local content = {
		button_hotspot = {},
		icon_background = "button_round_bg",
		icon_bought_frame = "button_round_bought",
		loading_frame = "deus_shop_circular_gradient",
		icon_hover_frame = "button_round_highlight",
		background = {
			uvs = { {0,0}, {1,1} },
			texture_id = "shrine_blessing_bg",
		},
		hover = {
			uvs = { {0,0}, {1,1} },
			texture_id = "shrine_blessing_bg_hover",
		},
		frame = {
			uvs = { {0,0}, {1,1} },
			texture_id = "shrine_blessing_frame",
		},
		frame_glow = {
			uvs = { {1,0}, {0,1} },
			texture_id = "athanor_entry_trait_glow",
		},
		bought_glow_style_ids = {
			"icon_bought_frame",
			"frame_glow",
		},
		price_icon = "deus_icons_coin",
		is_bought = false,
		has_buying_animation_played = false,
		size = size,
		shared_text = Localize("deus_blessing_shared"),
		bought_by_text = Localize("deus_shrine_buyer_title_text"),

		title_text = "",
		sub_text = "",
		price_text = "9001",
		player_name_text = "",
		icon = "blessing_abundance_02",
		character_portrait = "unit_frame_portrait_default",
	}
	local style = {

















		icon_bought_frame = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {50,-3,2},
			texture_size = {190,190},
			vertical_alignment = "center",
			horizontal_alignment = "right",
		},
		loading_frame = {
			masked = masked,
			color = {0,255, 152, 15},
			offset = {9,0,3},
			texture_size = {110,110},
			vertical_alignment = "center",
			horizontal_alignment = "right",
		},
		icon_hover_frame = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {3,0,2},
			texture_size = {98,98},
			vertical_alignment = "center",
			horizontal_alignment = "right",
		},
		icon_background = {
			masked = masked,
			color = {255, 255, 255, 255},
			offset = {-8,0,3},
			texture_size = {75,75},
			vertical_alignment = "center",
			horizontal_alignment = "right",
		},
		icon = icon,
		icon_disabled = icon_disabled,
		background = {
			masked = masked,
			color = background_color,
			offset = {0,0,0},
			texture_size = size,
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		hover = {
			masked = masked,
			color = {0,255,255,255},
			offset = {0,0,1},
			texture_size = size,
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		frame = {
			masked = masked,
			color = background_color,
			offset = {0,0,2},
			texture_size = size,
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		frame_glow = {
			masked = masked,
			color = background_color,
			offset = {22,0,2},
			texture_size = {54, 165},
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		price_icon = {
			masked = masked,
			color 	= {255, 255, 255, 255},
			offset = {size[1] + 10,88,3},
			size = {20, 20},
		},
		price_text = price_text,
		price_text_shadow = price_text_shadow,
		price_text_disabled = price_text_disabled,
		bought_by_text = bought_by_text,
		bought_by_text_shadow = bought_by_text_shadow,
		player_name_text = player_name_text,
		player_name_text_shadow = player_name_text_shadow,
		shared_text = shared_text,
		shared_text_shadow = shared_text_shadow,
		title_text_disabled = title_text_disabled,
		title_text = title_text,
		title_text_shadow = title_text_shadow,
		sub_text_disabled = sub_text_disabled,
		sub_text = sub_text,
		sub_text_shadow = sub_text_shadow,
		character_portrait = {
			size = {86, 108},
			offset = portrait_offset,
			color = {255,255,255,255},
		},
	}

	local widget = {}
	local element = {}
	element.passes = passes
	widget.element = element
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_token_holder(scenegraph_id, size)
	local token_icon_size = 40 
	local vertical_offset = 25
	local horizontal_offset = 45
	return {
		scenegraph_id = scenegraph_id,
		offset = { 10, 0, 20 },
		element = {
			passes = {
				{ pass_type = "texture", texture_id = "token_icon_1", style_id = "token_icon_1",
				  content_check_function = function(content) return content.token_icon_1 end },
				{ pass_type = "texture", texture_id = "token_icon_2", style_id = "token_icon_2",
				  content_check_function = function(content) return content.token_icon_2 end },
				{ pass_type = "texture", texture_id = "token_icon_3", style_id = "token_icon_3",
				  content_check_function = function(content) return content.token_icon_3 end },
				{ pass_type = "texture", texture_id = "token_icon_4", style_id = "token_icon_4",
				  content_check_function = function(content) return content.token_icon_4 end },
			},
		},
		content = {
			
			token_icon_1 = nil,
			token_icon_2 = nil,
			token_icon_3 = nil,
			token_icon_4 = nil,
		},
		style = {
			token_icon_1 = {
				texture_size = { token_icon_size, token_icon_size },
				vertical_alignment = "center",
				horizontal_alignment = "right",
				offset = { 0, vertical_offset, 0 },
			},
			token_icon_2 = {
				texture_size = { token_icon_size, token_icon_size },
				vertical_alignment = "center",
				horizontal_alignment = "right",
				offset = { 0, -vertical_offset, 0 },
			},
			token_icon_3 = {
				texture_size = { token_icon_size, token_icon_size },
				vertical_alignment = "center",
				horizontal_alignment = "right",
				offset = { -horizontal_offset, vertical_offset, 0 },
			},
			token_icon_4 = {
				texture_size = { token_icon_size, token_icon_size },
				vertical_alignment = "center",
				horizontal_alignment = "right",
				offset = { -horizontal_offset, -vertical_offset, 0 },
			},
		},
	}
end

local function create_timer_widget(scenegraph_id)
	return {
		element = {
			passes = {
				{	pass_type = "text",
					 style_id = "text",
					 text_id = "text",
					 retained_mode = false,
					 content_check_function = function(content)
						 return content.text
					 end,
				},
			},
		},
		content = {
			text = nil
		},
		style = {
			text = {
				text_color = Colors.get_color_table_with_alpha("font_default", 255),
				font_type = "hell_shark_header",
				localize = false,
				font_size = 28,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = { 0, 0, 1 },
			},
		},
		scenegraph_id = scenegraph_id,
	}
end

local bottom_glow_back_ember_color = {130, 215, 150, 0 }
local background_color = { 255, 25, 21, 36 }
local background_wheel_color = { 255, 159, 154, 210 }
local bottom_glow_back_smoke_color = {200, 208, 149, 177 }
local bottom_glow_front_smoke_color = {200, 94, 67, 101 }
local bottom_glow_front_2_smoke_color = {200, 172, 101, 159 }

local bottom_glow_back_ember_color = {130, 250, 212, 251 }


local widgets = {
	background_write_mask = UIWidgets.create_simple_texture("shrine_background_write_mask", "screen"),
	background_wheel_01 = UIWidgets.create_simple_rotated_texture("shrine_circle_background_01", 0, {188/2, 188/2}, "background_wheel_01", nil, nil, background_wheel_color),
	background_wheel_02 = UIWidgets.create_simple_rotated_texture("shrine_circle_background_02", 0, {461/2,461/2}, "background_wheel_02", nil, nil, background_wheel_color),
	background_wheel_03 = UIWidgets.create_simple_rotated_texture("shrine_circle_background_03", 0, {1074/2, 1074/2}, "background_wheel_03", nil, nil, background_wheel_color),

	bottom_glow_smoke_1 = UIWidgets.create_simple_uv_texture("forge_overview_bottom_glow_effect_smoke_1", { {0,1}, {1,0} }, "bottom_glow", nil, nil, bottom_glow_back_smoke_color ),
	bottom_glow_smoke_2 = UIWidgets.create_simple_uv_texture("forge_overview_bottom_glow_effect_smoke_2", { {0,1}, {1,0} }, "bottom_glow_short", nil, nil, bottom_glow_front_smoke_color ),
	bottom_glow_smoke_3 = UIWidgets.create_simple_uv_texture("forge_overview_bottom_glow_effect_embers_2", { {0,1}, {1,0} }, "bottom_glow_shortest", nil, nil, bottom_glow_front_2_smoke_color ),

	bottom_glow_embers_1 = UIWidgets.create_simple_uv_texture("forge_overview_bottom_glow_effect_embers_1", { {0,1}, {1,0} }, "bottom_glow", nil, nil, bottom_glow_back_ember_color, 1 ),
	bottom_glow_embers_3 = UIWidgets.create_simple_uv_texture("forge_overview_bottom_glow_effect_embers_3", { {0,1}, {1,0} }, "bottom_glow_short", nil, nil, bottom_glow_back_ember_color, 1 ),

	screen_background = UIWidgets.create_simple_rect("screen", { 255, 0, 0, 0 }),
	window_background = UIWidgets.create_simple_rect("window", background_color),

	
	

	top_options_background = UIWidgets.create_simple_texture("athanor_decoration_headline", "top_options_background"),

	options_background_edge = UIWidgets.create_simple_texture("shrine_sidebar_background", "options_background_edge"),
	options_background = UIWidgets.create_tiled_texture("options_background", "menu_frame_bg_01", { 960, 1080 }, nil, true, {255, 120, 120, 120} ),
	options_background_mask = UIWidgets.create_simple_uv_texture("shrine_sidebar_write_mask", { {0,0}, {1,1} }, "options_background_mask"),

	top_options_background_left = UIWidgets.create_simple_uv_texture("athanor_decoration_headline", {{1 - 225/576,0}, {0,1}}, "top_options_background_left", nil, nil, nil, nil, nil, scenegraph_definition.top_options_background_left.size),
	

	options_background_edge_left = UIWidgets.create_simple_uv_texture("shrine_sidebar_background", { {1,0}, {0,1} }, "options_background_edge_left"),
	options_background_left = UIWidgets.create_tiled_texture("options_background_left", "menu_frame_bg_01_mask2", { 960, 1080 }, nil, true, {255, 128, 128, 128} ),
	options_background_mask_left = UIWidgets.create_simple_uv_texture("shrine_sidebar_write_mask2", { {1,0}, {0.35,1} }, "options_background_mask_left"),
	power_up_mask = UIWidgets.create_simple_texture("mask_rect", "own_power_up_window"),

	options_background_bottom = UIWidgets.create_simple_uv_texture("athanor_decoration_headline", { {0, 1}, {1, 0} }, "bottom_options_background"),
	

	bottom_text = UIWidgets.create_simple_text( nil, "bottom_text", nil, nil, bottom_text_style, nil, nil, true),
	ready_button = UIWidgets.create_default_button("ready_button", scenegraph_definition.ready_button.size, nil, nil, nil, 26, nil, "button_detail_02", nil, nil),
	ready_button_tokens = create_token_holder("ready_button", scenegraph_definition.ready_button.size),

	coins_icon = UIWidgets.create_simple_texture("deus_icons_coin", "coins_icon"),
	coins_text = UIWidgets.create_simple_text( "0", "coins_text", nil, nil, coins_text_style),

	boons_text = UIWidgets.create_simple_text( "menu_weave_forge_options_sub_title_properties_utility", "boons_text", nil, nil, boons_text_style),

	screen_overlay = UIWidgets.create_simple_rect("blessing_root", {0,255,10,10}),
	hold_to_buy_text = UIWidgets.create_simple_text( "hold_to_buy", "hold_to_buy_text", nil, nil, hold_text_style),

	power_up_description = UIWidgets.create_power_up("power_up_description_root", scenegraph_definition.power_up_description_root.size, true, ALLOW_BOON_REMOVAL),

	blocker = UIWidgets.create_simple_rect("blocker", {255, 0, 0, 0}),

	portrait_input_helper_text = UIWidgets.create_simple_text("menu_description_show_team", "input_helper_text", nil, nil, input_help_text_style),
	boon_input_helper_text = UIWidgets.create_simple_text("menu_description_show_boons", "input_helper_text", nil, nil, input_help_text_style),
}

local top_widgets = {
	console_cursor = UIWidgets.create_console_cursor("console_cursor"),

	title_background = create_frame("title_background", 80),

	shrine_title_text = UIWidgets.create_simple_text("deus_shrine", "shrine_title_text", nil, nil, shrine_title_text_style),
	shrine_sub_title_text = UIWidgets.create_simple_text("deus_shrine_description", "shrine_sub_title_text", nil, nil, shrine_sub_title_text_style),

	timer_text = create_timer_widget("timer_text"),
}

local player_widgets = {}

local player_widget_size = {0, 0}
local spacing_x = 300
local player_widget_initial_offset = {200, 80}
local player_texts_offset = {70, 80}
local player_amount = 4

local portraits_pos = { 0, -55, 1 }
local texts_pos = { 50, 20, 0 }

for i = 1, player_amount do
	local num_player_widgets = i - 1
	local position = {
		player_widget_initial_offset[1] + ((spacing_x + player_widget_size[1]) * num_player_widgets),
		player_widget_initial_offset[2],
		1,
	}

	local portrait_scenegraph_id = "player_portrait_" .. i
	scenegraph_definition[portrait_scenegraph_id] = {
		parent = "player_"..i,
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 0, 0 },
		position = portraits_pos
	}

	local portrait_widget = UIWidgets.create_deus_player_status_portrait(portrait_scenegraph_id, nil, "")
	player_widgets[portrait_scenegraph_id] = portrait_widget

	local text_scenegraph_id = "player_texts_" .. i
	scenegraph_definition[text_scenegraph_id] = {
		parent = "player_"..i,
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 0, 0 },
		position = texts_pos,
	}

	local text_widget = create_player_texts(text_scenegraph_id)
	player_widgets[text_scenegraph_id] = text_widget
end


local function create_blessing_portraits_frame(scenegraph_id, frame_settings_name, level_text, retained_mode, offset)
	local retained_mode = retained_mode
	local scenegraph_id = scenegraph_id
	local widget = {element = {passes = {}}, content = {}, style = {}}
	frame_settings_name = frame_settings_name
	local frame_settings = UIPlayerPortraitFrameSettings[frame_settings_name]

	local default_color = {255,255,255,255}
	local default_offset = offset or {0,0,0}

	widget.content.frame_settings_name = frame_settings_name
	widget.content.is_bought = false

	for index, data in ipairs(frame_settings) do
		local name = "texture_" .. index
		local texture_name = data.texture or "icons_placeholder"

		local size
		if UIAtlasHelper.has_atlas_settings_by_texture_name(texture_name) then
			local texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(texture_name)
			size = texture_settings.size
		else
			size = data.size
		end

		size = size and table.clone(size) or {0,0}
		local offset = {}
		if data.offset then
			offset = table.clone(data.offset)
			offset[1] = default_offset[1] + (-(size[1]/2) + offset[1])
			offset[2] = ((default_offset[2]+60)) + (offset[2])
			offset[3] = data.layer or 0
		else
			offset = table.clone(default_offset)
			offset[1] = -(size[1]/2) + offset[1]
			offset[2] = offset[2]
			offset[3] = data.layer or 0
		end

		widget.element.passes[#widget.element.passes + 1] = {
			pass_type = "texture",
			texture_id = name,
			style_id = name,
			retained_mode = retained_mode,
			content_check_function = function(content)
				return content.is_bought
			end,
		}

		widget.content[name] = texture_name
		widget.style[name] = {
			color = data.color or default_color,
			offset = offset,
			size = size,
		}
	end

	local portrait_size = {86, 108}
	portrait_size[1] = portrait_size[1]
	portrait_size[2] = portrait_size[2]

	local level_offset = {
		default_offset[1] -15,
		default_offset[2],
		default_offset[3] + 1,
	}

	local level_name = "level"
	widget.element.passes[#widget.element.passes + 1] = {
		pass_type = "text",
		text_id = level_name,
		style_id = level_name,
		retained_mode = retained_mode,
		content_check_function = function(content)
			return content.is_bought
		end,
	}

	widget.content[level_name] = level_text
	widget.style[level_name] = {
		font_size = 12,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("white", 255),
		offset = level_offset,
		size = {30,20},
	}
	widget.scenegraph_id = scenegraph_id
	return widget
end


local animations_definitions = {
	flash_icon = {
		{
			name = "flash_icon",
			start_progress = 0.0,
			end_progress = 1.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				widgets.content.has_buying_animation_played = true
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local style = widgets.style
				local flash_value = 60*math.sin(10*Managers.time:time("ui"))
				style.icon.color[2] = 152 - flash_value
				style.icon.color[3] = 152 - flash_value
				style.icon.color[4] = 152 - flash_value
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local style = widgets.style
				style.icon.color[2] = 255		
				style.icon.color[3] = 255	
				style.icon.color[4] = 255
			end,
		},
	},
	switch_to_portraits = {
		{
			name = "animate_out",
			start_progress = 0.0,
			end_progress = 0.2,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				params.options_background_mask_left_start_pos = params.options_background_mask_left_start_pos or ui_scenegraph.options_background_mask_left.local_position[1]
				params.options_background_left_start_pos = params.options_background_left_start_pos or ui_scenegraph.options_background_left.local_position[1]

				ui_scenegraph.options_background_mask_left.local_position[1] = math.lerp(ui_scenegraph.options_background_mask_left.local_position[1], scenegraph_definition.options_background_mask_left.position[1] - 400, anim_progress)
				ui_scenegraph.options_background_left.local_position[1] = math.lerp(ui_scenegraph.options_background_left.local_position[1], scenegraph_definition.options_background_left.position[1] - 400, anim_progress)
				ui_scenegraph.own_power_up_anchor.local_position[1] = math.lerp(ui_scenegraph.own_power_up_anchor.local_position[1], scenegraph_definition.own_power_up_anchor.position[1] - 400, anim_progress)
				ui_scenegraph.scrollbar_anchor.local_position[1] = math.lerp(ui_scenegraph.scrollbar_anchor.local_position[1], scenegraph_definition.scrollbar_anchor.position[1] - 400, anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.options_background_mask_left_start_pos = nil
				params.options_background_left_start_pos = nil
			end,
		},
		{
			name = "animate_in",
			start_progress = 0.1,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				for i=2, 4 do
					local entry = "player_" .. i
					ui_scenegraph[entry].local_position[1] = math.lerp(ui_scenegraph[entry].local_position[1], scenegraph_definition[entry].position[1] + 400, anim_progress)
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				
			end,
		},
	},
	switch_to_boons = {
		{
			name = "animate_out",
			start_progress = 0.0,
			end_progress = 0.2,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				for i=2, 4 do
					local entry = "player_" .. i
					ui_scenegraph[entry].local_position[1] = math.lerp(ui_scenegraph[entry].local_position[1], scenegraph_definition[entry].position[1], anim_progress)
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
		{
			name = "animate_in",
			start_progress = 0.1,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				ui_scenegraph.options_background_mask_left.local_position[1] = math.lerp(ui_scenegraph.options_background_mask_left.local_position[1], scenegraph_definition.options_background_mask_left.position[1], anim_progress)
				ui_scenegraph.options_background_left.local_position[1] = math.lerp(ui_scenegraph.options_background_left.local_position[1], scenegraph_definition.options_background_left.position[1], anim_progress)
				ui_scenegraph.own_power_up_anchor.local_position[1] = math.lerp(ui_scenegraph.own_power_up_anchor.local_position[1], scenegraph_definition.own_power_up_anchor.position[1], anim_progress)
				ui_scenegraph.scrollbar_anchor.local_position[1] = math.lerp(ui_scenegraph.scrollbar_anchor.local_position[1], scenegraph_definition.scrollbar_anchor.position[1], anim_progress)				
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				
			end,
		},
	},
}

local interaction_data = {
	purchase_duration = 0.4,
	done_time = nil,
	progress = 0,
	interaction_started = false,
	interaction_ongoing = false,
	interaction_successful = false,
}

local purchase_interaction ={
	start = function (interaction_data, t)
		interaction_data.done_time = t + interaction_data.purchase_duration
		interaction_data.interaction_started = true 	
		interaction_data.interaction_successful = false
	end,
	update =function (interaction_data, t)
		local time_left = math.max(interaction_data.done_time - t, 0)
		local progress = 1 - math.min((time_left/ interaction_data.purchase_duration), 1)
		interaction_data.progress = progress
		if interaction_data.interaction_started and interaction_data.done_time and interaction_data.interaction_ongoing then 
			if time_left <= 0 then
				interaction_data.interaction_successful = true
				return true
			end
		end
		return false
	end,
	successful = function ( interaction_data )
		if interaction_data.interaction_successful then
			interaction_data.done_time = nil
			interaction_data.interaction_started = false
			interaction_data.interaction_ongoing = false
		end
	end, 
	abort = function ( interaction_data )
		interaction_data.done_time = nil
		interaction_data.interaction_started = false
		interaction_data.interaction_ongoing = false
	end,
}

local round_power_up_widget_data = {
	width = power_up_widget_size[1],
	icon_size = {35, 35},
	icon_offset = {15.5, 14, 1},
	background_icon = "button_frame_01",
	background_icon_size = {65, 65},
	background_icon_offset = {0,0,-1},
}

local rectangular_power_up_widget_data = {
	width = power_up_widget_size[1],
	icon_size = {58, 58},
	icon_offset = {5, 5, 0},
	background_icon = "button_frame_01",
	background_icon_size = {65, 65},
	background_icon_offset = {0,0,1},
}

return { 
	scenegraph_definition = scenegraph_definition,
	widgets = widgets,
	top_widgets = top_widgets,
	player_widgets = player_widgets,
	create_blessing_portraits_frame = create_blessing_portraits_frame,
	create_power_up_shop_item = create_power_up_shop_item,
	create_blessing_shop_item = create_blessing_shop_item,
	discount_text_color = Colors.get_color_table_with_alpha("yellow", 255),
	single_price_offset = { 0, -22 }, 
	interaction_data = interaction_data,
	purchase_interaction = purchase_interaction,
	animations_definitions = animations_definitions,
	max_power_up_amount = max_power_up_amount,
	round_power_up_widget_data = round_power_up_widget_data,
	rectangular_power_up_widget_data = rectangular_power_up_widget_data,
	power_up_widget_size = power_up_widget_size,
	power_up_widget_spacing = power_up_widget_spacing,
	allow_boon_removal = ALLOW_BOON_REMOVAL,
}