local settings = DLCSettings.morris

settings.level_settings = "levels/honduras_dlcs/morris/level_settings_morris"
settings.weighted_random_terror_events = {}
settings.missions = {
	deus_cursed_chest_defend = {
		mission_template_name = "simple",
		text = "deus_cursed_chest_defend",
		disable_rewards = true,
	},
	egg_of_tzeentch = {
		mission_template_name = "timed",
		ahead_peak_distance = 30,
		duration = 90, 
		alert_medium_timer = 45, 
		alert_high_timer = 15, 
		distance = 70,
		text = "egg_of_tzeentch_destroy",
		disable_rewards = true,
	},
	mutator_escape = {
		mission_template_name = "simple",
		text = "mutator_escape_message",
		disable_rewards = true,
	},
	town_survive_arena = {
		mission_template_name = "goal",
		text = "morris_town_survive_arena",
	},
	town_exit = {
		mission_template_name = "goal",
		text = "morris_town_exit",
	},
	mountain_survive_ritual = {
		mission_template_name = "goal",
		text = "morris_mountain_survive_ritual",
	},
	mountain_exit = {
		mission_template_name = "goal",
		text = "morris_mountain_exit",
	},
	mines_blow_up_gate = {
		mission_template_name = "collect",
		collect_amount = 3,
		text = "morris_mines_blow_up_gate",
	},
	mines_exit = {
		mission_template_name = "goal",
		text = "morris_mines_exit",
	},
	crag_complete_ritual = {
		mission_template_name = "goal",
		text = "morris_crag_complete_ritual",
	},
	crag_exit = {
		mission_template_name = "goal",
		text = "morris_crag_exit",
	},
	mordrek_start_winch = {
		mission_template_name = "goal",
		text = "morris_mordrek_start_winch",
	},
		mordrek_survive = {
		mission_template_name = "goal",
		text = "morris_mordrek_survive",
	},
	mordrek_exit = {
		mission_template_name = "goal",
		text = "morris_mordrek_exit",
	},
	bay_activate_bell = {
		mission_template_name = "goal",
		text = "morris_bay_activate_bell",
	},
	bay_survive_until_boat = {
		mission_template_name = "goal",
		text = "morris_bay_fight_horde",
	},
	bay_escape_via_boat = {
		mission_template_name = "goal",
		text = "morris_bay_hold_out_until_boat_arrives",
	},
	bay_survive_arena = {
		mission_template_name = "goal",
		text = "morris_bay_survive_arena",
	},
	bay_escape_arena = {
		mission_template_name = "goal",
		text = "morris_bay_escape_arena",
	},
	bay_survive_enemies = {
		mission_template_name = "goal",
		text = "morris_bay_survive_enemies",
	},
	bay_exit_bay = {
		mission_template_name = "goal",
		text = "morris_bay_exit_bay",
	},
	gorge_blow_gate = {
		mission_template_name = "collect",
		collect_amount = 3,
		text = "morris_gorge_blow_gate",
	},
	gorge_survive = {
		mission_template_name = "goal",
		text = "morris_gorge_survive",
	},

	gorge_exit_area = {
		mission_template_name = "goal",
		text = "gorge_exit_area",
	},
	snare_survive = {
		mission_template_name = "goal",
		text = "morris_snare_survive_the_throne_room",
	},
	snare_survive_town = {
		mission_template_name = "goal",
		text = "morris_snare_survive_the_town",
	},
	snare_survive_arena = {
		mission_template_name = "goal",
		text = "morris_snare_survive_the_arena",
	},
	snare_survive_farm = {
		mission_template_name = "goal",
		text = "morris_snare_survive_the_farm",
	},
	snare_survive_alley = {
		mission_template_name = "goal",
		text = "morris_snare_survive_the_alley",
	},
	snare_enter = {
		mission_template_name = "goal",
		text = "gorge_snare_enter_the_mines",
	},

	snare_exit = {
		mission_template_name = "goal",
		text = "gorge_snare_exit_the_gate",
	},
	snare_escape = {
		mission_template_name = "goal",
		text = "gorge_snare_escape_into_portal",
	},
	snare_findgate = {
		mission_template_name = "goal",
		text = "morris_snare_finddgate",
	},
	volcano_winch = {
		mission_template_name = "goal",
		text = "morris_volcano_pull_the_winch",
	},
	volcano_survive = {
		mission_template_name = "goal",
		text = "morris_volcano_survive",
	},
	volcano_escape = {
		mission_template_name = "goal",
		text = "morris_volcano_escape_into_portal",
	},
	citadel_arena_ascend_01 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_ascend_01",
	},
	citadel_arena_survive_01 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_survive_01",
	},
	citadel_arena_ascend_02 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_ascend_02",
	},
	citadel_arena_survive_02 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_survive_02",
	},
	citadel_arena_ascend_03 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_ascend_03",
	},
	citadel_arena_survive_03 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_survive_03",
	},
	citadel_arena_ascend_04 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_ascend_04",
	},
	citadel_arena_open_gate = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_open_gate",
	},
	citadel_arena_survive_04 = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_survive_04",
	},
	citadel_arena_exit = {
		mission_template_name = "goal",
		text = "morris_citadel_arena_exit",
	},
	bay_exit_boat = {
		mission_template_name = "goal",
		text = "morris_bay_exit_boat",
	},
	forest_escape = {
		mission_template_name = "goal",
		text = "morris_forest_escape_horde",
	},
	arena_ice_survive_01 = {
		mission_template_name = "goal",
		text = "morris_arena_ice_survive_01",
	},
	arena_ice_descend = {
		mission_template_name = "goal",
		text = "morris_arena_ice_descend",
	},
	arena_ice_survive_02 = {
		mission_template_name = "goal",
		text = "morris_arena_ice_survive_02",
	},
	arena_ice_end = {
		mission_template_name = "goal",
		text = "morris_arena_ice_end",
	},
	arena_cave_survive = {
		mission_template_name = "goal",
		text = "morris_arena_cave_survive",
	},
	arena_cave_end = {
		mission_template_name = "goal",
		text = "morris_arena_cave_end",
	},
	arena_ruin_survive = {
		mission_template_name = "goal",
		text = "morris_arena_ruin_survive",
	},
	arena_ruin_end = {
		mission_template_name = "goal",
		text = "morris_arena_ruin_end",
	},
	cursed_chest_challenge_stormvermin = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_stormvermin",
		disable_rewards = true,
	},
	cursed_chest_challenge_vermin_shielded = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_vermin_shielded",
		disable_rewards = true,
	},
	cursed_chest_challenge_plague_monks = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_plague_monks",
		disable_rewards = true,
	},
	cursed_chest_challenge_skaven_warpfire_thrower = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_skaven_warpfire_thrower",
		disable_rewards = true,
	},
	cursed_chest_challenge_skaven_ratling_gunner = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_skaven_ratling_gunner",
		disable_rewards = true,
	},
	cursed_chest_challenge_skaven_poison_wind_globadier = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_skaven_poison_wind_globadier",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_raider = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_raider",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_berzerker = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_berzerker",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_warrior = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_warrior",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_bulwark = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_bulwark",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_vortex_sorcerer = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_vortex_sorcerer",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_corruptor_sorcerer = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_corruptor_sorcerer",
		disable_rewards = true,
	},
	cursed_chest_challenge_skaven_rat_ogre = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_skaven_rat_ogre",
		disable_rewards = true,
	},
	cursed_chest_challenge_skaven_stormfiend = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_skaven_stormfiend",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_troll = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_troll",
		disable_rewards = true,
	},
	cursed_chest_challenge_chaos_spawn = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_chaos_spawn",
		disable_rewards = true,
	},
	cursed_chest_challenge_double_monster = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_double_monster",
		disable_rewards = true,
	},
	cursed_chest_challenge_beastmen_bestigor_bearer = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_beastmen_bestigor_bearer",
		disable_rewards = true,
	},
	cursed_chest_challenge_beastmen_horde_bearer = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_beastmen_horde_bearer",
		disable_rewards = true,
	},
	cursed_chest_challenge_beastmen_ungor_archer = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_beastmen_ungor_archer",
		disable_rewards = true,
	},
	cursed_chest_challenge_beastmen_bestigor = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_beastmen_bestigor",
		disable_rewards = true,
	},
	cursed_chest_challenge_beastmen_minotaur = {
		mission_template_name = "simple",
		text = "cursed_chest_challenge_beastmen_minotaur",
		disable_rewards = true,
	},
	arena_belakor_go_tower = {
		mission_template_name = "goal",
		text = "morris_arena_belakor_go_tower",
	},
	arena_belakor_destroy_loci = {
		mission_template_name = "goal",
		text = "morris_arena_belakor_destroy_loci",
	},
	arena_belakor_overload_statue = {
		mission_template_name = "goal",
		text = "morris_arena_belakor_overload_statue",
	},
	arena_belakor_escape = {
		mission_template_name = "goal",
		text = "morris_arena_belakor_escape",
	},
}
