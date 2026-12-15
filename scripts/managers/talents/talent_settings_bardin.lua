require "scripts/entity_system/systems/buff/buff_sync_type"
require "scripts/settings/profiles/career_constants"
local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {








	
	
	
	
	
	

	
	bardin_ironbreaker_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	bardin_ironbreaker_ability_cooldown_on_damage_taken = {
		bonus = 0.5,
	},

	
	bardin_ironbreaker_activated_ability = {
		range = 10,
		multiplier_damage_taken = -0.5,
		multiplier_block_cost = -1.0,
		attack_intensity_decay_multiplier = 1.0,
		duration = 10,
	},

	
	bardin_ironbreaker_gromril_delay = {
		duration = 20,
		duration_modifier_func = function(unit, sub_buff_template, duration, buff_extension, params)
			local mechanism_name = Managers.mechanism:current_mechanism_name()
			if mechanism_name == "versus" then
				local talent_extension = ScriptUnit.extension(unit, "talent_system")
				if talent_extension:has_talent("bardin_ironbreaker_gromril_stagger") then
					duration = 30
				end
			end
				
			return duration
		end
	},

	bardin_ironbreaker_gromril_antistun = {
		multiplier = -0.5,
	},

	
	bardin_ironbreaker_passive_increased_defence = {
		multiplier = -0.3,
	},
	bardin_ironbreaker_passive_increased_stamina = {
		bonus = 2,
	},
	bardin_ironbreaker_passive_reduced_stun_duration = {
		multiplier = 0.5,
	},
	
	
	
	bardin_ironbreaker_vanguard = {
	},
	bardin_ironbreaker_bloodlust = {
	},
	bardin_ironbreaker_conqueror = {
	},

	
	bardin_ironbreaker_power_on_nearby_allies_buff = {
		max_stacks = 3,
		multiplier = 0.05
	},
	bardin_ironbreaker_decreased_overcharge = {
		multiplier = -1,
	},
	bardin_ironbreaker_increased_ranged_power = {
		multiplier = 0.3,
	},
	bardin_ironbreaker_increased_ranged_attack_speed = {
		multiplier = 1,
	},
	bardin_ironbreaker_party_power_on_blocked_attacks_buff = {
		multiplier = 0.02,
		duration = 10,
		max_stacks = 5,
	},
	bardin_ironbreaker_gromril_attack_speed = {
		presentation_delay = 7,
		multiplier = 0.08,
	},
	bardin_ironbreaker_gromril_buff = {
		bonus = -0.5,
	},
	bardin_ironbreaker_drakefire_changing_attack_speed = {
		chunk_size = 3,
		multiplier = 1,
	},
	bardin_ironbreaker_drakefire_attack_speed = {
		multiplier = -0.15,
	},
	bardin_ironbreaker_drakefire_changing_ranged_power = {
		multiplier = -0.8,
		chunk_size = 3,
	},
	bardin_ironbreaker_drakefire_ranged_power = {
		multiplier = 0.2,
	},
	bardin_ironbreaker_power_on_blocked_attacks_buff = {
		multiplier = 0.05,
		max_stacks = 5,
	},
	bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed_desc = {
		inital_power = -0.8,
		initial_attack_speed = 1,
		final_power = 1.2,
		final_attack_speed = -0.5,
	},

	
	bardin_ironbreaker_gromril_stamina_regen = {
		multiplier = 0.5,
	},

	bardin_ironbreaker_gromril_delay_short = {
		duration = 10,
	},

	
	bardin_ironbreaker_regen_stamina_on_charged_attacks_buff = {
		multiplier = 0.4,
		duration = 2,
	},
	bardin_ironbreaker_regen_stamina_on_block_broken = {
		proc_chance = 0.5,
	},
	bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina = {
		cooldown_reduction = 0.02,
	},
	
	
	bardin_ironbreaker_activated_ability_taunt_range_and_duration = {
		range = 15,
		duration = 15,
		multiplier_damage_taken = -0.5,
		multiplier_block_cost = -1.0,
		attack_intensity_decay_multiplier = 1.0,
		display_multiplier = 0.5,
	},
	bardin_ironbreaker_activated_ability_duration = {
		duration = 15,
		display_multiplier = 0.5,
	},
	bardin_ironbreaker_activated_ability_power_buff = {
		range = 15,
		multiplier = 0.2,
		duration = 10,
	},


	
	
	
	
	
	
	
	
	bardin_slayer_ability_cooldown_on_hit = {
		bonus = 0.5,
	},
	bardin_slayer_ability_cooldown_on_damage_taken = {
		bonus = 0.1,
	},

	
	bardin_slayer_activated_ability = {
		multiplier = 0.30,
		duration = 10,
	},

	
	bardin_slayer_passive_stacking_damage_buff = {
		multiplier = 0.10,
		duration = 2.0,
		max_stacks = 3,
	},

	
	bardin_slayer_passive_attack_speed = {
		multiplier = 0.075,
	},

	
	
	bardin_slayer_reaper = {
	},
	bardin_slayer_bloodlust = {
	},
	bardin_slayer_conqueror = {
	},

	
	bardin_slayer_crit_chance = {
		bonus = 0.1,
	},
	bardin_slayer_attack_speed_on_double_one_handed_weapons_buff = {
		multiplier = 0.1,
	},
	bardin_slayer_power_on_double_two_handed_weapons_buff = {
		multiplier = 0.15,
	},
	
	bardin_slayer_cleave_on_multi_hit = {
		targets = 3,
	},
	bardin_slayer_cleave_on_multi_hit_buff = {
		multiplier = 0.5,
		duration = 5,
	},
	bardin_slayer_crit_on_cast = {
		display_value = 2, 
	},
	

	
	bardin_slayer_passive_cooldown_reduction_on_max_stacks = {
		multiplier = 2,
	},
	bardin_slayer_passive_increased_max_stacks = {
		max_stacks = 4,
		multiplier = 0.10,
		duration = 2,
		display_value = 1,
	},
	bardin_slayer_passive_movement_speed = {
		max_stacks = 3,
		multiplier = 1.1,
		duration = 2,
	},

	
	bardin_slayer_damage_taken_capped = {
		value = 10,
	},
	bardin_slayer_damage_reduction_on_melee_charge_action_buff = {
		multiplier = -0.40,
		duration = 5,
	},
	
	bardin_slayer_dodge_range = {
		multiplier = 1.2,
		display_value = 0.2,
	},
	bardin_slayer_dodge_speed = {
		multiplier = 1.2,
	},
	
	
	
	bardin_slayer_activated_ability_impact_damage = {
		display_multiplier = 1,
	},
	bardin_slayer_activated_ability_leap_range = {
		display_multiplier = 0.5,
	},
	bardin_slayer_activated_ability_leap_damage_buff = {
		multiplier = 1.5,
	},
	
	bardin_slayer_activated_ability_leap_double = {
		duration = 5,
	},
	
	bardin_slayer_activated_ability_movement = {
		multiplier = 1.25,
	},

	
	
	
	
	
	

	
	bardin_ranger_ability_cooldown_on_hit = {
		bonus = 0.3,
	},
	bardin_ranger_ability_cooldown_on_damage_taken = {
		bonus = 0.3,
	},
	
	
	bardin_ranger_activated_ability = {
		duration = CareerConstants.dr_ranger.ability_duration,
	},

	
	bardin_ranger_passive = {
		drop_chance = 1,
	},
	bardin_ranger_passive_consumeable_dupe_healing = {
		proc_chance = 0.1,
	},
	bardin_ranger_passive_consumeable_dupe_potion = {
		proc_chance = 0.1,
	},
	bardin_ranger_passive_consumeable_dupe_grenade = {
		proc_chance = 0.1,
	},
	bardin_survival_ale_buff_presentation = {
		multiplier = 1.04,
		multiplier_2 = 0.03,
		duration = 5, 
		max_stacks = 3,
	},

	
	bardin_ranger_passive_reload_speed = {
		multiplier = -0.15,
	},
	bardin_ranger_passive_increased_ammunition = {
		multiplier = 0.5,
	},

	
	
	bardin_ranger_vanguard = {
	},
	bardin_ranger_reaper = {
	},
	bardin_ranger_conqueror = {
	},

	
	bardin_ranger_melee_damage_on_no_ammo = {
		multiplier = 0.25,
	},
	bardin_ranger_cooldown_on_reload = {
		bonus = 2,
	},
	bardin_ranger_attack_speed = {
		multiplier = 0.05,
	},

	
	bardin_ranger_passive_improved_ammo = {
		multiplier = 0.3,
	},
	bardin_ranger_passive_spawn_potions_or_bombs = {
		spawn_chance = 0.2,
		spawn_chance_versus = 0.05,
	},

	
	bardin_ranger_movement_speed = {
		multiplier = 1.1,
	},
	bardin_ranger_reduced_damage_taken_headshot_buff = {
		multiplier = -0.3,
		duration = 7,
	},
	bardin_ranger_reload_speed_on_multi_hit_buff = {
		multiplier = -0.35,
		duration = 2,
	},
	bardin_ranger_reload_speed_on_multi_hit_add = {
		target_number = 2,
	},
	
	
	bardin_ranger_smoke_attack = {
		duration = CareerConstants.dr_ranger.ability_duration,
	},
	bardin_ranger_smoke_attack_buff = {
		multiplier = 0.08,
	},
	bardin_ranger_smoke_heal = {
		duration = CareerConstants.dr_ranger.ability_duration,
	},
	bardin_ranger_smoke_heal_buff = {
		time_between_heals = 1,
		heal_amount = 3,
	},
	bardin_ranger_activated_ability_stealth_outside_of_smoke = {
		duration = CareerConstants.dr_ranger.ability_duration,
	},
}








