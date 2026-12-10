return {
	wind = "shadow",
	wind_strength = 1,
	seed = 666183,
	objectives = {
		{
			display_name = "objective_sockets_name",
			level_id = "dlc_scorpion_field_shadow",
			base_level_id = "dlc_scorpion_field",
			objective_type = "sockets",
			objective_settings = {
				objective_lists = "weave_31",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_sockets_start",
			end_zone_name = "end_zone_02",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 153971, 
			system_seeds = {
				pickups = 267813,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 02, terror_event_name = "main_path_standard_skaven_small_long", percentage_spawn_offset = 7},
					{percentage = 02, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 13},

					{percentage = 04, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 15, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					
					{percentage = 30, terror_event_name = "main_path_standard_skaven_medium_long", percentage_spawn_offset = 10},
					{percentage = 30, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 12},

					{percentage = 33, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 47, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 47, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					
					{percentage = 60, terror_event_name = "main_path_standard_skaven_large_long", percentage_spawn_offset = 10},
					{percentage = 60, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 14},
					{percentage = 60, terror_event_name = "main_path_event_boss_stormfiend", percentage_spawn_offset = 14},
					
					{percentage = 75, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 10},
					
					{percentage = 90, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 5},
					{percentage = 90, terror_event_name = "main_path_theme_shields_skaven_long", percentage_spawn_offset = 5},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 6482 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_void_shadow",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 683268, 
			system_seeds = {
				pickups = 48921,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_05", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 165415, 
		}
	}
}
