require("scripts/utils/colors")




local settings = DLCSettings.morris

settings.ui_views = {
	{
		mechanism_filter = { deus = true },
		name = "deus_cursed_chest",
		class_name = "DeusCursedChestView",
		only_in_inn = false,
		only_in_game = true,
		file = "scripts/ui/views/deus_menu/deus_cursed_chest_view",
		transitions = {
			deus_cursed_chest = function(self)
				self.current_view = "deus_cursed_chest"
			end,
		},
	},
	{
		mechanism_filter = { deus = true },
		name = "deus_debug_changelog_view",
		class_name = "DeusDebugChangelogView",
		only_in_inn = false,
		only_in_game = false,
		file = "scripts/ui/views/deus_menu/deus_debug_changelog_view",
		transitions = {
			deus_debug_changelog_view = function(self)
				self.current_view = "deus_debug_changelog_view"
			end,
		},
	},
}

settings.ingame_hud_components = {
	{
		class_name = "EnergyBarUI",
		filename = "scripts/ui/hud_ui/energy_bar_ui",
		visibility_groups = {
			"alive",
		},

		use_hud_scale = true,
	},
}

settings.ui_end_screens = {
	deus_victory = {
		file_name = "scripts/ui/views/end_screens/deus_victory_end_screen_ui",
		class_name = "DeusVictoryEndScreenUI",
	},
}

settings.ui_materials = {
	"materials/ui/ui_1080p_morris_single_textures",
}

settings.start_game_windows = {
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_panel",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_background",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_quickplay",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_custom_game",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_twitch",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_lobby_browser",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_additional_settings",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_chaos_god_information",
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_weekly_event",
	
	"scripts/ui/dlc_morris/views/start_game_view/windows/start_game_window_deus_journey_selection",
}

settings.start_game_save_data_table_map = {
	deus = {
		adventure = "deus_quickplay",
		difficulty_selection_adventure = "deus_quickplay",
		custom = "deus_custom",
		difficulty_selection_custom = "deus_custom",
		twitch = "deus_twitch",
		difficulty_selection_twitch = "deus_twitch",
	},
}
local deus_save_data_table_map = settings.start_game_save_data_table_map.deus

settings.start_game_save_data_table_map_console = table.clone(settings.start_game_save_data_table_map)
local deus_save_data_table_map_console = settings.start_game_save_data_table_map_console.deus
deus_save_data_table_map_console.twitch = "deus_custom"
deus_save_data_table_map_console.difficulty_selection_twitch = "deus_custom"






