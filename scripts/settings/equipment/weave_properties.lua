
WeaveProperties = WeaveProperties or {}


local buff_tweak_data = {
	weave_properties_crit_chance = {
		variable_bonus_max = 0.05,
	},
	weave_properties_crit_boost = {
		variable_multiplier_max = 0.20,
	},
	weave_properties_attack_speed = {
		variable_multiplier_max = 0.05,
	},
	weave_properties_stamina = {
		variable_bonus_max = 2,
	},
	weave_properties_health = {
		variable_multiplier_max = 0.2,
	},
	weave_properties_ability_cooldown_reduction = {
		variable_multiplier_max = -0.1,
	},
	weave_properties_curse_resistance = {
		variable_multiplier_max = -0.33,
	},
	weave_properties_respawn_speed = {
		variable_multiplier_max = -0.3,
	},
	weave_properties_revive_speed = {
		variable_multiplier_max = -0.3,
	},
	weave_properties_push_block_arc = {
		variable_multiplier_max = 0.3,
	},
	weave_properties_power_vs_skaven = {
		variable_multiplier_max = 0.1,
	},
	weave_properties_power_vs_chaos = {
		variable_multiplier_max = 0.1,
	},
	weave_properties_power_vs_unarmoured = {
		variable_multiplier_max = 0.1,
	},
	weave_properties_power_vs_armoured = {
		variable_multiplier_max = 0.1,
	},
	weave_properties_power_vs_large = {
		variable_multiplier_max = 0.1,
	},
	weave_properties_power_vs_frenzy = {
		variable_multiplier_max = 0.1,
	},
	weave_properties_block_cost = {
		variable_multiplier_max = -0.3,
	},
	weave_properties_fatigue_regen = {
		variable_multiplier_max = 0.3,
	},
	weave_properties_protection_skaven = {
		variable_multiplier_max = -0.1,
	},
	weave_properties_protection_chaos = {
		variable_multiplier_max = -0.1,
	},
	weave_properties_protection_aoe = {
		variable_multiplier_max = -0.1,
	},
	
	weave_properties_movespeed = {
		variable_multiplier_max = 1.05,
	},
}

WeaveProperties.buff_templates = {
	weave_properties_crit_chance = {
		buffs = {
			{
				stat_buff = "critical_strike_chance",
			},
		},
	},

	weave_properties_crit_boost = {
		buffs = {
			{
				stat_buff = "critical_strike_effectiveness",
			},
		},
	},

	weave_properties_stamina = {
		buffs = {
			{
				stat_buff = "max_fatigue",
			},
		},
	},

	weave_properties_attack_speed = {
		buffs = {
			{
				stat_buff = "attack_speed",
			}
		}
	},

	weave_properties_health = {
		buffs = {
			{
				stat_buff = "max_health",
			}
		}
	},
	weave_properties_ability_cooldown_reduction = {
		buffs = {
			{
				stat_buff = "activated_cooldown",
			},
		},
	},

	weave_properties_curse_resistance = {
		buffs = {
			{
				stat_buff = "curse_protection",
			}
		},
	},
	weave_properties_respawn_speed = {
		buffs = {
			{
				stat_buff = "faster_respawn",
			}
		},
	},
	weave_properties_revive_speed = {
		buffs = {
			{
				stat_buff = "faster_revive",
			}
		},
	},
	weave_properties_push_block_arc = {
		buffs = {
			{
				stat_buff = "block_angle",
			}
		},
	},
	weave_properties_power_vs_skaven = {
		buffs = {
			{
				stat_buff = "power_level_skaven",
			}
		},
	},
	weave_properties_power_vs_chaos = {
		buffs = {
			{
				stat_buff = "power_level_chaos",
			}
		},
	},
	weave_properties_power_vs_unarmoured = {
		buffs = {
			{
				stat_buff = "power_level_unarmoured",
			}
		},
	},
	weave_properties_power_vs_armoured = {
		buffs = {
			{
				stat_buff = "power_level_armoured",
			}
		},
	},
	weave_properties_power_vs_large = {
		buffs = {
			{
				stat_buff = "power_level_large",
			}
		},
	},
	weave_properties_power_vs_frenzy = {
		buffs = {
			{
				stat_buff = "power_level_frenzy",
			}
		},
	},
	weave_properties_block_cost = {
		buffs = {
			{
				stat_buff = "block_cost",
			}
		},
	},
	weave_properties_fatigue_regen = {
		buffs = {
			{
				stat_buff = "fatigue_regen",
			}
		},
	},
	weave_properties_protection_skaven = {
		buffs = {
			{
				stat_buff = "protection_skaven",
			}
		},
	},
	weave_properties_protection_chaos = {
		buffs = {
			{
				stat_buff = "protection_chaos",
			}
		},
	},
	weave_properties_protection_aoe = {
		buffs = {
			{
				stat_buff = "protection_aoe",
			}
		},
	},
	weave_properties_movespeed = {
		buffs = {
			{
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
			}
		},
	},
}

