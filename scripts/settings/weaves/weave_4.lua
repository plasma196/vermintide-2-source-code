return {
	wind = "metal",
	wind_strength = 4,
	seed = 213048,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_canyon_metal",
			base_level_id = "dlc_scorpion_canyon",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_4",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 85394, 
			system_seeds = {
				pickups = 484,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 4, terror_event_name = "main_path_specials_aoe_skaven_short", percentage_spawn_offset = 10},
					{percentage = 4, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 8},
					{percentage = 4, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 8},
					
					{percentage = 18, terror_event_name = "main_path_specials_aoe_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 18, terror_event_name = "main_path_event_boss_stormfiend", percentage_spawn_offset = 7},
					{percentage = 18, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 13},
					
					{percentage = 35, terror_event_name = "main_path_specials_aoe_skaven_long", percentage_spawn_offset = 10},
					{percentage = 35, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 35, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 15},
					
					{percentage = 50, terror_event_name = "main_path_specials_aoe_skaven_long", percentage_spawn_offset = 10},
					{percentage = 50, terror_event_name = "main_path_event_boss_stormfiend", percentage_spawn_offset = 13},
					{percentage = 50, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					
					{percentage = 75, terror_event_name = "main_path_theme_armored_skaven_long", percentage_spawn_offset = 12},
					{percentage = 75, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 8},
					{percentage = 75, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_armour"
			},
			spawning_seed = 312093 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_metal",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 3890, 
			system_seeds = {
				pickups = 29843,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "metal_bosses", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 23094, 
		}
	}
}
