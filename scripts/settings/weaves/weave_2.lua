return {
	wind = "heavens",
	wind_strength = 2,
	seed = 293048,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_field_heavens",
			base_level_id = "dlc_scorpion_field",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_2",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 8135394, 
			system_seeds = {
				pickups = 439284,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 10, terror_event_name = "main_path_standard_beastmen_small_medium", percentage_spawn_offset = 15},
					{percentage = 10, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 10, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 5},

					{percentage = 20, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 5},

					{percentage = 40, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 5},
					{percentage = 40, terror_event_name = "main_path_standard_beastmen_medium_short", percentage_spawn_offset = 20},
					{percentage = 40, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 10},

					{percentage = 45, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 5},

					{percentage = 55, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 10},

					{percentage = 62, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = 10},
					{percentage = 62, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 15},
					{percentage = 62, terror_event_name = "main_path_specials_aoe_mixed_medium", percentage_spawn_offset = 15},

					{percentage = 75, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
					{percentage = 80, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_beastmen_small"
			},
			spawning_seed = 312093 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_temple_heavens",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 389090, 
			system_seeds = {
				pickups = 29843,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_05", percentage_spawn_offset = 0 },
				}
			},
			spawning_seed = 23094, 
		}
	}
}
