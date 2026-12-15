require "scripts/settings/profiles/career_constants"
local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {







	
	
	
	
	
	

	
	sienna_scholar_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	sienna_scholar_ability_cooldown_on_damage_taken = {
		bonus = 0.3,
	},

	

	
	sienna_scholar_passive_crit_chance = {
		bonus = 0.06,
		max_stacks = 5,
	},

	
	sienna_scholar_passive = {
		chunk_size = 9,
	},
	sienna_scholar_passive_ranged_damage = {
		multiplier = 0.1,
	},

	
	
	sienna_scholar_reaper = {
	},
	sienna_scholar_bloodlust = {
	},
	sienna_scholar_conqueror = {
	},

	
	sienna_scholar_ranged_power_ascending_descending = {
		max_sub_buff_stacks = 25,
		update_frequency = 1,
	},
	sienna_scholar_ranged_power_ascending_descending_buff = {
		multiplier = 0.01,
		max_stacks = 25,
	},
	sienna_scholar_crit_chance_above_health_threshold = {
		activation_health = 0.8,
	},
	sienna_scholar_crit_chance_above_health_threshold_buff = {
		bonus = 0.1,
	},
	sienna_scholar_increased_attack_speed = {
		multiplier = 0.05,
	},

	
	sienna_scholar_passive_increased_attack_speed_from_overcharge = {
		chunk_size = 9,
	},
	sienna_scholar_passive_increased_attack_speed = {
		multiplier = 0.02,
		max_stacks = 5,
	},
	sienna_scholar_passive_increased_power_level_on_high_overcharge = {
		chunk_size = 42,
	},
	sienna_scholar_passive_increased_power_level_on_high_overcharge_buff = {
		multiplier = 0.2,
	},
	sienna_scholar_passive_overcharge_pause_on_special_kill_buff = {
		multiplier = -1,
		duration = 12,
	},

	
	sienna_scholar_damage_taken_on_elite_or_special_kill_buff = {
		multiplier = -0.1,
		duration = 10,
		max_stacks = 3,
	},
	sienna_scholar_move_speed_on_critical_hit_buff = {
		multiplier = 1.05,
		duration = 10,
		max_stacks = 3,
	},
	
	
	sienna_scholar_activated_ability_no_overcharge = {
		duration = 12,
		max_stacks = 1,
		multiplier = -0.5,
	},

	sienna_scholar_vent_zone = {
		multiplier = -0.8,
	},
	sienna_scholar_vent_zone_buff = {
		multiplier = 0.2,
	},
	sienna_scholar_activated_ability_heal = {
		bonus = 35,
	},


	
	
	
	
	
	

	
	sienna_adept_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	sienna_adept_ability_cooldown_on_damage_taken = {
		bonus = 0.5,
	},
	

	
	sienna_adept_passive = {
		duration = 6,
	},

	tranquility = {
		multiplier = 3,
	},

	
	sienna_adept_passive_overcharge_charge_speed_increased = {
		chunk_size = 6,
	},
	sienna_adept_passive_overcharge_charge_speed_increased_buff = {
		multiplier = -0.1,
	},
	sienna_adept_passive_ranged_damage = {
		multiplier = 0.1,
	},

	
	
	sienna_adept_vanguard = {
	},
	sienna_adept_bloodlust = {
	},
	sienna_adept_conqueror = {
	},

	
	sienna_adept_power_level_on_full_charge = {
		multiplier = 0.5,
	},
	sienna_adept_attack_speed_on_enemies_hit = {
		required_targets = 4,
	},
	sienna_adept_attack_speed_on_enemies_hit_buff = {
		multiplier = 0.15,
		duration = 5,
	},

	
	sienna_adept_improved_tranquility = {
		multiplier = 1,
	},
	sienna_adept_passive_cooldown = {
		duration = 3,
	},
	sienna_adept_passive_charge_speed_increased_buff = {
		multiplier = -0.4,
	},

	
	sienna_adept_damage_reduction_on_ignited_enemy_buff = {
		multiplier = -0.08,
		duration = 5,
		max_stacks = 3,
	},
	sienna_adept_cooldown_reduction_on_burning_enemy_killed = {
		cooldown_reduction = 0.03,
		internal_cooldown = 0.5,
	},
	sienna_adept_increased_burn_damage = {
		multiplier = 1,
	},
	sienna_adept_reduced_non_burn_damage = {
		multiplier = -0.15,
	},

	
	sienna_adept_ability_trail_double = {
		duration = 10,
	},
	sienna_adept_activated_ability_distance = {
		display_multiplier = 0.5,
	},
	sienna_adept_activated_ability_cooldown = {
		multiplier = -0.4,
	},

	
	
	
	
	
	

	
	sienna_unchained_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	sienna_unchained_ability_cooldown_on_damage_taken = {
		bonus = 0.5,
	},

	
	sienna_unchained_activated_ability = {
		duration = 2,
	},

	
	sienna_unchained_passive = {
		multiplier = -0.5,
	},

	
	sienna_unchained_passive_increased_melee_power_on_overcharge = {
		chunk_size = 6,
	},
	sienna_unchained_passive_melee_power_on_overcharge = {
		multiplier = 0.12,
		max_stacks = 5,
	},
	
	sienna_unchained_attack_speed_on_high_overcharge = { 
		chunk_size = 6,
	},
	sienna_unchained_attack_speed_on_high_overcharge_buff = { 
		multiplier = 0.03,
		max_stacks = 5,
	},
	

	
	
	sienna_unchained_vanguard = {
	},
	sienna_unchained_reaper = {
	},
	sienna_unchained_conqueror = {
	},

	
	
	sienna_unchained_ranged_charge_speed_increased_cost = {
		max_stacks_description = 10, 
	},
	sienna_unchained_ranged_charge_speed_buff = {
		multiplier = -0.5,
	},
	sienna_unchained_ranged_charge_cost_buff = {
		multiplier = 0.5,
	},
	sienna_unchained_cdr_on_high_overcharge = {
		update_frequency = 1,
		min_overcharge = 0.75,
	},
	sienna_unchained_cdr_on_high_overcharge_buff = {
		bonus = 0.0375,
		description_multiplier = 0.15, 
		max_stacks = 10,
	},
	








	sienna_unchained_exploding_burning_enemies = {

		proc_chance = 0.25, 
	},

	
	sienna_unchained_passive_overcharged_blocks = {
		multiplier = 0.5,
	},
	sienna_unchained_reduced_vent_damage = {
		multiplier = -0.5,
	},
	sienna_unchained_increased_vent_speed = {
		multiplier = 0.30,
	},
	sienna_unchained_reduced_damage_taken_after_venting_buff = {
		multiplier = -0.05,
		max_stacks = 3,
		duration = 15,
	},
	sienna_unchained_reduced_passive_overcharge_after_venting_buff = {
		multiplier = -0.166,
		max_stacks = 3,
		duration = 15,
	},

	
	sienna_unchained_burning_enemies_reduced_damage = {
		multiplier = -0.3,
	},
	sienna_unchained_reduced_overcharge = {
		multiplier = -0.1,
	},
	
	sienna_unchained_free_burn_push_buff = {
		max_stacks = 2,
	},
	

	
	
	sienna_unchained_activated_ability_power_on_overcharge_vented_buff = {
		multiplier = 0.05,
		duration = 10,
		max_stacks = 5,
		stack_threshold = 0.16, 
	},
	
	sienna_unchained_activated_ability_pulse = {
		duration = 10,
	},
	sienna_unchained_activated_ability_temp_health = {
		heal_amount = 30,
		heal_amount_versus = 20,
	},
	sienna_unchained_activated_ability_power_on_enemies_hit_buff = {
		multiplier = 0.05,

		duration = 10, 
		max_stacks = 5,
	},
}








