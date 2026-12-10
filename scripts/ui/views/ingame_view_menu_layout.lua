local function player_stuck_cb()
	local level_key = Managers.state.game_mode:level_key()
	local player = Managers.player:local_player()

	if player and Unit.alive(player.player_unit) then
		Managers.telemetry_events:player_stuck(player, level_key)
	end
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

local tobii_contest_url = "https://vermintide2beta.com/?utm_medium=referral&utm_campaign=vermintide2beta&utm_source=ingame#challenge"

local leave_party_button_text = IS_XB1 and "leave_party_menu_button_name_xb1" or "leave_party_menu_button_name"
local disband_party_button_text = IS_XB1 and "disband_party_menu_button_name_xb1" or "disband_party_menu_button_name"
local quit_menu_button_text = IS_XB1 and "quit_menu_button_name_xb1" or "quit_menu_button_name_ps4"

local menu_layouts = {}

if IS_PS4 then
	menu_layouts = {
		in_menu = {
			alone = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			host = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = disband_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			client = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = leave_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			demo = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "restart_demo", display_name = "menu_restart"},
				{transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		},
		in_game = {
			alone = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			host = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = disband_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			client = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = leave_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			tutorial = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "options_menu", display_name = "options_menu_button_name"},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text}
			},
			demo = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "restart_demo", display_name = "menu_restart"},
				{transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		}
	}
	
elseif IS_XB1 then
	menu_layouts = {
		in_menu = {
			alone = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			host = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = disband_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			client = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = leave_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			demo = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "restart_demo", display_name = "menu_restart"},
				{transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		},
		in_game = {
			alone = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			host = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = disband_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			client = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = leave_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text, fade = false}
			},
			tutorial = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "options_menu", display_name = "options_menu_button_name"},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = quit_menu_button_text}
			},
			demo = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "restart_demo", display_name = "menu_restart"},
				{transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		}
	}
	
else
	menu_layouts = {
		in_menu = {
			alone = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen", fade = false},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			host = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = disband_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen", fade = false},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			client = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "character_selection",
					transition_state = "character",
					display_name = "profile_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
					requires_player_unit = true
				},
				{
					transition = "hero_view_force",
					transition_state = "overview",
					display_name = "interact_open_inventory_chest",
					fade = true,
					requires_player_unit = true
				},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = leave_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen", fade = false},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			demo = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "restart_demo", display_name = "menu_restart"},
				{transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"}
			}
		},
		in_game = {
			alone = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen", fade = false},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			host = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = disband_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen", fade = false},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			client = {
				{transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
				{
					transition = "options_menu",
					display_name = "options_menu_button_name",
					fade = true,
					disable_for_mechanism = default_disable_for_mechanism,
				},
				{transition = "leave_group", display_name = leave_party_button_text, fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen", fade = false},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			tutorial = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "options_menu", display_name = "options_menu_button_name"},
				{transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
				{transition = "return_to_title_screen", display_name = "menu_return_to_title_screen"},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
			},
			demo = {
				{transition = "exit_menu", display_name = "return_to_game_button_name"},
				{transition = "restart_demo", display_name = "menu_restart"},
				{transition = "demo_invert_controls", display_name = "menu_invert_controls"},
				{transition = "return_to_demo_title_screen", display_name = "menu_return_to_title_screen"},
				{transition = "quit_game_hero_view_legacy", display_name = "quit_menu_button_name", fade = false },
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
    {transition = "exit_menu", display_name = "return_to_game_button_name", fade = false},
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
        requires_player_unit = true
    },
    {transition = "start_menu_view", display_name = "start_menu_view", fade = true, requires_player_unit = true},
    {
        transition = "options_menu",
        display_name = "options_menu_button_name",
        fade = true,
		disable_for_mechanism = default_disable_for_mechanism,
    },
    {transition = "leave_group", display_name = "leave_game_menu_button_name", fade = false},
    {transition = "quit_game", display_name = "quit_menu_button_name", fade = false}
}


return { 
	menu_layouts = menu_layouts,
	full_access_layout = full_access_layout,
}