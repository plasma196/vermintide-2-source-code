local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")
require "scripts/entity_system/systems/buff/buff_sync_type"
require "scripts/settings/profiles/career_constants"

SHOVEL_BUFF_TWEAK_DATA = {
	
	sienna_necromancer_passive_balefire = {
		multiplier = 0.2,
	},
	sienna_necromancer_perk_dot_duration = {
		multiplier = CareerConstants.bw_necromancer.passive_dot_duration,
	},
	sienna_necromancer_ability_cooldown_on_hit = {
		bonus = 0.25,
	},
	sienna_necromancer_ability_cooldown_on_damage_taken = {
		bonus = 0.25,
	},
	
	
	sienna_necromancer_2_1 = {
		skeleton_count = 4,
	},
	sienna_necromancer_2_1_attack_speed = {
		multiplier = 0.12,
	},
	sienna_necromancer_2_2_buff = {
		max_stacks = 5,
		multiplier = 0.05,
		duration = 6,
	},
	sienna_necromancer_2_3 = {
		multiplier = 0.25
	},
	
	
	sienna_necromancer_4_2_soul_rip_stack = {
		max_stacks = 8,
	},
	sienna_necromancer_4_3_withering_touch = {
		duration = 15,
	},
	
	sienna_necromancer_5_1_reduced_overcharge = {
		multiplier = 0.15,
	},
	sienna_necromancer_5_1_buff = {
		multiplier = 0.3,
		duration = 6,
	},
	sienna_necromancer_5_2_counter = {
		max_stacks = 3,
	},
	sienna_necromancer_5_2_buff = {
		multiplier = -0.8,
	},
	sienna_necromancer_5_3 = {
		overcharge_threshold = 0.12,
	},
	
	sienna_necromancer_6_1 = {
		num_skeletons = 5,
		breed_to_spawn = "pet_skeleton",
		controlled_unit_template = "necromancer_pet",
	},
	sienna_necromancer_cursed_area = {
		duration = 10,
	},
	sienna_necromancer_command_item_sacrifice = {
		multiplier = 0.7,
	},
	sienna_necromancer_command_item_attack = {
		duration = 8,
		multiplier = 0.6,
	},
	sienna_necromancer_command_item_defend = {
		multiplier = 0.8,
	},
}

