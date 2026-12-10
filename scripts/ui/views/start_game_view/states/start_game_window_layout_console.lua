




local windows = {
	panel = {
		name = "panel",
		class_name = "StartGameWindowPanelConsole",
		ignore_alignment = true,
	},
	background = {
		name = "background",
		class_name = "StartGameWindowBackgroundConsole",
		ignore_alignment = true,
	},
	custom_game_overview = {
		name = "custom_game_overview",
		class_name = "StartGameWindowCustomGameOverviewConsole",
		ignore_alignment = true,
	},
	adventure_overview = {
		name = "adventure_overview",
		class_name = "StartGameWindowAdventureOverviewConsole",
		ignore_alignment = true
	},
	additional_settings = {
		name = "additional_settings",
		class_name = "StartGameWindowAdditionalSettingsConsole",
		ignore_alignment = true
	},
	geheimnisnacht_map_list = {
		name = "geheimnisnacht_map_list",
		class_name = "StartGameWindowGeheimnisnachtEventMapList",
		ignore_alignment = true
	},
	mutator_overview = {
		name = "mutator_overview",
		class_name = "StartGameWindowHeroicDeedOverviewConsole",
		ignore_alignment = true
	},
	mutator_grid = {
		name = "mutator_grid",
		class_name = "StartGameWindowMutatorGridConsole",
		ignore_alignment = true
	},
	mutator_summary = {
		name = "mutator_summary",
		class_name = "StartGameWindowMutatorSummaryConsole",
		ignore_alignment = true
	},
	difficulty = {
		name = "difficulty",
		class_name = "StartGameWindowDifficultyConsole",
		ignore_alignment = true
	},
	mission_selection = {
		name = "mission_selection",
		class_name = "StartGameWindowMissionSelectionConsole",
		ignore_alignment = true
	},
	area_selection = {
		name = "area_selection",

		class_name = "StartGameWindowAreaSelectionConsoleV2", 
		ignore_alignment = true
	},
	twitch_overview = {
		name = "twitch_overview",
		class_name = "StartGameWindowTwitchOverviewConsole",
		ignore_alignment = true,
	},
	console_lobby_browser = {
		name = "console_lobby_browser",
		class_name = "StartGameWindowLobbyBrowserConsole",
		ignore_alignment = true
	},
}

