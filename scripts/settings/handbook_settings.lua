







HandbookSettings = HandbookSettings or {}

HandbookSettings.outline = {
	{	display_name = "tutorials_progression_header",
		children = {
			{"mission_select"},
			{"equipment"},
			{"talents"},
			{"crafting"},
			{"new_career_unlocked"},
			{"game_modes"},
		},
	},
	{	display_name = "tutorials_basic_mechanics_header",
		children = {
			{"movement"},
			{"melee_attacks"},
			{"blocking"},
			{"dodging"},
			{"health_and_stamina_01", "health_and_stamina_02"},
			{"healing_01", "healing_02"},
			{"weapons_01", "weapons_02"},
			{"pushing_01", "pushing_02"},
			{"ranged_attacks_01", "ranged_attacks_02"},
			{"career_ability_01", "career_ability_02"},
			{"knockdowns_wounds_01", "knockdowns_wounds_02", "knockdowns_wounds_03"},
			{"hot_bar"},
			{"potions_01", "potions_02"},
		},
	},
	
	{	display_name = "tutorials_versus_header",
		children = {
			{"tutorial_introduction_01", "tutorial_introduction_02", "tutorial_introduction_03"},
			{"objectives_01", "objectives_02", "objectives_03"},
			{"pactsworn_movement_01", "pactsworn_movement_02"},
			{"ghost_mode_01", "ghost_mode_02"},
			{"poison_wind_globadier_01", "poison_wind_globadier_02"},
			{"tutorial_gutterrunner_01", "tutorial_gutterrunner_02", "tutorial_gutterrunner_03"},
			{"packmaster_01", "packmaster_02"},
			{"ratling_gunner_01", "ratling_gunner_02"},
			{"warpfire_thrower_01", "warpfire_thrower_03"},
			{"playing_as_monsters_01", "playing_as_monsters_02", "playing_as_monsters_03"},
			{"bile_troll_01", "bile_troll_02", "bile_troll_03"},
			{"tutorial_rat_ogre_01", "tutorial_rat_ogre_02", "tutorial_rat_ogre_03"},
			{"tutorial_hordeability_01", "tutorial_hordeability_02"},
			{"versus_tagging_01", "versus_tagging_02"},
		},
	},
	
}


local function gamepad_active()
	return Managers.input:is_device_active("gamepad")
end
local function not_gamepad_active()
	return not gamepad_active()
end

HandbookSettings.popups = {
	mission_select = {
		pages = {"mission_select"},
		triggers = {"start_game_menu_opened"},
		conditions = {"is_adventure_mechanism"}
	},
	equipment = {
		pages = {"equipment"},
		triggers = {"loot_menu_opened"},
	},
	talents = {
		pages = {"talents"},
		triggers = {"keep_menu_left"},
		conditions = {"has_unspent_talent_points"},
	},
	crafting = {
		pages = {"crafting"},
		triggers = {"keep_menu_left"},
		custom_condition = function(context)
			return context:get("player_level") >= 8
		end,
	},
	new_career_unlocked = {
		pages = {"new_career_unlocked"},
		triggers = {"keep_menu_left"},
		conditions = {"has_unlocked_non_dlc_career_for_current_hero"},
	},
	difficulty_unlocked_champion = {
		pages = {"difficulty_unlocked_champion"},
		triggers = {"start_game_menu_opened"},
		conditions = {"harder_unlocked"},
	},
	difficulty_unlocked_legend = {
		pages = {"difficulty_unlocked_legend"},
		triggers = {"start_game_menu_opened"},
		conditions = {"hardest_unlocked"},
	},
	difficulty_unlocked_cataclysm = {
		pages = {"difficulty_unlocked_cataclysm"},
		triggers = {"start_game_menu_opened"},
		conditions = {"cataclysm_unlocked"},
	},
	game_modes = {
		pages = {"game_modes"},
		triggers = {"keep_menu_left"},
		custom_condition = function(context)
			return context:get("player_level") >= 15
		end,
	},
	
	tutorial_introduction = {
		pages = {"tutorial_introduction_01","tutorial_introduction_02","tutorial_introduction_03"},
		triggers = {"keep_menu_left"},
		conditions = {"is_versus_mechanism"}
	},
	
}

