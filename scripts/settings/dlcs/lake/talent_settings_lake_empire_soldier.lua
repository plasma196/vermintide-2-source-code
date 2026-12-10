local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {







	
	
	
	
	
	

	
	markus_questing_knight_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	markus_questing_knight_ability_cooldown_on_damage_taken = {
		bonus = 0.25,
	},

	
	markus_questing_knight_perk_movement_speed = {
		multiplier = 1.10,
	},
	markus_questing_knight_perk_first_target_damage = {
		multiplier = 0.25,
	},

	
	markus_questing_knight_vanguard = {
		multiplier = 1,
	},
	markus_questing_knight_bloodlust = {
		multiplier = 0.45,
		heal_cap = 0.25,
	},
	markus_questing_knight_conqueror = {
		multiplier = 0.2,
		range = 10,
	},

	
	markus_questing_knight_charged_attacks_increased_power = {
		multiplier = 0.3,
	},
	markus_questing_knight_crit_can_insta_kill = {
		damage_multiplier = 4,
		boss_damage_multiplier = 2,
		proc_chance = 1,
	},
	markus_questing_knight_kills_buff_power_stacking = {
	},
	markus_questing_knight_kills_buff_power_stacking_buff = {
		multiplier = 0.08,
		max_stacks = 3,
		duration = 10,
	},

	
	markus_questing_knight_passive_improved_reward = {
		display_multiplier = 0.5,
	},

	
	markus_questing_knight_health_refund_over_time = {
		heal_amount_fraction = 0.5,
	},
	markus_questing_knight_health_refund_over_time_delayed_heal = {
		duration = 5,
	},
	markus_questing_knight_parry_increased_power_buff = {
		max_stacks = 1,
		duration = 6, 
		multiplier = 0.2, 


	},











	
	markus_questing_knight_push_arc = {
		multiplier = 0.3,
	},
	markus_questing_knight_stamina_reg = {
		multiplier = 0.3,
	},
	
	

	
	markus_questing_knight_ability_buff_on_kill_movement_speed = {
		multiplier = 1.35,
		duration = 15,
	},
	








}







local talent_buff_templates = {

	
	
	
	
	
	

	
	markus_questing_knight_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	markus_questing_knight_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},

	
	markus_questing_knight_perk_movement_speed = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
			}
		}
	},
	markus_questing_knight_perk_first_target_damage = {
		buffs = {
			{
				stat_buff = "first_melee_hit_damage",
			}
		}
	},
	markus_questing_knight_perk_power_block = {
		buffs = {
			{
				perks = { buff_perks.power_block },
			}
		}
	},

	
	markus_questing_knight_vanguard = {
		buffs = {
			{
				name = "vanguard",
				event = "on_stagger",
				buff_func = "heal_stagger_targets_on_melee",
				perks = { buff_perks.tank_healing },
			},
		}
	},
	markus_questing_knight_bloodlust = {
		buffs = {
			{
				name = "bloodlust",
				event = "on_kill",
				buff_func = "heal_percentage_of_enemy_hp_on_melee_kill",
				perks = { buff_perks.smiter_healing },
			},
		}
	},
	markus_questing_knight_conqueror = {
		buffs = {
			{
				name = "conqueror",
				event = "on_healed_consumeable",
				buff_func = "heal_other_players_percent_at_range",
			},
		}
	},

	
	markus_questing_knight_charged_attacks_increased_power = {
		buffs = {
			{
				name = "markus_questing_knight_charged_attacks_increased_power",
				stat_buff = "increased_weapon_damage_heavy_attack",
			},
		}
	},
	markus_questing_knight_crit_can_insta_kill = {
		buffs = {
			{
				name = "markus_questing_knight_crit_can_insta_kill",
				event = "on_player_damage_dealt",
				buff_func = "check_for_instantly_killing_crit",
			},
		}
	},
	markus_questing_knight_kills_buff_power_stacking = {
		buffs = {
			{
				name = "markus_questing_knight_kills_buff_power_stacking",
				event = "on_kill",
				buff_func = "add_buff",
				buff_to_add = "markus_questing_knight_kills_buff_power_stacking_buff",
			},
		}
	},
	markus_questing_knight_kills_buff_power_stacking_buff = {
		buffs = {
			{
				name = "markus_questing_knight_kills_buff_power_stacking_buff",
				stat_buff = "power_level",
				refresh_durations = true,
				icon = "markus_questing_knight_kills_buff_power_stacking"
			},
		}
	},

	
	markus_questing_knight_health_refund_over_time = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "add_heal_percent_of_damage_taken_over_time_buff",
				buff_to_add = "markus_questing_knight_health_refund_over_time_delayed_heal",
			}
		},
	},
	markus_questing_knight_health_refund_over_time_delayed_heal = {
		buffs = {
			{
				icon = "markus_questing_knight_health_refund_over_time",
				refresh_durations = true,
				max_stacks = 1,
				remove_buff_func = "refund_damage_taken",
			}
		},
	},
	
	markus_questing_knight_parry_increased_power = {
		buffs = {
			{
				buff_func = "add_buff",
				event = "on_timed_block",
				buff_to_add = "markus_questing_knight_parry_increased_power_buff",
			}
		},
	},
	markus_questing_knight_parry_increased_power_buff = {
		buffs = {
			{
				icon = "markus_questing_knight_parry_increased_power",
				refresh_durations = true,
				stat_buff = "power_level",
			}
		},
	},
	




























































	markus_questing_knight_push_arc = {
		buffs = {
			{
				stat_buff = "block_angle",
			}
		},
	},
	markus_questing_knight_stamina_reg = {
		buffs = {
			{
				stat_buff = "fatigue_regen",
			}
		},
	},

	
	markus_questing_knight_ability_buff_on_kill = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "markus_questing_knight_ability_kill_buff_func",
				buff_to_add = "markus_questing_knight_ability_buff_on_kill_movement_speed",
			}
		},
	},
	
	markus_questing_knight_ability_buff_on_kill_movement_speed = {
		buffs = {
			{
				icon = "markus_questing_knight_ability_buff_on_kill",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			}
		},
	},
	






















}

	
	
	
	
	
	