local window_layouts = {
	{
		name = "adventure",
		display_name = "start_game_window_adventure_title",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			adventure_overview = 3,
		},
		input_focus_window = "adventure_overview",
		disable_function_name = "_adventure_disable_function",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		sound_event_enter = "play_gui_lobby_button_00_quickplay",
		save_data_table = "adventure",
		background_object_set = "quick_play",
		background_flow_event = "quick_play",
		panel_sorting = 10,
	},
	{
		name = "custom_game",
		display_name = "start_game_window_specific_title",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			custom_game_overview = 3,
			additional_settings = 4,
			geheimnisnacht_map_list = 5,
		},
		input_focus_window = "custom_game_overview",
		disable_function_name = "_custom_game_disable_function",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		sound_event_enter = "play_gui_lobby_button_00_custom",
		save_data_table = "custom",
		background_object_set = "custom_game",
		background_flow_event = "custom_game",
		panel_sorting = 20,
	},
	{
		name = "heroic_deeds",
		display_name = "start_game_window_mutator_title",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			mutator_overview = 3,
			mutator_summary = 4,
		},
		input_focus_window = "mutator_overview",
		disable_function_name = "_heroic_deed_disable_function",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		sound_event_enter = "play_gui_lobby_button_00_heroic_deed",
		save_data_table = "deeds",
		background_object_set = "deeds",
		background_flow_event = "deeds",
		panel_sorting = 30,
	},
	{
		name = "twitch",
		display_name = "start_game_window_twitch",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			twitch_overview = 3,
			geheimnisnacht_map_list = 4,
		},
		input_focus_window = "twitch_overview",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure") and overview:can_use_streaming()
		end,
		disable_function_name = "_streaming_disable_function",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		save_data_table = "custom",
		background_object_set = "twitch",
		background_flow_event = "twitch",
		panel_sorting = 40,
	},
	{
		name = "console_lobby_browser",
		display_name = "start_game_window_lobby_browser",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			console_lobby_browser = 3,
		},
		disable_function_name = "_lobby_browser_disable_function",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure") and not IS_XB1
		end,
		sound_event_enter = "play_gui_lobby_button_00_lobby_browser",
		save_data_table = "lobby_browser",
		background_object_set = "lobby_browser",
		background_flow_event = "lobby_browser",
		panel_sorting = 100,
	},
	{
		name = "difficulty_selection_adventure",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			difficulty = 3,
		},
		input_focus_window = "difficulty",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		save_data_table = "adventure",
	},
	{
		name = "difficulty_selection_custom",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			difficulty = 3,
		},
		input_focus_window = "difficulty",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		save_data_table = "custom",
	},
	{
		name = "area_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			area_selection = 3,
		},
		input_focus_window = "area_selection",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		save_data_table = "custom",
		return_to_top_level = true,
	},
	{
		name = "mission_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			mission_selection = 3,
		},
		input_focus_window = "mission_selection",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		save_data_table = "custom",
	},
	{
		name = "heroic_deed_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			mutator_grid = 3,
			mutator_summary = 4,
		},
		input_focus_window = "mutator_grid",
		sound_event_enter = "play_gui_lobby_button_04_heroic_deed_select",
		save_data_table = "deeds",
	},
}

