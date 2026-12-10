return {
	wind = "death",
	wind_strength = 1,
	seed = 548672,
	objectives = {
		{
			display_name = "objective_destroy_doom_wheels_name",
			level_id = "dlc_scorpion_rubble_death",
			base_level_id = "dlc_scorpion_rubble",
			objective_type = "doom_wheels",
			terror_events = {
				"weave_spot_event_boss_stormfiend",
				"weave_spot_event_boss_chaos_spawn",
				"capture_point_1_event_medium",
				"objective_specials_raid",
			},
			objective_settings = {
				objective_lists = "weave_16"
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_doom_wheels_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_chaos",
			level_seed = 734621, 
			system_seeds = {
				pickups = 350972,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 7, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 25},
					{percentage = 7, terror_event_name = "main_path_standard_beastmen_medium_long", percentage_spawn_offset = 20},
					{percentage = 7, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = 15},

					{percentage = 10, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 35, terror_event_name = "main_path_specials_aoe_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 35, terror_event_name = "main_path_theme_berzerkers_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 35, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 10},

					{percentage = 40, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					{percentage = 50, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 57, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 15},
					{percentage = 57, terror_event_name = "main_path_theme_shields_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 57, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 15},

					{percentage = 74, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 74, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					{percentage = 74, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 20},

					{percentage = 80, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_chaos_small"
			},
			spawning_seed = 8973420 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_death",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 54987, 
			system_seeds = {
				pickups = 2308954,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "warriors_and_ratling_gunners", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 903475, 
		}
	}
}