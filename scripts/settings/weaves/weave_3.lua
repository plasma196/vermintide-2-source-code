return {
	wind = "life",
	wind_strength = 3,
	seed = 293048,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_rubble_life",
			base_level_id = "dlc_scorpion_rubble",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_3_event",
				"capture_point_1_event_large",
				"capture_point_1_event_small",
			},
			objective_settings = {
				objective_lists = "weave_3",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 8435394, 
			system_seeds = {
				pickups = 439284,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 15, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 23, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 23, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 10},

					{percentage = 56, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 8},

					{percentage = 61, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 74, terror_event_name = "main_path_theme_vanilla_chaos_short", percentage_spawn_offset = 10},
					{percentage = 74, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 10},

					{percentage = 85, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 5},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 312093 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_life",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 389090, 
			system_seeds = {
				pickups = 29843,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "beastmen_charge_event_short", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 23094, 
		}
	}
}
