    
    
    
    
    


local drop_off_ranges = {
	carbine_dropoff_ranges = {
        dropoff_start = 15.0,
        dropoff_end = 30,
    },
	sniper_dropoff_ranges = {
        dropoff_start = 30,
        dropoff_end = 50,
    },
	machinegun_dropoff_ranges = {
        dropoff_start = 10,
        dropoff_end = 30,
    },
}

local damage_templates = {
	armor_breaker = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
			impact = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
		},
		default_target = {
			attack_template = "armor_breaker",
			damage_type = "blunt",
		},
		charge_value = "light_attack",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
	},
	curse_mark_of_nurgle_dot = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.25, 1.0, 3.0, 1.0, 0.5, 0.2 },
			impact = { 1.0, 1.0, 3.0, 1.0, 0.5, 0 },
		},
		default_target = {
			damage_type = "arrow_poison_dot",
			attack_template = "arrow_poison_aoe",

			power_distribution = {
				attack = 0.035,
				impact = 0.0,
			},
		},
		no_stagger = true,
		charge_value = "n/a",
		no_stagger_damage_reduction_ranged = true,
		is_dot = true,
	},
	
	we_deus_01_fast = {
		critical_strike = {
			attack_armor_power_modifer = { 0.8, 0.7, 1.0, 0.75, 1.0, 0.25 },
			impact_armor_power_modifer = { 1.0, 0.7, 1.0, 0.75, 1.0, 0.25 },
		},
		armor_modifier = {
			attack = { 0.6, 0.4, 0.75, 0.5, 0.75, 0.25 },
			impact = { 1.0, 0.5, 1.0, 0.5, 0.75, 0.25 },
		},
		armor_modifier_far = {
			attack = { 0.6, 0.4, 0.75, 0.5, 0.75, 0.25 },
			impact = { 1.0, 0.5, 1.0, 0.75, 0.75, 0.25 },
		},
		cleave_distribution = {
			attack = 0.15,
			impact = 0.15,
		},
		default_target = {
			attack_template = "elven_magic_arrow_carbine",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 1.0,

			power_distribution_near = {
				attack = 0.41,
				impact = 0.3,
			},
			power_distribution_far = {
				attack = 0.3,
				impact = 0.25,
			},
			range_modifier_settings = drop_off_ranges.carbine_dropoff_ranges,
			dot_template_name = "we_deus_01_dot_fast",
		},
		charge_value = "projectile",
		require_damage_for_dot = true,
		no_stagger_damage_reduction_ranged = true,
		ignore_stagger_reduction = true,
		allow_dot_finesse_hit = true,
	},
	



























































































































































































































































































	we_deus_01_dot = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.5, 1.2, 1.5, 1.2, 0.75, 0.2 },
			impact = { 1.0, 0.5, 1.0, 1.0, 1.0, 0 },
		},
		default_target = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			damage_type = "burninating",
			boost_curve_coefficient = 0.2,
			
			power_distribution = {
				attack = 0.07,
				impact = 0.05, 

			},
		},
		charge_value = "n/a",
		no_stagger = true,
		is_dot = true,
		no_stagger_damage_reduction_ranged = true,
	},
	we_deus_01_small_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.0, 1.5, 1.0, 0.75, 0 },
			impact = { 1.0, 0.0, 1.0, 1.0, 0.75, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.1,
				impact = 0.2,
			},
			damage_type = "burn",
			attack_template = "burning",
			dot_template_name = "we_deus_01_dot",
		},
		charge_value = "aoe",
		no_stagger_damage_reduction_ranged = true,
	},
	we_deus_01_small_explosion_glance = {
		armor_modifier = {
			attack = { 1.0, 0.0, 1.5, 1.0, 0.75, 0 },
			impact = { 1.0, 0.0, 1.0, 1.0, 0.75, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.1,
				impact = 0.2,
			},
			damage_type = "burn",
			attack_template = "burning",
			dot_template_name = "we_deus_01_dot",
		},
		charge_value = "aoe",
		no_stagger_damage_reduction_ranged = true,
	},
	we_deus_01_large_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.25, 1.5, 1.0, 0.75, 0 },
			impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.25,
				impact = 2.5,
			},
			damage_type = "burn",
			attack_template = "burning",
			dot_template_name = "we_deus_01_dot",
		},
		charge_value = "aoe",
		no_stagger_damage_reduction_ranged = true,
	},
	we_deus_01_large_explosion_glance = {
		armor_modifier = {
			attack = { 1.0, 0.25, 1.5, 1.0, 0.75, 0 },
			impact = { 1.0, 0.5, 1.0, 1.0, 0.75, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.25,
				impact = 0.5,
			},
			damage_type = "burn",
			attack_template = "burning",
			dot_template_name = "we_deus_01_dot",
		},
		charge_value = "aoe",
		no_stagger_damage_reduction_ranged = true,
	},

























































	staff_magma = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.3, 0.5, 1.0, 1.0, 0.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
		},
		armor_modifier_near = {
			attack = { 1.0, 0.2, 0.4, 0.75, 1.0, 0.0 },
			impact = { 1.0, 0.75, 3.0, 0.0, 1.0, 0.75 },
		},
		armor_modifier_far = {
			attack = { 1.0, 0.0, 0.25, 0.75, 1.0, 0.0 },
			impact = { 1.0, 0.5, 0.5, 0.0, 1.0, 0.5 },
		},
		cleave_distribution = {
			attack = 0.1,
			impact = 0.1,
		},
		default_target = {
			attack_template = "staff_magma",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 0.75,

			power_distribution_near = {
				attack = 0.16,
				impact = 0.2,
			},
			power_distribution_far = {
				attack = 0.07,
				impact = 0.07,
			},
			range_modifier_settings = { 
				dropoff_start = 8,
				dropoff_end = 15,
			},

		},
		charge_value = "instant_projectile",
		shield_break = true,
		no_stagger_damage_reduction_ranged = true,
	},
	geiser_magma = {
		attack_template = "wizard_staff_geiser_magma",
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
			attack_template = "wizard_staff_geiser_magma",
			boost_curve_type = "ninja_curve",
			boost_curve_coefficient = 1,

			power_distribution = {
				attack = 0.05,
				impact = 0.175,
			},
		},
		targets = {
			[1] = {
				attack_template = "wizard_staff_geiser_magma",
				boost_curve_type = "ninja_curve",
				boost_curve_coefficient = 1,

				power_distribution = {
					attack = 0.3,
					impact = 0.7,
				},
			},
			[2] = {
				attack_template = "wizard_staff_geiser_magma",
				boost_curve_type = "ninja_curve",
				boost_curve_coefficient = 1,

				power_distribution = {
					attack = 0.125,
					impact = 0.35,
				},
			},
		},

		dot_balefire_variant = true,
		charge_value = "aoe",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
	},
	holy_hand_grenade = {
		armor_modifier = {
			attack = { 1.0, 1.0, 10.0, 0.0, 1.0 },
			impact = { 1.0, 1.0, 100.0, 0.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 2.5,
				impact = 3.5,
			},
			attack_template = "drakegun",
			damage_type = "grenade",
		},
		is_explosion = true,
		charge_value = "grenade",
		no_stagger_damage_reduction_ranged = true,
	},
	shot_duckfoot = {
		critical_strike = {
			attack_armor_power_modifer = { 1.0, 0.3, 0.5, 1.0, 1.0, 0.0 },
			impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 0.5 },
		},
		armor_modifier_near = {
			attack = { 1.0, 0.2, 0.4, 0.75, 1.0, 0.0 },
			impact = { 1.0, 0.75, 3.0, 0.0, 1.0, 0.75 },
		},
		armor_modifier_far = {
			attack = { 1.0, 0.0, 0.25, 0.75, 1.0, 0.0 },
			impact = { 1.0, 0.5, 0.5, 0.0, 1.0, 0.5 },
		},
		cleave_distribution = {
			attack = 0.1,
			impact = 0.1,
		},
		default_target = {
			attack_template = "shot_shotgun",
			boost_curve_type = "linesman_curve",
			boost_curve_coefficient = 0.75,
			boost_curve_coefficient_headshot = 0.75,
	
			power_distribution_near = {
				attack = 0.125,
				impact = 0.15,
			},
			power_distribution_far = {
				attack = 0.075,
				impact = 0.075,
			},
			range_modifier_settings = drop_off_ranges.machinegun_dropoff_ranges,
		},
		charge_value = "instant_projectile",
		shield_break = true,
		no_stagger_damage_reduction_ranged = true,
	},
	blood_storm = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
			impact = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
		},
		default_target = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			damage_type = "blood_storm",
			boost_curve_coefficient = 0.2,

			power_distribution = {
				attack = 1,
				impact = 0.0,
			},
		},
		charge_value = "n/a",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
		is_dot = true,
	},
	blood_storm_bots = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 0.3, 0.5, 0 },
			impact = { 1.0, 0.5, 1.0, 0.3, 0.5, 0 },
		},
		default_target = {
			attack_template = "light_blunt_tank",
			boost_curve_type = "tank_curve",
			damage_type = "blood_storm",
			boost_curve_coefficient = 0.2,

			power_distribution = {
				attack = 1,
				impact = 0.0,
			},
		},
		charge_value = "n/a",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
		is_dot = true,
	},
	curse_skulls_of_fury_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.5, 3.0, 1.0, 1.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 1.5,
				impact = 2.0,
			},
			attack_template = "skulls_of_fury",
			damage_type = "skulls_of_fury",
		},
		is_explosion = true,
		charge_value = "grenade",
		no_stagger_damage_reduction_ranged = true,
	},
	curse_skulls_of_fury_explosion_glance = {
		armor_modifier = {
			attack = { 1.0, 0.5, 3.0, 1.0, 1.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.5,
				impact = 1.5,
			},
			attack_template = "skulls_of_fury",
			damage_type = "skulls_of_fury",
		},
		is_explosion = true,
		charge_value = "grenade",
		no_stagger_damage_reduction_ranged = true,
	},
	bolt_of_change = {
		armor_modifier = {
			attack = { 1.0, 0.5, 3.0, 3.0, 1.0 },
			impact = { 1.0, 0.5, 100.0, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.5,
				impact = 2.0,
			},
			attack_template = "drakegun",
			damage_type = "bolt_of_change",
		},
		is_explosion = true,
		charge_value = "grenade",
		no_stagger_damage_reduction_ranged = true,
	},
	thorn_skin = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
			impact = { 1.0, 0.5, 1.0, 1.0, 0.5, 0 },
		},
		default_target = {
			attack_template = "armor_breaker",
			damage_type = "cutting",
		},
		charge_value = "light_attack",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
	},
	static_charge = {
		armor_modifier = {
			attack = { 1.0, 0.0, 1.5, 1.0, 0.75, 0 },
			impact = { 0.3, 0.3, 6.0, 1.0, 0.3, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.1,
				impact = 0.7,
			},
			damage_type = "cutting",
			attack_template = "armor_breaker",
		},
		charge_value = "aoe",
		is_explosion = true,
		ignore_stagger_reduction = true,
		no_stagger_damage_reduction_ranged = true,
	},
	homing_skull_explosion = {
		armor_modifier = {
			attack = { 1.0, 0.0, 1.5, 1.0, 0.75, 0 },
			impact = { 0.3, 0.3, 6.0, 1.0, 0.3, 0 },
		},
		default_target = {
			power_distribution = {
				attack = 0.1,
				impact = 0.7,
			},
			damage_type = "cutting",
			attack_template = "armor_breaker",
		},
		stagger_distance_modifier = 0.2,
		charge_value = "aoe",
		is_explosion = true,
		always_stagger_ai = true,
		ignore_stagger_reduction = true,
		no_stagger_damage_reduction_ranged = true,
	},
	static_blade = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 0.45, 0.45, 0.45, 0.45, 0.45, 0.45 },
			impact = { 0.45, 0.45, 0.45, 0.45, 0.45, 0.45 },
		},
		default_target = {
			attack_template = "armor_breaker",
			damage_type = "buff",
		},
		charge_value = "light_attack",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
	},
	belakor_arena_finish = {
		armor_modifier = {
			attack = { 1.0, 0.5, 100.0, 1.0, 1.0 },
			impact = { 1.0, 0.5, 1.5, 1.0, 1.0 },
		},
		default_target = {
			power_distribution = {
				attack = 5.0,
				impact = 0.5,
			},
			damage_type = "belakor_arena_finish",
			attack_template = "belakor_arena_finish",
		},
		is_explosion = true,
		charge_value = "aoe",
		instant_death = true,
		no_stagger_damage_reduction_ranged = true,
	},
	deus_damage_drone = {
		armor_modifier = {
			attack = { 0.2, 0.1, 0.4, 0.2, 0.4, 0.05 },
			impact = { 0.0, 0.0, 0.0, 0.0, 0.0 },
		},
		default_target = {
			attack_template = "bolt_sniper",
			boost_curve_type = "smiter_curve",
			boost_curve_coefficient = 1.0,
	
			power_distribution = {
				attack = 0.3,
				impact = 0.0,
			},
		},
		charge_value = "projectile",
		no_stagger_damage_reduction_ranged = true,
	},
	boon_career_ability_lightning_aoe = {
		cleave_distribution = {
			attack = 0.25,
			impact = 0.25,
		},
		armor_modifier = {
			attack = { 0.45, 0.45, 0.45, 0.45, 0.45, 0.45 },
			impact = { 0.45, 0.45, 0.45, 0.45, 0.45, 0.45 },
		},
		default_target = {
			attack_template = "armor_breaker",
			damage_type = "buff",
		},
		charge_value = "light_attack",
		no_stagger = true,
		no_stagger_damage_reduction_ranged = true,
	},
	periodic_aoe_stagger = {
		armor_modifier = {
			attack = { 0.0, 0.0, 0.0, 0.0, 0.0 , 0},
			impact = { 0.07, 0.5, 2.0, 0.3, 1.0, 1.0 },
		},
		cleave_distribution = "cleave_distribution_push_default",
		default_target = "target_push_Ability",
		charge_value = "ability",
		no_damage = true,
		is_explosion = true,
		no_friendly_fire = true,
	},
	boon_skulls_03 = {
		armor_modifier = {
			attack = { 0, 0, 0, 0, 0, 0 },
			impact = { 1, 1, 15, 1, 1, 1 },
		},
		cleave_distribution = {
			atack = 0,
			impact = 2,
		},
		default_target = "target_push_Ability",
		charge_value = "ability",
		no_damage = true,
		is_explosion = true,
		no_friendly_fire = true,
	},
}

