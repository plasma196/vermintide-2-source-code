local damage_templates = {
	questing_knight_career_sword = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 200.0, 1.0, 1.0, 1.0 },
		},
		armor_modifier = {
			attack = { 1.0, 1.0, 2.0, 0.1, 1.0, 1.0 },
			impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.3,
			impact = 0.5,
		},
		default_target = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 0.5,
			boost_curve_coefficient_headshot = 0.5,

			power_distribution = {
				attack = 2.0,
				impact = 2.0,
			},
		},
		shield_break = true,
		is_explosion = true,
		charge_value = "heavy_attack",
	},
	questing_knight_career_sword_stab = {
		critical_strike = {
			attack_armor_power_modifer = { 1.5, 1.5, 2.5, 0.1, 1.5, 1.5 },
			impact_armor_power_modifer = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
		},
		armor_modifier = {
			attack = { 1.5, 1.5, 2.5, 0.1, 1.5, 1.5 },
			impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.3,
			impact = 0.5,
		},
		default_target = {
			attack_template = "heavy_slashing_fencer",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 0.5,
			boost_curve_coefficient_headshot = 0.5,

			power_distribution = {
				attack = 2.0,
				impact = 2.0,
			},
		},
		shield_break = true,
		is_explosion = true,
		charge_value = "heavy_attack",
	},
	questing_knight_career_sword_tank = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 200.0, 1.0, 1.0, 1.0 },
		},
		armor_modifier = {
			attack = { 1.0, 1.0, 2.0, 0.1, 1.0, 1.0 },
			impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 100,
			impact = 100,
		},
		default_target = {
			attack_template = "heavy_slashing_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient = 0.5,
			boost_curve_coefficient_headshot = 0.5,

			power_distribution = {
				attack = 2.0,
				impact = 2.0,
			},
		},
		shield_break = true,
		is_explosion = true,
		charge_value = "heavy_attack",
	}
}

return damage_templates