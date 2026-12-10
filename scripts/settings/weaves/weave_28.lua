return {
	wind = "metal",
	wind_strength = 3,
	seed = 238947,
	objectives = {
		{
			display_name = "objective_targets_name",
			level_id = "dlc_scorpion_mine_metal",
			base_level_id = "dlc_scorpion_mine",
			objective_type = "targets",
			terror_events = {
				"weave_spot_event_special_skaven",
			},
			objective_settings = {
				objective_lists = "weave_28",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_targets_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 4093782, 
			system_seeds = {
				pickups = 95372,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 15, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 0},
					{percentage = 15, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 0},
					{percentage = 15, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 0},
					{percentage = 15, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 0},
					
					
					{percentage = 40, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 10},
					{percentage = 40, terror_event_name = "main_path_theme_armored_chaos_medium", percentage_spawn_offset = 10},
					{percentage = 40, terror_event_name = "main_path_specials_disablers_chaos_medium", percentage_spawn_offset = 10},
					
					{percentage = 55, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 0},

					
					{percentage = 70, terror_event_name = "main_path_standard_mixed_medium_medium", percentage_spawn_offset = 10},
					{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 70, terror_event_name = "main_path_theme_armored_chaos_medium", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_armour"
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
			spawning_seed = 493207 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_castle_metal",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 403826, 
			system_seeds = {
				pickups = 938472,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "skaven_swarm_event", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 492374, 
		}
	}
}