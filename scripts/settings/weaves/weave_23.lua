return {
	wind = "shadow",
	wind_strength = 3,
	seed = 123974,
	objectives = {
		{
			display_name = "objective_sockets_name",
			level_id = "dlc_scorpion_canyon_shadow",
			base_level_id = "dlc_scorpion_canyon",
			objective_type = "sockets",
			objective_settings = {
				objective_lists = "weave_23",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_sockets_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 874583, 
			system_seeds = {
				pickups = 23085,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 6, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					{percentage = 6, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 6, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},
					{percentage = 6, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 10},

					
					{percentage = 24, terror_event_name = "main_path_standard_mixed_medium_medium", percentage_spawn_offset = 15},
					{percentage = 24, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 24, terror_event_name = "main_path_theme_berzerkers_chaos_medium", percentage_spawn_offset = 15},

					
					{percentage = 45, terror_event_name = "main_path_standard_chaos_large_long", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_specials_disablers_chaos_long", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_theme_armored_chaos_long", percentage_spawn_offset = 10},

					{percentage = 57, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 64, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 64, terror_event_name = "main_path_specials_aoe_skaven_short", percentage_spawn_offset = 10},
					{percentage = 64, terror_event_name = "main_path_theme_armored_skaven_short", percentage_spawn_offset = 10},

					{percentage = 72, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 5},

					
					{percentage = 80, terror_event_name = "main_path_standard_skaven_large_medium", percentage_spawn_offset = 15},
					{percentage = 80, terror_event_name = "main_path_specials_disablers_mixed_medium", percentage_spawn_offset = 15},
					{percentage = 80, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 15},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			spawning_seed = 25629 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_shadow",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 9084502, 
			system_seeds = {
				pickups = 879025,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "beastmen_charge_event", percentage_spawn_offset = 0 },
				}
			},
			allow_mutator_item_respawning = true,
			spawning_seed = 459078, 
		}
	}
}
