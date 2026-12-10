return {
	wind = "metal",
	wind_strength = 5,
	seed = 548672,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_field_metal",
			base_level_id = "dlc_scorpion_field",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_1_event_large_skaven",
				"capture_point_2_event",
				"capture_point_event_beastmen",
			},
			objective_settings = {
				objective_lists = "weave_20",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave_light",
			level_seed = 734621, 
			system_seeds = {
				pickups = 350972,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 3, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 3, terror_event_name = "main_path_specials_aoe_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 3, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 10},
					
					{percentage = 10, terror_event_name = "main_path_event_boss_stormfiend", percentage_spawn_offset = 0},
					
					{percentage = 15, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 5},
					{percentage = 15, terror_event_name = "main_path_specials_aoe_chaos_medium", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_specials_disablers_mixed_medium", percentage_spawn_offset = 15},
					
					{percentage = 30, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 25},
					{percentage = 30, terror_event_name = "main_path_event_boss_chaos_troll", percentage_spawn_offset = 25},
					
					{percentage = 40, terror_event_name = "main_path_theme_armored_chaos_long", percentage_spawn_offset = 5},
					{percentage = 40, terror_event_name = "main_path_specials_disablers_mixed_long", percentage_spawn_offset = 5},
					{percentage = 40, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 5},
					
					{percentage = 53, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 7},
					
					{percentage = 70, terror_event_name = "main_path_specials_disablers_mixed_long", percentage_spawn_offset = 15},
					{percentage = 70, terror_event_name = "main_path_standard_skaven_small_long", percentage_spawn_offset = 15},
					
					{percentage = 80, terror_event_name = "main_path_event_boss_chaos_spawn", percentage_spawn_offset = 10},
					
				},
				terror_event_trickle = "trickle_event_armour"
			},
			spawning_seed = 8973420 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_metal",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 54987, 
			system_seeds = {
				pickups = 2308954,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "metal_bosses_3", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 903475, 
		}
	}
}