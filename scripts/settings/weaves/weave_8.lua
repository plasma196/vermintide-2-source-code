return {
	wind = "death",
	wind_strength = 3,
	seed = 23094,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_swamp_death",
			base_level_id = "dlc_scorpion_swamp",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_8",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven",
			level_seed = 45982256, 
			system_seeds = {
				pickups = 239840,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 7, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 0},
					{percentage = 7, terror_event_name = "main_path_standard_skaven_medium_short", percentage_spawn_offset = 0},
					{percentage = 7, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 0},
					
					{percentage = 27, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 0},
					{percentage = 27, terror_event_name = "main_path_specials_aoe_skaven_short", percentage_spawn_offset = 0},
					{percentage = 27, terror_event_name = "main_path_standard_skaven_large_short", percentage_spawn_offset = 0},
					
					{percentage = 34, terror_event_name = "main_path_standard_skaven_medium_short", percentage_spawn_offset = 16},
					{percentage = 34, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 0},


					
					{percentage = 40, terror_event_name = "main_path_specials_aoe_mixed_short_cata", percentage_spawn_offset = 10},
					
					
					{percentage = 50, terror_event_name = "main_path_standard_skaven_large_short", percentage_spawn_offset = 20},
					{percentage = 50, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 20},
					
					{percentage = 60, terror_event_name = "main_path_standard_beastmen_medium_short", percentage_spawn_offset = 0},
					{percentage = 60, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 20},
					
					{percentage = 70, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 10},
					{percentage = 70, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 10},
					{percentage = 70, terror_event_name = "main_path_standard_beastmen_large_short", percentage_spawn_offset = 10},
					
					{percentage = 80, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = 10},
					{percentage = 80, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 10},
					{percentage = 80, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 0},

					
					{percentage = 85, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 90, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 0},
					{percentage = 90, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 0},
					{percentage = 90, terror_event_name = "main_path_standard_chaos_large_short", percentage_spawn_offset = 5},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 452354 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_temple_death",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 795483, 
			system_seeds = {
				pickups = 908340,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 450982, 
		}
	}
}