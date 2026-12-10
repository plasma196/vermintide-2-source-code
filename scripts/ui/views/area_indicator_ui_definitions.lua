local SIZE_X, SIZE_Y = 1920, 1080

local scenegraph_definition = {
	screen = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		scale = "fit",
	},
	area_text_box = {
		parent = "screen",
		position = { 0, -310, 100 },
		size = { SIZE_X, 50 },
		vertical_alignment = "top",
		horizontal_alignment = "center",
	},
}

if not IS_WINDOWS then
	scenegraph_definition.screen.scale = "hud_fit" 
end

local text_style = {
	localize = true,
	font_size = 52,
	word_wrap = false,
	use_shadow = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 0),
	default_text_color = Colors.get_color_table_with_alpha("white", 0),
	offset = {0,0,1},
}

local widget_definitions = {
	area_text_box = UIWidgets.create_simple_text("placeholder_area_text", "area_text_box", nil, nil, text_style),
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}