local generic_input_actions = {
	default = {
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 4,
			input_action = "right_stick_press",
			description_text = "input_description_level_preferences",
			content_check_function = function()
				return PLATFORM == "xb1" and DLCSettings.quick_play_preferences
			end,
		},
		{
			priority = 5,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		},
	},
	default_custom_game = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 4,
			input_action = "right_stick_press",
			description_text = "input_description_additional_options",
		},
		{
			priority = 5,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		}
	},
	offline_custom_game = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	default_twitch = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 4,
			input_action = "special_1",
			description_text = "input_description_connect",
		},
		{
			priority = 5,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		}
	},
	default_twitch_connected = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 4,
			input_action = "special_1",
			description_text = "input_description_disconnect",
		},
		{
			priority = 5,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		}
	},
	default_twitch_client = {
		{
			priority = 1,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 2,
			input_action = "special_1",
			description_text = "input_description_connect",
		},
		{
			priority = 3,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		}
	},
	default_twitch_client_connected = {
		{
			priority = 1,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 2,
			input_action = "special_1",
			description_text = "input_description_disconnect",
		},
		{
			priority = 3,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		}
	},
	default_weave_quick_play = {
		{
			priority = 1,
			input_action = "d_horizontal",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},		
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 4,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		},
		{
			priority = 5,
			input_action = "trigger_cycle_next",
			description_text = "start_game_window_adventure_header",
		},
	},
	default_weave = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_select",
		},
		{
			priority = 2,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 3,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		},
		{
			priority = 4,
			input_action = "trigger_cycle_next",
			description_text = "start_game_window_adventure_header",
		},
	},
	default_weave_find_group = {
		{
			priority = 2,
			input_action = "back",
			description_text = "input_description_close",
		},
		{
			priority = 3,
			input_action = "show_gamercard",
			description_text = "map_friend_button_tooltip",
			content_check_function = function()
				return not IS_WINDOWS and not Managers.account:offline_mode()
			end
		}
	},
	select_difficulty = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_vertical",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_difficulty_buy = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_vertical",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 2,
				input_action = "confirm",
				description_text = "menu_weave_area_no_wom_button",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_difficulty_confirm = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_vertical",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 2,
				input_action = "confirm",
				description_text = "input_description_select",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_area_buy = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_horizontal",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 2,
				input_action = "confirm",
				description_text = IS_XB1 and "dlc1_4_input_description_storepage" or "buy_now",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_area_base = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_horizontal",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_area_confirm = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_horizontal",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 2,
				input_action = "confirm",
				description_text = "input_description_select",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_mission = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_pad",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_mission_confirm = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_pad",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 2,
				input_action = "confirm",
				description_text = "input_description_select",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
		},
	},
	select_heroic_deed = {
		ignore_generic_actions = true,
		actions = {
			{
				priority = 1,
				input_action = "d_pad",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 2,
				input_action = "confirm",
				description_text = "input_description_select",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_back",
			},
			{
				priority = 4,
				input_action = "right_stick_press",
				description_text = "input_description_mark_delete",
			},
			{
				priority = 5,
				input_action = "special_1",
				description_text = "input_description_delete_selection",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_clear_all",
			},
		},
	},
	play_available = {
		actions = {
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_play",
			},
		},
	},
	play_available_lock = {
		actions = {
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_play",
			},
			{
				priority = 7,
				input_action = "right_stick_press",
				description_text = "start_game_window_disallow_join",
			},
		},
	},
	search_available = {
		actions = {
			{
				priority = 6,
				input_action = "refresh",
				description_text = "lb_search",
			},
		},
	},
	cancel_matchmaking = {
		actions = {
			{
				priority = 6,
				input_action = "refresh",
				description_text = "cancel_matchmaking",
			},
		},
	},
	cancel_matchmaking_lock = {
		actions = {
			{
				priority = 6,
				input_action = "refresh",
				description_text = "cancel_matchmaking",
			},
			{
				priority = 7,
				input_action = "right_stick_press",
				description_text = "start_game_window_disallow_join",
			},
		},
	},
	set_next_weave_available = {
		actions = {
			{
				priority = 1,
				input_action = "refresh",
				description_text = "input_description_play",
			},
		},
	},
	play_available_set_next_weave_available = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_set_next_weave",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_play",
			},
		},
	},
	cancel_available_set_next_weave_available = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_set_next_weave",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "cancel_matchmaking",
			},
		},
	},
	set_next_weave_available = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_set_next_weave",
			},
		},
	},
	set_next_weave_available_lock = {
		actions = {
			{
				priority = 1,
				input_action = "refresh",
				description_text = "input_description_play",
			},
			{
				priority = 7,
				input_action = "right_stick_press",
				description_text = "start_game_window_disallow_join",
			},
		},
	},
	play_available_set_next_weave_available_lock = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_set_next_weave",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_play",
			},
			{
				priority = 7,
				input_action = "right_stick_press",
				description_text = "start_game_window_disallow_join",
			},
		},
	},
	cancel_available_set_next_weave_available_lock = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_set_next_weave",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "cancel_matchmaking",
			},
			{
				priority = 7,
				input_action = "right_stick_press",
				description_text = "start_game_window_disallow_join",
			},
		},
	},
	set_next_weave_available_lock = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_set_next_weave",
			},
			{
				priority = 7,
				input_action = "right_stick_press",
				description_text = "start_game_window_disallow_join",
			},
		},
	},
	default_lobby_browser = {
		{
			priority = 1,
			input_action = "left_stick",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 10,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	filter = {
		actions = {
			{
				priority = 2,
				input_action = "special_1",
				description_text = "menu_description_refresh",
			},
			{
				priority = 3,
				input_action = "left_stick_press",
				description_text = "lb_reset_filters",
			},
			{
				priority = 4,
				input_action = "right_stick_press",
				description_text = "input_description_filter",
			},
		},
	},
	join_filter = {
		actions = {
			{
				priority = 2,
				input_action = "special_1",
				description_text = "menu_description_refresh",
			},
			{
				priority = 3,
				input_action = "left_stick_press",
				description_text = "lb_reset_filters",
			},
			{
				priority = 4,
				input_action = "right_stick_press",
				description_text = "input_description_filter",
			},
			{
				priority = 5,
				input_action = "refresh",
				description_text = "join_menu_button_name",
			},
		},
	},
	set_filter = {
		actions = {
			{
				priority = 2,
				input_action = "confirm",
				description_text = "input_description_select",
			},
		},
	},
}

DLCUtils.merge("start_game_layout_console_generic_inputs", generic_input_actions)

local mechanism_custom_game_settings = {
	adventure = {
		layout_name = "area_selection",
		game_mode_type = "custom",
		difficulty_index_getter_name = "completed_level_difficulty_index",
	},
}

local mechanism_twitch_settings = {
	adventure = {
		layout_name = "area_selection",
		game_mode_type = "twitch",
		difficulty_index_getter_name = "completed_level_difficulty_index",
	},
}

local mechanism_quickplay_settings = {
	adventure = {
		layout_name = "area_selection",
		game_mode_type = "adventure",
	},
}

local save_data_table_maps = {}


DLCUtils.map("start_game_window_layout_console", function(start_game_window_layout_console)
	local new_windows = start_game_window_layout_console.windows
	if new_windows then
		for name, window in pairs(new_windows) do
			windows[name] = window
		end
	end
	local new_window_layouts = start_game_window_layout_console.window_layouts
	if new_window_layouts then
		for i=1, #new_window_layouts do
			window_layouts[#window_layouts+1] = new_window_layouts[i]
		end
	end

	local dlc_mechanism_custom_game = start_game_window_layout_console.mechanism_custom_game
	if dlc_mechanism_custom_game then
		local mechanism_name = dlc_mechanism_custom_game.mechanism_name
		fassert(mechanism_custom_game_settings[mechanism_name] == nil, "Trying to set custom_game for the mechanism '%s' which is already set.", mechanism_name)
		mechanism_custom_game_settings[mechanism_name] = dlc_mechanism_custom_game
	end
	local dlc_mechanism_twitch = start_game_window_layout_console.mechanism_twitch
	if dlc_mechanism_twitch then
		local mechanism_name = dlc_mechanism_twitch.mechanism_name
		fassert(mechanism_twitch_settings[mechanism_name] == nil, "Trying to set twitch for the mechanism '%s' which is already set.", mechanism_name)
		mechanism_twitch_settings[mechanism_name] = dlc_mechanism_twitch
	end
	local dlc_mechanism_quickplay = start_game_window_layout_console.mechanism_quickplay
	if dlc_mechanism_quickplay then
		local mechanism_name = dlc_mechanism_quickplay.mechanism_name
		fassert(mechanism_quickplay_settings[mechanism_name] == nil, "Trying to set twitch for the mechanism '%s' which is already set.", mechanism_name)
		mechanism_quickplay_settings[mechanism_name] = dlc_mechanism_quickplay
	end
end)

DLCUtils.merge("start_game_save_data_table_map_console", save_data_table_maps)

local HUGE = math.huge
table.sort(window_layouts, function(a, b)
	return (a.panel_sorting or HUGE) < (b.panel_sorting or HUGE)
end)

local video_resources = {}
for area_name, settings in pairs(AreaSettings) do
	local video_settings = settings.video_settings
	video_resources[area_name] = video_settings
end

local MAX_ACTIVE_WINDOWS = 5

return {
	max_active_windows = MAX_ACTIVE_WINDOWS,
	windows = windows,
	window_layouts = window_layouts,
	generic_input_actions = generic_input_actions,
	video_resources = video_resources,
	mechanism_custom_game_settings = mechanism_custom_game_settings,
	mechanism_twitch_settings = mechanism_twitch_settings,
	mechanism_quickplay_settings = mechanism_quickplay_settings,
	save_data_table_maps = save_data_table_maps,
}