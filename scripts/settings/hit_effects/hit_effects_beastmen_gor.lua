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

local dismembering_damage_types = {
	"heavy_stab_smiter",
	"light_slashing_smiter",
	"slashing_smiter",
	"heavy_slashing_fencer",
	"heavy_slashing_smiter",
	"slashing_tank",
	"heavy_slashing_tank",
}


HitEffectsBeastmenGor = {
	default = {
		armour_type="metal_hollow",
		husk_hit_effect_name = "fx/impact_blood_beastman",
		animations = { "hit_reaction" },
	},
	
	default_noDamage = {
		extra_conditions = {
			damage = false,
		},
		armour_type="metal_hollow",
		husk_effect_name = "fx/hit_armored",
		flow_event = {"no_damage_taunt_player"},
	},
	
	default_death = {
		extra_conditions = {
			death = true,
		},
		armour_type="metal_hollow",
		husk_hit_effect_name = "fx/impact_blood_beastman_02",
		animations = { "ragdoll" },
		
	},
	

	
		light_slashing_linesman_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_slashing_linesman"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 30,
				vertical_force = -10,
			},
		},

			light_slashing_linesman_death_head = {
				inherits = "light_slashing_linesman_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
			},
	
	
	
		light_slashing_linesman_hs_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_slashing_linesman_hs"},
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
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
			},
	
	

	
		slashing_linesman_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"slashing_linesman"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 40,
				vertical_force = 0,
			},
		},

			slashing_linesman_death_right_arm = {
				inherits = "slashing_linesman_death",
				extra_conditions = {
					hit_zone = "right_arm",
				},
				do_dismember = true,
				animations = { "ragdoll" },
			},
	
			slashing_linesman_death_left_arm = {
				inherits = "slashing_linesman_death",
				extra_conditions = {
					hit_zone = "left_arm",
				},
				do_dismember = true,
				animations = { "ragdoll" },
			},
			
			slashing_linesman_death_head = {
				inherits = "slashing_linesman_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				do_dismember = true,
				animations = { "ragdoll" },
			},

	



		heavy_slashing_linesman_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_slashing_linesman"},
			},
			do_dismember = true,
			animations = {"ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 40,
				vertical_force = 20,
			},
		},

			heavy_slashing_linesman_death_right_arm = {
				inherits = "heavy_slashing_linesman_death",
				extra_conditions = {
					hit_zone = "right_arm",
				},
				animations = { "ragdoll"}
			},

			heavy_slashing_linesman_death_left_arm = {
				inherits = "heavy_slashing_linesman_death",
				extra_conditions = {
					hit_zone = "left_arm",
				},
				animations = { "ragdoll"}
			},
			
			heavy_slashing_linesman_death_torso = {
				inherits = "heavy_slashing_linesman_death",
				extra_conditions = {
					hit_zone = "torso",
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
			},

			heavy_slashing_linesman_death_head = {
				inherits = "heavy_slashing_linesman_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
			},
	
	





	
		light_blunt_linesman_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_blunt_linesman"},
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
			},
			do_dismember = false,
			animations = {"ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 50,
				vertical_force = 40,
			},
		},

			heavy_blunt_linesman_death_head = {
				inherits = "heavy_blunt_linesman_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
				flow_event = "explode_head",
			},
	
	




	
		stab_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"stab_smiter"},
			},
			animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3"},
			push = {
				distal_force = 5,
				lateral_force = 10,
				vertical_force = -30,
			},
		},
		heavy_stab_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_stab_smiter"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 150,
				lateral_force = 0,
				vertical_force = -10,
			},
		},


	
		light_slashing_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_slashing_smiter"},
			},
			animations = { "ragdoll"}, 
			push = {
				distal_force = 0,
				lateral_force = 5,
				vertical_force = -20,
			},
		},

			light_slashing_smiter_death_head = {
				inherits = "light_slashing_smiter_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				do_dismember = true,
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
			},
	
	

	
		slashing_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"slashing_smiter"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 5,
				lateral_force = 10,
				vertical_force = -30,
			},
		},

			slashing_smiter_death_right_arm = {
				inherits = "slashing_smiter_death",
				extra_conditions = {
					hit_zone = "right_arm",
				},
				do_dismember = true,
				animations = { "ragdoll","death_arm_right","death_arm_right_2" },
				push = {
					distal_force = 0,
					lateral_force = 15,
					vertical_force = 0,
				},
			},

			slashing_smiter_death_left_arm = {
				inherits = "slashing_smiter_death",
				extra_conditions = {
					hit_zone = "left_arm",
				},
				do_dismember = true,
				animations = { "ragdoll","death_arm_left", "death_arm_left_2" },
				push = {
					distal_force = 0,
					lateral_force = -15,
					vertical_force = 0,
				},
			},

			slashing_smiter_death_head = {
				inherits = "slashing_smiter_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				do_dismember = true,
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
				push = {
					distal_force = 20,
					lateral_force = 0,
					vertical_force = 0,
				},
			},

	



		heavy_slashing_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_slashing_smiter"},
			},
			do_dismember = true,
			animations = { "ragdoll" },
			push = {
				distal_force = 10,
				lateral_force = 10,
				vertical_force = -60,
			},
		},

			heavy_slashing_smiter_death_right_arm = {
				inherits = "heavy_slashing_smiter_death",
				extra_conditions = {
					hit_zone = "right_arm",
				},
				animations = { "ragdoll","death_arm_right","death_arm_right_2" },
			},

			heavy_slashing_smiter_death_left_arm = {
				inherits = "heavy_slashing_smiter_death",
				extra_conditions = {
					hit_zone = "left_arm",
				},
				animations = { "ragdoll","death_arm_left", "death_arm_left_2" },
			},
			
			heavy_slashing_smiter_death_torso = {
				inherits = "heavy_slashing_smiter_death",
				extra_conditions = {
					hit_zone = "torso",
				},
				do_dismember = false,
				animations = { "ragdoll" },
			},

			heavy_slashing_smiter_death_head = {
				inherits = "heavy_slashing_smiter_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
			},
	
	





	
		light_blunt_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_blunt_smiter"},
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 10,
				lateral_force = 0,
				vertical_force = -20,
			},
		},

			light_blunt_smiter_death_head = {
				inherits = "light_blunt_smiter_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
				flow_event = "explode_head",
			},
	
	

	
		blunt_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"blunt_smiter"},
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 0,
				vertical_force = -85,
			},
		},

			blunt_smiter_death_head = {
				inherits = "blunt_smiter_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
				flow_event = "explode_head",
			},

	

		

	
	burning_smiter_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burning_smiter"},
			death = true,
		},
		animations = { "ragdoll" },
		push = {
			distal_force = 20,
			lateral_force = 40,
			vertical_force = 0,
		},
	},

	
	burning_smiter_death_head = {
		inherits = "burning_smiter_death",
		extra_conditions = {
			hit_zone = {"neck","head"}
		},
		do_dismember = true,
		animations = { "ragdoll",  "death_decapitate_2", "death_decapitate_3"},
		flow_event = "explode_head",
	},
	



		heavy_blunt_smiter_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_blunt_smiter"},
			},
			do_dismember = false,
			animations = { "ragdoll" },
			push = {
				distal_force = 20,
				lateral_force = 0,
				vertical_force = -150,
			},
		},

			heavy_blunt_smiter_death_head = {
				inherits = "heavy_blunt_smiter_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
				flow_event = "explode_head",
			},
	
	





	

	
		light_stab_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_stab_fencer"},
			},
			animations = { "ragdoll","death_shot_body", "death_shot_body_2"}, 
			push = {
				distal_force = 20,
				lateral_force = 0,
				vertical_force = 0,
			},
		},

			light_stab_fencer_death_head = {
				inherits = "light_stab_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3","death_shot_head_front" },
				flow_event = "explode_head",
			},
	
	

	
		stab_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"stab_fencer"},
			},
			animations = { "ragdoll"}, 
			push = {
				distal_force = 30,
				lateral_force = 0,
				vertical_force = 0,
			},
		},


			stab_fencer_death_head = {
				inherits = "stab_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
				
				
			},

	
		

	
		burning_stab_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"burning_stab_fencer"},
			},
			animations = { "ragdoll","death_burn", "death_burn_2", "death_burn_3"},
			push = {
				distal_force = 30,
				lateral_force = 0,
				vertical_force = 0,
			},
			timed_status = StatusEffectNames.burning,
		},
	



		heavy_stab_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_stab_fencer"},
			},
			animations = { "ragdoll" },
			push = {
				distal_force = 40,
				lateral_force = 0,
				vertical_force = 0,
			},
		},

			heavy_stab_fencer_death_head = {
				inherits = "heavy_stab_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
				
				
			},
	
	



	

		
		light_blunt_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_blunt_fencer"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 40,
				lateral_force = 0,
				vertical_force = 10,
			},
		},

			light_blunt_fencer_death_head = {
				inherits = "light_blunt_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll" },
				
			},
	
	

	
			blunt_fencer_death = {
				inherits = "default_death",
				extra_conditions = {
					damage_type = {"blunt_fencer", "push"},
				},
				animations = { "ragdoll"},
				push = {
					distal_force = 40,
					lateral_force = 0,
					vertical_force = 10,
				},
			},


			blunt_fencer_death_head = {
				inherits = "blunt_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
				flow_event = "explode_head",
			},

	



		heavy_blunt_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_blunt_fencer"},
			},
			animations = { "ragdoll" },
			push = {
				distal_force = 50,
				lateral_force = 0,
				vertical_force = 20,
			},
		},
	
			heavy_blunt_fencer_death_head = {
				inherits = "heavy_blunt_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll" },
				flow_event = "explode_head",
			},
	



		



		push_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"push"},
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
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 40,
				lateral_force = 10,
				vertical_force = 5,
			},
		},

			light_slashing_fencer_death_head = {
				inherits = "light_slashing_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
				do_dismember = true,
			},
	
	

	
		slashing_fencer_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"slashing_fencer"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 40,
				lateral_force = 0,
				vertical_force = 10,
			},
		},

			slashing_fencer_death_head = {
				inherits = "slashing_fencer_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				do_dismember = true,
				animations = { "ragdoll",  "death_decapitate_2", "death_decapitate_3"},
			},

	
	
	


	


	
		light_slashing_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_slashing_tank"},
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 10,
				lateral_force = 40,
				vertical_force = 10,
			},
		},

			light_slashing_tank_death_head = {
				inherits = "light_slashing_tank_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
				push = {
					distal_force = 10,
					lateral_force = 40,
					vertical_force = 10,
				},
			},
	
	

	
		slashing_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"slashing_tank"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 30,
				lateral_force = 70,
				vertical_force = 20,
			},
		},

			slashing_tank_death_head = {
				inherits = "slashing_tank_death",
				extra_conditions = {
					hit_zone = {"head", "neck", "left_arm", "right_arm", "left_leg", "right_leg", "tail"},
				},
				do_dismember = true,
				animations = { "ragdoll"},
				push = {
					distal_force = 30,
					lateral_force = 70,
					vertical_force = 20,
				},
			},

	



		heavy_slashing_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_slashing_tank"},
			},
			animations = {"ragdoll"},
			push = {
				distal_force = 40,
				lateral_force = 90,
				vertical_force = 30,
			},
		},

			heavy_slashing_tank_death_head = {
				inherits = "heavy_slashing_tank_death",
				extra_conditions = {
					hit_zone = {"head", "neck", "left_arm", "right_arm", "left_leg", "right_leg", "tail"},
				},
				do_dismember = true,
				animations = { "ragdoll"},
				push = {
					distal_force = 40,
					lateral_force = 90,
					vertical_force = 30,
				},
			},
	
	





	
		light_blunt_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_blunt_tank"},
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 10,
				lateral_force = 40,
				vertical_force = 10,
			},
		},

			light_blunt_tank_death_head = {
				inherits = "light_blunt_tank_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
				
			},
	
	

	
		blunt_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"blunt_tank"},
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 30,
				lateral_force = 90,
				vertical_force = 20,
			},
		},

		blunt_tank_death_head = {
			inherits = "blunt_tank_death",
			extra_conditions = {
				hit_zone = {"neck","head"}
			},
			animations = { "ragdoll"},
			
		},

	
	
		blunt_tank_uppercut_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"blunt_tank_uppercut"},
			},
			do_dismember = false,
			animations = { "ragdoll"},
			push = {
				distal_force = 40,
				lateral_force = 30,
				vertical_force = 80,
			},
		},

		blunt_tank_uppercut_death_head = {
			inherits = "blunt_tank_uppercut_death",
			extra_conditions = {
				hit_zone = {"neck","head"}
			},
			animations = { "ragdoll"},
			
		},

	



		heavy_blunt_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_blunt_tank"},
			},
			do_dismember = false,
			animations = {"ragdoll"},
			push = {
				distal_force = 60,
				lateral_force = 120,
				vertical_force = 60,
			},
		},

			heavy_blunt_tank_death_head = {
				inherits = "heavy_blunt_tank_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
				flow_event = "explode_head",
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

			burning_tank_death_head = {
				inherits = "burning_tank_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll",  "death_decapitate_2", "death_decapitate_3"},
			},



		heavy_burning_tank_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"heavy_burning_tank"},
			},
			do_dismember = true,
			animations = {"ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 40,
				vertical_force = 10,
			},
			timed_status = StatusEffectNames.burning,
		},

			heavy_burning_tank_death_head = {
				inherits = "heavy_burning_tank_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				animations = { "ragdoll"},
			},
	
	
	

		light_burning_linesman_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"light_burning_linesman"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 30,
				vertical_force = -10,
			},
		},

			light_burning_linesman_death_head = {
				inherits = "light_burning_linesman_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				
				animations = { "ragdoll", "death_decapitate_2", "death_decapitate_3" },
			},
	


	
		burning_linesman_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"burning_linesman"},
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 20,
				lateral_force = 40,
				vertical_force = 0,
			},
		},

			burning_linesman_death_right_arm = {
				inherits = "burning_linesman_death",
				extra_conditions = {
					hit_zone = "right_arm",
				},
				do_dismember = true,
				animations = { "ragdoll" },
			},
	
			burning_linesman_death_left_arm = {
				inherits = "burning_linesman_death",
				extra_conditions = {
					hit_zone = "left_arm",
				},
				do_dismember = true,
				animations = { "ragdoll" },
			},
			burning_linesman_death_head = {
				inherits = "burning_linesman_death",
				extra_conditions = {
					hit_zone = {"neck","head"}
				},
				do_dismember = true,
				animations = { "ragdoll" },
			},



	
	
	
	shot_default = {
		armour_type="metal_hollow",
		extra_conditions = {
			damage_type = {
							"shot_sniper",
							"shot_carbine",
							"shot_machinegun",
							"shot_shotgun",
							"shot_repeating_handgun",
							},
			damage = true,
		},
		hit_effect_name = "fx/impact_blood_beastman_02",
		husk_hit_effect_name = "fx/impact_blood_beastman_02",
		animations = { "hit_reaction" },
	},
	
	shot_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {
							"shot_carbine",
							"shot_machinegun",
							},
		},
		animations = { "ragdoll", "death_shot_body", "death_shot_body_2" },
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		},
		
	},
	
	shot_death_head = {
		inherits = "shot_death",
		extra_conditions = {
			hit_zone = {"head","neck"},
		},
		flow_event = "explode_head",
		animations = { "ragdoll","death_shot_head_front",  "death_decapitate_2", "death_decapitate_3" },
	},

	
	
	
	
	shot_sniper_handgun_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {
							"shot_sniper",
							},
		},
		animations = { "ragdoll"},
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 40,
		},
			
	},
	
	shot_sniper_handgun_death_head = {
		inherits = "shot_sniper_handgun_death",
		extra_conditions = {
			hit_zone = {"head","neck"},
		},
		flow_event = "explode_head",
		animations = { "ragdoll"},
	},
	
	shot_sniper_handgun_death_dismember = {
		inherits = "shot_sniper_handgun_death",
		extra_conditions = {
			hit_zone = {"left_arm","right_arm"},
		},
		animations = { "ragdoll"},
		do_dismember = true
	},
	
	
	
	

	shot_repeating_handgun_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {
							"shot_repeating_handgun",
							},
		},
		animations = { "ragdoll", "death_shot_body", "death_shot_body_2" },
		push = {
			distal_force = 30,
			lateral_force = 0,
			vertical_force = 10,
		},
			
	},
	
	shot_repeating_handgun_death_head = {
		inherits = "shot_repeating_handgun_death",
		extra_conditions = {
			hit_zone = {"head","neck"},
		},
		flow_event = "explode_head",
		animations = { "ragdoll","death_shot_head_front",  "death_decapitate_2", "death_decapitate_3" },
	},
	
	shot_repeating_handgun_death_dismember = {
		inherits = "shot_repeating_handgun_death",
		extra_conditions = {
			hit_zone = {"left_arm","right_arm"},
		},
		animations = { "ragdoll", "death_arm_left", "death_arm_left_2", "death_arm_right","death_arm_right_2" },
		do_dismember = true
	},
	

	
	
	
	shotgun_death = {
		inherits = "default_death",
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
			vertical_force = 20,
		},
			
	},
	
	shotgun_death_head = {
		inherits = "shotgun_death",
		extra_conditions = {
			hit_zone = {"head","neck"},
		},
		flow_event = "explode_head",
		animations = { "ragdoll" },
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

		husk_hit_effect_name = "fx/impact_blood_beastman_02",
		hit_effect_name = "fx/impact_blood_beastman_02",
	},
	arrow_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {
				"arrow_machinegun",
				"arrow_carbine",
				"arrow_shotgun",
				"arrow_sniper",
				"elven_magic_arrow_carbine",
			},
		},
		animations = { "ragdoll","death_shot_body", "death_shot_body_2" },
		push = {
			distal_force = 20,
			lateral_force = 0,
			vertical_force = 10,
		},
	},
	poison_arrow = {
		extra_conditions = {
			damage_type = {
							"arrow_poison",
							},
		},
		hit_effect_name = "fx/impact_blood_beastman_02",
		husk_hit_effect_name = "fx/impact_blood_beastman_02",
		animations = { "hit_reaction" },
	},
	poison_arrow_nodamage = {
		extra_conditions = {
			damage_type = {
							"arrow_poison",
							},
			damage = false,
		},
		
		
	},
		poison_arrow_death = {
			inherits = "poison_arrow",
			extra_conditions = {
				damage_type = {
								"arrow_poison",
								},
				death = true,
			},
			animations = { "ragdoll","death_shot_body", "death_shot_body_2" },
			push = {
				distal_force = 50,
				lateral_force = 0,
				vertical_force = 10,
				},
			},
		
		arrow_death_head = {
			inherits = "default_death",
			extra_conditions = {
			damage_type = {
							"arrow_sniper",
							"arrow_carbine",
							"arrow_machinegun",
							"arrow_shotgun",
							"elven_magic_arrow_carbine",
							},
				hit_zone = {"head","neck"},
			},
			animations = { "ragdoll","death_shot_head_front"},
			push = {
				distal_force = 20,
				lateral_force = 0,
				vertical_force = 30,
			}
		},
	
	bolt_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {
							"bolt_carbine",
							"bolt_machinegun",
							"bolt_shotgun",
			},
		},
		animations = { "ragdoll","death_shot_body", "death_shot_body_2" },
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 10,
		},
		 
	},
		bolt_death_head = {
			inherits = "bolt_death",
			extra_conditions = {
				hit_zone = {"head","neck"},
				},
			animations = { "ragdoll","death_shot_head_front"},
			push = {
				distal_force = 20,
				lateral_force = 0,
				vertical_force = 30,
				},
			},
			
	bolt_sniper_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {
							"bolt_sniper",
							},
			},
		animations = { "ragdoll","death_shot_body", "death_shot_body_2" },
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 10,
			},
		},
		
		bolt_sniper_death_head = {
			inherits = "bolt_sniper_death",
			extra_conditions = {
				hit_zone = {"head","neck"},
				},
			animations = { "ragdoll","death_shot_head_front"},
			push = {
				distal_force = 20,
				lateral_force = 0,
				vertical_force = 30,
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
			distal_force = 180,
			lateral_force = 0,
			vertical_force = 10,
		},
	},
	
	throwing_axe_death_head = {
		inherits = "throwing_axe_death",
		extra_conditions = {
			hit_zone = {"head","neck"},
		},
		animations = { "ragdoll"},
		
		push = {
			distal_force = 120,
			lateral_force = 0,
			vertical_force = 30,
		},
		
	},
	
	throwing_axe_dismember_limb = {
		inherits = "throwing_axe_death",
		extra_conditions = {
			hit_zone = {"left_arm","right_arm","right_leg","left_leg"},
		},
		animations = { "ragdoll"},
		do_dismember = true,
		push = {
			distal_force = 120,
			lateral_force = 0,
			vertical_force = 30,
		},
		
	},
	
	
	
	burn = {
		extra_conditions = {
			damage_type = "burn",
			damage = true,
		},
	},

	burn_death = {
		extra_conditions = {
			damage_type = "burn",
			death = true,
			damage = true,
		},
		animations = {"death_burn", "death_burn_2", "death_burn_3"},
		timed_status = StatusEffectNames.burning,
	},

	burninating = {
		extra_conditions = {
			damage_type = "burninating",
			damage = true,
			},
		animations = { "hit_reaction" }
	},

	burninating_death = {
		inherits = "burninating",
		extra_conditions = {
			death = true,
		},
		animations = {"death_burn", "death_burn_2", "death_burn_3"},
	},
	
	burn_sniper = {
		inherits = "default",
		extra_conditions = {
			damage_type = "burn_sniper",
		},
		animations = { "hit_reaction" },
	},
	burn_sniper_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burn_sniper"},
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 80,
			lateral_force = 0,
			vertical_force = 20,
		}
	},
	burn_sniper_death_dismember = {
		inherits = "burn_sniper_death",
		extra_conditions = {
			hit_zone = {"head", "neck", "left_arm", "right_arm", "left_leg", "right_leg", "tail"},
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		do_dismember = true,
		push = {
			distal_force = 80,
			lateral_force = 0,
			vertical_force = 20,
		}
	},
		
	burn_shotgun = {
		inherits = "default",
		extra_conditions = {
			damage_type = "burn_shotgun",
		},
		animations = { "hit_reaction" },
	},
		
	burn_shotgun_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burn_shotgun"},
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 30,
			lateral_force = 0,
			vertical_force = 30,
		}
	},
		
	burn_machinegun = {
		inherits = "default",
		extra_conditions = {
			damage_type = "burn_machinegun",
		},
		animations = { "hit_reaction" },
	},

	burn_machinegun_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burn_machinegun"},
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		}
	},
	burn_machinegun_death_hs = {
		inherits = "burn_machinegun_death",
		extra_conditions = {
			hit_zone = {"head", "neck"},
		},
		animations = {"death_shot_head_front"},
		flow_event = { "explode_head"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 40,
			lateral_force = 0,
			vertical_force = 10,
		}
	},
	burn_carbine = {
		inherits = "default",
		extra_conditions = {
			damage_type = "burn_machinegun",
		},
		animations = { "hit_reaction" },
	},
	burn_carbine_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = {"burn_carbine"},
		},
		animations = {"ragdoll"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 60,
			lateral_force = 0,
			vertical_force = 10,
		}
	},
	burn_carbine_death_hs = {
		inherits = "burn_carbine_death",
		extra_conditions = {
			hit_zone = {"head", "neck"},
			},
		animations = {"death_shot_head_front"},
		flow_event = { "explode_head"},
		timed_status = StatusEffectNames.burning,
		push = {
			distal_force = 60,
			lateral_force = 0,
			vertical_force = 10,
		}
	},

	arrow_poison_dot = {
		inherits = "default",
		extra_conditions = {
			damage_type = {"arrow_poison_dot", "aoe_poison_dot", "posion"},
		},
		animations = { "hit_reaction" },
	},

	poison_death = {
		extra_conditions = {
			damage_type = {"poison"},
			death = true,
		},
		timed_status = StatusEffectNames.poisoned,
		animations = {"death_gas", "death_gas_2", "death_gas_3"},
	},
	
	arrow_poison_dot_death = {
		extra_conditions = {
			damage_type = {"arrow_poison_dot", "aoe_poison_dot"},
			damage = true,
			death = true,
		},
		animations = {"death_gas", "death_gas_2", "death_gas_3"},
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

	charge_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = "charge_death",
		},
		push = {
			distal_force = -3000,
			lateral_force = 0,
			vertical_force = 20,
		},
		animations = { "ragdoll"},
		explosion_push = false,
	},
	
	
	
	grenade_glance_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = "grenade_glance",
		},
		animations = { "ragdoll"},
		push = {
				distal_force = 100,
				lateral_force = 0,
				vertical_force = 30,
		},
		explosion_push = true,
	},
		grenade_glance_death_dismember = {
			inherits = "grenade_glance_death",
			extra_conditions = {
				hit_zone = {"head", "neck", "left_arm", "right_arm", "left_leg", "right_leg", "tail"},
			},
			animations = {"ragdoll"},
			do_dismember = true,
			push = {
				distal_force = 100,
				lateral_force = 0,
				vertical_force = 30,
			}
		},
		
	grenade_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = "grenade",
		},
		push = {
			distal_force = 100,
			lateral_force = 0,
			vertical_force = 75,
		},
		animations = { "ragdoll"},
		flow_event = { "dismember_left_leg", "dismember_right_arm" },
		explosion_push = true,
	},
	
	fire_grenade_glance_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = "fire_grenade_glance",
		},
		timed_status = StatusEffectNames.burning,
		animations = { "ragdoll"},
		push = {
				distal_force = 100,
				lateral_force = 0,
				vertical_force = 30,
		},
		explosion_push = true,
	},
	fire_grenade_glance_death_dismember = {
		inherits = "fire_grenade_glance_death",
		extra_conditions = {
			hit_zone = {"head", "neck", "left_arm", "right_arm", "left_leg", "right_leg", "tail"},
		},
		animations = {"ragdoll", "death_shot_head_front",  "death_decapitate_2", "death_decapitate_3"},
		timed_status = StatusEffectNames.burning,
		do_dismember = true,
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 30,
		}
	},
	fire_grenade_death = {
		inherits = "default_death",
		extra_conditions = {
			damage_type = "fire_grenade",
		},
		push = {
			distal_force = 50,
			lateral_force = 0,
			vertical_force = 50,
		},
		animations = { "ragdoll"},
		flow_event = { "dismember_left_leg", "dismember_right_arm" },
		timed_status = StatusEffectNames.burning,
		explosion_push = true,
	},
	
	
	
	
		drakegun = {
			inherits = "default",
			extra_conditions = {
				damage_type = {
								"drakegun",
							},
			},
			},
			
		drakegun_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = "drakegun",
			},
			animations = { "ragdoll"},
			push = {
				distal_force = 70,
				vertical_force = 35,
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
			inherits = "default_death",
			extra_conditions = {
				damage_type = "drakegun_glance",
				},
			animations = { "ragdoll"},
			timed_status = StatusEffectNames.burning,
			push = {
				distal_force = 30,
				vertical_force = 15,
			}
		},
	
		drakegun_shot_death = {
			inherits = "default_death",
			extra_conditions = {
				damage_type = {"drakegun_shot"},
			},
			animations = {"ragdoll"},
			timed_status = StatusEffectNames.burning,
			push = {
				distal_force = 100,
				lateral_force = 0,
				vertical_force = 40,
			}
		},
			drakegun_shot_death_dismember = {
				inherits = "drakegun_shot_death",
				extra_conditions = {
					hit_zone = {"left_arm", "right_arm", "left_leg", "right_leg", "tail"},
				},
				animations = {"ragdoll"},
				timed_status = StatusEffectNames.burning,
				do_dismember = true,
				push = {
					distal_force = 100,
					lateral_force = 0,
					vertical_force = 40,
				}
			},
			drakegun_shot_death_head = {
				inherits = "drakegun_shot_death",
				extra_conditions = {
					hit_zone = {"head", "neck"},
				},
				animations = {"ragdoll"},
				flow_event = {"explode_head"},
				timed_status = StatusEffectNames.burning,
				push = {
					distal_force = 100,
					lateral_force = 0,
					vertical_force = 40,
				}
			},
	
	shield_hit = {
		extra_conditions = {
			damage_type = "shield_hit",
		},
		animations = {"hit_reaction_shield"},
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
		husk_hit_effect_name = "fx/impact_blood_beastman_02",
	},
	
	wound_tail = {
		armour_type="cloth",
		
		inherits = "wound_default",
		extra_conditions = {
			damage_type = dismembering_damage_types,
			death = false,
			hit_zone = {"tail"},
			is_critical_strike = true,
		},
		do_dismember = true,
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
	}
}

HitEffectsBeastmenGor = table.create_copy(HitEffectsBeastmenGor, HitEffectsBeastmenGor)