TalentBuffTemplates = TalentBuffTemplates or {}
TalentBuffTemplates.dwarf_ranger = {

	
	
	
	
	
	

	bardin_ironbreaker_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	bardin_ironbreaker_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	bardin_ironbreaker_passive_increased_defence = {
		buffs = {
			{
				stat_buff = "damage_taken",
			},
		}
	},
	bardin_ironbreaker_passive_increased_stamina = {
		buffs = {
			{
				stat_buff = "max_fatigue",
			},
		}
	},
	bardin_ironbreaker_passive_reduced_stun_duration = {
		buffs = {
			{
				stat_buff = "stun_duration",
			},
		}
	},
	bardin_ironbreaker_gromril_delay = {
		buffs = {
			{
				icon = "bardin_ironbreaker_gromril_armour",
				is_cooldown = true,
				duration_end_func = "add_buff_local",
				buff_to_add = "bardin_ironbreaker_gromril_armour",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},
	bardin_ironbreaker_refresh_gromril_armour = {
		buffs = {
			{
				event = "on_gromril_armour_removed",
				base_duration = buff_tweak_data.bardin_ironbreaker_gromril_delay.duration,
				buff_func = "add_gromril_delay",
				buff_to_add = "bardin_ironbreaker_gromril_buff",
			}
		}
	},
	bardin_ironbreaker_gromril_buff = {
		buffs = {
			{
				stat_buff = "gromril_cooldown",
				max_stacks = 30,
			}
		}
	},

	bardin_ironbreaker_gromril_armour = {
		buffs = {
			{
				icon = "bardin_ironbreaker_gromril_armour",
				max_stacks = 1,
				refresh_durations = true,
			}
		}
	},
	bardin_ironbreaker_gromril_antistun = {
		buffs = {
			{
				max_stacks = 1,
				stat_buff = "stun_duration",
			}
		}
	},
	bardin_ironbreaker_activated_ability = {
		activation_effect = "fx/screenspace_potion_03",
		
		
		buffs = {
			{
				icon = "bardin_ironbreaker_activated_ability",
				name = "bardin_ironbreaker_activated_ability",
				remove_buff_func = "end_bardin_ironbreaker_activated_ability",
				update_func = "update_bardin_ironbreaker_activated_ability",
				perks = { buff_perks.reduced_hit_react },
				stat_buff = "damage_taken",
				multiplier = buff_tweak_data.bardin_ironbreaker_activated_ability.multiplier_damage_taken,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	bardin_ironbreaker_activated_ability_block_cost = {
		buffs = {
			{
				name = "bardin_ironbreaker_ability_stamina",
				stat_buff = "block_cost",
				multiplier = buff_tweak_data.bardin_ironbreaker_activated_ability.multiplier_block_cost,
				duration = buff_tweak_data.bardin_ironbreaker_activated_ability.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	bardin_ironbreaker_activated_ability_attack_intensity_decay_increase = {
		buffs = {
			{
				name = "bardin_ironbreaker_activated_ability_attack_intensity_decay_increase",
				stat_buff = "attack_intensity_decay",
				multiplier = buff_tweak_data.bardin_ironbreaker_activated_ability.attack_intensity_decay_multiplier,
				duration = buff_tweak_data.bardin_ironbreaker_activated_ability.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	
	
	
	bardin_ironbreaker_vanguard = {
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
	bardin_ironbreaker_bloodlust = {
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
	bardin_ironbreaker_conqueror = {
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

	
	bardin_ironbreaker_power_on_nearby_allies = {
		buffs = {
			{
				update_func = "activate_buff_stacks_based_on_ally_proximity",
				buff_to_add = "bardin_ironbreaker_power_on_nearby_allies_buff",
				range = 5,
				chunk_size = 1,
				max_stacks = 3,
			},
		},
	},
	bardin_ironbreaker_power_on_nearby_allies_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "bardin_ironbreaker_power_on_nearby_allies2",
			},
		},
	},
	bardin_ironbreaker_drakefire_changing_attack_speed = {
		buffs = {
			{
				buff_to_add = "bardin_ironbreaker_drakefire_attack_speed",
				update_func = "activate_buff_stacks_based_on_overcharge_chunks",
				max_stacks = 10,
				perks = { buff_perks.overcharge_no_slow },
				stat_buff = "attack_speed_drakefire",
			}
		},
	},
	bardin_ironbreaker_drakefire_attack_speed = {
		buffs = {
			{
				stat_buff = "attack_speed_drakefire",
			}
		}
	},

	bardin_ironbreaker_drakefire_changing_ranged_power = {
		buffs = {
			{
				stat_buff = "power_level_ranged_drakefire",
				buff_to_add = "bardin_ironbreaker_drakefire_ranged_power",
				update_func = "activate_server_buff_stacks_based_on_overcharge_chunks",
				max_sub_buff_stacks = 10,
			}
		}
	},
	bardin_ironbreaker_drakefire_ranged_power = {
		buffs = {
			{
				stat_buff = "power_level_ranged_drakefire",
			}
		}
	},

	bardin_ironbreaker_decreased_overcharge = {
		buffs = {
			{
				stat_buff = "reduced_overcharge",
				max_stacks = 1,
			}
		}
	},

	bardin_ironbreaker_increased_ranged_power = {
		buffs = {
			{
				stat_buff = "power_level_ranged_drakefire",
				max_stacks = 1,
			}
		}
	},

	bardin_ironbreaker_increased_ranged_attack_speed = {
		buffs = {
			{
				stat_buff = "attack_speed",
				max_stacks = 1,
			}
		}
	},

	bardin_ironbreaker_party_power_on_blocked_attacks_add = {
		buffs = {
			{
				event = "on_block",
				buff_to_add = "bardin_ironbreaker_party_power_on_blocked_attacks_buff",
				buff_func = "add_buff_to_all_players",
				authority = "client",
				chunk_size = 1,
				max_sub_buff_stacks = 5,
				max_stacks = 1,
			},
		},
	},

	bardin_ironbreaker_party_power_on_blocked_attacks_buff = {
		buffs = {
			{
				stat_buff = "power_level_melee",
				icon = "bardin_ironbreaker_power_on_blocked_attacks",
				refresh_durations = true,
			}
		}
	},
	bardin_ironbreaker_power_on_blocked_attacks_buff = {
		buffs = {
			{
				stat_buff = "power_level_melee",
				icon = "bardin_ironbreaker_power_on_blocked_attacks",
			}
		}
	},

	
	bardin_ironbreaker_stacking_buff_gromril = {
		buffs = {
			{
				activation_buff = "bardin_ironbreaker_gromril_armour",
				buff_to_add = "bardin_ironbreaker_gromril_rising_anger",
				buff_on_pop = "bardin_ironbreaker_gromril_attack_speed",
				update_func = "bardin_ironbreaker_stacking_buff_gromril",
				update_frequency = 7,
				max_sub_buff_stacks = 5,
				event = "on_gromril_armour_removed",
				buff_func = "bardin_ironbreaker_gromril_trigger_rising_anger",
			}
		}
	},
	bardin_ironbreaker_gromril_attack_speed = {
		buffs = {
			{
				icon = "bardin_ironbreaker_power_on_blocked_attacks",
				stat_buff = "attack_speed",
				duration = 10,
			}
		}
	},
	bardin_ironbreaker_gromril_stamina_regen = {
		buffs = {
			{
				icon = "bardin_ironbreaker_stamina_regen_during_gromril",
				stat_buff = "fatigue_regen",
				max_stacks = 5,
			}
		}
	},
	bardin_ironbreaker_gromril_rising_anger = {
		buffs = {
			{
				icon = "bardin_ironbreaker_stamina_regen_during_gromril",
				max_stacks = 5,
			}
		}
	},

	bardin_ironbreaker_gromril_delay_short = {
		buffs = {
			{
				icon = "bardin_ironbreaker_gromril_armour",
				is_cooldown = true,
				
				name = "gromril_delay",
				duration_end_func = "add_buff_local",
				buff_to_add = "bardin_ironbreaker_gromril_armour",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},

	bardin_ironbreaker_gromril_stagger = {
		buffs = {
			{
				event = "on_gromril_armour_removed",
				buff_func = "bardin_ironbreaker_gromril_stagger",
				explosion_template = ExplosionTemplates.bardin_ironbreaker_gromril_stagger,
			}
		},
	},

	
	bardin_ironbreaker_regen_stamina_on_charged_attacks = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "bardin_ironbreaker_regen_stamina_on_charged_attacks",
			}
		}
	},
	bardin_ironbreaker_regen_stamina_on_charged_attacks_buff = {
		buffs = {
			{
				icon = "bardin_ironbreaker_regen_stamina_on_charged_attacks",
				stat_buff = "fatigue_regen",
				max_stacks = 1,
				refresh_durations = true,
			}
		}
	},
	bardin_ironbreaker_regen_stamina_on_block_broken = {
		buffs = {
			{
				event = "on_block_broken",
				buff_func = "bardin_ironbreaker_regen_stamina_on_block_broken",
			}
		}
	},
	bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina",
			}
		}
	},
	
	
	bardin_ironbreaker_activated_ability_taunt_range_and_duration = {
		activation_effect = "fx/screenspace_potion_03",
		activation_sound = "hud_gameplay_stance_tank_activate",
		deactivation_sound = "hud_gameplay_stance_deactivate",
		buffs = {
			{
				icon = "bardin_ironbreaker_activated_ability",
				name = "bardin_ironbreaker_activated_ability_duration",
				remove_buff_func = "end_bardin_ironbreaker_activated_ability",
				update_func = "update_bardin_ironbreaker_activated_ability",
				perks = { buff_perks.reduced_hit_react },
				stat_buff = "damage_taken",
				multiplier = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.multiplier_damage_taken,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	bardin_ironbreaker_activated_ability_taunt_range_and_duration_block_cost = {
		buffs = {
			{
				stat_buff = "block_cost",
				multiplier = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.multiplier_block_cost,
				duration = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	bardin_ironbreaker_activated_ability_taunt_range_and_duration_attack_intensity_decay_increase = {
		buffs = {
			{
				name = "bardin_ironbreaker_activated_ability_attack_intensity_decay_increase",
				stat_buff = "attack_intensity_decay",
				multiplier = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.attack_intensity_decay_multiplier,
				duration = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	bardin_ironbreaker_activated_ability_power_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "dr_i_6_1",
				refresh_durations = true,
				max_stacks = 1,
			}
		}
	},


	
	
	
	
	
	
	bardin_slayer_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	bardin_slayer_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	bardin_slayer_passive_attack_speed = {
		buffs = {
			{
				stat_buff = "attack_speed",
			}
		}
	},
	bardin_slayer_passive_uninterruptible_heavy = {
		buffs = {
			{
				perks = { buff_perks.uninterruptible_heavy }
			},
		}
	},
	bardin_slayer_passive_uninterruptible_leap = {
		buffs = {
			{
				perks = { buff_perks.uninterruptible },
				max_stacks = 1,
			},
		}
	},
	bardin_slayer_passive_stacking_damage_buff_on_hit = {
		buffs = {
			{
				max_stacks = buff_tweak_data.bardin_slayer_passive_stacking_damage_buff.max_stacks, 

				event = "on_melee_hit", 
				buff_func = "add_bardin_slayer_passive_buff",
			}
		}
	},
	bardin_slayer_passive_stacking_damage_buff = {
		buffs = {
			{
				icon = "bardin_slayer_passive",

				stat_buff = "increased_weapon_damage_melee", 
				refresh_durations = true,
			}
		}
	},
	bardin_slayer_activated_ability = {
		buffs = {
			{
				icon = "bardin_slayer_activated_ability",
				name = "bardin_slayer_frenzy",
				remove_buff_func = "end_slayer_activated_ability",
				stat_buff = "attack_speed",
				perks = { buff_perks.no_ranged_knockback },
				max_stacks = 1,
				refresh_durations = true,
			},
		},
	},

	
	bardin_slayer_reaper = {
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
	bardin_slayer_bloodlust = {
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
	bardin_slayer_conqueror = {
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

	
	bardin_slayer_power_on_double_two_handed_weapons = {
		buffs = {
			{
				update_func = "bardin_slayer_activate_buff_on_loadout",
				buff_to_add = "bardin_slayer_power_on_double_two_handed_weapons_buff",
				
				buff_type = "MELEE_2H"
			}
		},
	},
	bardin_slayer_power_on_double_two_handed_weapons_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "bardin_slayer_power_on_double_two_handed_weapons",
				max_stacks = 1,
			}
		},
	},
	bardin_slayer_attack_speed_on_double_one_handed_weapons = {
		buffs = {
			{
				update_func = "bardin_slayer_activate_buff_on_loadout",
				buff_to_add = "bardin_slayer_attack_speed_on_double_one_handed_weapons_buff",
				
				buff_type = "MELEE_1H"
			}
		},
	},
	bardin_slayer_attack_speed_on_double_one_handed_weapons_buff = {
		buffs = {
			{
				stat_buff = "attack_speed",
				icon = "slayer_2_1",
				max_stacks = 1,
			}
		},
	},
	
	bardin_slayer_cleave_on_multi_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_to_add = "bardin_slayer_cleave_on_multi_hit_buff",
				buff_func = "bardin_slayer_cleave_on_multi_hit",
			}
		}
	},
	bardin_slayer_cleave_on_multi_hit_buff = {
		buffs = {
			{
				priority_buff = true,
				icon = "bardin_slayer_activated_ability_uninterruptible",
				stat_buff = "power_level_melee_cleave",
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},

	bardin_slayer_crit_on_any_ability_handler = {
		buffs = {
			{
				max_stacks = 1,
				event = "on_critical_action",
				buff_func = "bardin_slayer_remove_ref_buff_stack",
				buff_to_remove = "bardin_slayer_crit_on_any_ability_buff",
			},
		}
	},
	bardin_slayer_crit_on_any_ability_buff = {
		buffs = {
			{
				icon = "bardin_slayer_crit_chance",
				perks = { buff_perks.guaranteed_crit },
				max_stacks = math.huge,
			},
		}
	},
	
	










	
	bardin_slayer_passive_cooldown_reduction_on_max_stacks = {
		buffs = {
			{
				icon = "bardin_slayer_passive_cooldown_reduction_on_max_stacks",
				stat_buff = "cooldown_regen",
				duration = buff_tweak_data.bardin_slayer_passive_stacking_damage_buff.duration,
				refresh_durations = true,
				max_stacks = 1,
			}
		}
	},
	bardin_slayer_passive_increased_max_stacks = {
		buffs = {
			{
				icon = "bardin_slayer_passive",

				stat_buff = "increased_weapon_damage_melee", 
				refresh_durations = true,
				refresh_other_stacks_on_remove = true,
			}
		}
	},
	bardin_slayer_passive_movement_speed = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
				refresh_durations = true,
			}
		},
	},

	
	bardin_slayer_damage_taken_capped = {
		buffs = {
			{
				stat_buff = "max_damage_taken_from_boss_or_elite",
			}
		}
	},
	bardin_slayer_damage_reduction_on_melee_charge_action = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_charged_attack_hit",
				max_stacks = 1,
				server_controlled = false,
				buff_to_add = "bardin_slayer_damage_reduction_on_melee_charge_action_buff",
			}
		},
	},
	bardin_slayer_damage_reduction_on_melee_charge_action_buff = {
		buffs = {
			{
				icon = "bardin_slayer_damage_reduction_on_melee_charge_action",
				stat_buff = "damage_taken",
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},
	bardin_slayer_push_on_dodge = {
		buffs = {
			{
				event = "on_dodge",
				buff_func = "bardin_slayer_push_on_dodge",
				explosion_template = "bardin_slayer_push_on_dodge"
			}
		},
	},
	
	bardin_slayer_dodge_range = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
			},
		}
	},
	bardin_slayer_dodge_speed = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
			},
		}
	},
	
	
	
	bardin_slayer_activated_ability_leap_damage_add = {
		buffs = {
			{
				event = "on_leap_start",
				authority = "server",
				buff_func = "bardin_slayer_add_buff_on_leap_start",
				buff_to_add = "bardin_slayer_activated_ability_leap_damage_buff",
				max_stacks = 1,
			}
		},
	},
	bardin_slayer_activated_ability_leap_damage_remove = {
		buffs = {
			{
				event = "on_leap_finished",
				authority = "server",
				buff_func = "bardin_slayer_remove_buff_on_leap_finished",
				parent_buff = "bardin_slayer_activated_ability_leap_damage_add",
				max_stacks = 1,
			}
		},
	},
	bardin_slayer_activated_ability_leap_damage_buff = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "bardin_slayer_activated_ability_leap_damage",
				max_stacks = 1,
				perks = { buff_perks.bloody_mess },
				remove_buff_func = "add_buff", 
				buff_to_add = "bardin_slayer_activated_ability_leap_damage_buff_grace_period", 
			}
		},
	},
	
	bardin_slayer_activated_ability_leap_damage_buff_grace_period = {
		buffs = {
			{
				stat_buff = "power_level",
				icon = "bardin_slayer_activated_ability_leap_damage",
				max_stacks = 1,
				perks = { buff_perks.bloody_mess },
				duration = 0.5,
				multiplier = buff_tweak_data.bardin_slayer_activated_ability_leap_damage_buff.multiplier,
			}
		},
	},
	bardin_slayer_activated_ability_leap_double_kill_checker = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "bardin_slayer_add_ability_recast",
				recast_buff_to_add = "bardin_slayer_activated_ability_leap_double",
				remove_buff_func = "bardin_slayer_add_ability_grace",
				buff_to_add = "bardin_slayer_activated_ability_leap_double_kill_checker_grace_period",
			}
		},
	},
	bardin_slayer_activated_ability_leap_double_kill_checker_grace_period = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "bardin_slayer_add_ability_recast",
				remove_buff_func = "bardin_slayer_start_activated_ability_cooldown",
				recast_buff_to_add = "bardin_slayer_activated_ability_leap_double",
				duration = 0.5,
			}
		},
	},
	bardin_slayer_activated_ability_leap_double = {
		buffs = {
			{
				icon = "bardin_slayer_activated_ability_leap_range",
				max_stacks = 1,
				remove_buff_func = "slayer_double_talent_start_ability_cooldown_add",
				perks = { buff_perks.free_ability },
				buff_to_add = "bardin_slayer_activated_ability_leap_double_remove",
				priority_buff = true,
			}
		}
	},
	bardin_slayer_activated_ability_leap_double_remove = {
		buffs = {
			{
				max_stacks = 1,
				duration = 0,
				remove_buff_func = "slayer_double_talent_start_ability_ability_cooldown",
			}
		}
	},
	
	bardin_slayer_activated_ability_movement = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				duration = buff_tweak_data.bardin_slayer_activated_ability.duration,
				path_to_movement_setting_to_modify = { "move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},

	
	
	
	
	
	
	
	bardin_ranger_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	bardin_ranger_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	bardin_ranger_passive = {
			buffs = {
			{
				event = "on_special_killed",
				buff_func = "bardin_ranger_scavenge_proc",
			},
		}
	},
	bardin_ranger_passive_consumeable_dupe_healing = {
			buffs = {
			{
				stat_buff = "not_consume_medpack",
			}
		},
	},
	bardin_ranger_passive_consumeable_dupe_potion = {
			buffs = {
			{
				stat_buff = "not_consume_potion",
			}
		},
	},
	bardin_ranger_passive_consumeable_dupe_grenade = {
			buffs = {
			{
				stat_buff = "not_consume_grenade",
			}
		},
	},
	bardin_ranger_passive_reload_speed = {
			buffs = {
			{
				stat_buff = "reload_speed"
			},
		}
	},
	bardin_ranger_passive_increased_ammunition = {
		buffs = {
			{
				stat_buff = "total_ammo",
			}
		},
	},
	bardin_ranger_activated_ability = {
		buffs = {
			{
				icon = "bardin_ranger_activated_ability",
				name = "bardin_ranger_activated_ability",
				buff_self = true,
				buff_area = true,
				shared_area = true,
				apply_buff_func = "play_sound_synced",
				sound_to_play = "Play_career_ability_bardin_ranger_enter",
				area_unit_name = "units/hub_elements/empty",
				area_radius = 8,
				buff_sync_type = BuffSyncType.LocalAndServer,
				buff_area_buff = "bardin_ranger_activated_ability_buff",

				duration_modifier_func = function(unit, sub_buff_template, duration, self, params)
					local mechanism_name = Managers.mechanism:current_mechanism_name()
					if mechanism_name == "versus" then
						return CareerConstants.dr_ranger.ability_duration_versus
					end
					return duration
				end,
			},
		}
	},
	bardin_ranger_activated_ability_buff = {
		buffs = {
			{
				icon = "bardin_ranger_activated_ability",
				status_effect = "invis_ranger",
				apply_buff_func = "ranger_activated_ability_buff",
				remove_buff_func = "ranger_activated_ability_buff_remove",
			},
		}
	},

	
	
	bardin_ranger_reaper = {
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
	bardin_ranger_vanguard = {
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
	bardin_ranger_conqueror = {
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

	
	bardin_ranger_increased_melee_damage_on_no_ammo_add = {
		buffs = {
			{
				buff_to_add = "bardin_ranger_melee_damage_on_no_ammo",
				event = "on_last_ammo_used",
				buff_func = "bardin_ranger_add_power_on_no_ammo_proc",
			},
		}
	},
	bardin_ranger_increased_melee_damage_on_no_ammo_remove = {
		buffs = {
			{
				buff_to_remove = "bardin_ranger_melee_damage_on_no_ammo",
				event = "on_gained_ammo_from_no_ammo",
				buff_func = "bardin_ranger_remove_power_on_no_ammo_proc",
			},
		}
	},
	bardin_ranger_melee_damage_on_no_ammo = {
		buffs = {
			{
				priority_buff = true,
				icon = "bardin_ranger_increased_melee_damage_on_no_ammo",
				stat_buff = "power_level",
				max_stacks = 1,
			},
		}
	},

	bardin_ranger_cooldown_on_reload = {
		buffs = {
			{
				event = "on_reload",
				buff_func = "reduce_activated_ability_cooldown",
			}
		},
	},
	bardin_ranger_attack_speed = {
		buffs = {
			{
				stat_buff = "attack_speed",
			}
		},
	},

	


	
	bardin_ranger_movement_speed = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
			}
		},
	},
	bardin_ranger_reduced_damage_taken_headshot = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_headshot",
				buff_to_add = "bardin_ranger_reduced_damage_taken_headshot_buff"
			}
		},
	},
	bardin_ranger_reduced_damage_taken_headshot_buff = {
		buffs = {
			{
				stat_buff = "damage_taken",
				icon = "bardin_ranger_reduced_damage_taken_headshot",
				refresh_durations = true,
				max_stacks = 1,
			}
		},
	},
	bardin_ranger_reload_speed_on_multi_hit_add = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "bardin_ranger_add_reload_speed_buff",
				buff_to_add = "bardin_ranger_reload_speed_on_multi_hit_buff",
			}
		},
	},
	bardin_ranger_reload_speed_on_multi_hit_buff = {
		buffs = {
			{
				stat_buff = "reload_speed",
				icon = "bardin_ranger_reload_speed_on_multi_hit",
				refresh_durations = true,
				max_stacks = 1,
			}
		},
	},
	
	
	bardin_ranger_smoke_attack = {
		buffs = {
			{
				name = "bardin_ranger_activated_ability_attack",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				shared_area = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = 8,
				buff_sync_type = BuffSyncType.All,
				buff_area_buff = "bardin_ranger_smoke_attack_buff",

				duration_modifier_func = function(unit, sub_buff_template, duration, self, params)
					local mechanism_name = Managers.mechanism:current_mechanism_name()
					if mechanism_name == "versus" then
						return CareerConstants.dr_ranger.ability_duration_versus
					end
					return duration
				end,
			},
		}
	},

	bardin_ranger_smoke_attack_buff = {
		buffs = {
			{
				icon = "bardin_ranger_activated_ability_duration",
				stat_buff = "attack_speed",
				refresh_durations = true,
			}
		}
	},

	bardin_ranger_smoke_heal = {
		buffs = {
			{
				name = "bardin_ranger_activated_ability_heal",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				shared_area = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = 8,
				buff_sync_type = BuffSyncType.LocalAndServer,
				buff_area_buff = "bardin_ranger_smoke_heal_buff",

				duration_modifier_func = function(unit, sub_buff_template, duration, self, params)
					local mechanism_name = Managers.mechanism:current_mechanism_name()
					if mechanism_name == "versus" then
						return CareerConstants.dr_ranger.ability_duration_versus
					end
					return duration
				end,
			},
		}
	},

	bardin_ranger_smoke_heal_buff = {
		buffs = {
			{
				refresh_durations = true,
				update_func = "bardin_ranger_heal_smoke",
			}
		}
	},

	bardin_ranger_activated_ability_stealth_outside_of_smoke = {
		buffs = {
			{
				icon = "bardin_ranger_activated_ability",
				name = "bardin_ranger_activated_ability",
				max_stacks = 1,
				refresh_durations = true,
				

				apply_buff_func = "add_buff_local",
				buff_to_add = "bardin_ranger_activated_ability_buff",

				duration_modifier_func = function(unit, sub_buff_template, duration, self, params)
					local mechanism_name = Managers.mechanism:current_mechanism_name()
					if mechanism_name == "versus" then
						return CareerConstants.dr_ranger.ability_duration_versus
					end
					return duration
				end,
			},
		}
	},
	bardin_ranger_ability_free_grenade_buff = {
		buffs = {
			{
				event = "on_grenade_use",
				remove_on_proc = true,
				icon = "bardin_ranger_ability_free_grenade",
				max_stacks = 1,
				perks = { buff_perks.free_grenade },
			}
		},
	},
}

	
	
	
	
	
	

