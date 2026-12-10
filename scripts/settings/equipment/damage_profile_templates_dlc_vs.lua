    
    
    
    
    

local drop_off_ranges = {
    shotgun_dropoff_ranges = {
        dropoff_start = 8,
        dropoff_end = 15,
    },
    machinegun_dropoff_ranges = {
        dropoff_start = 10,
        dropoff_end = 30,
    },
    blunderbuss_dropoff_ranges = {
        dropoff_start = 8,
        dropoff_end = 20,
    },
    machinegun_shotgun_dropoff_ranges = {
        dropoff_start = 30,
        dropoff_end = 50,
    },
    carbine_dropoff_ranges = {
        dropoff_start = 15.0,
        dropoff_end = 30,
    },
    sniper_dropoff_ranges = {
        dropoff_start = 30,
        dropoff_end = 50,
    },
    flamethrower_dropoff_ranges = {
        dropoff_start = 4,
        dropoff_end = 8,
    },
    rapier_dropoff_ranges = {
        dropoff_start = 5,
        dropoff_end = 10,
    },
}

local damage_templates = {

    
    
    
    
    

    
    playable_boss_melee_frenzy_light_vs = {
        critical_strike = {},
        armor_modifier = {
            attack = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.25,
            impact = 0.2,
        },
        targets = {
            [1] = {
                attack_template = "slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 0.6,
                    impact = 0.6,
                },
            },
            [2] = {
                attack_template = "light_slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 0.4,
                    impact = 0.4,
                },
            },
        },
        default_target = {
                attack_template = "light_slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 0.1,
                    impact = 0.1,
                },
        },
        charge_value = "light_attack",
        fatigue_type = "chaos_cleave"
    },
    playable_boss_melee_frenzy_heavy_vs = {
        critical_strike = {},
        armor_modifier = {
            attack = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.35,
            impact = 0.35,
        },
        targets = {
            [1] = {
                attack_template = "heavy_slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 1,
                    impact = 1,
                },
            },
            [2] = {
                attack_template = "slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 0.5,
                    impact = 0.5,
                },
            },
        },
        default_target = {
            attack_template = "light_slashing_linesman",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 2.0,
            power_distribution = {
                attack = 0.25,
                impact = 0.25,
            },
        },
        charge_value = "heavy_attack",
        fatigue_type = "chaos_cleave"
    },
    playable_boss_melee_scrambler_light_vs = {
        critical_strike = {},
        armor_modifier = {
            attack = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.25,
            impact = 0.2,
        },
        targets = {
            [1] = {
                attack_template = "basic_sweep_push",
                boost_curve_type = "default",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 0.4,
                    impact = 0.4,
                },
            },
        },
        default_target = {
            attack_template = "basic_sweep_push",
            boost_curve_type = "default",
            boost_curve_coefficient = 2.0,
            power_distribution = {
                attack = 0.1,
                impact = 0.1,
            },
        },
        damage_type = "push",
        charge_value = "light_attack",
        fatigue_type = "ogre_shove"
    },
    playable_boss_melee_scrambler_heavy_vs = {
        critical_strike = {},
        armor_modifier = {
            attack = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.25,
            impact = 0.2,
        },
        targets = {
            [1] = {
                attack_template = "basic_sweep_push",
                boost_curve_type = "default",
                boost_curve_coefficient = 2.0,
                power_distribution = {
                    attack = 0.8,
                    impact = 1.0,
                },
            },
        },
        default_target = {
            attack_template = "basic_sweep_push",
            boost_curve_type = "default",
            boost_curve_coefficient = 2.0,
            power_distribution = {
                attack = 0.5,
                impact = 1.0,
            },
        },
        damage_type = "push",
        charge_value = "light_attack",
        fatigue_type = "ogre_shove"
    },
    playable_boss_melee_frenzy_slam_vs = { 
        critical_strike = {},
        armor_modifier = {
            attack = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.25,
            impact = 0.2,
        },
        targets = {
            [1] = {
                attack_template = "slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 1.0,
                power_distribution = {
                    attack = 0.8,
                    impact = 0.8,
                },
            },
            [2] = {
                attack_template = "light_slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 1.0,
                power_distribution = {
                    attack = 0.4,
                    impact = 0.4,
                },
            },
        },
        default_target = {
                attack_template = "light_slashing_linesman",
                boost_curve_type = "linesman_curve",
                boost_curve_coefficient = 1.0,
                power_distribution = {
                    attack = 0.1,
                    impact = 0.1,
                },
        },
        charge_value = "heavy_attack",
        fatigue_type = "chaos_cleave"
    },
    playable_boss_melee_dummy_slam_vs = {
        default_target = {
            attack_template = "light_slashing_linesman",
            power_distribution = {
                attack = 0.0,
                impact = 0.0,
            },
        },
        charge_value = "heavy_attack",
    },
    playable_boss_rat_ogre_leap_explosion_vs = {
        armor_modifier = {
            attack = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, },
        },
        default_target = {
            power_distribution = {
                
                attack = 3.0,
                impact = 3.0,
            },
            damage_type = "kinetic",
            attack_template = "rat_ogre_leap_vs",
        },
        charge_value = "aoe",
        no_stagger_damage_reduction_ranged = true,
    },

    
    
    
    
    
    
    ratling_gunner_vs = {
        cleave_distribution = {
            attack = 0.25,
            impact = 0.25,
        },
        armor_modifier = {
            attack = { 1.0, 0.5, 1.0, 0.8, 0.5, 0 },
            impact = { 1.0, 0.5, 1.0, 0.8, 0.5, 0 },
        },
        default_target = {
            attack_template = "shot_machinegun",
            boost_curve_type = "default",
            boost_curve_coefficient = 0.2,

            power_distribution = {
                attack = 0.1,
                impact = 0.1,
            },

            range_modifier_settings = { 
                distance_scaling_steps = {
                    {distance = 0.1, multiplier = 0.06},
                    {distance = 10, multiplier = 0.06},
                    {distance = 20, multiplier = 0.05},
                    {distance = 30, multiplier = 0.04},
                }
            }
        },
        fatigue_damage_override = "blocked_attack_2",
        charge_value = "projectile",
        dot_template_name = "vs_ratling_gunner_slow",
        no_stagger_damage_reduction_ranged = true,
    },

    
    
    
    
    

    questing_knight_career_sword_vs = {
        critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.0, 1.5, 1.0, 1.0, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 200.0, 1.0, 1.0, 1.0 },
        },
        armor_modifier = {
            attack = { 1.0, 1.0, 1.5, 0.1, 1.0, 1.0 },
            impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.5,
        },
        default_target = {
            attack_template = "slashing_smiter",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 0.5,
            boost_curve_coefficient_headshot = 0.5,

            power_distribution = {
                attack = 2.0,
                impact = 2.0,
            },
        },
        shield_break = true,
        is_explosion = true,
        charge_value = "heavy_attack",
    },
    questing_knight_career_sword_stab_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.5, 1.5, 1.5, 0.1, 1.5, 1.5 },
            impact_armor_power_modifer = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
        },
        armor_modifier = {
            attack = { 1.5, 1.5, 1.5, 0.1, 1.5, 1.5 },
            impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.5,
        },
        default_target = {
            attack_template = "heavy_slashing_fencer",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 0.5,
            boost_curve_coefficient_headshot = 0.5,

            power_distribution = {
                attack = 2.0,
                impact = 2.0,
            },
        },
        shield_break = true,
        is_explosion = true,
        charge_value = "heavy_attack",
    },
    questing_knight_career_sword_tank_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 1.5, 1.0, 1.0, 1.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 200.0, 1.0, 1.0, 1.0 },
        },
        armor_modifier = {
            attack = { 1.0, 1.0, 1.5, 0.1, 1.0, 1.0 },
            impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.5,
            impact = 2,
        },
        default_target = {
            attack_template = "heavy_slashing_tank",
            boost_curve_type = "tank_curve",
            boost_curve_coefficient = 0.5,
            boost_curve_coefficient_headshot = 0.5,

            power_distribution = {
                attack = 2.0,
                impact = 2.0,
            },
        },
        shield_break = true,
        is_explosion = true,
        charge_value = "heavy_attack",
    },
    thorn_sister_poison_vs = {
        cleave_distribution = {
            attack = 0.25,
            impact = 0.25,
        },
        armor_modifier = {
            attack = { 0.8, 0.8, 0.8, 0.8, 0.5, 0.2 },
            impact = { 1.0, 1.0, 1.0, 1.0, 0.5, 0 },
        },
        default_target = {
            damage_type = "arrow_poison_dot",
            attack_template = "arrow_poison_aoe",
    
            power_distribution = {
                attack = 0.005,
                impact = 0.0,
            },
        },
        no_stagger = true,
        charge_value = "n/a",
        no_stagger_damage_reduction_ranged = true,
        is_dot = true,
        deal_min_damage = true,
    },
    engineer_ability_shot_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.25, 0.5, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.25, 0.5, 1.0, 1.0, 0.25 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.1, 0.5, 1.0, 1.0, 0.0 },
            impact = { 1.0, 0.1, 0.5, 1.0, 1.0, 0.0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.1, 0.5, 1.0, 1.0, 0.0 },
            impact = { 1.0, 0.1, 0.5, 1.0, 1.0, 0.0 },
        },
        cleave_distribution = {
            attack = 0.25,
            impact = 0.25,
        },
        default_target = {
            attack_template = "shot_machinegun",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.6,
            boost_curve_coefficient_headshot = 1.0,
    
            power_distribution_near = {
                attack = 0.25,
                impact = 0.075,
            },
            power_distribution_far = {
                attack = 0.125,
                impact = 0.05,
            },
            range_modifier_settings = drop_off_ranges.engineer_ability_shot_dropoff_ranges,
        },
        charge_value = "instant_projectile",
        shield_break = false,
        no_stagger_damage_reduction_ranged = true,
        friendly_fire_multiplier = 0.15,
    },
    engineer_ability_shot_armor_pierce_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
        },
        armor_modifier_near = {
            attack = { 1.0, 1.0, 1.0, 1.0, 0.5, 0.4 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.4 },
        },
        armor_modifier_far = {
            attack = { 1.0, 1.0, 1.0, 1.0, 0.5, 0.4 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.4 },
        },
        cleave_distribution = {
            attack = 0.25,
            impact = 0.25,
        },
        default_target = {
            attack_template = "shot_repeating_handgun",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.6,
            boost_curve_coefficient_headshot = 1.0,
    
            power_distribution_near = {
                attack = 0.48,
                impact = 0.3,
            },
            power_distribution_far = {
                attack = 0.36,
                impact = 0.25,
            },
            range_modifier_settings = drop_off_ranges.engineer_ability_shot_dropoff_ranges,
        },
        charge_value = "instant_projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
        friendly_fire_multiplier = 0.2,
    },
    shot_sniper_ability_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 1.25, 1.0, 1.0, 1.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 200.0, 1.0, 1.0, 1.0 },
        },
        armor_modifier = {
            attack = { 1.0, 1.0, 1.25, 0.1, 1.0, 1.0 },
            impact = { 1.0, 1.0, 200.0, 0.1, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.3,
        },
        default_target = {
            attack_template = "shot_sniper",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 0.5,
            boost_curve_coefficient_headshot = 0.5,
    
            power_distribution = {
                attack = 2.0,
                impact = 2.0,
            },
            range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
        },
        charge_value = "instant_projectile",
        shield_break = true,
        is_explosion = true,
        no_stagger_damage_reduction_ranged = true,
    },
    shot_shotgun_ability_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.1, 0.15, 0.25, 1.0, 0.025 },
            impact_armor_power_modifer = { 1.0, 0.5, 200.0, 0.25, 1.0, 0.05 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.1, 0.15, 0.25, 1.0, 0.0 },
            impact = { 1.0, 0.5, 100.0, 0.25, 1.0, 0.0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.0, 0.15, 0.25, 1.0, 0.0 },
            impact = { 1.0, 0.5, 200.0, 0.25, 1.0, 0.0 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.3,
        },
        default_target = {
            attack_template = "shot_sniper",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 0.25,
            boost_curve_coefficient_headshot = 0.25,
    
            power_distribution_near = {
                attack = 0.5,
                impact = 0.5,
            },
            power_distribution_far = {
                attack = 0.25,
                impact = 0.25,
            },
            range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
        },
        charge_value = "instant_projectile",
        shield_break = true,
        is_explosion = true,
        no_stagger_damage_reduction_ranged = true,
    },
    victor_priest_nuke_dot_vs = {
        cleave_distribution = {
            attack = 0.25,
            impact = 0.25,
        },
        armor_modifier = {
            attack = { 0.7, 0.5, 3.0, 0.7, 0.7, 0.3 },
			impact = { 1.0, 0.0, 0.0, 1.0, 1.0, 0 },
        },
        default_target = {
            attack_template = "light_blunt_tank",
            boost_curve_type = "tank_curve",
            boost_curve_coefficient = 0.2,
    
            power_distribution = {
                attack = 0.07,
                impact = 0.05,
            },
        },
        charge_value = "n/a",
        damage_type = "burninating",
        no_stagger_damage_reduction_ranged = true,
        no_stagger = true,
        is_dot = true,
    },

    
    
    
    
    

    shot_shotgun_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.3, 0.5, 1.0, 1.0, 0.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.4, 0.4, 0.75, 1.0, 0.0 },
            impact = { 1.0, 1.0, 3.0, 0.0, 1.0, 0.75 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.2, 0.25, 0.75, 1.0, 0.0 },
            impact = { 1.0, 0.7, 0.5, 0.0, 1.0, 0.5 },
        },
        cleave_distribution = {
            attack = 0.1,
            impact = 0.1,
        },
        default_target = {
            attack_template = "shot_shotgun_vs",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 0.75,

            power_distribution_near = {
                attack = 0.25,
                impact = 0.3,
            },
            power_distribution_far = {
                attack = 0.15,
                impact = 0.15,
            },
            range_modifier_settings = drop_off_ranges.blunderbuss_dropoff_ranges, 
        },
        charge_value = "instant_projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
    },
    crossbow_bolt_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.8, 1.5, 1.0, 0.5, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.5 },
        },
    
        armor_modifier_near = {
            attack = { 1.0, 0.8, 1.5, 1.0, 0.75, 0.0 },
            impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.25 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.6, 1.5, 1.0, 0.75, 0.0 },
            impact = { 1.0, 0.6, 1.0, 1.0, 1.0, 0.25 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.3,
        },
        default_target = {
            attack_template = "bolt_sniper",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 2.5,
    
            power_distribution_near = {
                attack = 0.7,
                impact = 0.4,
            },
            power_distribution_far = {
                attack = 0.6,
                impact = 0.3,
            },
            range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
        },
        charge_value = "projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
    },
    crossbow_bolt_repeating_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 0.5, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.5, 1.5, 1.0, 0.5, 0.0 },
            impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.25 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.4, 1.5, 1.0, 0.5, 0.0 },
            impact = { 1.0, 0.4, 1.0, 1.0, 1.0, 0.25 },
        },
        cleave_distribution = {
            attack = 0.20,
            impact = 0.20,
        },
        default_target = {
            attack_template = "bolt_carbine",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 1.5,
    
            power_distribution_near = {
                attack = 0.375,
                impact = 0.25,
            },
            power_distribution_far = {
                attack = 0.25,
                impact = 0.15,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    shot_machinegun_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.75, 1.0, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.75, 1.0, 1.0, 1.0, 0.25 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.0 },
            impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.0, 1.0, 1.0, 1.0, 0.0 },
            impact = { 1.0, 0.0, 1.0, 1.0, 1.0, 0.0 },
        },
        cleave_distribution = {
            attack = 0.2,
            impact = 0.2,
        },
        default_target = {
            attack_template = "shot_machinegun",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 1.5,
    
            power_distribution_near = {
                attack = 0.425,
                
                impact = 0.175,
            },
            power_distribution_far = {
                attack = 0.3,
                
                impact = 0.075,
            },
            range_modifier_settings = drop_off_ranges.machinegun_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    shot_machinegun_shotgun_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.175 },
            impact_armor_power_modifer = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.125 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.0 },
            impact = { 1.0, 1.0, 3.0, 1.0, 1.0, 0.75 },
            
        },
        armor_modifier_far = {
            attack = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.0 },
            impact = { 1.0, 0.7, 1.0, 1.0, 1.0, 0.5 },
            
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.3,
        },
        default_target = {
            attack_template = "shot_machinegun",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 0.4,
            boost_curve_coefficient_headshot = 1.0,
    
            power_distribution_near = {
                attack = 0.275,
                impact = 0.3,
                
            },
            power_distribution_far = {
                attack = 0.25,
                impact = 0.15,
                
            },
            range_modifier_settings = drop_off_ranges.machinegun_shotgun_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    shot_sniper_pistol_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.4, 0.8, 1.0, 0.75, 0.5 },
            impact_armor_power_modifer = { 1.0, 1.0, 0.5, 1.0, 1.0, 1.0 },
        },
        armor_modifier_near = {
            attack = { 1.0, 1.2, 0.8, 1.0, 0.75, 0 },
            impact = { 1.0, 1.0, 0.5, 1.0, 1.0, 0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 1.0, 0.5, 1.0, 0.75, 0.0 },
            impact = { 1.0, 1.0, 0.5, 1.0, 1.0, 0.0 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.3,
        },
        default_target = {
            attack_template = "shot_sniper",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 1.0,
            headshot_boost_boss = 0.5,

            power_distribution_near = {
                attack = 1.0,
                impact = 0.5,
            },
            power_distribution_far = {
                attack = 0.5,
                impact = 0.5,
            },
            range_modifier_settings = drop_off_ranges.shotgun_dropoff_ranges,
        },
        charge_value = "instant_projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
    },

    
    dr_deus_01_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 2.0, 1.0, 1.0, 1.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
    
        armor_modifier_near = {
            attack = { 1.0, 1.0, 2.0, 1.0, 1.0, 1.0 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.75, 1.0, 1.0, 0.75, 0.8 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.8 },
        },
        cleave_distribution = {
            attack = 0.3,
            impact = 0.3,
        },
        default_target = {
            attack_template = "bolt_sniper",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 2.5,
    
            power_distribution_near = {
                attack = 0.7,
                impact = 0.4,
            },
            power_distribution_far = {
                attack = 0.6,
                impact = 0.3,
            },
            range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
        },
        charge_value = "projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
    },
    dr_deus_01_explosion_vs = {
        armor_modifier = {
            attack = { 1.0, 1.0, 2.0, 1.0, 0.5 },
            impact = { 1.0, 1.0, 100.0, 1.0, 0.5 },
        },
        default_target = {
            power_distribution = {
                attack = 1,
                impact = 2.0,
            },
            attack_template = "drakegun",
            damage_type = "drakegun",
        },
        is_explosion = true,
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    dr_deus_01_glance_vs = {
        armor_modifier = {
            attack = { 1.0, 1.0, 2.0, 1.0, 0.5 },
            impact = { 1.0, 1.0, 100.0, 1.0, 0.5 },
        },
        default_target = {
            power_distribution = {
                attack = 0.5,
                impact = 1.0,
            },
            attack_template = "drakegun_glance",
            damage_type = "grenade_glance",
        },
        is_explosion = true,
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },

    
    thrown_javelin_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 1.3, 1.0, 0.75, 0.5 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.75 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.63, 1.1, 1.0, 0.75, 0.2 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.75 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.63, 1.1, 1.0, 0.75, 0.2 },
            impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
        },
        cleave_distribution = {
            attack = 0.15,
            impact = 0.15,
        },
        default_target = {
            attack_template = "projectile_javelin",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 1.5,
    
            power_distribution_near = {
                attack = 0.76*1.25,
                impact = 0.85,
            },
            power_distribution_far = {
                attack = 0.55*1.25,
                impact = 0.4,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges, 
        },
        charge_value = "projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
    },

    
    staff_fireball_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.65, 1.5, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.6, 0.0, 0.0, 1.0, 0.25 },
        },
        armor_modifier = {
            attack = { 1.0, 0.65, 1.5, 1.0, 1.0, 0.0 },
            impact = { 1.0, 0.6, 0.0, 0.0, 0.5, 0.0 },
        },
        cleave_distribution = {
            attack = 0.15,
            impact = 0.15,
        },
        default_target = {
            attack_template = "fireball",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 1.0,
    
            power_distribution_near = {
                attack = 0.45,
                impact = 0.45,
            },
            power_distribution_far = {
                attack = 0.25,
                impact = 0.25,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
        },
        charge_value = "projectile",
        require_damage_for_dot = true,
        no_stagger_damage_reduction_ranged = true,
    },
    beam_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.25 },
        },
    
        armor_modifier = {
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
                attack = 0.075,
                impact = 0.065,
            },
            power_distribution_far = {
                attack = 0.025,
                impact = 0.05,
            },
    
            dot_template_name = "beam_burning_dot",
            dot_balefire_variant = true,
    
            range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
        },
        ignore_stagger_reduction = true,
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    beam_initial_vs = {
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
                attack = 0.05,
                impact = 0.065,
            },
            power_distribution_far = {
                attack = 0.025,
                impact = 0.05,
            },
    
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
        },
    
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    blast_vs = {
        dot_template_name = "burning_dot_1tick",
        dot_balefire_variant = true,
    
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.2, 1.0, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.25 },
        },
    
        armor_modifier = {
            attack = { 1.0, 0.0, 1.0, 1.0, 1.0, 0 },
            impact = { 1.0, 0.25, 1.0, 1.0, 1.0, 0 },
        },
        cleave_distribution = {
            attack = 0.05,
            impact = 0.05,
        },
        default_target = {
            attack_template = "flame_blast",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.5,
            boost_curve_coefficient_headshot = 2.0,
    
    
            power_distribution_near = {
                attack = 0.1,
                impact = 0.275,
            },
            power_distribution_far = {
                attack = 0.05,
                impact = 0.15,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    beam_shot_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.8, 1.5, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.25 },
        },
    
        armor_modifier_near = {
            attack = { 1.0, 0.8, 1.5, 1.0, 1.0, 0 },
            impact = { 1.0, 0.8, 1.0, 1.0, 1.0, 0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.5, 1.0, 1.0, 1.0, 0 },
            impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0 },
        },
        cleave_distribution = {
            attack = 0.15,
            impact = 0.05,
        },
        default_target = {
            attack_template = "wizard_staff_beam_sniper",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 1.0,
    
            power_distribution_near = {
                attack = 0.7,
                impact = 0.3,
            },
            power_distribution_far = {
                attack = 0.5,
                impact = 0.2,
            },
            dot_template_name = "burning_dot_3tick",
            dot_balefire_variant = true,
            range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    flamethrower_spray_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 1.5, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 2.0, 1.5, 2.0, 1.0, 1.0, 0 },
        },
    
        armor_modifier = {
            attack = { 1.0, 1.0, 1.5, 1.0, 1.0, 0 },
            impact = { 2.0, 1.5, 2.0, 1.0, 1.0, 0 },
        },
        cleave_distribution = {
            attack = 0.01,
            impact = 0.01,
        },
        default_target = {
            attack_template = "wizard_staff_beam",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.5,
            boost_curve_coefficient_headshot = 0.0,
    
    
            power_distribution_near = {
                attack = 0.15,
                impact = 0.3,
            },
            power_distribution_far = {
                attack = 0.1,
                impact = 0.25,
            },
    
            range_modifier_settings = drop_off_ranges.flamethrower_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    flamethrower_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.25, 1.5, 1.0, 0.5, 0.25 },
            impact_armor_power_modifer = { 2.0, 0.75, 2.0, 1.0, 1.0, 0 },
        },
    
        armor_modifier = {
            attack = { 1.0, 0.25, 1.5, 1.0, 0.5, 0 },
            impact = { 2.0, 0.6, 2.0, 1.0, 1.0, 0 },
        },
        cleave_distribution = {
            attack = 0.01,
            impact = 0.01,
        },
        default_target = {
            attack_template = "wizard_staff_beam",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 0.0,
    
    
            power_distribution_near = {
                attack = 0.075,
                impact = 0.1,
            },
            power_distribution_far = {
                attack = 0.05,
                impact = 0.05,
            },
    
            dot_template_name = "burning_flamethrower_dot",
            dot_balefire_variant = true,
            range_modifier_settings = drop_off_ranges.flamethrower_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    flamethrower_initial_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.25, 1.0, 1.0, 1.0, 0 },
            impact_armor_power_modifer = { 2.0, 1.5, 2.0, 1.0, 1.0, 0 },
        },
    
        armor_modifier = {
            attack = { 0.5, 0.0, 1.0, 0.25, 0.25, 0},
            impact = { 2.0, 0.65, 2.0, 1.0, 0.5, 0},
        },
        cleave_distribution = {
            attack = 0.01,
            impact = 0.01,
        },
        default_target = {
            attack_template = "wizard_staff_beam",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 0.0,
    
    
            power_distribution_near = {
                attack = 0.1,
                impact = 0.2,
            },
            power_distribution_far = {
                attack = 0.075,
                impact = 0.1,
            },
    
            dot_template_name = "burning_flamethrower_dot",
            dot_balefire_variant = true,
            range_modifier_settings = drop_off_ranges.flamethrower_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    geiser_vs = {
        attack_template = "wizard_staff_geiser",
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 1.5, 1.0, 1.0, 1.0, 0.5 },
        },
        armor_modifier = {
            attack = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.0 },
            impact = { 1.0, 1.5, 1.0, 1.0, 1.0, 0.5 },
        },
        cleave_distribution = {
            attack = 0.20,
            impact = 0.20,
        },
        target_radius = { 0.3, 0.8 },
        default_target = {
            attack_template = "wizard_staff_geiser",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 1,
    
            power_distribution = {
                attack = 0.05*1.24,
                impact = 0.175*1.48,
            },
        },
        targets = {
            [1] = {
                attack_template = "wizard_staff_geiser",
                boost_curve_type = "ninja_curve",
                boost_curve_coefficient = 1,
    
                power_distribution = {
                    attack = 0.3*1.24,
                    impact = 0.7*1.48,
                },
            },
            [2] = {
                attack_template = "wizard_staff_geiser",
                boost_curve_type = "ninja_curve",
                boost_curve_coefficient = 1,
    
                power_distribution = {
                    attack = 0.125*1.24,
                    impact = 0.35*1.48,
                },
            },
        },
        dot_template_name = "burning_dot_1tick",
        dot_balefire_variant = true,
        charge_value = "aoe",
        no_stagger_damage_reduction_ranged = true,
    },
    staff_fireball_charged_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 1.0, 4.0, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.8, 1.0, 1.0, 1.0, 0.25 },
        },
        armor_modifier = {
            attack = { 1.0, 1.0, 4.0, 1.0, 0.1, 0.0 },
            impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.0 },
        },
        cleave_distribution = {
            attack = 1.0,
            impact = 1.0,
        },
        default_target = {
            attack_template = "fireball",
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 1,
    
            power_distribution_near = {
                attack = 0.3,
                impact = 0.5,
            },
            power_distribution_far = {
                attack = 0.3,
                impact = 0.25,
            },
            dot_template_name = "burning_dot_1tick",
            dot_balefire_variant = true,
            range_modifier_settings = drop_off_ranges.shotgun_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },
    fire_spark_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.25 },
            impact_armor_power_modifer = { 2.0, 0.25, 2.0, 1.0, 1.0, 0.25 },
        },
        armor_modifier_near = {
            attack = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.0 },
            impact = { 2.0, 0.25, 2.0, 1.0, 1.0, 0.0 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.0 },
            impact = { 1.5, 0.25, 1.5, 1.0, 1.0, 0.0 },
        },
        cleave_distribution = {
            attack = 0.01,
            impact = 0.01,
        },
        default_target = {
            attack_template = "wizard_staff_spark",
            boost_curve_type = "linesman_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 1.5,
    
            power_distribution_near = {
                attack = 0.125,
                impact = 0.125,
            },
            power_distribution_far = {
                attack = 0.05,
                impact = 0.05,
            },
            range_modifier_settings = drop_off_ranges.machinegun_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },

    
    thorn_sister_poison_vs = {
        cleave_distribution = {
            attack = 0.25,
            impact = 0.25,
        },
        armor_modifier = {
            attack = { 0.8, 0.8, 0.8, 0.8, 0.5, 0.2 },
            impact = { 1.0, 1.0, 1.0, 1.0, 0.5, 0 },
        },
        default_target = {
            damage_type = "arrow_poison_dot",
            attack_template = "arrow_poison_aoe",
    
            power_distribution = {
                attack = 0.005,
                impact = 0.0,
            },
        },
        no_stagger = true,
        charge_value = "n/a",
        no_stagger_damage_reduction_ranged = true,
        is_dot = true,
        deal_min_damage = true,
    },
    burst_thorn_vs = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.5, 1.5, 1.0, 0.5, 0.25 },
            impact_armor_power_modifer = { 1.0, 0.5, 1.0, 1.0, 1.0, 0.5 },
        },
        armor_modifier_near = {
            attack = { 1, 0.3, 1, 0.5, 1.2, 0.0 },
            impact = { 1, 0.4, 1, 1, 1, 1 },
        },
        armor_modifier_far = {
            attack = { 1.0, 0, 1.5, 0.5, 1, 0.0 },
            impact = { 1.0, 0.25, 1.0, 1.0, 1.0, 0.25 },
        },
        cleave_distribution = {
            attack = 0.1,
            impact = 0.1,
        },
        default_target = {
            attack_template = "bolt_carbine",
            boost_curve_type = "smiter_curve",
            boost_curve_coefficient = 0.25,
            boost_curve_coefficient_headshot = 1.5,
    
            power_distribution_near = {
                attack = 0.15,
                impact = 0.12,
            },
            power_distribution_far = {
                attack = 0.125,
                impact = 0.1,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },

    
    staff_suck_damage_vs = {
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
    soul_rip_vs = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 1.4, 3.0, 1.0, 1, 1.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
		},
		armor_modifier_near = {
			attack = { 1.0, 1.0, 2.5, 1.0, 0.75, 0.7 },
			impact = { 1.0, 1.2, 1.0, 1.0, 1.0, 1.0 },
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
				attack = 1,
				impact = 0.6,
			},
			power_distribution_far = {
				attack = 1,
				impact = 0.5,
			},
			range_modifier_settings = drop_off_ranges.sniper_dropoff_ranges,

            attack_player_target_power_modifier = 0.5,
            impact_player_target_power_modifier = 1.5,
		},
		charge_value = "heavy_instant_projectile",
		shield_break = true,
		no_stagger_damage_reduction_ranged = true,
	},
}


damage_templates.bile_troll_sweep = table.clone(damage_templates.playable_boss_melee_frenzy_light_vs)
damage_templates.bile_troll_shove = table.clone(damage_templates.playable_boss_melee_frenzy_light_vs)
damage_templates.bile_troll_smiter = table.clone(damage_templates.playable_boss_melee_scrambler_heavy_vs)

damage_templates.rat_ogre_light_1 = table.clone(damage_templates.playable_boss_melee_frenzy_light_vs)
damage_templates.rat_ogre_light_2 = table.clone(damage_templates.playable_boss_melee_scrambler_light_vs)
damage_templates.rat_ogre_slam_left = table.clone(damage_templates.playable_boss_melee_frenzy_slam_vs)
damage_templates.rat_ogre_slam_right = table.clone(damage_templates.playable_boss_melee_frenzy_slam_vs)

return damage_templates