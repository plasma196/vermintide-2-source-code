return {
	wind = "light",
	wind_strength = 1,
	seed = 459078,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_wall_light",
			base_level_id = "dlc_scorpion_wall",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_1",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave_light",
			level_seed = 45982256, 
			system_seeds = {
				pickups = 239840,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 10, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 10},
					{percentage = 10, terror_event_name = "main_path_theme_shields_skaven_medium", percentage_spawn_offset = 13},

					{percentage = 30, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 10},
					{percentage = 30, terror_event_name = "main_path_specials_aoe_mixed_medium", percentage_spawn_offset = 10},

					{percentage = 48, terror_event_name = "main_path_standard_chaos_medium_short", percentage_spawn_offset = 10},
					{percentage = 48, terror_event_name = "main_path_theme_berzerkers_chaos_medium", percentage_spawn_offset = 15},
					{percentage = 48, terror_event_name = "main_path_specials_aoe_chaos_long", percentage_spawn_offset = 15},

					{percentage = 70, terror_event_name = "main_path_standard_beastmen_medium_short", percentage_spawn_offset = 0},
					{percentage = 70, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 0},

					{percentage = 85, terror_event_name = "main_path_specials_ranged_skaven_long", percentage_spawn_offset = 10},
					{percentage = 85, terror_event_name = "main_path_standard_mixed_medium_long", percentage_spawn_offset = 10},
				},
				terror_event_trickle = "trickle_event_mixed_small_slow"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_009" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_007" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_013" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_017" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_019" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_020" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			spawning_seed = 31293, 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_light",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 389090, 
			system_seeds = {
				pickups = 29843,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_01", percentage_spawn_offset = 0 },
				}
			},
			mutator_item_config = {
				[ "mutator_item_spawner_002" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			spawning_seed = 23094, 
		}
	}
}
