return {
	wind = "heavens",
	wind_strength = 3,
	seed = 548672,
	objectives = {
		{
			display_name = "objective_sockets_name",
			level_id = "dlc_scorpion_pit_heavens",
			base_level_id = "dlc_scorpion_pit",
			objective_type = "sockets",
			terror_events = {
				"objective_specials_raid",
				"objective_event_beastmen",
				"weave_spot_event_chaos_warriors",
				"weave_spot_event_skaven_specials_small",
				"capture_point_1_event_small",
			},
			objective_settings = {
				objective_lists = "weave_18",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_sockets_start",
			end_zone_name = "end_zone_01",
			show_bar = true,
			conflict_settings = "weave_skaven_beastmen",
			level_seed = 734621, 
			system_seeds = {
				pickups = 350972,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 02, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 7},
					{percentage = 02, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 13},
					{percentage = 02, terror_event_name = "main_path_event_boss_chaos_troll", percentage_spawn_offset = 13},
					
					{percentage = 15, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 10},

					{percentage = 27, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 30, terror_event_name = "main_path_event_boss_chaos_troll", percentage_spawn_offset = 10},
					{percentage = 30, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 10},
					
					{percentage = 45, terror_event_name = "main_path_standard_beastmen_small_medium", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 10},

					{percentage = 48, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 72, terror_event_name = "main_path_event_boss_chaos_troll", percentage_spawn_offset = 15},
					{percentage = 72, terror_event_name = "main_path_specials_disablers_chaos_medium", percentage_spawn_offset = 10},
					
				},
				terror_event_trickle = "trickle_event_chaos_medium"
			},
			spawning_seed = 8973420 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_void_heavens",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 54987, 
			system_seeds = {
				pickups = 2308954,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "beastmen_charge_event_short", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 903475, 
		}
	}
}