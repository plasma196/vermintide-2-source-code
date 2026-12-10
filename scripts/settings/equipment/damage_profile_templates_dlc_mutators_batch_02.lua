local damage_templates = {
	loot_rat_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 1.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.75,
				impact = 1.0,
			},
			attack_template = "drakegun",
			
			damage_type = "grenade",
		},
		is_explosion = true,
		charge_value = "grenade",
	},
	mutator_statue_explosion_01 = {
		armor_modifier = {
			attack = { 0.5, 0.25, 0.25, 1.75, 0.25 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 6,
				impact = 1.0,
			},
			attack_template = "mutator_statue_explosion_01",
			
			damage_type = "grenade",
		},
		is_explosion = true,
		charge_value = "grenade",
	},
}
return damage_templates