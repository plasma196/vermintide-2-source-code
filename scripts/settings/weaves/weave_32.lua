return {
	wind = "death",
	wind_strength = 2,
	seed = 571238,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_mine_death",
			base_level_id = "dlc_scorpion_mine",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_32",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 789654, 
			system_seeds = {
				pickups = 156873,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 02, terror_event_name = "main_path_standard_chaos_small_short", percentage_spawn_offset = 3},
					{percentage = 05, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 15},
					
					{percentage = 18, terror_event_name = "main_path_theme_shields_chaos_medium", percentage_spawn_offset = 7},
					{percentage = 18, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 8},
					{percentage = 18, terror_event_name = "main_path_event_boss_chaos_troll", percentage_spawn_offset = 10},

					{percentage = 22, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 34, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = 08},
					{percentage = 34, terror_event_name = "main_path_theme_vanilla_chaos_short", percentage_spawn_offset = 08},
					{percentage = 34, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = 08},

					{percentage = 39, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 50, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 15},
					{percentage = 50, terror_event_name = "main_path_specials_aoe_mixed_long", percentage_spawn_offset = 12},
					{percentage = 50, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 10},
					
					{percentage = 60, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 60, terror_event_name = "main_path_standard_chaos_small_long", percentage_spawn_offset = 10},
					{percentage = 60, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = 10},

					{percentage = 65, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 85, terror_event_name = "main_path_standard_chaos_large_long", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_standard_beastmen_medium_long", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 13},
				},
				terror_event_trickle = "trickle_event_chaos_small"
			},
			spawning_seed = 2156845 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_castle_death",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 2065462, 
			system_seeds = {
				pickups = 7891215,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 165415, 
		}
	}
}