local talent_buff_templates = {
	
	
	sienna_necromancer_passive_balefire =  {
		buffs = {
			{
				name = "sienna_necromancer_passive_balefire",
				stat_buff = "increased_damage_to_balefire",
				
			}
		}
	},
	sienna_necromancer_perk_dot_duration = {
		buffs = {
			{
				name = "sienna_necromancer_perk_dot_duration",
				stat_buff = "increased_balefire_dot_duration",
			}
		}
	},
	sienna_necromancer_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	sienna_necromancer_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	
	
	sienna_necromancer_1_1 = {
		buffs = {
			{
				event = "on_player_damage_dealt",
				buff_func = "heal_damage_targets_on_melee",
				bonus = 0.25,
				multiplier = -0.05,
				max_targets = 5,
				perks = { buff_perks.linesman_healing },
			},
		}
	},
	
	sienna_necromancer_1_2 = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "heal_percentage_of_enemy_hp_on_melee_kill",
				multiplier = 0.45,
				heal_cap = 0.25,
				perks = { buff_perks.smiter_healing },
			},
		}
	},
	
	sienna_necromancer_1_3 = {
		buffs = {
			{
				event = "on_healed_consumeable",
				buff_func = "heal_other_players_percent_at_range",
				multiplier = 0.2,
				range = 10,
			},
		}
	},
	
	
	sienna_necromancer_2_1 = {
		buffs = {
			{
				event = "on_controlled_unit_added",
				buff_func = "thank_you_skeletal_add",
				buff_to_add = "sienna_necromancer_2_1_attack_speed",
				
			},
		}
	},
	sienna_necromancer_2_1_removed_tracker = {
		buffs = {
			{
				event = "on_controlled_unit_removed",
				buff_func = "thank_you_skeletal_remove",
				buff_to_remove = "sienna_necromancer_2_1_attack_speed",
				skeleton_count = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_1.skeleton_count,
			}
		}
	},
	sienna_necromancer_2_1_attack_speed = {
		buffs = {
			{
				icon = "sienna_necromancer_2_1",
				stat_buff = "attack_speed",
				max_stacks = 1,
				
			}
		},
	},

	
	sienna_necromancer_2_2 = {
		buffs = {
			{
				event = "on_spell_used",
				buff_func = "add_buff_local",
				buff_to_add = "sienna_necromancer_2_2_buff",
			},
		}
	},
	sienna_necromancer_2_2_buff = {
		buffs = {
			{
				icon = "sienna_necromancer_2_2",
				stat_buff = "power_level_ranged",
				refresh_durations = true,
				
				
				
			},
		},
	},
	
	sienna_necromancer_2_3 = {
		buffs = {
			{
				stat_buff = "power_level_critical_strike",
				perks = { buff_perks.crit_unlimited_cleave },
				
			}
		}
	},
	
	
	
	sienna_necromancer_4_1_cursed_blood = {
		buffs = {
			{
				event = "on_damage_dealt",
				buff_func = "necromancer_crit_burst",
				
				radius = 3.5,
				propagation_multiplier = 0.25,
			},
		},
	},
	
	sienna_necromancer_4_2_soul_rip = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "spawn_ripped_soul",
				
				orb_settings = {
					orb_name = "necromancer_ripped_soul"
				},
				remove_buff_func = "necromancer_remove_orb_buffs",
			}
		}
	},
	sienna_necromancer_4_2_soul_rip_stack = {
		buffs = {
			{
				icon = "sienna_necromancer_4_2",
				is_cooldown = true,
				
				on_max_stacks_func = "add_remove_buffs",
				max_stack_data = {
					buffs_to_add = {"sienna_necromancer_4_2_execute"},
				},
				reset_on_max_stacks = true,
			}
		}
	},
	sienna_necromancer_4_2_soul_rip_handler = {
		buffs = {
			{
				max_stacks = 1,
				event = "on_critical_action",
				buff_func = "remove_ref_buff_stack_woods",
				buff_to_remove = "sienna_necromancer_4_2_execute",
			},
		}
	},
	sienna_necromancer_4_2_execute = {
		buffs = {
			{
				icon = "sienna_necromancer_4_2",
				perks = { buff_perks.guaranteed_crit },
				max_stacks = math.huge,
				priority_buff = true,
			}
		}
	},
	
	sienna_necromancer_4_3_withering_touch = {
		buffs = {
			{
				icon = "sienna_necromancer_4_3",
				event = "on_hit",
				buff_func = "apply_dot_on_hit",
				dot_template_name = "sienna_necromancer_4_3_dot",
				max_stacks = 1,
				refresh_durations = true,
				
			}
		}
	},
	sienna_necromancer_4_3_dot = {
		buffs = {
			{
				max_stacks = 3,
				name = "sienna_necromancer_4_3_dot",
				duration = 4,
				apply_buff_func = "start_dot_damage",
				update_func = "apply_dot_damage",
				time_between_dot_damages = 0.9,
                update_start_delay = 0.9,
				damage_profile = "sienna_necromancer_4_3_dot_damage",
				damage_type = "burninating",
				perks = { buff_perks.burning_balefire },
			},
		}
	},
	
	
	sienna_necromancer_5_1_reduced_overcharge = {
		buffs = {
			{
				event = "on_kill",
				buff_func = "sienna_necromancer_5_1_on_kill",
				
			},
		}
	},
	sienna_necromancer_5_1_buff = {
		buffs = {
			{
				icon = "sienna_necromancer_5_1",
				stat_buff = "cooldown_regen",
				refresh_durations = true,
				max_stacks = 1,
			},
		},
	},

	
	sienna_necromancer_5_1_cdr = {
		buffs = {
			{
				stat_buff = "cooldown_regen",
				multiplier = 0.3,
			}
		}
	},
	sienna_necromancer_5_1_reduce_hp = {
		buffs = {
			{
				stat_buff = "max_health",
				multiplier = -0.3,
			}
		}
	},

	sienna_necromancer_5_2 = {
		buffs = {
			{
				event = "on_ability_activated",
				buff_func = "cursed_vigor_proc",
				buffs_to_add = table.fill({}, SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_5_2_counter.max_stacks, "sienna_necromancer_5_2_counter"),
			},
		}
	},
	sienna_necromancer_5_2_counter = {
		buffs = {
			{
				icon = "sienna_necromancer_5_2",
				

				
				on_last_stack_removed = "remove_buff_synced",
				synced_buff_to_remove = "sienna_necromancer_5_2_buff",

				on_stack_buff_first_add = "add_buff_synced",
				synced_buff_to_add = "sienna_necromancer_5_2_buff",
				sync_type = BuffSyncType.ClientAndServer,
			}
		},
	},
	sienna_necromancer_5_2_counter_remover = {
		buffs = {
			{
				
				event = "on_damage_taken",
				buff_func = "remove_buff_stack",
				remove_buff_stack_data = {
					{
						buff_to_remove = "sienna_necromancer_5_2_counter",
						num_stacks = 1,
					}
				},
			}
		},
	},
	sienna_necromancer_5_2_buff = {
		buffs = {
			{
				stat_buff = "damage_taken",
				
			},
		},
	},
	
	sienna_necromancer_5_3 = {
		buffs = {
			{
				
				event = "on_overcharge_lost",
				buff_func = "trapped_souls_overcharge_lost",
				apply_buff_func = "necromancer_5_3_setup",
				
			}
		}
	},


	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	sienna_necromancer_6_1 = { 
		buffs = {
			{
				
			},
		}
	},

	
	
	
	
	
	
	
	
	
	sienna_necromancer_6_2_pet_buff = {
		buffs = {
			{
				event = "on_damage_dealt",
				buff_func = "apply_dot_on_hit",
				dot_template_name = "sienna_necromancer_4_3_dot",
			},
		}
	},

	sienna_necromancer_cursed_area = {
		buffs = {
			{
				icon = "sienna_necromancer_6_3",
				name = "sienna_necromancer_cursed_area",
				
				
				max_stacks = 1,
				buff_self = true,
				buff_area = true,
				refresh_buff_area_position = true,
				refresh_durations = false,
				area_unit_name = "units/hub_elements/empty",
				area_radius = 8,
				buff_area_buff = "sienna_necromancer_empowered_overcharge",
			},
		}
	},
	sienna_necromancer_cursed_area_buff = {
		
		buffs = {
			{
				icon = "sienna_necromancer_6_3",
				
				apply_buff_func = "necromancer_cursed_area_buff",
				remove_buff_func = "necromancer_cursed_area_buff_remove",
				max_stacks = 1,
			},
		}
	},
	
	sienna_necromancer_6_3_available_charge = {
		buffs = {
			{
				
			}
		}
	},
	sienna_necromancer_6_3_cooldown_charge = {
		buffs = {
			{
				icon = "sienna_necromancer_6_3",
				duration = 2,
				is_cooldown = true,
				duration_end_func = "add_buff_local",
				buff_to_add = "sienna_necromancer_6_3_available_charge",
			}
		}
	},
}

