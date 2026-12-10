require "scripts/settings/profiles/career_constants"
local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {
	
	
	
	
	bardin_engineer_passive_no_ability_regen = {
		multiplier = -1,
	},
	bardin_engineer_passive_ranged_power_aura = {
		update_frequency = 0.1,
		range = 10,
	},
	bardin_engineer_passive_ranged_power_aura_buff = {
		multiplier = 0.1,
	},
	bardin_engineer_passive_max_ammo = {
		multiplier = 0.5,
	},
	bardin_engineer_pump_buff = {
		multiplier = 0.4,
	},

	
	bardin_engineer_vanguard = {},
	bardin_engineer_reaper = {},
	bardin_engineer_heal_share = {},

	
	bardin_engineer_2_1 = {
		
	},
	bardin_engineer_2_1_cooldown = { 
		duration = 80, 

	},
	bardin_engineer_ranged_pierce = {
		bonus = 1,
	},
	bardin_engineer_melee_power_free_shot = {
	},
	bardin_engineer_melee_power_free_shot_stat = {
		multiplier = 0.1,
	},
	bardin_engineer_melee_power_free_shot_counter = {
		max_stacks = 5,
	},
	bardin_engineer_melee_power_free_shot_counter_buff = {
	},
	bardin_engineer_melee_power_range_power_buff = {
		max_stacks = 1,
		duration = 10,
		multiplier = 0.15,
	},

	
	bardin_engineer_power_on_max_pump_buff = {
		multiplier = 0.15,
		duration = 10,
		max_stacks = 1,
	},
	bardin_engineer_power_on_max_pump = {
		stacks_for_buff = 5,
	},

	
	bardin_engineer_4_1_buff = {
		multiplier = 0.15,
	},
	bardin_engineer_pump_buff_power = {
		multiplier = 0.04,
	},
	bardin_engineer_tank_unbalance = {

	},
	bardin_engineer_linesman_unbalance = {

	},
	bardin_engineer_power_level_unbalance = {

	},
	
	bardin_engineer_stacking_damage_reduction = {
		update_frequency = 5,
	},
	bardin_engineer_stacking_damage_reduction_buff = {
		max_stacks = 5,
		multiplier = -0.05,

	},
	bardin_engineer_piston_powered_delay = {
		duration = 15,
	},
	
	bardin_engineer_armor_piercing_ability = {

	},
	
	bardin_engineer_reduced_ability_fire_slowdown = {
		display_multiplier = 0.1,
	},
	
	bardin_engineer_increased_ability_bar = {
		multiplier = -0.50, 
	},
	bardin_engineer_increased_ability_bar_buff = {
		duration = 4,
	},
}