damage_templates.we_deus_01_special_charged = table.clone(damage_templates.we_deus_01_fast) 
damage_templates.we_deus_01_special_charged.default_target.dot_template_name = "we_deus_01_dot_special_charged" 

damage_templates.we_deus_01_charged = table.clone(damage_templates.we_deus_01_fast) 
damage_templates.we_deus_01_charged.default_target.dot_template_name = "we_deus_01_dot_charged" 

DamageProfileTemplates.dr_deus_01 = {
	critical_strike = {
		attack_armor_power_modifer = { 1.0, 1.0, 3.0, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
	},

	armor_modifier_near = {
		attack = { 1.0, 1.0, 3.0, 1.0, 1.0, 1.0 },
		impact = { 1.0, 1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	armor_modifier_far = {
		attack = { 1.0, 0.75, 2.0, 1.0, 0.75, 0.8 },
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
}

DamageProfileTemplates.dr_deus_01_explosion = {
	armor_modifier = {
		attack = { 1.0, 1.0, 3.0, 1.0, 0.5 },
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
}

DamageProfileTemplates.dr_deus_01_glance = table.clone(DamageProfileTemplates.dr_deus_01_explosion)
DamageProfileTemplates.dr_deus_01_glance.default_target.power_distribution.attack = 0.5
DamageProfileTemplates.dr_deus_01_glance.default_target.power_distribution.impact = 1.0
DamageProfileTemplates.dr_deus_01_glance.default_target.attack_template = "drakegun_glance" 
DamageProfileTemplates.dr_deus_01_glance.default_target.damage_type = "grenade_glance" 


DamageProfileTemplates.deus_relic_small_explosion =  table.clone(damage_templates.we_deus_01_small_explosion)
DamageProfileTemplates.deus_relic_small_explosion.default_target.dot_template_name = nil
DamageProfileTemplates.deus_relic_small_explosion_glance =  table.clone(damage_templates.we_deus_01_small_explosion_glance)
DamageProfileTemplates.deus_relic_small_explosion_glance.default_target.dot_template_name = nil
DamageProfileTemplates.deus_relic_large_explosion =  table.clone(damage_templates.we_deus_01_large_explosion)
DamageProfileTemplates.deus_relic_large_explosion.default_target.dot_template_name = nil
DamageProfileTemplates.deus_relic_large_explosion_glance =  table.clone(damage_templates.we_deus_01_large_explosion_glance)
DamageProfileTemplates.deus_relic_large_explosion_glance.default_target.dot_template_name = nil


local kruber_bonus = 1.35

DamageProfileTemplates.medium_slashing_tank_es_01 = {
	targets={
		{
			boost_curve_coefficient_headshot=1,
			power_distribution={
				attack=0.3*kruber_bonus,
				impact=0.2*kruber_bonus,
			},
			boost_curve_type="tank_curve",
			attack_template="slashing_tank",
			armor_modifier={
				attack={ 1.0, 0.5, 1.0, 1.0, 0.75 },
				impact={ 1.0, 1.0, 0.5, 1.0, 0.75 },
			},
		},
		{
			attack_template="slashing_tank",
			power_distribution={
				attack=0.1*kruber_bonus,
				impact=0.15*kruber_bonus,
			},
			boost_curve_type="tank_curve",
		},
		{
			attack_template="light_slashing_tank",
			power_distribution={
				attack=0.075*kruber_bonus,
				impact=0.1*kruber_bonus,
			},
			boost_curve_type="tank_curve",
		},
	},
	armor_modifier={
		impact={1.0, 1.0, 0.5, 1.0, 0.75 },
		attack={1.0, 0.35, 1.0, 1.0, 0.75 },
	},
	default_target={
		attack_template="light_slashing_tank",
		power_distribution={
			attack=0.05*kruber_bonus,
			impact=0.05*kruber_bonus,
		},
		boost_curve_type="tank_curve",
	},
	cleave_distribution={
		impact=0.8,
		attack=0.3,
	},
	charge_value="heavy_attack",
	critical_strike={
		attack_armor_power_modifer={1.0, 0.5, 1.0, 1.0, 1.0 },
		impact_armor_power_modifer={1.0, 1.0, 0.5, 1.0, 1.0 },
	},
	stagger_duration_modifier=1.5,
}

DamageProfileTemplates.medium_stab_es_01 = {
	targets={
	},
	armor_modifier={
		impact={1.0, 1.0, 1.0, 1.0, 0.75 },
		attack={1.0, 0.75, 2.25, 1.0, 0.75 },
	},
	cleave_distribution={
		impact=0.075,
		attack=0.075,
	},
	charge_value="heavy_attack",
	critical_strike={
		attack_armor_power_modifer={1.0, 1.0, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer={1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	default_target={
		boost_curve_coefficient_headshot=2,
		boost_curve_coefficient=1,
		boost_curve_type="ninja_curve",
		power_distribution={
			impact=0.175*kruber_bonus,
			attack=0.3*kruber_bonus,
		},
		attack_template="stab_smiter",
	},
}

DamageProfileTemplates.light_slash_stab_es_01 = {
	targets={
		{
			boost_curve_coefficient_headshot=2,
			boost_curve_coefficient=0.75,
			boost_curve_type="smiter_curve",
			power_distribution={
				impact=0.1*kruber_bonus,
				attack=0.2*kruber_bonus,
			},
			armor_modifier={
				impact={1.0, 0.5, 1.0, 1.0, 0.75 },
				attack={1.0, 0.5, 1.5, 1.0, 0.75 },
			},
			attack_template="stab_smiter",
		},
	},
	armor_modifier={
		impact={1.0, 0.25, 1.0, 1.0, 0.75 },
		attack={1.0, 0.25, 1.5, 1.0, 0.75 },
	},
	cleave_distribution={
		impact=0.075,
		attack=0.075,
	},
	charge_value="light_attack",
	critical_strike={
		attack_armor_power_modifer={1.0, 0.5, 2.0, 1.0, 1.0 },
		impact_armor_power_modifer={1.0, 1.0, 1.0, 1.0, 1.0 },
	},
	default_target={
		boost_curve_coefficient_headshot=2,
		boost_curve_coefficient=0.75,
		boost_curve_type="smiter_curve",
		power_distribution={
			impact=0.075*kruber_bonus,
			attack=0.1*kruber_bonus,
		},
		attack_template="stab_smiter",
	},
}

DamageProfileTemplates.medium_slashing_linesman_spear_es_01 = {
	default_target={
		attack_template="light_slashing_linesman",
		power_distribution={
			impact=0.05*kruber_bonus,
			attack=0.075*kruber_bonus,
		},
		boost_curve_type="linesman_curve",
	},
	armor_modifier={
		impact={1.0, 0.3, 0.5, 1.0, 1.0 },
		attack={1.0, 0.0, 2.0, 1.0, 1.0 },
	},
	targets={
		{
			boost_curve_coefficient_headshot=4,
			power_distribution={
				impact=0.2*kruber_bonus,
				attack=0.175*kruber_bonus,
			},
			attack_template="slashing_linesman",
			boost_curve_type="linesman_curve",
		},
		{
			boost_curve_coefficient_headshot=3,
			power_distribution={
				impact=0.175*kruber_bonus,
				attack=0.125*kruber_bonus,
			},
			attack_template="slashing_linesman",
			boost_curve_type="linesman_curve",
		},
		{
			boost_curve_coefficient_headshot=2.5,
			power_distribution={
				impact=0.1*kruber_bonus,
				attack=0.1*kruber_bonus,
			},
			attack_template="light_slashing_linesman",
			boost_curve_type="linesman_curve",
		},
	},
	charge_value="light_attack",
	critical_strike={
		attack_armor_power_modifer={1.0, 0.5, 2.5, 1.0, 1.0 },
		impact_armor_power_modifer={1.0, 0.5, 0.5, 1.0, 1.0 },
	},
	cleave_distribution={
		impact=0.2,
		attack=0.35,
	},
}

DamageProfileTemplates.medium_slashing_smiter_es_01 = {
	shield_break=true,
	targets={
	},
	armor_modifier={
		impact={1.0, 0.6, 1.0, 1.0, 0.75},
		attack={1.0, 0.8, 1.75, 1.0, 0.75},
	},
	cleave_distribution={
		impact=0.075,
		attack=0.075,
	},
	charge_value="light_attack",
	critical_strike={
		attack_armor_power_modifer={1.0, 0.8, 2.5, 1.0, 1.0},
		impact_armor_power_modifer={1.0, 0.8, 1.0, 1.0, 1.0, 0.5},
	},
	default_target={
		attack_template="slashing_smiter",
		boost_curve_coefficient=2,
		power_distribution={
			impact=0.25*kruber_bonus,
			attack=0.4*kruber_bonus,
		},
		boost_curve_type="smiter_curve",
	},
}

return damage_templates
