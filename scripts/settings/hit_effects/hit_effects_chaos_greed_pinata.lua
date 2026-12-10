HitEffectsChaosGreedPinata = {
	default = {
		armour_type="flesh",
		husk_hit_effect_name = "fx/deus_pinata_impact",
		animations = { "hit_reaction" },
	},

	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="flesh",
		animations = { "hit_reaction" },
		husk_effect_name = "fx/deus_pinata_impact",
	},

	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="flesh",
		husk_hit_effect_name = "fx/deus_pinata_impact",
		animations = { "death" },
	},
}

HitEffectsChaosGreedPinata = table.create_copy(HitEffectsChaosGreedPinata, HitEffectsChaosGreedPinata)