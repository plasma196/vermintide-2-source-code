return {
	wind = "life",
	wind_strength = 1,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_swamp_life",
			base_level_id = "dlc_scorpion_swamp",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_11",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_beastmen",
			level_seed = 295720, 
			system_seeds = {
				pickups = 48294,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 01, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 3},
					
					{percentage = 06, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 3},
					{percentage = 06, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 0},
					{percentage = 06, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					
					{percentage = 16, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 24, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 10},
					{percentage = 24, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 0},
					{percentage = 24, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 5},
					
					{percentage = 40, terror_event_name = "main_path_standard_beastmen_medium_medium", percentage_spawn_offset = 10},
					{percentage = 40, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 10},
					{percentage = 40, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 0},
					
					{percentage = 52, terror_event_name = "main_path_theme_vanilla_chaos_short", percentage_spawn_offset = 0},
					{percentage = 52, terror_event_name = "main_path_standard_chaos_large_short", percentage_spawn_offset = 0},
					{percentage = 52, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 0},

					
					{percentage = 60, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 65, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 10},
					{percentage = 65, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 0},
					{percentage = 65, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 0},
					
					{percentage = 80, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 10},
					{percentage = 80, terror_event_name = "main_path_specials_buff_beastmen_long", percentage_spawn_offset = 10},
					{percentage = 80, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_02"
			},
			spawning_seed = 209384 
		},
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_arena_temple_life",
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "warriors_and_ratling_gunners", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 549684, 
		}
	}
}