settings.start_game_window_layout_console = {
	windows = {
		deus_background = {
			name = "deus_background",
			class_name = "StartGameWindowDeusBackground",
		},
		deus_panel = {
			name = "deus_panel",
			class_name = "StartGameWindowDeusPanel",
		},
		deus_quickplay = {
			name = "deus_quickplay",
			class_name = "StartGameWindowDeusQuickplay",
		},
		deus_custom_game = {
			name = "deus_custom_game",
			class_name = "StartGameWindowDeusCustomGame",
		},
		deus_twitch = {
			name = "deus_twitch",
			class_name = "StartGameWindowDeusTwitch",
		},
		deus_lobby_browser = {
			name = "deus_lobby_browser",
			class_name = "StartGameWindowDeusLobbyBrowser",
		},
		
		deus_selection_journey = {
			name = "deus_selection_journey",
			class_name = "StartGameWindowDeusJourneySelection",
		},
		deus_additional_settings = {
			name = "deus_additional_settings",
			class_name = "StartGameWindowDeusAdditionalSettings",
			parent_window_name = "deus_custom_game",
			ignore_alignment = true
		},
		deus_chaos_god_information = {
			name = "deus_chaos_god_information",
			class_name = "StartGameWindowDeusChaosGodInformation",
			ignore_alignment = true,
		},
		deus_weekly_event = {
			name = "deus_weekly_event",
			class_name = "StartGameWindowDeusWeeklyEvent",
			ignore_alignment = true,
		},
	},
	window_layouts = {
		{
			name = "deus_quickplay",
			display_name = "start_game_window_adventure_title",
			game_mode_option = true,
			windows = {
				deus_panel = 1,
				deus_background = 2,
				deus_quickplay = 3,
			},
			input_focus_window = "deus_quickplay",
			disable_function_name = "_deus_quickplay_disable_function",
			can_add_function = function(overview)
				return overview:is_in_mechanism("deus")
			end,
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.custom,
			close_on_exit = true,
			background_object_set = "quick_play_chaos_wastes",
			background_flow_event = "quick_play_chaos_wastes",
			panel_sorting = 10,
		},
		{
			name = "deus_custom_game",
			display_name = "start_game_window_specific_title",
			game_mode_option = true,
			windows = {
				deus_panel = 1,
				deus_background = 2,
				deus_custom_game = 3,
				deus_additional_settings = 4,
				deus_chaos_god_information = 5,
			},
			input_focus_window = "deus_custom_game",
			disable_function_name = "_deus_custom_disable_function",
			can_add_function = function(overview)
				return overview:is_in_mechanism("deus")
			end,
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.custom,
			close_on_exit = true,
			background_object_set = "custom_game_chaos_wastes",
			background_flow_event = "custom_game_chaos_wastes",
			panel_sorting = 20,
		},
		{
			name = "deus_twitch",
			display_name = "start_game_window_twitch",
			game_mode_option = true,
			windows = {
				deus_panel = 1,
				deus_background = 2,
				deus_twitch = 3,
				deus_chaos_god_information = 5,
			},
			input_focus_window = "deus_twitch",
			can_add_function = function(overview)
				return overview:is_in_mechanism("deus") and overview:can_use_streaming()
			end,
			disable_function_name = "_streaming_disable_function",
			should_draw_god_info = function(ingame_ui_context)
				return ingame_ui_context.is_server
			end,
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.twitch,
			close_on_exit = true,
			background_object_set = "twitch_chaos_wastes",
			background_flow_event = "twitch_chaos_wastes",
			panel_sorting = 30,
		},
		{
			name = "deus_weekly_event",
			display_name = "cw_weekly_expedition_name_long",
			game_mode_option = true,
			windows = {
				deus_panel = 1,
				deus_background = 2,
				deus_weekly_event = 3,
			},
			input_focus_window = "deus_weekly_event",
			can_add_function = function(overview)
				local offline_mode = Managers.account:offline_mode()
				if offline_mode then
					return false
				end

				local live_event_interface = Managers.backend:get_interface("live_events")
				local game_mode_data = live_event_interface:get_weekly_chaos_wastes_game_mode_data()
				
				return overview:is_in_mechanism("deus") and not table.is_empty(game_mode_data)
			end,
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.twitch,
			close_on_exit = true,
			background_object_set = "custom_game_chaos_wastes",
			background_flow_event = "custom_game_chaos_wastes",
			panel_sorting = 25,
		},
		{
			name = "deus_lobby_browser",
			display_name = "start_game_window_lobby_browser",
			close_on_exit = true,
			windows = {
				deus_panel = 1,
				deus_background = 2,
				deus_lobby_browser = 3,
			},
			can_add_function = function(overview)
				return overview:is_in_mechanism("deus") and not IS_XB1
			end,
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.lobby_browser,
			background_object_set = "lobby_browser_chaos_wastes",
			background_flow_event = "lobby_browser_chaos_wastes",
			panel_sorting = 100,
		},
		
		{
			name = "deus_selection_journey_layout",
			windows = {
				panel = 1,
				background = 2,
				deus_selection_journey = 3,
			},
			input_focus_window = "deus_selection_journey",
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.custom,
		},
		{
			name = "deus_selection_journey_layout_twitch",
			windows = {
				panel = 1,
				background = 2,
				deus_selection_journey = 3,
			},
			input_focus_window = "deus_selection_journey",
			sound_event_enter = "hud_morris_start_menu_category",
			save_data_table = deus_save_data_table_map_console.twitch,
		},
	},
	mechanism_custom_game = {
		mechanism_name = "deus",
		layout_name = "deus_selection_journey_layout",
		game_mode_type = "deus_custom",
		difficulty_index_getter_name = "completed_journey_difficulty_index",
	},
	mechanism_twitch = {
		mechanism_name = "deus",
		layout_name = "deus_selection_journey_layout_twitch",
		game_mode_type = "deus_twitch",
		difficulty_index_getter_name = "completed_journey_difficulty_index",
	},
	mechanism_quickplay = {
		mechanism_name = "deus",
		layout_name = "deus_selection_journey_layout_quickplay",
		game_mode_type = "deus_quickplay",
	},
}

settings.breed_textures = {
	chaos_greed_pinata = "unit_frame_portrait_enemy_sphere"
}

