local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local buff_tweak_data = {
	
	thorn_sister_ability_cooldown_on_hit = {
		bonus = 0.3,
	},
	thorn_sister_ability_cooldown_on_damage_taken = {
		bonus = 0.4,
	},
	kerillian_thorn_sister_ability_on_elite_buff = {
		max_stacks = 20,
		amount_to_restore = 0.05,
	},
	kerillian_thorn_sister_passive_healing_received_aura_buff = {
		multiplier = 0.25,
	},
	kerillian_thorn_sister_passive_temp_health_funnel_aura_buff = {
		multiplier = 1, 
	},
	
	kerillian_power_on_health_gain_buff = {
		multiplier = 0.05,
		max_stacks = 3,
		duration = 8,
	},
	kerillian_crit_on_career_buff = {
		max_stacks = 3,
		duration = 10,
		bonus = 0.1,
	},
	kerillian_speed_on_career_buff ={
		multiplier = 1.1,
		duration = 10,
		max_stacks = 3,
	},
	kerillian_thorn_sister_attack_speed_on_full = {
		health_threshold = 0.9,
	},
	kerillian_thorn_sister_attack_speed_on_full_buff = {
		multiplier = 0.15,
	},
	
	
	
	kerillian_double_passive = {
		visualizer_max_stacks = 2,
	},
	kerillian_improved_surge = {
		max_stacks = 20,
		amount_to_restore_improved = 0.065,
		visualizer_percent = 0.3,
	},
	kerillian_thorn_sister_passive_team_buff = {
		power_multiplier_visualizer = 0.15,
		crit_multiplier_visualizer = 0.05,
		duration_visualizer = 10,
	},
	kerillian_thorn_sister_passive_set_back = { 
		reduction_amount_vizualiser = 0.5,
		set_back = 2,
	},
	
	kerillian_thorn_sister_crit_on_any_ability = {
		amount_to_add = 2,
	},
	kerillian_thorn_sister_double_poison = 
	{
		max_stacks = 2,
	},
	kerillian_thorn_sister_drain_poison_phasing_buff = { 
		visualizer_num_targets = 5,
		visualizer_movementspeed = 0.2,
		visualizer_duration = 5,
	},
	kerillian_thorn_sister_big_push_buff = {
		bonus = 10,
		duration = 0.2,
	},
	kerillian_thorn_sister_big_push_buff_2 = {
		multiplier = 1,
		duration = 0.2,
	},
	
	kerillian_thorn_sister_tanky_wall = {
		visualizer_extra_duration = 10,
	},
	kerillian_thorn_sister_debuff_wall_buff = {
		multiplier = 0.2,
		duration = 10,
		radius = 3,
	},
}

