local damage_templates = {
	light_slashing_smiter_pull = {
		critical_strike = "critical_strike_pull_smiter_L",
		cleave_distribution = "cleave_distribution_linesman_M",
		armor_modifier = "armor_modifier_pull_smiter_L",
		default_target = "default_target_pull_smiter_L",
		targets = "targets_pull_smiter_L",
		charge_value = "light_attack",
		stagger_duration_modifier = 1.5,
		is_pull = true,
	},
	billhook_medium_push = {
		armor_modifier = "armor_modifier_push_M",
		cleave_distribution = "cleave_distribution_push_default",
		default_target = "target_push_M",
		charge_value = "action_push",
		stagger_distance_modifier = 1.0,
		stagger_duration_modifier = 2.0,
		no_damage = true,
		is_push = true,
		damage_type = "push",
	},
	billhook_light_push = {
		armor_modifier = "armor_modifier_push_L",
		cleave_distribution = "cleave_distribution_push_default",
		default_target = "target_push_L",
		charge_value = "action_push",
		stagger_distance_modifier = 1.0,
		stagger_duration_modifier = 2.0,
		no_damage = true,
		is_push = true,
		damage_type = "push",
	},
	
	flaming_flail_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.25, 1.5, 1.0, 0.75, 0 },
			impact = { 1.0, 0.75, 1.0, 1.0, 0.75, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.1,
				impact = 0.5,
			},
			damage_type = "drakegun",
			attack_template = "drakegun",
		},
		charge_value = "aoe",
		no_stagger_damage_reduction = true,
	},
}

damage_templates.flaming_flail_explosion_glance =  table.clone(damage_templates.flaming_flail_explosion)
damage_templates.flaming_flail_explosion_glance.default_target.dot_template_name = nil

return damage_templates