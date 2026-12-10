local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {
	
	victor_priest_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	victor_priest_ability_cooldown_on_damage_taken = {
		bonus = 0.25,
	},
	
	victor_priest_2_1 = {
		num_targets = 3,
	},
	victor_priest_2_1_buff = {
		duration = 4,
	},
	victor_priest_2_2_timer = {
		duration = 2,
	},
	victor_priest_2_2_buff = {
		multiplier = 0.08,
		max_stacks = 5,

	},
	victor_priest_2_3_buff = {
		bonus = 0.05,
		max_stacks = 3,
		duration = 12,
	},
	
	victor_priest_4_3 = {
		chunk_size = 40,
		percent_fury_to_gain = 0.02,
	},
	
	
	
	victor_priest_5_1_buff = {
		multiplier = 0.15,
	},
	victor_priest_5_2_buff = {
		multiplier = 0.25,
	},
	victor_priest_5_3_buff = {
		multiplier = 0.15,
	},
	
	victor_priest_6_3_buff = {
		heal_window = 3,
	},
}

local talent_buff_templates = {
	
	victor_priest_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	victor_priest_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	victor_priest_passive_damage_stagger = {
		buffs = {
			{
				event = "on_damage_taken",
				stat_buff = "damage_taken",
				multiplier = -0.4,
				staggered_damage_taken = 0.4,
				percentage_to_take = 0.2,
				buff_func = "victor_priest_damage_stagger",
				buff_to_add = "damage_stagger",
			},
		}
	},
	damage_stagger = {
		buffs = {
			{
				icon = "victor_priest_perk_1",
                update_func = "damage_stagger_dot",
                update_frequency = 0.9,
                duration = 3,
                max_stacks = 1,
                value = 0,
				damage_per_tick = 5,
				update_start_delay = 1,
			},
		}
	},

	victor_priest_super_armour_damage = {
		buffs = {
			{
				stat_buff = "power_level_super_armour",
				multiplier = 0.3,
			},
		}
	},
	victor_priest_curse_resistance = {
		buffs = {
			{
				stat_buff = "curse_protection",
				multiplier = -1,
			},
		}
	},

	
	victor_priest_vanguard = {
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
	victor_priest_reaper = {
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
	victor_priest_conqueror = {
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
	
	victor_priest_2_1 = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "add_buff_on_num_targets_hit",
				buff_to_add = "victor_priest_2_1_buff",
				block_buff = "victor_priest_2_1_cooldown",
			},
		}
	},
	victor_priest_2_1_buff = {
		buffs = {
			{
				icon = "victor_priest_2_1",
				max_stacks = 1,
				refresh_durations = true,
				priority_buff = true,
				
				
				
                perks = { "slayer_stamina" },
			},
		}
	},
	victor_priest_2_1_cooldown = {
		buffs = {
			{
				duration = 0.3,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	victor_priest_2_2 = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "victor_priest_add_buff_first_target",
				buff_to_add = "victor_priest_2_2_buff",
				max_stacks = 1, 
			}
		},
	},
	victor_priest_2_2_buff = {
		buffs = {
			{
				icon = "victor_priest_2_2",
				stat_buff = "increased_weapon_damage_heavy_attack",
			}
		},
	},
	victor_priest_2_2_remover = {
		buffs = {
			{
				event = "on_hit",
				valid_attack_types = {heavy_attack = true},
				buff_func = "add_buff_on_first_target_hit",
				buff_to_add = "victor_priest_2_2_delay",
			}
		},
	},
	victor_priest_2_2_delay = {
		buffs = {
			{
				duration = 0.2,
				buff_list_buff = "victor_priest_2_2",
				remove_buff_func = "victor_priest_delayed_buff_remove",
			}
		},
	},
	victor_priest_2_3 = {
		buffs = {
			{
				event = "on_elite_killed",
				buff_to_add = "victor_priest_2_3_buff",
				buff_func = "add_buff_on_elite_kill",
			}
		},
	},
	victor_priest_2_3_buff = {
		buffs = {
			{
				stat_buff = "critical_strike_chance",
				refresh_durations = true,
				icon = "victor_priest_2_3",
			}
		},
	},
	

	
	victor_priest_4_1 = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "victor_priest_4_1_on_damage_taken",
			}
		},
	},
	victor_priest_4_3 = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "victor_priest_4_3_heal_on_kill",
				
			}
		},
	},
	
	victor_priest_5_1 = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "victor_priest_5_1_buff",
				range = 100,
			},
		}
	},
	victor_priest_5_1_buff = {
		buffs = {
			{
				stat_buff = "power_level_large",
				max_stacks = 1,
				icon = "victor_priest_5_1",
			},
		}
	},
	victor_priest_5_2 = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "victor_priest_5_2_buff",
				range = 100,
			},
		}
	},
	victor_priest_5_2_buff = {
		buffs = {
			{
				stat_buff = "power_level_impact",
				max_stacks = 1,
				icon = "victor_priest_5_2",
			},
		}
	},
	victor_priest_5_3 = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "victor_priest_5_3_buff",
				range = 100,
			},
		}
	},
	victor_priest_5_3_buff = {
		buffs = {
			{
				stat_buff = "max_health",
				max_stacks = 1,
				icon = "victor_priest_5_3",
			},
		}
	},
	
	victor_priest_6_3 = {

		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "victor_priest_6_3_buff",
				range = 100,
				max_stacks = 1,
			},
		}
	},
	victor_priest_6_3_buff = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "victor_priest_store_damage",
				max_stacks = 1,
			},
		}
	},
	victor_priest_6_3_delayed_heal = {
		buffs = {
			{
				duration = 0.2,
				remove_buff_func = "victor_priest_6_1_removed",
			},
		}
	},
}

