return {
	wind = "shadow",
	wind_strength = 5,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_pit_shadow",
			base_level_id = "dlc_scorpion_pit",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_15",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven_beastmen",
			level_seed = 295720, 
			system_seeds = {
				pickups = 48294,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 20, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 50, terror_event_name = "main_path_standard_chaos_medium_short", percentage_spawn_offset = 0},
					{percentage = 50, terror_event_name = "main_path_theme_armored_chaos_short", percentage_spawn_offset = 0},
					{percentage = 50, terror_event_name = "main_path_specials_disablers_chaos_short", percentage_spawn_offset = 0},
					
					{percentage = 75, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 0},
					{percentage = 75, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 0},
					{percentage = 75, terror_event_name = "main_path_specials_aoe_skaven_short", percentage_spawn_offset = 0},

					
					{percentage = 60, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 95, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = -20},
					{percentage = 95, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = -20},
					{percentage = 95, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = -20},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 209384 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_temple_shadow",
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "chaos_bosses", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 549684, 
		}
	}
}
