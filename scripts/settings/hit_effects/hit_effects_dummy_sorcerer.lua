HitEffectsDummySorcerer = {
	default = {
		armour_type="cloth",
		
		animations = { "hit_reaction" },
	},
	
	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="cloth",
		animations = { "hit_reaction" },
		husk_effect_name = "fx/hit_armored",
		flow_event = "lua_on_damage_taken_shielded",
	},
	
	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="cloth",
		
		animations = { "death_dissolve" },
		flow_event = "lua_on_death",
	},
	

	
	



	
	
	
	shot_default = {
		armour_type="cloth",
		extra_conditions = {
			damage_type = {
							
							
							
							
							
							},
		},
		hit_effect_name = "fx/hit_armored",
		husk_hit_effect_name = "fx/hit_armored",
		animations = { "hit_reaction" },
	},
	

	
	
	
	
	arrow_default = {
		armour_type="flesh",
		extra_conditions = {
			damage_type = {
							
							
							
							
							
							
							
							
							
							},
		},
		hit_effect_name = "fx/hit_armored",
		husk_hit_effect_name = "fx/hit_armored",
		animations = { "hit_reaction" },
		
	},
	
	
	
	
}

HitEffectsDummySorcerer = table.create_copy(HitEffectsDummySorcerer, HitEffectsDummySorcerer)