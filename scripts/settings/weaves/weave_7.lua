return {
	wind = "shadow",
	wind_strength = 2,
	seed = 23094,
	objectives = {
		{
			display_name = "objective_destroy_doom_wheels_name",
			level_id = "dlc_scorpion_river_shadow",
			base_level_id = "dlc_scorpion_river",
			objective_type = "doom_wheels",
			terror_events = {
				"weave_spot_event_boss_chaos_spawn_nodelay",
				"weave_spot_event_boss_minotaur",
				"weave_spot_event_special_mixed",
				"weave_spot_event_skaven_gutter_runner"
			},
			objective_settings = {
				objective_lists = "weave_7",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_doom_wheels_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_chaos_light",
			level_seed = 45982256, 
			system_seeds = {
				pickups = 239840,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 8, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 5},
					{percentage = 8, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 5},
					{percentage = 8, terror_event_name = "main_path_theme_vanilla_chaos_short", percentage_spawn_offset = 0},
					
					{percentage = 17, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 5},
					{percentage = 17, terror_event_name = "main_path_theme_vanilla_chaos_short", percentage_spawn_offset = 0},
					{percentage = 17, terror_event_name = "main_path_standard_chaos_medium_short", percentage_spawn_offset = 15},
					
					{percentage = 35, terror_event_name = "main_path_standard_skaven_medium_short", percentage_spawn_offset = 0},
					{percentage = 35, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 0},
					{percentage = 35, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 0},

					
					{percentage = 40, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 58, terror_event_name = "main_path_specials_disablers_skaven_long", percentage_spawn_offset = 20},
					{percentage = 58, terror_event_name = "main_path_theme_berzerkers_skaven_long", percentage_spawn_offset = 20},
					{percentage = 58, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 20},
					
					{percentage = 71, terror_event_name = "main_path_theme_archers_beastmen_long", percentage_spawn_offset = 20},
					{percentage = 71, terror_event_name = "main_path_theme_armored_beastmen_long", percentage_spawn_offset = 20},
					{percentage = 71, terror_event_name = "main_path_specials_buff_beastmen_long", percentage_spawn_offset = 20},

					
					{percentage = 80, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},


				},
				terror_event_trickle = "trickle_event_06_slow"
			},
			spawning_seed = 452354 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_shadow",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 795483, 
			system_seeds = {
				pickups = 908340,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_05", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 450982, 
		}
	}
}