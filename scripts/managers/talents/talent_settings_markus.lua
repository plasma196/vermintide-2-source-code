local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {








	
	
	
	
	
	

	
	markus_huntsman_ability_cooldown_on_hit = {
		bonus = 0.3,
	},
	markus_huntsman_ability_cooldown_on_damage_taken = {
		bonus = 0.4,
	},

	
	markus_huntsman_activated_ability = {
		duration = 6,
		headshot_multiplier = 0.5,
		attack_speed_multiplier = 1.0,
		move_speed_multiplier = 0.9,
		dodge_speed_multiplier = 0.95,
		dodge_distance_multiplier = 0.95,
		reload_speed_multiplier = -0.4,
	},

	
	markus_huntsman_passive = {
		bonus = 1,
	},

	
	markus_huntsman_passive_crit_aura = {

		range = 10, 
	},
	markus_huntsman_passive_crit_aura_buff = {
		bonus = 0.05,
	},
	markus_huntsman_passive_increased_ammunition = {
		multiplier = 0.5,
	},

	
	
	markus_huntsman_vanguard = {
	},
	markus_huntsman_bloodlust = {
	},
	markus_huntsman_conqueror = {
	},

	






	
	markus_huntsman_ranged_pierce_on_crit_buff = {
		bonus = 1,
	},
	
	markus_huntsman_headshot_damage = {
		multiplier = 0.5,
	},

	
	markus_huntsman_headshots_increase_reload_speed_buff = {
		multiplier = -0.2,
		duration = 5,
	},
	markus_huntsman_passive_crit_buff = {
		bonus = 0.25,
	},
	markus_huntsman_passive_temp_health_on_headshot = {

		bonus = 10, 
	},
	markus_huntsman_reload_speed_passive_stacks_buff = {
		multiplier = 0.05,
	},
	markus_huntsman_power_on_headshot_buff = {
		multiplier = 0.05,
		duration = 10,
		max_stacks = 4,
	},
	markus_huntsman_defence_buff = {
		max_stacks = 4,
	},
	markus_huntsman_fast_passive = {
		presentation_multiplier = 0.3,
	},
	
	
	

	
	markus_huntsman_ammo_on_special_kill = {
		ammo_bonus_fraction = 0.1,
	},
	
	
	
	
	
	
	





	markus_huntsman_stacking_damage_reduction_on_kills = {
		description_damage_reduction = 0.1,
		description_max_stacks = 4,
	},
	
	markus_huntsman_improved_crit_aura = {
		bonus_description = 0.1, 
		range = 10,
	},
	markus_huntsman_improved_crit_aura_buff = {
		bonus = 0.05,
	},
	

	
	markus_huntsman_activated_ability_cooldown = {

		multiplier = -0.2, 
	},
	
	markus_huntsman_activated_ability_cooldown_on_kill = {
		multiplier = 0.15,
		duration = 6,
	},
	
	markus_huntsman_activated_ability_duration = {
		duration = 10,
	},
	

	
	
	
	
	
	

	
	markus_knight_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	markus_knight_ability_cooldown_on_damage_taken = {
		bonus = 0.5,
	},

	
	markus_knight_activated_ability = {
		duration = 1.7,
	},

	
	markus_knight_passive = {

		range = 10, 
	},
	markus_knight_passive_defence_aura = {
		multiplier = -0.15,
	},
	markus_knight_passive_defence_aura_range = {
		multiplier = -0.15,
	},

	
	markus_knight_passive_increased_stamina = {
		bonus = 2,
	},
	markus_knight_passive_damage_reduction = {
		multiplier = -0.1,
	},

	
	
	markus_knight_vanguard = {
	},
	markus_knight_reaper = {
	},
	markus_knight_conqueror = {
	},

	
	markus_knight_power_level_impact = {
		multiplier = 0.35,
	},
	markus_knight_power_level_on_stagger_elite = {
		bonus = 0.05,
	},
	markus_knight_power_level_on_stagger_elite_buff = {
		multiplier = 0.15,
		duration = 10,
	},
	markus_knight_cooldown_buff = {
		multiplier = 2,
		duration = 0.5,
	},
	markus_knight_attack_speed_on_push_buff = {
		multiplier = 0.15,
		duration = 3,
	},

	
	markus_knight_improved_passive_defence_aura_buff = {
		multiplier = -0.05,
	},
	markus_knight_passive_block_cost_aura_buff = {
		multiplier = -0.2,
	},
	markus_knight_passive_power_increase_buff = {
		multiplier = 0.1,
	},
	markus_knight_guard_buff = {
		multiplier = -0.5,
		presentation_multiplier = 0.5,
	},
	markus_knight_guard = {
		multiplier = 0.1,
	},
	markus_knight_guard_defence = {
		multiplier = -0.15,
	},
	markus_knight_guard_defence_buff = {
		multiplier = -0.5,
	},

	
	markus_knight_movement_speed_on_incapacitated_allies_buff = {
		multiplier = 1.3
	},
	markus_knight_free_pushes_on_block_buff = {
		duration = 1,
	},
	markus_knight_damage_taken_ally_proximity_buff = {
		max_stacks = 3,
		multiplier = -0.05,
	},
	
	
	markus_knight_ability_invulnerability_buff = {
		duration = 3,
	},
	markus_knight_ability_hit_target_damage_taken = {
		bonus = 20,
		cdr = 0.66,
	},
	markus_knight_ability_attack_speed_enemy_hit_buff = {
		multiplier = 0.03,
		duration = 10,
		max_stacks = 10,
	},
	
	
	
	
	
	
	

	
	markus_mercenary_ability_cooldown_on_hit = {
		bonus = 0.5,
	},
	markus_mercenary_ability_cooldown_on_damage_taken = {
		bonus = 0.5,
	},

	

	
	markus_mercenary_passive = {
		targets = 3,
	},
	markus_mercenary_passive_proc = {
		multiplier = 0.10,
		duration = 6,
	},

	
	markus_mercenary_passive_crit_chance = {
		bonus = 0.05,
	},
	markus_mercenary_passive_hit_mass_reduction = {
		multiplier = -0.25,
	},

	
	
	markus_mercenary_reaper = {
	},
	markus_mercenary_bloodlust = {
	},
	markus_mercenary_conqueror = {
	},

	
	markus_mercenary_increased_damage_on_enemy_proximity = {
		range = 3,
		chunk_size = 1,
	},
	markus_mercenary_damage_on_enemy_proximity = {
		multiplier = 0.05,
		max_stacks = 5,
	},
	markus_mercenary_power_level_cleave = {
		multiplier = 0.5
	},
	markus_mercenary_crit_count = {
		buff_on_stacks = 5,
	},

	
	markus_mercenary_passive_power_level = {
		multiplier = 0.15,
		duration = 6,
	},
	markus_mercenary_passive_improved = {
		targets = 4,
		multiplier = 0.20,
		duration = 6,
	},

	
	markus_mercenary_passive_defence = {
		multiplier = -0.25,
		duration = 6,
	},
	markus_mercenary_dodge_range = {
		multiplier = 1.2,
	},
	markus_mercenary_dodge_speed = {
		multiplier = 1.2,
	},
	markus_mercenary_max_ammo = {
		multiplier = 0.3,
	},
	
	
	markus_mercenary_activated_ability_cooldown_no_heal = {
		multiplier = -0.20,
	},
	markus_mercenary_activated_ability_damage_reduction = {
		multiplier = -0.25,
		duration = 10,
	},
}








