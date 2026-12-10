return {
	wind = "beasts",
	wind_strength = 1,
	seed = 23094,
	objectives = {
		{
			display_name = "objective_kill_enemies_name",
			level_id = "dlc_scorpion_field_beasts",
			base_level_id = "dlc_scorpion_field",
			objective_type = "kill",
			objective_settings = {
				objective_lists = "weave_6",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "weave_skaven_light",
			level_seed = 45982256, 
			system_seeds = {
				pickups = 239840,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 7, terror_event_name = "main_path_standard_beastmen_small_long", percentage_spawn_offset = 25},
					{percentage = 7, terror_event_name = "main_path_theme_armored_beastmen_short", percentage_spawn_offset = 20},

					{percentage = 20, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},

					{percentage = 30, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 10},

					{percentage = 40, terror_event_name = "main_path_theme_armored_beastmen_medium", percentage_spawn_offset = 13},
					{percentage = 40, terror_event_name = "main_path_specials_aoe_skaven_medium", percentage_spawn_offset = 13},

					{percentage = 55, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 13},

					{percentage = 70, terror_event_name = "main_path_standard_beastmen_large_medium", percentage_spawn_offset = 20},
					{percentage = 70, terror_event_name = "main_path_specials_aoe_skaven_long", percentage_spawn_offset = 25},

					{percentage = 80, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 0},
				},
				terror_event_trickle = "trickle_event_beastmen_small"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_004" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_029" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_003" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_031" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_010" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_013" ] = {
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
			},
			spawning_seed = 452354 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_beasts",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 795483, 
			system_seeds = {
				pickups = 908340,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "swarms_2_beastmen_bosses_event", percentage_spawn_offset = 0 },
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
			spawning_seed = 450982, 
		}
	}
}