TalentBuffTemplates = TalentBuffTemplates or {}
TalentBuffTemplates.bright_wizard = {

	
	
	
	
	
	

	sienna_scholar_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	sienna_scholar_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	sienna_scholar_passive = {
		buffs = {
			{
				buff_to_add = "sienna_scholar_passive_crit_chance",
				update_func = "activate_buff_stacks_based_on_overcharge_chunks",
				max_stacks = 5,
			}
		},
	},
	sienna_scholar_passive_crit_chance = {
		buffs = {
			{
				icon = "sienna_scholar_passive",
				stat_buff = "critical_strike_chance",
				max_stacks = 10,
			}
		},
	},
	sienna_scholar_passive_ranged_damage = {
		buffs = {
			{
				stat_buff = "increased_weapon_damage_ranged",
			}
		},
	},
	sienna_scholar_passive_max_overcharge = {
		buffs = {
			{
				stat_buff = "max_overcharge",
				multiplier = CareerConstants.bw_scholar.perk_3_max_overcharge,
			}
		}
	},
	sienna_scholar_overcharge_no_slow = {
		buffs = {
			{
				perks = { buff_perks.overcharge_no_slow },
			}
		},
	},

	
	
	sienna_scholar_reaper = {
		buffs = {
			{
				name = "reaper",
				event = "on_player_damage_dealt",
				buff_func = "heal_damage_targets_on_melee",
				bonus = 0.25,
				multiplier = -0.05,
				max_targets = 5,
				perks = { buff_perks.linesman_healing },
			},
		}
	},
	sienna_scholar_bloodlust = {
		buffs = {
			{
				name = "bloodlust",
				event = "on_kill",
				buff_func = "heal_percentage_of_enemy_hp_on_melee_kill",
				multiplier = 0.45,
				heal_cap = 0.25,
				perks = { buff_perks.smiter_healing },
			},
		}
	},
	sienna_scholar_conqueror = {
		buffs = {
			{
				name = "conqueror",
				event = "on_healed_consumeable",
				buff_func = "heal_other_players_percent_at_range",
				multiplier = 0.2,
				range = 10,
			},
		}
	},

	
	sienna_scholar_ranged_power_ascending_descending = {
		buffs = {
			{
				update_func = "update_ascending_descending_buff_stacks_on_time",
				buff_to_add = "sienna_scholar_ranged_power_ascending_descending_buff",
			},
		}
	},
	sienna_scholar_ranged_power_ascending_descending_buff = {
		buffs = {
			{
				icon = "sienna_scholar_ranged_power_ascending_descending",
				stat_buff = "power_level_ranged",
				max_stacks = 25,
			}
		},
	},
	sienna_scholar_crit_chance_above_health_threshold = {
		buffs = {
			{
				update_func = "activate_buff_on_health_percent",
				buff_to_add = "sienna_scholar_crit_chance_above_health_threshold_buff",
				activation_health = 0.8,
			},
		}
	},
	sienna_scholar_crit_chance_above_health_threshold_buff = {
		buffs = {
			{
				icon = "sienna_scholar_crit_chance_above_health_threshold",
				stat_buff = "critical_strike_chance",
				max_stacks = 1,
			}
		},
	},
	sienna_scholar_increased_attack_speed = {
		buffs = {
			{
				stat_buff = "attack_speed",
			}
		},
	},

	
	sienna_scholar_passive_increased_attack_speed_from_overcharge = {
		buffs = {
			{
				buff_to_add = "sienna_scholar_passive_increased_attack_speed",
				update_func = "activate_buff_stacks_based_on_overcharge_chunks",
				max_stacks = 5,
			}
		},
	},
	sienna_scholar_passive_increased_attack_speed = {
		buffs = {
			{
				icon = "scholar_4_3",
				stat_buff = "attack_speed",
			}
		},
	},
	sienna_scholar_passive_increased_power_level_on_high_overcharge = {
		buffs = {
			{
				buff_to_add = "sienna_scholar_passive_increased_power_level_on_high_overcharge_buff",
				update_func = "activate_server_buff_stacks_based_on_overcharge_chunks",
			}
		},
	},
	sienna_scholar_passive_increased_power_level_on_high_overcharge_buff = {
		buffs = {
			{
				icon = "scholar_4_2",
				stat_buff = "power_level_ranged",
			}
		},
	},

	sienna_scholar_passive_overcharge_pause_on_special_kill = {
		buffs = {
			{
				event = "on_kill",
				buff_to_add = "sienna_scholar_passive_overcharge_pause_on_special_kill_buff",
				buff_func = "add_buff_on_special_kill"
			}
		},
	},
	sienna_scholar_passive_overcharge_pause_on_special_kill_buff = {
		buffs = {
			{
				icon = "scholar_4_1",
				stat_buff = "reduced_overcharge",
				refresh_durations = true,
				max_stacks = 1,
			}
		},
	},

	
	sienna_scholar_damage_taken_on_elite_or_special_kill = {
		buffs = {
			{
				event = "on_kill",
				buff_to_add = "sienna_scholar_damage_taken_on_elite_or_special_kill_buff",
				buff_func = "add_buff_on_elite_or_special_kill"

			}
		},
	},
	sienna_scholar_damage_taken_on_elite_or_special_kill_buff = {
		buffs = {
			{
				icon = "sienna_scholar_damage_taken_on_elite_or_special_kill",
				stat_buff = "damage_taken",
				refresh_durations = true,
			}
		},
	},
	sienna_scholar_vent_zone = {
		buffs = {
			{
				update_func = "sienna_scholar_vent_zone_update",
				buff_to_add = "sienna_scholar_vent_zone_buff",
				stat_buff = "vent_damage",
				
				update_frequency = 1,
				radius = 7,
			}
		}
	},
	sienna_scholar_vent_zone_buff = {
		buffs = {
			{
				icon = "sienna_scholar_activated_ability_dump_overcharge",
				stat_buff = "vent_damage",
				debuff = true,
				max_stacks = 3,
				
			}
		}
	},
	sienna_scholar_move_speed_on_critical_hit = {
		buffs = {
			{
				event = "on_critical_hit",
				buff_to_add = "sienna_scholar_move_speed_on_critical_hit_buff",
				buff_func = "add_buff"

			}
		},
	},
	sienna_scholar_move_speed_on_critical_hit_buff = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
				icon = "sienna_scholar_move_speed_on_critical_hit",
				refresh_durations = true,
			}
		},
	},
	
	
	sienna_scholar_activated_ability_no_overcharge = {
		buffs = {
			{
				icon = "sienna_scholar_overcharge_no_slow",
				refresh_durations = true,
				priority_buff = true,
				stat_buff = "reduced_ranged_charge_time",
				perks = { buff_perks.no_overcharge_explosion }, 
			}
		},
	},

	sienna_scholar_activated_ability_crit_refresh_cooldown = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "sienna_scholar_refund_activated_ability_cooldown",
			}
		},
	},

	
	
	
	
	
	

	sienna_adept_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	sienna_adept_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	sienna_adept_passive = {
		buffs = {
			{
				icon = "sienna_adept_passive",
				is_cooldown = true,
				max_stacks = 1,
				refresh_durations = true,
				duration_end_func = "add_buff_local",
				buff_to_add = "tranquility",
			},
		}
	},
	sienna_adept_passive_cooldown = {
		buffs = {
			{
				icon = "sienna_adept_passive",
				is_cooldown = true,
				max_stacks = 1,
				refresh_durations = true,
				duration_end_func = "add_buff_local",
				buff_to_add = "tranquility",
			},
		}
	},
	sienna_adept_passive_ranged_damage = {
		buffs = {
			{
				stat_buff = "increased_weapon_damage_ranged",
			}
		},
	},
	sienna_adept_passive_overcharge_charge_speed_increased = {
		buffs = {
			{
				buff_to_add = "sienna_adept_passive_overcharge_charge_speed_increased_buff",
				update_func = "activate_buff_stacks_based_on_overcharge_chunks",
				max_stacks = 5,
			}
		},
	},
	sienna_adept_passive_overcharge_charge_speed_increased_buff = {
		buffs = {
			{
				icon = "sienna_scholar_activated_ability_dump_overcharge",
				stat_buff = "reduced_ranged_charge_time",
				max_stacks = 3,
			}
		},
	},
	sienna_adept_passive_reset_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reset_tranquility",
			},
		}
	},
	sienna_adept_passive_reset_on_spell_used = {
		buffs = {
			{
				event = "on_spell_used",
				buff_func = "reset_tranquility",
			}
		}
	},
	tranquility = {
		buffs = {
			{
				icon = "sienna_adept_passive",
				priority_buff = true,
				stat_buff = "overcharge_regen",
				max_stacks = 1,
			},
		}
	},
	
	
	
	sienna_adept_vanguard = {
		buffs = {
			{
				name = "vanguard",
				event = "on_stagger",
				buff_func = "heal_stagger_targets_on_melee",
				multiplier = 1,
				perks = { buff_perks.tank_healing },
			},
		}
	},
	sienna_adept_bloodlust = {
		buffs = {
			{
				name = "bloodlust",
				event = "on_kill",
				buff_func = "heal_percentage_of_enemy_hp_on_melee_kill",
				multiplier = 0.45,
				heal_cap = 0.25,
				perks = { buff_perks.smiter_healing },
			},
		}
	},
	sienna_adept_conqueror = {
		buffs = {
			{
				name = "conqueror",
				event = "on_healed_consumeable",
				buff_func = "heal_other_players_percent_at_range",
				multiplier = 0.2,
				range = 10,
			},
		}
	},

	
	sienna_adept_power_level_on_full_charge = {
		buffs = {
			{
				event = "on_full_charge",
				buff_func = "add_buff",
				buff_to_add = "sienna_adept_power_level_on_full_charge_buff",
				stat_buff = "full_charge_boost",
				perks = { buff_perks.full_charge_boost },
			}
		},
	},
	sienna_adept_power_level_on_full_charge_buff = {
		buffs = {
			{
				event = "on_charge_finished",
				remove_on_proc = true,
				icon = "sienna_adept_power_level_on_full_charge",
				buff_func = "dummy_function",
				max_stacks = 1,
				priority_buff = true,
			}
		},
	},
	sienna_adept_attack_speed_on_enemies_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "sienna_adept_add_attack_speed_buff_on_enemies_hit",
				buff_to_add = "sienna_adept_attack_speed_on_enemies_hit_buff"
			}
		},
	},
	sienna_adept_attack_speed_on_enemies_hit_buff = {
		buffs = {
			{
				stat_buff = "attack_speed",
				icon = "sienna_adept_attack_speed_on_enemies_hit",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},

	
	sienna_adept_passive_improved = {
		buffs = {
			{
				activation_buff = "tranquility",
				buff_to_add = "sienna_adept_improved_tranquility",
				update_func = "activate_buff_on_other_buff",
			}
		},
	},
	sienna_adept_improved_tranquility = {
		buffs = {
			{
				stat_buff = "overcharge_regen",
				max_stacks = 1,
			},
		}
	},
	sienna_adept_passive_charge_speed_increased = {
		buffs = {
			{
				activation_buff = "tranquility",
				buff_to_add = "sienna_adept_passive_charge_speed_increased_buff",
				update_func = "activate_buff_on_other_buff",
			}
		},
	},
	sienna_adept_passive_charge_speed_increased_buff = {
		buffs = {
			{
				icon = "sienna_adept_passive_charge_speed_increased",
				stat_buff = "reduced_ranged_charge_time",
				max_stacks = 1,
			}
		},
	},

	
	sienna_adept_damage_reduction_on_ignited_enemy = {
		buffs = {
			{
				event = "on_enemy_ignited",
				buff_func = "sienna_adept_add_damage_reduction_buff_on_ignited_enemy",
				buff_to_add = "sienna_adept_damage_reduction_on_ignited_enemy_buff",
				require_alive_enemy = true,
			}
		},
	},
	sienna_adept_damage_reduction_on_ignited_enemy_buff = {
		buffs = {
			{
				icon = "sienna_adept_damage_reduction_on_ignited_enemy",
				stat_buff = "damage_taken",
				refresh_durations = true,
			}
		},
	},
	sienna_adept_cooldown_reduction_on_burning_enemy_killed = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "sienna_adept_reduce_activated_ability_cooldown_on_burning_enemy_killed",
			}
		},
	},
	sienna_adept_increased_burn_damage = {
		buffs = {
			{
				stat_buff = "increased_burn_dot_damage",
			}
		},
	},
	sienna_adept_reduced_non_burn_damage = {
		buffs = {
			{
				stat_buff = "reduced_non_burn_damage",
			}
		},
	},
	
	
	sienna_adept_ability_trail_double = {
		buffs = {
			{
				icon = "sienna_adept_activated_ability_dump_overcharge",
				max_stacks = 1,
				remove_buff_func = "sienna_adept_double_trail_talent_start_ability_cooldown_add",
				perks = { buff_perks.free_ability },
				buff_to_add = "sienna_adept_ability_trail_double_remove",
			}
		}
	},
	sienna_adept_ability_trail_double_remove = {
		buffs = {
			{
				max_stacks = 1,
				duration = 0,
				remove_buff_func = "sienna_adept_double_trail_talent_start_ability_cooldown",
			}
		}
	},
	sienna_adept_activated_ability_cooldown = {
		buffs = {
			{

				
				apply_buff_func = "add_modify_ability_max_cooldown",
				remove_buff_func = "remove_modify_ability_max_cooldown",
				
			}
		}
	},

	
	
	
	
	
	

	sienna_unchained_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	sienna_unchained_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	sienna_unchained_passive = {
		buffs = {
			{
				stat_buff = "damage_taken_to_overcharge",
				perks = { buff_perks.sienna_unchained },
			}
		},
	},
	sienna_unchained_passive_overcharged_blocks = {
		buffs = {
			{
				perks = { buff_perks.overcharged_block },
			}
		},
	},
	sienna_unchained_passive_increased_melee_power_on_overcharge = {
		buffs = {
			{
				buff_to_add = "sienna_unchained_passive_melee_power_on_overcharge",
				update_func = "activate_server_buff_stacks_based_on_overcharge_chunks",
			}
		},
	},
	sienna_unchained_passive_melee_power_on_overcharge = {
		buffs = {
			{
				icon = "sienna_unchained_passive",
				stat_buff = "power_level_melee",
			}
		},
	},
	sienna_unchained_activated_ability = {
		buffs = {
			{
				remove_buff_func = "end_sienna_unchained_activated_ability",
				apply_buff_func = "enter_sienna_unchained_activated_ability",
			},
		},
	},
	
	sienna_unchained_attack_speed_on_high_overcharge = { 
		buffs = {
			{
				update_func = "activate_server_buff_stacks_based_on_overcharge_chunks",
				buff_to_add = "sienna_unchained_attack_speed_on_high_overcharge_buff",
			}
		},
	},
	sienna_unchained_attack_speed_on_high_overcharge_buff = { 
		buffs = {
			{
				stat_buff = "attack_speed",
				
			}
		},
	},
	

	
	
	sienna_unchained_vanguard = {
		buffs = {
			{
				name = "vanguard",
				event = "on_stagger",
				buff_func = "heal_stagger_targets_on_melee",
				multiplier = 1,
				perks = { buff_perks.tank_healing },
			},
		}
	},
	sienna_unchained_reaper = {
		buffs = {
			{
				name = "reaper",
				event = "on_player_damage_dealt",
				buff_func = "heal_damage_targets_on_melee",
				bonus = 0.25,
				multiplier = -0.05,
				max_targets = 5,
				perks = { buff_perks.linesman_healing },
			},
		}
	},
	sienna_unchained_conqueror = {
		buffs = {
			{
				name = "conqueror",
				event = "on_healed_consumeable",
				buff_func = "heal_other_players_percent_at_range",
				multiplier = 0.2,
				range = 10,
			},
		}
	},

	














































	
	sienna_unchained_ranged_charge_speed_increased_cost = {
		buffs = {
			{
				event = "on_melee_hit",
				valid_attack_types = {light_attack = true, heavy_attack = true},
				buff_func = "sienna_unchained_ranged_charge_speed_increased_cost",
				buff_to_add = "sienna_unchained_ranged_charge_speed_increased_cost_counter",
			}
		},
	},
	sienna_unchained_ranged_charge_speed_increased_cost_counter = {
		buffs = {
			{
				icon = "sienna_unchained_activated_ability_radius",
				max_stacks = 10,
				refresh_durations = true,
				is_cooldown = true,
				max_stack_data = {
					buffs_to_add = {"sienna_unchained_ranged_charge_speed_checker",
									"sienna_unchained_ranged_charge_cost_checker"},
				},
				on_max_stacks_func = "add_remove_buffs",
				reset_on_max_stacks = true,
			}
		},
	},
	sienna_unchained_ranged_charge_speed_checker  = {
		buffs = {
			{
				event = "on_charge_started",
				icon = "sienna_unchained_activated_ability_radius",
				stat_buff = "reduced_ranged_charge_time",
				multiplier = buff_tweak_data.sienna_unchained_ranged_charge_speed_buff.multiplier,
				remove_on_proc = true,
				remove_buff_func = "add_buff",
				buff_to_add = "sienna_unchained_ranged_charge_speed_buff",
				max_stacks = 1,
			}
		},
	},
	sienna_unchained_ranged_charge_speed_buff = {
		buffs = {
			{
				event = "on_charge_finished",
				remove_on_proc = true,
				icon = "sienna_unchained_activated_ability_radius",
				stat_buff = "reduced_ranged_charge_time",
				max_stacks = 1,
			}
		},
	},
	sienna_unchained_ranged_charge_cost_checker  = {
		buffs = {
			{
				event = "on_charge_started",
				
				remove_on_proc = true,
				remove_buff_func = "add_buff",
				buff_to_add = "sienna_unchained_ranged_charge_cost_buff",
				max_stacks = 1,
			}
		},
	},
	sienna_unchained_ranged_charge_cost_buff = {
		buffs = {
			{
				event = "on_charge_finished",
				
				stat_buff = "reduced_overcharge_from_charged_spells",
				max_stacks = 1,
				buff_func = "add_buff_remove_self_after_local",
				buff_to_add = "sienna_unchained_ranged_charge_cost_grace_period",
			}
		},
	},
	sienna_unchained_ranged_charge_cost_grace_period = {
		buffs = {
			{
				
				stat_buff = "reduced_overcharge_from_charged_spells",
				multiplier = buff_tweak_data.sienna_unchained_ranged_charge_cost_buff.multiplier,
				max_stacks = 1,
				duration = 0.5,
				refresh_durations = true,
			}
		},
	},
	
	sienna_unchained_cdr_on_high_overcharge = {
		buffs = {
			{
				update_func = "sienna_unchained_cdr_on_high_overcharge",
				buff_to_add = "sienna_unchained_cdr_on_high_overcharge_buff",
			}
		},
	},
	sienna_unchained_cdr_on_high_overcharge_buff = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
				icon = "sienna_unchained_cooldown_high_overcharge",
				refresh_durations = true,
			}
		},
	},
	sienna_unchained_cdr_on_high_overcharge_grace_period_buff = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
				icon = "sienna_unchained_cooldown_high_overcharge",
				bonus = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge_buff.bonus,
				multiplier = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge_buff.multiplier,
				max_stacks = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge_buff.max_stacks,
				refresh_durations = true,
				duration = 1.5,
				refresh_other_stacks_on_remove = true,
			}
		},
	},
	sienna_unchained_cdr_on_high_overcharge_converter = {
		buffs = {
			{
				update_func = "sienna_unchained_cdr_on_high_overcharge_converter",
				buffs_to_add = {"sienna_unchained_cdr_on_high_overcharge_buff",
								"sienna_unchained_cdr_on_high_overcharge_grace_period_buff",},
				min_overcharge = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge.min_overcharge
			}
		},
	},
	

	sienna_unchained_exploding_burning_enemies = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "sienna_on_kill_explosion",

			}
		},
	},

	
	sienna_unchained_reduced_vent_damage = {
		buffs = {
			{
				stat_buff = "vent_damage",
			}
		}
	},
	sienna_unchained_increased_vent_speed = {
		buffs = {
			{
				stat_buff = "vent_speed",
			}
		}
	},
	sienna_unchained_reduced_damage_taken_after_venting = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "sienna_unchained_add_buff_on_vent_damage",
				buffs_to_add = {"sienna_unchained_reduced_damage_taken_after_venting_buff", "sienna_unchained_reduced_passive_overcharge_after_venting_buff"},
			}
		},
	},
	sienna_unchained_reduced_damage_taken_after_venting_buff = {
		buffs = {
			{
				stat_buff = "damage_taken",
				icon = "sienna_unchained_reduced_damage_taken_after_venting",
				refresh_durations = true,

				
				refresh_other_stacks_on_remove = true,
				refresh_other_stacks_on_remove_duration = 3,
				
			}
		},
	},
	sienna_unchained_reduced_passive_overcharge_after_venting_buff = {
		buffs = {
			{
				stat_buff = "reduced_overcharge_from_passive",
				refresh_durations = true,

				
				refresh_other_stacks_on_remove = true,
				refresh_other_stacks_on_remove_duration = 3,
				
			}
		},
	},

	
	sienna_unchained_burning_enemies_reduced_damage = {
		buffs = {
			{
				stat_buff = "damage_taken_burning_enemy",
			}
		},
	},
	
	sienna_unchained_free_burn_push = {
		buffs = {
			{
				event = "on_block",
				buff_func = "add_buff_local",
				buff_to_add = "sienna_unchained_free_burn_push_buff",
				perks = { buff_perks.sienna_unchained_burn_push },
			}
		},
	},
	sienna_unchained_free_burn_push_buff = {
		buffs = {
			{
				icon = "sienna_unchained_burn_push",
				perks = { buff_perks.no_push_fatigue_cost },
			}
		}
	},
	sienna_unchained_free_burn_push_remover = {
		buffs = {
			{
				event = "on_push_used",
				buff_func = "remove_buff_stack",
				remove_buff_stack_data = {
					{
						buff_to_remove = "sienna_unchained_free_burn_push_buff",
						num_stacks = 1,
					}
				},
			}
		}
	},
	

	
	sienna_unchained_health_to_ult = {
		buffs = {
			{
				update_func = "activate_buff_stacks_based_on_overcharge_chunks",
				buff_to_add = "sienna_unchained_health_to_cooldown_buff",
				chunk_size = 40,
				max_stacks = 1,
			},
		}
	},

	sienna_unchained_health_to_cooldown_buff = {
		buffs = {
			{

				icon =	"sienna_unchained_vent_overheat_on_low_health", 
				update_func = "sienna_unchained_health_to_cooldown_update",
				frequency = 0.5,
			},
		}
	},

	sienna_unchained_reduced_overcharge = {
		buffs = {
			{
				stat_buff = "reduced_overcharge",
			}
		}
	},
	
	
	sienna_unchained_activated_ability_pulse = {
        buffs = {
            {
                update_func = "sienna_unchained_activated_ability_pulse_update",
				apply_buff_func = "sienna_unchained_activated_ability_pulse_vfx", 
                reapply_buff_func = "sienna_unchained_activated_ability_pulse_vfx", 

                remove_buff_func = "sienna_unchained_activated_ability_pulse_remove",
                max_stacks = 1,
                pulse_frequency = 0.5,
                refresh_durations = true,
            },
        }
    },

	sienna_unchained_activated_ability_power_on_enemies_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "sienna_unchained_activated_ability_power_on_enemies_hit",
				buff_to_add = "sienna_unchained_activated_ability_power_on_enemies_hit_buff",
				max_stacks = 1,
			},
		}
	},
	sienna_unchained_activated_ability_power_on_enemies_hit_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "sienna_unchained_activated_ability_radius",
				refresh_durations = true,
			}
		},
	},

	
	sienna_unchained_activated_ability_power_on_overcharge_vented_buff = {
		buffs = {
			{
				icon = "unchained_6_1",
				stat_buff = "power_level",
				refresh_durations = true,
			}
		},
	},
	
}

	
	
	
	
	
	

