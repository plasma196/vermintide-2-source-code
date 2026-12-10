local window_default_settings = UISettings.game_start_windows
local window_size = window_default_settings.size

local game_option_size = { window_size[1] - 20, 30 }

local animation_definitions = {
	on_enter = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.2,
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

local scenegraph_definition = {
	root = 		{ is_root = true,																		size = { 1920, 1080 },		position = { 0, 0, UILayer.default } },
	root_fit = 	{ scale = "fit",																		size = { 1920, 1080 },		position = { 0, 0, UILayer.default  } },
	menu_root = { parent = "root",	horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },		position = { 0, 0, 0 } },
		
	window = { parent = "menu_root",	horizontal_alignment = "left",	vertical_alignment = "center",	size = window_size,	position = { 860, 0, 1 } },
		
	additional_option = 		{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "top",	size = { game_option_size[1], 260 },	position = { 0, 0, 0 } },
	title_text = 				{ parent = "additional_option",	horizontal_alignment = "left",		vertical_alignment = "top",		size = { game_option_size[1], 50 },		position = { 0, 0, 1 } },
	title_divider = 			{ parent = "title_text",		horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { game_option_size[1], 5 },		position = { 10, 2, 0 } },
		
	play_button = 				{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { game_option_size[1],  72 },	position = { 0, 18, 20 } },

	game_options_right_chain = 	{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "top",		size = { 16,  window_size[2] },			position = { 195, 0, 1 } },
	game_options_left_chain = 	{ parent = "window",			horizontal_alignment = "center",	vertical_alignment = "top",		size = { 16,  window_size[2] },			position = { -195, 0, 1 } },

	private_button = 		{ parent = "additional_option",	horizontal_alignment = "center",	vertical_alignment = "top",		size = { game_option_size[1] - 20, game_option_size[2] },	position = { 0, -(game_option_size[2]+5)*3-25, 10 } },
	private_button_frame = 	{ parent = "private_button",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { game_option_size[1] - 20, game_option_size[2]+5 },	position = { 0, 0, 10 } },

	host_button = 		{ parent = "private_button",	horizontal_alignment = "center",	vertical_alignment = "top",		size = { game_option_size[1] - 20, game_option_size[2] },	position = { 0, game_option_size[2]+5, 10 } },
	host_button_frame = { parent = "host_button",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { game_option_size[1] - 20, game_option_size[2]+5 },	position = { 0, 0, 10 } },

	strict_matchmaking_button = 		{ parent = "host_button",					horizontal_alignment = "center",	vertical_alignment = "top",		size = { game_option_size[1] - 20, game_option_size[2] },	position = { 0, game_option_size[2]+5, 10 } },
	strict_matchmaking_button_frame = 	{ parent = "strict_matchmaking_button",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { game_option_size[1] - 20, game_option_size[2]+5 },	position = { 0, 0, 10 } },

	option_tooltip = 			{ parent = "additional_option", horizontal_alignment = "center",	vertical_alignment = "bottom", 	size = { game_option_size[1]-40, 122 }, position = { 0, 0, 0 } },
	option_tooltip_divider = 	{ parent = "option_tooltip",	horizontal_alignment = "left",		vertical_alignment = "top",		size = { game_option_size[1], 5 },		position = { -10, 6 - 30, 1 } },
}

function create_option_tooltip(scenegraph_id, size)
	
	local text_name = "text"
	local text_shadow_name = "text_shadow"
	local passes = {}
	passes[#passes+1] = {
		pass_type = "text",
		text_id = text_name,
		style_id = text_name,
		content_check_function = function(content)
			return content[text_name]
		end,
	}
	passes[#passes+1] = {
		pass_type = "text",
		text_id = text_name,
		style_id = text_shadow_name,
		content_check_function = function(content)
			return content[text_name]
		end
	}

	local content = {}
	content[text_name] = nil

	local text_offset = {0, -35, 1}
	local style = {}
	style[text_name] = {
		word_wrap = true,
		font_size = 22,
		font_type = "hell_shark",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = text_offset,
	}

	local text_shadow_style = table.clone(style[text_name])
	text_shadow_style.text_color = Colors.get_color_table_with_alpha("black", 255)
	text_shadow_style.offset = {text_offset[1]+2, text_offset[2]-2, text_offset[3]-1}
	style[text_shadow_name] = text_shadow_style
	

	local widget = {}
	widget.element = { passes = passes }
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local title_text_style = {
	localize = false,
	upper_case = true,
	word_wrap = true,
	font_size = 32,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("font_title", 255),
	default_text_color = Colors.get_color_table_with_alpha("font_title", 255),
	use_shadow = true,
	offset = {10, 0, 0},
}

local widgets = {
	background = UIWidgets.create_rect_with_outer_frame("additional_option", scenegraph_definition["additional_option"].size, "frame_outer_fade_02", nil, UISettings.console_start_game_menu_rect_color),
	title_text = UIWidgets.create_simple_text(Localize("start_game_window_other_options_title"), "title_text", 32, nil, title_text_style),
	title_divider = UIWidgets.create_simple_texture("infoslate_frame_02_horizontal", "title_divider"),

	option_tooltip = create_option_tooltip("option_tooltip", scenegraph_definition["option_tooltip"].size),
	option_tooltip_divider = UIWidgets.create_simple_texture("infoslate_frame_02_horizontal", "option_tooltip_divider"),

	private_button = UIWidgets.create_default_checkbox_button_console("private_button", scenegraph_definition.private_button.size, Localize("start_game_window_other_options_private"), 24, {title=Localize("start_game_window_other_options_private"), description=Localize("start_game_window_other_options_private_description")}),
	host_button = UIWidgets.create_default_checkbox_button_console("host_button", scenegraph_definition.host_button.size, Localize("start_game_window_other_options_always_host"), 24, {title=Localize("start_game_window_other_options_always_host"), description=Localize("start_game_window_other_options_always_host_description")}),
	strict_matchmaking_button = UIWidgets.create_default_checkbox_button_console("strict_matchmaking_button", scenegraph_definition.strict_matchmaking_button.size, Localize("start_game_window_other_options_strict_matchmaking"), 24, {title=Localize("start_game_window_other_options_strict_matchmaking"), description=Localize("start_game_window_other_options_strict_matchmaking_description")}),
}

local gamepad_widget_navigation = {
	"strict_matchmaking_button",
	"host_button",
	"private_button",
}

return {
	widgets = widgets,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	gamepad_widget_navigation = gamepad_widget_navigation,
}