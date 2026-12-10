return {
	wind = "heavens",
	wind_strength = 4,
	seed = 571238,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_swamp_heavens",
			base_level_id = "dlc_scorpion_swamp",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_3_event_no_chaos",
				"capture_point_specials_raid",
				"capture_point_1_event_large_skaven",
				"capture_point_1_event_medium_no_chaos",
				"capture_point_1_event_small_no_chaos",
			},
			objective_settings = {
				objective_lists = "weave_34",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven",
			level_seed = 789654, 
			system_seeds = {
				pickups = 156873,
			},
			spawning_settings = {
				main_path_spawning = {

					{percentage = 10, terror_event_name = "main_path_specials_disablers_pure_skaven_short", percentage_spawn_offset = 0},

					{percentage = 20, terror_event_name = "main_path_specials_disablers_pure_skaven_short", percentage_spawn_offset = 15},

					{percentage = 40, terror_event_name = "main_path_specials_disablers_pure_skaven_medium", percentage_spawn_offset = -15},

					{percentage = 45, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 15},

					{percentage = 50, terror_event_name = "main_path_specials_disablers_pure_skaven_medium", percentage_spawn_offset = -20},

					{percentage = 60, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 15},

					{percentage = 70, terror_event_name = "main_path_specials_disablers_pure_skaven_long", percentage_spawn_offset = -20},

					{percentage = 83, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 15},

				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 2156845 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_heavens",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 2065462, 
			system_seeds = {
				pickups = 7891215,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "skaven_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 165415, 
		}
	}
}
