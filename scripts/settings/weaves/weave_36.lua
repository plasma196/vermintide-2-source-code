return {
	wind = "metal",
	wind_strength = 1,
	seed = 45654,
	objectives = {
		{
			display_name = "objective_targets_name",
			level_id = "dlc_scorpion_woods_metal",
			base_level_id = "dlc_scorpion_woods",
			objective_type = "targets",
			objective_settings = {
				objective_lists = "weave_36",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_targets_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 1896357, 
			system_seeds = {
				pickups = 118466,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 02, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 14},
					{percentage = 02, terror_event_name = "main_path_specials_disablers_mixed_medium", percentage_spawn_offset = 13},
					
					{percentage = 15, terror_event_name = "main_path_standard_beastmen_large_medium", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 10},
					
					{percentage = 30, terror_event_name = "main_path_standard_skaven_medium_long", percentage_spawn_offset = 10},
					{percentage = 30, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 12},
					
					{percentage = 39, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 15},
					
					
					{percentage = 47, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 10},
					{percentage = 47, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 10},
					{percentage = 47, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 10},
					
					{percentage = 60, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 10},
					{percentage = 60, terror_event_name = "main_path_standard_beastmen_small_medium", percentage_spawn_offset = 14},
					{percentage = 60, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = 14},
					
					{percentage = 75, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 10},
					
					{percentage = 90, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 5},
					{percentage = 90, terror_event_name = "main_path_theme_shields_skaven_long", percentage_spawn_offset = 5},
					
					{percentage = 95, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = -15},
				},
				terror_event_trickle = "trickle_event_armour"
			},
			spawning_seed = 216384 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_void_metal",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 1268425, 
			system_seeds = {
				pickups = 9826648,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "metal_bosses_2", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 11854541, 
		}
	}
}