return {
	wind = "fire",
	wind_strength = 3,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_swamp_fire",
			base_level_id = "dlc_scorpion_swamp",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_13",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven_beastmen",
			level_seed = 2920, 
			system_seeds = {
				pickups = 48294,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 08, terror_event_name = "mixed_main_path_event_01", percentage_spawn_offset = 10},
					{percentage = 08, terror_event_name = "skaven_main_path_event_01", percentage_spawn_offset = 8},
					{percentage = 08, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 8},

					{percentage = 15, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 8},
					
					{percentage = 30, terror_event_name = "chaos_main_path_event_horde_small", percentage_spawn_offset = 7},
					{percentage = 30, terror_event_name = "skaven_main_path_event_horde_elite_spice", percentage_spawn_offset = 7},
					{percentage = 30, terror_event_name = "mixed_main_path_event_01", percentage_spawn_offset = 7},
					{percentage = 30, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 7},

					{percentage = 37, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 8},
					
					{percentage = 60, terror_event_name = "chaos_main_path_event_horde_small", percentage_spawn_offset = 15},
					{percentage = 60, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 15},
					{percentage = 60, terror_event_name = "chaos_main_path_event_horde_elite_spice", percentage_spawn_offset = 15},

					{percentage = 63, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 8},
					
					{percentage = 80, terror_event_name = "chaos_main_path_event_horde_small", percentage_spawn_offset = 12},
					{percentage = 80, terror_event_name = "skaven_main_path_event_horde_elite_spice", percentage_spawn_offset = 12},
					{percentage = 80, terror_event_name = "mixed_main_path_event_02", percentage_spawn_offset = 12},
					{percentage = 80, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 12},
				},
				terror_event_trickle = "trickle_event_beastmen_small"
			},
			spawning_seed = 3652 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_fire",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_04", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 549684, 
		}
	}
}
