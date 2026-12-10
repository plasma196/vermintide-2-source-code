local scenegraph_definition = {
	fullscreen_countdown = {
		size = {1920, 1080},
		position = {0, 0, UILayer.matchmaking},
		scale = "fit",
	},
}

local widgets = {
	fullscreen_countdown = {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "timer_text",
					style_id = "timer_text",
				},
				{	pass_type = "text",
					text_id = "timer_text",
					style_id = "timer_text_shadow",
				},
				{	pass_type = "rect",
					style_id = "background_rect",
				},
			},
		},
		content = {
			timer_text = "",
			info_text = "",
		},
		style = {
			timer_text = {
				word_wrap = true,
				dynamic_font = true,
				pixel_perfect = true,
				text_color = Colors.get_color_table_with_alpha("white", 255),
				font_type = "hell_shark",
				font_size = 180,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = { 0, 0, 2 },
			},
			timer_text_shadow = {
				word_wrap = true,
				dynamic_font = true,
				pixel_perfect = true,
				text_color = Colors.get_color_table_with_alpha("black", 255),
				font_type = "hell_shark",
				font_size = 180,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = { 2, -2, 1 },
			},
			background_rect = {
				color = {0,0,0,0},
			},
		},
		scenegraph_id = "fullscreen_countdown",
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	widgets = widgets,
}