TalentBuffTemplates = TalentBuffTemplates or {}
TalentBuffTemplates.empire_soldier = {

	
	
	
	
	
	
		
		
		
		
		
		
	markus_huntsman_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	markus_huntsman_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	markus_huntsman_end_activated_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "end_huntsman_stealth",
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				remove_on_proc = true,
			},
		}
	},
	markus_huntsman_passive = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "markus_huntsman_passive_proc",
			},
		}
	},
	markus_huntsman_auto_headshot_remove = {
		buffs = {
			{
				event = "on_auto_headshot",
				buff_func = "mark_for_delayed_deletion",
				update_func = "delayed_buff_removal",
				reference_buff = "markus_huntsman_passive",
				deletion_delay = 0.05,
			}
		}
	},
	markus_huntsman_passive_on_headshot = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_unmodified_headshot",
				buff_to_add = "markus_huntsman_auto_headshot",
				update_func = "delayed_buff_add",
				reference_buff = "markus_huntsman_passive",
				add_delay = 0.05,
			},
		}
	},
	markus_huntsman_auto_headshot = {
		buffs = {
			{
				icon = "markus_huntsman_passive",
				max_stacks = 10,
				perks = { buff_perks.auto_headshot },
			}
		}
	},
	markus_huntsman_passive_crit_aura = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "markus_huntsman_passive_crit_aura_buff",
			}
		}
	},
	markus_huntsman_passive_crit_aura_buff = {
		buffs = {
			{
				max_stacks = 1,
				stat_buff = "critical_strike_chance",
				icon = "markus_huntsman_crit_aura",
			}
		}
	},
	markus_huntsman_passive_increased_ammunition = {
		buffs = {
			{
				stat_buff = "total_ammo",
			},
		}
	},
	
	markus_huntsman_passive_increased_zoom = {
		buffs = {
			{
				perks = { buff_perks.increased_zoom },
			},
		}
	},
	
	markus_huntsman_passive_no_damage_dropoff = {
		buffs = {
			{
				perks = { buff_perks.no_damage_dropoff }
			},
		}
	},
	markus_huntsman_activated_ability = {
		deactivation_effect = "fx/screenspace_huntsman_skill_02",
		buffs = {
			{
				continuous_effect = "fx/screenspace_huntsman_skill_01",
				
				icon = "markus_huntsman_activated_ability",
				name = "markus_huntsman_activated_ability",
				
				apply_buff_func = "apply_huntsman_activated_ability",
				reapply_buff_func = "apply_huntsman_activated_ability",
				remove_buff_func = "end_huntsman_activated_ability",
				
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},













	markus_huntsman_activated_ability_headshot_multiplier = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_headshot_multiplier",
				stat_buff = "headshot_multiplier",
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.headshot_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	markus_huntsman_activated_ability_increased_reload_speed = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_increased_reload_speed",
				stat_buff = "reload_speed",
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.reload_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_move_speed = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_move_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_movement",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "move_speed" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.move_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_crouch_move_speed = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_crouch_move_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_crouch_movement",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "crouch_move_speed" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.move_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_walk_move_speed = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_walk_move_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_walk_movement",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "walk_move_speed" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.move_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_dodge_speed = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_dodge_speed",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.dodge_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_dodge_distance = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_dodge_distance",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.dodge_distance_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability.duration,
				refresh_durations = true,
			},
		}
	},
	markus_huntsman_activated_ability_duration = {
		deactivation_effect = "fx/screenspace_huntsman_skill_02",
		buffs = {
			{
				continuous_effect = "fx/screenspace_huntsman_skill_01",
				
				icon = "markus_huntsman_activated_ability",
				name = "markus_huntsman_activated_ability",
				
				apply_buff_func = "apply_huntsman_activated_ability",
				remove_buff_func = "end_huntsman_activated_ability",
				
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	markus_huntsman_activated_ability_increased_zoom_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_increased_zoom",
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				max_stacks = 1,
				perks = { buff_perks.increased_zoom },
				refresh_durations = true,
			},
		}
	},
	markus_huntsman_end_activated_on_hit_duration = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "end_huntsman_stealth",
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				remove_on_proc = true,
			},
		}
	},
	markus_huntsman_activated_ability_headshot_multiplier_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_headshot_multiplier",
				stat_buff = "headshot_multiplier",
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.headshot_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	markus_huntsman_activated_ability_increased_reload_speed_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_increased_reload_speed",
				stat_buff = "reload_speed",
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.reload_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_move_speed_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_move_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_movement",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "move_speed" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.move_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_crouch_move_speed_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_crouch_move_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_crouch_movement",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "crouch_move_speed" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.move_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_walk_move_speed_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_walk_move_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_walk_movement",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "walk_move_speed" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.move_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_dodge_speed_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_dodge_speed",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.dodge_speed_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				refresh_durations = true,
			},
		},
	},
	markus_huntsman_activated_ability_decrease_dodge_distance_duration = {
		buffs = {
			{
				name = "markus_huntsman_activated_ability_decrease_dodge_distance",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				lerp_time = 1.0,
				path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
				multiplier = buff_tweak_data.markus_huntsman_activated_ability.dodge_distance_multiplier,
				duration = buff_tweak_data.markus_huntsman_activated_ability_duration.duration,
				refresh_durations = true,
			},
		}
	},

		
		
		
		
		
		

	
	markus_huntsman_vanguard = {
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
	markus_huntsman_bloodlust = {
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
	markus_huntsman_conqueror = {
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

	
	markus_huntsman_debuff_defence_on_crit = {
		buffs = {
			{
				event = "on_critical_hit",
				buff_to_add = "defence_debuff_enemies",
				buff_func = "on_hit_debuff_enemy_defence",
			},
		}
	},
	markus_huntsman_increased_damage_to_wounded_enemies = {
		buffs = {
			{
				stat_buff = "increased_weapon_damage_ranged_to_wounded",
				event = "on_hit",
				buff_to_add = "defence_debuff_enemies",
				buff_func = "on_hit_debuff_enemy_defence",
			},
		}
	},
	markus_huntsman_headshot_damage = {
		buffs = {
			{
				stat_buff = "headshot_multiplier",
			},
		}
	},
	markus_huntsman_headshot_no_ammo_count = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_first_target_hit_range",
				buff_to_add = "markus_huntsman_headshot_no_ammo_count_counter",
			},
		}
	},
	markus_huntsman_headshot_no_ammo_count_counter = {
		buffs = {
			{
				max_stacks = 3,
				icon = "markus_huntsman_increased_damage_to_wounded_enemies",
				max_stack_data = {
					buffs_to_add = {"markus_huntsman_headshot_no_ammo_count_buff"},
				},
				on_max_stacks_func = "add_remove_buffs",
				reset_on_max_stacks = true,
			}
		},
	},
	markus_huntsman_headshot_no_ammo_count_buff = {
		buffs = {
			{
				icon = "markus_huntsman_increased_damage_to_wounded_enemies",
				event = "on_ammo_used",
				max_stacks = 1,
				buff_func = "markus_huntsman_free_shot",
			}
		},
	},
	

	
	markus_huntsman_reload_speed_passive_stacks = { 
		buffs = {
			{
				update_func = "set_stacks_on_stacks",
				buff_to_check = "markus_huntsman_auto_headshot",
				parent_stacks_per_stack = 1,
				buff_to_add = "markus_huntsman_reload_speed_passive_stacks_buff",
			}
		}
	},
	markus_huntsman_reload_speed_passive_stacks_buff = {
		buffs = {
			{
				icon = "markus_huntsman_passive_crit_buff_on_headshot",
				stat_buff = "power_level_ranged",
			}
		}
	},
	
	markus_huntsman_ranged_pierce_on_crit = {
		buffs = {
			{
				event = "on_critical_hit",
				buff_func = "add_buff",
				buff_to_add = "markus_huntsman_ranged_pierce_on_crit_buff",
			}
		},
	},
	markus_huntsman_ranged_pierce_on_crit_buff = {
		buffs = {
			{
				event = "on_ranged_hit",
				buff_func = "remove_self",
				icon = "markus_huntsman_reduced_spread",
				stat_buff = "ranged_additional_penetrations",
				max_stacks = 1,
			}
		},
	},
	
	markus_huntsman_power_on_headshot = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_first_target_hit_headshot",
				buff_to_add = "markus_huntsman_power_on_headshot_buff",
			},
		}
	},
	markus_huntsman_power_on_headshot_buff = {
		buffs = {
			{
				refresh_durations = true,
				stat_buff = "power_level",
				icon = "markus_huntsman_damage_reduction_on_monster_kill",
			},
		}
	},
	markus_huntsman_passive_on_crit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_stack_on_melee_critical_hit",
				buff_to_add = "markus_huntsman_auto_headshot",
				reference_buff = "markus_huntsman_passive",
				remove_buff_func = "on_crit_passive_removed",
			},
		}
	},
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	markus_huntsman_headshots_increase_reload_speed = {
		buffs = {
			{
				name = "markus_huntsman_headshots_restore_health",
				max_stacks = 1,
				event = "on_hit",
				buff_func = "markus_huntsman_increase_reload_speed",
			}
		},
	},
	markus_huntsman_headshots_increase_reload_speed_buff = {
		buffs = {
			{
				icon = "markus_huntsman_headshots_increase_reload_speed",
				stat_buff = "reload_speed",
				max_stacks = 1,
				refresh_durations = true,
			}
		}
	},
	markus_huntsman_passive_crit_buff = {
		buffs = {
			{
				icon = "markus_huntsman_passive_crit_buff_on_headshot",
				is_cooldown = false,
				stat_buff = "critical_strike_chance",
				max_stacks = 1,
			}
		},
	},
	markus_huntsman_passive_crit_buff_removal = {
		buffs = {
			{
				name = "markus_huntsman_passive_crit_buff_removal",
				event = "on_critical_action",
				buff_func = "remove_markus_huntsman_passive_crit_buff",
			}
		},
	},
	markus_huntsman_passive_temp_health_on_headshot = {
		buffs = {
			{

				event = "on_kill", 

				buff_func = "markus_huntsman_restore_thp_on_ranged_headshot_kill", 
			}
		},
	},

	
	markus_huntsman_ammo_on_special_kill = {
		buffs = {
			{
				event = "on_special_killed",
				buff_func = "restore_ammo_on_special_kill"
			}
		}
	},
	markus_huntsman_stacking_damage_reduction_on_kills = {
		buffs = {
			{
				event = "on_kill",
				buff_to_add = "markus_huntsman_defence_buff",
				buff_func = "add_buff_stack_on_special_kill",
				max_stacks = 1,
				max_sub_buff_stacks = 4,
			}
		}
	},
	markus_huntsman_defence_buff = {
		buffs = {
			{

				icon = "markus_huntsman_debuff_defence_on_crit", 
				stat_buff = "damage_taken",
				multiplier = -0.1,
			}
		}
	},
	markus_huntsman_defence_remove = {
		buffs = {
			{
				reference_buff = "markus_huntsman_stacking_damage_reduction_on_kills",
				event = "on_damage_taken",
				buff_func = "remove_ref_buff_stack",
			}
		}
	},












	
	markus_huntsman_improved_crit_aura = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "markus_huntsman_improved_crit_aura_buff",
			}
		}
	},
	markus_huntsman_improved_crit_aura_buff = {
		buffs = {
			{
				max_stacks = 1,
				stat_buff = "critical_strike_chance",
			}
		}
	},
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	markus_huntsman_activated_ability_cooldown = {
		buffs = {
			{

				
				apply_buff_func = "add_modify_ability_max_cooldown",
				remove_buff_func = "remove_modify_ability_max_cooldown",
				
			}
		}
	},
	
	markus_huntsman_activated_ability_cooldown_on_kill = {
		buffs = {
			{
				event = "on_special_killed",
				buff_func = "markus_huntsman_reduce_activated_ability_cooldown_on_kill",
			}
		}
	},
	
	markus_huntsman_ult_on_death = {
		buffs = {
			{
				icon = "markus_huntsman_damage_reduction_on_monster_kill",
				event = "on_damage_taken",
				buff_func = "markus_huntsman_ult_on_death",
				buff_to_add = "markus_huntsman_invuln_flash",
				recharge_buff = "markus_huntsman_ult_on_death_delay",
			}
		}
	},
	markus_huntsman_invuln_flash = {
		buffs = {
			{
				perks = { buff_perks.invulnerable },
				remove_buff_func = "remove_invulnd_flash",
				apply_buff_func = "add_invulnd_flash",
				duration = 1,
			}
		}
	},
	markus_huntsman_ult_on_death_delay = {
		buffs = {
			{
				icon = "markus_huntsman_activated_ability_duration",
				is_cooldown = true,
				duration = 120,
				name = "ult_on_death_delay",
				duration_end_func = "add_buff_local",
				buff_to_add = "markus_huntsman_ult_on_death",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},


	
	
	
	
	
	

	markus_knight_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	markus_knight_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	markus_knight_passive = {
		buffs = {
			{
				buff_to_add = "markus_knight_passive_defence_aura",
				update_func = "markus_knight_proximity_buff_update",
				remove_buff_func = "remove_aura_buff",
			}
		}
	},
	markus_knight_passive_damage_reduction = {
		buffs = {
			{
				stat_buff = "damage_taken"
			}
		}
	},
	markus_knight_passive_increased_stamina = {
		buffs = {
			{
				stat_buff = "max_fatigue"
			}
		}
	},
	markus_knight_passive_defence_aura = {
		buffs = {
			{
				icon = "markus_knight_passive",
				stat_buff = "damage_taken",
				max_stacks = 1,
			}
		}
	},
	markus_knight_activated_ability = {
		buffs = {
			{
				icon = "markus_knight_activated_ability",
				remove_buff_func = "end_knight_activated_ability",
				perks = { buff_perks.uninterruptible },
			},
		}
	},

	
	markus_knight_vanguard = {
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
	markus_knight_reaper = {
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
	markus_knight_conqueror = {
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

	
	markus_knight_power_level_impact = {
		buffs = {
			{
				stat_buff = "power_level_impact",
			}
		},
	},

	markus_knight_cooldown_on_stagger_elite = {
		buffs = {
			{
				event = "on_stagger",
				buff_func = "markus_knight_reduce_cooldown_on_stagger",
				enemy_type = {"elite"},
				buff_to_add = "markus_knight_cooldown_buff",
			}
		},
	},
	markus_knight_cooldown_buff = {
		buffs = {
			{
				name = "cooldown reduction buff",
				stat_buff = "cooldown_regen",
				refresh_durations = true,
				max_stacks = 1,
			},
			
		},
	},

	markus_knight_power_level_on_stagger_elite = {
		buffs = {
			{
				event = "on_stagger",
				buff_func = "buff_on_stagger_enemy",
				buff_to_add = "markus_knight_power_level_on_stagger_elite_buff",
				enemy_type = {"elite"}
			}
		},
	},
	markus_knight_power_level_on_stagger_elite_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "markus_knight_power_level_on_stagger_elite",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},

	markus_knight_attack_speed_on_push = {
		buffs = {
			{
				event = "on_push",
				buff_func = "add_buff",
				buff_to_add = "markus_knight_attack_speed_on_push_buff",
			}
		},
	},

	markus_knight_attack_speed_on_push_buff = {
		buffs = {
			{
				stat_buff = "attack_speed",
				icon = "markus_knight_attack_speed_on_push",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},

	
	markus_knight_improved_passive_defence_aura = {
		buffs = {
			{
				buff_to_add = "markus_knight_improved_passive_defence_aura_buff",
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				range = buff_tweak_data.markus_knight_passive.range,
			}
		}
	},
	markus_knight_improved_passive_defence_aura_buff = {
		buffs = {
			{
				stacking_name = "markus_knight_passive_defence_aura",
				stat_buff = "damage_taken",
				max_stacks = 1,
			}
		}
	},
	markus_knight_passive_block_cost_aura = {
		buffs = {
			{
				buff_to_add = "markus_knight_passive_block_cost_aura_buff",
				update_func = "activate_buff_on_distance",
				range = (buff_tweak_data.markus_knight_passive.range * 2),
			}
		},
	},
	markus_knight_passive_block_cost_aura_buff = {
		buffs = {
			{
				stat_buff = "block_cost",
				max_stacks = 1,
			}
		}
	},
	markus_knight_passive_range = {
		buffs = {
			{
				buff_to_add = "markus_knight_passive_defence_aura_range",
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				range = (buff_tweak_data.markus_knight_passive.range * 2),
			}
		}
	},
	markus_knight_passive_defence_aura_range = {
		buffs = {
			{
				icon = "markus_knight_passive",
				stat_buff = "damage_taken",
				max_stacks = 1,
			}
		}
	},
	markus_knight_guard_defence = {
		buffs = {
			{
				stat_buff = "damage_taken",
				buff_to_add = "markus_knight_guard_defence_buff",
				update_func = "activate_buff_on_closest_distance",
				remove_buff_func = "remove_aura_buff",
				range = buff_tweak_data.markus_knight_passive.range,
			}
		},
	},
	markus_knight_guard_defence_buff = {
		buffs = {
			{
				stat_buff = "damage_taken",
				max_stacks = 1,
			}
		}
	},
	markus_knight_guard = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "markus_knight_passive_power_increase",
				buff_to_add = "markus_knight_passive_power_increase_buff",
				update_func = "activate_buff_on_closest_distance",
				remove_buff_func = "remove_aura_buff",
				range = buff_tweak_data.markus_knight_passive.range,
			}
		},
	},
	markus_knight_guard_buff = {
		buffs = {
			{
				icon = "markus_knight_passive_power_increase",
				event = "on_damage_taken",
				buff_func = "markus_knight_guard_damage_taken",
				stat_buff = "damage_taken",
				max_stacks = 1,
			}
		}
	},
	markus_knight_passive_power_increase_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				max_stacks = 1,
				icon = "markus_knight_passive_power_increase",
			}
		}
	},

	
	markus_knight_movement_speed_on_incapacitated_allies = {
		buffs = {
			{
				buff_to_add = "markus_knight_movement_speed_on_incapacitated_allies_buff",
				update_func = "markus_knight_movespeed_on_incapacitated_ally",
			}
		},
	},
	markus_knight_movement_speed_on_incapacitated_allies_buff = {
		buffs = {
			{
				apply_buff_func = "markus_hero_time_reset",
			},
		},
	 },
	 markus_knight_free_pushes_on_block = {
		buffs = {
			{
				event = "on_block",
				buff_func = "add_buff_local",
				buff_to_add = "markus_knight_free_pushes_on_block_buff"
			}
		},
	 },
	markus_knight_free_pushes_on_block_buff = {
		buffs = {
			{
				stat_buff = "push_power",
				icon = "markus_knight_free_pushes_on_block",
				refresh_durations = true,
				max_stacks = 1,
				perks = { buff_perks.no_push_fatigue_cost },
			}
		}
	},
	markus_knight_damage_taken_ally_proximity = {
		buffs = {
			{
				update_func = "activate_party_buff_stacks_on_ally_proximity",
				buff_to_add = "markus_knight_damage_taken_ally_proximity_buff",
				remove_buff_func = "remove_party_buff_stacks",
				range = 5,
				chunk_size = 1,
				max_stacks = 3,
			},
		},
	},
	markus_knight_damage_taken_ally_proximity_buff = {
		buffs = {
			{
				stacking_name = "markus_knight_passive_defence_aura",
				stat_buff = "damage_taken",
				icon = "markus_knight_damage_taken_ally_proximity",
			},
		},
	},
	
	
	markus_knight_ability_invulnerability_buff = {
		buffs = {
			{
				stat_buff = "damage_taken",
				icon = "markus_knight_ability_invulnerability",
				multiplier = -1,
				duration = 5,
				max_stacks = 1,
				refresh_durations = true,
			},
		},
	},

	markus_knight_ability_hit_target_damage_taken_blast = {
		buffs = {
			{
				event = "on_charge_ability_hit_blast",
				buff_func = "on_hit_debuff_enemy_defence",
			},
		},
	},

	markus_knight_ability_hit_target_damage_taken_charge = {
		buffs = {
			{
				event = "on_charge_ability_hit",
				buff_func = "on_hit_debuff_enemy_defence",
			},
		},
	},

	markus_knight_ability_attack_speed_enemy_hit_blast = {
		buffs = {
			{
				event = "on_charge_ability_hit_blast",
				buff_func = "add_buff",
				buff_to_add = "markus_knight_ability_attack_speed_enemy_hit_buff"
			},
		},
	},

	markus_knight_ability_attack_speed_enemy_hit_charge = {
		buffs = {
			{
				event = "on_charge_ability_hit",
				buff_func = "add_buff",
				buff_to_add = "markus_knight_ability_attack_speed_enemy_hit_buff"
			},
		},
	},

	markus_knight_ability_attack_speed_enemy_hit_buff = {
		buffs = {
			{
				stat_buff = "attack_speed",
				icon = "markus_knight_ability_attack_speed_enemy_hit",
				refresh_durations = true,
			},
		},
	},

	
	
	
	
	
	
	markus_mercenary_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	markus_mercenary_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	markus_mercenary_passive = {
		buffs = {
			{
				event = "on_hit",
				buff_to_add = "markus_mercenary_passive_proc",
				buff_func = "gain_markus_mercenary_passive_proc",
			}
		}
	},
	markus_mercenary_passive_crit_chance = {
		buffs = {
			{
				stat_buff = "critical_strike_chance",
			}
		}
	},
	markus_mercenary_passive_uninterruptible_heavy = {
		buffs = {
			{
				perks = { buff_perks.uninterruptible_heavy },
			},
		}
	},
	markus_mercenary_passive_hit_mass_reduction = {
		buffs = {
			{
				stat_buff = "hit_mass_reduction",
			},
		}
	},
	markus_mercenary_passive_proc = {
		buffs = {
			{
				priority_buff = true,
				icon = "markus_mercenary_passive",
				stat_buff = "attack_speed",
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},

	
	markus_mercenary_reaper = {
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
	markus_mercenary_bloodlust = {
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
	markus_mercenary_conqueror = {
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

	
	markus_mercenary_increased_damage_on_enemy_proximity = {
		buffs = {
			{
				buff_to_add = "markus_mercenary_damage_on_enemy_proximity",
				update_func = "activate_buff_stacks_based_on_enemy_proximity",
			},
		}
	},
	markus_mercenary_damage_on_enemy_proximity = {
		buffs = {
			{
				icon = "markus_mercenary_increased_damage_on_enemy_proximity",
				stat_buff = "power_level",
			},
		}
	},

	markus_mercenary_power_level_cleave = {
		buffs = {
			{
				stat_buff = "power_level_melee_cleave",
			},
		},
	},

	markus_mercenary_crit_count = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_first_target_hit",
				buff_to_add = "markus_mercenary_counter_buff",
			}
		},
	},
	markus_mercenary_counter_buff = {
		buffs = {
			{
				max_stacks = 5,
				icon = "markus_mercenary_crit_count",
				is_cooldown = true,
				max_stack_data = {
					buffs_to_add = {"markus_mercenary_crit_count_buff"},
				},
				on_max_stacks_func = "add_remove_buffs",
				reset_on_max_stacks = true,
			}
		},
	},
	markus_mercenary_crit_count_buff = {
		buffs = {
			{
				event = "on_critical_action",
				buff_func = "dummy_function",
				remove_on_proc = true,
				priority_buff = true,
				perks = { buff_perks.guaranteed_crit },
				icon = "markus_mercenary_crit_count",
				max_stacks = 1,
			}
		},
	},

	
	markus_mercenary_passive_power_level = {
		buffs = {
			{
				icon = "markus_mercenary_passive_power_level_on_proc",
				stat_buff = "power_level",
				max_stacks = 1,
				refresh_durations = true,
			}
		}
	},
	markus_mercenary_passive_improved = {
		buffs = {
			{
				priority_buff = true,
				icon = "markus_mercenary_passive_improved",
				stat_buff = "attack_speed",
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},

	
	markus_mercenary_passive_defence = {
		buffs = {
			{
				icon = "markus_mercenary_passive_defence_on_proc",
				stat_buff = "damage_taken",
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	markus_mercenary_dodge_range = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
			},
		}
	},
	markus_mercenary_dodge_speed = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
			},
		}
	},
	markus_mercenary_max_ammo = {
		buffs = {
			{
				stat_buff = "total_ammo",
			}
		},
	},
	
	
	markus_mercenary_activated_ability_cooldown_no_heal = {
		buffs = {
			{
				name = "markus_mercenary_activated_ability_cooldown_no_heal",

				
				apply_buff_func = "add_modify_ability_max_cooldown",
				remove_buff_func = "remove_modify_ability_max_cooldown",
				
			}
		}
	},
	markus_mercenary_activated_ability_damage_reduction = {
		buffs = {
			{
				name = "markus_mercenary_activated_ability_damage_reduction",
				stat_buff = "damage_taken",
				max_stacks = 1,
				refresh_durations = true,
				icon = "markus_mercenary_activated_ability_damage_reduction"
			}
		}
	},
}

	
	
	
	
	
	

