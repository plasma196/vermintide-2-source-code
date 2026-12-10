



local settings = DLCSettings.gecko

settings.start_game_windows = {
	"scripts/ui/views/start_game_view/windows/start_game_window_event",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_event_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_event_settings",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_event_settings_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_event_overview_console",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_event_overview_console_definitions",
	"scripts/ui/views/start_game_view/windows/start_game_window_event_summary_console",
	"scripts/ui/views/start_game_view/windows/definitions/start_game_window_event_summary_console_definitions",
}
settings.start_game_window_layout = {
	windows = {
		event = {
			name = "event",
			class_name = "StartGameWindowEvent",
		},
		event_settings = {
			name = "event_settings",
			class_name = "StartGameWindowEventSettings",
		}
	},
	window_layouts = {
		{
			name = "event",
			display_name = "start_game_window_event_title",
			game_mode_option = true,
			close_on_exit = true,
			windows = {
				game_mode = 1,
				event = 2,
				event_settings = 3,
			},
			icon_name = "options_button_icon_event",
			can_add_function = function(overview)
				return overview:is_in_mechanism("adventure") and overview:is_weekly_event_active()
			end,
			background_icon_name = "button_image_09",
			sound_event_enter = "play_gui_lobby_button_00_quickplay",
			save_data_table = "event",
			panel_sorting = 50,
		},
		{
			name = "difficulty_selection_event",
			close_on_exit = false,
			windows = {
				difficulty = 1,
			},
			sound_event_enter = "play_gui_lobby_button_01_difficulty",
			save_data_table = "event",
		},
	},
}
settings.start_game_window_layout_console = {
	windows = {
		event_overview = {
			name = "event",
			class_name = "StartGameWindowEventOverviewConsole",
			ignore_alignment = true,
		},
		event_summary = {
			name = "mutator_summary",
			class_name = "StartGameWindowEventSummaryConsole",
			ignore_alignment = true
		},
	},
	window_layouts = {
		{
			name = "event",
			display_name = "start_game_window_event_title",
			game_mode_option = true,
			close_on_exit = true,
			windows = {
				panel = 1,
				background = 2,
				event_overview = 3,
				event_summary = 4,
			},
			input_focus_window = "event_overview",
			can_add_function = function(overview)
				return overview:is_in_mechanism("adventure") and overview:is_weekly_event_active()
			end,
			disable_function_name = "_event_disable_function",
			sound_event_enter = "play_gui_lobby_button_00_quickplay",
			save_data_table = "event",
			background_object_set = "weekly",
			background_flow_event = "weekly",
			panel_sorting = 50,
		},
		{
			name = "difficulty_selection_event",
			close_on_exit = false,
			windows = {
				panel = 1,
				background = 2,
				difficulty = 3,
			},
			input_focus_window = "difficulty",
			sound_event_enter = "play_gui_lobby_button_00_custom",
			save_data_table = "event",
		},
	}
}