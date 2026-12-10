return {
	wind = "heavens",
	wind_strength = 5,
	seed = 23094,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_alleys_heavens",
			base_level_id = "dlc_scorpion_alleys",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_10",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave_light",
			level_seed = 45982256, 
			system_seeds = {
				pickups = 239840,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 10, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 0},
					{percentage = 10, terror_event_name = "main_path_event_boss_chaos_spawn", percentage_spawn_offset = 60},
					{percentage = 10, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = -5},

					
					{percentage = 20, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 25, terror_event_name = "main_path_standard_chaos_large_long", percentage_spawn_offset = 20},
					{percentage = 25, terror_event_name = "main_path_theme_armored_chaos_long", percentage_spawn_offset = 20},
					{percentage = 25, terror_event_name = "main_path_specials_aoe_chaos_long", percentage_spawn_offset = 20},
					
					{percentage = 40, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = -10},
					{percentage = 40, terror_event_name = "main_path_theme_shields_chaos_medium", percentage_spawn_offset = 0},
					{percentage = 40, terror_event_name = "main_path_standard_chaos_small_medium", percentage_spawn_offset = -10},

					
					{percentage = 50, terror_event_name = "main_path_specials_aoe_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 53, terror_event_name = "main_path_standard_chaos_large_long", percentage_spawn_offset = 20},
					{percentage = 53, terror_event_name = "main_path_theme_berzerkers_chaos_long", percentage_spawn_offset = 20},
					{percentage = 53, terror_event_name = "main_path_specials_disablers_chaos_long", percentage_spawn_offset = 20},
					
					{percentage = 70, terror_event_name = "main_path_theme_armored_chaos_long", percentage_spawn_offset = 20},
					{percentage = 70, terror_event_name = "main_path_specials_aoe_skaven_long", percentage_spawn_offset = 20},
					{percentage = 70, terror_event_name = "main_path_standard_chaos_medium_long", percentage_spawn_offset = 20},

					
					{percentage = 75, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_05"
			},
			spawning_seed = 452354 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_heavens",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 795483, 
			system_seeds = {
				pickups = 908340,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "fire_bosses", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 450982, 
		}
	}
}