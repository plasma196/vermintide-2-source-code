local_require("scripts/ui/ui_widgets")

local MAXIMUM_TIP_WIDTH = 1400
local ICON_SIZE = { 26, 26 }

local scenegraph_definition = {
	root = {
		position = { 0, 0, 1 },
		size = { 1920, 1080 },
		is_root = true,
	},
	dead_space_filler = {
		position = {0, 0, 0},
		size = {1920, 1080},
		scale = "fit",
	},
	press_to_continue = {
		parent = "dead_space_filler",
		position = { -100, 150, 500 },
		horizontal_alignment = "right",
		vertical_alignment = "bottom"
	},
	weave_loading_icon = {
		parent = "dead_space_filler",
		position = { -90, 114, 99 },
		size = {114, 114},
		horizontal_alignment = "right",
		vertical_alignment = "bottom"
	},
	menu_root = {
		parent = "root",
		size = {1920, 1080},
		position = {0,0,0},
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	background_image = {
		scale = "aspect_ratio",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 2 },
	},
	tip_title = {
		parent = "background_image",
		size = { 260, 35 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 120, 10 },
	},
	tip_text_prefix = {
		parent = "background_image",
		size = { MAXIMUM_TIP_WIDTH, 85 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 35, 10 },
	},
	gamepad_input_icon = {
		parent = "background_image",
		size = ICON_SIZE,
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 65, 11 },
	},
	second_gamepad_input_icon = {
		parent = "background_image",
		size = ICON_SIZE,
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 65, 11 },
	},
	tip_text_suffix = {
		parent = "background_image",
		size = { MAXIMUM_TIP_WIDTH, 85 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 35, 10 },
	},
	
	second_row_tip_text_prefix = {
		parent = "background_image",
		size = { MAXIMUM_TIP_WIDTH, 85 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 6, 10 },
	},
	second_row_gamepad_input_icon = {
		parent = "background_image",
		size = ICON_SIZE,
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 36, 11 },
	},
	second_row_second_gamepad_input_icon = {
		parent = "background_image",
		size = ICON_SIZE,
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 36, 11 },
	},
	second_row_tip_text_suffix = {
		parent = "background_image",
		size = { MAXIMUM_TIP_WIDTH, 85 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 6, 10 },
	},
	
	news_ticker_text = {
		parent = "background_image",
		size = { 1920, 20 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 1960, -10, 10 },
	},
	news_ticker_mask = {
		parent = "background_image",
		size = { 1920, 40 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 6, 0, 11 },
	},
	
	act_name = {
		parent = "background_image",
		size = { 320, 60 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		position = { 280, -71, 4 },
	},
	act_name_bg = {
		parent = "act_name",
		size = { 520, 60 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, -1 },
	},
	level_name = {
		parent = "background_image",
		size = { 520, 60 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, -20, 4 },
	},
	level_name_bg = {
		parent = "level_name",
		size = { 320, 60 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, -1 },
	},
	game_difficulty = {
		parent = "background_image",
		size = { 320, 60 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
		position = { -280, -71, 4 },
	},
	game_difficulty_bg = {
		parent = "game_difficulty",
		size = { 320, 60 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, -1 },
	},
}

local dead_space_filler = {
	element = {
		passes = {
			{	pass_type = "rect",
				style_id = "rect",
			},
		},
	},
	content = {},
	style = {
		rect = {
			color = {255, 0, 0, 0},
		},
	},
	scenegraph_id = "dead_space_filler",
}

local press_to_continue_widget = {
	element = {
		passes = {
			{	pass_type = "text",
				text_id = "text",
				style_id = "text",
				content_check_function = function(content, style)
					style.text_color[1] = 192 + math.sin(Managers.time:time("ui") * 4) * 64

					return true
				end,
			},
		},
	},
	content = {
		text = IS_WINDOWS and "press_any_key_to_continue" or "press_any_button_to_continue",
		color = Colors.get_color_table_with_alpha("white", 255),
	},
	style = {
		text = text_style or {
			localize = true,
			font_size = 28,
			word_wrap = false,
			horizontal_alignment = "right",
			vertical_alignment = "bottom",
			font_type = optional_font_style or "hell_shark",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			offset = {-200,0,20},
		},
	},
	offset = {0,0,0},
	scenegraph_id = "press_to_continue",
}

local background_image = {
	element = {
		passes = {
			{	pass_type = "rect",
				style_id = "bg_rect",
			},
			{	pass_type = "texture",
				texture_id = "bg_texture",
				
			},
			{	pass_type = "texture",
				texture_id = "fade_texture",
				style_id = "fade_texture",
				content_check_function = function(content)
					return content.is_weave
				end
			},
			{	pass_type = "text",
				text_id = "location_header",
				style_id = "location_header",
				content_check_function = function(content)
					return content.is_weave
				end
			},
			{	pass_type = "text",
				text_id = "location_name",
				style_id = "location_name",
				content_check_function = function(content)
					return content.is_weave
				end
			},
			{	pass_type = "text",
				text_id = "location_name",
				style_id = "location_name_shadow",
				content_check_function = function(content)
					return content.is_weave
				end
			},
			{	pass_type = "text",
				text_id = "mutator_name",
				style_id = "mutator_name",
				content_check_function = function(content)
					return content.is_weave
				end
			},
			{	pass_type = "text",
				text_id = "mutator_description",
				style_id = "mutator_description",
				content_check_function = function(content)
					return content.is_weave
				end
			},
			{	pass_type = "texture",
				style_id = "objective_icon",
				texture_id = "objective_icon",
				content_check_function = function(content)
					return content.is_weave and not content.is_arena
				end
			},
			{	pass_type = "text",
				text_id = "objective_text",
				style_id = "objective_text",
				content_check_function = function(content)
					return content.is_weave and not content.is_arena
				end
			},
		},
	},
	content = {
		bg_texture = "to_be_set",
		fade_texture = "loading_screen_fade",
		objective_text = " ",
		objective_icon = "loading_objective_icon",
		location_header = "loading_view_location",
		location_name = "",
		mutator_name = "",
		mutator_description = "",
		is_weave = false,
	},
	style = {
		bg_rect = {
			scenegraph_id = "root",
			color = {255, 0, 0, 0},
			offset = {0,0,-1},
		},
		fade_texture = {
			color = {255, 0, 0, 0}, 
			offset = {0,0,5},
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			texture_size = {1920, 599},
		},
		location_header = {
			text_color = { 255, 125, 125, 125 },
			font_type = "hell_shark_header",
			font_size = 24,
			upper_case = true,
			localize = true,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			offset = { 130, 450 - 5,  6},
		},
		location_name = {
			text_color = { 255, 215, 215, 215},
			font_type = "hell_shark_header",
			font_size = 58,
			upper_case = true,
			localize = true,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			offset = { 130, 410-20 - 10,  6},
		},
		location_name_shadow = {
			text_color = { 255, 0, 0, 0},
			font_type = "hell_shark_header",
			font_size = 58,
			upper_case = true,
			localize = true,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			offset = { 130, 410-20 - 10-2,  5},
		},
		mutator_name = {
			text_color = { 255, 215, 215, 215},
			font_type = "hell_shark_header",
			font_size = 32,
			upper_case = false,
			localize = true,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			offset = { 130, 320 - 10,  6},
		},
		mutator_description = {
			text_color = { 255, 215, 215, 215},
			font_type = "hell_shark_header",
			font_size = 24,
			upper_case = false,
			localize = true,
			word_wrap = true,
			size = { 680, 0},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			offset = { 130, 320 - 10,  6},
		},
		objective_icon = {
			color = {255, 255, 255, 255}, 
			offset = {130,320 - 40 + 4,10},
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {30, 30},
		},
		objective_text = {
			text_color = { 255, 215, 215, 215},
			font_type = "hell_shark_header",
			font_size = 24,
			upper_case = false,
			localize = true,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			offset = { 170, 320 - 40,  6},
		},
	},
	scenegraph_id = "background_image",
}

local news_ticker_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 24,
	word_wrap = true,
	font_type = "hell_shark_masked",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("cheeseburger", 255),
	offset = {0,0,2},
}

