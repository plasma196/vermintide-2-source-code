local window_default_settings = UISettings.game_start_windows
local window_size = window_default_settings.size

local console_menu_scenegraphs = UISettings.console_menu_scenegraphs

local scenegraph_definition = {
	screen = 				console_menu_scenegraphs.screen,
	area = 					console_menu_scenegraphs.area,
	area_left = 			console_menu_scenegraphs.area_left,
	area_right = 			console_menu_scenegraphs.area_right,
	area_divider = 			console_menu_scenegraphs.area_divider,

	divider = 				{ parent = "area_left",			horizontal_alignment = "left",		vertical_alignment = "top",		size = {489, 137},					position = { 0 + 50, -13, 1 } },
	divider_detail_1 = 		{ parent = "divider",			horizontal_alignment = "left",		vertical_alignment = "center",	size = {55, 59},					position = { 51, -4, 1 } },
	divider_detail_2 = 		{ parent = "divider",			horizontal_alignment = "left",		vertical_alignment = "center",	size = {494, 138},					position = { -12, 44, -1 } },
	hero_power_number = 	{ parent = "divider",			horizontal_alignment = "left",		vertical_alignment = "top",		size = { 500, 120 },				position = { 164, 26, 1 } },
	hero_power_text = 		{ parent = "divider",			horizontal_alignment = "left",		vertical_alignment = "center",	size = { 500, 40 },					position = { 170, -24, 1 } },
}

local hero_power_number_style = {
	upper_case = true,
	use_shadow = true,
	localize = false,
	font_size = 102,
	word_wrap = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local hero_power_text_style = {
	upper_case = false,
	use_shadow = true,
	localize = true,
	font_size = 28,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local widgets = {
	hero_power_tooltip = {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
				},
				{	pass_type = "hero_power_tooltip",
					content_check_function = function(content)
						return content.button_hotspot.is_hover
					end,
				},
				{ pass_type = "rotated_texture",
					texture_id = "effect",
					style_id = "effect",
				},
			},
		},
		content = {
			button_hotspot = {},
			background = "hero_power_bg",
			hover = "hero_power_bg_hover",
			effect = "sparkle_effect",
		},
		style = {
			effect = {
				angle = 0,
				offset = { 40, 40, 4 },
				pivot = { 256/2, 256/2 },
				texture_size = { 256, 256 },
				vertical_alignment = "top",
				horizontal_alignment = "left",
				color = Colors.get_color_table_with_alpha("white", 0),
			},
		},
		scenegraph_id = "divider",
	},

	divider = UIWidgets.create_simple_texture("hero_power_bg_console", "divider"),
	divider_detail_1 = UIWidgets.create_simple_texture("hero_power_eyes_console", "divider_detail_1"),
	divider_detail_2 = UIWidgets.create_simple_texture("hero_power_glow_console", "divider_detail_2", nil, nil, Colors.get_color_table_with_alpha("font_title", 255)),
	power_text = UIWidgets.create_simple_text("10", "hero_power_number", nil, nil, hero_power_number_style),
	power_title = UIWidgets.create_simple_text("hero_power_header", "hero_power_text", nil, nil, hero_power_text_style),
}


local animation_definitions = {
	on_enter = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	on_exit = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = (1 - anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
	widgets = widgets,
	node_widgets = node_widgets,
	category_settings = category_settings,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
}