return {
	wind = "shadow",
	wind_strength = 4,
	seed = 45654,
	objectives = {
		{
			display_name = "objective_sockets_name",
			level_id = "dlc_scorpion_alleys_shadow",
			base_level_id = "dlc_scorpion_alleys",
			objective_type = "sockets",
			objective_settings = {
				objective_lists = "weave_39",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_sockets_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 1896357, 
			system_seeds = {
				pickups = 118466,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 15, terror_event_name = "main_path_standard_beastmen_large_long", percentage_spawn_offset = 20},
					{percentage = 15, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 20},
					{percentage = 15, terror_event_name = "main_path_specials_buff_beastmen_long", percentage_spawn_offset = 20},

					
					{percentage = 20, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 25, terror_event_name = "main_path_standard_skaven_medium_short", percentage_spawn_offset = 20},
					{percentage = 25, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 20},
					{percentage = 25, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 20},
					
					{percentage = 42, terror_event_name = "main_path_standard_chaos_medium_long", percentage_spawn_offset = 10},
					{percentage = 42, terror_event_name = "main_path_theme_berzerkers_chaos_long", percentage_spawn_offset = 10},
					{percentage = 42, terror_event_name = "main_path_specials_disablers_chaos_long", percentage_spawn_offset = 10},
					
					{percentage = 65, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 30},
					{percentage = 65, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 20},
					{percentage = 65, terror_event_name = "main_path_specials_disablers_skaven_long", percentage_spawn_offset = 20},

					
					{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},

					{percentage = 80, terror_event_name = "main_path_standard_skaven_large_medium", percentage_spawn_offset = 0},
				},
				terror_event_trickle = "trickle_event_beastmen_small"
			},
			spawning_seed = 216384 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_temple_shadow",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 1268425, 
			system_seeds = {
				pickups = 9826648,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "eshin_swarm", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 11854541, 
		}
	}
}