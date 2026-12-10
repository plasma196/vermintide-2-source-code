return {
	wind = "metal",
	wind_strength = 2,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_sockets_name",
			level_id = "dlc_scorpion_rubble_metal",
			base_level_id = "dlc_scorpion_rubble",
			objective_type = "sockets",
			objective_settings = {
				objective_lists = "weave_12",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_sockets_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven_beastmen",
			level_seed = 295720, 
			system_seeds = {
				pickups = 48294,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 05, terror_event_name = "main_path_standard_chaos_small_short", percentage_spawn_offset = 10},
					{percentage = 05, terror_event_name = "main_path_theme_berzerkers_chaos_short", percentage_spawn_offset = 10},
					{percentage = 05, terror_event_name = "main_path_theme_armored_beastmen_medium", percentage_spawn_offset = 10},
					
					{percentage = 15, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},
					
					
					{percentage = 20, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 10},
					{percentage = 20, terror_event_name = "main_path_theme_armored_chaos_medium", percentage_spawn_offset = 10},
					{percentage = 20, terror_event_name = "main_path_specials_disablers_mixed_medium", percentage_spawn_offset = 10},
					
					{percentage = 30, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
	
					
					{percentage = 45, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 15},
					{percentage = 45, terror_event_name = "main_path_theme_armored_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 45, terror_event_name = "main_path_specials_aoe_mixed_medium", percentage_spawn_offset = 15},
				},
				terror_event_trickle = "trickle_event_armour"
			},
			spawning_seed = 3654632 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_void_metal",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 549684, 
		}
	}
}