TalentTrees = TalentTrees or {}
TalentTrees.bright_wizard = {
	{

		{ "sienna_scholar_thp_linesman", "sienna_scholar_thp_smiter", "sienna_scholar_thp_ninjafencer"},	
		{ "sienna_scholar_ranged_power_ascending_descending", "sienna_scholar_increased_attack_speed", "sienna_scholar_crit_chance_above_health_threshold"},
		{ "sienna_scholar_smiter_unbalance", "sienna_scholar_linesman_unbalance", "sienna_scholar_power_level_unbalance"},
		{ "sienna_scholar_passive_overcharge_pause_on_special_kill", "sienna_scholar_passive_increased_power_level_on_high_overcharge", "sienna_scholar_passive_increased_attack_speed_from_overcharge"},
		{ "sienna_scholar_damage_taken_on_elite_or_special_kill", "sienna_scholar_vent_zone", "sienna_scholar_move_speed_on_critical_hit" },
		{ "sienna_scholar_activated_ability_no_overcharge", "sienna_scholar_activated_ability_heal", "sienna_scholar_activated_ability_crit_refresh_cooldown"},
	},
	{

		{ "sienna_adept_thp_tank", "sienna_adept_thp_smiter", "sienna_adept_thp_linesman"},	
		{ "sienna_adept_power_level_on_full_charge", "sienna_adept_increased_burn_damage_reduced_non_burn_damage", "sienna_adept_infinite_burn"},
		{ "sienna_adept_tank_unbalance", "sienna_adept_smiter_unbalance", "sienna_adept_power_level_unbalance"},
		{ "sienna_adept_passive_cooldown", "sienna_adept_passive_charge_speed_increased", "sienna_adept_passive_improved"},
		{ "sienna_adept_damage_reduction_on_ignited_enemy", "sienna_adept_cooldown_reduction_on_burning_enemy_killed", "sienna_adept_attack_speed_on_enemies_hit"},
		{ "sienna_adept_activated_ability_cooldown", "sienna_adept_activated_ability_explosion", "sienna_adept_ability_trail_double"},
	},
	{

		{ "sienna_unchained_thp_tank", "sienna_unchained_thp_linesman", "sienna_unchained_thp_smiter"},	

		{ "sienna_unchained_ranged_charge_speed_increased_cost","sienna_unchained_cdr_on_high_overcharge", "sienna_unchained_exploding_burning_enemies",  }, 
		{ "sienna_unchained_tank_unbalance", "sienna_unchained_linesman_unbalance", "sienna_unchained_power_level_unbalance"},
		{ "sienna_unchained_overcharged_blocks", "sienna_unchained_increased_vent_speed", "sienna_unchained_reduced_damage_taken_after_venting_2" },

		{ "sienna_unchained_burning_enemies_reduced_damage", "sienna_unchained_burn_push_2", "sienna_unchained_reduced_overcharge" }, 

		{ "sienna_unchained_activated_ability_fire_aura","sienna_unchained_health_to_ult", "sienna_unchained_activated_ability_temp_health"}, 
	},
}








