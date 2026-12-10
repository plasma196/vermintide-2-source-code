local damage_templates = {
	ungor_archer_arrow = {
		cleave_distribution = {
			attack = 0,
			impact = 0,
		},
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
			impact = { 1.0, 1.0, 1.0, 1.0, 0.5, 0 },
		},
		default_target = {
			attack_template = "arrow_ungor",
			boost_curve_type = "default",
			boost_curve_coefficient = 0.2,

			power_distribution = {
				attack = 0.5,
				impact = 5,
			},
		},
		charge_value = "projectile",
		no_stagger_damage_reduction = true,
	},
	standard_bearer_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 1.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.0,
				impact = 0.4,
			},
			attack_template = "basic_sweep_push",
			damage_type = "push",
		},
		is_explosion = true,
		no_damage = true,
		charge_value = "grenade",
		stagger_duration_modifier = 0.1,
	},
	standard_death_explosion = {
		armor_modifier = {
			attack = { 0.0, 0.0, 0.0, 1.0, 0.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.0,
				impact = 0.2,
			},
			attack_template = "basic_sweep_push",
			damage_type = "push",
		},
		is_explosion = true,
		no_damage = true,
		charge_value = "grenade",
		stagger_duration_modifier = 0.1,
	}
}
return damage_templates