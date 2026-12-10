local function player_stuck_cb()
	local level_key = Managers.state.game_mode:level_key()
	local player = Managers.player:local_player()

	if player and Unit.alive(player.player_unit) then
		Managers.telemetry_events:player_stuck(player, level_key)
	end
end

local tobii_contest_url = "https://vermintide2beta.com/?utm_medium=referral&utm_campaign=vermintide2beta&utm_source=ingame#challenge"

local leave_party_button_text = IS_XB1 and "leave_party_menu_button_name_xb1" or "leave_party_menu_button_name"
local disband_party_button_text = IS_XB1 and "disband_party_menu_button_name_xb1" or "disband_party_menu_button_name"
local quit_menu_button_text = IS_XB1 and "quit_menu_button_name_xb1" or "quit_menu_button_name_ps4"

local menu_layouts = {}

function demo_inverted_func()
	local input_service = Managers.input:get_service("Player")
	if IS_WINDOWS then
		local platform_key 			= "win32"
		local input_filters 		= input_service:get_active_filters(platform_key)
		local look_filter 			= input_filters.look
		local function_data			= look_filter.function_data
		return (function_data.filter_type == "scale_vector3") and "menu_invert_controls" or "menu_non_invert_controls"
	else
		local platform_key 			= PLATFORM
		local input_filters 		= input_service:get_active_filters(platform_key)
		local look_filter 			= input_filters.look_controller
		local function_data			= look_filter.function_data
		return (function_data.filter_type == "scale_vector3_xy_accelerated_x") and "menu_invert_controls" or "menu_non_invert_controls"

	end
end

local can_add_ingame_menu = function(params)
	local variable_name = "force_ingame_menu"
	return params[variable_name]
end

local can_add_versus_menu = function(params)
	return Managers.state.game_mode:game_mode_key() == "inn_vs" and can_add_ingame_menu(params)
end

local default_disable_for_mechanism = {
	adventure = {
		not_matchmaking = false,
		matchmaking = false,
		matchmaking_ready = true
	},
	versus = {
		not_matchmaking = false,
		matchmaking = false,
		matchmaking_ready = true
	},
	deus = {
		not_matchmaking = false,
		matchmaking = false,
		matchmaking_ready = true
	},
}

local disable_for_mechanism_versus_disabled = {
	adventure = {
		not_matchmaking = false,
		matchmaking = false,
		matchmaking_ready = true
	},
	versus = {
		not_matchmaking = true,
		matchmaking = true,
		matchmaking_ready = true
	},
	deus = {
		not_matchmaking = false,
		matchmaking = false,
		matchmaking_ready = true
	},
}

local HANDBOOK_OPTION = {
	transition = "hero_view",
	transition_state = "handbook",
	display_name = "tutorial_menu_header",
	fade = false,
	disable_for_mechanism = default_disable_for_mechanism,
	force_open = true,
	force_ingame_menu = true,
}

if IS_PS4 then
	menu_layouts = {
		in_menu = {
			alone = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			host = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = disband_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			client = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = leave_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			demo = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "restart_demo_hero_view", display_name = "menu_restart"},
				{
					transition = "demo_invert_controls",
					display_name = "menu_invert_controls",
					display_name_func = demo_inverted_func
				},
				{ transition = "return_to_demo_title_screen_hero_view", display_name = "menu_return_to_title_screen"}
			},
			offline = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			}
		},
		in_game = {
			alone = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			host = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = disband_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			client = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = leave_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			tutorial = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "options_menu", display_name = "options_menu_button_name"},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text}
			},
			demo = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "restart_demo_hero_view", display_name = "menu_restart"},
				{
					transition = "demo_invert_controls",
					display_name = "menu_invert_controls",
					display_name_func = demo_inverted_func
				},
				{ transition = "return_to_demo_title_screen_hero_view", display_name = "menu_return_to_title_screen"}
			},
			offline = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			}
		}
	}
	
elseif IS_XB1 then
	menu_layouts = {
		in_menu = {
			alone = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			host = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = disband_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			client = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = leave_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			demo = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "restart_demo_hero_view", display_name = "menu_restart"},
				{
					transition = "demo_invert_controls",
					display_name = "menu_invert_controls",
					display_name_func = demo_inverted_func
				},
				{ transition = "return_to_demo_title_screen_hero_view", display_name = "menu_return_to_title_screen"}
			},
			offline = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				
				
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			}
		},
		in_game = {
			alone = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			host = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = disband_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			client = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{
					transition = "console_friends_menu",
					display_name = "console_friends_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = leave_party_button_text, fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			},
			tutorial = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "options_menu", display_name = "options_menu_button_name"},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text}
			},
			demo = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "restart_demo_hero_view", display_name = "menu_restart"},
				{
					transition = "demo_invert_controls",
					display_name = "menu_invert_controls",
					display_name_func = demo_inverted_func
				},
				{ transition = "return_to_demo_title_screen_hero_view", display_name = "menu_return_to_title_screen"}
			},
			offline = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "return_to_title_screen_hero_view", display_name = quit_menu_button_text, fade = false }
			}
		}
	}
	
