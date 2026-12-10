HitEffectsPoisonWind = {
	default = {
		extra_conditions = {
		},
		armour_type="sand",
		husk_hit_effect_name = "fx/impact_blood",
		animations = { "hit_reaction" },
	},

	
	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="sand",
	},
	
	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="sand",
		husk_hit_effect_name = "fx/impact_blood",
		animations = { "ragdoll" },
	},

	

	
	light_slashing_linesman_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_slashing_linesman"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 20,
			vertical_force = -10,
		},
	},

	light_slashing_linesman_death_head = {
		inherits = "light_slashing_linesman_death",
		extra_conditions = {
			hit_zone = {"neck","head"}
		},
		
		animations = { "ragdoll"},
	},
	
	
	
	light_slashing_linesman_hs_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {"light_slashing_linesman_hs"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 20,
			vertical_force = -10,
		},
		
	},

	light_slashing_linesman_hs_death_head = {
		inherits = "light_slashing_linesman_hs_death",
		extra_conditions = {
			hit_zone = {"neck","head"}
		},
		do_dismember = true,
		animations = { "ragdoll"},
	},
	
	

	
	slashing_linesman_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"slashing_linesman"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 40,
			vertical_force = 0,
		},
	},

	



	heavy_slashing_linesman_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_slashing_linesman"},
			death = true,
		},
		do_dismember = true,
		animations = {"ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 40,
			vertical_force = 20,
		},
	},

	





	
	light_blunt_linesman_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_blunt_linesman"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 30,
			vertical_force = 0,
		},
	},
	
	

	
	blunt_linesman_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"blunt_linesman"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 40,
			vertical_force = 0,
		},
	},

	



	heavy_blunt_linesman_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_blunt_linesman"},
			death = true,
		},
		do_dismember = false,
		animations = {"ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 50,
			vertical_force = 40,
		},
	},

	




	
	stab_smiter_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {"stab_smiter"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 5,
			lateral_force = 10,
			vertical_force = -30,
		},
	},


	
	light_slashing_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_slashing_smiter"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 0,
			lateral_force = 5,
			vertical_force = -20,
		},
	},

	
	

	
	slashing_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"slashing_smiter"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 5,
			lateral_force = 10,
			vertical_force = -30,
		},
	},




	heavy_slashing_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_slashing_smiter"},
			death = true,
		},
		do_dismember = true,
		animations = { "ragdoll" },
		push = {
			distal_force = 10,
			lateral_force = 10,
			vertical_force = -60,
		},
	},

	





	
	light_blunt_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_blunt_smiter"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 0,
			vertical_force = -20,
		},
	},


	

	
	blunt_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"blunt_smiter"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = -10,
			lateral_force = 0,
			vertical_force = -50,
		},
	},


	



	heavy_blunt_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_blunt_smiter"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll" },
		push = {
			distal_force = 20,
			lateral_force = 0,
			vertical_force = 50,
		},
	},


	
	





	

	
	light_stab_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_stab_fencer"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 0,
			vertical_force = 0,
		},
	},

	
	

	
	stab_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"stab_fencer"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 30,
			lateral_force = 0,
			vertical_force = 0,
		},
	},

		

	
	burning_stab_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burning_stab_fencer"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 30,
			lateral_force = 0,
			vertical_force = 0,
		},
		timed_status = StatusEffectNames.burning,
	},
	
	
	burning_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burning_tank"},
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 30,
			vertical_force = 0,
		},
		timed_status = StatusEffectNames.burning,
	},
	



	heavy_stab_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_stab_fencer"},
			death = true,
		},
		animations = { "ragdoll" },
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 0,
		},
	},

	
	



	

	
	light_blunt_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_blunt_fencer"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 0,
			vertical_force = 0,
		},
	},

	

	
	blunt_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"blunt_fencer", "push"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		},
	},

	



	heavy_blunt_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_blunt_fencer"},
			death = true,
		},
		animations = { "ragdoll" },
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 20,
		},
	},

	



	


	
	light_slashing_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_slashing_fencer"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 40,
			lateral_force = 10,
			vertical_force = 5,
		},
	},

	

	
	slashing_fencer_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"slashing_fencer"},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		},
	},




	


	
	light_blunt_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_blunt_tank"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 40,
			vertical_force = 10,
		},
	},


	

	
	blunt_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"blunt_tank"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 40,
			vertical_force = 10,
		},
	},





	heavy_blunt_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_blunt_tank"},
			death = true,
		},
		do_dismember = false,
		animations = {"ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 50,
			vertical_force = 20,
		},
	},


	
	



	


	
	light_slashing_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"light_slashing_tank"},
			death = true,
		},
		do_dismember = false,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 20,
			vertical_force = 0,
		},
	},

	

	
	slashing_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"slashing_tank"},
			death = true,
		},
		do_dismember = true,
		animations = { "ragdoll"},
		push = {
			distal_force = 10,
			lateral_force = 30,
			vertical_force = 0,
		},
	},


	



	heavy_slashing_tank_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"heavy_slashing_tank"},
			death = true,
		},
		do_dismember = true,
		animations = {"ragdoll"},
		push = {
			distal_force = 20,
			lateral_force = 40,
			vertical_force = 10,
		},
	},


	
	


	
	
	
	shot_default = {
		armour_type="sand",
		extra_conditions = {
			damage_type = {
							"shot_sniper",
							"shot_carbine",
							"shot_machinegun",
							"shot_shotgun",
							"shot_repeating_handgun",
							},
		},
		hit_effect_name = "fx/impact_blood",
		husk_hit_effect_name = "fx/impact_blood",
		animations = { "hit_reaction" },
	},


	shot_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"shot_carbine",
							"shot_machinegun",
							},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		},
		 
	},


	
	
	
	

	shot_repeating_handgun_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"shot_sniper",
							"shot_repeating_handgun",
							},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 60,
			lateral_force = 0,
			vertical_force = 40,
		},
		 	
	},
	

	
	
	
	shotgun_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"shot_shotgun",
							},
			death = true,
		},
		animations = { "ragdoll" },
		push = {
			distal_force = 80,
			lateral_force = 0,
			vertical_force = -30,
		},
		 
	},

	
	
	
	arrow_default = {
		armour_type="flesh",
		extra_conditions = {
			damage_type = {
							"arrow_sniper",
							"arrow_carbine",
							"elven_magic_arrow_carbine",
							"arrow_machinegun",
							"arrow_shotgun",
							"bolt_sniper",
							"bolt_carbine",
							"bolt_machinegun",
							"bolt_shotgun",
							},
			damage = true
		},
		animations = { "hit_reaction" },

		husk_hit_effect_name = "fx/impact_blood",
		hit_effect_name = "fx/impact_blood",
	},
	
	arrow_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"arrow_sniper",
							"arrow_carbine",
							"arrow_machinegun",
							"arrow_shotgun",
							"elven_magic_arrow_carbine",
							},
			death = true,
		},
		animations = { "ragdoll" },
		push = {
			distal_force = 20,
			lateral_force = 0,
			vertical_force = 10,
		},
	},
	poison_arrow = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"arrow_poison",
							},
			damage = true
		},
		hit_effect_name = "fx/impact_blood",
		husk_hit_effect_name = "fx/impact_blood",
		animations = { "hit_reaction" },
	},
	poison_arrow_nodamage = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"arrow_poison",
							},
			damage = false
		},
		
		
	},

	
	
	bolt_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"bolt_sniper",
							"bolt_carbine",
							"bolt_machinegun",
							"bolt_shotgun",
							},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 10,
		},
		 
	},
	
	throwing_axe_death = {
		inherits = "bolt_death",
		extra_conditions = {
			damage_type = {
							"throwing_axe",
							},
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 80,
			lateral_force = 0,
			vertical_force = 10,
		},
	},
	
	
	
	burn = {
		extra_conditions = {
			damage_type = "burn",
		},
	},
	
	burn_sniper = {
		extra_conditions = {
			damage_type = "burn_sniper",
		},
	},
	burn_shotgun = {
		extra_conditions = {
			damage_type = "burn_machinegun",
		},
	},
	
	burninating = {
		extra_conditions = {
			damage_type = "burninating",
		},
	},
	burninating_death = {
		inherits = "burninating",
		extra_conditions = {
			death = true,
		},
		animations = {"death"},
	},
	
	burn_death = {
		extra_conditions = {
			damage_type = "burn",
			death = true,
		},
		animations = {"death"},
		timed_status = StatusEffectNames.burning,
	},
	
	burn_sniper_death = {
		extra_conditions = {
			damage_type = {"burn_sniper"},
			death = true,
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 80,
			lateral_force = 0,
			vertical_force = 20,
		}
	},
	
	
	
	burn_shotgun_death = {
		extra_conditions = {
			damage_type = {"burn_shotgun"},
			death = true,
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 30,
			lateral_force = 0,
			vertical_force = 30,
		}
	},
	
	
	burn_machinegun_death = {
		extra_conditions = {
			damage_type = {"burn_machinegun"},
			death = true,
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		}
	},

	poison_base = {
		extra_conditions = {
			damage_type = "poison",
			death = true,
		},
		animations = {"ragdoll"},
	},

	arrow_poison_dot = {
		extra_conditions = {
			damage_type = {"arrow_poison_dot", "aoe_poison_dot", "poison" },
		},
	},

	poison_death = {
		extra_conditions = {
			damage_type = {"poison"},
			death = true,
		},
		timed_status = StatusEffectNames.poisoned,
		animations = {"ragdoll"},
	},
	
	arrow_poison_dot_death = {
		extra_conditions = {
			damage_type = {"arrow_poison_dot", "aoe_poison_dot"},
			death = true,
		},
		animations = {"ragdoll"},
	},


	push = {
		extra_conditions = {
			damage_type = "push",
		},

		stagger = 10,
	},

	forced_kill = {
		extra_conditions = {
			damage_type = "forced",
			death = true,
		},
		animations = {"ragdoll"},
	},
	
	
	
	
	
	
	gib_killing_blow_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = "killing_blow",
			death = true,
		},
		push = {
			distal_force = 00,
			lateral_force = 0,
			vertical_force = 250,
		},
		animations = { "ragdoll"},
	},
	
	
	
	grenade_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = "grenade",
			death = true,
		},
		push = {
			distal_force = 100,
			lateral_force = 0,
			vertical_force = 75,
		},
		animations = { "ragdoll"},
		explosion_push = true,
	},
	grenade_glance_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = "grenade_glance",
			death = true,
		},
		
		animations = { "ragdoll"},
		push = {
			distal_force = 100,
			lateral_force = 0,
			vertical_force = 30,
		},
		explosion_push = true,
	},
	
	fire_grenade_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = "fire_grenade",
			death = true,
		},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 50,
		},
		animations = { "ragdoll"},
		explosion_push = true,
	},
	fire_grenade_glance_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = "fire_grenade_glance",
			death = true,
		},
		timed_status = StatusEffectNames.burning,
		animations = { "ragdoll"},
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 30,
		},
		explosion_push = true,
	},
	
	
	
	
	drakegun = {
		inherits = "default",
		extra_conditions = {
			damage_type = "drakegun",
		},
	},
	drakegun_death = {
		inherits = "drakegun",
		extra_conditions = {
			death = true,
		},
		do_dismember = true,
		animations = { "ragdoll"},
		push = {
			distal_force = 70,
			vertical_force = 35,
		},
		explosion_push = true,
	},

	
	drakegun_shot_death = {
		inherits = "default",
		extra_conditions = {
			damage_type = {
							"drakegun_shot",
							},
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 60,
			lateral_force = 0,
			vertical_force = 10,
		},
		timed_status = StatusEffectNames.burning,
	},
	
	drakegun_glance = {
		inherits = "default",
		extra_conditions = {
			damage_type = "drakegun_glance",
		},
	},
	drakegun_glance_death = {
		inherits = "drakegun_glance",
		extra_conditions = {
			death = true,
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 30,
			vertical_force = 15,
		},
		explosion_push = true,
	},
	
	
	
	default_burning = {
		inherits = "default",
		extra_conditions = {
			damage_type = 	{
							"burning_tank",
							"heavy_burning_tank",
							"burning_stab_fencer",
							},
		},
	}
	
}

HitEffectsPoisonWind = table.create_copy(HitEffectsPoisonWind, HitEffectsPoisonWind)