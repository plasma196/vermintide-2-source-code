return {
	wind = "beasts",
	wind_strength = 5,
	seed = 238947,
	objectives = {
		{
			display_name = "objective_targets_name",
			level_id = "dlc_scorpion_rubble_beasts",
			base_level_id = "dlc_scorpion_rubble",
			objective_type = "targets",
			terror_events = {
				"weave_spot_event_boss_rat_ogre_nodelay",
				"objective_event_beastmen",
				"weave_spot_event_boss_stormfiend_nodelay",
				"weave_spot_event_boss_minotaur_nodelay",
				"capture_point_1_event_small",
			},
			objective_settings = {
				objective_lists = "weave_30",
			},
			bonus_time_on_complete = WeaveSettings.bonus_time,
			objective_start_flow_event = "weave_objective_targets_start",
			end_zone_name = "end_zone_02",
			show_bar = true,
			conflict_settings = "weave_skaven_beastmen",
			level_seed = 4093782, 
			system_seeds = {
				pickups = 95372,
			},
			spawning_settings = {
				main_path_spawning = {
					
					{percentage = 02, terror_event_name = "main_path_standard_skaven_small_medium", percentage_spawn_offset = 7},
					{percentage = 02, terror_event_name = "main_path_specials_ranged_skaven_medium", percentage_spawn_offset = 13},
					{percentage = 02, terror_event_name = "main_path_event_boss_beastmen_minotaur", percentage_spawn_offset = 13},
					
					{percentage = 15, terror_event_name = "main_path_theme_archers_beastmen_medium", percentage_spawn_offset = 10},
					{percentage = 15, terror_event_name = "main_path_theme_berzerkers_skaven_medium", percentage_spawn_offset = 10},

					{percentage = 27, terror_event_name = "main_path_specials_aoe_skaven_short", percentage_spawn_offset = 10},

					
					{percentage = 30, terror_event_name = "main_path_event_boss_skaven_rat_ogre", percentage_spawn_offset = 10},
					{percentage = 30, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 10},
					
					{percentage = 45, terror_event_name = "main_path_standard_beastmen_small_medium", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_theme_shields_skaven_short", percentage_spawn_offset = 10},
					{percentage = 45, terror_event_name = "main_path_specials_buff_beastmen_short", percentage_spawn_offset = 10},

					{percentage = 48, terror_event_name = "main_path_specials_disablers_skaven_short_cata", percentage_spawn_offset = 10},
					
					{percentage = 72, terror_event_name = "main_path_event_boss_beastmen_minotaur", percentage_spawn_offset = 15},
					{percentage = 72, terror_event_name = "main_path_specials_disablers_skaven_medium", percentage_spawn_offset = 10},
					
				},
				terror_event_trickle = "trickle_event_beastmen_small"
			},
			mutator_item_config = {
				[ "mutator_item_spawner_006" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_007" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_008" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_013" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_012" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
				[ "mutator_item_spawner_016" ] = {
					unit_name = "units/weave/beasts/beast_totem_mutator",
					unit_extension_template = "destructible_objective_unit",
					extension_init_data = {	health_system = { health = 5, damage_cap_per_hit = 1 },  hit_reaction_system = { hit_reaction_template = "level_object" } },
				},
			},
			spawning_seed = 493207 
		},
		{
			display_name = "objective_waves_name",
			level_id = "dlc_scorpion_arena_temple_beasts",
			objective_start_flow_event = "weave_objective_waves_start",
			conflict_settings = "weave_disabled",
			level_seed = 403826, 
			system_seeds = {
				pickups = 938472,
			},
			spawning_settings = {
				main_path_spawning = {
					{percentage = 0, terror_event_name = "beastmen_charge_event_short", percentage_spawn_offset = 0 },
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
			spawning_seed = 492374, 
		}
	}
}