else
	menu_layouts = {
		in_menu = {
			alone = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view",
					transition_state = "overview",
					display_name = "inventory_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true,
					force_open = true,
					can_add_function = can_add_ingame_menu
				},









				{
					transition = "spoils_of_war",
					transition_state = "loot",
					display_name = "interact_loot",
					fade = true,
					disable_for_mechanism = disable_for_mechanism_versus_disabled,
					requires_player_unit = true,
					force_open = true,
					can_add_function = can_add_ingame_menu
				},
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "return_to_pc_menu_hero_view", display_name = "menu_return_to_title_screen", fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name", fade = false }
			},
			host = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view",
					transition_state = "overview",
					display_name = "inventory_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true,
					force_open = true,
					can_add_function = can_add_ingame_menu
				},









				{
					transition = "spoils_of_war",
					transition_state = "loot",
					display_name = "interact_loot",
					fade = true,
					disable_for_mechanism = disable_for_mechanism_versus_disabled,
					requires_player_unit = true,
					force_open = true,
					can_add_function = can_add_ingame_menu
				},
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = disband_party_button_text, fade = false },
				{ transition = "return_to_pc_menu_hero_view", display_name = "menu_return_to_title_screen", fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name", fade = false }
			},
			client = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view",
					transition_state = "overview",
					display_name = "inventory_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true,
					force_open = true,
					can_add_function = can_add_ingame_menu
				},









				{
					transition = "spoils_of_war",
					transition_state = "loot",
					display_name = "interact_loot",
					fade = true,
					disable_for_mechanism = disable_for_mechanism_versus_disabled,
					requires_player_unit = true,
					force_open = true,
					can_add_function = can_add_ingame_menu
				},
				HANDBOOK_OPTION,
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = leave_party_button_text, fade = false },
				{ transition = "return_to_pc_menu_hero_view", display_name = "menu_return_to_title_screen", fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name", fade = false }
			},
			demo = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "restart_demo", display_name = "menu_restart"},
				{
					transition = "demo_invert_controls",
					display_name = "menu_invert_controls",
					display_name_func = demo_inverted_func
				},
				{ transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		},
		in_game = {
			alone = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name", fade = false }
			},
			host = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = disband_party_button_text, fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name", fade = false }
			},
			client = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name", fade = false },
				
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{ transition = "leave_group_hero_view", display_name = leave_party_button_text, fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name", fade = false }
			},
			tutorial = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				
				{ transition = "options_menu", display_name = "options_menu_button_name"},
				{ transition = "leave_group_hero_view", display_name = "leave_game_menu_button_name", fade = false },
				{ transition = "quit_game_hero_view", display_name = "quit_menu_button_name"}
			},
			demo = {
				{ transition = "exit_menu", display_name = "return_to_game_button_name"},
				{ transition = "restart_demo", display_name = "menu_restart"},
				{ transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{ transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		}
	}
	
end

if GameSettingsDevelopment.use_global_chat and IS_WINDOWS then
	table.insert(menu_layouts.in_menu.host, 4, { transition = "chat_view", display_name = "chat_menu_button_name", fade = false } )
	table.insert(menu_layouts.in_menu.client, 4, { transition = "chat_view", display_name = "chat_menu_button_name", fade = false } )
	table.insert(menu_layouts.in_menu.alone, 4, { transition = "chat_view", display_name = "chat_menu_button_name", fade = false } )

	table.insert(menu_layouts.in_game.host, 4, { transition = "chat_view", display_name = "chat_menu_button_name", fade = false } )
	table.insert(menu_layouts.in_game.client, 4, { transition = "chat_view", display_name = "chat_menu_button_name", fade = false } )
	table.insert(menu_layouts.in_game.alone, 4, { transition = "chat_view", display_name = "chat_menu_button_name", fade = false } )
end

local full_access_layout = {
	
	{ 
		transition = "character_selection",
		transition_state = "character",
		display_name = "profile_menu_button_name",
		fade = true,
		disable_for_mechanism = {
			adventure = {
				not_matchmaking = false,
				matchmaking = false,
				matchmaking_ready = false
			},
			versus = {
				not_matchmaking = false,
				matchmaking = false,
				matchmaking_ready = false
			},
			deus = {
				not_matchmaking = false,
				matchmaking = false,
				matchmaking_ready = false
			},
		},
	},
	{
		transition = "hero_view",
		transition_state = "overview",
		display_name = "inventory_menu_button_name",
		fade = true,
		disable_for_mechanism = default_disable_for_mechanism,
		requires_player_unit = true,
		force_open = true,
		can_add_function = can_add_ingame_menu
	},
	{
		transition = "hero_view",
		transition_state = "overview",
		transition_sub_state = "talents",
		display_name = "hero_window_talents",
		fade = true,
		disable_for_mechanism = default_disable_for_mechanism,
		requires_player_unit = true,
		force_open = true,
		can_add_function = can_add_ingame_menu
	},
	{
		transition = "hero_view",
		transition_state = "overview",
		transition_sub_state = "cosmetics",
		display_name = "hero_window_cosmetics",
		fade = true,
		disable_for_mechanism = default_disable_for_mechanism,
		requires_player_unit = true,
		force_open = true,
		can_add_function = can_add_ingame_menu
	},
	{ transition = "hero_view", transition_state = "achievements", display_name = "achv_menu_achievements_category_title", fade = true, requires_player_unit = true },
	{
		transition = "start_menu_view",
		display_name = "main_menu",
		fade = false,
		requires_player_unit = true,
		disable_for_mechanism = default_disable_for_mechanism,
	},
	{
		transition = "options_menu",
		display_name = "options_menu_button_name",
		fade = true,
		disable_for_mechanism = default_disable_for_mechanism,
	},
	{
		transition = "console_friends_menu",
		display_name = "map_friend_button_tooltip",
		fade = true,
		disable_for_mechanism = default_disable_for_mechanism,
	},
	{ transition = "return_to_title_screen_hero_view", display_name = "menu_return_to_title_screen", fade = false },
	{ transition = "leave_group_hero_view", 		display_name = "leave_game_menu_button_name", fade = false },
	{ transition = "quit_game_hero_view", 		display_name = "quit_menu_button_name", fade = false },
}

return { 
	menu_layouts = menu_layouts,
	full_access_layout = full_access_layout,
}