TalentTrees = TalentTrees or {}

TalentTrees.dwarf_ranger = {
	{

		{ "bardin_ironbreaker_thp_tank", "bardin_ironbreaker_thp_smiter","bardin_ironbreaker_thp_linesman"},	
		{ "bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed", "bardin_ironbreaker_power_on_nearby_allies", "bardin_ironbreaker_party_power_on_blocked_attacks" },
		{ "bardin_ironbreaker_tank_unbalance", "bardin_ironbreaker_smiter_unbalance", "bardin_ironbreaker_power_level_unbalance"},
		{ "bardin_ironbreaker_rising_attack_speed", "bardin_ironbreaker_gromril_stagger", "bardin_ironbreaker_max_gromril_delay" },
		{ "bardin_ironbreaker_regen_stamina_on_block_broken", "bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina", "bardin_ironbreaker_regen_stamina_on_charged_attacks"},
		{ "bardin_ironbreaker_activated_ability_power_buff_allies", "bardin_ironbreaker_activated_ability_taunt_bosses", "bardin_ironbreaker_activated_ability_taunt_range_and_duration"},
	},
	{

		{ "bardin_slayer_thp_linesman", "bardin_slayer_thp_smiter", "bardin_slayer_thp_ninjafencer"},	

		{ "bardin_slayer_loadout_based_boon", "bardin_slayer_cleave_on_multi_hit", "bardin_slayer_crit_on_cast"}, 
		{ "bardin_slayer_smiter_unbalance", "bardin_slayer_linesman_unbalance", "bardin_slayer_power_level_unbalance"},
		{ "bardin_slayer_passive_movement_speed", "bardin_slayer_passive_increased_max_stacks", "bardin_slayer_passive_cooldown_reduction_on_max_stacks"},
		{ "bardin_slayer_damage_taken_capped", "bardin_slayer_damage_reduction_on_melee_charge_action", "bardin_slayer_push_on_dodge"},
		{ "bardin_slayer_activated_ability_impact_damage", "bardin_slayer_activated_ability_leap_damage", "bardin_slayer_activated_ability_movement"},
	},
	{

		{ "bardin_ranger_thp_tank", "bardin_ranger_thp_linesman", "bardin_ranger_thp_smiter"},	
		{ "bardin_ranger_increased_melee_damage_on_no_ammo", "bardin_ranger_cooldown_on_reload", "bardin_ranger_attack_speed"},
		{ "bardin_ranger_tank_unbalance", "bardin_ranger_linesman_unbalance", "bardin_ranger_power_level_unbalance"},
		{ "bardin_ranger_passive_ale", "bardin_ranger_passive_improved_ammo", "bardin_ranger_passive_spawn_potions_or_bombs"},
		{ "bardin_ranger_movement_speed", "bardin_ranger_reduced_damage_taken_headshot", "bardin_ranger_reload_speed_on_multi_hit"},
		{ "bardin_ranger_smoke_attack", "bardin_ranger_activated_ability_stealth_outside_of_smoke", "bardin_ranger_ability_free_grenade"},
	},
}