local talent_buff_templates = {
	
	
	
	
	bardin_engineer_passive_no_ability_regen = {
		buffs = {
			{
				stat_buff = "cooldown_regen",
			}
		},
	},
	bardin_engineer_passive_ranged_power_aura = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "bardin_engineer_passive_ranged_power_aura_buff"
			}
		}
	},
	bardin_engineer_passive_ranged_power_aura_buff = {
		buffs = {
			{
				icon = "bardin_engineer_passive_ranged_power_aura_buff_icon",
				stat_buff = "power_level_ranged",
				max_stacks = 1,
			}
		},
	},
	bardin_engineer_passive_max_ammo = {
		buffs = {
			{
				stat_buff = "total_ammo",
			}
		},
	},
	bardin_engineer_pump_buff = {
		buffs = {
			{
				icon =  "bardin_engineer_passive",
				max_stacks = 5,
				duration = 12,

				duration_modifier_func = function(owner_unit, sub_buff_template, duration, buff_extension, params)
					local talent_extension = ScriptUnit.extension(owner_unit, "talent_system")
					if talent_extension:has_talent("bardin_engineer_pump_buff_long") then
						return nil, nil
					end
					return duration, sub_buff_template.ticks
				end,

				stat_buff = "cooldown_regen",
                multiplier = 0.4,

				max_stack_data = {
					buffs_to_add = {"bardin_engineer_pump_max_overheat_check"},
					talent_buffs = {
						bardin_engineer_power_on_max_pump = {
							buffs_to_add = {
								{
									name = "bardin_engineer_4_1_buff",
								},
							},
						},
					},
				},
				on_max_stacks_func = "add_remove_buffs",
				on_max_stacks_overflow_func = "add_remove_buffs",
				refresh_durations = true,

				
                add_buffs_data = {
					buffs_to_add = {"bardin_engineer_pump_buff_power"},
					sync_buffs = true,
				},
				apply_buff_func = "add_buffs",
				remove_buff_func = "remove_buff_local",
				buff_to_remove = "bardin_engineer_pump_buff_power",

				buffs_to_remove_on_remove =  {"bardin_engineer_4_1_buff", "bardin_engineer_pump_overclock_buff", "bardin_engineer_pump_max_exhaustion_buff"},
			},
		},
	},

	bardin_engineer_pump_buff_power = {
		buffs = {
            {
                stat_buff = "power_level",
                max_stacks = 5,

                apply_condition = function(owner_unit, template, params)
                    local talent_extension = ScriptUnit.extension(owner_unit, "talent_system")
                    return talent_extension:has_talent("bardin_engineer_pump_buff_long")
                end,
            },
		}
	},

	
	bardin_engineer_vanguard = {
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
	bardin_engineer_reaper = {
		buffs = {
			{
				name = "reaper",
				event = "on_damage_dealt",
				buff_func = "heal_damage_targets_on_melee",
				bonus = 0.25,
				multiplier = -0.05,
				max_targets = 5,
				perks = { buff_perks.linesman_healing },
			},
		}
	},
	bardin_engineer_heal_share = {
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

	
	bardin_engineer_2_1 = {
		buffs = {
			{
				
				perks = { buff_perks.no_explosion_friendly_fire },
				update_func = "bardin_engineer_bomb_grant",
				update_frequency = 80, 
                update_start_delay = 80, 


				cooldown_buff = "bardin_engineer_2_1_cooldown",
			},
		},
	},
	bardin_engineer_2_1_cooldown = {
		buffs = {
			{
				icon = "bardin_engineer_fast_ability_charge",
				max_stacks = 1,
				is_cooldown = true,
				refresh_durations = true,
			},
		},
	},

	bardin_engineer_ranged_pierce = {
		buffs = {
			{
				stat_buff = "ranged_additional_penetrations",
			}
		},
	},

	bardin_engineer_melee_power_ranged_power = {
		buffs = {
			{
				event = "on_hit",
				valid_attack_types = {light_attack = true, heavy_attack = true},
				buff_func = "add_buff_on_first_target_hit",
				buff_to_add = "bardin_engineer_melee_power_range_power_buff_counter",
				max_stacks = 1,
			}
		},
	},

	bardin_engineer_melee_power_range_power_buff_counter = {
		buffs = {
			{

				max_stacks = 5,
				icon = "bardin_engineer_melee_power_free_shot",
				is_cooldown = true,
				max_stack_data = {
					buffs_to_add = {"bardin_engineer_melee_power_range_power_starter"},
				},
				on_max_stacks_func = "add_remove_buffs",
				reset_on_max_stacks = true,
			}
		},
	},
	bardin_engineer_melee_power_range_power_starter = {
		buffs = {
			{
				max_stacks = 1,
				icon = "bardin_engineer_melee_power_free_shot",
				event = "on_start_action",
				buff_func = "bardin_engineer_power_on_next_range",
				buff_to_add = "bardin_engineer_melee_power_range_power_buff",
			}
		},
	},
	bardin_engineer_melee_power_range_power_buff = {
		buffs = {
			{
				max_stacks = 1,
				icon = "bardin_engineer_melee_power_free_shot",
				duration = 10,
				stat_buff = "power_level_ranged",
				multiplier = 0.15,
			}
		},
	},

	bardin_engineer_melee_power_free_shot = {
		buffs = {
			{
				event = "on_kill",
				on_kill_add_remove_data = {
					weapon_type = "melee",
					requirements = {
						buffs_not_exist = {"bardin_engineer_melee_power_free_shot_counter_buff"},
					},
					buffs_to_add = {"bardin_engineer_melee_power_free_shot_counter"},
				},
				buff_func = "on_kill_add_remove",
				stat_buff = "power_level_melee",
				max_stacks = 1,
			}
		},
	},
	bardin_engineer_melee_power_free_shot_stat = {
		buffs = {
			{
				stat_buff = "power_level_melee",
				max_stacks = 1,
			}
		},
	},
	bardin_engineer_melee_power_free_shot_counter = {
		buffs = {
			{
				max_stacks = 5,
				icon = "bardin_ranger_increased_melee_damage_on_no_ammo", 
				max_stack_data = {
					buffs_to_add = {"bardin_engineer_melee_power_free_shot_counter_buff"},
				},
				on_max_stacks_func = "add_remove_buffs",
				reset_on_max_stacks = true,
			}
		},
	},
	bardin_engineer_melee_power_free_shot_counter_buff = {
		buffs = {
			{
				event = "on_ammo_used",
				buff_func = "dummy_function",
				remove_on_proc = true,
				priority_buff = true,
				perks = { buff_perks.infinite_ammo },
				icon = "victor_bountyhunter_passive_infinite_ammo", 
				max_stacks = 1,
			}
		},
	},

	
	bardin_engineer_4_1_buff = {
		buffs = {
			{
				stat_buff = "attack_speed",
				icon = "bardin_engineer_party_ability_charge",
				max_stacks = 1,
				
			}
		}
	},

	bardin_engineer_4th_row_cleanup = {
		buffs = {
			{
				buffs_to_remove_on_remove = {"bardin_engineer_pump_buff"},
			}
		},
	},

	
	bardin_engineer_stacking_damage_reduction = {
		buffs = {
			{
				event = "on_damage_taken",
				remove_buff_stack_data = {
					{
						buff_to_remove = "bardin_engineer_stacking_damage_reduction_buff",
						num_stacks = 1,
						reset_update_timer = true,
						server_controlled = true,
						ignored_damage_sources = {
							"overcharge",
						},
					},
				},
				buff_func = "remove_buff_stack",
				remove_buff_func = "remove_buff_server_controlled",
				update_func = "add_buff_server_controlled",
				buff_to_add = "bardin_engineer_stacking_damage_reduction_buff",
			}
		},
	},
	bardin_engineer_stacking_damage_reduction_buff = {
		buffs = {
			{
				stat_buff = "damage_taken",
				icon = "bardin_engineer_stacking_damage_reduction",
			}
		},
	},
	bardin_engineer_5_2 = {
		buffs = {
			{
				perks = { buff_perks.frag_fire_grenades },
			}
		},
	},
	bardin_engineer_piston_powered = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "bardin_engineer_piston_power_add",
				buff_to_add = "bardin_engineer_piston_powered_buff",
				buff_to_remove = "bardin_engineer_piston_powered_ready",
				buff_to_check = "bardin_engineer_piston_powered_delay",
				apply_buff_func = "bardin_engineer_piston_power_add_apply",
				buffs_to_remove_on_remove = {"bardin_engineer_piston_powered_delay","bardin_engineer_piston_powered_ready"},
			}
		},
	},
	bardin_engineer_piston_powered_buff = {
		activation_sound = "hud_talent_engineer_piston_power",
		buffs = {
			{
				perks = { buff_perks.explosive_stagger },
				stat_buff = "power_level_impact",
				multiplier = 2,
				duration = 0.2,
			}
		},
	},
	bardin_engineer_piston_powered_delay = {
		buffs = {
			{
				icon = "bardin_engineer_no_overheat_explosion",
				is_cooldown = true,
				max_stacks = 1,
				refresh_durations = true,
				duration_end_func = "add_buff_local",
				buff_to_add = "bardin_engineer_piston_powered_ready",
			}
		},
	},
	bardin_engineer_piston_powered_ready = {
		buffs = {
			{
				icon = "bardin_engineer_no_overheat_explosion",
				max_stacks = 1,
				event = "on_start_action",
				buff_func = "bardin_engineer_piston_power_sound",
			}
		},
	},

	
	
	
	bardin_engineer_increased_ability_bar = {
		buffs = {
			{
				apply_buff_func = "add_modify_ability_max_cooldown",
				remove_buff_func = "remove_modify_ability_max_cooldown",

				event = "on_kill",
				buff_func = "add_buff_on_special_kill",
				buff_to_add = "bardin_engineer_increased_ability_bar_buff",
			}
		},
	},
	bardin_engineer_increased_ability_bar_buff = {
		buffs = {
			{
				perks = { buff_perks.free_ability_engineer },
				max_stacks = 1,
				refresh_durations = true,
				icon = "bardin_engineer_increased_ability_bar",
			}
		},
	},
}