HandbookSettings.pages = {
	
	
	
	
	mission_select = {
		display_name = "wom_tutorial_mission_select",
		
		{ type = "image", texture = "tutorial_mission_select_01" },
		{ type = "text", text = "tutorial_mission_select_text_01" },
	},

	
	equipment = {
		display_name = "hero_window_equipment",
		
		{ type = "image", texture = "tutorial_weapons_02" },
		{ type = "text", text = "tutorial_equipment_text_01" },
	},

	
	talents = {
		display_name = "hero_window_talents",
		
		{ type = "image", texture = "tutorial_talents_01" },
		{ type = "text", text = "tutorial_talents_text_01" },
	},

	
	crafting = {
		display_name = "hero_window_crafting",
		
		{ type = "image", texture = "tutorial_crafting_01" },
		{ type = "text", text = "tutorial_crafting_text_01" },
	},

	
	new_career_unlocked = {
		display_name = "tutorial_careers_header",
		
		{ type = "image", texture = "tutorial_careers_01" },
		{ type = "text", text = "tutorial_careers_text_01" },
	},

	
	difficulty_unlocked_champion = {
		display_name = "tutorial_difficulty_champion_header",
		
		{ type = "image", texture = "tutorial_difficulty_champion_01" },
		{ type = "text", text = "tutorial_difficulty_text_01" },
	},
	difficulty_unlocked_legend = {
		display_name = "tutorial_difficulty_legend_header",
		
		{ type = "image", texture = "tutorial_difficulty_legend_01" },
		{ type = "text", text = "tutorial_difficulty_text_01" },
	},
	difficulty_unlocked_cataclysm = {
		display_name = "tutorial_difficulty_cataclysm_header",
		
		{ type = "image", texture = "tutorial_difficulty_cataclysm_01" },
		{ type = "text", text = "tutorial_difficulty_text_02" },
	},

	
	game_modes = {
		display_name = "start_game_window_game_mode_header",
		
		{ type = "image", texture = "tutorial_game_modes_01" },
		{ type = "text", text = "tutorial_game_modes_text_01" },
	},



	

	
	movement = {
		display_name = "tutorial_movement_header",
		
		{ type = "video", path = "tutorial_movement_01" }, 
		{ type = "text", text = "tutorial_movement_text_01", condition_func = not_gamepad_active,
			inputs = { "move_forward", "move_left", "move_back", "move_right", "jump_1", "crouch" },
		},
		{ type = "text", text = "tutorial_movement_text_01", condition_func = gamepad_active,
			inputs = { "move_controller", "move_controller", "move_controller", "move_controller", "jump_1", "crouch" },
		},
	},
	
	melee_attacks = {
		display_name = "tutorial_melee_attacks_header",
		
		{ type = "video", path = "tutorial_melee_attacks_01" },
		{ type = "text", text = "tutorial_melee_attacks_text_01",
		inputs = { "action_one", "action_one" },
		},
	},

	
	blocking = {
		display_name = "tutorial_blocking_header",
		
		{ type = "video", path = "tutorial_blocking_01" },
		{ type = "text", text = "tutorial_blocking_text_01",
		inputs = { "action_two"},
		},
	},

	
	weapons_01 = {
		display_name = "tutorial_weapons_header",
		
		{ type = "video", path = "tutorial_weapons_01" },
		{ type = "text", text = "tutorial_weapons_text_01",
		inputs = { "wield_switch_1"},
		},
	},
	weapons_02 = {
		display_name = "tutorial_weapons_header",
		
		{ type = "image", texture = "tutorial_weapons_02" },
		{ type = "text", text = "tutorial_weapons_text_02"},
	},

	
	pushing_01 = {
		display_name = "tutorial_pushing_header",
		
		{ type = "video", path = "tutorial_push_01" },
		{ type = "text", text = "tutorial_pushing_text_01",
		inputs = {"action_one"},
		},
	},
	pushing_02 = {
		display_name = "tutorial_pushing_header",
		
		{ type = "video", path = "tutorial_push_02" },
		{ type = "text", text = "tutorial_pushing_text_02",
		inputs = {"action_one"},
		},
	},

	
	ranged_attacks_01 = {
		display_name = "tutorial_ranged_attacks_header",
		
		{ type = "video", path = "tutorial_ranged_attacks_01" },
		{ type = "text", text = "tutorial_ranged_attacks_text_01",
		inputs = {"action_one", "action_two"},
		},
	},
	ranged_attacks_02 = {
		display_name = "tutorial_ranged_attacks_header",
		
		{ type = "image", texture = "tutorial_ranged_attacks_02" },
		{ type = "text", text = "tutorial_ranged_attacks_text_02"},
	},

	
	career_ability_01 = {
		display_name = "tutorial_career_ability_header",
		
		{ type = "video", path = "tutorial_career_ability_01" },
		{ type = "text", text = "tutorial_career_ability_text_01", inputs = {"action_career"}, condition_func = not_gamepad_active },
		{ type = "text", text = "tutorial_career_ability_text_01", inputs = {"ability"}, condition_func = gamepad_active },
	},
	career_ability_02 = {
		display_name = "tutorial_career_ability_header",
		
		{ type = "image", texture = "tutorial_career_ability_02_console" }, 
		{ type = "text", text = "tutorial_career_ability_text_02"},
	},

	
	dodging = {
		display_name = "tutorial_dodging_header",
		
		{ type = "video", path = "tutorial_dodging_01" },
		{ type = "text", text = "tutorial_dodging_text_01", inputs = {"dodge_hold"}, condition_func = not_gamepad_active },
		{ type = "text", text = "tutorial_dodging_text_01", inputs = {"dodge_1"}, condition_func = gamepad_active },
	},

	
	healing_01 = {
		display_name = "tutorial_healing_header",
		
		{ type = "image", texture = "tutorial_healing_01" },
		{ type = "text", text = "tutorial_healing_text_01",
		inputs = {"action_one", "action_two"},
		},
	},
	healing_02 = {
		display_name = "tutorial_healing_header",
		
		{ type = "image", texture = "tutorial_healing_02" },
		{ type = "text", text = "tutorial_healing_text_02",
		inputs = {"action_one", "action_two"},
		},
	},

	
	health_and_stamina_01 = {
		display_name = "tutorial_health_stamina_header",
		
		{ type = "image", texture = "tutorial_health_and_stamina_01_console" }, 
		{ type = "text", text = "tutorial_health_stamina_text_01" },
	},
	health_and_stamina_02 = {
		display_name = "tutorial_health_stamina_header",
		
		{ type = "image", texture = "tutorial_health_and_stamina_02" },
		{ type = "text", text = "tutorial_health_stamina_text_02" },
	},

		
	knockdowns_wounds_01 = {
		display_name = "tutorial_knockdowns_wounds_header",
		
		{ type = "video", path = "tutorial_knockdowns_01" },
		{ type = "text", text = "tutorial_knockdowns_wounds_text_01",
		inputs = {"interact"},
		},
	},
	knockdowns_wounds_02 = {
		display_name = "tutorial_knockdowns_wounds_header",
		
		{ type = "image", texture = "tutorial_knockdowns_02" },
		{ type = "text", text = "tutorial_knockdowns_wounds_text_02" },
	},
	knockdowns_wounds_03 = {
		display_name = "tutorial_knockdowns_wounds_header",
		
		{ type = "video", path = "tutorial_knockdowns_03" },
		{ type = "text", text = "tutorial_knockdowns_wounds_text_03" },
	},

	
	hot_bar = {
		display_name = "tutorial_hot_bar_header",
		
		{ type = "image", texture = "tutorial_hot_bar_01_console", condition_func = function() return UIUtils.use_gamepad_hud_layout() end },
		{ type = "image", texture = "tutorial_hot_bar_01_pc", condition_func = function() return not UIUtils.use_gamepad_hud_layout() end },
		{ type = "text", text = "tutorial_hot_bar_text_01",
		inputs = {"wield_switch_1"},
		},
	},

	
	bombs_01 = {
		display_name = "tutorial_bombs_header",
		
		{ type = "video", path = "tutorial_bombs_01" },
		{ type = "text", text = "tutorial_bombs_text_01",
		inputs = {"action_one", "action_two"},
		},
	},
	bombs_02 = {
		display_name = "tutorial_bombs_header",
		
		{ type = "image", texture = "tutorial_bombs_02" },
		{ type = "text", text = "tutorial_bombs_text_02" },
	},

	
	potions_01 = {
		display_name = "tutorial_potions_header",
		
		{ type = "video", path = "tutorial_potions_01" },
		{ type = "text", text = "tutorial_potions_text_01",
		inputs = {"action_one", "action_two"},
		},
	},
	potions_02 = {
		display_name = "tutorial_potions_header",
		
		{ type = "image", texture = "tutorial_potions_02" },
		{ type = "text", text = "tutorial_potions_text_02" },
	},

	


	

	
	tutorial_introduction_01 = {
		display_name = "tutorial_introduction_header",
		
		{ type = "image", texture = "tutorial_introduction_01" },
		{ type = "text", text = "tutorial_introduction_text_01" },
	},
	tutorial_introduction_02 = {
		display_name = "tutorial_introduction_header",
		
		{ type = "image", texture = "tutorial_introduction_02" },
		{ type = "text", text = "tutorial_introduction_text_02" },
	},
	tutorial_introduction_03 = {
		display_name = "tutorial_introduction_header",
		
		{ type = "image", texture = "tutorial_introduction_03" },
		{ type = "text", text = "tutorial_introduction_text_03" },
	},

	
	loadouts_01 = {
		display_name = "tutorial_loadouts_header",
		
		{ type = "video", path = "tutorial_loadouts_01" },
		{ type = "text", text = "tutorial_loadouts_text_01" },
	},
	loadouts_02 = {
		display_name = "tutorial_loadouts_header",
		
		{ type = "image", texture = "tutorial_loadouts_02" },
		{ type = "text", text = "tutorial_loadouts_text_02" },
	},

	
	objectives_01 = {
		display_name = "tutorial_objectives_header",
		
		{ type = "image", texture = "tutorial_objectives_01" },
		{ type = "text", text = "tutorial_objectives_text_01" },
	},
	objectives_02 = {
		display_name = "tutorial_objectives_header",
		
		{ type = "image", texture = "tutorial_objectives_02" },
		{ type = "text", text = "tutorial_objectives_text_02" },
	},
	objectives_03 = {
		display_name = "tutorial_objectives_header",
		
		{ type = "image", texture = "tutorial_objectives_03" },
		{ type = "text", text = "tutorial_objectives_text_03" },
	},

	
	pactsworn_movement_01 = {
		display_name = "tutorial_pactsworn_movement_header",
		
		{ type = "video", path = "tutorial_pactsworn_movement_01" },
		{ type = "text", text = "tutorial_pactsworn_movement_text_01",
		inputs = { "move_forward", "move_left", "move_back", "move_right", "jump_1"},
		},
	},
	pactsworn_movement_02 = {
		display_name = "tutorial_pactsworn_movement_header",
		
		{ type = "video", path = "tutorial_pactsworn_movement_02" },
		{ type = "text", text = "tutorial_pactsworn_movement_text_02",
		inputs = {"interact"},
		},
	},

	
	ghost_mode_01 = {
		display_name = "tutorial_ghostmode_header",
		
		{ type = "video", path = "tutorial_ghost_mode_01" },
		{ type = "text", text = "tutorial_ghostmode_text_01",
		inputs = {"ghost_mode_exit"},
		},
	},
	ghost_mode_02 = {
		display_name = "tutorial_ghostmode_header",
		
		{ type = "image", texture = "tutorial_ghost_mode_02" },
		{ type = "text", text = "tutorial_ghostmode_text_02" },
	},

	
	poison_wind_globadier_01 = {
		display_name = "tutorial_poisonwindglobadier_header",
		
		{ type = "video", path = "tutorial_globadier_01" },
		{ type = "text", text = "tutorial_poisonwindglobadier_text_01",
			inputs = { "action_one" },
		},
	},
	poison_wind_globadier_02 = {
		display_name = "tutorial_poisonwindglobadier_header",
		
		{ type = "image", texture = "tutorial_globadier_02" },
		{ type = "text", text = "tutorial_poisonwindglobadier_text_02",},
	},
	
	
	
	
	
	
	

	
	tutorial_gutterrunner_01 = {
		display_name = "tutorial_gutterrunner_header",
		
		{ type = "video", path = "tutorial_gutter_runner_01" },
		{ type = "text", text = "tutorial_gutterrunner_text_01",
		inputs = { "action_one" },
		},
	},
	tutorial_gutterrunner_02 = {
		display_name = "tutorial_gutterrunner_header",
		
		{ type = "image", texture = "tutorial_gutter_runner_02" },
		{ type = "text", text = "tutorial_gutterrunner_text_02" },
	},
	tutorial_gutterrunner_03 = {
		display_name = "tutorial_gutterrunner_header",
		
		{ type = "video", path = "tutorial_gutter_runner_03" },
		{ type = "text", text = "tutorial_gutterrunner_text_03", inputs = {"weapon_reload"}, condition_func = not_gamepad_active },
		{ type = "text", text = "tutorial_gutterrunner_text_03", inputs = {"weapon_reload_input"}, condition_func = gamepad_active },
	},

	
	packmaster_01 = {
		display_name = "tutorial_packmaster_header",
		
		{ type = "video", path = "tutorial_packmaster_01" },
		{ type = "text", text = "tutorial_packmaster_text_01",
		inputs = { "action_one", "action_one"},
		},
	},
	packmaster_02 = {
		display_name = "tutorial_packmaster_header",
		
		{ type = "image", texture = "tutorial_packmaster_02" },
		{ type = "text", text = "tutorial_packmaster_text_02" },
	},

	
	ratling_gunner_01 = {
		display_name = "tutorial_ratling_gunner_header",
		
		{ type = "video", path = "tutorial_ratling_gunner_01" },
		{ type = "text", text = "tutorial_ratling_gunner_text_01", inputs = {"action_one", "weapon_reload"}, condition_func = not_gamepad_active },
		{ type = "text", text = "tutorial_ratling_gunner_text_01", inputs = {"action_one", "weapon_reload_input"}, condition_func = gamepad_active },
	},
	ratling_gunner_02 = {
		display_name = "tutorial_ratling_gunner_header",
		
		{ type = "image", texture = "tutorial_ratling_gunner_02" },
		{ type = "text", text = "tutorial_ratling_gunner_text_02" },
	},

	
	warpfire_thrower_01 = {
		display_name = "tutorial_warpfire_thrower_header",
		
		{ type = "video", path = "tutorial_warpfire_thrower_01" },
		{ type = "text", text = "tutorial_warpfire_thrower_text_01", inputs = {"action_one", "weapon_reload"}, condition_func = not_gamepad_active },
		{ type = "text", text = "tutorial_warpfire_thrower_text_01", inputs = {"action_one", "weapon_reload_input"}, condition_func = gamepad_active },
	},
	
	
	
	
	
	
	
	
	warpfire_thrower_03 = {
		display_name = "tutorial_warpfire_thrower_header",
		
		{ type = "image", texture = "tutorial_warpfire_thrower_03" },
		{ type = "text", text = "tutorial_warpfire_thrower_text_03" },
	},

	
	bile_troll_01 = {
		display_name = "tutorial_biletroll_header",
		
		{ type = "video", path = "tutorial_bile_troll_01" },
		{ type = "text", text = "tutorial_biletroll_text_01",
		inputs = { "action_one", "action_one" },
		},
	},
	bile_troll_02 = {
		display_name = "tutorial_biletroll_header",
		
		{ type = "video", path = "tutorial_bile_troll_02" },
		{ type = "text", text = "tutorial_biletroll_text_02",
		inputs = { "action_two" },
		},
	},
	bile_troll_03 = {
		display_name = "tutorial_biletroll_header",
		
		{ type = "image", texture = "tutorial_playable_monsters_01" },
		{ type = "text", text = "tutorial_biletroll_text_03" },
	},

	
	playing_as_monsters_01 = {
		display_name = "tutorial_playing_as_monsters_header",
		
		{ type = "image", texture = "tutorial_playable_monsters_01" },
		{ type = "text", text = "tutorial_playing_as_monsters_text_01" },
	},
	playing_as_monsters_02 = {
		display_name = "tutorial_playing_as_monsters_header",
		
		{ type = "image", texture = "tutorial_playable_monsters_01" },
		{ type = "text", text = "tutorial_playing_as_monsters_text_02" },
	},
	playing_as_monsters_03 = {
		display_name = "tutorial_playing_as_monsters_header",
		
		{ type = "video", path = "tutorial_playable_monsters_03" },
		{ type = "text", text = "tutorial_playing_as_monsters_text_03" },
	},

	
	versus_tagging_01 = {
		display_name = "tutorial_versus_tagging_header",
		
		{ type = "image", texture = "tutorial_tagging_01" },
		{ type = "text", text = "tutorial_versus_tagging_text_01",
		inputs = { "ping", "ping", "ping" },
		},
	},
	versus_tagging_02 = {
		display_name = "tutorial_versus_tagging_header",
		
		{ type = "image", texture = "tutorial_tagging_02" },
		{ type = "text", text = "tutorial_versus_tagging_text_02",
		inputs = { "ping", "ping" },
		},
	},

		
	tutorial_hordeability_01 = {
		display_name = "tutorial_hordeability_header",
		
		{ type = "video", path = "tutorial_horde_ability_01" },
		{ type = "text", text = "tutorial_hordeability_text_01",
		inputs = { "versus_horde_ability" },
		},
	},
	tutorial_hordeability_02 = {
		display_name = "tutorial_hordeability_header",
		
		{ type = "image", texture = "tutorial_horde_ability_02" },
		{ type = "text", text = "tutorial_hordeability_text_02" },
	},

	
	tutorial_rat_ogre_01 = {
		display_name = "tutorial_rat_ogre_header",
		
		{ type = "video", path = "tutorial_rat_ogre_01" },
		{ type = "text", text = "tutorial_rat_ogre_text_01",
		inputs = { "action_one", "action_one" }, },
	},
	tutorial_rat_ogre_02 = {
		display_name = "tutorial_rat_ogre_header",
		
		{ type = "video", path = "tutorial_rat_ogre_02" },
		{ type = "text", text = "tutorial_rat_ogre_text_02",
		inputs = { "action_two", }, },
	},
	tutorial_rat_ogre_03 = {
		display_name = "tutorial_rat_ogre_header",
		
		{ type = "image", texture = "tutorial_rat_ogre_03" },
		{ type = "text", text = "tutorial_rat_ogre_text_03" },
	},

	
	
	
	
	
	
	

}































