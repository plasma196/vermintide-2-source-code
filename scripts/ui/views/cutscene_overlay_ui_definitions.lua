local SIZE_X, SIZE_Y = 1920, 1080

local scenegraph_definition = {
	screen = {
		position = { 0, 0, 200 },
		size = { SIZE_X, SIZE_Y },
		scale = "fit",
	},
	text_area = {
		parent = "screen",
		position = { 0, 0, 0 },
		size = { SIZE_X - 100, SIZE_Y - 100 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	image_area = {
		parent = "screen",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
}

local text_style = {
	localize = false,
	font_size = 52,
	word_wrap = false,
	use_shadow = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 0),
	default_text_color = Colors.get_color_table_with_alpha("white", 0),
	offset = {0,0,1},
}

local widget_definitions = {
	text = UIWidgets.create_simple_text("", "text_area", nil, nil, text_style),
	image = {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "texture_id",
					texture_id = "texture_id",
				},
			},
		},
		content = {
			texture_id = "icons_placeholder",
		},
		style = {
			texture_id = {
				texture_size = { 50, 50 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {0,255,255,255},
				offset = {0,0,0},
			},
		},
		offset = {0,0,0},
		scenegraph_id = "image_area",
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}