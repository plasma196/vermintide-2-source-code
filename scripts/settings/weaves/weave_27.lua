return {
	wind = "life",
	wind_strength = 2,
	seed = 23094,
	objectives = {
		{
			display_name = "objective_sockets_name",
			level_id = "dlc_scorpion_river_life",
			base_level_id = "dlc_scorpion_river",
			objective_type = "sockets",
			terror_events = {
				"capture_point_1_event_small",
				"weave_spot_event_skaven_specials_small",
				"weave_spot_event_skaven_specials_medium",
				"weave_spot_event_boss_minotaur_nodelay",
				"objective_event_beastmen",
				"objective_specials_raid",
			},
			objective_settings = {
				objective_lists = "weave_27",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_sockets_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 45982256, 
			system_seeds = {
				pickups = 239840,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 2, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 5},

					{percentage = 22, terror_event_name = "main_path_specials_aoe_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 22, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 22, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 25},

					{percentage = 28, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 5},

					{percentage = 57, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 15},
					{percentage = 57, terror_event_name = "main_path_theme_shields_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 57, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 15},

					{percentage = 67, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 74, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 74, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					{percentage = 74, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 20},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 452354 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_life",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 795483, 
			system_seeds = {
				pickups = 908340,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "eshin_swarm", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 450982, 
		}
	}
}