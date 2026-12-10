return {
	wind = "heavens",
	wind_strength = 1,
	seed = 238947,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_mine_heavens",
			base_level_id = "dlc_scorpion_mine",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_26",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 4093782, 
			system_seeds = {
				pickups = 95372,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 7, terror_event_name = "main_path_standard_chaos_medium_long", percentage_spawn_offset = 25},
					{percentage = 7, terror_event_name = "main_path_theme_shields_chaos_medium", percentage_spawn_offset = 20},
					{percentage = 7, terror_event_name = "main_path_specials_disablers_pure_chaos_long", percentage_spawn_offset = 20},

					{percentage = 20, terror_event_name = "main_path_specials_chaos_short_cata", percentage_spawn_offset = 10},

					{percentage = 30, terror_event_name = "main_path_specials_chaos_short_cata", percentage_spawn_offset = 10},

					{percentage = 40, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 40, terror_event_name = "main_path_theme_berzerkers_chaos_medium", percentage_spawn_offset = 13},
					{percentage = 40, terror_event_name = "main_path_specials_aoe_pure_chaos_medium", percentage_spawn_offset = 13},

					{percentage = 55, terror_event_name = "main_path_specials_chaos_short_cata", percentage_spawn_offset = 13},

					{percentage = 70, terror_event_name = "main_path_standard_chaos_large_medium", percentage_spawn_offset = 20},
					{percentage = 70, terror_event_name = "main_path_specials_aoe_pure_chaos_long", percentage_spawn_offset = 25},

					{percentage = 80, terror_event_name = "main_path_specials_chaos_short_cata", percentage_spawn_offset = 0},
				},
				terror_event_trickle = "trickle_event_chaos_small"
			},
			spawning_seed = 493207 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_heavens",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 403826, 
			system_seeds = {
				pickups = 938472,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "swarms_2_chaos_bosses_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 492374, 
		}
	}
}