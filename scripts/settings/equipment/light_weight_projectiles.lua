LightWeightProjectiles = {}

LightWeightProjectiles.ratling_gunner = {
	projectile_speed			= 80,
	projectile_max_range		= 50,
	spread 						= math.degrees_to_radians(7),  
	impact_push_speed			= 1.5,

	attack_power_level			= { 20, 40, 120, 200, 250, 250, 250, 250, 40 },
	damage_profile				= "ratling_gunner",
	hit_effect 					= "ratling_gunner",

	light_weight_projectile_effect	= "ratling_gun_bullet",
}


LightWeightProjectiles.ratling_gunner_vs = {
	projectile_speed			= 100,
	projectile_max_range		= 75,
	spread 						= math.degrees_to_radians(1.0),  
	impact_push_speed			= 1.3,

	attack_power_level			= { 13, 26, 90, 130, 160, 160, 160, 160, 40 },
	damage_profile				= "ratling_gunner_vs",
	hit_effect 					= "ratling_gunner",

	light_weight_projectile_effect	= "ratling_gun_bullet_vs",
}


LightWeightProjectiles.stormfiend_boss = {
	projectile_speed			= 80,
	projectile_max_range		= 50,
	spread 						= math.degrees_to_radians(4.5),  
	impact_push_speed			= 3.0,

	attack_power_level			= { 20, 40, 60, 80, 120, 120, 120, 120, 40 },
	damage_profile				= "stormfiend_boss",
	hit_effect 					= "ratling_gunner",

	light_weight_projectile_effect	= "stormfiend_gun_bullet",
}

LightWeightProjectiles.stormfiend_boss_narrow = {
	projectile_speed			= 80,
	projectile_max_range		= 50,
	spread 						= math.degrees_to_radians(4),  
	impact_push_speed			= 2.5,

	attack_power_level			= { 40, 80, 120, 160, 180, 180, 180, 180 },
	damage_profile				= "stormfiend_boss_narrow",
	hit_effect 					= "ratling_gunner",

	light_weight_projectile_effect	= "stormfiend_gun_bullet",
}

LightWeightProjectiles.stormfiend_boss_dual_intro = {
	projectile_speed			= 80,
	projectile_max_range		= 50,
	spread 						= math.degrees_to_radians(4),  
	impact_push_speed			= 2.5,

	attack_power_level			= { 40, 80, 120, 160, 180, 180, 180, 180 },
	damage_profile				= "stormfiend_boss_dual_intro",
	hit_effect 					= "ratling_gunner",

	light_weight_projectile_effect	= "stormfiend_gun_bullet",
}

LightWeightProjectiles.ratling_gunner_backdrop = {
	projectile_speed			= 80,
	projectile_max_range		= 500,
	spread 						= math.degrees_to_radians(2.5),  
	impact_push_speed			= 2.5,

	attack_power_level			= { 200, 300, 450, 600, 650, 650, 650, 650},
	damage_profile				= "ratling_gunner_backdrop",
	hit_effect 					= "autocannon",

	light_weight_projectile_effect	= "autocannon_backdrop_bullet",
}

DLCUtils.merge("light_weight_projectiles", LightWeightProjectiles)
