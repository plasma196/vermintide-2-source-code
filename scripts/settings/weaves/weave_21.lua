return {
	wind = "fire",
	wind_strength = 1,
	seed = 4572,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_woods_fire",
			base_level_id = "dlc_scorpion_woods",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_21",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 6969, 
			system_seeds = {
				pickups = 2085,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 14, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 14, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 10},
					{percentage = 14, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 10},

					{percentage = 20, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 25, terror_event_name = "main_path_standard_skaven_large_long", percentage_spawn_offset = 15},
					{percentage = 25, terror_event_name = "main_path_specials_disablers_mixed_long", percentage_spawn_offset = 15},

					
					{percentage = 45, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 10},

					{percentage = 60, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 70, terror_event_name = "main_path_standard_skaven_large_long", percentage_spawn_offset = 15},
					{percentage = 70, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = 15},
					{percentage = 70, terror_event_name = "main_path_specials_disablers_mixed_long", percentage_spawn_offset = 15},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 666 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_fire",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 9084502, 
			system_seeds = {
				pickups = 879025,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "skaven_swarm_heavens_intro", percentage_spawn_offset = 0 },
				}
			},
			allow_mutator_item_respawning = true,
			spawning_seed = 459078, 
		}
	}
}
