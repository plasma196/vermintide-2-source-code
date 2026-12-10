HitEffectsUndeadEtherealSkeleton = {
	default = {
		armour_type = "cloth",
		husk_hit_effect_name = "fx/skull_shatter_ethereal",
		animations = { "hit_reaction" },
	},
	
	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type = "cloth",
		animations = { "hit_reaction" },
		husk_effect_name = "fx/hit_armored",
	},
	
	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type = "cloth",
		husk_hit_effect_name = "fx/skull_shatter_ethereal",
		animations = { "ragdoll" },
		push = {
			distal_force = 10,
			lateral_force = 0,
			vertical_force = 0,
			always_use_hit_direction = true,
		},
	},
}