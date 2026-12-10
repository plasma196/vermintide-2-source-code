local console_menu_scenegraphs = UISettings.console_menu_scenegraphs

local scenegraph_definition = {
	screen = 							console_menu_scenegraphs.screen,
	area = 								console_menu_scenegraphs.area,
	area_left = 						console_menu_scenegraphs.area_left,
	area_right = 						console_menu_scenegraphs.area_right,
	area_divider = 						console_menu_scenegraphs.area_divider,
	item_tooltip =						{ parent = "area_right",			horizontal_alignment = "left",		vertical_alignment = "top",			size = { 400, 0 },		position = { -60, -90, 0 } },
	item_tooltip_compare =				{ parent = "item_tooltip",			horizontal_alignment = "left",		vertical_alignment = "top",			size = { 400, 0 },		position = { 440, 0, 0 } },
	item_grid = 						{ parent = "area_left",				horizontal_alignment = "center",	vertical_alignment = "top",			size = { 520, 690 },	position = { -9, -100, 1 } },
	page_text_area = 					{ parent = "item_grid",				horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { 334, 60 },		position = { 0, 0, 3 } },
	input_icon_previous = 				{ parent = "page_text_area",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 0,  0 },		position = { -60, 0, 1 } },
	input_icon_next = 					{ parent = "page_text_area",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 0,  0 },		position = { 60, 0, 1 } },
	input_arrow_next = 					{ parent = "input_icon_next",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 19,  27 },		position = { 40, 0, 1 } },
	input_arrow_previous = 				{ parent = "input_icon_previous",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 19,  27 },		position = { -40, 0, 1 } },
	page_button_next = 					{ parent = "input_icon_next",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 0,  0 },		position = { 20, 0, 1 } },
	page_button_previous = 				{ parent = "input_icon_previous",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 0,  0 },		position = { -20, 0, 1 } },



}

local page_number_left_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 26,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "right",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {-(334/2 + 5),4,2},
}
local page_number_right_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 26,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {(334/2 + 4),4,2},
}
local page_number_center_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 26,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,4,2},
}


















local category_settings = {
	{
		display_name = Localize("inventory_screen_hats_title"),
		name = "hats",
		wield = true,
		hero_specific_filter = true,
		item_filter = "slot_type == hat",
		item_types = { "hat" },
		icon = UISettings.slot_icons[ "hat" ],
	},
	{
		display_name = Localize("inventory_screen_skins_title"),
		name = "skin",
		wield = true,
		hero_specific_filter = true,
		item_filter = "slot_type == skin",
		item_types = { "skin" },
		icon = UISettings.slot_icons[ "skins" ],
	},
	{
		display_name = Localize("inventory_screen_frames_title"),
		name = "frames",
		hero_specific_filter = true,
		item_filter = "slot_type == frame",
		item_types = { "frame" },
		icon = UISettings.slot_icons[ "portrait_frame" ],
	},
	
	{
		display_name = Localize("inventory_screen_poses_title"),
		name = "poses",
		hero_specific_filter = true,
		item_filter = "gather_weapon_pose_blueprints",
		item_types = { "weapon_pose" },
		icon = UISettings.slot_icons[ "portrait_frame" ],
	},
	
}

local widgets = {
	item_grid = UIWidgets.create_grid("item_grid", scenegraph_definition.item_grid.size, 6, 5, 16, 10, false),

	page_button_next = UIWidgets.create_arrow_button("page_button_next", math.pi),
	page_button_previous = UIWidgets.create_arrow_button("page_button_previous"),
	
	input_icon_next = UIWidgets.create_simple_texture("xbone_button_icon_a", "input_icon_next"),
	input_icon_previous = UIWidgets.create_simple_texture("xbone_button_icon_a", "input_icon_previous"),
	
	input_arrow_next = 		UIWidgets.create_simple_uv_texture("settings_arrow_normal", { { 1, 0 }, { 0, 1 } }, "input_arrow_next"),
	input_arrow_previous = 	UIWidgets.create_simple_texture("settings_arrow_normal", "input_arrow_previous"),

	page_text_center = UIWidgets.create_simple_text( "/", "page_text_area", nil, nil, page_number_center_text_style),
	page_text_left = UIWidgets.create_simple_text( "0", "page_text_area", nil, nil, page_number_left_text_style),
	page_text_right = UIWidgets.create_simple_text( "0", "page_text_area", nil, nil, page_number_right_text_style),
	page_text_area = UIWidgets.create_simple_texture("tab_menu_bg_03", "page_text_area"),

	item_tooltip = UIWidgets.create_simple_item_presentation("item_tooltip", UISettings.console_tooltip_pass_definitions),
	item_tooltip_compare = UIWidgets.create_simple_item_presentation("item_tooltip_compare", UISettings.console_tooltip_pass_definitions),


}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "d_pad",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "show_gamercard",
			description_text = "start_menu_switch_hero",
		},
		{
			priority = 3,
			input_action = "hotkey_mark_favorite_item",
			description_text = "lb_add_to_favorites",
		},
		
		
		
		
		
		
		{
			priority = 5,
			input_action = "special_1",
			description_text = "input_description_toggle_compare",
		},
		{
			priority = 6,
			input_action = "confirm",
			description_text = "input_description_equip",
		},
		{
			priority = 7,
			input_action = "back",
			description_text = "input_description_back",
		},
	},
	details = {
		{
			priority = 1,
			input_action = "d_pad",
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
			input_action = "hotkey_mark_favorite_item",
			description_text = "lb_add_to_favorites",
		},
		{
			priority = 4,
			input_action = "right_thumb",
			ignore_keybinding = true,
			description_text = "input_description_toggle_hero_details",
		},
		{
			priority = 5,
			input_action = "special_1",
			description_text = "input_description_toggle_compare",
		},
		{
			priority = 6,
			input_action = "confirm",
			description_text = "input_description_equip",
		},
		{
			priority = 7,
			input_action = "back",
			description_text = "input_description_back",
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
	category_settings = category_settings,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	generic_input_actions = generic_input_actions,
}