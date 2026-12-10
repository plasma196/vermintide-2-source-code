local COMPACT_PREVIEW_SPACING = {
	15, 
	15,
}

local scenegraph_definition = {
	root = {
		position = {0,0, UILayer.default},
		size = {1920, 1080},
		is_root = true,
	},
	background_1 = {
		parent = "root",
		position = {0,0,80},
		size = {1920, 1080},
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	background_2 = {
		parent = "root",
		position = {0,0,100},
		size = {680, 512},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	headers = {
		parent = "background_2",
		position = {0,-110,5},
		size = {640, 45},
		horizontal_alignment = "center",
		vertical_alignment = "top",
	},
	survey_rating_buttons = { 
		parent = "background_2",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 58, 58 },
		position = { 0, -((275 + COMPACT_PREVIEW_SPACING[2]) - 58), 2 },
	},
	survey_window_button = { 
		parent = "background_2",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 220, 58 },
		position = { 0, -((450 + COMPACT_PREVIEW_SPACING[2]) - 58), 2 },
	},
}

local widget_definitions = {
	background_1= {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "gradient_playerlist",
		},
		style = {
			color = {255,255,255,255},
		},
		scenegraph_id = "background_1",
	},
	background_2 = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "large_frame_01",
		},
		style = {
			color = {255,255,255,255},
		},
		scenegraph_id = "background_2",
	},
	headers = {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "survey_header",
					style_id = "survey_header",
				},
				{	pass_type = "text",
					text_id = "time_left",
					style_id = "time_left",
				},
			},
		},
		content = {
			survey_header 	= "telemetry_survey_header",
			time_left 		= "",
		},
		style = {
			survey_header = {
				offset = {0, 0, 0},

				text_color = Colors.get_table("antique_white"),
				font_type = "hell_shark",
				font_size = 42,
				horizontal_alignment = "center",
				dynamic_font = true,
				localize = true,
				word_wrap = true,
			},
			time_left = {
				offset = {0, -40, 0},

				text_color = Colors.get_table("antique_white"),
				font_type = "hell_shark",
				font_size = 28,
				horizontal_alignment = "center",
				dynamic_font = true,
			},
		},
		scenegraph_id = "headers",
	},
	continue_button = {
		element = UIElements.Button4States,
		content = {
			texture_id = "small_button_02_gold_normal",
			texture_hover_id = "small_button_02_gold_hover",
			texture_click_id = "small_button_02_gold_selected",
			texture_disabled_id = "small_button_02_gold_disabled",
			text_field = "telemetry_survey_submit_button",
			button_hotspot = {},
			disabled = false,
		},
		style = {
			text = {
				word_wrap = true,
				dynamic_font = true,
				pixel_perfect = true,
				text_color = Colors.get_table("antique_white"),
				base_color = Colors.get_table("antique_white"),
				disabled_color = Colors.get_table("dim_gray"),
				font_type = "hell_shark",
				font_size = 24,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = { 0, 5, 2 },
				localize = true,
			},		
		},
		scenegraph_id = "survey_window_button",
	},
}

local X_OFFSET = 4
local function survey_rating_definitions( index )
	local i = index-1
	local x_offset = (X_OFFSET+58)*i + (58/2) - (58+X_OFFSET)*2.5
	local definition = {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "style_normal"
				},
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "style_normal",
					content_check_function = function(content)
						return not content.button_hotspot.is_hover and content.button_hotspot.is_clicked > 0
					end,
				},
				{	pass_type = "texture",
					texture_id = "texture_hover_id",
					style_id = "style_hover",
					content_check_function = function(content)
						return content.button_hotspot.is_hover and content.button_hotspot.is_clicked > 0
					end,
				},
				{	pass_type = "texture",
					texture_id = "texture_click_id",
					style_id = "style_click",
					content_check_function = function(content)
						return content.button_hotspot.is_clicked == 0 or content.button_hotspot.is_selected
					end,
				},
				{
					pass_type = "on_click",
					click_check_content_id = "button_hotspot",
					click_function = function(ui_scenegraph, ui_style, ui_content, input_service)
						ui_content.button_hotspot.is_selected = true
					end,
				},
			},
		},
		content = {
			texture_id = "sun_icon",
			texture_hover_id = "sun_icon_selected",
			texture_click_id = "sun_icon" ,
			button_hotspot = {},
		},
		style = {
			style_normal = {
				color = {50,255,255,255},
				offset = {x_offset, 0, 0},
				horizontal_alignment = "center",
			},
			style_hover = {
				offset = {x_offset, 0, 0},
				horizontal_alignment = "center",
			},
			style_click = {
				offset = {x_offset, 0, 0},
				horizontal_alignment = "center",
			},
		},
		scenegraph_id = "survey_rating_buttons",
	}

	return definition
end

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	survey_rating_definitions = survey_rating_definitions,
}