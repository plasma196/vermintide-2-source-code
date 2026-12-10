return {
	wind = "light",
	wind_strength = 2,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_canyon_light",
			base_level_id = "dlc_scorpion_canyon",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_17",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
		conflict_settings = "weave_skaven_light",
		level_seed = 295720, 
		system_seeds = {
				pickups = 48294,
		},
		spawning_settings = {
			main_path_spawning = {
				
				{percentage = 15, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 5},
				{percentage = 15, terror_event_name = "main_path_theme_shields_chaos_medium", percentage_spawn_offset = 5},
				{percentage = 15, terror_event_name = "main_path_specials_aoe_mixed_medium", percentage_spawn_offset = 5},
				
				
				{percentage = 30, terror_event_name = "main_path_standard_skaven_medium_short", percentage_spawn_offset = 5},
				{percentage = 30, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 10},
				{percentage = 30, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
				
				{percentage = 38, terror_event_name = "main_path_specials_disablers_mixed_short_cata", percentage_spawn_offset = 10},

				
				{percentage = 45, terror_event_name = "main_path_standard_beastmen_small_medium", percentage_spawn_offset = 5},
				{percentage = 45, terror_event_name = "main_path_event_boss_chaos_troll", percentage_spawn_offset = 10},
				
				
				{percentage = 65, terror_event_name = "main_path_standard_skaven_small_short", percentage_spawn_offset = 5},
				{percentage = 65, terror_event_name = "main_path_theme_archers_beastmen_short", percentage_spawn_offset = 5},
				{percentage = 65, terror_event_name = "main_path_specials_disablers_mixed_short", percentage_spawn_offset = 5},
				
				{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},
				
				
				{percentage = 75, terror_event_name = "main_path_standard_mixed_medium_long", percentage_spawn_offset = 5},
				{percentage = 75, terror_event_name = "main_path_theme_berzerkers_chaos_long", percentage_spawn_offset = 5},
				{percentage = 75, terror_event_name = "main_path_specials_aoe_chaos_long", percentage_spawn_offset = 5},
			},
			terror_event_trickle = "trickle_event_skaven_small"
		},
		mutator_item_config = {
			[ "mutator_item_spawner_002" ] = {
				unit_name = "units/test_unit/light_beacon",
				unit_extension_template = "positioned_prop_unit",
				extension_init_data = {},
			},
			[ "mutator_item_spawner_024" ] = {
				unit_name = "units/test_unit/light_beacon",
				unit_extension_template = "positioned_prop_unit",
				extension_init_data = {},
			},
			[ "mutator_item_spawner_010" ] = {
				unit_name = "units/test_unit/light_beacon",
				unit_extension_template = "positioned_prop_unit",
				extension_init_data = {},
			},
			[ "mutator_item_spawner_014" ] = {
				unit_name = "units/test_unit/light_beacon",
				unit_extension_template = "positioned_prop_unit",
				extension_init_data = {},
			},
			[ "mutator_item_spawner_018" ] = {
				unit_name = "units/test_unit/light_beacon",
				unit_extension_template = "positioned_prop_unit",
				extension_init_data = {},
			},
		},
		
		spawning_seed = 3654632 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_light",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "heaven_bosses", percentage_spawn_offset = 0 },
				}
			},
			mutator_item_config = {
				[ "mutator_item_spawner_003" ] = {
					unit_name = "units/test_unit/light_beacon",
					unit_extension_template = "positioned_prop_unit",
					extension_init_data = {},
				},
			},
			spawning_seed = 549684, 
		}
	}
}
