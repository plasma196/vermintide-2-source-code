local windows = {
	game_mode = {
		name = "game_mode",
		class_name = "StartGameWindowGameMode",
	},
	adventure = {
		name = "adventure",
		class_name = "StartGameWindowAdventure",
	},
	adventure_settings = {
		name = "adventure_settings",
		class_name = "StartGameWindowAdventureSettings",
	},
	settings = {
		name = "settings",
		class_name = "StartGameWindowSettings",
	},
	mission = {
		name = "mission",
		class_name = "StartGameWindowMission",
	},
	mutator = {
		name = "mutator",
		class_name = "StartGameWindowMutator",
	},
	mutator_list = {
		name = "mutator_list",
		class_name = "StartGameWindowMutatorList",
	},
	mutator_grid = {
		name = "mutator_grid",
		class_name = "StartGameWindowMutatorGrid",
	},
	mutator_summary = {
		name = "mutator_summary",
		class_name = "StartGameWindowMutatorSummary",
	},
	difficulty = {
		name = "difficulty",
		class_name = "StartGameWindowDifficulty",
	},
	mission_selection = {
		name = "mission_selection",
		class_name = "StartGameWindowMissionSelection",
	},
	twitch_login = {
		name = "twitch_login",
		class_name = "StartGameWindowTwitchLogin",
	},
	twitch_game_settings = {
		name = "twitch_game_settings",
		class_name = "StartGameWindowTwitchGameSettings",
	},
	lobby_browser = {
		name = "lobby_browser",
		class_name = "StartGameWindowLobbyBrowser",
	},
	area_selection = {
		name = "area_selection",
		class_name = "StartGameWindowAreaSelection",
	},
	adventure_mode = {
		name = "adventure_mode",
		class_name = "StartGameWindowAdventureMode"
	},
	adventure_mode_settings = {
		name = "adventure_mode_settings",
		class_name = "StartGameWindowAdventureModeSettings"
	}
}

local window_layouts = {
	
	
	
	
	
	
	



















 
	{
		name = "adventure", 
		display_name = "start_game_window_adventure_title",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			game_mode = 1,
			adventure = 2,
			adventure_settings = 3,
		},
		icon_name = "options_button_icon_quickplay",
		background_icon_name = "menu_options_button_image_02",
		sound_event_enter = "play_gui_lobby_button_00_quickplay",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		save_data_table = "adventure",
		panel_sorting = 10,
	},
	{
		name = "custom_game",
		display_name = "start_game_window_specific_title",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			game_mode = 1,
			mission = 2,
			settings = 3,
		},
		icon_name = "options_button_icon_custom",
		background_icon_name = "menu_options_button_image_04",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		save_data_table = "custom",
		panel_sorting = 20,
	},
	{
		name = "heroic_deeds",
		display_name = "start_game_window_mutator_title",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			game_mode = 1,
			mutator = 2,
			mutator_list = 3,
		},
		icon_name = "options_button_icon_deed",
		background_icon_name = "menu_options_button_image_05",
		sound_event_enter = "play_gui_lobby_button_00_heroic_deed",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		save_data_table = "deeds",
		panel_sorting = 30,
	},
	{
		name = "twitch",
		display_name = "start_game_window_twitch",
		game_mode_option = true,
		close_on_exit = true,
		windows = {
			game_mode = 1,
			twitch_login = 2,
			twitch_game_settings = 3,
		},
		icon_name = "options_button_icon_twitch",
		background_icon_name = "menu_options_button_image_03",
		sound_event_enter = "play_gui_lobby_button_00_custom",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure") and overview:can_use_streaming()
		end,
		save_data_table = "twitch",
		panel_sorting = 40,
	},
	{
		name = "lobby_browser",
		display_name = "start_game_window_lobby_browser",
		reset_on_exit = true,
		close_on_exit = false,
		windows = {
			lobby_browser = 1,
		},
		icon_name = "lobby_browser_icon",
		sound_event_enter = "play_gui_lobby_button_00_lobby_browser",
		can_add_function = function(overview)
			return overview:is_in_mechanism("adventure")
		end,
		save_data_table = "lobby_browser",
	},
	{
		name = "difficulty_selection_adventure",
		close_on_exit = false,
		windows = {
			difficulty = 1,
		},
		sound_event_enter = "play_gui_lobby_button_01_difficulty",
		save_data_table = "adventure",
	},
	{
		name = "difficulty_selection_custom",
		display_name = "start_game_window_difficulty",
		close_on_exit = false,
		windows = {
			difficulty = 1,
		},
		sound_event_enter = "play_gui_lobby_button_01_difficulty",
		save_data_table = "custom",
	},
	{
		name = "difficulty_selection_twitch",
		display_name = "start_game_window_difficulty",
		close_on_exit = false,
		windows = {
			difficulty = 1,
		},
		sound_event_enter = "play_gui_lobby_button_01_difficulty",
		save_data_table = "twitch",
	},
	{
		name = "area_selection_custom",
		display_name = "start_game_window_mission",
		close_on_exit = false,
		windows = {
			area_selection = 1,
		},
		sound_event_enter = "play_gui_lobby_button_02_mission_select",
		save_data_table = "custom",
	},
	{
		name = "mission_selection_custom",
		close_on_exit = false,
		windows = {
			mission_selection = 1,
		},
		sound_event_enter = "play_gui_lobby_button_02_mission_select",
		save_data_table = "custom",
	},
	{
		name = "area_selection_twitch",
		display_name = "start_game_window_mission",
		close_on_exit = false,
		windows = {
			area_selection = 1,
		},
		sound_event_enter = "play_gui_lobby_button_02_mission_select",
		save_data_table = "twitch",
	},
	{
		name = "mission_selection_twitch",
		close_on_exit = false,
		windows = {
			mission_selection = 1,
		},
		sound_event_enter = "play_gui_lobby_button_02_mission_select",
		save_data_table = "twitch",
	},
	{
		name = "heroic_deed_selection",
		display_name = "start_game_window_mutator_desc",
		close_on_exit = false,
		windows = {
			mutator_grid = 1,
			mutator_summary = 3,
		},
		sound_event_enter = "play_gui_lobby_button_04_heroic_deed_select",
		save_data_table = "deeds",
	},
}