TalentTrees = TalentTrees or {}

TalentTrees.empire_soldier = {
	{

		{ "markus_huntsman_thp_tank", "markus_huntsman_thp_smiter", "markus_huntsman_thp_linesman"},	

		{ "markus_huntsman_third_shot_free", "markus_huntsman_ranged_pierce_on_crit", "markus_huntsman_headshot_damage" }, 
		{ "markus_huntsman_tank_unbalance", "markus_huntsman_smiter_unbalance", "markus_huntsman_power_level_unbalance"},
		{ "markus_huntsman_headshots_increase_reload_speed", "markus_huntsman_passive_crit_buff_on_headshot", "markus_huntsman_passive_temp_health_on_headshot"},

		{ "markus_huntsman_ammo_on_special_kill", "markus_huntsman_stacking_damage_reduction_on_kills", "markus_huntsman_improved_crit_aura"}, 
		{ "markus_huntsman_activated_ability_cooldown", "markus_huntsman_activated_ability_improved_stealth", "markus_huntsman_activated_ability_duration"},
	},
	{

		{ "markus_knight_thp_tank", "markus_knight_thp_linesman", "markus_knight_thp_smiter"},	
		{ "markus_knight_power_level_impact", "markus_knight_power_level_on_stagger_elite", "markus_knight_attack_speed_on_push"},
		{ "markus_knight_tank_unbalance", "markus_knight_linesman_unbalance", "markus_knight_power_level_unbalance"},
		{ "markus_knight_passive_block_cost_aura", "markus_knight_damage_taken_ally_proximity","markus_knight_guard" },
		{ "markus_knight_charge_reset_on_incapacitated_allies", "markus_knight_free_pushes_on_block", "markus_knight_cooldown_on_stagger_elite" },
		{ "markus_knight_ability_invulnerability", "markus_knight_wide_charge", "markus_knight_ability_attack_speed_enemy_hit"},
	},
	{

		{ "markus_mercenary_thp_linesman", "markus_mercenary_thp_smiter", "markus_mercenary_thp_tank"},	
		{ "markus_mercenary_increased_damage_on_enemy_proximity", "markus_mercenary_power_level_cleave", "markus_mercenary_crit_count"},
		{ "markus_mercenary_linesman_unbalance", "markus_mercenary_smiter_unbalance", "markus_mercenary_power_level_unbalance"},
		{ "markus_mercenary_passive_power_level_on_proc", "markus_mercenary_passive_improved", "markus_mercenary_passive_group_proc"},
		{ "markus_mercenary_dodge_range", "markus_mercenary_passive_defence_on_proc", "markus_mercenary_max_ammo"},
		{ "markus_mercenary_activated_ability_damage_reduction", "markus_mercenary_activated_ability_cooldown_no_heal", "markus_mercenary_activated_ability_revive"},
	},
}