local talent_trees = {
	{

		{ "markus_questing_knight_thp_tank", "markus_questing_knight_thp_smiter", "markus_questing_knight_thp_linesman"},	
		{ "markus_questing_knight_kills_buff_power_stacking", "markus_questing_knight_crit_can_insta_kill", "markus_questing_knight_charged_attacks_increased_power"},
		{ "markus_questing_knight_tank_unbalance", "markus_questing_knight_smiter_unbalance", "markus_questing_knight_power_level_unbalance"},
		{ "markus_questing_knight_passive_additional_quest", "markus_questing_knight_passive_improved_reward", "markus_questing_knight_passive_side_quest"},
		{ "markus_questing_knight_health_refund_over_time", "markus_questing_knight_parry_increased_power", "markus_questing_knight_push_arc_stamina_reg"},
		{ "markus_questing_knight_ability_double_activation", "markus_questing_knight_ability_buff_on_kill", "markus_questing_knight_ability_tank_attack"}, 

	},
}








local talents = {
	
	
	
	
	
	
	

	
	{
		name = "markus_questing_knight_vanguard",
		description = "vanguard_desc",
		description_values = {
			
		},
		icon = "markus_questing_knight_vanguard",
		buffs = {
			"markus_questing_knight_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_bloodlust_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_bloodlust_2",
		buffs = {
			"markus_questing_knight_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_heal_share",
		buffs = {
			"markus_questing_knight_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_questing_knight_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "markus_questing_knight_vanguard",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "markus_questing_knight_bloodlust_2",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "markus_questing_knight_heal_share",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "markus_questing_knight_kills_buff_power_stacking",
		description = "markus_questing_knight_kills_buff_power_stacking_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_kills_buff_power_stacking_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_questing_knight_kills_buff_power_stacking_buff.duration },
			{ value = buff_tweak_data.markus_questing_knight_kills_buff_power_stacking_buff.max_stacks },
		},
		icon = "markus_questing_knight_kills_buff_power_stacking",
		buffs = {
			"markus_questing_knight_kills_buff_power_stacking",
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_crit_can_insta_kill",
		description = "markus_questing_knight_crit_can_insta_kill_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_crit_can_insta_kill.damage_multiplier },
		},
		icon = "markus_questing_knight_crit_can_insta_kill",
		buffs = {
			"markus_questing_knight_crit_can_insta_kill"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_charged_attacks_increased_power",
		description = "markus_questing_knight_charged_attacks_increased_power_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_charged_attacks_increased_power.multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_charged_attacks_increased_power",
		buffs = {
			"markus_questing_knight_charged_attacks_increased_power"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_questing_knight_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_tank_unbalance",
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_smiter_unbalance",
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "markus_questing_knight_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_power_level_unbalance",
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "markus_questing_knight_passive_additional_quest",
		description = "markus_questing_knight_passive_additional_quest_desc",
		icon = "markus_questing_knight_passive_additional_quest",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "markus_questing_knight_passive_side_quest",
		description = "markus_questing_knight_passive_side_quest_desc",
		icon = "markus_questing_knight_passive_side_quest",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "markus_questing_knight_passive_improved_reward",
		description = "markus_questing_knight_passive_improved_reward_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_passive_improved_reward.display_multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_passive_improved_reward",
		buffs = {
		},
		num_ranks = 1,
	},

	
	{
		name = "markus_questing_knight_health_refund_over_time",
		description = "markus_questing_knight_health_refund_over_time_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_health_refund_over_time.heal_amount_fraction, value_type = "percent" },
			{ value = buff_tweak_data.markus_questing_knight_health_refund_over_time_delayed_heal.duration },
		},
		icon = "markus_questing_knight_health_refund_over_time",
		buffs = {
			"markus_questing_knight_health_refund_over_time"
		},
		num_ranks = 1,
		buffer = "both",
	},
	
	{
		name = "markus_questing_knight_parry_increased_power",
		description = "markus_questing_knight_parry_increased_power_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_parry_increased_power_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.markus_questing_knight_parry_increased_power_buff.duration },
		},
		icon = "markus_questing_knight_parry_increased_power",
		buffs = {
			"markus_questing_knight_parry_increased_power"
		},
		num_ranks = 1,
		buffer = "both",
	},
	
















	{
		name = "markus_questing_knight_push_arc_stamina_reg",
		description = "markus_questing_knight_push_arc_stamina_reg_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_push_arc.multiplier, value_type = "percent" },
		},
		icon = "markus_questing_knight_push_arc_stamina_reg",
		buffs = {
			"markus_questing_knight_push_arc",
			"markus_questing_knight_stamina_reg"
		},
		num_ranks = 1,
	},

	
	{
		name = "markus_questing_knight_ability_double_activation",
		description = "markus_questing_knight_ability_double_activation_desc",
		icon = "markus_questing_knight_ability_double_activation",
		buffs = {
		},
		num_ranks = 1,
	},
		
	{
		name = "markus_questing_knight_ability_buff_on_kill",
		description = "markus_questing_knight_ability_buff_on_kill_desc",
		description_values = {
			{ value = buff_tweak_data.markus_questing_knight_ability_buff_on_kill_movement_speed.multiplier, value_type = "baked_percent" },
			{ value = buff_tweak_data.markus_questing_knight_ability_buff_on_kill_movement_speed.duration },
		},
		icon = "markus_questing_knight_ability_buff_on_kill",
		buffs = {
			"markus_questing_knight_ability_buff_on_kill",
		},
		num_ranks = 1,
	},
	


















	{
		name = "markus_questing_knight_ability_tank_attack",
		description = "markus_questing_knight_ability_tank_attack_desc",
		icon = "markus_questing_knight_ability_tank_attack",
		buffs = {
		},
		num_ranks = 1,
	},
}

local hero_name = "empire_soldier"
table.merge(TalentBuffTemplates[hero_name], talent_buff_templates)
table.append(TalentTrees[hero_name], talent_trees)
table.append(Talents[hero_name], talents)

WeaveLoadoutSettings = WeaveLoadoutSettings or {}
WeaveLoadoutSettings.es_questingknight = {
	talent_tree = talent_trees[1],
	properties = {},
	traits = {},
}

BuffUtils.copy_talent_buff_names(talent_buff_templates)
BuffUtils.apply_buff_tweak_data( talent_buff_templates, buff_tweak_data )