local talent_buff_templates = {
	
	thorn_sister_ability_cooldown_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "reduce_activated_ability_cooldown",
			}
		}
	},
	thorn_sister_ability_cooldown_on_damage_taken = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "reduce_activated_ability_cooldown_on_damage_taken",
			}
		}
	},
	kerillian_thorn_sister_passive_healing_received_aura = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "kerillian_thorn_sister_passive_healing_received_aura_buff",
				perks = { buff_perks.overcharge_no_slow },
				range = 100,
			},
		}
	},
	kerillian_thorn_sister_passive_healing_received_aura_buff = {
		buffs = {
			{
				stat_buff = "healing_received",
				max_stacks = 1,
			},
		}
	},
	kerillian_thorn_sister_passive_temp_health_funnel_aura = {
		buffs = {
			{
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "kerillian_thorn_sister_passive_temp_health_funnel_aura_buff",
				range = 100,
			},
		}
	},
	kerillian_thorn_sister_passive_temp_health_funnel_aura_buff = {
		buffs = {
			{
				name = "kerillian_thorn_sister_passive_temp_health_funnel",
				event = "on_healed",
				buff_func = "thorn_sister_transfer_temp_health_at_full",
				authority = "server",
				max_stacks = 1,
			},
		}
	},
	kerillian_thorn_sister_damage_vs_wounded_enemies = {
		buffs = {
			{
				perks = { buff_perks.missing_health_damage },
			},
		}
	},
	kerillian_thorn_sister_health_on_ability = {
		buffs = {
			{
				event = "on_ability_cooldown_started",
				buff_func = "kerillian_thorn_sister_health_conversion",
				amount_to_convert = 0.1,
			},
		}
	},
	kerillian_thorn_sister_free_ability_stack = { 
		buffs = {
			{
				name = "kerillian_thorn_sister_free_ability_stack",
				icon = "kerillian_thornsister_passive",
				priority_buff = true,
				max_stacks = 99,
			},
		},
	},
	kerillian_thorn_sister_free_ability_cooldown = { 
		buffs = {
			{
				name = "kerillian_thorn_sister_free_ability_cooldown",
				icon = "kerillian_thornsister_passive",
				is_cooldown = true,
				max_stacks = 1,
				duration = 40, 
			},
		},
	},
	kerillian_thorn_sister_poison_on_hit = {
		buffs = {
			{
				event = "on_hit",
				buff_func = "thorn_sister_add_melee_poison",
				poison = "thorn_sister_passive_poison",
				improved_poison = "thorn_sister_passive_poison_improved",
				proc_weight = 5,
			},
		}
	},
	
	
	kerillian_thorn_sister_attack_speed_on_full = {
		buffs = {
			{
				buff_to_add = "kerillian_thorn_sister_attack_speed_on_full_buff",
				update_func = "update_server_buff_on_health_percent",
				update_frequency = 0.2,
				remove_buff_func = "remove_server_buff_on_health_percent",
			},
		}
	},
	kerillian_thorn_sister_attack_speed_on_full_buff = {
		buffs = {
			{
				icon = "kerillian_thornsister_attack_speed_on_full",
				stat_buff = "attack_speed",
				max_stacks = 1,
			},
		}
	},
	kerillian_thorn_sister_big_bleed = {
		buffs = {
			{
				event = "on_melee_hit",
				buff_func = "thorn_sister_add_bleed_on_hit",
				bleed = "thorn_sister_big_bleed",
				proc_weight = 10,
			},
		}
	},
	kerillian_thorn_sister_crit_on_any_ability = {
		buffs = {
			{
				max_stacks = 1,
				event = "on_ability_activated",
				buff_func = "add_buff_reff_buff_stack",
				buff_to_add = "kerillian_thorn_sister_crit_on_any_ability_buff",
				reference_buff = "kerillian_thorn_sister_crit_on_any_ability_handler",
			},
		}
	},
	kerillian_thorn_sister_crit_on_any_ability_handler = {
		buffs = {
			{
				max_stacks = 1,
				event = "on_critical_action",
				buff_func = "remove_ref_buff_stack_woods",
				buff_to_remove = "kerillian_thorn_sister_crit_on_any_ability_buff",
			},
		}
	},
	kerillian_thorn_sister_crit_on_any_ability_buff = {
		buffs = {
			{
				icon = "kerillian_thornsister_crit_on_any_ability", 
				perks = { buff_perks.guaranteed_crit },
				max_stacks = math.huge,
			},
		}
	},
	
	
	kerillian_thorn_sister_passive_set_back = {
		buffs = {
			{
				event = "on_damage_taken",
				buff_func = "kerillian_thorn_sister_set_back",
				amount = -2,
			},
		}
	},
	kerillian_thorn_sister_passive_set_back_cooldown = {
		buffs = {
			{
				duration = 0.8,
			},
		}
	},
	kerillian_thorn_sister_passive_team_buff = {
		buffs = {
			{
				event = "on_extra_ability_consumed",
				buff_func = "add_buff", 
				buff_to_add = "kerillian_thorn_sister_team_buff_aura",
			},
		}
	},
	kerillian_thorn_sister_team_buff_aura = {
		buffs = {
			{
				icon = "kerillian_thornsister_avatar",
				update_func = "activate_buff_on_distance",
				remove_buff_func = "remove_aura_buff",
				buff_to_add = "kerillian_thorn_passive_team_buff",
				range = 20,
				duration = 10,
				max_stacks = 1,
			},
		}
	},

	
	kerillian_thorn_sister_drain_poison_phasing_tracker = { 
		buffs = {
			{
			},
		}
	},
	kerillian_thorn_sister_crit_aoe_poison = {
		buffs = {
			{
				event = "on_critical_hit",
				buff_func = "kerillian_thorn_sister_crit_aoe_poison_func",
			},
		}
	},
	kerillian_thorn_sister_big_push = {
		buffs = {
			{
				event = "on_start_action",
				buff_func = "thorn_sister_big_push",
				buff_to_add = "kerillian_thorn_sister_big_push_buff",
				buff_to_add_2 = "kerillian_thorn_sister_big_push_buff_2",
			},
		}
	},
	kerillian_thorn_sister_big_push_buff = {
		activation_sound = "career_ability_kerilian_push",
		buffs = {
			{
				buff_func = "thorn_sister_big_push",
				stat_buff = "push_range",
			},
		}
	},
	kerillian_thorn_sister_big_push_buff_2 = {
		buffs = {
			{
				buff_func = "thorn_sister_big_push",
				stat_buff = "push_power",
			},
		}
	},
	
	kerillian_thorn_sister_debuff_wall_buff = {
		buffs = {
			{
				name = "kerillian_thorn_sister_debuff_wall_buff",
				stat_buff = "damage_taken",
				multiplier = buff_tweak_data.kerillian_thorn_sister_debuff_wall_buff.multiplier,
				duration = buff_tweak_data.kerillian_thorn_sister_debuff_wall_buff.duration,
				refresh_durations = true,
				max_stacks = 1,
				apply_buff_func = "start_dot_damage",
				time_between_dot_damages = 1,
                update_start_delay = 1,
			}
		}
	},
}

