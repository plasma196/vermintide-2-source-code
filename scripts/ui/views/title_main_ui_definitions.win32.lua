local scenegraph_definition = {
	root = {
		size = { 1920, 1080 },
		position = { 0, 0, 0 },
		is_root = true,
	},
	dead_space_filler = { 
		scale = "fit", 
		size = { 1920, 1080 },
		position = { 0, 0, 0 }
	},
	screen = { 
		scale = "fit", 
		size = { 1920, 1080 },
		position = { 0, 0, 0 }
	},
	info_icon = {
		parent = "screen",
		horizontal_alignment = "left",
		vertical_alignment = "top",
		position = { 100, -350, 30},
		size = {87, 87},
	},
	info_icon_text = {
		parent = "info_icon",
		horizontal_alignment = "left",
		vertical_alignment = "top",
		position = { 95, -15, 0},
		size = {400, 100},
	},
	background = {
		parent = "root",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 0 },
	},
	engage_prompt = {
		parent = "background",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 10}
	},
	sidebar = { 
		parent = "background", 
		horizontal_alignment = "left",
		size = { 544, 1080 },
		position = {-544 - 256, 0, 2 }
	},
	sidebar_fade_bg = { 
		parent = "sidebar", 
		horizontal_alignment = "right",
		size = { 256, 1080 },
		position = { 256, 0, 0 }
	},
	sidebar_mask = { 
		parent = "sidebar", 
		horizontal_alignment = "left",
		size = { 1920, 1080 }, 
		position = { 0, 1080, 3 }
	},
	info_slate = {
		parent = "background",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		size = { 1920, 50 },
		position = {-1920 * 0.5 + 340, 200, 100}
	},
	game_type_tag = {
		parent = "info_slate",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		size = { 1920, 50 },
		position = {0, -50, 0}
	},
	game_type_description = {
		parent = "game_type_tag",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 1920, 1080 },
		position = {0, -40, 0}
	},
	information_text = { 
		parent = "background",
		vertical_alignment = "center",
		horizontal_alignment = "center",
		size = { 600, 62 },
		position = { 0, -375, 2 },
	},
	splash_video = {
		parent = "background",
		size = { 1920, 1080 },
		position = { 0, 0, 700 },
	},
	start_screen_video = {
		parent = "background",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 1 },
	},
	start_screen_video_fade = {
		parent = "background",
		size = { 1920, 1080 },
		position = { 0, 0, 2 },
	},
	logo = {
		parent = "background",
		size = { 1240 * 0.55, 698 * 0.55 },
		position = { 0, 20, 5 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	sub_logo = {
		parent = "logo",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	}, 
	legal_text = {
		parent = "background",
		size = { 1400, 300 },
		position = { 0, 10, 2 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	},
	game_type_text = {
		parent = "change_profile_input_icon",
		size = { 1200, 50 },
		position = { 0, 60, 2 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	user_gamertag = {
		parent = "change_profile_input_icon",
		size = { 1200, 50 },
		position = { 0, 35, 2 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	change_profile_input_icon = {
		parent = "background",
		size = { 26, 26 },
		position = { 35, 15, 30 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	change_profile_input_text = {
		parent = "change_profile_input_icon",
		size = { 1200, 1 },
		position = { 30, -5, 2 },
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	update_offline_data_input_icon = {
		parent = "background",
		size = { 26, 26 },
		position = { 250, 15, 30 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	update_offline_data_input_text = {
		parent = "update_offline_data_input_icon",
		size = { 1200, 1 },
		position = { 30, -5, 2 },
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	playgo_status = {
		parent = "background",
		size = { 1200, 50 },
		position = { 35, -5, 30 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	menu_anchor_point = {
		parent = "background",
		size = {0,0},
		position = { 340,-100,4 },
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	frame_top = {
		parent = "menu_anchor_point",
		size = {960,96},
		position = { 0,0,7 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	},
	frame_bottom = {
		parent = "menu_anchor_point",
		size = {960,85},
		position = { 0,-3,6 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
	},
	frame_background = {
		parent = "frame_bottom",
		size = {660,0},
		position = { 0,83,-1 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	},
	frame_circle_glow = {
		parent = "frame_bottom",
		size = {205,184},
		position = { 4,-7,15 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	},
	frame_line_glow = {
		parent = "frame_circle_glow",
		size = {730,26},
		position = { -4,-2,1 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	input_icon = {
		parent = "frame_circle_glow",
		size = {50,50},
		position = { -4, -2, -10 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	lock_center = {
		parent = "input_icon",
		size = {50,50},
		position = { 0, 1, -1 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	lock_middle_top = {
		parent = "frame_top",
		size = {50,50},
		position = { 0, -29, 2 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	},
	lock_middle_bottom = {
		parent = "input_icon",
		size = {50,50},
		position = { 0, 1, -2 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	lock_outer_top = {
		parent = "frame_top",
		size = {50,50},
		position = { 0, -29, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "bottom", 
	},
	lock_outer_bottom = {
		parent = "input_icon",
		size = {50,50},
		position = { 0, 1, -3 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	selection_anchor = {
		parent = "menu_anchor_point",
		position = {0, 0, 10},
		size = {0,60},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	selection_glow_left = {
		parent = "selection_anchor",
		position = {-98, 0, 10},
		size = {98,60},
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	selection_glow_right = {
		parent = "selection_anchor",
		position = {98, 0, 10},
		size = {98,60},
		horizontal_alignment = "right",
		vertical_alignment = "center",
	},
	online_button = {
		parent = "menu_anchor_point",
		position = {0, -100, 10},
		size = {300,60},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	offline_button = {
		parent = "menu_anchor_point",
		position = {0, -100 - 50 * 1, 10},
		size = {300,60},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_1 = {
		parent = "menu_anchor_point",
		position = {0, 90, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_2 = {
		parent = "menu_anchor_point",
		position = {0, 90 - 50*1, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_3 = {
		parent = "menu_anchor_point",
		position = {0, 90 - 50*2, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_4 = {
		parent = "menu_anchor_point",
		position = {0, 90 - 50*3, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_5 = {
		parent = "menu_anchor_point",
		position = {0, 90 - 50*4, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_6 = {
		parent = "menu_anchor_point",
		position = {0, 90 - 50*5, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	menu_option_7 = {
		parent = "menu_anchor_point",
		position = {0, 90 - 50*6, 10},
		size = {300,50},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	ai_benchmark = {
		parent = "menu_anchor_point",
		position = {0, -60 *4, 10},
		size = {1000,60},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	ai_benchmark_cycle = {
		parent = "menu_anchor_point",
		position = {0, -60 *5, 10},
		size = {1000,60},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	whitebox_combat = {
		parent = "menu_anchor_point",
		position = {0, -60 *6, 10},
		size = {1000,60},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	support_info = {
		parent = "background",
		size = { 1200, 50 },
		position = { 0, -20, 30 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
	},
}

local info_slate_text_style = {
	localize = true,
	font_size = 22,
	word_wrap = false,
	upper_case = false,
	font_type = "hell_shark_header",
	horizontal_alignment = "center",
	vertical_alignment = "center",
	text_color 	= {255,0,0,0},
	offset = {0,-1,2},
}

local game_type_tag_text_style = {
	localize = true,
	font_size = 32,
	word_wrap = false,
	upper_case = false,
	font_type = "hell_shark_header",
	horizontal_alignment = "center",
	vertical_alignment = "top",
	text_color 	= {255,255,255,255},
	offset = {0,0,2},
}

local game_type_description_text_style = {
	localize = true,
	font_size = 18,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark_header",
	horizontal_alignment = "center",
	vertical_alignment = "top",
	text_color 	= {255, 128, 128, 128},
	offset = {0,0,2},
	area_size = { 600, 300},
}

local function create_engage_prompt(ui_renderer)
	local font_type = "hell_shark"
	local font_size = 52
	local button_size = { 50, 50 }
	local press_str = Localize("interaction_prefix_press")
	local to_start_str = Localize("to_start_game")
	local spacing = 10
	local button_alignment = 7.5

	local font, scaled_font_size = UIFontByResolution({ font_type = font_type, font_size = font_size })
	local press_text_width = UIRenderer.text_size(ui_renderer, press_str, font[1], scaled_font_size)
	local to_start_width = UIRenderer.text_size(ui_renderer, to_start_str, font[1], scaled_font_size) 
	local total_size = press_text_width + spacing + button_size[1] + spacing + to_start_width + button_alignment

	local press_offset_x = (-total_size * 0.5) + press_text_width * 0.5
	local button_offset = (-total_size * 0.5) + button_size[1] * 0.5 + press_text_width + spacing + button_alignment
	local to_start_offset = button_offset + button_size[1] * 0.5 + spacing + to_start_width * 0.5

	return  {
		element = {
			passes = {
				{ 	pass_type = "text",
					text_id = "press_to_start",
					style_id = "press_to_start",
					content_change_function = function(content, style)
						local t = Managers.time:time("main")
						local alpha = 192 + math.sin(t * 5) * 63
						style.text_color[2] =  alpha
						style.text_color[3] =  alpha
						style.text_color[4] =  alpha
					end,
					content_check_function = function(content, style)
						return not Managers.input:is_device_active("gamepad")
					end,
				},
				{ 	pass_type = "text",
					text_id = "press_str",
					style_id = "press",
					content_change_function = function(content, style)
						local t = Managers.time:time("main")
						local alpha = 192 + math.sin(t * 5) * 63
						style.text_color[2] =  alpha
						style.text_color[3] =  alpha
						style.text_color[4] =  alpha
					end,
					content_check_function = function(content, style)
						return Managers.input:is_device_active("gamepad")
					end,
				},
				{ 	pass_type = "text",
					text_id = "to_start_str",
					style_id = "to_start",
					content_change_function = function(content, style)
						local t = Managers.time:time("main")
						local alpha = 192 + math.sin(t * 5) * 63
						style.text_color[2] =  alpha
						style.text_color[3] =  alpha
						style.text_color[4] =  alpha
					end,
					content_check_function = function(content, style)
						return Managers.input:is_device_active("gamepad")
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "button_id",
					style_id = "button",
					content_change_function = function(content, style)
						local t = Managers.time:time("main")
						local alpha = 192 + math.sin(t * 5) * 63
						style.color[2] =  alpha
						style.color[3] =  alpha
						style.color[4] =  alpha
					end,
					content_check_function = function(content, style)
						return Managers.input:is_device_active("gamepad")
					end,
				},
			},
		},
		content = {
			press_to_start = "press_any_button_to_continue",
			press_str = press_str,
			button_id = IS_PS4 and "ps4_button_icon_cross_large" or "xbone_button_icon_a_large",
			to_start_str = to_start_str,
		},
		style = {
			press_to_start = {
				localize = true,
				font_size = font_size,
				word_wrap = false,
				font_type = font_type,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= { 255,255,255,255 },
				offset = {0,0,0},
			},
			press = {
				localize = false,
				font_size = font_size,
				word_wrap = false,
				font_type = font_type,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= { 255,255,255,255 },
				offset = {press_offset_x,0,0},
			},
			to_start = {
				localize = false,
				font_size = font_size,
				word_wrap = false,
				font_type = font_type,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= { 255,255,255,255 },
				offset = {to_start_offset,0,0},
			},
			button = {
				texture_size = button_size,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = { 255,255,255,255 },
				offset = {button_offset,0,0},
			},
			rect_press = {
				texture_size = {press_text_width, 30},
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = { 255,255,0,0 },
				offset = {press_offset_x,50,0},
			},
			rect_button = {
				texture_size = { button_size[1], 30 },
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = { 255,0,255,0 },
				offset = {button_offset,50,0},
			},
			rect_to_start = {
				texture_size = { to_start_width, 30 },
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = { 255,0,0,255 },
				offset = {to_start_offset,50,0},
			},
			rect_total = {
				texture_size = { total_size, 30 },
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = { 255,255,255,255 },
				offset = {0,100,0},
			},
		},
		offset = {0,-375,0},
		scenegraph_id = "engage_prompt",
	}
end

function UIWidgets.create_game_type_text(text, scenegraph_id, size, color)
	local text_color = color or {255,255,255,255}

	return  {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
				},
				{	pass_type = "text",
					text_id = "status_text",
					style_id = "status_text",
					content_check_function = function(content, style)
						return content.text ~= ""
					end,
				},
			},
		},
		content = {
			text = text,
			status_text = Localize("lb_status") .. ":",
			color = text_color,
		},
		style = {
			text = {
				localize = false,
				font_size = size,
				word_wrap = true,
				font_type = "hell_shark",
				text_color 	= text_color,
				offset = {0,0,2},
			},
			status_text = {
				localize = false,
				font_size = size * 0.4,
				word_wrap = true,
				font_type = "hell_shark",
				text_color 	= {255,255,255,255},
				offset = {0,size,2},
			},
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id,
	}
end

local function create_info_text(text, scenegraph_id, font_size)
	return  {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
				},
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "icon",
					scenegraph_id = "info_icon",
				},
			},
		},
		content = {
			text = text,
			texture_id = "info",
		},
		style = {
			text = {
				localize = true,
				font_size = font_size,
				word_wrap = true,
				dynamic_font = true,
				pixel_perfect = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("dark_gray"),
				offset = {0,0,1},
			},
			icon = {
				color = {255,255,255,255},
				offset = {0,0,0},		
			},
		},
		scenegraph_id = scenegraph_id,
	}
end

local function create_menu_button(scenegraph_id, text, callback, menu_option_data)
	local localized_text = Localize(text)
	local upper_case = not string.find(localized_text, "{#")	

	local disabled_func = menu_option_data and menu_option_data.disabled_func
	local extra_info_func = menu_option_data and menu_option_data.extra_info_func

	return {
		element = {
			passes = {
				{ 	pass_type = "hotspot",
					content_id = "button_text",
					content_change_function = function(content)
						content.disable_button = disabled_func and disabled_func()
					end
				},
				{	pass_type = "text",
					style_id = "text",
					text_id = "text_field",
					content_check_function = function(content)
						if Managers.input:is_device_active("mouse") then
							return
						end

						return not content.button_text.disable_button and not content.button_text.is_selected
					end,
				},
				{	pass_type = "text",
					style_id = "text",
					text_id = "text_field",
					content_check_function = function(content)
						if not Managers.input:is_device_active("mouse") then
							return
						end
						return not content.button_text.disable_button
					end,
				},
				{	pass_type = "text",
					style_id = "text_disabled",
					text_id = "text_field",
					content_check_function = function(content)
						return content.button_text.disable_button
					end,
				},
				{	pass_type = "text",
					style_id = "text_extra_info",
					text_id = "text_extra_info",
					content_check_function = function(content)
						local extra_info = extra_info_func and extra_info_func()
						content.text_extra_info = extra_info
						return extra_info
					end,
				},
				{	pass_type = "texture_uv",
					style_id = "icon",
					texture_id = "icon_id",
					content_id = "icon_content",
					content_check_function = function(content)
						local parent_content = content.parent
						if not parent_content.show_icon or parent_content.disabled then 
							return false
						end

						if parent_content.selection_callback then
							local current_index = parent_content.selection_callback()
							return parent_content.index ~= current_index
						end

						return false
					end,
				},
			},
		},
		content = {
			callback = callback,
			menu_option_data = menu_option_data,
			button_text = {},
			text_field = localized_text,
			default_font_size = 24,
			show_icon = false,
			icon_content = {
				icon_id = "info",
				uvs = { {0,1}, {1,0}},
			},
			alpha_value = 255,
			text_extra_info = "",
		},
		style = {
			text = {
				upper_case = upper_case,
				localize = false,
				font_size = 24,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("font_title", 255),
				offset = { 0, 0, 4 },
			},
			text_hover = {
				upper_case = upper_case,
				localize = false,
				font_size = 24,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 0, 0, 4 },
			},
			text_disabled = {
				upper_case = upper_case,
				localize = false,
				font_size = 24,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("gray", 255),
				offset = { 0, 0, 4 },
			},
			text_extra_info = {
				upper_case = false,
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("gray", 180),
				offset = { 0, -18, 4 },
			},
			icon = {
				texture_size = { 24 * 1.5, 24 * 1.5},
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = { 0, 2, 4 },
				color = { 255,255,255,255},
			},
		},
		scenegraph_id = scenegraph_id,
	}
end

function create_sub_logo(texture)
	local texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(texture)
	local settings_size = texture_settings.size
	local texture_size = {settings_size[1], settings_size[2]}

	return {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "texture_id",
					texture_id = "texture_id",
				},
			},
		},
		content = {
			texture_id = texture,
		},
		style = {
			texture_id = {
				color = {255,255,255,255},
				offset = {0,0,0},
				texture_size = texture_size,
				horizontal_alignment = "center",
				vertical_alignment = "top",
			},
		},
		offset = {0,-250,0},
		scenegraph_id = "sub_logo",
	}
end

local function create_optional_text(text, scenegraph_id, text_style)
	return  {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content, style)
						if content.text == nil then
							return false
						end

						return content.text ~= ""
					end
				},
			},
		},
		content = {
			text = text,
		},
		style = {
			text = text_style,
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id,
	}
end

local function create_info_slate(scenegraph_id)
	return  {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content, style)
						if content.text == nil then
							return false
						end

						return content.text ~= ""
					end
				},
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "background",
					content_check_function = function(content, style)
						if content.text == nil then
							return false
						end

						return content.text ~= ""
					end
				},
			},
		},
		content = {
			text = "test",
			texture_id = "start_screen_info_tag",
		},
		style = {
			text = info_slate_text_style,
			background = {
				texture_size = {481, 20},
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = Colors.get_color_table_with_alpha("font_title", 255),
			}
		},
		offset = {0,0,1},
		scenegraph_id = scenegraph_id,
	}
end


local background_widget_definitions = {
	dead_space_filler_widget = UIWidgets.create_simple_rect("dead_space_filler", {255,0,0,0}),
	sidebar_fill = UIWidgets.create_simple_rect("sidebar", {245,0,0,0}),
	sidebar_fade_bg = UIWidgets.create_shader_tiled_texture("sidebar_fade_bg", "fade_bg_unmasked", { 256, 256 }, nil, nil, {245,255,255,255}),
	start_screen_video_fade = UIWidgets.create_simple_rect("start_screen_video_fade", {0,0,0,0}),
}

local single_widget_definitions = {
	logo = UIWidgets.create_simple_texture("vermintide_logo_title", "logo"),
	legal_text = UIWidgets.create_simple_text("n/a", "legal_text", 12, {255,255,255,255}),
	information_text = UIWidgets.create_simple_text("n/a", "information_text", 18, {255,255,255,255}),
	start_screen_selection_left = UIWidgets.create_simple_texture("start_screen_selection_left", "selection_glow_left"),
	start_screen_selection_right = UIWidgets.create_simple_texture("start_screen_selection_right", "selection_glow_right"),
	create_engage_prompt = create_engage_prompt,	
	info_icon_text = create_info_text("", "info_icon_text", 23),
	info_slate = create_info_slate("info_slate"),
	game_type = create_optional_text("start_menu_adventure_tag", "game_type_tag", game_type_tag_text_style),
	game_type_description = create_optional_text("start_menu_adventure_description", "game_type_description", game_type_description_text_style),
	
}

local menu_videos = {
	main = { 
		video_name = "video/start_1",
		material_name = "start_1",
		scenegraph_id = "start_screen_video",
		loop = true,
		main_menu = true,
	},
	main_menu = { 
		video_name = "video/start_2",
		material_name = "start_2",
		scenegraph_id = "start_screen_video",
		loop = true,
		main_menu = true,
	},
	adventure = { 
		video_name = "video/start_2_drachenfels",
		material_name = "start_2_drachenfels",
		scenegraph_id = "start_screen_video",
		loop = true,
		main_menu = true,
	},
	chaos_wastes = { 
		video_name = "video/start_2_chaos_wastes",
		material_name = "start_2_chaos_wastes",
		scenegraph_id = "start_screen_video",
		loop = true,
		main_menu = true,
	},
	versus = { 
		video_name = "video/start_2_versus",
		material_name = "start_2_versus",
		scenegraph_id = "start_screen_video",
		loop = true,
		main_menu = true,
	},
}

local legal_texts = {
	"fatshark_legal_1",
	"gw_legal_1",
	"gw_legal_2",
	"gw_legal_3",
	"gw_legal_4",
}

local animation_definitions = {
	video_fade_in = {
		{
			name = "video_fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local widget = widgets["start_screen_video_fade"]
				local style = widget.style
				local rect_style = style.rect
				rect_style.color[1] = 255
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeInCubic(progress)

				local widget = widgets["start_screen_video_fade"]
				local style = widget.style
				local rect_style = style.rect
				rect_style.color[1] = math.clamp(255 * (1 - anim_progress), 0, 255)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
	background_widget_definitions = background_widget_definitions,
	single_widget_definitions = single_widget_definitions,
	scenegraph_definition = scenegraph_definition,
	menu_videos = menu_videos,
	create_menu_button_func = create_menu_button,
	legal_texts = legal_texts,
	create_sub_logo_func = create_sub_logo,
	animation_definitions = animation_definitions
}
