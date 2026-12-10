return {
	wind = "beasts",
	wind_strength = 4,
	seed = 293048,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_wall_beasts",
			base_level_id = "dlc_scorpion_wall",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_3_event",
				"capture_point_1_event_large",
				"capture_point_1_event_small",
			},
			objective_settings = {
				objective_lists = "weave_14",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven_beastmen",
			level_seed = 8435394, 
			system_seeds = {
				pickups = 439284,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 05, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 08},
					{percentage = 05, terror_event_name = "main_path_theme_berzerkers_skaven_short", percentage_spawn_offset = 08},
					{percentage = 05, terror_event_name = "main_path_theme_armored_beastmen_medium", percentage_spawn_offset = 08},

					{percentage = 10, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 16, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					{percentage = 16, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 10},
					
					{percentage = 35, terror_event_name = "main_path_standard_skaven_small_long", percentage_spawn_offset = 12},
					{percentage = 35, terror_event_name = "main_path_standard_skaven_medium_short", percentage_spawn_offset = 12},
					{percentage = 35, terror_event_name = "main_path_standard_skaven_large_short", percentage_spawn_offset = 12},

					{percentage = 45, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 55, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 10},
					{percentage = 55, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 10},

					{percentage = 61, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 10},
					
					{percentage = 70, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 10},
					{percentage = 70, terror_event_name = "main_path_theme_armored_skaven_long", percentage_spawn_offset = 10},
					
					{percentage = 80, terror_event_name = "main_path_standard_skaven_small_long", percentage_spawn_offset = 15},
					{percentage = 80, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 15},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_009" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_006" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_012" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_011" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_013" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_017" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_020" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
			},
			spawning_seed = 312093 
		},
		{
			display_name = "objective_kill_bosses_name",
			level_id = "dlc_scorpion_arena_void_beasts",
			objective_start_flow_event = "weave_objective_kill_bosses_start",
			conflict_settings = "weave_disabled",
			level_seed = 389090, 
			system_seeds = {
				pickups = 29843,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "beastmen_bosses_bestigors", percentage_spawn_offset = 0 },
				}
			},
			mutator_item_config = {
				[ "mutator_item_spawner" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_002" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_003" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
			},
			spawning_seed = 23094, 
		}
	}
}
