local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.cutscene },
		size = { 1920, 1080 },
		is_root = true,
	},
	screen = {
		position = {0,0,UILayer.cutscene},
		size = {1920, 1080},
		scale = "fit",
	},
	letterbox_top_bar = {
		parent = "screen",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 1920, UISettings.cutscene_ui.letterbox.bar_height },
		position = { 0, 0, 1 },
	},
	letterbox_bottom_bar = {
		parent = "screen",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		size = { 1920, UISettings.cutscene_ui.letterbox.bar_height },
		position = { 0, 0, 1 },
	},
	checkbox_pivot = {
		parent = "letterbox_bottom_bar",
		horizontal_alignment = "left",
		vertical_alignment = "center",
		size = { 40, 40 },
		position = { -20, 0, 1 },
	},
	fx_fade_rect = {
		parent = "root",
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 1920, 1080 },
		position = { 0, 0, 2 },
	},
	fx_text_popup = {
		parent = "root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 1920, 200 },
		position = { 0, 140, 2 },
	},
}

local function make_checkbox(i)
	local frame_settings = UIFrameSettings.menu_frame_06
	return {
		scenegraph_id = "checkbox_pivot",
		offset = { i*(40 + 10), 0, 0 },
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "check",
					style_id = "check",
					content_check_function = function(content)
						return content.checked
					end,
				},
				{	pass_type = "rect",
					style_id = "background",
				},
				{	pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
				},
			},
		},
		content = {
			check = "matchmaking_checkbox",
			frame = frame_settings.texture,
		},
		style = {
			background = {
				color = { 100, 8, 8, 8 },
			},
			frame = {
				area_size = { 40, 40 },
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				offset = { 0, 0, 1 },
				color = { 255, 255, 255, 255 },
			},
			check = {
				texture_size = { 37, 31 },
				offset = { 4, 6, 2 },
				color = Colors.get_color_table_with_alpha("dark_olive_green", 255), 
			},
		},
	}
end

local widget_definitions = {
	checkbox_1 = make_checkbox(1),
	checkbox_2 = make_checkbox(2),
	checkbox_3 = make_checkbox(3),
	checkbox_4 = make_checkbox(4),
	
	letterbox = {
		element = {
			passes = {
				{	pass_type = "rect",
					style_id = "letterbox_top_bar",
					scenegraph_id = "letterbox_top_bar",
				},
				{	pass_type = "rect",
					style_id = "letterbox_bottom_bar",
					scenegraph_id = "letterbox_bottom_bar",
				},
			},
		},
		content = {},
		style = {
			letterbox_top_bar = {
				horizontal_alignment = "center",
				vertical_alignment = "top",
				color = { 255, 0, 0, 0 },
			},
			letterbox_bottom_bar = {
				horizontal_alignment = "center",
				vertical_alignment = "bottom",
				color = { 255, 0, 0, 0 },
			},
		},
		scenegraph_id = "screen",
	},
	fx_fade = {
		element = {
			passes = {
				{	
					pass_type = "rect",
					style_id = "fx_fade_rect",
					scenegraph_id = "screen",
					content_check_function = function(content, style_data)
						if not content or not style_data then
							return
						end
						local alpha = content.fx_fade_alpha*255
						style_data.color[1] = alpha
						return alpha > 0
					end,
				},
			},
		},
		content = {
			fx_fade_alpha = 0.0,
		},
		style = {
			fx_fade_rect = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 0, 0, 0, 0 },
			},
		},
		scenegraph_id = "screen",
	},
	fx_text_popup = {
		element = {
			passes = {
				{
					pass_type = "text",
					text_id = "text",
					content_check_function = function(content, style_data)
						if not content or not style_data then
							return
						end
						local alpha = content.fx_text_popup_alpha*255
						style_data.text_color[1] = alpha
						return alpha > 0
					end,
				},
			},
		},
		content = {
			fx_text_popup_alpha = 0.0,
			text = "",
		},
		style = {
			font_type = "hell_shark",
			font_size = 50,
			dynamic_font = true,
			localize = true,
			text_color = { 0, 255, 255, 255 },
			word_wrap = true,

			horizontal_alignment = "center",
			vertical_alignment = "top",
		},
		scenegraph_id = "fx_text_popup",
	},
}

return {
	scenegraph = scenegraph_definition,
	widgets = widget_definitions,
}