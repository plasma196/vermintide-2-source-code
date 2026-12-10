local damage_templates = {
	ticking_bomb_explosion = {
		armor_modifier = {
			attack = { 0.5, 0.25, 0.25, 1.75, 0.25 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 6,
				impact = 1.0,
			},
			attack_template = "ticking_bomb_explosion",
			
			damage_type = "grenade",
		},
		is_explosion = true,
		charge_value = "grenade",
	},
	ticking_bomb_explosion_bot = {
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 1.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 1,
				impact = 1.0,
			},
			attack_template = "ticking_bomb_explosion_bot",
			
			damage_type = "grenade",
		},
		is_explosion = true,
		charge_value = "grenade",
	}
}
return damage_templates