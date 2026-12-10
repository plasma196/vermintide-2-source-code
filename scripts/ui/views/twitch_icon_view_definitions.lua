local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.transition },
		size = { 1920, 1080 },
		is_root = true,
	},
	screen = {
		scale = "fit", 
		position = { 0, 0, UILayer.transition },
		size = { 1920, 1080},
	},
	twitch_icon = {
		parent = "screen",
		size = { 100*0.8, 34*0.8 },
		horizontal_alignment = "right",
		vertical_alignment = "bottom",
		position = { -10, 10, 1 },
	},
}

local twitch_icon = {
	element = {
		passes = {
			{	
				pass_type = "texture",
				texture_id = "twitch_icon",
				style_id = "twitch_icon",
			},
			{	pass_type = "texture",
				texture_id = "twitch_connected",
				style_id = "twitch_connected",
				content_check_function = function(content, style)
					local connected = Managers.twitch:is_connected()
					return connected
				end,
			},
			{	pass_type = "texture",
				texture_id = "twitch_disconnected",
				style_id = "twitch_disconnected",
				content_check_function = function(content, style)
					local disconnected = not Managers.twitch:is_connected()
					return disconnected
				end,
			},
		},
	},
	content = {
		twitch_icon = "twitch_small_logo",
		twitch_connected = "twitch_connected",
		twitch_disconnected = "twitch_disconnected",
	},
	style = {
		twitch_icon = {
			offset = { 0, 0, 1 },
			color = Colors.get_table("white"),
			texture_size = { 100*0.8, 34*0.8 },
			horizontal_alignment = "right",
			vertical_alignment = "top",
		},
		twitch_connected = {
			offset = { -40, 2, 1 },
			color = Colors.get_table("white"),
			scenegraph_id = "twitch_icon",	
			texture_size = { 30, 30 },
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
		twitch_disconnected = {
			offset = { -40, 2, 1 },
			color = Colors.get_table("white"),
			scenegraph_id = "twitch_icon",	
			texture_size = { 30, 30 },
			vertical_alignment = "center",
			horizontal_alignment = "left",
		},
	},
	scenegraph_id = "twitch_icon",
}

local definitions = {
	scenegraph_definition = scenegraph_definition,
	twitch_icon_widget = twitch_icon,
}

return definitions