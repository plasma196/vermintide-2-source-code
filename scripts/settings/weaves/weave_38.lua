return {
	wind = "beasts",
	wind_strength = 3,
	seed = 45654,
	objectives = {
		{
			display_name = "objective_capture_points_name",
			level_id = "dlc_scorpion_pit_beasts",
			base_level_id = "dlc_scorpion_pit",
			objective_type = "capture_points",
			terror_events = {
				"capture_point_1_chaos",
				"capture_point_1_event_large_skaven",
				"capture_point_1_event_large",
				"capture_point_2_event",
				"capture_point_6_boss_event_skaven",
			},
			objective_settings = {
				objective_lists = "weave_38",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_capture_points_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 1896357, 
			system_seeds = {
				pickups = 118466,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 08, terror_event_name = "beastmen_main_path_event_horde_small", percentage_spawn_offset = 10},
					{percentage = 08, terror_event_name = "skaven_main_path_event_01", percentage_spawn_offset = 8},
					{percentage = 08, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 8},

					{percentage = 15, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 8},
					
					{percentage = 30, terror_event_name = "beastmen_skaven_main_path_event_horde_small", percentage_spawn_offset = 7},
					{percentage = 30, terror_event_name = "skaven_main_path_event_horde_elite_spice", percentage_spawn_offset = 7},
					{percentage = 30, terror_event_name = "beastmen_main_path_event_horde_small", percentage_spawn_offset = 7},
					{percentage = 30, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 7},

					{percentage = 37, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 8},
					
					{percentage = 60, terror_event_name = "beastmen_skaven_main_path_event_horde_small", percentage_spawn_offset = 15},
					{percentage = 60, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 15},
					{percentage = 60, terror_event_name = "beastmen_main_path_event_horde_elite_spice", percentage_spawn_offset = 15},

					{percentage = 63, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 8},
					
					{percentage = 80, terror_event_name = "beastmen_skaven_main_path_event_horde_small", percentage_spawn_offset = 12},
					{percentage = 80, terror_event_name = "skaven_main_path_event_horde_elite_spice", percentage_spawn_offset = 12},
					{percentage = 80, terror_event_name = "beastmen_main_path_event_horde_medium", percentage_spawn_offset = 12},
					{percentage = 80, terror_event_name = "skaven_main_path_event_horde_small", percentage_spawn_offset = 12},
				},
				terror_event_trickle = "trickle_event_beastmen_small"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_017" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_016" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_001" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_003" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_026" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_023" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_004" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_018" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_014" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_032" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_030" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_025" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_008" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_022" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_010" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
			},
			spawning_seed = 216384 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_void_beasts",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 1268425, 
			system_seeds = {
				pickups = 9826648,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "boss_06", percentage_spawn_offset = 0 },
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
			spawning_seed = 11854541, 
		}
	}
}