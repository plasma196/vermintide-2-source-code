return {
	wind = "light",
	wind_strength = 5,
	seed = 1417,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_pit_light",
			base_level_id = "dlc_scorpion_pit",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_1_event_medium",
				"capture_point_3_event",
				"capture_point_2_event",
			},
			objective_settings = {
				objective_lists = "weave_25",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_02",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 874583, 
			system_seeds = {
				pickups = 23085,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 22, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 10},
					{percentage = 22, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 22, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 5},

					{percentage = 30, terror_event_name = "main_path_specials_aoe_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 37, terror_event_name = "main_path_standard_beastmen_small_long", percentage_spawn_offset = 15},
					{percentage = 37, terror_event_name = "main_path_theme_vanilla_chaos_long", percentage_spawn_offset = 15},
					{percentage = 37, terror_event_name = "main_path_specials_buff_beastmen_long", percentage_spawn_offset = 15},

					{percentage = 50, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 68, terror_event_name = "main_path_standard_chaos_small_long", percentage_spawn_offset = 20},
					{percentage = 68, terror_event_name = "main_path_theme_armored_chaos_long", percentage_spawn_offset = 20},
					{percentage = 68, terror_event_name = "main_path_specials_aoe_mixed_long", percentage_spawn_offset = 20},

					{percentage = 78, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 84, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 84, terror_event_name = "main_path_theme_berzerkers_chaos_short", percentage_spawn_offset = 10},
					{percentage = 84, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_chaos_medium"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_002" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_016" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_029" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_004" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_013" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_007" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			spawning_seed = 2569 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_light",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 9084, 
			system_seeds = {
				pickups = 79025,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "beastmen_bosses_heavens_outro", percentage_spawn_offset = 0 },
				}
			},
			mutator_item_config = {
				[ "mutator_item_spawner_002" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			allow_mutator_item_respawning = true,
			spawning_seed = 459078, 
		}
	}
}