Talents.empire_soldier = {

	
	
	
	
	
	

	
	
	{
		name = "markus_huntsman_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "markus_huntsman_regrowth",
		buffs = {
			"markus_huntsman_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_huntsman_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			
		},
		icon = "markus_huntsman_bloodlust",
		buffs = {
			"markus_huntsman_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_huntsman_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_huntsman_conqueror",
		buffs = {
			"markus_huntsman_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_huntsman_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "markus_huntsman_regrowth",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_huntsman_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "markus_huntsman_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_huntsman_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "markus_huntsman_conqueror",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "markus_huntsman_third_shot_free",
		description = "markus_huntsman_third_shot_free_desc",
		description_values = {
		},
		icon = "markus_huntsman_increased_damage_to_wounded_enemies",
		buffs = {
			"markus_huntsman_headshot_no_ammo_count"
		},
		num_ranks = 1,
		buffer = "server",
	},
















	
	{
		name = "markus_huntsman_ranged_pierce_on_crit",
		description = "markus_huntsman_ranged_pierce_on_crit_desc",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_ranged_pierce_on_crit_buff.bonus },
		},
		icon = "markus_huntsman_reduced_spread",
		buffs = {
			"markus_huntsman_ranged_pierce_on_crit"
		},
		num_ranks = 1,
		buffer = "client",
	},
	
	{
		name = "markus_huntsman_headshot_damage",
		description = "markus_huntsman_headshot_damage_desc",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_headshot_damage.multiplier, value_type = "percent" },
		},
		icon = "markus_huntsman_headshot_damage",
		buffs = {
			"markus_huntsman_headshot_damage"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_huntsman_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_huntsman_tank_unbalance", 
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_huntsman_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_huntsman_smiter_unbalance", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_huntsman_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_huntsman_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_huntsman_headshots_increase_reload_speed",

		description = "markus_huntsman_headshots_increase_reload_speed_desc_2", 
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_headshots_increase_reload_speed_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_huntsman_headshots_increase_reload_speed_buff.duration },
		},
		icon = "markus_huntsman_headshots_increase_reload_speed",
		buffs = {
			"markus_huntsman_headshots_increase_reload_speed",
		},
		num_ranks = 1,
	},
	{
		name = "markus_huntsman_passive_crit_buff_on_headshot",
		description = "markus_huntsman_passive_crit_buff_on_headshot_desc",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_passive_crit_buff.bonus, value_type = "percent" },
		},
		icon = "markus_huntsman_passive_crit_buff_on_headshot",
		buffs = {
		},
		num_ranks = 1,
		buffer = "both",
	},















	
	{
		name = "markus_huntsman_passive_temp_health_on_headshot",
		description = "markus_huntsman_passive_temp_health_on_headshot_desc_2",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_passive_temp_health_on_headshot.bonus },
		},
		icon = "markus_huntsman_damage_reduction_on_monster_kill",
		buffs = {
			"markus_huntsman_passive_temp_health_on_headshot",
		},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "markus_huntsman_ammo_on_special_kill",
		description = "markus_huntsman_ammo_on_special_kill_desc",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_ammo_on_special_kill.ammo_bonus_fraction, value_type = "percent" },
		},
		icon = "markus_huntsman_ammo_on_special_kill",
		buffs = {
			"markus_huntsman_ammo_on_special_kill"
		},
		num_ranks = 1,
	},
	{
		name = "markus_huntsman_stacking_damage_reduction_on_kills",
		description = "markus_huntsman_stacking_damage_reduction_on_kills_desc",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_stacking_damage_reduction_on_kills.description_damage_reduction, value_type = "percent" },
			{ value = buff_tweak_data.markus_huntsman_stacking_damage_reduction_on_kills.description_max_stacks},
		},

		icon = "markus_huntsman_debuff_defence_on_crit", 
		buffs = {
			"markus_huntsman_stacking_damage_reduction_on_kills",
			"markus_huntsman_defence_remove",
		},
		num_ranks = 1,
		buffer = "both",
	},















	
	{
		name = "markus_huntsman_improved_crit_aura",
		description = "markus_huntsman_improved_crit_aura_desc",
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_improved_crit_aura.bonus_description, value_type = "percent" },
		},
		icon = "markus_huntsman_crit_aura",
		buffs = {
			"markus_huntsman_improved_crit_aura",
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	
	
	{
		name = "markus_huntsman_activated_ability_improved_stealth",
		description = "markus_huntsman_activated_ability_improved_stealth_desc",
		description_values = {
		},
		icon = "markus_huntsman_activated_ability_improved_stealth",
		buffs = {
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_huntsman_activated_ability_duration",

		description = "markus_huntsman_activated_ability_duration_desc_2", 
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_activated_ability_duration.duration },
		},
		icon = "markus_huntsman_activated_ability_duration",
		buffs = {
			
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_huntsman_activated_ability_cooldown",

		description = "markus_huntsman_activated_ability_cooldown_desc_2", 
		description_values = {
			{ value = buff_tweak_data.markus_huntsman_activated_ability_cooldown.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_huntsman_activated_ability_cooldown_on_kill.multiplier, value_type = "percent" }, 
		},
		icon = "markus_huntsman_activated_ability_cooldown",
		buffs = {
			"markus_huntsman_activated_ability_cooldown",
		},
		num_ranks = 1,
	},

	
	
	
	
	
	
	
	
	
	{
		name = "markus_knight_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "markus_knight_regrowth",
		buffs = {
			"markus_knight_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "markus_knight_bloodlust",
		buffs = {
			"markus_knight_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_knight_conqueror",
		buffs = {
			"markus_knight_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_knight_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "markus_knight_bloodlust",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "markus_knight_regrowth",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "markus_knight_conqueror",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "markus_knight_power_level_impact",
		description = "markus_knight_power_level_impact_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_power_level_impact.multiplier, value_type = "percent" },
		},
		icon = "markus_knight_power_level_impact",
		buffs = {
			"markus_knight_power_level_impact"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_cooldown_on_stagger_elite",
		description = "markus_knight_cooldown_on_stagger_elite_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_cooldown_buff.multiplier, value_type = "baked_percent" },
			{ value = buff_tweak_data.markus_knight_cooldown_buff.duration },
		},
		icon = "markus_knight_improved_passive_defence_aura",
		buffs = {
			"markus_knight_cooldown_on_stagger_elite"
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_knight_power_level_on_stagger_elite",
		description = "markus_knight_power_level_on_stagger_elite_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_power_level_on_stagger_elite_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_knight_power_level_on_stagger_elite_buff.duration },
		},
		icon = "markus_knight_power_level_on_stagger_elite",
		buffs = {
			"markus_knight_power_level_on_stagger_elite"
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_knight_attack_speed_on_push",
		description = "markus_knight_attack_speed_on_push_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_attack_speed_on_push_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_knight_attack_speed_on_push_buff.duration },
		},
		icon = "markus_knight_attack_speed_on_push",
		buffs = {
			"markus_knight_attack_speed_on_push"
		},
		num_ranks = 1,
	},

	
	{
		name = "markus_knight_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_knight_tank_unbalance", 
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_knight_linesman_unbalance", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_knight_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_knight_improved_passive_defence_aura",
		description = "markus_knight_improved_passive_defence_aura_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_improved_passive_defence_aura_buff.multiplier, value_type = "percent" },
		},
		icon = "markus_knight_improved_passive_defence_aura",
		buffs = {
			"markus_knight_improved_passive_defence_aura"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_passive_block_cost_aura",

		description = "markus_knight_passive_block_cost_aura_desc", 
		description_values = {
			{ value = buff_tweak_data.markus_knight_passive_block_cost_aura_buff.multiplier, value_type = "percent" },
		},
		icon = "markus_knight_passive_block_cost_aura",
		buffs = {
			"markus_knight_passive_block_cost_aura",

		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_guard",
		description = "markus_knight_guard_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_passive_power_increase_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_knight_guard_buff.presentation_multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_knight_passive_power_increase_buff.multiplier, value_type = "percent" },
		},
		icon = "markus_knight_passive_power_increase",
		buffs = {
			"markus_knight_guard",
			"markus_knight_guard_defence",
		},
		num_ranks = 1,
		buffer = "both",
	},

	
	{
		name = "markus_knight_charge_reset_on_incapacitated_allies",
		description = "markus_knight_charge_reset_on_incapacitated_allies_desc",
		description_values = {
		},
		icon = "markus_knight_movement_speed_on_incapacitated_allies",
		buffs = {
			"markus_knight_movement_speed_on_incapacitated_allies"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_free_pushes_on_block",
		description = "markus_knight_free_pushes_on_block_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_free_pushes_on_block_buff.duration },
		},
		icon = "markus_knight_free_pushes_on_block",
		buffs = {
			"markus_knight_free_pushes_on_block"
		},
		num_ranks = 1,
	},
	{
		name = "markus_knight_damage_taken_ally_proximity",
		description = "markus_knight_damage_taken_ally_proximity_desc_2",
		description_values = {
			{ value = buff_tweak_data.markus_knight_damage_taken_ally_proximity_buff.multiplier, value_type = "percent" },
		},
		icon = "markus_knight_damage_taken_ally_proximity",
		buffs = {
			"markus_knight_damage_taken_ally_proximity"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	
	{
		name = "markus_knight_ability_invulnerability",
		description = "markus_knight_ability_invulnerability_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_ability_invulnerability_buff.duration },
		},
		icon = "markus_knight_ability_invulnerability",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_wide_charge",
		description = "markus_knight_wide_charge_desc",
		description_values = {
		},
		icon = "markus_knight_ability_hit_target_damage_taken",
		buffs = {
			
			
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_knight_ability_attack_speed_enemy_hit",
		description = "markus_knight_ability_attack_speed_enemy_hit_desc",
		description_values = {
			{ value = buff_tweak_data.markus_knight_ability_attack_speed_enemy_hit_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_knight_ability_attack_speed_enemy_hit_buff.duration },
			{ value = buff_tweak_data.markus_knight_ability_attack_speed_enemy_hit_buff.max_stacks },
		},
		icon = "markus_knight_ability_attack_speed_enemy_hit",
		buffs = {
			"markus_knight_ability_attack_speed_enemy_hit_blast",
			"markus_knight_ability_attack_speed_enemy_hit_charge",
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	
	
	
	
	
	

	
	
	{
		name = "markus_mercenary_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "markus_mercenary_regrowth",
		buffs = {
			"markus_mercenary_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_mercenary_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_bloodlust",
		buffs = {
			"markus_mercenary_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_mercenary_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_conqueror",
		buffs = {
			"markus_mercenary_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_mercenary_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "markus_mercenary_regrowth",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_mercenary_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "markus_mercenary_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_mercenary_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "markus_mercenary_conqueror",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "markus_mercenary_increased_damage_on_enemy_proximity",
		description = "markus_mercenary_increased_damage_on_enemy_proximity_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_damage_on_enemy_proximity.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_mercenary_damage_on_enemy_proximity.max_stacks },
		},
		icon = "markus_mercenary_increased_damage_on_enemy_proximity",
		buffs = {
			"markus_mercenary_increased_damage_on_enemy_proximity"
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_mercenary_power_level_cleave",
		description = "markus_mercenary_power_level_cleave_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_power_level_cleave.multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_power_level_cleave",
		buffs = {
			"markus_mercenary_power_level_cleave"
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_mercenary_crit_count",
		description = "markus_mercenary_crit_count_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_crit_count.buff_on_stacks },
		},
		icon = "markus_mercenary_crit_count",
		buffs = {
			"markus_mercenary_crit_count"
		},
		perks = {"no_random_crits"},
		num_ranks = 1,
	},

	
	{
		name = "markus_mercenary_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_linesman_unbalance", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_mercenary_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_smiter_unbalance", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_mercenary_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_mercenary_passive_power_level_on_proc",
		description = "markus_mercenary_passive_power_level_on_proc_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_passive_power_level.multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_passive_power_level_on_proc",
		buffs = {
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_mercenary_passive_group_proc",
		description = "markus_mercenary_passive_group_proc_desc",
		description_values = {
		},
		icon = "markus_mercenary_passive_group_proc",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "markus_mercenary_passive_improved",
		description = "markus_mercenary_passive_improved_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_passive_improved.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_mercenary_passive_improved.targets },
		},
		icon = "markus_mercenary_passive_improved",
		buffs = {
		},
		num_ranks = 1,
	},

	
	{
		name = "markus_mercenary_passive_defence_on_proc",
		description = "markus_mercenary_passive_defence_on_proc_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_passive_defence.multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_passive_defence_on_proc",
		buffs = {
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "markus_mercenary_dodge_range",
		description = "markus_mercenary_dodge_range_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_dodge_range.multiplier, value_type = "baked_percent" },
		},
		icon = "markus_mercenary_activated_ability_improved_healing",
		buffs = {
			"markus_mercenary_dodge_range",
			"markus_mercenary_dodge_speed",
		},
		num_ranks = 1,
	},
	{
		name = "markus_mercenary_max_ammo",
		description = "markus_mercenary_max_ammo_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_max_ammo.multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_max_ammo",
		buffs = {
			"markus_mercenary_max_ammo"
		},
		num_ranks = 1,
	},
	
	
	{
		name = "markus_mercenary_activated_ability_revive",
		description = "markus_mercenary_activated_ability_revive_desc",
		icon = "markus_mercenary_activated_ability_revive",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "markus_mercenary_activated_ability_cooldown_no_heal",
		description = "markus_mercenary_activated_ability_cooldown_no_heal_desc_2",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_activated_ability_cooldown_no_heal.multiplier, value_type = "percent" },
		},
		icon = "markus_mercenary_activated_ability_cooldown_no_heal",
		buffs = {
			"markus_mercenary_activated_ability_cooldown_no_heal"
		},
		num_ranks = 1,
	},
	{
		name = "markus_mercenary_activated_ability_damage_reduction",
		description = "markus_mercenary_activated_ability_damage_reduction_desc",
		description_values = {
			{ value = buff_tweak_data.markus_mercenary_activated_ability_damage_reduction.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_mercenary_activated_ability_damage_reduction.duration },
		},
		icon = "markus_mercenary_activated_ability_damage_reduction",
		buffs = {
		},
		num_ranks = 1,
	},
	
	{
		name = "markus_placeholder",
		description = "markus_placeholder"
	},
}

BuffUtils.copy_talent_buff_names(TalentBuffTemplates.empire_soldier)
BuffUtils.apply_buff_tweak_data( TalentBuffTemplates.empire_soldier, buff_tweak_data )










	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	




	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
		
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	



	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	



	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	



	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	