    
    
    
    
    

local drop_off_ranges = {
	shotgun_dropoff_ranges = {
		dropoff_start = 8,
		dropoff_end = 15,
	},
	sniper_dropoff_ranges = {
		dropoff_start = 30,
		dropoff_end = 50,
	},
	carbine_dropoff_ranges = {
		dropoff_start = 15.0,
		dropoff_end = 30,
	},
}

local damage_templates = {
	heavy_slashing_linesman_scythe = {
		critical_strike = {
			attack_armor_power_modifer = { 1.2, 0.9, 3.5, 1.2, 1.2 },
			impact_armor_power_modifer = { 1.2, 1.2, 1.0, 1.2, 1.2 },
		},
		cleave_distribution = {
			attack = 0.75,
			impact = 0.55,
		},
		armor_modifier = {
			attack = { 1.0, 0.3, 2.0, 1.0, 0.1 },
			impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
		},

		default_target = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 0.25,
			
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
		targets = {
			[1] = {
				attack_template = "heavy_slashing_linesman",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient = 2.0,
				boost_curve_coefficient_headshot = 1.0,

				power_distribution = {
					attack = 0.45,
					impact = 0.4,
				},
				armor_modifier = {
					attack = { 1.0, 0.5, 2.0, 1.0, 0.5 },
					impact = { 1.0, 0.5, 0.5, 1.0, 1.0 },
				},
			},
			[2] = {
				attack_template = "heavy_slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				boost_curve_coefficient_headshot = 1.0,
				
				power_distribution = {
					attack = 0.32,
					impact = 0.25,
				},
			},
			[3] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				power_distribution = {
					attack = 0.22,
					impact = 0.2,
				},
			},
			[4] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				power_distribution = {
					attack = 0.1,
					impact = 0.1,
				},
			},
		},
		charge_value = "heavy_attack",
	},

	heavy_slashing_linesman_scythe_diagonal = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.8, 2.0, 1.0, 1.0, 0.75 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.55,
			impact = 0.45,
		},
		armor_modifier = {
			attack = { 0.9, 0.0, 2.0, 1.0, 0.75, 0.0 },
			impact = { 0.9, 0.5, 1.0, 1.0, 0.75, 0.25 },
		},

		default_target = {
			attack_template = "heavy_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
				boost_curve_coefficient_headshot = 0.75,
			
			power_distribution = {
				attack = 0.10,
				impact = 0.125,
			},
		},
		targets = {
			[1] = {
				attack_template = "heavy_slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				boost_curve_coefficient_headshot = 1.5,
				
				power_distribution = {
					attack = 0.5,
					impact = 0.5,
				},
				armor_modifier = {
					attack = { 0.9, 0.78, 2.0, 1.0, 0.75 },
					impact = { 0.9, 0.78, 1.0, 1.0, 0.75 },
				},
			},
			[2] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				boost_curve_coefficient_headshot = 1.5,
				
				power_distribution = {
					attack = 0.25,
					impact = 0.15,
				},
			},
			[3] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				boost_curve_coefficient_headshot = 0.2,
				
				power_distribution = {
					attack = 0.125,
					impact = 0.125,
				},
			},
		},
		charge_value = "heavy_attack",
	},

	medium_slashing_scythe_linesman = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.275,
			impact = 0.5,
		},
		armor_modifier = {
			attack = { 0.9, 0.0, 1.5, 1.0, 0.75 },
			impact = { 0.9, 0.5, 1.0, 1.0, 0.75 },
		},
		default_target = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
		targets = {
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
		charge_value = "light_attack",
	},

	medium_slashing_axe_linesman_burning = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.275,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 0.9, 0.0, 1.8, 1.0, 0.75 },
			impact = { 0.9, 0.5, 1.0, 1.0, 0.75 },
		},
		default_target = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			
	
			
			power_distribution = {
				attack = 0.075,
				impact = 0.075,
			},
		},
		targets = {
			[1] = {
				attack_template = "heavy_slashing_linesman",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient_headshot = 1.5,
				
				
				power_distribution = {
					attack = 0.25,
					impact = 0.2,
				},
				armor_modifier = {
					attack = { 1.0, 0.5, 1.8, 1.0, 0.75 },
					impact = { 0.9, 0.75, 1.0, 1.0, 0.75 },
				},
				dot_template_name = "burning_dot_3tick",
				dot_balefire_variant = true,
			},
			[2] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				
				power_distribution = {
					attack = 0.15,
					impact = 0.125,
				},
				dot_template_name = "burning_dot_3tick",
				dot_balefire_variant = true,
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
		charge_value = "light_attack",
	},

	medium_smiter_depowered = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.7, 2.5, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
		},
		cleave_distribution = {
			attack = 0.075,
			impact = 0.075,
		},
		armor_modifier = {
			attack = { 1.0, 0.8, 1.75, 1.0, 0.75 },
			impact = { 1.0, 0.6, 1.0, 1.0, 0.75 },
		},
		default_target = {
			attack_template = "blunt_smiter",
	
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 2.0,
			
			power_distribution = {
				attack = 0.3,
				impact = 0.3,
			},
		},
		targets = {
			[2] = {
				attack_template = "light_blunt_tank",
				boost_curve_type = "tank_curve",
				
				
				
				power_distribution = {
					attack = 0.1,
					impact = 0.1,
				},
			},
			
		},
		charge_value = "light_attack",
		shield_break = true,
		
	},

	medium_blunt_tank_upper_impact = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.3,
			impact = 0.8,
		},
		armor_modifier = {
			attack = { 1.0, 0.4, 1.0, 1.0, 0.75 },
			impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
		},

		default_target = {
			attack_template = "blunt_tank_uppercut",
			boost_curve_type = "tank_curve",
			
			
			power_distribution = {
				attack = 0.05,
				impact = 0.05,
			},
		},
		targets = {
			[1] = {
				attack_template = "blunt_tank_uppercut",
				boost_curve_type = "tank_curve",
				boost_curve_coefficient_headshot = 1.0,
				
				
				
				power_distribution = {
					attack = 0.24,
					impact = 0.24,
				},
			},
			[2] = {
				attack_template = "blunt_tank_uppercut",
				boost_curve_type = "tank_curve",
				
				
				
				power_distribution = {
					attack = 0.1,
					impact = 0.12,
				},
			},
		},
		charge_value = "light_attack",
		stagger_duration_modifier = 1.25,
		stagger_distance_modifier = 1.5,
	},

	medium_blunt_tank_upper_impact_empowered = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.4,
			impact = 0.8,
		},
		armor_modifier = {
			attack = { 1.0, 0.4, 1.0, 1.0, 0.75 },
			impact = { 1.0, 1.0, 0.5, 1.0, 0.75 },
		},

		default_target = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			power_distribution = {
				attack = 0.05,
				impact = 0.05,
			},
		},
		targets = {
			[1] = {
				attack_template = "blunt_tank",
				boost_curve_type = "tank_curve",
				boost_curve_coefficient_headshot = 1.0,
				
				
				
				power_distribution = {
					attack = 0.5,
					impact = 0.5,
				},
				dot_template_name = "burning_dot_3tick",
				dot_balefire_variant = true,
			},
			[2] = {
				attack_template = "blunt_tank",
				boost_curve_type = "tank_curve",
				
				
				
				power_distribution = {
					attack = 0.1,
					impact = 0.1,
				},
			},
		},
		charge_value = "light_attack",
		stagger_duration_modifier = 1.25,
		stagger_distance_modifier = 1.5,
	},

	medium_blunt_tank_empowered = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 2.0, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 0.5, 0.5, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.35,
			impact = 0.35,
		},
		armor_modifier = {
			attack = { 1.0, 0.2, 1.5, 1.0, 1.0, 0.1 },
			impact = { 1.0, 0.5, 0.5, 1.0, 1.0, 0.1 },
		},

		default_target = {
			attack_template = "light_slashing_linesman",
			boost_curve_type = "linesman_curve",
			
			boost_curve_coefficient_headshot = 1.5,
			
			power_distribution = {
				attack = 0.075,
				impact = 0.05,
			},
		},
		targets = {
			[1] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient = 2.0,
				boost_curve_coefficient_headshot = 1.5,
				
				power_distribution = {
					attack = 0.225,
					impact = 0.15,
				},
				dot_template_name = "burning_dot_1tick",
				dot_balefire_variant = true,
			},
			[2] = {
				attack_template = "slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				power_distribution = {
					attack = 0.125,
					impact = 0.125,
				},
				dot_template_name = "burning_dot_1tick",
				dot_balefire_variant = true,
			},
			[3] = {
				attack_template = "light_slashing_linesman",
				boost_curve_type = "linesman_curve",
				
				power_distribution = {
					attack = 0.1,
					impact = 0.1,
				},
				dot_template_name = "burning_dot_1tick",
				dot_balefire_variant = true,
			},
		},
		charge_value = "light_attack",
	},

	heavy_blunt_tank_empowered = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.6, 2.5, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		cleave_distribution = {
			attack = 0.75,
			impact = 0.8,
		},
		armor_modifier = {
			attack = { 1.0, 0.3, 1.5, 1.0, 0.75 },
			impact = { 1.0, 1, 1.0, 1.0, 0.75 },
		},

		default_target = {
			attack_template = "blunt_tank",
			boost_curve_type = "tank_curve",
			
			
			power_distribution = {
				attack = 0.075,
				impact = 0.1,
			},
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
		},
		targets = {
			[1] = {
				attack_template = "heavy_blunt_tank",
				boost_curve_type = "tank_curve",
				
				
				
				power_distribution = {
					attack = 0.45,
					impact = 0.3,
				},
				dot_template_name = "burning_dot_1tick",
				dot_balefire_variant = true,
			},
			[2] = {
				attack_template = "heavy_blunt_tank",
				boost_curve_type = "tank_curve",
				
				
				
				power_distribution = {
					attack = 0.25,
					impact = 0.225,
				},
				dot_template_name = "burning_dot_1tick",
				dot_balefire_variant = true,
			},
			[3] = {
				attack_template = "blunt_tank",
				boost_curve_type = "tank_curve",
				
				
				
				power_distribution = {
					attack = 0.15,
					impact = 0.2,
				},
				dot_template_name = "burning_dot_1tick",
				dot_balefire_variant = true,
			},
		},
		stagger_duration_modifier = 1.8,
		charge_value = "heavy_attack",
	},

	sienna_necromancer_blood_explosion = {
		armor_modifier = {
			attack = { 0.16, 0.2, 0.2, 0.15, 0.15, 0.1 },
			impact = { 1.2, 1.2, 0.7, 0.7, 0.7, 0.4 },
		},
		default_target = {
			power_distribution = {
				attack = 0.65,
                impact = 0.08,
			},
			damage_type = "push",
			attack_template = "cursed_blood_spread",
		},
		ignore_stagger_reduction = true,
		charge_value = "action_push",
        no_stagger_damage_reduction_ranged = true,
	},

	sienna_necromancer_ability_stagger = {
		armor_modifier = {
			attack = { 0.0, 0.0, 0.0, 0.0, 0.0 , 0},
			impact = { 0.35, 0.5, 100.0, 0.5, 1.5, 1 },
		},
		default_target = {
			power_distribution = {
				attack = 0.0,
				impact = 1.0,
			},
			damage_type = "push",
			attack_template = "cursed_blood_spread",
		},
		ignore_stagger_reduction = true,
		charge_value = "action_push",
        no_stagger_damage_reduction_ranged = true,
	},

	sienna_necromancer_ability_6_3_stagger = {
		armor_modifier = {
			attack = { 0, 0, 0, 0, 0, 0 },
			impact = { 1, 0.75, 0.85, 0.75, 0.75, 0.5 },
		},
		default_target = {
			damage_type = "push",
			attack_template = "cursed_blood_spread",
		},
		ignore_stagger_reduction = true,
		charge_value = "action_push",
        no_stagger_damage_reduction_ranged = true,
	},
	
	skull_impact = {
		critical_strike = {
			attack_armor_power_modifer = { 0.5, 0.5, 2.0, 0.5, 0.5, 0.2 },
			impact_armor_power_modifer = { 0.5, 0.4, 0.5, 0.5, 0.5, 0.2 },
		},
		armor_modifier = {
			attack = { 0.5, 0.5, 2.0, 0.5, 0.1, 0.0 },
			impact = { 0.5, 0.5, 0.5, 0.5, 0.5, 0.1 },
		},
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		default_target = {
			attack_template = "fireball",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1,
	
			power_distribution_near = {
				attack = 0.1,
				impact = 0.1,
			},
			power_distribution_far = {
				attack = 0.1,
				impact = 0.1,
			},
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
			range_modifier_settings = drop_off_ranges.shotgun_dropoff_ranges,
		},
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},

	curse_on_hit = {
		armor_modifier = {
			attack = { 1.5, 1.5, 1.5, 1.5, 1.5, 0.8 },
			impact = { 0.0, 0.0, 0.0, 0.0, 0.0, 0.0 },
		},
		default_target = {
			attack_template = "fireball",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1,
	
			power_distribution_near = {
				attack = 0.1,
				impact = 0.1,
			},
			power_distribution_far = {
				attack = 0.1,
				impact = 0.1,
			},
			range_modifier_settings = drop_off_ranges.shotgun_dropoff_ranges,
		},
		charge_value = "ability",
		no_stagger_damage_reduction_ranged = true,
	},
	trapped_soul = {
		critical_strike = {
			attack_armor_power_modifer = { 0.5, 0.6, 2.5, 0.5, 0.5, 0.2 },
			impact_armor_power_modifer = { 0.7, 0.7, 0.7, 0.7, 0.7, 0.2 },
		},
		armor_modifier = {
			attack = { 0.5, 0.6, 2.5, 0.5, 0.1, 0.0 },
			impact = { 0.7, 0.7, 0.7, 0.7, 0.5, 0.1 },
		},
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		default_target = {
			attack_template = "fireball",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1,

			power_distribution_near = {
				attack = 0.17,
				impact = 0.25,
			},
			power_distribution_far = {
				attack = 0.17,
				impact = 0.25,
			},
			dot_template_name = "burning_dot_1tick",
			dot_balefire_variant = true,
			range_modifier_settings = drop_off_ranges.shotgun_dropoff_ranges,
		},
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},


	scythe_discharge = {
		armor_modifier = {
			attack = { 1.0, 0.25, 1.5, 1.0, 0.75, 0 },
			impact = { 1.0, 0.75, 1.0, 1.0, 0.75, 0 },
		},
		default_target = {
			power_distribution = {

				attack = 0.015, 
				impact = 0.5,
			},
			damage_type = "drakegun",
			attack_template = "drakegun",
			dot_template_name = "burning_dot_scythe_special", 
			dot_balefire_variant = true, 
		},
		charge_value = "heavy_attack",
		no_stagger_damage_reduction = true,
	},

    scythe_blunt_smiter = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.1, 1.75, 1.2, 1.0, 1.1},
            impact_armor_power_modifer = { 1.0, 1.1, 1.0, 1.0, 1.0, 1.1},
        },
        cleave_distribution = {
            attack = 0.075,
            impact = 0.075,
        },
        armor_modifier = {
            attack = { 1.0, 1.0, 1.75, 1.0, 0.75, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 0.75, 1.0 },
        },
        default_target = {
            attack_template = "heavy_blunt_smiter",
            
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient_headshot = 0.5,
            boost_curve_coefficient = 0.75,
            
            power_distribution = {
                attack = 0.6,
                impact = 0.3,
            },
        },
        targets = {
            [2] = {
                attack_template = "heavy_blunt_smiter",
                boost_curve_type = "smiter_curve",
                
                
                power_distribution = {
                    attack = 0.2,
                    impact = 0.1,
                },
            },
            
        },
        charge_value = "heavy_attack",
        shield_break = true,
        
    },   

	necro_staff_drain = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
		},
	
		armor_modifier = {
			attack = { 1.0, 0.5, 1.5, 1.0, 1.0, 0.3 },
			impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.2 },
		},
		cleave_distribution = {
			attack = 0.01,
			impact = 0.01,
		},
		default_target = {
			attack_template = "wizard_staff_beam",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
	
	
			power_distribution_near = {
				attack = 0.075,
				impact = 0.065,
			},
			power_distribution_far = {
				attack = 0.025,
				impact = 0.05,
			},
	
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
		},
		ignore_stagger_reduction = true,
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},

	necro_staff_beam_0 = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
		},
	
		armor_modifier = {
			attack = { 1.0, 0.5, 1.5, 1.0, 1.0, 0.3 },
			impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.2 },
		},
		cleave_distribution = {
			attack = 0.01,
			impact = 0.01,
		},
		default_target = {
			attack_template = "wizard_staff_beam",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
	
	
			power_distribution_near = {
				attack = 0.075,
				impact = 0.065,
			},
			power_distribution_far = {
				attack = 0.025,
				impact = 0.05,
			},
	
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
		},
		ignore_stagger_reduction = true,
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},
	necro_staff_beam_1 = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
		},
	
		armor_modifier = {
			attack = { 1.0, 0.5, 1.5, 1.0, 1.0, 0.3 },
			impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.2 },
		},
		cleave_distribution = {
			attack = 0.20,
			impact = 0.20,
		},
		default_target = {
			attack_template = "wizard_staff_beam",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
	
	
			power_distribution_near = {
				attack = 0.075,
				impact = 0.065,
			},
			power_distribution_far = {
				attack = 0.025,
				impact = 0.05,
			},
	
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
		},
		ignore_stagger_reduction = true,
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},
	necro_staff_beam_2 = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
		},
	
		armor_modifier = {
			attack = { 1.0, 0.5, 1.5, 1.0, 1.0, 0.3 },
			impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.2 },
		},
		cleave_distribution = {
			attack = 0.50,
			impact = 0.20,
		},
		default_target = {
			attack_template = "wizard_staff_beam",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
	
	
			power_distribution_near = {
				attack = 0.075,
				impact = 0.065,
			},
			power_distribution_far = {
				attack = 0.025,
				impact = 0.05,
			},
	
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
		},
		ignore_stagger_reduction = true,
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},
	necro_staff_beam_3 = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
		},
	
		armor_modifier = {
			attack = { 1.0, 0.5, 1.5, 1.0, 1.0, 0.3 },
			impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.2 },
		},
		cleave_distribution = {
			attack = 1.00,
			impact = 0.20,
		},
		default_target = {
			attack_template = "wizard_staff_beam",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
	
	
			power_distribution_near = {
				attack = 0.075,
				impact = 0.065,
			},
			power_distribution_far = {
				attack = 0.025,
				impact = 0.05,
			},
	
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
		},
		ignore_stagger_reduction = true,
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},

	skull_detonation = {
		attack_template = "grenade",
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 1.5, 1.0, 1.0, 1.0, 0.5 },
		},
		armor_modifier = {
			attack = { 1.0, 1, 1.0, 1.0, 1.0, 0.25 },
			impact = { 1.0, 1, 1.0, 1.0, 1.0, 0.5 },
		},
		cleave_distribution = {
			attack = 0.20,
			impact = 0.20,
		},
		target_radius = { 0.3, 0.8 },
		default_target = {
			attack_template = "grenade",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1,
	
			power_distribution = {
				attack = 0.3,
				impact = 0.3,
			},
		},
		targets = {
			[1] = {
				attack_template = "grenade",
				boost_curve_type = "ninja_curve",
				boost_curve_coefficient = 1,
	
				power_distributon = {
					attack = 0.6,
					impact = 0.6,
				},
			},
		},
		charge_value = "aoe",
		no_stagger_damage_reduction_ranged = true,
	},

	skull_detonation_charged = {
		attack_template = "grenade",
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
			impact_armor_power_modifer = { 1.0, 1.5, 1.0, 1.0, 1.0, 0.5 },
		},
		armor_modifier = {
			attack = { 1.0, 1, 1.0, 1.0, 1.0, 0.5 },
			impact = { 1.0, 1, 1.0, 1.0, 1.0, 0.5 },
		},
		cleave_distribution = {
			attack = 0.20,
			impact = 0.20,
		},
		target_radius = { 0.3, 0.8 },
		default_target = {
			attack_template = "grenade",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1,
	
			power_distribution = {
				attack = 0.3,
				impact = 0.3,
			},
		},
		targets = {
			[1] = {
				attack_template = "grenade",
				boost_curve_type = "ninja_curve",
				boost_curve_coefficient = 1,
	
				power_distributon = {
					attack = 0.6,
					impact = 0.8,
				},
			},
			[2] = {
				attack_template = "grenade",
				boost_curve_type = "ninja_curve",
				boost_curve_coefficient = 1,
	
				power_distributon = {
					attack = 0.6,
					impact = 0.8,
				},
			},
			[3] = {
				attack_template = "grenade",
				boost_curve_type = "ninja_curve",
				boost_curve_coefficient = 1,
	
				power_distributon = {
					attack = 0.6,
					impact = 0.8,
				},
			},
		},
		charge_value = "aoe",
		no_stagger_damage_reduction_ranged = true,
	},

	death_staff_curse = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.35, 1.2, 1.0, 1.0, 0.25 },
			impact_armor_power_modifer = { 1.0, 0.6, 0.0, 0.0, 1.0, 0.25 },
		},
		armor_modifier = {
			attack = { 0.8, 0.32, 1.0, 1.0, 0.8, 0.05 },
			impact = { 1.0, 0.6, 0.0, 0.0, 0.5, 0.0 },
		},
		cleave_distribution = {
			attack = 0,
			impact = 0,
		},
		default_target = {
			attack_template = "fireball",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 1.0,
	
			power_distribution = {
				attack = 0.24,
				impact = 0.25,
			},

			range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
			dot_template_name = "death_staff_dot",
			dot_balefire_variant = true,
		},
		targets = {
			[1] = {
				attack_template = "fireball",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient = 0.75,
				boost_curve_coefficient_headshot = 1.0,
		
				power_distribution = {
					attack = 0.16,
					impact = 0.25,
				},
				range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
				dot_template_name = "death_staff_dot",
				dot_balefire_variant = true,
			},
			[2] = {
				attack_template = "fireball",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient = 0.75,
				boost_curve_coefficient_headshot = 1.0,
		
				power_distribution = {
					attack = 0.08,
					impact = 0.25,
				},
				range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
				dot_template_name = "death_staff_dot",
				dot_balefire_variant = true,
			},
			[3] = {
				attack_template = "fireball",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient = 0.75,
				boost_curve_coefficient_headshot = 1.0,
		
				power_distribution = {
					attack = 0.06,
					impact = 0.22,
				},
				range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
				dot_template_name = "death_staff_dot",
				dot_balefire_variant = true,
			},
			[4] = {
				attack_template = "fireball",
				boost_curve_type = "linesman_curve",
				boost_curve_coefficient = 0.75,
				boost_curve_coefficient_headshot = 1.0,
		
				power_distribution = {
					attack = 0.08,
					impact = 0.18,
				},
				range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
				dot_template_name = "death_staff_dot",
				dot_balefire_variant = true,
			},
			
			
			
			
			
		
			
			
			
			
			
			
			
			
			
			
			
			
			
		
			
			
			
			
			
			
			
			
		},
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,

		no_friendly_fire = true,
		require_damage_for_dot = false,
	},
	death_staff_dot = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.0, 0.75, 3.0, 1.0, 1.0, 0.5 },
			impact = { 1.0, 0.0, 0.0, 1.0, 1.0, 0 },
		},
		default_target = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			boost_curve_coefficient = 0.2,
	
			power_distribution = {
				attack = 0.03,
				impact = 0.05,
			},
		},
		charge_value = "n/a",

		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
		is_dot = true,
		damage_type = "burninating",
	},
	staff_suck_damage = {
		no_procs = true,
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.1, 1.0, 1.0, 1.0, 0.25 },
			impact_armor_power_modifer = { 1.0, 0.2, 1.0, 1.0, 1.0, 0.25 },
		},
	
		armor_modifier_far = {
			attack = { 1.0, 0.1, 1.5, 1.0, 1.0, 0 },
			impact = { 1.0, 0.2, 1.0, 1.0, 1.0, 0 },
		},
		armor_modifier_near = {
			attack = { 1.0, 0.5, 1.5, 1.0, 1.0, 0 },
			impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0 },
		},
		cleave_distribution = {
			attack = 0.01,
			impact = 0.01,
		},
		default_target = {
			attack_template = "wizard_staff_beam",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 2.0,
	
	
			power_distribution_near = {
				attack = 0.01,
				impact = 0.065,
			},
			power_distribution_far = {
				attack = 0.01,
				impact = 0.05,
			},
	
			range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
		},
	
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},
	sienna_necromancer_4_3_dot_damage = {
		no_stagger = true,
		is_dot = true,
		no_stagger_damage_reduction_ranged = true,
		default_target = {
			damage_type = "burninating",
			armor_modifier = {
				attack = { 0.8, 0.75, 3.0, 1.0, 1.0, 0.5 },
				impact = { 1.0, 0.0, 0.0, 1.0, 1.0, 0 },
			},
			power_distribution = {
				attack = 0.025,
				impact = 0.025,
			},
		},
		charge_value = "n/a",
	},
	soul_rip = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.4, 3.0, 1.0, 1, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		armor_modifier_near = {
			attack = { 1.0, 1.2, 2.5, 1.0, 0.75, 0.7 },
			impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		armor_modifier_far = {
			attack = { 1.0, 1.0, 2.5, 1.0, 0.75, 0.7 },
			impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.75 },
		},
		cleave_distribution = {
			attack = 0.35,
			impact = 0.3,
		},
		default_target = {
			attack_template = "shot_sniper",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 1.0,
			boost_curve_coefficient_headshot = 1.0,
			headshot_boost_boss = 0.5,
	
			power_distribution_near = {
				attack = 1.1,
				impact = 0.5,
			},
			power_distribution_far = {
				attack = 0.9,
				impact = 0.5,
			},
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
		},
		charge_value = "heavy_instant_projectile",
		shield_break = true,
		no_stagger_damage_reduction_ranged = true,
	},
	necromancer_ability_spawn_stagger = {
		armor_modifier = {
			attack = { 0, 0, 0, 0, 0 },
			impact = { 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 0,
				impact = 1.0,
			},
			attack_template = "drakegun",
			damage_type = "grenade",
		},
		is_explosion = true,
		charge_value = "grenade",
		no_stagger_damage_reduction_ranged = true,
	},
	necromancer_crit_burst_stagger = {
		armor_modifier = {
			attack = { 0, 0, 0, 0, 0 },
			impact = { 0.7, 0.7, 0.7, 0.7, 0.7 },
		},
		default_target = {
			power_distribution = {
				attack = 0,
				impact = 0.7,
			},
			attack_template = "drakegun",
			damage_type = "grenade",
		},
		charge_value = "grenade",
		no_stagger_damage_reduction_ranged = true,
	},
}

return damage_templates