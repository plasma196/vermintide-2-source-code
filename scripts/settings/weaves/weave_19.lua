return {
	wind = "life",
	wind_strength = 4,
	seed = 548672,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_wall_life",
			base_level_id = "dlc_scorpion_wall", 
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_19",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_beastmen_light",
			level_seed = 734621, 
			system_seeds = {
				pickups = 350972,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 20, terror_event_name = "main_path_standard_chaos_small_short", percentage_spawn_offset = 10},
					{percentage = 20, terror_event_name = "main_path_theme_berzerkers_chaos_short", percentage_spawn_offset = 10},
					{percentage = 20, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 10},

					
					{percentage = 30, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 45, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 0},
					{percentage = 45, terror_event_name = "main_path_theme_armored_chaos_medium", percentage_spawn_offset = 0},
					{percentage = 45, terror_event_name = "main_path_specials_disablers_mixed_medium", percentage_spawn_offset = 10},

					
					{percentage = 60, terror_event_name = "main_path_specials_aoe_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 85, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_theme_shields_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_specials_aoe_mixed_medium", percentage_spawn_offset = 10},
					
					
				},
				terror_event_trickle = "trickle_event_chaos_medium"
			},
			spawning_seed = 8973420 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_life",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 54987, 
			system_seeds = {
				pickups = 2308954,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_04", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 903475, 
		}
	}
}