Talents.dwarf_ranger = {

	
	
	
	
	
	

	
	
	{
		name = "bardin_ironbreaker_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "bardin_ironbreaker_regrowth",
		buffs = {
			"bardin_ironbreaker_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ironbreaker_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_bloodlust",
		buffs = {
			"bardin_ironbreaker_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ironbreaker_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_conqueror",
		buffs = {
			"bardin_ironbreaker_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_ironbreaker_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "bardin_ironbreaker_regrowth",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ironbreaker_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "bardin_ironbreaker_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ironbreaker_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "bardin_ironbreaker_conqueror",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "bardin_ironbreaker_power_on_nearby_allies",
		description = "bardin_ironbreaker_power_on_nearby_allies_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_power_on_nearby_allies_buff.multiplier, value_type = "percent" },

		},
		icon = "bardin_ironbreaker_power_on_nearby_allies2",
		buffs = {
			"bardin_ironbreaker_power_on_nearby_allies"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed",
		description = "bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed_desc.inital_power, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed_desc.final_power, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed_desc.initial_attack_speed, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_overcharge_increase_power_lowers_attack_speed_desc.final_attack_speed, value_type = "percent" },
		},
		icon = "dr_i_2_1",
		buffs = {
			"bardin_ironbreaker_drakefire_changing_attack_speed",
			"bardin_ironbreaker_drakefire_changing_ranged_power",
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "bardin_ironbreaker_party_power_on_blocked_attacks",
		description = "bardin_ironbreaker_party_power_on_blocked_attacks_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_party_power_on_blocked_attacks_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_party_power_on_blocked_attacks_buff.duration },
			{ value = buff_tweak_data.bardin_ironbreaker_party_power_on_blocked_attacks_buff.max_stacks },
		},
		icon = "bardin_ironbreaker_power_on_blocked_attacks",
		buffs = {
			"bardin_ironbreaker_party_power_on_blocked_attacks_add",
		},
		num_ranks = 1,
		buffer = "client",
	},

	
	{
		name = "bardin_ironbreaker_rising_attack_speed",
		description = "bardin_ironbreaker_rising_attack_speed_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_gromril_attack_speed.presentation_delay },
			{ value = buff_tweak_data.bardin_ironbreaker_gromril_attack_speed.multiplier, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_stamina_regen_during_gromril",
		buffs = {
			"bardin_ironbreaker_stacking_buff_gromril"
		},
		num_ranks = 1,
	},

	{
		name = "bardin_ironbreaker_max_gromril_delay",
		description = "bardin_ironbreaker_max_gromril_delay_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_gromril_delay_short.duration },
		},
		icon = "bardin_ironbreaker_max_gromril_delay",
		buffs = {
		},
		num_ranks = 1,
	},

	{
		name = "bardin_ironbreaker_gromril_stagger",
		description = "bardin_ironbreaker_gromril_stagger_desc",
		description_values = {
			
		},
		icon = "bardin_ironbreaker_gromril_stagger",
		buffs = {
			"bardin_ironbreaker_gromril_stagger"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_ironbreaker_regen_stamina_on_charged_attacks",
		description = "bardin_ironbreaker_regen_stamina_on_charged_attacks_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_regen_stamina_on_charged_attacks_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_regen_stamina_on_charged_attacks_buff.duration },
		},
		icon = "bardin_ironbreaker_regen_stamina_on_charged_attacks",
		buffs = {
			"bardin_ironbreaker_regen_stamina_on_charged_attacks"
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ironbreaker_regen_stamina_on_block_broken",
		description = "bardin_ironbreaker_regen_stamina_on_block_broken_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_regen_stamina_on_block_broken.proc_chance, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_regen_stamina_on_block_broken",
		buffs = {
			"bardin_ironbreaker_regen_stamina_on_block_broken"
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina",
		description = "bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina.cooldown_reduction, value_type = "percent" },
		},
		icon = "dr_i_5_2",
		buffs = {
			"bardin_ironbreaker_cooldown_reduction_on_kill_while_full_stamina"
		},
		num_ranks = 1,
	},
	
	
	{
		name = "bardin_ironbreaker_activated_ability_power_buff_allies",
		description = "bardin_ironbreaker_activated_ability_power_buff_allies_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_activated_ability_power_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_activated_ability_power_buff.duration },
		},
		icon = "dr_i_6_1",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ironbreaker_activated_ability_taunt_bosses",
		description = "bardin_ironbreaker_activated_ability_taunt_bosses_desc",
		icon = "bardin_ironbreaker_activated_ability_taunt_bosses",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ironbreaker_activated_ability_taunt_range_and_duration",
		description = "bardin_ironbreaker_activated_ability_taunt_range_and_duration_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.display_multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ironbreaker_activated_ability_taunt_range_and_duration.duration },
		},
		icon = "bardin_ironbreaker_activated_ability_duration",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ironbreaker_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_tank_unbalance", 
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ironbreaker_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_smiter_unbalance", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "bardin_ironbreaker_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_ironbreaker_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	
	
	
	
	
	

	
	
	{
		name = "bardin_slayer_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "bardin_slayer_regrowth",
		buffs = {
			"bardin_slayer_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_bloodlust",
		buffs = {
			"bardin_slayer_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_conqueror",
		buffs = {
			"bardin_slayer_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_slayer_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "bardin_slayer_regrowth",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "bardin_slayer_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_thp_ninjafencer",
		display_name =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description_values,
		icon = "bardin_slayer_conqueror",
		buffs = {"thp_ninjafencer"},
		num_ranks = 1,
		buffer = "server",
	},
	

	




























	
	{
		name = "bardin_slayer_loadout_based_boon",
		description = "bardin_slayer_loadout_based_boon_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_attack_speed_on_double_one_handed_weapons_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_slayer_power_on_double_two_handed_weapons_buff.multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_power_on_double_two_handed_weapons",
		buffs = {
			"bardin_slayer_power_on_double_two_handed_weapons",
			"bardin_slayer_attack_speed_on_double_one_handed_weapons"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_cleave_on_multi_hit",
		description = "bardin_slayer_cleave_on_multi_hit_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_cleave_on_multi_hit.targets },
			{ value = buff_tweak_data.bardin_slayer_cleave_on_multi_hit_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_slayer_cleave_on_multi_hit_buff.duration },
		},
		icon = "bardin_slayer_activated_ability_uninterruptible",
		buffs = {
			"bardin_slayer_cleave_on_multi_hit",
		},
		num_ranks = 1,
		buffer = "client",
	},
	














	
	{
		name = "bardin_slayer_crit_on_cast",
		description = "bardin_slayer_crit_on_cast_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_crit_on_cast.display_value},
		},
		icon = "bardin_slayer_crit_chance",
		buffs = {
			"bardin_slayer_crit_on_any_ability_handler",
		},
		num_ranks = 1,
	},
	

	
	{
		name = "bardin_slayer_passive_cooldown_reduction_on_max_stacks",
		description = "bardin_slayer_passive_cooldown_reduction_on_max_stacks_desc",
		description_values = {
	
		},
		icon = "bardin_slayer_passive_cooldown_reduction_on_max_stacks",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_passive_movement_speed",
		description = "bardin_slayer_passive_movement_speed_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_passive_movement_speed.multiplier, value_type = "baked_percent" },
		},
		icon = "bardin_slayer_passive_movement_speed",
		buffs = {
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "bardin_slayer_passive_increased_max_stacks",

		description = "bardin_slayer_passive_increased_max_stacks_desc_2", 
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_passive_increased_max_stacks.display_value },
		},
		icon = "bardin_slayer_passive_increased_max_stacks",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_slayer_damage_taken_capped",
		description = "bardin_slayer_damage_taken_capped_desc_2",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_damage_taken_capped.value },
		},
		icon = "bardin_slayer_damage_taken_capped",
		buffs = {
			"bardin_slayer_damage_taken_capped"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_damage_reduction_on_melee_charge_action",
		description = "bardin_slayer_damage_reduction_on_melee_charge_action_desc_2",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_damage_reduction_on_melee_charge_action_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_slayer_damage_reduction_on_melee_charge_action_buff.duration },
		},
		icon = "bardin_slayer_damage_reduction_on_melee_charge_action",
		buffs = {
			"bardin_slayer_damage_reduction_on_melee_charge_action"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_push_on_dodge",

		description = "bardin_slayer_push_on_dodge_desc_2", 
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_dodge_range.display_value, value_type = "percent" }, 
		},
		icon = "bardin_slayer_push_on_dodge",
		buffs = {
			"bardin_slayer_push_on_dodge",
			"bardin_slayer_dodge_range", 
			"bardin_slayer_dodge_speed", 
		},
		num_ranks = 1,
	},
	
	
	
	{
		name = "bardin_slayer_activated_ability_leap_range",
		description = "bardin_slayer_activated_ability_leap_range_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_activated_ability_leap_range.display_multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_activated_ability_leap_range",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_activated_ability_leap_damage",

		description = "bardin_slayer_activated_ability_leap_damage_desc_2", 
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_activated_ability_leap_damage_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_slayer_activated_ability_leap_double.duration }, 
		},
		icon = "bardin_slayer_activated_ability_leap_damage",
		buffs = {
			"bardin_slayer_activated_ability_leap_damage_add",
			"bardin_slayer_activated_ability_leap_damage_remove",
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_activated_ability_impact_damage",
		description = "bardin_slayer_activated_ability_impact_damage_desc_2",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_activated_ability_impact_damage.display_multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_activated_ability_impact_damage",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_slayer_activated_ability_movement",
		description = "bardin_slayer_activated_ability_movement_desc_2",
		description_values = {
			{ value = buff_tweak_data.bardin_slayer_activated_ability_movement.multiplier, value_type = "baked_percent" },
		},
		icon = "bardin_slayer_activated_ability_movement",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_slayer_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_smiter_unbalance", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_slayer_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_linesman_unbalance", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "bardin_slayer_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_slayer_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_slayer_tbd",
		description = string.format("descirption"),
		description_values = {
		},
		icon = "icons_placeholder",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	
	
	
	
	

	
	
	{
		name = "bardin_ranger_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "bardin_ranger_regrowth",
		buffs = {
			"bardin_ranger_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ranger_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "bardin_ranger_bloodlust",
		buffs = {
			"bardin_ranger_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ranger_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_conqueror",
		buffs = {
			"bardin_ranger_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_ranger_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "bardin_ranger_regrowth",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ranger_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "bardin_ranger_bloodlust",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ranger_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "bardin_ranger_conqueror",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "bardin_ranger_increased_melee_damage_on_no_ammo",
		description = "bardin_ranger_increased_melee_damage_on_no_ammo_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_melee_damage_on_no_ammo.multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_increased_melee_damage_on_no_ammo",
		buffs = {
			"bardin_ranger_increased_melee_damage_on_no_ammo_add",
			"bardin_ranger_increased_melee_damage_on_no_ammo_remove"
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "bardin_ranger_cooldown_on_reload",
		description = "bardin_ranger_cooldown_on_reload_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_cooldown_on_reload.bonus },
		},
		icon = "bardin_ranger_cooldown_on_reload",
		buffs = {
			"bardin_ranger_cooldown_on_reload",
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "bardin_ranger_attack_speed",
		description = "bardin_ranger_attack_speed_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_attack_speed.multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_attack_speed",
		buffs = {
			"bardin_ranger_attack_speed"
		},
		num_ranks = 1,
	},

	
	{
		name = "bardin_ranger_passive_spawn_potions_or_bombs",
		description = "bardin_ranger_passive_spawn_potions_or_bombs_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_passive_spawn_potions_or_bombs.spawn_chance, value_type = "percent" },
		},
		icon = "bardin_ranger_passive_spawn_potions",
		buffs = {
		},

		attributes = {
			spawn_chance = buff_tweak_data.bardin_ranger_passive_spawn_potions_or_bombs.spawn_chance
		},

		mechanism_overrides = {
			versus = {
				description_values = {
					{ value = buff_tweak_data.bardin_ranger_passive_spawn_potions_or_bombs.spawn_chance_versus, value_type = "percent" },
				},
				attributes = {
					spawn_chance = buff_tweak_data.bardin_ranger_passive_spawn_potions_or_bombs.spawn_chance_versus,
				},
			},
		},

		num_ranks = 1,
	},
	{
		name = "bardin_ranger_passive_improved_ammo",
		description = "bardin_ranger_passive_improved_ammo_desc_2",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_passive_improved_ammo.multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_passive_improved_ammo",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ranger_passive_ale",
		description = "bardin_ranger_passive_ale_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_survival_ale_buff_presentation.multiplier_2, value_type = "percent" },
			{ value = buff_tweak_data.bardin_survival_ale_buff_presentation.multiplier, value_type = "baked_percent" },
			{ value = buff_tweak_data.bardin_survival_ale_buff_presentation.duration },
			{ value = buff_tweak_data.bardin_survival_ale_buff_presentation.max_stacks },
		},
		icon = "buff_icon_mutator_icon_drunk",
		buffs = {
		},
		num_ranks = 1,
	},

	
	{
		name = "bardin_ranger_movement_speed",
		description = "bardin_ranger_movement_speed_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_movement_speed.multiplier, value_type = "baked_percent" },
		},
		icon = "bardin_ranger_movement_speed",
		buffs = {
			"bardin_ranger_movement_speed"
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ranger_reduced_damage_taken_headshot",
		description = "bardin_ranger_reduced_damage_taken_headshot_desc_2",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_reduced_damage_taken_headshot_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ranger_reduced_damage_taken_headshot_buff.duration },
		},
		icon = "bardin_ranger_reduced_damage_taken_headshot",
		buffs = {
			"bardin_ranger_reduced_damage_taken_headshot"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_ranger_reload_speed_on_multi_hit",
		description = "bardin_ranger_reload_speed_on_multi_hit_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_reload_speed_on_multi_hit_add.target_number },
			{ value = buff_tweak_data.bardin_ranger_reload_speed_on_multi_hit_buff.multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_reload_speed_on_multi_hit",
		buffs = {
			"bardin_ranger_reload_speed_on_multi_hit_add",
		},
		num_ranks = 1,
	},
	
	
	{
		name = "bardin_ranger_smoke_attack",
		description = "bardin_ranger_smoke_attack_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_ranger_smoke_attack_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_ranger_smoke_heal_buff.heal_amount },
		},
		icon = "bardin_ranger_activated_ability_duration",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ranger_activated_ability_stealth_outside_of_smoke",
		description = "bardin_ranger_activated_ability_stealth_outside_of_smoke_desc",
		description_values = {
			
		},
		icon = "ranger_6_2",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "bardin_ranger_ability_free_grenade",
		description = "bardin_ranger_ability_free_grenade_desc",
		description_values = {
		},
		icon = "bardin_ranger_ability_free_grenade",
		buffs = {},
		num_ranks = 1,
		
	},
	{
		name = "bardin_ranger_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_tank_unbalance", 
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "bardin_ranger_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_linesman_unbalance", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "bardin_ranger_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_ranger_power_level_unbalance", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "bardin_placeholder",
		description = "bardin_placeholder"
	},
}

BuffUtils.copy_talent_buff_names(TalentBuffTemplates.dwarf_ranger)
BuffUtils.apply_buff_tweak_data( TalentBuffTemplates.dwarf_ranger, buff_tweak_data )







	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	






	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	





	
	



	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	