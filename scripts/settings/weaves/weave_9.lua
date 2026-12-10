return {
	wind = "light",
	wind_strength = 4,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_woods_light",
			base_level_id = "dlc_scorpion_woods",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_1_chaos",
				"capture_point_6_boss_event_skaven",
				"capture_point_event_beastmen",
			},
			objective_settings = {
				objective_lists = "weave_9",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave_light",
			level_seed = 295720, 
			system_seeds = {
				pickups = 48294,
			},
			spawning_settings = {
				main_path_spawning = {

					
					{percentage = 25, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},

					
					{percentage = 30, terror_event_name = "main_path_standard_chaos_medium_medium", percentage_spawn_offset = 20},
					{percentage = 30, terror_event_name = "main_path_theme_vanilla_chaos_medium", percentage_spawn_offset = 20},
					{percentage = 30, terror_event_name = "main_path_specials_aoe_chaos_medium", percentage_spawn_offset = 20},
					
					{percentage = 45, terror_event_name = "main_path_standard_skaven_large_short", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					
					{percentage = 65, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 10},
					{percentage = 65, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 10},
					{percentage = 65, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 10},

					
					{percentage = 75, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 80, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 0},
					{percentage = 80, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 5},
					{percentage = 80, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = 0},
					
					{percentage = 95, terror_event_name = "main_path_standard_beastmen_small_short", percentage_spawn_offset = 0},
				},
				terror_event_trickle = "trickle_event_chaos_medium"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_025" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_002" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_026" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_020" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_017" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
				[ "mutator_item_spawner_015" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			
			spawning_seed = 3654632 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_light",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "swarms_2_bosses_event", percentage_spawn_offset = 0 },
				}
			},
			mutator_item_config = {
				[ "mutator_item_spawner_002" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			spawning_seed = 549684, 
		}
	}
}