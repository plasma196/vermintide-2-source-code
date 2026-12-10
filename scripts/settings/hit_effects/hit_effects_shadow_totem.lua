HitEffectsShadowTotem = {
	default = {
		armour_type="metal",
		husk_hit_effect_name = "fx/belakor/blk_totem_chipped_stone_fx",
		hit_effect_name = "fx/belakor/blk_totem_chipped_stone_fx",
		animations = { "hit_reaction" },
	},

	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="metal",
		animations = { "hit_reaction" },
		husk_effect_name = "fx/belakor/blk_totem_chipped_stone_fx",
		hit_effect_name = "fx/belakor/blk_totem_chipped_stone_fx",
	},

	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="metal",
		husk_hit_effect_name = "fx/belakor/blk_totem_chipped_stone_fx",
		hit_effect_name = "fx/belakor/blk_totem_chipped_stone_fx",
		animations = { "death" },
	},
}

HitEffectsShadowTotem = table.create_copy(HitEffectsShadowTotem, HitEffectsShadowTotem)