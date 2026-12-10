return {
	wind = "life",
	wind_strength = 5,
	seed = 571238,
	objectives = {
		{
			display_name = "objective_destroy_doom_wheels_name",
			level_id = "dlc_scorpion_canyon_life",
			base_level_id = "dlc_scorpion_canyon",
			objective_type = "doom_wheels",
			terror_events = {
				"weave_spot_event_skaven_gutter_runner",
				"objective_event_beastmen",
			},
			objective_settings = {
				objective_lists = "weave_35",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_doom_wheels_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_beastmen_light",
			level_seed = 789654, 
			system_seeds = {
				pickups = 156873,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 15, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_specials_buff_beastmen_long", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 10},
					
					{percentage = 23, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 32},
					{percentage = 23, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 32},
					{percentage = 23, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 32},
					
					{percentage = 30, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 0},

					{percentage = 34, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 0},

					
					{percentage = 40, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 25},
					{percentage = 40, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 25},
					{percentage = 40, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 25},
					
					{percentage = 50, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 0},
					{percentage = 50, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 0},

					{percentage = 57, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 0},

					
					{percentage = 60, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 15},
					{percentage = 60, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 30},
					{percentage = 60, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 35},
					
					{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 0},

					{percentage = 75, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 0},
					
					{percentage = 85, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 10},
				},
				
			},
			spawning_seed = 2156845 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_temple_life",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 2065462, 
			system_seeds = {
				pickups = 7891215,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_04", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 165415, 
		}
	}
}
