return {
	wind = "fire",
	wind_strength = 5,
	seed = 293048,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_mine_fire",
			base_level_id = "dlc_scorpion_mine",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_3_event",
				"capture_point_1_event_large",
				"capture_point_1_event_small",
			},
			objective_settings = {
				objective_lists = "weave_5",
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
					{percentage = 8, terror_event_name = "main_path_standard_chaos_small_short", percentage_spawn_offset = 10},
					{percentage = 8, terror_event_name = "main_path_specials_aoe_mixed_short", percentage_spawn_offset = 10},

					{percentage = 15, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 39, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 6},
					{percentage = 39, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					{percentage = 56, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 8},

					{percentage = 79, terror_event_name = "main_path_standard_chaos_large_short", percentage_spawn_offset = 10},
					{percentage = 79, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 10},

					{percentage = 85, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_chaos_small"
			},
			spawning_seed = 312093 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_fire",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 389090, 
			system_seeds = {
				pickups = 29843,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "swarms_2_bosses_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 23094, 
		}
	}
}