local talent_trees = {
	{

		{ "sienna_necromancer_thp_linesman", "sienna_necromancer_thp_smiter", "sienna_necromancer_thp_ninjafencer"},	
		{ "sienna_necromancer_2_1", "sienna_necromancer_2_2", "sienna_necromancer_2_3"},
		{ "sienna_necromancer_3_1", "sienna_necromancer_3_2", "sienna_necromancer_3_3"},
		{ "sienna_necromancer_4_1", "sienna_necromancer_4_2", "sienna_necromancer_4_3"},
		{ "sienna_necromancer_5_1", "sienna_necromancer_5_2", "sienna_necromancer_5_3"},
		{ "sienna_necromancer_6_1", "sienna_necromancer_6_2", "sienna_necromancer_6_3"},
	},
}

local talents = {
	
	{
		name = "sienna_necromancer_1_1",
		description = "reaper_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("reaper", "adventure").buffs[1].max_targets },
		},
		icon = "sienna_necromancer_1_1",
		buffs = {
			"sienna_necromancer_1_1",
		},
		buffer = "server",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_1_2",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_necromancer_1_2",
		buffs = {
			"sienna_necromancer_1_2",
		},
		buffer = "server",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_1_3",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_necromancer_1_3",
		buffs = {
			"sienna_necromancer_1_3",
		},
		buffer = "server",
		num_ranks = 1,
	},

	
	{
		name = "sienna_necromancer_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "sienna_necromancer_1_1",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_necromancer_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "sienna_necromancer_1_2",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_necromancer_thp_ninjafencer",
		display_name =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description_values,
		icon = "sienna_necromancer_1_3",
		buffs = {"thp_ninjafencer"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "sienna_necromancer_2_1",
		description = "sienna_necromancer_2_1_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_1_attack_speed.multiplier, value_type = "percent" },
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_1.skeleton_count },
		},
		icon = "sienna_necromancer_2_1",
		buffs = {
			"sienna_necromancer_2_1",
			"sienna_necromancer_2_1_removed_tracker",
		},
		buffer = "client",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_2_2",
		description = "sienna_necromancer_2_2_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_2_buff.multiplier, value_type = "percent" },
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_2_buff.duration },
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_2_buff.max_stacks },
		},
		icon = "sienna_necromancer_2_2",
		buffs = {
			"sienna_necromancer_2_2"
		},
		num_ranks = 1,
		buffer = "client",
	},
	{
		name = "sienna_necromancer_2_3",
		description = "sienna_necromancer_2_3_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_2_3.multiplier, value_type = "percent" },
		},
		icon = "sienna_necromancer_2_3",
		buffs = {
			"sienna_necromancer_2_3"
		},
		buffer = "both",
		num_ranks = 1,
	},
	
	{
		name = "sienna_necromancer_3_1",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_necromancer_3_2",
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_necromancer_3_2",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "sienna_necromancer_3_1",
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "sienna_necromancer_3_3",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "sienna_necromancer_3_3",
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	{
		name = "sienna_necromancer_4_1",
		description = "sienna_necromancer_4_1_desc",
		description_values = {
		},
		icon = "sienna_necromancer_4_1",
		buffs = {
			"sienna_necromancer_4_1_cursed_blood",
		},
		buffer = "server",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_4_2",
		description = "sienna_necromancer_4_2_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_4_2_soul_rip_stack.max_stacks },
		},
		icon = "sienna_necromancer_4_2",
		buffs = {
			"sienna_necromancer_4_2_soul_rip",
			"sienna_necromancer_4_2_soul_rip_handler",
		},
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_4_3",
		description = "sienna_necromancer_4_3_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_4_3_withering_touch.duration },
		},
		icon = "sienna_necromancer_4_3",
		buffs = {
		},
		buffer = "client",
		num_ranks = 1,
	},
	
	{
		name = "sienna_necromancer_5_1",
		description = "sienna_necromancer_5_1_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_5_1_reduced_overcharge.multiplier, value_type = "percent" },
			{ value = 6 },
		},
		icon = "sienna_necromancer_5_1",
		buffs = {
			"sienna_necromancer_5_1_reduced_overcharge",
			
			
		},
		buffer = "both",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_5_2",
		description = "sienna_necromancer_5_2_desc",
		description_values = {
			{ value = -SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_5_2_buff.multiplier, value_type = "percent" },
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_5_2_counter.max_stacks },
		},
		icon = "sienna_necromancer_5_2",
		buffs = {
			"sienna_necromancer_5_2",
			"sienna_necromancer_5_2_counter_remover",
		},
		buffer = "client",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_5_3",
		description = "sienna_necromancer_5_3_desc",
		description_values = {
			{ value = SHOVEL_BUFF_TWEAK_DATA.sienna_necromancer_5_3.overcharge_threshold, value_type = "percent" },
			{ value = 2 },
		},
		icon = "sienna_necromancer_5_3",
		buffs = {
			"sienna_necromancer_5_3",
		},
		buffer = "client",
		num_ranks = 1,
		requires_packages = {
			trapped_soul_skull = {
				"units/beings/player/bright_wizard_necromancer/talents/trapped_soul_skull",
			},
		},
	},
	
	{
		name = "sienna_necromancer_6_1",
		description = "sienna_necromancer_6_1_desc_b",
		description_values = {
			{ value = 6 },
			{ value = 20 },
		},
		icon = "sienna_necromancer_6_1",
		buffs = {
			"sienna_necromancer_6_1",
		},
		buffer = "both",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_6_2",
		description = "sienna_necromancer_6_2_desc",
		description_values = {
		},
		icon = "sienna_necromancer_6_2",
		buffs = {
		},
		buffer = "both",
		num_ranks = 1,
	},
	{
		name = "sienna_necromancer_6_3",
		description = "sienna_necromancer_6_3_desc",
		description_values = {
			{value = CareerConstants.bw_necromancer.armored_pet_health_additional_modifier-1, value_type = "percent" }
		},
		icon = "sienna_necromancer_6_3",
		buffs = {
		},
		buffer = "client",
		num_ranks = 1,
	},
}

local hero_name = "bright_wizard"
table.merge(TalentBuffTemplates[hero_name], talent_buff_templates)
table.append(TalentTrees[hero_name], talent_trees)
table.append(Talents[hero_name], talents)

WeaveLoadoutSettings = WeaveLoadoutSettings or {}
WeaveLoadoutSettings.bw_necromancer = {
	talent_tree = talent_trees[1],
	properties = {},
	traits = {},
}

for name, data in pairs( talent_buff_templates ) do
	local buffs = data.buffs
	
	fassert( #buffs == 1, "talent buff has more than one sub buff, add multiple buffs from the talent instead" )
	
	local buff = buffs[ 1 ]
	
	buff.name = name
end

BuffUtils.apply_buff_tweak_data( talent_buff_templates, SHOVEL_BUFF_TWEAK_DATA )