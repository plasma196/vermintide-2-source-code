local window_default_settings = UISettings.game_start_windows
local window_background = window_default_settings.background
local window_frame = window_default_settings.frame
local window_size = window_default_settings.size
local window_spacing = window_default_settings.spacing

local window_frame_width = UIFrameSettings[window_frame].texture_sizes.vertical[1]
local window_frame_height = UIFrameSettings[window_frame].texture_sizes.horizontal[2]
local window_text_width = window_size[1] - (window_frame_width*2 + 60)

local loadout_grid_spacing = 60

local console_menu_scenegraphs = UISettings.console_menu_scenegraphs

local scenegraph_definition = {
	screen = 				console_menu_scenegraphs.screen,
	area = 					console_menu_scenegraphs.area,
	area_left = 			console_menu_scenegraphs.area_left,
	area_right = 			console_menu_scenegraphs.area_right,
	area_divider = 			console_menu_scenegraphs.area_divider,

	loadout_grid = 					{ parent = "area_left",						horizontal_alignment = "left",		vertical_alignment = "top",		size = { 80, window_size[1] },		position = { 40 + 50, 0, 1 } },
	disclaimer_text_background = 	{ parent = "screen",						horizontal_alignment = "right",	vertical_alignment = "top",		size = {520, 60},		position = { -20, -80, 9 } },
	disclaimer_text = 				{ parent = "disclaimer_text_background",	horizontal_alignment = "center",		vertical_alignment = "center",		size = { 520, 50 },		position = { 0, 0, 10 } },
}
local disclaimer_text_style = {
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local function create_loadout_grid(num_equipment_slots, ui_scenegraph)
	ui_scenegraph["loadout_grid"].local_position[2] = -num_equipment_slots * 50
	return UIWidgets.create_loadout_grid_console("loadout_grid", scenegraph_definition.loadout_grid.size, num_equipment_slots, loadout_grid_spacing, nil, true)
end

local widgets = {
	disclaimer_text = UIWidgets.create_simple_text(Localize("inventory_morris_note"), "disclaimer_text", scenegraph_definition.disclaimer_text.size, nil, disclaimer_text_style),
	disclaimer_text_background = UIWidgets.create_rect_with_outer_frame("disclaimer_text_background", scenegraph_definition["disclaimer_text_background"].size, "frame_outer_fade_02", nil, Colors.get_color_table_with_alpha("black", 125)),
}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "l2_r2",
			ignore_keybinding = true,
			description_text = "input_description_select_loadout",
		},
		{
			priority = 3,
			input_action = "right_stick_press",
			ignore_keybinding = false,
			description_text = "input_description_manage_loadouts",
		},
		{
			priority = 4,
			input_action = "show_gamercard",
			description_text = "start_menu_swap_inventory",
		},
		{
			priority = 5,
			input_action = "refresh",
			description_text = "start_menu_customize_item",
		},
		{
			priority = 6,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 7,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	default_no_customization = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "l2_r2",
			ignore_keybinding = true,
			description_text = "input_description_select_loadout",
		},
		{
			priority = 3,
			input_action = "right_stick_press",
			ignore_keybinding = false,
			description_text = "input_description_manage_loadouts",
		},
		{
			priority = 4,
			input_action = "show_gamercard",
			description_text = "start_menu_swap_inventory",
		},
		{
			priority = 5,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 6,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	details = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "right_stick",
			ignore_keybinding = true,
			description_text = "input_description_scroll_details",
		},
		{
			priority = 3,
			input_action = "right_stick_press",
			ignore_keybinding = false,
			description_text = "input_description_toggle_hero_details",
		},
		{
			priority = 4,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 5,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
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

				ui_scenegraph.area_left.local_position[1] = scenegraph_definition.area_left.position[1] + math.floor(-100 * (1 - anim_progress))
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
	generic_input_actions = generic_input_actions,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	create_loadout_grid_func = create_loadout_grid,
}