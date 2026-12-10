    
    
    
    
    

local drop_off_ranges = {
    carbine_dropoff_ranges = {
        dropoff_start = 15.0,
        dropoff_end = 30,
    },
}

local damage_templates = {
    burst_thorn = {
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
                attack = 0.12,
                impact = 0.12,
            },
            power_distribution_far = {
                attack = 0.1,
                impact = 0.1,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
        },
        charge_value = "projectile",
        no_stagger_damage_reduction_ranged = true,
    },

    spirit_storm = {
        default_target = {
        },
        charge_value = "instant_projectile"
    },
    medium_javelin_smiter_stab = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.4, 2.2, 1.0, 1.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        armor_modifier = {
            attack = { 1.0, 0.25, 2.0, 1.0, 0.75 },
            impact = { 1.0, 0.75, 1.0, 1.0, 0.75 },
        },
        cleave_distribution = {
            attack = 0.075,
            impact = 0.075,
        },
        default_target = {
            attack_template = "stab_smiter",
    
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 2.2,
            
            power_distribution = {
                attack = 0.25,
                impact = 0.125,
            },
        },

        melee_boost_override = 2.8,
        charge_value = "light_attack",
    },
    medium_javelin_smiter_stab_bleed = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.4, 2.2, 1.0, 1.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        armor_modifier = {
            attack = { 1.0, 0.25, 2.1, 1.0, 0.75 },
            impact = { 1.0, 0.75, 1.0, 1.0, 0.75 },
        },
        cleave_distribution = {
            attack = 0.075,
            impact = 0.075,
        },
        default_target = {
            attack_template = "stab_smiter",
    
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 1.0,
            boost_curve_coefficient_headshot = 2.2,
            dot_template_name = "weapon_bleed_dot_javelin",
            power_distribution = {
                attack = 0.25,
                impact = 0.125,
            },
            melee_boost_override = 2.8,
        },

        charge_value = "light_attack",
    },

    heavy_javelin_smiter_stab_bleed = {
        critical_strike = {
            attack_armor_power_modifer = { 1.0, 0.5, 2.2, 1.0, 1.0 },
            impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0 },
        },
        cleave_distribution = {
            attack = 0.075,
            impact = 0.075,
        },
        armor_modifier = {
            attack = { 1.0, 0.3, 2.0, 1.0, 0.75 },
            impact = { 1.0, 0.5, 1.0, 1.0, 0.75 },
        },
        default_target = {
            attack_template = "heavy_stab_smiter",
    
            boost_curve_type = "ninja_curve",
            boost_curve_coefficient = 0.75,
            boost_curve_coefficient_headshot = 1.0,
            
            power_distribution = {
                attack = 0.2,
                impact = 0.15,
            },
        },
        targets = {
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
        charge_value = "heavy_attack",
    },

    thrown_javelin = {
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
                attack = 0.76,
                impact = 0.85,
            },
            power_distribution_far = {
                attack = 0.55,
                impact = 0.4,
            },
            range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges, 
        },
        charge_value = "projectile",
        shield_break = true,
        no_stagger_damage_reduction_ranged = true,
    },

    thorn_wall_explosion = {
        armor_modifier = {
            attack = { 1.0, 0.5, 1, 1.0, 0.25 },
            impact = { 1.0, 0.5, 1, 1.0, 0.25 },
        },
        cleave_distribution = {
            attack = 0.2,
            impact = 1.0,
        },
        default_target = {
            power_distribution = {
                attack = 0.2,
                impact = 1.0,
            },
            attack_template = "blade_storm",
            damage_type = "grenade",
        },
        is_explosion = true,
        charge_value = "ability",
        no_stagger_damage_reduction_ranged = true,
    },

    thorn_sister_talent_explosion = {
        armor_modifier = {
            attack = { 0.1, 0.1, 0.1, 0.1, 0.1 },
            impact = { 0.1, 0.1, 0.1, 0.1, 0.1 },
        },
        cleave_distribution = {
            attack = 0,
            impact = 0,
        },
        default_target = {
            attack_template = "basic_sweep_push",
            boost_curve_type = "default",
            power_distribution = {
                attack = 0.01,
                impact = 0.01,
            },
            damage_type = "push",
        },
        is_push = true,
    	charge_value = "action_push",
        damage_type = "push",
    },

    thorn_sister_poison = {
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

    thorn_wall_explosion_improved_damage = {
        armor_modifier = {
            attack = { 0.1, 0.1, 0.1, 0.1, 0.1 , 1},
            impact = { 0.35, 0.5, 100.0, 0.5, 1.5, 1 },
        },
        cleave_distribution = {
            attack = 1,
            impact = 1,
        },
        default_target = {
            power_distribution = {
                attack = 0.01,
                impact = 2,
            },
            attack_template = "blade_storm",
            damage_type = "grenade",
        },
        is_explosion = true,
        charge_value = "ability",
        no_stagger_damage_reduction_ranged = true,
    },
}

return damage_templates