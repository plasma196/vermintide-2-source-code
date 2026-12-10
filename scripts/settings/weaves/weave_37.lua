return {
	wind = "fire",
	wind_strength = 2,
	seed = 45654,
	objectives = {
		{
			display_name = "objective_destroy_doom_wheels_name",
			level_id = "dlc_scorpion_mine_fire",
			base_level_id = "dlc_scorpion_mine",
			objective_type = "doom_wheels",
			terror_events = {
				"weave_spot_event_boss_stormfiend",
				"weave_spot_event_boss_rat_ogre",
				"capture_point_1_event_medium",
				"capture_point_2_event",
			},
			objective_settings = {
				objective_lists = "weave_37",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_doom_wheels_start",
			end_zone_name = "end_zone_01",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 1896357, 
			system_seeds = {
				pickups = 118466,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 17, terror_event_name = "main_path_standard_skaven_large_long", percentage_spawn_offset = 10},
					{percentage = 17, terror_event_name = "main_path_theme_armored_skaven_long", percentage_spawn_offset = 10},
					{percentage = 17, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 10},
	
					
					{percentage = 30, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 43, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 0},
					{percentage = 43, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 0},
					{percentage = 43, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 20},
					
					{percentage = 72, terror_event_name = "main_path_standard_chaos_large_long", percentage_spawn_offset = 15},
					{percentage = 72, terror_event_name = "main_path_theme_armored_chaos_long", percentage_spawn_offset = 15},
					{percentage = 72, terror_event_name = "main_path_specials_disablers_chaos_long", percentage_spawn_offset = 15},
	
					
					{percentage = 85, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 216384 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_fire",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 1268425, 
			system_seeds = {
				pickups = 9826648,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 11854541, 
		}
	}
}