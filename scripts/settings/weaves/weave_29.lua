return {
	wind = "fire",
	wind_strength = 4,
	seed = 238947,
	objectives = {
		{
			display_name = "objective_destroy_doom_wheels_name",
			level_id = "dlc_scorpion_alleys_fire",
			base_level_id = "dlc_scorpion_alleys",
			objective_type = "doom_wheels",
			terror_events = {
				"weave_spot_event_boss_stormfiend",
				"weave_spot_event_boss_rat_ogre",
				"capture_point_1_event_small",
				"capture_point_specials_raid",
			},
			objective_settings = {
				objective_lists = "weave_29",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_doom_wheels_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 4093782, 
			system_seeds = {
				pickups = 95372,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 05, terror_event_name = "main_path_specials_disablers_chaos_medium", percentage_spawn_offset = 08},
					{percentage = 05, terror_event_name = "main_path_theme_berzerkers_chaos_short", percentage_spawn_offset = 08},
					{percentage = 05, terror_event_name = "main_path_theme_shields_chaos_medium", percentage_spawn_offset = 08},

					{percentage = 10, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 16, terror_event_name = "main_path_specials_aoe_chaos_short", percentage_spawn_offset = 10},
					{percentage = 16, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 10},
					
					{percentage = 35, terror_event_name = "main_path_standard_chaos_small_long", percentage_spawn_offset = 12},
					{percentage = 35, terror_event_name = "main_path_standard_chaos_medium_short", percentage_spawn_offset = 12},
					{percentage = 35, terror_event_name = "main_path_standard_chaos_large_short", percentage_spawn_offset = 12},

					{percentage = 45, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 55, terror_event_name = "main_path_theme_berzerkers_chaos_medium", percentage_spawn_offset = 10},
					{percentage = 55, terror_event_name = "main_path_theme_armored_chaos_short", percentage_spawn_offset = 10},

					{percentage = 61, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					{percentage = 70, terror_event_name = "main_path_theme_armored_skaven_long", percentage_spawn_offset = 10},
					
					{percentage = 80, terror_event_name = "main_path_standard_skaven_small_long", percentage_spawn_offset = 15},
					{percentage = 80, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 15},
				},
				terror_event_trickle = "trickle_event_chaos_medium"
			},
			spawning_seed = 493207 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_fire",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 403826, 
			system_seeds = {
				pickups = 938472,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_bosses", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 492374, 
		}
	}
}