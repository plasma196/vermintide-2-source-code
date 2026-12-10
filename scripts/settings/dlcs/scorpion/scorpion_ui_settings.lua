local settings = DLCSettings.scorpion

settings.start_game_windows = {
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_list",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_list_definitions",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_list_console_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_info",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_info_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_background",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_background_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_panel",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_panel_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_quickplay",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_quickplay_definitions",

	"scripts/ui/views/start_game_view/windows/start_game_window_weave_background_console",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_background_console_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_panel_console",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_weave_panel_console_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_weave_lobby_browser_console",
}

settings.start_game_window_layout = {
	windows = {
		weave_list = {
			name = "weave",
			class_name = "StartGameWindowWeaveList",
		},
		weave_info = {
			name = "weave_info",
			class_name = "StartGameWindowWeaveInfo",
		},
		weave_background = {
			name = "weave_background",
			class_name = "StartGameWindowWeaveBackground",
		},
		weave_panel = {
			name = "weave_panel",
			class_name = "StartGameWindowWeavePanel",
		},
		weave_quickplay = {
			name = "weave_quickplay",
			class_name = "StartGameWindowWeaveQuickplay",
		},
	},
	window_layouts = {
		{
			name = "weave",
			display_name = "start_game_window_ranked_weave_title",
			game_mode_option = true,
			close_on_exit = true,
			windows = {
				weave_background = 1,
				weave_panel = 2,
				weave_list = 3,
				weave_info = 4,
			},
			icon_name = "options_button_icon_event",
			background_icon_name = "button_image_09",
			save_data_table = "weave",
			can_add_function = function(overview)
				return overview:is_in_mechanism("weave")
			end,
			panel_sorting = 10,
		},
		{
			name = "weave_quickplay",
			display_name = "start_game_window_weave_quickplay_title",
			game_mode_option = true,
			close_on_exit = true,
			windows = {
				weave_background = 1,
				weave_panel = 2,
				weave_quickplay = 3,
			},
			icon_name = "options_button_icon_event",
			background_icon_name = "button_image_09",
			save_data_table = "weave",
			can_add_function = function(overview)
				return overview:is_in_mechanism("weave")
			end,
			panel_sorting = 20,
		},
	},
}

settings.start_game_window_layout_console = {
	windows = {
		weave_background = {
			name = "weave_background",
			class_name = "StartGameWindowWeaveBackgroundConsole",
		},
		weave_overview = {
			name = "weave_info",
			class_name = "StartGameWindowWeaveOverviewConsole",
		},
		weave_list = {
			name = "weave",
			class_name = "StartGameWindowWeaveList",
		},
		weave_info = {
			name = "weave_info",
			class_name = "StartGameWindowWeaveInfo",
		},
		weave_quickplay = {
			name = "weave_quickplay",
			class_name = "StartGameWindowWeaveQuickplay"
		},
		weave_panel = {
			name = "weave_panel",
			class_name = "StartGameWindowWeavePanelConsole",
		},
		weave_console_lobby_browser = {
			name = "weave_console_lobby_browser",
			class_name = "StartGameWindowWeaveLobbyBrowserConsole",
			ignore_alignment = true
		},
	},
	window_layouts = {
		{
			name = "weave_ranked",
			display_name = "start_game_window_ranked_weave_title",
			game_mode_option = true,
			close_on_exit = true,
			windows = {
				weave_panel = 1,
				weave_background = 2,
				weave_list = 3,
				weave_info = 4,
			},
			disable_function_name = "_weave_disable_function",
			can_add_function = function(overview)
				return overview:is_in_mechanism("weave")
			end,
			sound_event_enter = "play_gui_lobby_button_00_quickplay",
			save_data_table = "weave",
			panel_sorting = 10,
		},
		{
			name = "weave_quickplay",
			display_name = "start_game_window_weave_quickplay_title",
			game_mode_option = true,
			close_on_exit = true,
			windows = {
				weave_panel = 1,
				weave_background = 2,
				weave_quickplay = 3,
			},
			sound_event_enter = "play_gui_lobby_button_00_quickplay",
			disable_function_name = "_weave_disable_function",
			can_add_function = function(overview)
				return overview:is_in_mechanism("weave")
			end,
			save_data_table = "weave",
			panel_sorting = 20,
		},
		{
			name = "lobby_browser_weave",
			display_name = "start_game_window_lobby_browser",
			close_on_exit = true,
			windows = {
				weave_panel = 1,
				weave_background = 2,
				weave_console_lobby_browser = 3,
			},
			can_add_function = function(overview)
				return overview:is_in_mechanism("weave") and not IS_XB1
			end,
			sound_event_enter = "play_gui_lobby_button_00_lobby_browser",
			save_data_table = "lobby_browser",
			panel_sorting = 100,
		},
		{
			name = "weave_selection",
			windows = {
				weave_panel = 1,
				weave_background = 2,
				weave_list = 3,
				weave_info = 4,
			},
			sound_event_enter = "play_gui_lobby_button_00_quickplay",
			save_data_table = "weave",
		},
		{
			name = "difficulty_selection_weave_quick_play",
			close_on_exit = false,
			windows = {
				weave_panel = 1,
				weave_background = 2,
				difficulty = 3,
			},
			input_focus_window = "difficulty",
			sound_event_enter = "play_gui_lobby_button_00_custom",
			save_data_table = "weave",
		},
	},
}

settings.ingame_hud_components = {
	{
		class_name = "WeaveProgressUI",
		filename = "scripts/ui/hud_ui/weave_progress_ui",
		visibility_groups = {
			"game_mode_disable_hud",
			"dead",
			"alive",
		},
		validation_function = function()
			local game_mechanism = Managers.mechanism:game_mechanism()
			return game_mechanism:get_state() == "weave"
		end,

		use_hud_scale = true,
	},
	{
		class_name = "WeaveTimerUI",
		filename = "scripts/ui/hud_ui/weave_timer_ui",
		visibility_groups = {
			"game_mode_disable_hud",
			"dead",
			"alive",
		},
		validation_function = function()
			local game_mechanism = Managers.mechanism:game_mechanism()
			return game_mechanism:get_state() == "weave"
		end,

		use_hud_scale = true,
	},
}