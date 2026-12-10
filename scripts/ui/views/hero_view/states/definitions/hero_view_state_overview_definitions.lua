local window_default_settings = UISettings.game_start_windows
local small_window_background = window_default_settings.background
local small_window_frame = window_default_settings.frame
local small_window_size = window_default_settings.size
local small_window_spacing = window_default_settings.spacing

local large_window_frame = window_default_settings.large_window_frame
local large_window_frame_width = UIFrameSettings[large_window_frame].texture_sizes.vertical[1]
local inner_window_size = { (small_window_size[1]*3 + small_window_spacing*2) + large_window_frame_width*2, small_window_size[2] + 80 }
local window_size = { inner_window_size[1] + 50, inner_window_size[2] }

local scenegraph_definition = {
	root = 							{ is_root = true,																						size = { 1920, 1080 },										position = { 0, 0, UILayer.default } },
	menu_root = 					{ parent = "root",					horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },										position = { 0, 0, 0 } },

	screen =						{ scale = "fit",																						size = { 1920, 1080 },										position = { 0, 0, UILayer.default } },

	header = 						{ parent = "menu_root",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { 1920,  50 },										position = { 0, -20, 100 } },
	window = 						{ parent = "screen",				horizontal_alignment = "center",	vertical_alignment = "center",	size = window_size,											position = { 0, 0, 1 } },
	window_background = 			{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "center",	size = {window_size[1] - 5, window_size[2] - 5},			position = { 0, 0, 0 } },

	inner_window = 					{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "center",	size = inner_window_size,									position = { 0, 0, 1 } },
	inner_window_header = 			{ parent = "inner_window",			horizontal_alignment = "center",	vertical_alignment = "top",		size = {inner_window_size[1], 50},							position = { 0, 0, 1 } },
	exit_button = 					{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 380,  42 },										position = { 0, -16, 10 } },
	title = 						{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { 658,  60 },										position = { 0, 34, 10 } },
	title_bg = 						{ parent = "title",					horizontal_alignment = "center",	vertical_alignment = "top",		size = { 410,  40 },										position = { 0, -15, -1 } },
	title_text = 					{ parent = "title",					horizontal_alignment = "center",	vertical_alignment = "center",	size = { 350,  50 },										position = { 0, -3, 2 } },
}

local windows = {
	options = {
		name = "options",
		class_name = "HeroWindowOptions",
	},
	character_preview = {
		name = "character_preview",
		class_name = "HeroWindowCharacterPreview",
	},
	inventory = {
		name = "inventory",
		class_name = "HeroWindowInventory",
	},
	loadout_inventory = {
		name = "loadout_inventory",
		class_name = "HeroWindowLoadoutInventory",
	},
	loadout = {
		name = "loadout",
		class_name = "HeroWindowLoadout",
		alignment_index = 2,
	},
	talents = {
		name = "talents",
		class_name = "HeroWindowTalents",
	},
	crafting = {
		name = "crafting",
		class_name = "HeroWindowCrafting",
	},
	prestige = {
		name = "prestige",
		class_name = "HeroWindowPrestige",
	},
	cosmetics_loadout = {
		name = "cosmetics_loadout",
		class_name = "HeroWindowCosmeticsLoadout",
		alignment_index = 2,
	},
	cosmetics_inventory = {
		name = "cosmetics_inventory",
		class_name = "HeroWindowCosmeticsInventory",
	},
}

local window_layouts = {
	[1] = {
		name = "equipment",
		close_on_exit = true,
		windows = {
			options = 1,
			character_preview = 2,
			loadout_inventory = 3,
			loadout = 4,
		},
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	[2] = {
		name = "talents",
		close_on_exit = true,
		windows = {
			options = 1,
			talents = 2,
		},
		sound_event_enter = "play_gui_talents_button",
		sound_event_exit = "play_gui_talents_close",
	},
	[3] = {
		name = "forge",
		close_on_exit = true,
		windows = {
			options = 1,
			crafting = 2,
			inventory = 3,
		},
		sound_event_enter = "play_gui_craft_button",
		sound_event_exit = "play_gui_craft_close",
	},
	[4] = {
		name = "cosmetics",
		close_on_exit = true,
		windows = {
			options = 1,
			character_preview = 2,
			cosmetics_inventory = 3,
			cosmetics_loadout = 4,
		},
		sound_event_enter = "play_gui_cosmetics_button",
		sound_event_exit = "play_gui_cosmetics_close",
	},
	[5] = {
		name = "prestige",
		close_on_exit = true,
		windows = {
			options = 1,
			prestige = 2,
		},
	},
}

local title_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = false,
	font_size = 28,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}

local disable_with_gamepad = true
local widgets = {
	window = 			UIWidgets.create_frame("window", scenegraph_definition.window.size, "menu_frame_11"),
	window_background_mask = UIWidgets.create_tiled_texture("window_background", "menu_frame_bg_01", { 960, 1080 }, nil, true ),
	window_background = UIWidgets.create_tiled_texture("window_background", "menu_frame_bg_01", { 960, 1080 }, nil, nil, {255, 100, 100, 100} ),

	exit_button =		UIWidgets.create_default_button("exit_button", scenegraph_definition.exit_button.size, nil, nil, Localize("menu_close"), 24, nil, "button_detail_04", 34, disable_with_gamepad),
	back_button =		UIWidgets.create_default_button("exit_button", scenegraph_definition.exit_button.size, nil, nil, Localize("menu_back"), 24, nil, "button_detail_03", 34, disable_with_gamepad),


	title = 			UIWidgets.create_simple_texture("frame_title_bg", "title"),
	title_bg = 			UIWidgets.create_background("title_bg", scenegraph_definition.title_bg.size, "menu_frame_bg_02"),
	title_text = 		UIWidgets.create_simple_text( Localize("hero_view_title"), "title_text", nil, nil, title_text_style),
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
				params.render_settings.alpha_multiplier = 1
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
				params.render_settings.alpha_multiplier = 1
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
	windows = windows,
	widgets = widgets,
	window_layouts = window_layouts,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
}