Talents.bright_wizard = {

	
	
	
	
	
	

	
	
	{
		name = "sienna_scholar_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "sienna_scholar_regrowth",
		buffs = {
			"sienna_scholar_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_bloodlust",
		buffs = {
			"sienna_scholar_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_conqueror",
		buffs = {
			"sienna_scholar_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "sienna_scholar_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "sienna_scholar_regrowth",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "sienna_scholar_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_thp_ninjafencer",
		display_name =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description_values,
		icon = "sienna_scholar_conqueror",
		buffs = {"thp_ninjafencer"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "sienna_scholar_increased_attack_speed",
		description = "sienna_scholar_increased_attack_speed_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_increased_attack_speed.multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_increased_attack_speed",
		buffs = {
			"sienna_scholar_increased_attack_speed"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_scholar_crit_chance_above_health_threshold",
		description = "sienna_scholar_crit_chance_above_health_threshold_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_crit_chance_above_health_threshold_buff.bonus, value_type = "percent" },
			{ value = buff_tweak_data.sienna_scholar_crit_chance_above_health_threshold.activation_health, value_type = "percent" },
		},
		icon = "sienna_scholar_crit_chance_above_health_threshold",
		buffs = {
			"sienna_scholar_crit_chance_above_health_threshold"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_ranged_power_ascending_descending",
		description = "sienna_scholar_ranged_power_ascending_descending_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_ranged_power_ascending_descending_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_scholar_ranged_power_ascending_descending.update_frequency },
			{ value = buff_tweak_data.sienna_scholar_ranged_power_ascending_descending.max_sub_buff_stacks },

		},
		icon = "sienna_scholar_ranged_power_ascending_descending",
		buffs = {
			"sienna_scholar_ranged_power_ascending_descending"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "sienna_scholar_passive_increased_attack_speed_from_overcharge",
		description = "sienna_scholar_passive_increased_attack_speed_from_overcharge_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_passive_increased_attack_speed.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_scholar_passive_increased_attack_speed_from_overcharge.chunk_size },
			{ value = buff_tweak_data.sienna_scholar_passive_increased_attack_speed.max_stacks },
		},
		icon = "scholar_4_3",
		buffs = {
			"sienna_scholar_passive_increased_attack_speed_from_overcharge"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_scholar_passive_increased_power_level_on_high_overcharge",
		description = "sienna_scholar_passive_increased_power_level_on_high_overcharge_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_passive_increased_power_level_on_high_overcharge_buff.multiplier, value_type = "percent" },
		},
		icon = "scholar_4_2",
		buffs = {
			"sienna_scholar_passive_increased_power_level_on_high_overcharge"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_passive_overcharge_pause_on_special_kill",
		description = "sienna_scholar_passive_overcharge_pause_on_special_kill_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_passive_overcharge_pause_on_special_kill_buff.duration },
		},
		icon = "scholar_4_1",
		buffs = {
			"sienna_scholar_passive_overcharge_pause_on_special_kill"
		},
		num_ranks = 1,
	},

	
	{
		name = "sienna_scholar_damage_taken_on_elite_or_special_kill",
		description = "sienna_scholar_damage_taken_on_elite_or_special_kill_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_damage_taken_on_elite_or_special_kill_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_scholar_damage_taken_on_elite_or_special_kill_buff.duration },
			{ value = buff_tweak_data.sienna_scholar_damage_taken_on_elite_or_special_kill_buff.max_stacks }, 
		},
		icon = "sienna_scholar_damage_taken_on_elite_or_special_kill",
		buffs = {
			"sienna_scholar_damage_taken_on_elite_or_special_kill"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_vent_zone",
		description = "sienna_scholar_vent_zone_desc",
		description_values = {
			{ value = -buff_tweak_data.sienna_scholar_vent_zone.multiplier, value_type = "percent" },
			{ value = -buff_tweak_data.sienna_scholar_vent_zone_buff.multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_activated_ability_dump_overcharge",
		buffs = {
			"sienna_scholar_vent_zone",
		},
		num_ranks = 1,
	},
	{
		name = "sienna_scholar_move_speed_on_critical_hit",
		description = "sienna_scholar_move_speed_on_critical_hit_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_move_speed_on_critical_hit_buff.multiplier, value_type = "baked_percent" },
			{ value = buff_tweak_data.sienna_scholar_move_speed_on_critical_hit_buff.duration },
			{ value = buff_tweak_data.sienna_scholar_move_speed_on_critical_hit_buff.max_stacks },
		},
		icon = "sienna_scholar_move_speed_on_critical_hit",
		buffs = {
			"sienna_scholar_move_speed_on_critical_hit"
		},
		num_ranks = 1,
	},
	
	
	{
		name = "sienna_scholar_activated_ability_no_overcharge",
		description = "sienna_scholar_activated_ability_no_overcharge_desc",
		icon = "sienna_scholar_overcharge_no_slow",
		description_values = {
			{ value = 1 + buff_tweak_data.sienna_scholar_activated_ability_no_overcharge.multiplier, value_type = "baked_percent" },
			{ value = buff_tweak_data.sienna_scholar_activated_ability_no_overcharge.duration },
		},
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "sienna_scholar_activated_ability_heal",
		description = "sienna_scholar_activated_ability_heal_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_scholar_activated_ability_heal.bonus },
		},
		icon = "sienna_scholar_activated_ability_heal",
		buffs = {
		},
		num_ranks = 1,
	},
	
	{
		name = "sienna_scholar_activated_ability_crit_refresh_cooldown",
		description = "sienna_scholar_activated_ability_crit_refresh_cooldown_desc",
		icon = "scholar_6_3",
		buffs = {
			"sienna_scholar_activated_ability_crit_refresh_cooldown"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_scholar_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_smiter_unbalance", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_scholar_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_linesman_unbalance", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "sienna_scholar_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_scholar_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	
	
	
	
	
	


	
	
	{
		name = "sienna_adept_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "sienna_adept_regrowth",
		buffs = {
			"sienna_adept_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_adept_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_bloodlust",
		buffs = {
			"sienna_adept_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_adept_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_conqueror",
		buffs = {
			"sienna_adept_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "sienna_adept_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "sienna_adept_regrowth",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_adept_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "sienna_adept_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_adept_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "sienna_adept_conqueror",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "sienna_adept_infinite_burn",
		description = "sienna_adept_infinite_burn_desc",
		icon = "sienna_adept_stun_resistance",
		description_values = {
			
		},
		buffs = {
			
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_power_level_on_full_charge",
		description = "sienna_adept_power_level_on_full_charge_desc",
		icon = "sienna_adept_power_level_on_full_charge",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_power_level_on_full_charge.multiplier, value_type = "percent" },
		},
		buffs = {
			"sienna_adept_power_level_on_full_charge"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_attack_speed_on_enemies_hit",
		description = "sienna_adept_attack_speed_on_enemies_hit_desc",
		icon = "sienna_adept_attack_speed_on_enemies_hit",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_attack_speed_on_enemies_hit.required_targets },
			{ value = buff_tweak_data.sienna_adept_attack_speed_on_enemies_hit_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_adept_attack_speed_on_enemies_hit_buff.duration },
		},
		buffs = {
			"sienna_adept_attack_speed_on_enemies_hit"
		},
		num_ranks = 1,
	},

	
	{
		name = "sienna_adept_passive_charge_speed_increased",
		description = "sienna_adept_passive_charge_speed_increased_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_passive_charge_speed_increased_buff.multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_passive_charge_speed_increased",
		buffs = {
			"sienna_adept_passive_charge_speed_increased"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_passive_improved",
		description = "sienna_adept_passive_improved_desc_2",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_improved_tranquility.multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_passive_improved",
		buffs = {
			"sienna_adept_passive_improved"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_passive_cooldown",
		description = "sienna_adept_passive_cooldown_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_passive_cooldown.duration },
		},
		icon = "sienna_adept_passive_cooldown",
		buffs = {
		},
		num_ranks = 1,
	},

	
	{
		name = "sienna_adept_damage_reduction_on_ignited_enemy",
		description = "sienna_adept_damage_reduction_on_ignited_enemy_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_damage_reduction_on_ignited_enemy_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_adept_damage_reduction_on_ignited_enemy_buff.duration },
			{ value = buff_tweak_data.sienna_adept_damage_reduction_on_ignited_enemy_buff.max_stacks },
		},
		icon = "sienna_adept_damage_reduction_on_ignited_enemy",
		buffs = {
			"sienna_adept_damage_reduction_on_ignited_enemy"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_adept_cooldown_reduction_on_burning_enemy_killed",
		description = "sienna_adept_cooldown_reduction_on_burning_enemy_killed_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_cooldown_reduction_on_burning_enemy_killed.cooldown_reduction, value_type = "percent" },
		},
		icon = "sienna_adept_cooldown_reduction_on_burning_enemy_killed",
		buffs = {
			"sienna_adept_cooldown_reduction_on_burning_enemy_killed"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_increased_burn_damage_reduced_non_burn_damage",
		description = "sienna_adept_increased_burn_damage_reduced_non_burn_damage_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_increased_burn_damage.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_adept_reduced_non_burn_damage.multiplier, value_type = "percent" },
		},
		icon = "bw_2_2",
		buffs = {
			"sienna_adept_increased_burn_damage",
			"sienna_adept_reduced_non_burn_damage"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	
	{
		name = "sienna_adept_ability_trail_double",
		description = "sienna_adept_ability_trail_double_desc",
		icon = "sienna_adept_activated_ability_dump_overcharge",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_ability_trail_double.duration },
		},
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_activated_ability_explosion",
		description = "sienna_adept_activated_ability_explosion_desc",
		description_values = {
		},
		icon = "sienna_adept_activated_ability_explosion",
		buffs = {
		},
		num_ranks = 1,
	},
	
	{
		name = "sienna_adept_activated_ability_distance",
		description = "sienna_adept_activated_ability_distance_desc",
		icon = "sienna_adept_activated_ability_distance",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_activated_ability_distance.display_multiplier, value_type = "percent" },
		},
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_activated_ability_cooldown",
		description = "sienna_adept_activated_ability_cooldown_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_adept_activated_ability_cooldown.multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_activated_ability_cooldown",
		buffs = {
			"sienna_adept_activated_ability_cooldown"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_adept_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_tank_unbalance", 
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_adept_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_smiter_unbalance", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "sienna_adept_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_adept_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	
	
	
	
	

	
	
	{
		name = "sienna_unchained_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "sienna_unchained_regrowth",
		buffs = {
			"sienna_unchained_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_unchained_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "sienna_unchained_bloodlust",
		buffs = {
			"sienna_unchained_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_unchained_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_conqueror",
		buffs = {
			"sienna_unchained_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "sienna_unchained_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "sienna_unchained_regrowth",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_unchained_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "sienna_unchained_bloodlust",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_unchained_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "sienna_unchained_conqueror",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	

	














	
	{
		name = "sienna_unchained_ranged_charge_speed_increased_cost",
		description = "sienna_unchained_ranged_charge_speed_increased_cost_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_ranged_charge_speed_increased_cost.max_stacks_description },
			{ value = buff_tweak_data.sienna_unchained_ranged_charge_speed_buff.multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_activated_ability_radius",
		buffs = {
			"sienna_unchained_ranged_charge_speed_increased_cost",
		},
		num_ranks = 1,
		buffer = "client",
	},
	{
		name = "sienna_unchained_cdr_on_high_overcharge",
		description = "sienna_unchained_cdr_on_high_overcharge_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge.min_overcharge, value_type = "percent" },
			{ value = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge_buff.description_multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_unchained_cdr_on_high_overcharge_buff.max_stacks }
		},
		icon = "sienna_unchained_cooldown_high_overcharge",
		buffs = {
			"sienna_unchained_cdr_on_high_overcharge",
			"sienna_unchained_cdr_on_high_overcharge_converter",
		},
		num_ranks = 1,
		buffer = "client",
	},
	















	{
		name = "sienna_unchained_exploding_burning_enemies",

		description = "sienna_unchained_exploding_burning_enemies_desc_2", 
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_exploding_burning_enemies.proc_chance, value_type = "percent" }, 
		},
		icon = "sienna_unchained_exploding_burning_enemies",
		buffs = {
			"sienna_unchained_exploding_burning_enemies",
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "sienna_unchained_overcharged_blocks",
		description = "sienna_unchained_overcharged_blocks_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_passive_overcharged_blocks.multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_reduced_vent_damage",
		buffs = {
			"sienna_unchained_passive_overcharged_blocks",
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "sienna_unchained_increased_vent_speed",
		description = "sienna_unchained_increased_vent_speed_desc_2",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_increased_vent_speed.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_unchained_reduced_vent_damage.multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_increased_vent_speed",
		buffs = {
			"sienna_unchained_increased_vent_speed",
			"sienna_unchained_reduced_vent_damage"
		},
		num_ranks = 1,
	},
	{
		name = "sienna_unchained_reduced_damage_taken_after_venting_2",
		description = "sienna_unchained_reduced_damage_taken_after_venting_desc_2",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_reduced_damage_taken_after_venting_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.sienna_unchained_reduced_passive_overcharge_after_venting_buff.multiplier, value_type = "percent"},
			{ value = buff_tweak_data.sienna_unchained_reduced_damage_taken_after_venting_buff.duration },
			{ value = buff_tweak_data.sienna_unchained_reduced_damage_taken_after_venting_buff.max_stacks },
			
		},
		icon = "sienna_unchained_reduced_damage_taken_after_venting",
		buffs = {
			"sienna_unchained_reduced_damage_taken_after_venting",
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "sienna_unchained_burning_enemies_reduced_damage",
		description = "sienna_unchained_burning_enemies_reduced_damage_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_burning_enemies_reduced_damage.multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_burning_enemies_reduced_damage",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	{
		name = "sienna_unchained_burn_push_2",
		description = "sienna_unchained_burn_push_desc_3", 
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_free_burn_push_buff.max_stacks},
		},
		icon = "sienna_unchained_burn_push",
		buffs = {
			"sienna_unchained_free_burn_push",
			"sienna_unchained_free_burn_push_remover",
		},
		num_ranks = 1,
		buffer = "both",
	},
	

	
	{
		name = "sienna_unchained_health_to_ult",

		description = "sienna_unchained_health_to_ult_desc_2", 
		description_values = {
		},
		icon = "sienna_unchained_vent_overheat_on_low_health",
		buffs = {
			"sienna_unchained_health_to_ult",
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "sienna_unchained_reduced_overcharge",
		description = "sienna_unchained_reduced_overcharge_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_reduced_overcharge.multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_reduced_overcharge",
		buffs = {
			"sienna_unchained_reduced_overcharge"
		},
		num_ranks = 1,
	},
	
	

















	{
		name = "sienna_unchained_activated_ability_fire_aura",

		description = "sienna_unchained_activated_ability_fire_aura_desc_2", 
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_activated_ability_power_on_overcharge_vented_buff.multiplier, value_type = "percent" }, 
			{ value = buff_tweak_data.sienna_unchained_activated_ability_power_on_overcharge_vented_buff.stack_threshold, value_type = "percent" }, 
			{ value = buff_tweak_data.sienna_unchained_activated_ability_power_on_overcharge_vented_buff.max_stacks }, 
			{ value = buff_tweak_data.sienna_unchained_activated_ability_pulse.duration },
		},
		icon = "unchained_6_1",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_unchained_activated_ability_temp_health",
		description = "sienna_unchained_activated_ability_temp_health_desc",
		description_values = {
			{ value = buff_tweak_data.sienna_unchained_activated_ability_temp_health.heal_amount },
		},
		icon = "sienna_unchained_activated_ability_temp_health",
		buffs = {},
		attributes = {
			heal_amount = buff_tweak_data.sienna_unchained_activated_ability_temp_health.heal_amount,
		},
		num_ranks = 1,

		mechanism_overrides = {
			versus = {
				description_values = {
					{ value = buff_tweak_data.sienna_unchained_activated_ability_temp_health.heal_amount_versus, },
				},
				attributes = {
					heal_amount = buff_tweak_data.sienna_unchained_activated_ability_temp_health.heal_amount_versus,
				},
			},
		},
	},
	{
		name = "sienna_unchained_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_tank_unbalance", 
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "sienna_unchained_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_linesman_unbalance", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "sienna_unchained_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_unchained_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "sienna_placeholder",
		description = "sienna_placeholder"
	},
}

BuffUtils.copy_talent_buff_names(TalentBuffTemplates.bright_wizard)
BuffUtils.apply_buff_tweak_data( TalentBuffTemplates.bright_wizard, buff_tweak_data )









	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
		
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
		
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	





	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	

	



	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	





	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	