WeaveProperties.properties = {

	

	weave_attack_speed = {
		display_name = "properties_attack_speed",
		buff_name = "weave_properties_attack_speed",
		advanced_description = "description_properties_attack_speed",
		description_values = {
			{ value = buff_tweak_data.weave_properties_attack_speed.variable_multiplier_max, value_type = "percent" },
		},
		category = "offensive",
		icon = "icon_property_attack_speed",
	},
	weave_crit_boost = {
		display_name = "properties_crit_boost",
		buff_name = "weave_properties_crit_boost",
		advanced_description = "description_properties_crit_boost",
		description_values = {
			{ value = buff_tweak_data.weave_properties_crit_boost.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_crit_boost",
	},
	weave_power_vs_skaven = {
		display_name = "properties_power_vs_skaven",
		buff_name = "weave_properties_power_vs_skaven",
		advanced_description = "description_properties_power_vs_skaven",
		description_values = {
			{ value = buff_tweak_data.weave_properties_power_vs_skaven.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_power_skaven",
	},
	weave_power_vs_chaos = {
		display_name = "properties_power_vs_chaos",
		buff_name = "weave_properties_power_vs_chaos",
		advanced_description = "description_properties_power_vs_chaos",
		description_values = {
			{ value = buff_tweak_data.weave_properties_power_vs_chaos.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_power_chaos",
	},
	weave_power_vs_unarmoured = {
		display_name = "properties_power_vs_unarmoured",
		buff_name = "weave_properties_power_vs_unarmoured",
		advanced_description = "description_properties_power_vs_unarmoured",
		description_values = {
			{ value = buff_tweak_data.weave_properties_power_vs_unarmoured.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_power_unarmoured",
	},
	weave_power_vs_armoured = {
		display_name = "properties_power_vs_armoured",
		buff_name = "weave_properties_power_vs_armoured",
		advanced_description = "description_properties_power_vs_armoured",
		description_values = {
			{ value = buff_tweak_data.weave_properties_power_vs_armoured.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_power_armoured",
	},
	weave_power_vs_large = {
		display_name = "properties_power_vs_large",
		buff_name = "weave_properties_power_vs_large",
		advanced_description = "description_properties_power_vs_large",
		description_values = {
			{ value = buff_tweak_data.weave_properties_power_vs_large.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_power_large",
	},
	weave_power_vs_frenzy = {
		display_name = "properties_power_vs_frenzy",
		buff_name = "weave_properties_power_vs_frenzy",
		advanced_description = "description_properties_power_vs_frenzy",
		description_values = {
			{ value = buff_tweak_data.weave_properties_power_vs_frenzy.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "offensive",
		icon = "icon_property_power_frenzy",
	},

	

	weave_stamina = {
		display_name = "properties_stamina",
		buff_name = "weave_properties_stamina",
		advanced_description = "description_properties_stamina",
		description_values = {
			{ value = buff_tweak_data.weave_properties_stamina.variable_bonus_max, value_type = "bonus" },
		},
		category = "defensive",
		icon = "icon_property_stamina",
	},
	weave_health = {
		display_name = "properties_health",
		buff_name = "weave_properties_health",
		advanced_description = "description_properties_health",
		description_values = {
			{ value = buff_tweak_data.weave_properties_health.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "both",
		category = "defensive",
		icon = "icon_property_health_increase",
	},
	weave_push_block_arc = {
		display_name = "properties_push_block_arc",
		buff_name = "weave_properties_push_block_arc",
		advanced_description = "description_properties_push_block_arc",
		description_values = {
			{ value = buff_tweak_data.weave_properties_push_block_arc.variable_multiplier_max, value_type = "percent" },
		},
		category = "defensive",
		icon = "icon_property_block_arc",
	},
	weave_block_cost = {
		display_name = "properties_block_cost",
		buff_name = "weave_properties_block_cost",
		advanced_description = "description_properties_block_cost",
		description_values = {
			{ value = buff_tweak_data.weave_properties_block_cost.variable_multiplier_max, value_type = "percent" },
		},
		category = "defensive",
		icon = "icon_property_block_cost_reduction",
	},
	weave_protection_skaven = {
		display_name = "properties_protection_skaven",
		buff_name = "weave_properties_protection_skaven",
		advanced_description = "description_properties_protection_skaven",
		description_values = {
			{ value = buff_tweak_data.weave_properties_protection_skaven.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "defensive",
		icon = "icon_property_dmg_reduction_skaven",
	},
	weave_protection_chaos = {
		display_name = "properties_protection_chaos",
		buff_name = "weave_properties_protection_chaos",
		advanced_description = "description_properties_protection_chaos",
		description_values = {
			{ value = buff_tweak_data.weave_properties_protection_chaos.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "defensive",
		icon = "icon_property_dmg_reduction_chaos",
	},
	weave_protection_aoe = {
		display_name = "properties_protection_aoe",
		buff_name = "weave_properties_protection_aoe",
		advanced_description = "description_properties_protection_aoe",
		description_values = {
			{ value = buff_tweak_data.weave_properties_protection_aoe.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "server",
		category = "defensive",
		icon = "icon_property_dmg_reduction_aoe",
	},

	

	weave_crit_chance = {
		display_name = "properties_crit_chance",
		buff_name = "weave_properties_crit_chance",
		advanced_description = "description_properties_crit_chance",
		description_values = {
			{ value = buff_tweak_data.weave_properties_crit_chance.variable_bonus_max, value_type = "percent" },
		},
		category = "utility",
		icon = "icon_property_crit_chance",
	},
	weave_ability_cooldown_reduction = {
		display_name = "properties_ability_cooldown_reduction",
		buff_name = "weave_properties_ability_cooldown_reduction",
		advanced_description = "description_properties_ability_cooldown_reduction",
		description_values = {
			{ value = buff_tweak_data.weave_properties_ability_cooldown_reduction.variable_multiplier_max, value_type = "percent" },
		},
		category = "utility",
		icon = "icon_property_activated_cdr",
	},
	weave_curse_resistance = {
		display_name = "properties_curse_resistance",
		buff_name = "weave_properties_curse_resistance",
		advanced_description = "description_properties_curse_resistance",
		description_values = {
			{ value = buff_tweak_data.weave_properties_curse_resistance.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "both",
		category = "utility",
		icon = "icon_property_grimoire_resistance",
	},
	weave_respawn_speed = {
		display_name = "properties_respawn_speed",
		buff_name = "weave_properties_respawn_speed",
		advanced_description = "description_properties_respawn_speed",
		description_values = {
			{ value = buff_tweak_data.weave_properties_respawn_speed.variable_multiplier_max, value_type = "percent" },
		},
		category = "utility",
		icon = "icon_property_speed_respawn",
	},
	weave_revive_speed = {
		display_name = "properties_revive_speed",
		buff_name = "weave_properties_revive_speed",
		advanced_description = "description_properties_revive_speed",
		description_values = {
			{ value = buff_tweak_data.weave_properties_revive_speed.variable_multiplier_max, value_type = "percent" },
		},
		buffer = "both",
		category = "utility",
		icon = "icon_property_speed_revive",
	},
	weave_fatigue_regen = {
		display_name = "properties_fatigue_regen",
		buff_name = "weave_properties_fatigue_regen",
		advanced_description = "description_properties_fatigue_regen",
		description_values = {
			{ value = buff_tweak_data.weave_properties_fatigue_regen.variable_multiplier_max, value_type = "percent" },
		},
		category = "utility",
		icon = "icon_property_speed_stamina_regen",
	},
	weave_movespeed = {
		display_name = "properties_movespeed",
		buff_name = "weave_properties_movespeed",
		advanced_description = "description_properties_movespeed",
		description_values = {
			{ value = buff_tweak_data.weave_properties_movespeed.variable_multiplier_max, value_type = "baked_percent" },
		},
		category = "utility",
		icon = "icon_property_movement_speed",
	},
}

for name, data in pairs(WeaveProperties.properties) do
	data.name = name
end

BuffUtils.copy_talent_buff_names(WeaveProperties.buff_templates)
BuffUtils.apply_buff_tweak_data(WeaveProperties.buff_templates, buff_tweak_data)


WeaveProperties.categories = {
	melee = {
		"weave_crit_chance",
		"weave_crit_boost",
		"weave_stamina",
		"weave_attack_speed",
		"weave_block_cost",
		"weave_push_block_arc",
		"weave_power_vs_skaven",
		"weave_power_vs_chaos",
	},
	ranged = {
		"weave_crit_boost",
		"weave_crit_chance",
		"weave_power_vs_unarmoured",
		"weave_power_vs_armoured",
		"weave_power_vs_large",
		"weave_power_vs_frenzy",
		"weave_power_vs_skaven",
		"weave_power_vs_chaos",
	},
	offence_accessory = {
		"weave_crit_boost",
		"weave_power_vs_unarmoured",
		"weave_power_vs_armoured",
		"weave_power_vs_large",
		"weave_power_vs_frenzy",
		"weave_attack_speed",
		"weave_power_vs_skaven",
		"weave_power_vs_chaos",
	},
	defence_accessory = {
		"weave_health",
		"weave_stamina",
		"weave_push_block_arc",
		"weave_protection_aoe",
		"weave_block_cost",
		"weave_protection_skaven",
		"weave_protection_chaos",
	},
	utility_accessory = {
		"weave_revive_speed",
		"weave_respawn_speed",
		"weave_curse_resistance",
		"weave_crit_chance",
		"weave_ability_cooldown_reduction",
		"weave_fatigue_regen",
		"weave_movespeed",
	},
}