settings.chest_upgrade_score_topics = {
	deus = {
		{
			name = "game_won",
			texture = "loot_mutator_icon_06",
			display_name = "end_screen_chest_view_mission_completed",
		},
		{
			name = "quickplay",
			texture = "loot_mutator_icon_03",
			display_name = "end_screen_chest_view_quickplay_bonus",
		},
		{
			name = "cursed_chests_purified",
			texture = "morris_loot_objective_icon_01",
			display_name = "end_screen_chest_view_cursed_chests_purified",
		},
		{
			name = "cursed_levels_completed",
			texture = "morris_loot_objective_icon_02",
			display_name = "end_screen_chest_view_cursed_levels_completed",
		},
		{
			name = "coin_chests_collected",
			texture = "morris_loot_objective_icon_03",
			display_name = "end_screen_chest_view_coin_chests_collected",
		},
		{
			name = "max_random_score",
			texture = "loot_mutator_icon_04",
			display_name = "end_screen_chest_view_random_bonus",
		},
	},
}

settings.controller_settings = {
	IngameMenuKeymaps = {
		win32 = {
			hotkey_deus_inventory = { "keyboard", 	"i", 	"held" },
		},
		xb1 = {
			hotkey_deus_inventory = { "gamepad", 	"d_down",	"pressed" },
		},
		ps4 = {
			hotkey_deus_inventory = { "gamepad", 	"down", 	"pressed" },
		},
		ps_pad = {
			hotkey_deus_inventory = { "ps_pad", 	"down", 	"pressed" },
		},
	},
}

settings.portrait_materials = {
	"materials/ui/ui_1080p_morris_single_textures",
}

settings.inventory_consumable_slot_colors = {
	potion_liquid_bravado_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_vampiric_draught_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_moot_milk_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_friendly_murderer_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_killer_in_the_shadows_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_pockets_full_of_bombs_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_hold_my_beer_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
	potion_poison_proof_01 = Colors.get_color_table_with_alpha("deus_potion", 255),
}

settings.ui_settings = {
	deus = {
		show_coin_pickup_in_chat = false,
	}
}

settings.start_game_layout_console_generic_inputs = {
	deus_default = {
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
				description_text = "input_description_close",
			},
		},
	},
	deus_default_buy = {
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
				description_text = "menu_weave_area_no_wom_button",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_close",
			},
		},
	},
	deus_default_play = {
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
				input_action = "refresh",
				description_text = "input_description_play",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_close",
			},
		},
	},

	deus_select_difficulty = {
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
				description_text = "input_description_close",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_play",
			},
		},
	},
	deus_select_difficulty_buy = {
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
				description_text = "menu_weave_area_no_wom_button",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_close",
			},
		},
	},
	deus_play_available = {
		actions = {
			{
				priority = 1,
				input_action = "d_pad",
				ignore_keybinding = true,
				description_text = "input_description_navigate",
			},
			{
				priority = 6,
				input_action = "refresh",
				description_text = "input_description_play",
			},
		},
	},
	default_deus_custom_game = {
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
			},
		}
	},
	default_deus_custom_game_play = {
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
				input_action = "refresh",
				description_text = "input_description_play",
			},
			{
				priority = 4,
				input_action = "back",
				description_text = "input_description_close",
			},
			{
				priority = 5,
				input_action = "right_stick_press",
				description_text = "input_description_additional_options",
			},
			{
				priority = 6,
				input_action = "show_gamercard",
				description_text = "map_friend_button_tooltip",
				content_check_function = function()
					return not IS_WINDOWS and not Managers.account:offline_mode()
				end
			},
		}
	},
		default_deus_custom_game_buy = {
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
				description_text = "menu_weave_area_no_wom_button",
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
			},
		}
	},
	default_deus_custom_game_offline = {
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
				description_text = "input_description_close",
			},
		},
	},
	default_deus_custom_game_offline_buy = {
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
				description_text = "menu_weave_area_no_wom_button",
			},
			{
				priority = 3,
				input_action = "back",
				description_text = "input_description_close",
			},
		},
	},
	default_deus_custom_game_offline_play = {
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
				input_action = "refresh",
				description_text = "input_description_play",
			},
			{
				priority = 4,
				input_action = "back",
				description_text = "input_description_close",
			},
		},
	},
	deus_default_twitch = {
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
	deus_twitch_buy_connected = {
		{
			priority = 1,
			input_action = "d_pad",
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
	deus_twitch_buy = {
		{
			priority = 1,
			input_action = "d_pad",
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
	deus_default_twitch_connected = {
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
	deus_default_twitch_client = {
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
	deus_default_twitch_client_connected = {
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
}
