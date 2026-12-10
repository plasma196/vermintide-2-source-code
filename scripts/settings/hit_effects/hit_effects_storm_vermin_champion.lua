local wounding_damage_types = {
	"light_stab_fencer",
	"light_stab_smiter",
	"stab_fencer",
	"stab_smiter",
	"heavy_stab_smiter",
	"light_slashing_fencer",
	"light_slashing_smiter",
	"slashing_fencer",
	"slashing_smiter",
	"heavy_slashing_fencer",
	"heavy_slashing_smiter"
}

HitEffectsStormVerminChampion = {
	default = {
		armour_type="metal_hollow",
		husk_hit_effect_name = "fx/impact_blood",
		animations = { "hit_reaction" },
	},
	
	default_ward = {
		armour_type="ward",
		extra_conditions = {
			hit_zone = {"ward"}
		},
		husk_hit_effect_name = "fx/chr_stormvermin_champion_shield_dot",
		animations = { "hit_reaction" },
		disable_blood = true,
	},
	
	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="metal_hollow",
		husk_effect_name = "fx/hit_armored",
		disable_blood = true,
	},
	
	default_noDamage_ward = {
		inherits = "default_noDamage",
		extra_conditions = {
			hit_zone = {"ward"}
		},
		armour_type="ward",
		husk_effect_name = "fx/chr_stormvermin_champion_shield_dot",
		disable_blood = true,
	},
	
	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="metal_hollow",
		husk_hit_effect_name = "fx/impact_blood_02",
		animations = {"death_kneel"},
		disable_wall_nail = true,
	},
	
	default_death_ward = {
		inherits = "default_death",
		extra_conditions = {
			hit_zone = {"ward"}
		},
		armour_type="ward",
		husk_effect_name = "fx/chr_stormvermin_champion_shield_dot",
		animations = {"death_kneel", "death_decapitate_3"},
		disable_blood = true,
		disable_wall_nail = true,
	},

	
	
	
	burn = {
		extra_conditions = {
			damage_type = "burn",
			damage = true,
			death = false,
			},
		disable_blood = true,
	},

	push = {
		extra_conditions = {
			damage_type = "push",
		},

		stagger = 10,
		disable_blood = true,
	},

	forced_kill = {
		extra_conditions = {
			damage_type = "forced",
			death = true,
		},
		animations = {"death_kneel"},
	},

	
	
	
	gib_killing_blow_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = "killing_blow",
			death = true,
		},
		animations = { "ragdoll"},
		flow_event = { "dismember_gib"},
		push = {
			distal_force = 300,
			lateral_force = 0,
			vertical_force = 140,
		}
	},
	
	
	
	
	wound_default = {
		extra_conditions = {
			damage_type = wounding_damage_types,
			death = false,
		},
		armour_type="metal_hollow",
		
	},
	wound_back = {
		inherits = "wound_default",
		extra_conditions = {
			hit_direction = "back",
		},
		flow_event = "wound_torso_back"
	},

	wound_front = {
		inherits = "wound_default",
		extra_conditions = {
			hit_direction = "front",
		},
		flow_event = "wound_torso_front"
	},

	wound_gut_left_leg = {
		inherits = "wound_front",
		extra_conditions = {
			hit_zone = {"left_leg","right_leg","slashing_front"},
		},
		flow_event = "wound_gut"
	},

	default_burning = {
		inherits = "default",
		extra_conditions = {
			damage_type = 	{
							"burning_tank",
							"heavy_burning_tank",
							"burning_stab_fencer",
							"fire_grenade",
							"fire_grenade_glance"
							},
		},
		disable_blood = true,
	}
}

HitEffectsStormVerminChampion = table.create_copy(HitEffectsStormVerminChampion, HitEffectsStormVerminChampion)