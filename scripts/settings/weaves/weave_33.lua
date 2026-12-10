return {
	wind = "light",
	wind_strength = 3,
	seed = 571238,
	objectives = {
		{
			display_name = "objective_targets_name",
			level_id = "dlc_scorpion_pit_light",
			base_level_id = "dlc_scorpion_pit",
			objective_type = "targets",
			terror_events = {
				"weave_spot_event_special_mixed",
			},
			objective_settings = {
				objective_lists = "weave_33",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_targets_start",
			end_zone_name = "end_zone_02",
			show_bar = true,
			conflict_settings = "weave_chaos",
			level_seed = 789654, 
			system_seeds = {
				pickups = 156873,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 2, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 0},

					{percentage = 10, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 0},
					{percentage = 10, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 0},

					{percentage = 30, terror_event_name = "main_path_standard_chaos_small_short", percentage_spawn_offset = 0},
					{percentage = 30, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 0},

					{percentage = 35, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 0},

					{percentage = 50, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 0},
					{percentage = 50, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 0},

					{percentage = 80, terror_event_name = "main_path_specials_random_mixed_short_cata", percentage_spawn_offset = 0},

					{percentage = 70, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 0},
					{percentage = 70, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 0},

					{percentage = 90, terror_event_name = "main_path_standard_chaos_large_long", percentage_spawn_offset = 0},
					{percentage = 90, terror_event_name = "main_path_theme_shields_chaos_long", percentage_spawn_offset = 0},

				},
				terror_event_trickle = "trickle_event_chaos_medium"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_026" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_019" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_013" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_009" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_003" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_018" ] = {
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
			spawning_seed = 2156845 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_light",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 2065462, 
			system_seeds = {
				pickups = 7891215,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "eshin_swarm", percentage_spawn_offset = 0 },
				}
			},
			mutator_item_config = {
				[ "mutator_item_spawner_003" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			spawning_seed = 165415, 
		}
	}
}