local talent_trees = {
	{

		{ "kerillian_thorn_sister_thp_ninjafencer", "kerillian_thorn_sister_thp_smiter", "kerillian_thorn_sister_thp_linesman"},	
		{ "kerillian_thorn_sister_attack_speed_on_full", "kerillian_thorn_sister_crit_big_bleed", "kerillian_thorn_sister_crit_on_cast" },
		{ "kerillian_thorn_sister_smiter_unbalance", "kerillian_thorn_sister_linesman_unbalance", "kerillian_thorn_sister_power_level_unbalance"},
		{ "kerillian_double_passive", "kerillian_thorn_sister_faster_passive", "kerillian_thorn_sister_passive_team_buff"},
		{ "kerillian_thorn_sister_double_poison", "kerillian_thorn_sister_crit_aoe_poison", "kerillian_thorn_sister_big_push"},
		{ "kerillian_thorn_sister_tanky_wall", "kerillian_thorn_sister_wall_push", "kerillian_thorn_sister_debuff_wall"},
	},
}

local talents = {
	
	{
		name = "kerillian_thorn_sister_regrowth",
		description = "regrowth_desc_4",
		description_values = {
			
			{ value = tostring(BuffUtils.get_buff_template("regrowth", "adventure").buffs[1].bonus/4) },
			{ value = tostring(BuffUtils.get_buff_template("regrowth", "adventure").buffs[1].bonus) },
			{ value = tostring(BuffUtils.get_buff_template("regrowth", "adventure").buffs[1].bonus*2) },
		},
		icon = "kerillian_thornsister_regrowth",
		buffs = {
			"kerillian_waywatcher_regrowth"
		},
		num_ranks = 1,
		buffer = "both",
	},
	{
		name = "kerillian_thorn_sister_bloodlust",
		description = "bloodlust_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("bloodlust", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_bloodlust",
		buffs = {
			"kerillian_shade_bloodlust"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_heal_share",
		description = "conqueror_desc_3",
		description_values = {
			{ value = BuffUtils.get_buff_template("conqueror", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_heal_share",
		buffs = {
			"kerillian_maidenguard_conqueror"
		},
		num_ranks = 1,
		buffer = "server",
	},

	
	{
		name = "kerillian_thorn_sister_thp_ninjafencer",
		display_name =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_ninjafencer", "adventure").buffs[1].description_values,
		icon = "kerillian_thornsister_regrowth",
		buffs = {"thp_ninjafencer"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_thp_smiter",
		display_name =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_smiter", "adventure").buffs[1].description_values,
		icon = "kerillian_thornsister_bloodlust",
		buffs = {"thp_smiter"},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_thp_linesman",
		display_name =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].display_name,
		description =			BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description,
		description_values =	BuffUtils.get_buff_template("thp_linesman", "adventure").buffs[1].description_values,
		icon = "kerillian_thornsister_heal_share",
		buffs = {"thp_linesman"},
		num_ranks = 1,
		buffer = "server",
	},
	

	
	{
		name = "kerillian_thorn_sister_attack_speed_on_full",
		description = "kerillian_thorn_sister_attack_speed_on_full_desc",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_attack_speed_on_full.health_threshold, value_type = "percent" },
			{ value = buff_tweak_data.kerillian_thorn_sister_attack_speed_on_full_buff.multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_attack_speed_on_full",
		buffs = {
			"kerillian_thorn_sister_attack_speed_on_full"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_crit_big_bleed",
		description = "kerillian_thorn_sister_crit_big_bleed_desc_2",
		description_values = {
		},
		icon = "kerillian_thornsister_crit_big_bleed",
		buffs = {
			"kerillian_thorn_sister_big_bleed",
		},
		num_ranks = 1,
	},
	{
		name = "kerillian_thorn_sister_crit_on_cast",
		description = "kerillian_thorn_sister_crit_on_cast_desc_2",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_crit_on_any_ability.amount_to_add, },
		},
		icon = "kerillian_thornsister_crit_on_any_ability",
		buffs = {
			"kerillian_thorn_sister_crit_on_any_ability",
			"kerillian_thorn_sister_crit_on_any_ability_handler",
		},
		num_ranks = 1,
	},
	
	{
		name = "kerillian_thorn_sister_smiter_unbalance",
		description = "smiter_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("smiter_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_smiter_unbalance",
		buffs = {
			"smiter_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_linesman_unbalance",
		description = "linesman_unbalance_desc",
		description_values = {

			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].display_multiplier, value_type = "percent" },
			{ value = BuffUtils.get_buff_template("linesman_unbalance", "adventure").buffs[1].max_display_multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_linesman_unbalance",
		buffs = {
			"linesman_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_power_level_unbalance",
		description = "power_level_unbalance_desc",
		description_values = {
			{ value = BuffUtils.get_buff_template("power_level_unbalance", "adventure").buffs[1].multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_power_level_unbalance",
		buffs = {
			"power_level_unbalance"
		},
		num_ranks = 1,
		buffer = "server",
	},
	
	{
		name = "kerillian_double_passive",
		description = "kerillian_double_passive_desc",
		description_values = {
			{ value = buff_tweak_data.kerillian_double_passive.visualizer_max_stacks },
		},
		icon = "kerillian_thornsister_double_passive",
		buffs = {
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_faster_passive",
		description = "kerillian_thorn_sister_faster_passive_desc",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_passive_set_back.reduction_amount_vizualiser, value_type = "percent" },
			{ value = buff_tweak_data.kerillian_thorn_sister_passive_set_back.set_back},
		},
		icon = "kerillian_thornsister_reduce_passive_on_elite",
		buffs = {
			
			"kerillian_thorn_sister_passive_set_back",
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_passive_team_buff",
		description = "kerillian_thorn_sister_passive_team_buff_desc",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_passive_team_buff.power_multiplier_visualizer, value_type = "percent" },
			{ value = buff_tweak_data.kerillian_thorn_sister_passive_team_buff.crit_multiplier_visualizer, value_type = "percent" },
			{ value = buff_tweak_data.kerillian_thorn_sister_passive_team_buff.duration_visualizer },
		},
		icon = "kerillian_thornsister_avatar",
		buffs = {
			"kerillian_thorn_sister_passive_team_buff",
		},
		num_ranks = 1,
	},
	
	{
		name = "kerillian_thorn_sister_crit_aoe_poison",
		description = "kerillian_thorn_sister_crit_aoe_poison_desc",
		description_values = {
		},
		icon = "kerillian_thornsister_veinburst_strike",
		buffs = {
			"kerillian_thorn_sister_crit_aoe_poison",
		},
		num_ranks = 1,
		buffer = "server",
	},
	{
		name = "kerillian_thorn_sister_big_push",
		description = "kerillian_thorn_sister_big_push_desc",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_big_push_buff_2.multiplier, value_type = "percent" },
		},
		icon = "kerillian_thornsister_big_push",
		buffs = {
			"kerillian_thorn_sister_big_push",
		},
		num_ranks = 1,
	},
	{
		name = "kerillian_thorn_sister_double_poison",
		description = "kerillian_thorn_sister_double_poison_desc",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_double_poison.max_stacks },
		},
		icon = "kerillian_thornsister_blackvenom",
		buffs = {
		},
		num_ranks = 1,
	},
	
	
	{
		name = "kerillian_thorn_sister_tanky_wall",
		description = "kerillian_thorn_sister_tanky_wall_desc_2",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_tanky_wall.visualizer_extra_duration },
		},
		icon = "kerillian_thornsister_healing_wall",
		buffs = {
		},
		num_ranks = 1,
		
	},
	
	{
		name = "kerillian_thorn_sister_wall_push",
		description = "kerillian_thorn_sister_wall_push_desc",
		description_values = {
		},
		icon = "kerillian_thornsister_explosive_wall",
		buffs = {
		},
		num_ranks = 1,
		requires_packages = {
			wall_units = {
				"units/beings/player/way_watcher_thornsister/abilities/ww_thornsister_thorn_wall_01",
				"units/beings/player/way_watcher_thornsister/abilities/ww_thornsister_thorn_wave_01",
			},
		},
	},
	{
		name = "kerillian_thorn_sister_debuff_wall",
		description = "kerillian_thorn_sister_debuff_wall_desc_2",
		description_values = {
			{ value = buff_tweak_data.kerillian_thorn_sister_debuff_wall_buff.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.kerillian_thorn_sister_debuff_wall_buff.duration },
		},
		icon = "kerillian_thornsister_debuff_wall",
		buffs = {
		},
		num_ranks = 1,
		requires_packages = {
			wall_units = {
				"units/beings/player/way_watcher_thornsister/abilities/ww_thornsister_thorn_wall_01_bleed",
			},
		},
	},
}

local hero_name = "wood_elf"
table.merge(TalentBuffTemplates[hero_name], talent_buff_templates)
table.append(TalentTrees[hero_name], talent_trees)
table.append(Talents[hero_name], talents)

WeaveLoadoutSettings = WeaveLoadoutSettings or {}
WeaveLoadoutSettings.we_thornsister = {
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

BuffUtils.apply_buff_tweak_data( talent_buff_templates, buff_tweak_data )