local talent_trees = {
	{

		{ "bardin_engineer_thp_tank", "bardin_engineer_thp_linesman", "bardin_engineer_thp_smiter" },	
		{
			"bardin_engineer_improved_explosives",
			"bardin_engineer_ranged_pierce",
			"bardin_engineer_upgraded_grenades",
		},
		{
			"bardin_engineer_tank_unbalance",
			"bardin_engineer_linesman_unbalance",
			"bardin_engineer_power_level_unbalance"
		},
		{
			"bardin_engineer_power_on_max_pump",
			"bardin_engineer_overclock",
			"bardin_engineer_pump_buff_long"
		},
		{
			"bardin_engineer_stacking_damage_reduction",
			"bardin_engineer_melee_power_ranged_power",
			"bardin_engineer_piston_powered",
		},
		{
			"bardin_engineer_armor_piercing_ability",
			"bardin_engineer_reduced_ability_fire_slowdown",	

			"bardin_engineer_increased_ability_bar"
		},
	},
}

local talents = {
	
	
	{
		name = "bardin_engineer_vanguard",
		description = "vanguard_desc",
		description_values = {
		},
		icon = "bardin_engineer_vanguard",
		buffs = {
			"bardin_engineer_vanguard"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_reaper",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "bardin_engineer_reaper",
		buffs = {
			"bardin_engineer_reaper"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_engineer_heal_share",
		buffs = {
			"bardin_engineer_heal_share"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_engineer_thp_tank",
		display_name =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_tank", "adventure").buffs[1].description_values,
		icon = "bardin_engineer_vanguard",
		buffs = {"thp_tank"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "bardin_engineer_reaper",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "bardin_engineer_heal_share",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "bardin_engineer_improved_explosives",
		description = "bardin_engineer_improved_explosives_desc_2", 

		description_values = {
			{ value = buff_tweak_data.bardin_engineer_2_1_cooldown.duration },
		},
		icon = "bardin_engineer_fast_ability_charge",
		buffs = {
			"bardin_engineer_2_1",
			"bardin_engineer_2_1_cooldown",
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "bardin_engineer_ranged_pierce",
		description = "bardin_engineer_ranged_pierce_desc_2",
		description_values = {
			{value = buff_tweak_data.bardin_engineer_ranged_pierce.bonus}
		},
		icon = "bardin_engineer_ranged_pierce",
		buffs = {
			"bardin_engineer_ranged_pierce",
		},
		num_ranks = 1,
	},
	{
		name = "bardin_engineer_melee_power_ranged_power",
		description = "bardin_engineer_melee_power_ranged_power_desc",
		description_values = {
			{ value = buff_tweak_data.bardin_engineer_melee_power_free_shot_stat.multiplier, value_type = "percent" },
			{value = buff_tweak_data.bardin_engineer_melee_power_free_shot_counter.max_stacks},
			{ value = buff_tweak_data.bardin_engineer_melee_power_range_power_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bardin_engineer_melee_power_range_power_buff.duration},
		},
		icon = "bardin_engineer_melee_power_free_shot",
		client_buffs = {
			"bardin_engineer_melee_power_ranged_power",
		},
		server_buffs = {
			"bardin_engineer_melee_power_free_shot_stat",
		},
		num_ranks = 1,
	},

	
	{
		name = "bardin_engineer_tank_unbalance",
		description = "tank_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].bonus, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance_buff", "adventure").buffs[1].duration },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("tank_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_engineer_tank_unbalance",
		buffs = {
			"tank_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "bardin_engineer_linesman_unbalance",
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "bardin_engineer_power_level_unbalance",
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "bardin_engineer_power_on_max_pump",
		description = "bardin_engineer_power_on_max_pump_desc_b",
		description_values = {
			{ value = buff_tweak_data.bardin_engineer_power_on_max_pump.stacks_for_buff },
			{ value = buff_tweak_data.bardin_engineer_power_on_max_pump_buff.multiplier, value_type = "percent" },
		},
		buffs = {
			"bardin_engineer_4th_row_cleanup",
		},
		icon = "bardin_engineer_party_ability_charge",
		num_ranks = 1,
	},
	{
		name = "bardin_engineer_overclock",
		description = "bardin_engineer_overclock_desc",
		description_values = {
			{ value = CareerConstants.dr_engineer.talent_4_2_cooldown, value_type = "percent" },
			{ value = CareerConstants.dr_engineer.talent_4_2_crit, value_type = "percent" },
			{ value = CareerConstants.dr_engineer.talent_4_2_damage_taken, value_type = "percent" },
		},
		icon = "bardin_engineer_4_2",
		buffs = {
			"bardin_engineer_4th_row_cleanup",
		},
		num_ranks = 1,
	},
	{
		name = "bardin_engineer_pump_buff_long",
		description = "bardin_engineer_pump_buff_long_desc_b",
		description_values = {
			{ value = buff_tweak_data.bardin_engineer_pump_buff_power.multiplier, value_type = "percent"},
		},
		icon = "bardin_engineer_passive_ability_charge",
		buffs = {
			"bardin_engineer_4th_row_cleanup",
		},
		num_ranks = 1,
	},
	
	{
		name = "bardin_engineer_stacking_damage_reduction",
		description = "bardin_engineer_stacking_damage_reduction_desc",
		description_values = {
			{value = buff_tweak_data.bardin_engineer_stacking_damage_reduction.update_frequency },
			{value = buff_tweak_data.bardin_engineer_stacking_damage_reduction_buff.max_stacks },
			{value = buff_tweak_data.bardin_engineer_stacking_damage_reduction_buff.multiplier, value_type = "percent"  },
		},
		icon = "bardin_engineer_stacking_damage_reduction",
		buffs = {
			"bardin_engineer_stacking_damage_reduction",
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "bardin_engineer_upgraded_grenades",
		description = "bardin_engineer_upgraded_grenades_desc_b",
		description_values = {
			{value = CareerConstants.dr_engineer.num_starting_bombs},
		},
		icon = "bardin_engineer_upgraded_grenades",
		buffs = {
			"bardin_engineer_5_2",
		},
		num_ranks = 1,
		buffer = "both",
		mechanism_overrides = {
			versus = {
				description_values = {
					{value = 1},
				},
			},
		},
	},
	{
		name = "bardin_engineer_piston_powered",
		description = "bardin_engineer_piston_powered_desc_b",

		description_values = {
			{value = buff_tweak_data.bardin_engineer_piston_powered_delay.duration },
		},
		icon = "bardin_engineer_no_overheat_explosion",
		buffs = {
			"bardin_engineer_piston_powered",
		},
		num_ranks = 1,
		buffer = "both",
	},
	
	{
		name = "bardin_engineer_armor_piercing_ability",
		description = "bardin_engineer_armor_piercing_ability_desc",
		description_values = {
		},
		icon = "bardin_engineer_armor_piercing_ability",
		buffs = {
		},
		num_ranks = 1,
		talent_career_weapon_index = 2,
	},
	
	{
		name = "bardin_engineer_reduced_ability_fire_slowdown",
		description = "bardin_engineer_reduced_ability_fire_slowdown_desc_2",
		
		description_values = {
			
			{value = CareerConstants.dr_engineer.talent_6_2_starting_rps, value_type = "percent"},
		},
		icon = "bardin_engineer_reduced_ability_fire_slowdown",
		buffs = {
		},
		num_ranks = 1,
		talent_career_weapon_index = 1,

		mechanism_overrides = {
			versus = {
				description_values = {
					{value = CareerConstants.dr_engineer.talent_6_2_starting_rps_vs, value_type = "percent"},
				},
			}
		}
	},
	














	{
		name = "bardin_engineer_increased_ability_bar",
		description = "bardin_engineer_increased_ability_bar_desc",
		description_values = {
			{value = buff_tweak_data.bardin_engineer_increased_ability_bar.multiplier, value_type = "percent"  },
			{value = buff_tweak_data.bardin_engineer_increased_ability_bar_buff.duration},
		},
		icon = "bardin_engineer_increased_ability_bar",
		buffs = {
			"bardin_engineer_increased_ability_bar",
		},
		num_ranks = 1,
	},

}

local hero_name = "dwarf_ranger"
table.merge(TalentBuffTemplates[hero_name], talent_buff_templates)
table.append(TalentTrees[hero_name], talent_trees)
table.append(Talents[hero_name], talents)

WeaveLoadoutSettings = WeaveLoadoutSettings or {}
WeaveLoadoutSettings.dr_engineer = {
	talent_tree = talent_trees[1],
	properties = {},
	traits = {},
}

BuffUtils.copy_talent_buff_names(talent_buff_templates)
BuffUtils.apply_buff_tweak_data( talent_buff_templates, buff_tweak_data )