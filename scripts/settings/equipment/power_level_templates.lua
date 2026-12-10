PowerLevelTemplates = {
	

	critical_strike_default = {
		attack_armor_power_modifer = { 1.0, 0.75, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	
	
	
	cleave_distribution_push_default = {
		attack = 0,
		impact = 1.0,
	},
	
	armor_modifier_push_L = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 0.5 },
	},

	target_push_L = {
		attack_template = "basic_sweep_push",
		boost_curve_type = "default",
		
		power_distribution = {
			attack = 0.0,
			impact = 0.125,
		},
		damage_type = "push",
	},


	
	armor_modifier_push_M = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 0.5 },
	},
	armor_modifier_shield_push_M = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 0.75, 0.5, 1.0, 1.0 },
	},

	target_push_M = {
		attack_template = "basic_sweep_push",
		boost_curve_type = "default",
		
		power_distribution = {
			attack = 0.0,
			impact = 0.2,
		},
		damage_type = "push",
	},


	
	armor_modifier_push_H = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 0.666, 0.5, 1.0, 0.5 },
	},

	target_push_H = {
		attack_template = "basic_sweep_push",
		boost_curve_type = "default",
		
		power_distribution = {
			attack = 0.0,
			impact = 0.375,
		},
		damage_type = "push",
	},


	
	armor_modifier_push_slayer_leap = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 0.5 },
	},

	target_push_slayer_leap = {
		attack_template = "basic_sweep_push",
		boost_curve_type = "default",
		power_distribution = {
			attack = 0.0,
			impact = 0.4,
		},
		damage_type = "push",
	},


	
	armor_modifier_push_slayer_leap_impact = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 0.5 },
	},

	target_push_slayer_leap_impact = {
		attack_template = "basic_sweep_push",
		boost_curve_type = "default",
		power_distribution = {
			attack = 0.0,
			impact = 0.8,
		},
		damage_type = "push",
	},
	
	
	armor_modifier_push_Ability = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 , 0},
		impact = { 0.35, 0.5, 100.0, 0.5, 1.5, 1 },
	},

	target_push_Ability = {
		attack_template = "ability_push",
		boost_curve_type = "default",
		
		power_distribution = {
			attack = 0.0,
			impact = 1.0,
		},
		stagger_duration_modifier = 1.0,
		damage_type = "push",
	},


	
	

	critical_strike_slam_tank_L = {
		attack_armor_power_modifer = { 1.0, 0.25, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.6, 0.5, 1.0, 1.0 },
	},

	armor_modifier_slam_tank_L = {
		attack = { 1.0, 0.0, 1.0, 1.0, 0.75 },
		impact = { 1.0, 0.5, 0.5, 1.0, 0.75 },
	},

	target_settings_slam_tank_L = {
		attack_template = "blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.1,
			impact = 0.1,
		},
	},
	aoe_target_settings_slam_tank_L = {
		dead_attack_template = "blunt_fencer",
		attack_template = "blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.0,
			impact = 0.075,
		},
	},
	
	

	critical_strike_slam_tank_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},

	
	
	armor_modifier_slam_target_tank_M = {
		attack = { 1.0, 0.3, 2.0, 1.0, 0.75 },
		impact = { 1.0, 0.8, 1.0, 1.0, 2.0, 1.25 },
	},
	armor_modifier_slam_tank_M = {
		attack = { 1.0, 0.0, 1.0, 1.0, 0.75 },
		impact = { 1.0, 0.8, 1.0, 1.0, 1.5, 0.8 },
	},
	
	armor_modifier_slam_aoe_tank_M = {
		attack = { 1.0, 0.0, 0.0, 1.0, 0.75 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
	},



	
	default_target_slam_target_tank_M = {
		attack_template = "heavy_blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.20,
			impact = 0.375,
		},
	},
	
	default_target_slam_tank_M = {
		attack_template = "heavy_blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.1,
			impact = 0.3,
		},
	},
	default_target_slam_aoe_tank_M = {
		dead_attack_template = "blunt_fencer",
		attack_template = "blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.0,
			impact = 0.125,
		},
	},
	
	
	
	armor_modifier_slam_burn_target_tank_M = {
		attack = { 1.0, 0.5, 1.0, 1.0, 0.5 },
		impact = { 1.0, 0.8, 1.0, 1.0, 1.0 },
	},
	armor_modifier_slam_burn_tank_M = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.5 },
		impact = { 1.0, 0.8, 1.0, 1.0, 1.0 },
	},
	armor_modifier_slam_burn_aoe_tank_M = {
		attack = { 1.0, 0.0, 1.0, 1.0, 0.5 },
		impact = { 1.0, 0.5, 1.0, 1.0, 1.0 },
	},
	
	default_target_slam_burn_target_tank_M = {
		attack_template = "flame_blast",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.15,
			impact = 0.25,
		},
		
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
	},
	default_target_slam_burn_target_fencer_M = {
		attack_template = "flame_blast",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.25,
			impact = 0.125,
		},
		
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
	},
	
	default_target_slam_burn_tank_M = {
		attack_template = "flame_blast",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.15,
		},
		
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
	},
	
	default_target_slam_burn_fencer_M = {
		attack_template = "flame_blast",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.1,
		},
		
		dot_template_name = "burning_dot_1tick",
		dot_balefire_variant = true,
	},
	
	default_target_slam_burn_aoe_tank_M = {
		dead_attack_template = "flame_blast",
		attack_template = "blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.0,
			impact = 0.15,
		},
		
		dot_template_name = "burning_dot_1tick",
		dot_balefire_variant = true,
	},
	
	default_target_slam_burn_aoe_fencer_M = {
		dead_attack_template = "flame_blast",
		attack_template = "blunt_fencer",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.0,
			impact = 0.075,
		},
		
	},
	
	

	critical_strike_linesman_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_L = {
		attack = 0.35,
		impact = 0.20,
	},
	armor_modifier_linesman_L = {
		attack = { 1.0, 0.0, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.3, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_L = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_L = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.175,
				impact = 0.1,
			},
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.075,
			},
		},
	},
	targets_linesman_L_finesse = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.21,
				impact = 0.1,
			},
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.185,
				impact = 0.075,
			},
		},
	},
	targets_linesman_burn_L = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.175,
				impact = 0.1,
			},
			dot_template_name = "burning_dot_3tick",
			dot_balefire_variant = true,
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.075,
			},
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
		},
	},
	

	critical_strike_linesman_uppercut_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_uppercut_L = {
		attack = 0.40,
		impact = 0.25,
	},
	armor_modifier_linesman_uppercut_L = {
		attack = { 1.0, 0.0, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.3, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_uppercut_L = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_uppercut_L = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.15,
				impact = 0.075,
			},
		},
	},
	

	critical_strike_linesman_dual_L = {
		attack_armor_power_modifer = { 1.0, 0.3, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.25, 0.5, 1.0, 1.0 },
	},
	critical_strike_linesman_dual_L_swords = {
		attack_armor_power_modifer = { 1.25, 0.3, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.25, 0.5, 1.0, 1.0 },
	},
	critical_strike_linesman_dual_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.75, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_dual_L = {
		attack = 0.25,
		impact = 0.20,
	},
	armor_modifier_linesman_dual_L = {
		attack = { 1.0, 0.0, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.2, 0.5, 1.0, 1.0 },
	},
	armor_modifier_linesman_elf_L = {
		attack = { 0.8, 0.0, 2.0, 1.0, 1.0 },
		impact = { 0.75, 0.3, 0.5, 1.0, 1.0 },
	},
	armor_modifier_linesman_dual_L_swords = {
		attack = { 1.25, 0.0, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.2, 0.5, 1.0, 1.0 },
	},
	armor_modifier_linesman_dual_M = {
		attack = { 1.0, 0.25, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.25, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_dual_L = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_dual_L = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.135,
				impact = 0.075,
			},
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.09,
				impact = 0.05,
			},
		},
	},
	targets_linesman_dual_L_swords = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.135,
				impact = 0.075,
			},
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.09,
				impact = 0.05,
			},
		},
	},
	targets_linesman_dual_M = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.15,
				impact = 0.125,
			},
			armor_modifier = {
				attack = { 1.0, 0.4, 2.0, 1.0, 1.0 },
				impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
			},
		},
		[2] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.075,
			},
		},
	},
	

	critical_strike_linesman_fencer_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.1, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_fencer_L = {
		attack = 0.25,
		impact = 0.20,
	},
	armor_modifier_linesman_fencer_L = {
		attack = { 1.0, 0.0, 1.5, 1.0, 1.0 },
		impact = { 1.0, 0.1, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_fencer_L = {
		attack_template = "light_slashing_linesman_hs",
		boost_curve_type = "ninja_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_fencer_L = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 2.5,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.05,
			},
		},
	},
	
	

	critical_strike_linesman_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_M = {
		attack = 0.35,
		impact = 0.3,
	},
	armor_modifier_linesman_M = {
		attack = { 1.0, 0.0, 1.5, 1.0, 1.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_M = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_M = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.225,
				impact = 0.15,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.125,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},
	targets_linesman_M_finesse = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.225,
				impact = 0.15,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.125,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},
	targets_linesman_M_2h = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.25,
				impact = 0.15,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.22,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.18,
				impact = 0.1,
			},
		},
	},
	
	

	critical_strike_linesman_uppercut_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_uppercut_M = {
		attack = 0.45,
		impact = 0.4,
	},
	armor_modifier_linesman_uppercut_M = {
		attack = { 1.0, 0.0, 1.0, 1.0, 1.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_uppercut_M = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_uppercut_M = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.25,
				impact = 0.15,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.2,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.15,
				impact = 0.1,
			},
		},
	},
	

	cleave_distribution_linesman_executioner_M = {
		attack = 0.25,
		impact = 0.25,
	},
	
	default_target_linesman_executioner_M = {
		attack_template = "light_slashing_linesman_executioner",
		boost_curve_type = "linesman_curve",
		
		boost_curve_coefficient_headshot = 0.25,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_executioner_M = {
		[1] = {
			attack_template = "slashing_linesman_executioner",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 4.0,
			
			power_distribution = {
				attack = 0.20,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "slashing_linesman_executioner",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 3.0,
			
			power_distribution = {
				attack = 0.15,
				impact = 0.175,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman_executioner",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 2.5,
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},
	targets_linesman_spear_M = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 4.0,
			
			power_distribution = {
				attack = 0.175,
				impact = 0.2,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 3.0,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.175,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 2.5,
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},
	

	cleave_distribution_linesman_executioner_H = {
		attack = 0.40,
		impact = 0.30,
	},
	
	default_target_linesman_executioner_H = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		boost_curve_coefficient_headshot = 0.25,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_executioner_H = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.275,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.2,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.15,
				impact = 0.1,
			},
		},
	},
	
	

	critical_strike_linesman_H = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_linesman_H = {
		attack = 0.75,
		impact = 0.40,
	},
	armor_modifier_linesman_H = {
		attack = { 1.0, 0.3, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},
	default_target_linesman_H = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		boost_curve_coefficient_headshot = 0.25,
		
		power_distribution = {
			attack = 0.1,
			impact = 0.05,
		},
	},
	default_target_linesman_burn_H = {
		attack_template = "light_burning_linesman",
		boost_curve_type = "linesman_curve",
		
		boost_curve_coefficient_headshot = 0.25,
		dot_template_name = "burning_dot_1tick",
		dot_balefire_variant = true,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	targets_linesman_H = {
		[1] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.5,
				impact = 0.275,
			},
		},
		[2] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.35,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.25,
				impact = 0.1,
			},
		},
		[4] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",

			power_distribution = {
				attack = 0.18,
				impact = 0.075,
			},
		},
	},
	targets_linesman_polearm_H = {
		[1] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.325,
				impact = 0.25,
			},
			armor_modifier = {
				attack = { 1.0, 0.5, 1.5, 1.0, 0.75 },
				impact = { 0.9, 0.5, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,
			
			power_distribution = {
				attack = 0.25,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.15,
				impact = 0.1,
			},
		},
		[4] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			power_distribution = {
				attack = 0.125,
				impact = 0.075,
			},
		},
	},
	targets_linesman_burn_H = {
		[1] = {
			attack_template = "burning_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 2.0,
			boost_curve_coefficient_headshot = 1.0,

			dot_template_name = "burning_dot_3tick",
			dot_balefire_variant = true,
			
			power_distribution = {
				attack = 0.45,
				impact = 0.275,
			},
		},
		[2] = {
			attack_template = "burning_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.0,

			dot_template_name = "burning_dot_3tick",
			dot_balefire_variant = true,
			
			power_distribution = {
				attack = 0.25,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "burning_linesman",
			boost_curve_type = "linesman_curve",
			dot_template_name = "burning_dot_3tick",
			dot_balefire_variant = true,
			
			power_distribution = {
				attack = 0.15,
				impact = 0.1,
			},
		},
		[4] = {
			attack_template = "burning_linesman",
			boost_curve_type = "linesman_curve",
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.075,
			},
		},
	},
		


	critical_strike_axe_linesman_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	cleave_distribution_axe_linesman_L = {
		attack = 0.25,
		impact = 0.2,
	},
	armor_modifier_axe_linesman_L = {
		attack = { 0.9, 0.0, 1.5, 1.0, 0.75 },
		impact = { 0.9, 0.25, 1.0, 1.0, 0.75 },
	},
	default_target_axe_linesman_L = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		

		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	targets_axe_linesman_L = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.195,
				impact = 0.125,
			},
			armor_modifier = {
				attack = { 1.0, 0.25, 1.5, 1.0, 0.75, 0.0 },
				impact = { 0.9, 0.25, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.125,
				impact = 0.1,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.08,
			},
		},
	},


	critical_strike_axe_linesman_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	cleave_distribution_axe_linesman_M = {
		attack = 0.275,
		impact = 0.25,
	},
	armor_modifier_axe_linesman_M = {
		attack = { 0.9, 0.0, 1.5, 1.0, 0.75 },
		impact = { 0.9, 0.5, 1.0, 1.0, 0.75 },
	},
	default_target_axe_linesman_M = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		

		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	targets_axe_linesman_M = {
		[1] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 1.5,
			
			
			power_distribution = {
				attack = 0.25,
				impact = 0.2,
			},
			armor_modifier = {
				attack = { 1.0, 0.3, 1.5, 1.0, 0.75 },
				impact = { 0.9, 0.75, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.10,
				impact = 0.10,
			},
		},
	},
	targets_axe_linesman_M_1h = {
		[1] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 2.0,
			
			
			power_distribution = {
				attack = 0.275,
				impact = 0.2,
			},
			armor_modifier = {
				attack = { 1.0, 0.5, 1.5, 1.0, 0.75 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.10,
				impact = 0.10,
			},
		},
	},
	targets_axe_linesman_M_dual = {
		[1] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 1.5,
			
			
			power_distribution = {
				attack = 0.225,
				impact = 0.2,
			},
			armor_modifier = {
				attack = { 1.0, 0.5, 1.5, 1.0, 0.75 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.10,
				impact = 0.10,
			},
		},
	},
	


	critical_strike_axe_linesman_H = {
		attack_armor_power_modifer = { 1.0, 0.75, 2.0, 1.0, 1.0, 0.75 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	cleave_distribution_axe_linesman_H = {
		attack = 0.35,
		impact = 0.35,
	},
	armor_modifier_axe_linesman_H = {
		attack = { 0.9, 0.0, 1.5, 1.0, 0.75, 0.0 },
		impact = { 0.9, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},
	default_target_axe_linesman_H = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
			boost_curve_coefficient_headshot = 0.75,
		
		power_distribution = {
			attack = 0.10,
			impact = 0.125,
		},
	},
	targets_axe_linesman_H = {
		[1] = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 0.75,
			
			power_distribution = {
				attack = 0.45,
				impact = 0.5,
			},
			armor_modifier = {
				attack = { 0.9, 0.75, 2.0, 1.0, 0.75 },
				impact = { 0.9, 0.75, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 0.75,
			
			power_distribution = {
				attack = 0.25,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 0.75,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.125,
			},
		},
	},

	
	

	cleave_distribution_smiter_default = {
		attack = 0.075,
		impact = 0.075,
	},
	cleave_distribution_smiter_fencer = {
		attack = 0.1,
		impact = 0.1,
	},

	

	critical_strike_smiter_L = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	critical_strike_pointy_smiter_L = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	critical_strike_smiter_L_dual_light = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	armor_modifier_smiter_L = {
		attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},
	armor_modifier_pointy_smiter_L = {
		attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
		impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
	},
	armor_modifier_smiter_L_dual_light = {
		attack = { 1.0, 0.4, 2.5, 1.0, 0.75 },
		impact = { 0.75, 0.5, 1.0, 1.0, 0.75 },
	},
	default_target_smiter_L = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		
		power_distribution = {
			attack = 0.25,
			impact = 0.175,
		},
	},
	default_target_smiter_L_finesse = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 2.0,
		
		power_distribution = {
			attack = 0.25,
			impact = 0.175,
		},
	},

	light_slashing_smiter_diag_1h = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 1.5, 
		
		power_distribution = {
			attack = 0.25,
			impact = 0.175,
		},
	},

	default_target_pointy_smiter_L = {
		attack_template = "blunt_smiter",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.175,
			impact = 0.1,
		},
	},
	default_target_smiter_L_dual_heavy = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 1.6, 
		
		power_distribution = {
			attack = 0.225,
			impact = 0.15,
		},
	},
	default_target_smiter_L_dual_light = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 2,
		
			
		
		power_distribution = {
			attack = 0.225,
			impact = 0.125,
		},
	},

	targets_smiter_L = {
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
	},

	targets_smiter_L_finesse = {
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			boost_curve_coefficient_headshot = 2.0,
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
	},

	
	critical_strike_smiter_M_2h = {
		attack_armor_power_modifer = { 1.25, 0.8, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	
	critical_strike_smiter_M = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
	},

	armor_modifier_smiter_M = {
		attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
		impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
	},
	
	armor_modifier_pointy_smiter_M = {
		attack = { 1.0, 0.9, 2.0, 1.0, 1.0, 0.9 },
		impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
	},
	
	default_target_smiter_M = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient = 2.0,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},

	default_target_slashing_smiter_burn_M = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		boost_curve_coefficient = 2.0,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},

	default_target_slashing_smiter_finesse = {
		attack_template = "slashing_smiter",
		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient = 2.0,
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},

	default_target_smiter_burn_M = {
		attack_template = "burning_smiter",

		boost_curve_type = "smiter_curve",
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		power_distribution = {
			attack = 0.325,
			impact = 0.15,
		},
	},
	default_target_smiter_burn_H = {
		attack_template = "burning_smiter",

		boost_curve_type = "smiter_curve",
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		power_distribution = {
			attack = 0.25,
			impact = 0.95,
		},
	},
	default_target_smiter_burn_H_charged = {
		attack_template = "burning_smiter",

		boost_curve_type = "smiter_curve",
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		power_distribution = {
			attack = 0.45,
			impact = 0.35,
		},
	},
	
	default_target_burning_stab_smiter_M = {
		attack_template = "flame_blast",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		power_distribution = {
			attack = 0.275,
			impact = 0.125,
		},
	},
	
	default_target_smiter_M_2H = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		
		armor_modifier = {
			attack = { 1.25, 0.8, 2.5, 1.0, 0.75 },
			impact = { 1.0, 0.8, 1.0, 1.0, 0.75 },
		},
		
		power_distribution = {
			attack = 0.325,
			impact = 0.2,
		},
	},
	
	targets_smiter_M = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
		
	},


	
	critical_strike_smiter_H = {
		attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	
	critical_strike_smiter_executioner_H = {
		attack_armor_power_modifer = { 1.0, 1.0, 1.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	
	critical_strike_smiter_glaive_H = {
		 attack_armor_power_modifer = { 1.0, 1.0, 1.5, 1.0, 1.0 },
		 impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	armor_modifier_smiter_H = {
		attack = { 1.0, 0.5, 1.5, 1.0, 0.75 },
		impact = { 1.0, 1.0, 1.0, 1.0, 0.75 },
	},
	armor_modifier_smiter_pick_H_charged = {
		attack = { 1.0, 0.85, 1.5, 1.0, 0.75 },
		impact = { 1.0, 1.0, 1.0, 1.0, 0.75 },
	},

	critical_strike_blunt_smiter_2h_hammer_H = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	armor_modifier_blunt_smiter_2h_hammer_H = {
		attack = { 1.0, 0.8, 2.0, 1.0, 0.75, 1.0 },
		impact = { 1.0, 0.8, 1.0, 1.0, 0.75 },
	},
	
	default_target_smiter_H = {
		attack_template = "heavy_slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 0.75,
		boost_curve_coefficient = 0.75,
		
		power_distribution = {
			attack = 0.65,
			impact = 0.25,
		},
	},
	default_target_smiter_executioner_H = {
		attack_template = "heavy_slashing_smiter_hs_executioner",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient =1.0,
		boost_curve_coefficient_headshot = 1.5,
		
		armor_modifier = {
			attack = { 1.0, 0.85, 1.5, 1.0, 0.75 },
			impact = { 1.0, 1.0, 1.0, 1.0, 1.25 },
		},
		
		power_distribution = {
			attack = 0.65,
			impact = 0.275,
		},
	},
	default_target_smiter_glaive_H = {
		attack_template = "heavy_slashing_smiter_hs",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient = 1.0,
		boost_curve_coefficient_headshot = 1.25,
		
		armor_modifier = {
			attack = { 1.0, 0.75, 1.5, 1.0, 0.75 },
			impact = { 1.0, 1.0, 1.0, 1.0, 0.75 },
		},
		
		power_distribution = {
			attack = 0.65,
			impact = 0.225,
		},
	},
	default_target_smiter_H_charged = {
		attack_template = "heavy_blunt_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient = 0.5,
		boost_curve_coefficient_headshot = 1.0,
		
		power_distribution = {
			attack = 1.2,
			impact = 0.5,
		},
	},
	targets_smiter_H = {
		[2] = {
			attack_template = "stab_smiter",

			boost_curve_type = "smiter_curve",
			
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
		
	},

	
	critical_strike_stab_smiter_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	critical_strike_stab_smiter_L_swords = {
		attack_armor_power_modifer = { 1.0, 0.7, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	armor_modifier_stab_smiter_L = {
		attack = { 1.0, 0.25, 1.5, 1.0, 0.75 },
		impact = { 1.0, 0.25, 1.0, 1.0, 0.75 },
	},

	armor_modifier_stab_smiter_L_swords = {
		attack = { 1.0, 0.45, 1.5, 1.0, 0.75 },
		impact = { 1.0, 0.25, 1.0, 1.0, 0.75 },
	},
	armor_modifier_burning_punch_smiter_L = {
		attack = { 1.0, 0.5, 1.5, 1.0, 0.75 },
		impact = { 1.0, 1.25, 1.0, 1.0, 0.75 },
	},
	
	default_target_stab_smiter_L = {
		attack_template = "stab_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient = 0.75,
		boost_curve_coefficient_headshot = 2.0,
		
		power_distribution = {
			attack = 0.1,
			impact = 0.075,
		},
	},
	
	targets_stab_smiter_L = {
		[1] = {
			attack_template = "stab_smiter",

			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
			
			armor_modifier = {
				attack = { 1.0, 0.5, 1.5, 1.0, 0.75 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
		
	},
	
	targets_stab_smiter_L_swords = {
		[1] = {
			attack_template = "stab_smiter",

			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
			
			armor_modifier = {
				attack = { 1.0, 0.7, 1.5, 1.0, 0.75 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
		
	},
	targets_blunt_smiter_stab_L = {
		[1] = {
			attack_template = "stab_smiter",

			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
			
			armor_modifier = {
				attack = { 1.0, 0.75, 1.5, 1.0, 0.75 },
				impact = { 1.0, 0.75, 1.0, 1.0, 1.5 },
			},
			
			power_distribution = {
				attack = 0.2,
				impact = 0.175,
			},
		},
		
	},
	
	targets_burning_stab_smiter_L = {
		[1] = {
			attack_template = "burning_stab_fencer",

			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
	},
	
	targets_burning_punch_smiter_L = {
		[1] = {
			attack_template = "burning_stab_fencer",

			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 1.5,
			dot_template_name = "burning_dot_3tick",
			dot_balefire_variant = true,
			
			power_distribution = {
				attack = 0.2,
				impact = 0.2,
			},
		},
	},
	
	targets_stab_dual_smiter_L = {
		[1] = {
			attack_template = "stab_smiter",

			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 1.5,
			boost_curve_coefficient_headshot = 2.0,
			
			armor_modifier = {
				attack = { 1.0, 0.8, 2.5, 1.0, 0.75 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.24,
				impact = 0.1,
			},
		},
	},

	
	critical_strike_stab_smiter_M = {
		attack_armor_power_modifer = { 1.0, 0.4, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	
	critical_strike_stab_smiter_M_1h = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	critical_strike_stab_dual_smiter_L_dagger = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.5, 1.0, 1.0},
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0},
	},

	armor_modifier_stab_smiter_M = {
		attack = { 1.0, 0.25, 2.25, 1.0, 0.75 },
		impact = { 1.0, 0.75, 1.0, 1.0, 0.75 },
	},
	default_target_stab_smiter_M = {
		attack_template = "stab_smiter",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient = 1.0,
		boost_curve_coefficient_headshot = 2.0,
		
		power_distribution = {
			attack = 0.2,
			impact = 0.125,
		},
	},
	default_target_stab_smiter_M_elf = {
		attack_template = "stab_smiter",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient = 1.0,
		boost_curve_coefficient_headshot = 2.0,
		
		power_distribution = {
			attack = 0.25,
			impact = 0.125,
		},
	},
	default_target_spear_stab_smiter_M = {
		attack_template = "stab_smiter",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient = 1.0,
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
	},
	
	armor_modifier_stab_smiter_M_1h = {
		attack = { 1.0, 0.75, 2.25, 1.0, 0.75 },
		impact = { 1.0, 1.0, 1.0, 1.0, 0.75 },
	},
	
	default_target_stab_smiter_M_1h = {
		attack_template = "stab_smiter",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient = 1.0,
		boost_curve_coefficient_headshot = 2.0,
		
		power_distribution = {
			attack = 0.3,
			impact = 0.175,
		},
	},
	
	targets_stab_smiter_M = {
		[2] = {
			attack_template = "stab_smiter",

			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1.0,
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.1,
			},
		},
		
	},

	
	critical_strike_stab_smiter_H = {
		attack_armor_power_modifer = { 1.0, 0.65, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	critical_strike_stab_smiter_polearm_H = {
		attack_armor_power_modifer = { 1.0, 0.4, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	critical_strike_stab_smiter_heavy_polearm_H = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	armor_modifier_stab_smiter_H = {
		attack = { 1.0, 0.3, 2.0, 1.0, 0.75 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
	},
	default_target_stab_smiter_H = {
		attack_template = "heavy_stab_smiter",

		boost_curve_type = "ninja_curve",
		boost_curve_coefficient = 0.75,
		boost_curve_coefficient_headshot = 1.0,
		
		power_distribution = {
			attack = 0.2,
			impact = 0.15,
		},
	},
	targets_stab_smiter_H = {
		[1] = {
			armor_modifier = {
				attack = { 1.0, 0.65, 2.0, 1.0, 0.75 },
				impact = { 1.0, 0.65, 1.0, 1.0, 0.75 },
			},
			
			attack_template = "heavy_stab_smiter",

			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.45,
				impact = 0.25,
			},
		},
		
	},
	targets_stab_smiter_polearm_H = {
		[1] = {
			armor_modifier = {
				attack = { 1.0, 0.45, 2.0, 1.0, 0.75 },
				impact = { 1.0, 0.65, 1.0, 1.0, 0.75 },
			},
			attack_template = "heavy_stab_smiter",

			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.45,
				impact = 0.25,
			},
		},
		
	},
	
	

	
	critical_strike_fencer_stab_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	armor_modifier_fencer_stab_L = {
		attack = { 1.0, 0.0, 1.5, 1.0, 0.75 },
		impact = { 1.0, 0.1, 0.5, 1.0, 0.75 },
	},
	armor_modifier_fencer_stab_L_AP = {
		attack = { 1.0, 0.25, 1.5, 1.0, 0.75 },
		impact = { 1.0, 0.1, 0.5, 1.0, 0.75 },
	},
	default_target_fencer_stab_L = {
		attack_template = "light_stab_smiter",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 3,
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	targets_fencer_stab_L = {
		[1] = {
			attack_template = "light_stab_smiter",

			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 3,
			
			dot_template_name = "weapon_bleed_dot_dagger",
			dot_balefire_variant = true,
					
			power_distribution = {
				attack = 0.12,
				impact = 0.08,
			},
		},
	},


	default_target_maidenguard_dash_ability = {
		attack_template = "light_stab_smiter",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 3,
		
		power_distribution = {
			attack = 0.0,
			impact = 0.125,
		},
	},

	default_target_maidenguard_dash_ability_bleed = {
		attack_template = "light_stab_smiter",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 3,
		
		dot_template_name = "weapon_bleed_dot_maidenguard",
		
		power_distribution = {
			attack = 0.0,
			impact = 0.125,
		},
	},
	
	
	critical_strike_fencer_stab_M = {
		attack_armor_power_modifer = { 1.0, 0.75, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	armor_modifier_fencer_stab_M = {
		attack = { 1.0, 0.4, 1.5, 1.0, 1.0, 0.25 },
		impact = { 1.0, 0.25, 0.5, 1.0, 1.0, 0.25 },
	},
	default_target_fencer_stab_M = {
		attack_template = "stab_smiter",

		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient_headshot = 2.5,
		
		power_distribution = {
			attack = 0.29,
			impact = 0.075,
		},
	},
	default_target_fencer_stab_M_charged = {
		attack_template = "stab_smiter",

		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient_headshot = 2.5,
		
		power_distribution = {
			attack = 0.55,
			impact = 0.125,
		},
	},
	targets_fencer_stab_M = {
		
	},


	
	
	critical_strike_tank_L = {
		attack_armor_power_modifer = { 1.0, 0.25, 1.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.00, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_tank_L = {
		attack = 0.2,
		impact = 0.6,
	},
	
	cleave_distribution_tank_dual_L = {
		attack = 0.2,
		impact = 0.4,
	},

	armor_modifier_tank_L = {
		attack = { 1.0, 0, 1.0, 1.0, 1.0 },
		impact = { 1.0, 1, 0.5, 1.0, 1.0 },
	},

	default_target_tank_L = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.15,
		},
	},
	
	targets_tank_L = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			
			
			power_distribution = {
				attack = 0.175,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.175,
			},
		},
	},
	default_target_tank_dual_L = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.1,
		},
	},
	
	targets_tank_dual_L = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.2,
			},
		},
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.175,
			},
		},
	},
	
	
	critical_strike_tank_spiked_L = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.00, 0.5, 1.0, 1.0 },
	},

	cleave_distribution_tank_spiked_L = {
		attack = 0.25,
		impact = 0.25,
	},

	armor_modifier_tank_spiked_L = {
		attack = { 1.0, 0.25, 1.5, 1.0, 1.0 },
		impact = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},

	default_target_tank_spiked_L = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	
	targets_tank_spiked_L = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.125,
			},
		},
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
		},
	},


	
	critical_strike_tank_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},
	armor_modifier_tank_M = {
		attack = { 1.0, 0.2, 1.0, 1.0, 0.75 },
		impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
	},
	armor_modifier_tank_M_1h = {
		attack = { 1.0, 0.35, 1.0, 1.0, 0.75 },
		impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
	},

	cleave_distribution_tank_M = {
		attack = 0.3,
		impact = 0.8,
	},
	
	default_target_tank_M = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.05,
		},
	},
	targets_tank_M = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient_headshot = 1.0,
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.2,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
		},
	},
	targets_tank_M_1h = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient_headshot = 1.0,
			
			
			armor_modifier = {
				attack = { 1.0, 0.5, 1.0, 1.0, 0.75 },
				impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.3,
				impact = 0.2,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
		},
	},
	targets_tank_M_1h_finesse = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient_headshot = 2.0,
			
			
			armor_modifier = {

				attack = { 1.0, 0.6, 1.75, 1.0, 0.75 }, 
				impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.32,
				impact = 0.2,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			boost_curve_coefficient_headshot = 2.0,
			
			power_distribution = {
				attack = 0.18,
				impact = 0.18,
			},

		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.15,
			},
		},
	},
	targets_tank_M_dual = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient_headshot = 1.0,
			
			
			armor_modifier = {
				attack = { 1.0, 0.5, 1.0, 1.0, 0.75 },
				impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.225,
				impact = 0.175,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
		},
	},

	
	critical_strike_burning_tank_M = {
		attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 1.5 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.5, 1.0, 1.5 },
	},
	armor_modifier_burning_tank_M = {
		attack = { 1.0, 0.5, 1.5, 1.0, 1.5 },
		impact = { 1.0, 1, 1.5, 1.0, 1.5 },
	},

	cleave_distribution_burning_tank_M = {
		attack = 0.2,
		impact = 0.5,
	},
	default_target_burning_tank_M = {
		attack_template = "burning_tank",
		boost_curve_type = "tank_curve",
		boost_curve_coefficient = 0.3,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.15,
		},
		dot_template_name = "burning_dot_1tick",
		dot_balefire_variant = true,
	},
	targets_burning_tank_M = {
		[1] = {
			attack_template = "burning_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient = 0.3,
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.3,
			},
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
		},
		[2] = {
			attack_template = "burning_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient = 0.3,
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.2,
			},
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
		},
	},
	
			
	
	
	
	
	critical_strike_tank_spiked_M = {
		attack_armor_power_modifer = { 1.3, 1.0, 1.3, 1.3, 1.3 },
		impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},
	armor_modifier_tank_spiked_M = {
		attack = { 1.3, 0.8, 1.3, 1.3, 1 },
		impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
	},

	cleave_distribution_tank_spiked_M = {
		attack = 0.6,
		impact = 0.65,
	},
	default_target_tank_spiked_M = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
			
		stagger_duration_modifier = 1.5,
		
		power_distribution = {
			attack = 0.05,
			impact = 0.05,
		},
	},
	targets_tank_spiked_M = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			stagger_duration_modifier = 1.5,
			
			power_distribution = {
				attack = 0.3,
				impact = 0.3,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			stagger_duration_modifier = 1.5,
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			stagger_duration_modifier = 1.5,
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
		},
	},
	
	
	
	critical_strike_tank_H = {
		attack_armor_power_modifer = { 1.0, 0.6, 2, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	armor_modifier_tank_H = {
		attack = { 1.0, 0.0, 1.5, 1.0, 0.75 },
		impact = { 1.0, 1, 1.0, 1.0, 0.75 },
	},

	cleave_distribution_tank_H = {
		attack = 0.3,
		impact = 0.8,
	},
	default_target_tank_H = {
		attack_template = "blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.125,
		},
	},
	targets_tank_H = {
		[1] = {
			attack_template = "heavy_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.275,
				impact = 0.3,
			},
			armor_modifier = {
				attack = { 1.0, 0.5, 2.0, 1.0, 0.75 },
				impact = { 1.5, 1, 1.0, 1.0, 0.75 },
			},
		},
		[2] = {
			attack_template = "heavy_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.15,
				impact = 0.225,
			},
		},
		[3] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.2,
			},
		},
	},
	
	
	armor_modifier_markus_knight_charge = {
		attack = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		impact = { 1.0, 1, 100.0, 1.0, 1.0 },
	},

	cleave_distribution_markus_knight_charge = {
		attack = 2.0,
		impact = 2.0,
	},
	
	default_target_markus_knight_charge = {
		attack_template = "shield_slam",
		boost_curve_type = "tank_curve",
		
		power_distribution = {
			attack = 0.0,
			impact = 10.0,
		},
	},











	
	
	
	
	
	
	

	
	sword_1h_light_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	sword_1h_light_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	sword_1h_light_smiter_vertical_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	sword_1h_light_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 3.0,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	sword_1h_light_smiter_vertical_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			boost_curve_coefficient_headshot = 3.0,
			
			
			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.25,
				impact = 0.175,
			},
		},
	},








	
	
	
	
	
	
	


	
	axe_1h_light_smiter_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	
	axe_1h_light_smiter_diag_cleave_distribution= {
		attack = 0.15,
		impact = 0.15,
	},

	
	axe_1h_light_smiter_horizontal_cleave_distribution = {
		attack = 0.2,
		impact = 0.2,
	},

	
	axe_1h_light_smiter_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	axe_1h_light_smiter_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	axe_1h_light_smiter_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			
			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.8 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.25,
				impact = 0.175,
			},
		},
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			
			armor_modifier = {
				attack = { 1.25, 0.45, 2.0, 1.0, 0.75 },
				impact = { 0.9, 0.4, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.15,
				impact = 0.125,
			},
		},
	},


	

	axe_1h_heavy_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_1h_heavy_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	axe_1h_heavy_smiter_vertical_armor_modifier = {
		attack = { 1.0, 0.95, 2.5, 1.0, 0.75, 1.1 },
		impact = { 1.0, 0.95, 1.0, 1.0, 0.75 },
	},

	axe_1h_heavy_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",
		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient = 2.0,
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},
	axe_1h_heavy_smiter_vertical_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},


	
	axe_1h_light_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_1h_light_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	axe_1h_light_smiter_vertical_armor_modifier = {
		attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},

	axe_1h_light_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 1.75, 
		
		power_distribution = {
			attack = 0.3,
			impact = 0.175,
		},
	},
	axe_1h_light_smiter_vertical_targets = {
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
	},


	
	
	
	
	
	


	
	axe_shield_light_smiter_diag_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_shield_light_smiter_diag_cleave_distribution = {
		attack = 0.15,
		impact = 0.15,
	},

	axe_shield_light_smiter_diag_armor_modifier= {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	axe_shield_light_smiter_diag_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	axe_shield_light_smiter_diag_targets_smiter = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			

			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.25,
				impact = 0.175,
			},
		},
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.25, 0.45, 2.0, 1.0, 0.75 },
				impact = { 0.9, 0.4, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.15,
				impact = 0.125,
			},
		},
	},

	
	axe_shield_light_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_shield_light_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	axe_shield_light_smiter_vertical_armor_modifier = {
		attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},

	axe_shield_light_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.25,
			impact = 0.175,
		},
	},
	axe_shield_light_smiter_vertical_targets_smiter = {
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
	},


	
	axe_shield_heavy_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.8, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_shield_heavy_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	axe_shield_heavy_smiter_vertical_armor_modifier = {
		attack = { 1.0, 0.95, 1.75, 1.0, 0.75 },
		impact = { 1.0, 0.95, 1.0, 1.0, 0.75 },
	},

	axe_shield_heavy_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient = 2.0,
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},
	aaxe_shield_heavy_smiter_vertical_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
		
	},


	
	
	
	
	
	


	
	pickaxe_medium_tank_diag_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},
	
	pickaxe_medium_tank_diag_cleave_distribution = {
		attack = 0.3,
		impact = 0.8,
	},

	pickaxe_medium_tank_diag_armor_modifier = {
		attack = { 1.0, 0.6, 1.0, 1.0, 0.75 },
		impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
	},
	
	pickaxe_medium_tank_diag_default_target = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.05,
		},
	},
	pickaxe_medium_tank_diag_targets = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient_headshot = 1.0,
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.2,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.15,
			},
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
		},
	},


	
	pickaxe_heavy_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.75, 1.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	pickaxe_heavy_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	pickaxe_heavy_smiter_vertical_armor_modifier = {
		attack = { 1.0, 0.75, 1.5, 1.0, 0.75, 0.9 },
		impact = { 1.0, 1.0, 1.0, 1.0, 0.75, 0.9 },
	},

	pickaxe_heavy_smiter_vertical_default_target = {
		attack_template = "heavy_blunt_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 0.75,
		boost_curve_coefficient = 0.75,
		
		power_distribution = {
			attack = 0.65,
			impact = 0.35,
		},
	},
	pickaxe_heavy_smiter_vertical_targets = {
		[2] = {
			attack_template = "heavy_blunt_smiter",

			boost_curve_type = "smiter_curve",
			
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
	},
	
	

	
	pickaxe_heavy_linesman_horizontal_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.75, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},
	
	pickaxe_heavy_linesman_horizontal_cleave_distribution = {
		attack = 0.35,
		impact = 0.35,
	},

	pickaxe_heavy_linesman_horizontal_armor_modifier = {
		attack = { 1.0, 0.6, 1.0, 1.0, 0.75 },
		impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
	},
	
	pickaxe_heavy_linesman_horizontal_default_target = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "linesman_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.075,
		},
	},
	pickaxe_heavy_linesman_horizontal_targets = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient_headshot = 1.0,
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.3,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "linesman_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.2,
			},
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "linesman_curve",
			
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.15,
			},
		},
	},
	
	


	
	pickaxe_heavy_smiter_vertical_charged_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.75, 1.5, 1.0, 1.0, 0.85 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	pickaxe_heavy_smiter_vertical_charged_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	pickaxe_heavy_smiter_vertical_charged_armor_modifier = {
		attack = { 1.0, 0.95, 1.5, 1.0, 0.75 },
		impact = { 1.0, 1.0, 1.0, 1.0, 0.75 },
	},

	pickaxe_heavy_smiter_vertical_charged_default_target = {
		attack_template = "heavy_blunt_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient = 0.5,
		boost_curve_coefficient_headshot = 1.0,
		
		power_distribution = {
			attack = 1.2,
			impact = 0.5,
		},
	},
	pickaxe_heavy_smiter_vertical_charged_targets_smiter = {
		[2] = {
			attack_template = "stab_smiter",

			boost_curve_type = "smiter_curve",
			
			
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
		
	},


	
	pickaxe_medium_smiter_horizontal_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
	},

	pickaxe_medium_smiter_horizontal_cleave_distribution = {
		attack = 0.2,
		impact = 0.2,
	},
	
	pickaxe_medium_smiter_horizontal_armor_modifier = {
		attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
		impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
	},
	
	pickaxe_medium_smiter_horizontal_default_target = {
		attack_template = "blunt_tank",
		boost_curve_type = "smiter_curve",
		
		
		power_distribution = {
			attack = 0.1,
			impact = 0.1,
		},
	},
	pickaxe_medium_smiter_horizontal_targets = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient = 2.0,

			armor_modifier = {
				attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
				impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.5,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			

			armor_modifier = {
				attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
				impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
			},
			
			power_distribution = {
				attack = 0.2,
				impact = 0.2,
			},
		},
	},









	
	
	
	
	
	


	
	elven_axe_light_smiter_horizontal_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	elven_axe_light_smiter_horizontal_cleave_distribution = {
		attack = 0.15,
		impact = 0.15,
	},
	elven_axe_light_smiter_horizontal_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	elven_axe_light_smiter_horizontal_default_target = {
		attack_template = "slashing_smiter",
		boost_curve_type = "smiter_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	elven_axe_light_smiter_horizontal_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.25,
				impact = 0.175,
			},
		},
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			armor_modifier = {
				attack = { 1.25, 0.45, 2.0, 1.0, 0.75 },
				impact = { 0.9, 0.4, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.1,
				impact = 0.125,
			},
		},
	},


	
	elven_axe_light_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	elven_axe_light_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},
	elven_axe_light_smiter_vertical_armor_modifier = {
		attack = { 1.25, 0.85, 2.5, 1.0, 0.75, 0.9 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},

	elven_axe_light_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 2.0,

		
		power_distribution = {
			attack = 0.25,
			impact = 0.175,
		},
	},
	elven_axe_light_smiter_vertical_targets = {
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			boost_curve_coefficient_headshot = 2.0,
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
	},
	

	
	elven_axe_heavy_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	elven_axe_heavy_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	elven_axe_heavy_smiter_vertical_armor_modifier = {
		attack = { 1.0, 0.95, 2.5, 1.0, 0.75, 1.1 },
		impact = { 1.0, 0.95, 1.0, 1.0, 0.75 },
	},

	elven_axe_heavy_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",
		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient = 2.0,
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},
	elven_axe_heavy_smiter_vertical_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
		
	},
	

	
	elven_axe_light_tank_diag_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	elven_axe_light_tank_diag_cleave_distribution = {
		attack = 0.3,
		impact = 0.3,
	},

	elven_axe_light_tank_diag_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	elven_axe_light_tank_diag_default_target = {
		attack_template = "slashing_smiter",
		
		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 1,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	elven_axe_light_tank_diag_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient_headshot = 1, 
			
			
			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.175,
				impact = 0.175,
			},
		},
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient_headshot = 1, 
			
			
			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.1,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient_headshot = 1, 
			
			
			armor_modifier = {
				attack = { 1.15, 0.45, 2, 1.0, 0.75, 0.6 },
				impact = { 0.9, 0.4, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.085,
				impact = 0.1,
			},
		},
	},

	
	
	
	
	
	


	
	elven_2h_sword_heavy_linesman_horizontal_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	elven_2h_sword_heavy_linesman_horizontal_cleave_distribution = {
		attack = 0.75,
		impact = 0.40,
	},
	
	elven_2h_sword_heavy_linesman_horizontal_armor_modifier= {
		attack = { 1.0, 0.3, 2.0, 1.0, 1.0 },
		impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	elven_2h_sword_heavy_linesman_horizontal_default_target = {
		attack_template = "light_slashing_linesman",
		boost_curve_type = "linesman_curve",
		
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	elven_2h_sword_heavy_linesman_horizontal_targets_linesman = {
		[1] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			
			
			power_distribution = {
				attack = 0.35,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.275,
				impact = 0.125,
			},
		},
		[3] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.1,
			},
		},
		[4] = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
			power_distribution = {
				attack = 0.125,
				impact = 0.075,
			},
		},
	},
	







	
	
	
	
	
	


	
	axe_falchion_light_smiter_horizontal_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_falchion_light_smiter_horizontal_cleave_distribution = {
		attack = 0.15,
		impact = 0.15,
	},

	axe_falchion_light_smiter_horizontal_armor_modifier= {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	axe_falchion_light_smiter_horizontal_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	axe_falchion_light_smiter_horizontal_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
				impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
			},
			power_distribution = {
				attack = 0.25,
				impact = 0.175,
			},
		},
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.15,
				impact = 0.125,
			},
		},
	},


	
	axe_falcion_heavy_smiter_vertical_right_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	axe_falcion_heavy_smiter_vertical_right_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	axe_falcion_heavy_smiter_vertical_right_armor_modifier = {
		attack = { 1.25, 0.45, 2.5, 1.0, 0.75, 0.6 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},

	axe_falcion_heavy_smiter_vertical_right_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient_headshot = 1.6, 
		
		power_distribution = {
			attack = 0.225,
			impact = 0.15,
		},
	},
	axe_falcion_heavy_smiter_vertical_right_targets_smiter = {
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
				impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
			},
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
	},








	
	
	
	
	
	

	
	
	dagger_1h_light_linesman_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.1, 0.5, 1.0, 1.0 },
	},

	dagger_1h_light_linesman_cleave_distribution = {
		attack = 0.26,
		impact = 0.2,
	},

	dagger_1h_light_linesman_armor_modifier = {
		attack = { 1.0, 0.0, 1.5, 1.0, 1.0 },
		impact = { 1.0, 0.1, 0.5, 1.0, 1.0 },
	},

	dagger_1h_light_linesman_default_target = {
		attack_template = "light_slashing_linesman_hs",
		boost_curve_type = "ninja_curve",
		
		power_distribution = {
			attack = 0.075,
			impact = 0.05,
		},
	},
	dagger_1h_light_linesman_targets = {
		[1] = {
			attack_template = "light_slashing_linesman_hs",
			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 2.5,
			
			power_distribution = {
				attack = 0.125,
				impact = 0.05,
			},
		},
	},

	
	
	dagger_1h_light_smiter_stab_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
	},

	dagger_1h_light_smiter_stab_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	dagger_1h_light_smiter_stab_armor_modifier = {
		attack = { 1.0, 0.25, 1.5, 1.0, 0.75 },
		impact = { 1.0, 0.1, 0.5, 1.0, 0.75 },
	},

	dagger_1h_light_smiter_stab_default_target = {
		attack_template = "light_stab_smiter",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 3,
		
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	dagger_1h_light_smiter_stab_targets = {
		[1] = {
			attack_template = "light_stab_smiter",

			boost_curve_type = "ninja_curve",
			
			boost_curve_coefficient_headshot = 3,
			
			dot_template_name = "weapon_bleed_dot_dagger",
			dot_balefire_variant = true,
					
			power_distribution = {
				attack = 0.12,
				impact = 0.08,
			},
		},
	},

	
	

	dagger_h1_medium_smiter_diag_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
	},

	dagger_h1_medium_smiter_diag_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	dagger_h1_medium_smiter_diag_armor_modifier = {
		attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
		impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
	},

	dagger_h1_medium_smiter_diag_default_target = {
		attack_template = "flame_blast",

		boost_curve_type = "ninja_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		power_distribution = {
			attack = 0.275,
			impact = 0.125,
		},
	},
	dagger_h1_medium_smiter_diag_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
		
	},

	
	
	
	
	
	

	
	
	crowbill_1h_light_smiter_flat_critical_strike = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	crowbill_1h_light_smiter_flat_cleave_distribution = {
		attack = 0.15,
		impact = 0.15,
	},

	crowbill_1h_light_smiter_flat_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	crowbill_1h_light_smiter_flat_default_target = {
		attack_template = "blunt_tank",

		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	crowbill_1h_light_smiter_flat_targets = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			},
			power_distribution = {
				attack = 0.175,
				impact = 0.1,
			},
		},
		[2] = {
			attack_template = "blunt_tank",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			},
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},

	
	crowbill_1h_light_smiter_diag_critical_strike = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	crowbill_1h_light_smiter_diag_cleave_distribution = {
		attack = 0.15,
		impact = 0.15,
	},

	crowbill_1h_light_smiter_diag_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	crowbill_1h_light_smiter_diag_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	crowbill_1h_light_smiter_diag_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			},
			power_distribution = {
				attack = 0.175,
				impact = 0.1,
			},
		},
		[2] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			},
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},

	
	crowbill_1h_heavy_smiter_critical_strike = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	crowbill_1h_heavy_smiter_cleave_distribution = {
		attack = 0.3,
		impact = 0.3,
	},

	crowbill_1h_heavy_smiter_armor_modifier = {
		attack = { 1.0, 0.9, 2.0, 1.0, 1.0, 0.9 },
		impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
	},

	crowbill_1h_heavy_smiter_default_target = {
		attack_template = "light_blunt_tank",

		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.1,
			impact = 0.1,
		},
	},
	crowbill_1h_heavy_smiter_default_targets = {
		[1] = {
			attack_template = "slashing_smiter",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 2.0,
			
			power_distribution = {
				attack = 0.35,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			power_distribution = {
				attack = 0.2,
				impact = 0.15,
			},
		}
	},


	
	crowbill_1h_heavy_smiter_diag_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
	},

	crowbill_1h_heavy_smiter_diag_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	crowbill_1h_heavy_smiter_diag_armor_modifier = {
		attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
		impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
	},

	crowbill_1h_heavy_smiter_diag_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		boost_curve_coefficient = 2.0,
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.4,
			impact = 0.25,
		},
	},
	crowbill_1h_heavy_smiter_diag_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},


	

	crowbill_1h_light_smiter_upper_critical_strike = {
		attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	crowbill_1h_light_smiter_upper_cleave_distribution = {
		attack = 0.15,
		impact = 0.15,
	},

	crowbill_1h_light_smiter_upper_armor_modifier = {
		attack = { 1.0, 0.25, 1.0, 1.0, 0.75 },
		impact = { 0.75, 0.25, 1.0, 1.0, 0.75 },
	},

	crowbill_1h_light_smiter_upper_default_target = {
		attack_template = "slashing_upper",

		boost_curve_type = "smiter_curve",
		
		boost_curve_coefficient_headshot = 1.5,
		
		power_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
	},
	crowbill_1h_light_smiter_upper_targets = {
		[1] = {
			attack_template = "slashing_upper",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			},
			power_distribution = {
				attack = 0.175,
				impact = 0.1,
			},
		},
		[2] = {
			attack_template = "slashing_upper",
			boost_curve_type = "smiter_curve",
			
			
			
			armor_modifier = {
				attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			},
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},

	
	
	
	
	
	


	
	mace_1h_light_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.25, 0.75, 2.75, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	mace_1h_light_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	mace_1h_light_smiter_vertical_armor_modifier = {
		attack = { 1.25, 0.65, 2.5, 1.0, 0.75, 0.6 },
		impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0.25 },
	},

	mace_1h_light_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",

		dot_template_name = "burning_dot_1tick",
		dot_balefire_variant = true,

		
		
		power_distribution = {
			attack = 0.2,
			impact = 0.175,
		},
	},
	mace_1h_light_smiter_vertical_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
		
	},


	
	mace_1h_heavy_smiter_vertical_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.8, 2.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	mace_1h_heavy_smiter_vertical_cleave_distribution = {
		attack = 0.075,
		impact = 0.075,
	},

	mace_1h_heavy_smiter_vertical_armor_modifier = {
		attack = { 1.0, 0.8, 2.0, 1.0, 0.75, 1.0 },
		impact = { 1.0, 0.8, 1.0, 1.0, 0.75},
	},

	mace_1h_heavy_smiter_vertical_default_target = {
		attack_template = "slashing_smiter",

		boost_curve_type = "smiter_curve",
		dot_template_name = "burning_dot_3tick",
		dot_balefire_variant = true,
		
		boost_curve_coefficient = 2.0,
		
		power_distribution = {
			attack = 0.3,
			impact = 0.3,
		},
	},
	mace_1h_heavy_smiter_vertical_targets = {
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.1,
			},
		},
	},


	
	mace_1h_heavy_tank_diag_critical_strike = {
		attack_armor_power_modifer = { 1.3, 1.0, 1.3, 1.3, 1.3 },
		impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
	},

	mace_1h_heavy_tank_diag_cleave_distribution = {
		
		

		attack = 0.6,
		impact = 0.7,
	},

	mace_1h_heavy_tank_diag_armor_modifier = {
		
		

		attack = { 1.0, 0.0, 1.5, 1.0, 0.75 },
		impact = { 1.0, 1, 1.0, 1.0, 0.75 },
	},

	mace_1h_heavy_tank_diag_default_target = {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		

		stagger_duration_modifier = 1.5,
		
		power_distribution = {
			attack = 0.05,
			impact = 0.1,
		},

		dot_template_name = "burning_dot_2tick_slow_unstackable",
		dot_balefire_variant = true,
	},
	mace_1h_heavy_tank_diag_targets = {
		[1] = {
			attack_template = "heavy_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			stagger_duration_modifier = 1.5,
			
			power_distribution = {
				attack = 0.15,
				impact = 0.3,
			},
			armor_modifier = {
				attack = { 1.0, 0.4, 1.5, 1.0, 0.75 },
				impact = { 1.5, 1, 1.0, 1.0, 0.75 },
			},

			dot_template_name = "burning_dot_2tick_slow_unstackable",
			dot_balefire_variant = true,
		},
		[2] = {
			attack_template = "heavy_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			stagger_duration_modifier = 1.5,
			
			
			power_distribution = {
				attack = 0.1,
				impact = 0.2,
			},

			dot_template_name = "burning_dot_2tick_slow_unstackable",
			dot_balefire_variant = true,
		},
		[3] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			stagger_duration_modifier = 1.5,
			
			power_distribution = {
				attack = 0.075,
				impact = 0.15,
			},

			dot_template_name = "burning_dot_2tick_slow_unstackable",
			dot_balefire_variant = true,
		},
	},


	
	mace_1h_light_tank_horizontal_critical_strike = {
		attack_armor_power_modifer = { 1.0, 0.25, 1.5, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.00, 0.5, 1.0, 1.0 },
	},

	mace_1h_light_tank_horizontal_cleave_distribution = {
		attack = 0.2,
		impact = 0.6,
	},

	mace_1h_light_tank_horizontal_armor_modifier = {
		attack = { 1.0, 0, 1.0, 1.0, 1.0 },
		impact = { 1.0, 1, 0.5, 1.0, 1.0 },
	},

	mace_1h_light_tank_horizontal_default_target= {
		attack_template = "light_blunt_tank",
		boost_curve_type = "tank_curve",
		
		
		power_distribution = {
			attack = 0.05,
			impact = 0.15,
		},
	},
	
	mace_1h_light_tank_horizontal_targets = {
		[1] = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.175,
				impact = 0.25,
			},
		},
		[2] = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.175,
			},
		},
	},
	
}

DLCUtils.require_list("power_level_template_files_names")