local mechanism_custom_game_settings = {
	adventure = {
		layout_name = "area_selection_custom",
		game_mode_type = "custom",
		difficulty_index_getter_name = "completed_level_difficulty_index",
	},
}

local mechanism_twitch_settings = {
	adventure = {
		layout_name = "area_selection_twitch",
		game_mode_type = "twitch",
		difficulty_index_getter_name = "completed_level_difficulty_index",
	},
}

local mechanism_quickplay_settings = {
	adventure = {
		layout_name = "difficulty_selection_adventure",
		game_mode_type = "adventure",
	},
}

local save_data_table_maps = {}

DLCUtils.map("start_game_window_layout", function(start_game_window_layout)
	local new_windows = start_game_window_layout.windows
	if new_windows then
		for name, window in pairs(new_windows) do
			windows[name] = window
		end
	end
	local new_window_layouts = start_game_window_layout.window_layouts
	if new_window_layouts then
		for i=1, #new_window_layouts do
			window_layouts[#window_layouts+1] = new_window_layouts[i]
		end
	end

	local dlc_mechanism_custom_game = start_game_window_layout.mechanism_custom_game
	if dlc_mechanism_custom_game then
		local mechanism_name = dlc_mechanism_custom_game.mechanism_name
		fassert(mechanism_custom_game_settings[mechanism_name] == nil, "Trying to set custom_game for the mechanism '%s' which is already set.", mechanism_name)
		mechanism_custom_game_settings[mechanism_name] = dlc_mechanism_custom_game
	end

	local dlc_mechanism_twitch = start_game_window_layout.mechanism_twitch
	if dlc_mechanism_twitch then
		local mechanism_name = dlc_mechanism_twitch.mechanism_name
		fassert(mechanism_twitch_settings[mechanism_name] == nil, "Trying to set twitch for the mechanism '%s' which is already set.", mechanism_name)
		mechanism_twitch_settings[mechanism_name] = dlc_mechanism_twitch
	end

	local dlc_mechanism_quickplay = start_game_window_layout.mechanism_quickplay
	if dlc_mechanism_quickplay then
		local mechanism_name = dlc_mechanism_quickplay.mechanism_name
		local layout_name = dlc_mechanism_quickplay.layout_name
		local game_mode_type = dlc_mechanism_quickplay.game_mode_type

		fassert(mechanism_quickplay_settings[mechanism_name] == nil, "Trying to set twitch for the mechanism '%s' which is already set.", mechanism_name)

		mechanism_quickplay_settings[mechanism_name] = {
			layout_name = layout_name,
			game_mode_type = game_mode_type,
		}
	end
end)

DLCUtils.merge("start_game_save_data_table_map", save_data_table_maps)

local HUGE = math.huge
table.sort(window_layouts, function(a, b)
	return (a.panel_sorting or HUGE) < (b.panel_sorting or HUGE)
end)

local MAX_ACTIVE_WINDOWS = 4
local MAX_ALIGNMENT_WINDOWS = 3

return {
	max_alignment_windows = MAX_ALIGNMENT_WINDOWS,
	max_active_windows = MAX_ACTIVE_WINDOWS,
	windows = windows,
	window_layouts = window_layouts,
	mechanism_custom_game_settings = mechanism_custom_game_settings,
	mechanism_twitch_settings = mechanism_twitch_settings,
	mechanism_quickplay_settings = mechanism_quickplay_settings,
	save_data_table_maps = save_data_table_maps,
}