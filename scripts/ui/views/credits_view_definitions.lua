local scenegraph_definition = {
	root = { position = { 0, 0, UILayer.credits_menu }, size = { 1920, 1080 }, is_root = true },
	text_position = { parent = "root", horizontal_alignment = "center", },
	back_button = { parent = "root",	horizontal_alignment = "left",	vertical_alignment = "top",	size = {0, 0 },	position = { 40, -50, 3 } },
}

local credits_widget_definition = {
	scenegraph_id = "text_position",
	offset = {0,0,1},
	element = {
		passes = {
			{	pass_type = "text",
				style_id = "text",
				text_id = "text_field",
			},
		},
	},
	content = {
		text_field = "",
	},
	style = {
		text = {
			dynamic_font = true,
			text_color = Colors.color_definitions.white,
			font_type = "arial",
			font_size = 30,
			horizontal_alignment = "center",
		},
	},
}

local widget_definitions = {
	credits = credits_widget_definition,
	back_button = UIWidgets.create_layout_button("back_button", "layout_button_back", "layout_button_back_glow"),	
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}