local definitions = {
	scenegraph_definition = scenegraph_definition,
	dead_space_filler = dead_space_filler,
	background_image = background_image,
	logo_image = logo_image,
	press_to_continue_widget = press_to_continue_widget,

	act_name_widget = UIWidgets.create_simple_text("", "act_name", nil, nil, {
		font_size = 36,
		font_type = "hell_shark_header",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("loading_screen_stone", 255),
		offset = {0,0,2},
	} ),
	act_name_bg_widget = UIWidgets.create_simple_text("", "act_name_bg", nil, nil, {
		font_size = 36,
		font_type = "hell_shark_header",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("silver", 127),
		offset = {1,-1,-1},
	} ),
	level_name_widget = UIWidgets.create_simple_text("", "level_name", nil, nil, {
		font_size = 44,
		font_type = "hell_shark_header",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("font_title", 255),
		
		offset = {0,0,2},
	} ),
	level_name_bg_widget = UIWidgets.create_simple_text("", "level_name_bg", nil, nil, {
		font_size = 44,
		font_type = "hell_shark_header",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("silver", 127),
		offset = {1,-1,-1},
	} ),
	game_difficulty_widget = UIWidgets.create_simple_text("", "game_difficulty", nil, nil, {
		font_size = 36,
		font_type = "hell_shark_header",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("loading_screen_stone", 255),
		offset = {0,0,2},
	} ),
	game_difficulty_bg_widget = UIWidgets.create_simple_text("", "game_difficulty_bg", nil, nil, {
		font_size = 36,
		font_type = "hell_shark_header",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		text_color = Colors.get_color_table_with_alpha("silver", 127),
		offset = {1,-1,-1},
	} ),
	
	tip_title_widget = UIWidgets.create_simple_text("loading_screen_tip_title", "tip_title", 32, Colors.get_color_table_with_alpha("font_default", 255) ),
	tip_text_prefix_widget = UIWidgets.create_simple_text("", "tip_text_prefix", nil, nil, {
		font_size = 22,
		word_wrap = false,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
		offset = {0,0,2},
	} ),
	
	gamepad_input_icon = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture_id",
					content_check_function = function(content)
						return content.texture_id
					end,
				},
			},
		},
		content = {
			texture_id = nil,
		},
		style = {
			texture_id = {
				offset = { 0, 0, 1 },
			},
		},
		scenegraph_id = "gamepad_input_icon"
	},

	second_gamepad_input_icon = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture_id",
					content_check_function = function(content)
						return content.texture_id
					end,
				},
			},
		},
		content = {
			texture_id = nil,
		},
		style = {
			texture_id = {
				offset = { 0, 0, 1 },
			},
		},
		scenegraph_id = "second_gamepad_input_icon"
	},
	
	tip_text_suffix_widget = UIWidgets.create_simple_text("", "tip_text_suffix", nil, nil, {
		font_size = 22,
		word_wrap = false,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
		offset = {0,0,2},
	} ),	
	
	second_row_tip_text_prefix_widget = UIWidgets.create_simple_text("", "second_row_tip_text_prefix", nil, nil, {
		font_size = 22,
		word_wrap = false,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color 	= Colors.get_color_table_with_alpha("cheeseburger", 255),
		offset = {0,0,2},
	} ),
	
	second_row_gamepad_input_icon = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture_id",
					content_check_function = function(content)
						return content.texture_id
					end,
				},
			},
		},
		content = {
			texture_id = nil,
		},
		style = {
			texture_id = {
				offset = { 0, 0, 1 },
			},
		},
		scenegraph_id = "second_row_gamepad_input_icon"
	},

	second_row_second_gamepad_input_icon = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture_id",
					content_check_function = function(content)
						return content.texture_id
					end,
				},
			},
		},
		content = {
			texture_id = nil,
		},
		style = {
			texture_id = {
				offset = { 0, 0, 1 },
			},
		},
		scenegraph_id = "second_row_second_gamepad_input_icon"
	},
	
	second_row_tip_text_suffix_widget = UIWidgets.create_simple_text("", "second_row_tip_text_suffix", nil, nil, {
		font_size = 22,
		word_wrap = false,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color 	= Colors.get_color_table_with_alpha("cheeseburger", 255),
		offset = {0,0,2},
	} ),
	
	
	
	
	news_ticker_text_widget = UIWidgets.create_simple_text("", "news_ticker_text", nil, nil, news_ticker_text_style),
	news_ticker_mask_widget = UIWidgets.create_simple_texture("mask_rect", "news_ticker_mask"),

	weave_loading_icon = UIWidgets.create_simple_texture("wom_loading", "weave_loading_icon"),
	
	MAXIMUM_TIP_WIDTH = MAXIMUM_TIP_WIDTH,
	ICON_SIZE = ICON_SIZE,
}

return definitions
