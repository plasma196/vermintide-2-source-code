return {
	wind = "beasts",
	wind_strength = 2,
	seed = 5923569,
	objectives = {
		{
			display_name = "objective_targets_name",
			level_id = "dlc_scorpion_alleys_beasts",
			base_level_id = "dlc_scorpion_alleys",
			objective_type = "targets",
			objective_settings = {
				objective_lists = "weave_22",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_kill_enemies_start",
			end_zone_name = "end_zone_03",
			show_bar = true,
			conflict_settings = "default_weave",
			level_seed = 295720, 
			system_seeds = {
				pickups = 48294,
			},
			spawning_settings = {
				main_path_spawning = {
					
					
					
					{percentage = 2, terror_event_name = "main_path_specials_aoe_skaven_short_cata", percentage_spawn_offset = 5},

					{percentage = 22, terror_event_name = "main_path_specials_buff_beastmen_medium", percentage_spawn_offset = 15},
					{percentage = 22, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 22, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 25},

					{percentage = 28, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 5},

					{percentage = 57, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 15},
					{percentage = 57, terror_event_name = "main_path_theme_shields_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 57, terror_event_name = "main_path_specials_disablers_skaven_short", percentage_spawn_offset = 15},

					{percentage = 67, terror_event_name = "main_path_specials_ranged_skaven_short_cata", percentage_spawn_offset = 10},

					{percentage = 74, terror_event_name = "main_path_theme_armored_skaven_medium", percentage_spawn_offset = 15},
					{percentage = 74, terror_event_name = "main_path_standard_skaven_medium_medium", percentage_spawn_offset = 10},
					{percentage = 74, terror_event_name = "main_path_specials_ranged_skaven_short", percentage_spawn_offset = 20},
				},
				terror_event_trickle = "trickle_event_skaven_small"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_026" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_005" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_006" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_025" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_030" ] = {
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
				[ "mutator_item_spawner_019" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
			},
			spawning_seed = 3654632 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_beasts",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 5684648, 
			system_seeds = {
				pickups = 8721685,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "eshin_swarm", percentage_spawn_offset = 0 },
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
			allow_mutator_item_respawning = true,
			spawning_seed = 549684, 
		}
	}
}