local talent_trees = {
	{

		{ "victor_priest_thp_tank", "victor_priest_thp_linesman", "victor_priest_thp_smiter"},	
		{ "victor_priest_2_1", "victor_priest_2_2", "victor_priest_2_3"},
		{ "victor_priest_3_1", "victor_priest_3_2", "victor_priest_3_3"},
		{ "victor_priest_4_1_new", "victor_priest_4_2_new", "victor_priest_4_3"},
		{ "victor_priest_5_1", "victor_priest_5_2", "victor_priest_5_3"},
		{ "victor_priest_6_1", "victor_priest_6_2", "victor_priest_6_3"},
	},
}

local talents = {
	
	{
		name = "victor_priest_vanguard",
		description = "vanguard_desc",
		description_values = {
		},
		icon = "victor_priest_1_1",
		buffs = {
			"victor_priest_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "victor_priest_1_2",
		buffs = {
			"victor_priest_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "victor_priest_1_3",
		buffs = {
			"victor_priest_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "victor_priest_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "victor_priest_1_1",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "victor_priest_1_2",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "victor_priest_1_3",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "victor_priest_2_1",
		description = "victor_priest_2_1_desc",
		description_values = {
			{ value = buff_tweak_data.victor_priest_2_1.num_targets },
			{ value = buff_tweak_data.victor_priest_2_1_buff.duration },
		},
		icon = "victor_priest_2_1",
		buffs = {
			"victor_priest_2_1"
		},
		num_ranks = 1,
	},
	{
		name = "victor_priest_2_2",
		description = "victor_priest_2_2_desc",
		description_values = {
			{ value = buff_tweak_data.victor_priest_2_2_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.victor_priest_2_2_buff.max_stacks },
		},
		icon = "victor_priest_2_2",
		buffs = {
			"victor_priest_2_2",
			"victor_priest_2_2_remover",
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "victor_priest_2_3",
		description = "victor_priest_2_3_desc",
		description_values = {
			{ value = buff_tweak_data.victor_priest_2_3_buff.bonus, value_type = "percent" },
			{ value = buff_tweak_data.victor_priest_2_3_buff.duration },
			{ value = buff_tweak_data.victor_priest_2_3_buff.max_stacks },
		},
		icon = "victor_priest_2_3",
		buffs = {
			"victor_priest_2_3"
		},
		num_ranks = 1,
	},
	
	{
		name = "victor_priest_3_1",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "victor_priest_3_1", 
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_3_2",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "victor_priest_3_2", 
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	{
		name = "victor_priest_3_3",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "victor_priest_3_3", 
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	{
		name = "victor_priest_4_1_new",
		description = "victor_priest_4_1_desc_new",
		description_values = {
			
			
		},
		icon = "victor_priest_4_1",
		buffs = {
			"victor_priest_4_1",
		},
		num_ranks = 1,
	},
	{
		name = "victor_priest_4_2_new",
		description = "victor_priest_4_2_desc_new",
		description_values = {
			{ value = CareerConstants.wh_priest.talent_4_2_fury_to_gain_percent, value_type = "percent" },
			{ value = CareerConstants.wh_priest.talent_4_2_smite_improved_damage, value_type = "percent" },
		},
		icon = "victor_priest_4_2",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "victor_priest_4_3",
		description = "victor_priest_4_3_desc_new",
		description_values = {
			{ value = buff_tweak_data.victor_priest_4_3.percent_fury_to_gain, value_type = "percent" },
		},
		icon = "victor_priest_4_3",
		buffs = {
			"victor_priest_4_3",
		},
		num_ranks = 1,
		buffer = "both",
	},
	
	
	{
		name = "victor_priest_5_1",
		description = "victor_priest_5_1_desc_new",
		description_values = {
			{ value = buff_tweak_data.victor_priest_5_1_buff.multiplier, value_type = "percent" },
		},
		icon = "victor_priest_5_1",
		buffs = {
			"victor_priest_5_1"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_5_2",
		description = "victor_priest_5_2_desc",
		description_values = {
			{ value = buff_tweak_data.victor_priest_5_2_buff.multiplier, value_type = "percent" },
		},
		icon = "victor_priest_5_2",
		buffs = {
			"victor_priest_5_2"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_5_3",
		description = "victor_priest_5_3_desc",
		description_values = {
			{ value = buff_tweak_data.victor_priest_5_3_buff.multiplier, value_type = "percent" },
		},
		icon = "victor_priest_5_3",
		buffs = {
			"victor_priest_5_3"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	{
		name = "victor_priest_6_1",
		description = "victor_priest_6_1_desc_new",
		description_values = {
			{ value = CareerConstants.wh_priest.talent_6_1_improved_ability_duration },
		},
		mechanism_overrides = {
			versus = {
				description_values = {
					{ value = CareerConstants.wh_priest.talent_6_1_improved_ability_duration_versus },
				},
			},
		},
		icon = "victor_priest_6_1",
		buffs = {
		},
		num_ranks = 1,
	},
	{
		name = "victor_priest_6_3",
		description = "victor_priest_6_3_desc",
		description_values = {
			{ value = buff_tweak_data.victor_priest_6_3_buff.heal_window },
		},
		icon = "victor_priest_6_3",
		buffs = {
			"victor_priest_6_3"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "victor_priest_6_2",
		description = "victor_priest_6_2_desc",
		description_values = {
		},
		icon = "victor_priest_6_2",
		buffs = {
		},
		num_ranks = 1,
	},
}

local hero_name = "witch_hunter"
table.merge(TalentBuffTemplates[hero_name], talent_buff_templates)
table.append(TalentTrees[hero_name], talent_trees)
table.append(Talents[hero_name], talents)

WeaveLoadoutSettings = WeaveLoadoutSettings or {}
WeaveLoadoutSettings.wh_priest = {
	talent_tree = talent_trees[1],
	properties = {},
	traits = {},
}

BuffUtils.copy_talent_buff_names(talent_buff_templates)
BuffUtils.apply_buff_tweak_data( talent_buff_templates, buff_tweak_data )