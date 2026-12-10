local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.transition },
		size = { 1920, 1080 },
		is_root = true,
	},
	screen = {
		parent = "root",
		position = { 0, 0, 2 },
		size = { 1920, 1080 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
}

local console_cursor = {
	element = {
		passes = {
			{	
				pass_type = "texture",
				texture_id = "icon_texture",
				style_id = "console_cursor",
			},
		},
	},
	content = {
		icon_texture = "console_cursor",
	},
	style = {
		console_cursor = {
			texture_size = { 64,64 }, 
			offset = {0,0,0 },
			color = { 255,255,255,255 },
			vertical_alignment = "center",
			horizontal_alignment = "center",
		}
	},
	scenegraph_id = "screen",
}

local definitions = {
	scenegraph_definition = scenegraph_definition,
	widgets = {
		console_cursor = console_cursor,
	},
}

return definitions