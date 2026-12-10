HitEffectsSkavenGreySeerMounted = {
	default = {
		armour_type="metal_hollow",
		
		husk_effect_name = "fx/hit_armored",
		hit_effect_name = "fx/hit_armored",
		disable_blood = true,
		flow_event = "lua_on_damage_taken",
	},
	
	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="metal_hollow",
		
		husk_effect_name = "fx/hit_armored",
		hit_effect_name = "fx/hit_armored",
		disable_blood = true,
		flow_event = "lua_on_damage_taken",
	},
	
	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="cloth",
		
		animations = { "gs_death" },
		sound_event = {"Play_clan_rat_die_vce"},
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

HitEffectsSkavenGreySeerMounted = table.create_copy(HitEffectsSkavenGreySeerMounted, HitEffectsSkavenGreySeerMounted)