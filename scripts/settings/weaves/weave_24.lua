return {
	wind = "death",
	wind_strength = 4,
	seed = 457892,
	objectives = {
		{
			display_name = "objective_destroy_doom_wheels_name",
			level_id = "dlc_scorpion_wall_death",
			base_level_id = "dlc_scorpion_wall",
			objective_type = "doom_wheels",
			terror_events = {
				"weave_spot_event_boss_chaos_spawn",
				"capture_point_3_event",
			},
			objective_settings = {
				objective_lists = "weave_24",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_doom_wheels_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 874583, 
			system_seeds = {
				pickups = 65475,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 8, terror_event_name = "main_path_standard_chaos_small_short", percentage_spawn_offset = 10},
					{percentage = 8, terror_event_name = "main_path_specials_aoe_mixed_short", percentage_spawn_offset = 10},

					{percentage = 20, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 8},

					{percentage = 33, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 6},

					{percentage = 56, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 8},

					{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 8},

					{percentage = 79, terror_event_name = "main_path_standard_chaos_large_short", percentage_spawn_offset = 10},
					{percentage = 79, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_chaos_small"
			},
			spawning_seed = 9816 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_death",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 9084502, 
			system_seeds = {
				pickups = 879025,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			allow_mutator_item_respawning = true,
			spawning_seed = 459078, 
		}
	}
}
