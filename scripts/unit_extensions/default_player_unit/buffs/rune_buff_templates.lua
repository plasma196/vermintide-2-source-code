RuneBuffTemplates = RuneBuffTemplates or {}

RuneBuffTemplates.rune_square_damage = {
		buffs = {
			{
				name = "rune_square_damage",
				apply_on = "wield",
				stat_buff = "increased_weapon_damage",
				multiplier = 0.1,
				description = "Damage",
			}
		}
}

RuneBuffTemplates.rune_circle_stamina= {
		buffs = {
			{
				name = "rune_circle_stamina",
				apply_on = "wield",
				stat_buff = "max_fatigue",
				bonus = 4,
				description = "Stamina",

			}
		}
}

RuneBuffTemplates.rune_triangle_attackspeed = {
		buffs = {
			{
				name = "rune_triangle_attackspeed",
				apply_on = "wield",
				stat_buff = "attack_speed",
				multiplier = 1.1,
				description = "Attack Speed",

			}
		}
}