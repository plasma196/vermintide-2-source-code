require "scripts/settings/explosion_utils"

ExplosionTemplates = { }

ExplosionTemplates.machinegun_poison_arrow = {
	explosion = {
		radius = 1.0,
		damage_profile = "poison_aoe",

		effect_name = "fx/wpnfx_poison_arrow_impact_machinegun",
		sound_event_name = "arrow_hit_poison_cloud",

		use_attacker_power_level = true,

		no_prop_damage = true,
	},
}

ExplosionTemplates.carbine_poison_arrow = {
	explosion = {
		radius = 2.0,
		damage_profile = "poison_aoe",

		effect_name = "fx/wpnfx_poison_arrow_impact_carbine",
		sound_event_name = "arrow_hit_poison_cloud",

		use_attacker_power_level = true,

		no_prop_damage = true,
	},
}

ExplosionTemplates.fireball = {
	explosion = {
		radius_min = 0.5,
		radius_max = 1,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.25,

		damage_profile = "fireball_explosion",
		damage_profile_glance = "fireball_explosion_glance",

		max_damage_radius_min = 0.1,
		max_damage_radius_max = 0.75,

		effect_name = "fx/wpnfx_drake_pistols_projectile_impact",
		sound_event_name = "drakepistol_hit",
	},
}

ExplosionTemplates.drake_pistol_aoe = {
	explosion = {
		radius_min = 0.5,
		radius_max = 1,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.25,

		damage_profile = "fireball_explosion",
		damage_profile_glance = "fireball_explosion_glance",

		max_damage_radius_min = 0.1,
		max_damage_radius_max = 0.75,

		effect_name = "fx/wpnfx_drake_pistols_projectile_impact",
		sound_event_name = "drakepistol_hit",
	},
}

ExplosionTemplates.fireball_charged = {
	explosion = {
		radius_min = 1.25,
		radius_max = 3.0,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.25,
		

		damage_profile = "fireball_charged_explosion",
		damage_profile_glance = "fireball_charged_explosion_glance",

		max_damage_radius_min = 0.5,
		max_damage_radius_max = 2.0,

		alert_enemies = true,
		alert_enemies_radius = 10,

		effect_name = "fx/wpnfx_fireball_charged_impact_remap",
		sound_event_name = "fireball_big_hit",
	},
}

ExplosionTemplates.flaming_flail_impact = {
	explosion = {
		radius_min = 0.5,
		radius_max = 1,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.25,

		damage_profile = "fireball_explosion",
		damage_profile_glance = "fireball_explosion_glance",

		max_damage_radius_min = 0.1,
		max_damage_radius_max = 0.75,

		effect_name = "fx/wpnfx_flaming_flail_hit_01_remap",
		sound_event_name = "drakepistol_hit",
		no_friendly_fire = true,
	},
}

ExplosionTemplates.flaming_flail_impact_heavy = {
	explosion = {
		radius_min = 1.5,
		radius_max = 3,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.1,
		

		damage_profile = "flaming_flail_explosion",
		damage_profile_glance = "flaming_flail_explosion_glance",

		max_damage_radius_min = 0.2,
		max_damage_radius_max = 0.25,

		alert_enemies = false,
		alert_enemies_radius = 10,

		effect_name = "fx/wpnfx_flaming_flail_hit_01_remap",
		sound_event_name = "fireball_big_hit",

		exponential_falloff = true,
		no_friendly_fire = true,
	},
}

ExplosionTemplates.sienna_unchained_burning_enemies_explosion = {
	explosion = {


		radius_min = 2, 
		radius_max = 3, 
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.01,
		


		damage_profile = "sienna_unchained_burning_enemies_explosion", 
		damage_profile_glance = "sienna_unchained_burning_enemies_explosion_glance", 

		max_damage_radius_min = 0.5,
		max_damage_radius_max = 2.0,
		no_friendly_fire = true,

		alert_enemies = true,
		alert_enemies_radius = 10,

		effect_name = "fx/wpnfx_fireball_charged_impact",
		sound_event_name = "fireball_big_hit",
	},
}

ExplosionTemplates.grenade = {
	is_grenade = true,
	explosion = {
		radius = 5.0,
		max_damage_radius = 2.0,

		difficulty_power_level = {
			easy = { power_level = 200, power_level_glance = 100 },
			normal = { power_level = 400, power_level_glance = 200 },
			hard = { power_level = 600, power_level_glance = 300 },
			harder = { power_level = 800, power_level_glance = 400 },
			hardest = { power_level = 1000, power_level_glance = 500 },
			cataclysm = { power_level = 1100, power_level_glance = 550 },
			cataclysm_2 = { power_level = 1150, power_level_glance = 575 },
			cataclysm_3 = { power_level = 1200, power_level_glance = 600 },
			versus_base = { power_level = 400, power_level_glance = 200 },
		},

		attack_template = "grenade",
		dont_rotate_fx = true,

		damage_profile = "frag_grenade",
		damage_profile_glance = "frag_grenade_glance",

		alert_enemies = true,
		alert_enemies_radius = 20,

		effect_name = "fx/wpnfx_frag_grenade_impact",
		sound_event_name = "player_combat_weapon_grenade_explosion",

		camera_effect = {
			shake_name = "frag_grenade_explosion",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},
	},
}

ExplosionTemplates.engineer_grenade = {
	is_grenade = true,
	explosion = {
		radius = 2.5, 

		max_damage_radius = 1.0,

		difficulty_power_level = {
			easy = { power_level = 200, power_level_glance = 100 },
			normal = { power_level = 400, power_level_glance = 200 },
			hard = { power_level = 600, power_level_glance = 300 },
			harder = { power_level = 800, power_level_glance = 400 },
			hardest = { power_level = 1000, power_level_glance = 500 },
			cataclysm = { power_level = 1100, power_level_glance = 550 },
			cataclysm_2 = { power_level = 1150, power_level_glance = 575 },
			cataclysm_3 = { power_level = 1200, power_level_glance = 600 },
			versus_base = { power_level = 400, power_level_glance = 200 },
		},

		attack_template = "grenade",
		dont_rotate_fx = true,

		damage_profile = "engineer_grenade",
		damage_profile_glance = "engineer_grenade_glance",

		alert_enemies = true,
		alert_enemies_radius = 20,

		effect_name = "fx/wpnfx_grenade_impact", 

		sound_event_name = "player_combat_weapon_grenade_explosion", 


		camera_effect = {
			shake_name = "frag_grenade_explosion",
			near_distance = 5,
			far_distance = 20,
			near_scale = 0.5,
			far_scale = 0.15,
		},
	},
}

ExplosionTemplates.explosive_barrel = {
	explosion = {
		radius = 6.0,
		max_damage_radius = 1.75,
		

		difficulty_power_level = {
			easy = { power_level = 200, power_level_glance = 100 },
			normal = { power_level = 400, power_level_glance = 200 },
			hard = { power_level = 600, power_level_glance = 300 },
			harder = { power_level = 800, power_level_glance = 400 },
			hardest = { power_level = 1000, power_level_glance = 500 },
			cataclysm = { power_level = 1100, power_level_glance = 550 },
			cataclysm_2 = { power_level = 1150, power_level_glance = 575 },
			cataclysm_3 = { power_level = 1200, power_level_glance = 600 },
			versus_base = { power_level = 400, power_level_glance = 200 },
		},
		damage_profile = "explosive_barrel",

		attack_template = "drakegun",
		dot_template_name = "burning_dot_1tick",

		effect_name = "fx/wpnfx_barrel_explosion",
		sound_event_name = "player_combat_weapon_grenade_explosion",

		alert_enemies = true,
		alert_enemies_radius = 10,

		allow_friendly_fire_override = true,
	},
}

ExplosionTemplates.lamp_oil = {
	explosion = {
		radius = 3,
		max_damage_radius = 1.5,
		

		difficulty_power_level = {
			easy = { power_level = 100, power_level_glance = 50 },
			normal = { power_level = 200, power_level_glance = 100 },
			hard = { power_level = 300, power_level_glance = 150 },
			harder = { power_level = 400, power_level_glance = 200 },
			hardest = { power_level = 500, power_level_glance = 250 },
			cataclysm = { power_level = 550, power_level_glance = 275 },
			cataclysm_2 = { power_level = 600, power_level_glance = 300 },
			cataclysm_3 = { power_level = 650, power_level_glance = 325 },
			versus_base = { power_level = 200, power_level_glance = 100 },
		},

		damage_profile = "explosive_barrel",

		attack_template = "fire_grenade_explosion",
		dot_template_name = "burning_dot_3tick",

		alert_enemies = true,
		alert_enemies_radius = 15,

		effect_name = "fx/wpnfx_fire_grenade_impact",
		sound_event_name = "fireball_big_hit",

		allow_friendly_fire_override = true,
	},
	aoe = {
		attack_template = "fire_grenade_dot",
		dot_template_name = "burning_dot_1tick",


		damage_interval = 1,
		radius = 6,
		duration = 5,
		player_screen_effect_name = nil,
		sound_event_name = "player_combat_weapon_fire_grenade_explosion",
		effect_name = nil,
		extra_effect_name = nil,
		nav_mesh_effect = {
			particle_name = "fx/wpnfx_fire_grenade_impact_remains",
			particle_spacing = 0.9,
			particle_radius = 2,
		},
		area_damage_template = "explosion_template_aoe",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "fire_grenade",
	},
}

ExplosionTemplates.warpfire_explosion = {
	explosion = {
		radius = 5,
		max_damage_radius = 2.5,
		difficulty_power_level = {
			easy = { power_level = 200, power_level_glance = 100 },
			normal = { power_level = 100, power_level_glance = 100 },
			hard = { power_level = 200, power_level_glance = 200 },
			harder = { power_level = 300, power_level_glance = 300 },
			hardest = { power_level = 400, power_level_glance = 400 },
			cataclysm = { power_level = 600, power_level_glance = 300 },
			cataclysm_2 = { power_level = 800, power_level_glance = 400 },
			cataclysm_3 = { power_level = 1000, power_level_glance = 500 },
			versus_base = { power_level = 100, power_level_glance = 100 },
		},

		damage_profile = "warpfire_thrower_explosion",

		alert_enemies = true,
		alert_enemies_radius = 15,

		effect_name = "fx/chr_warp_fire_explosion_01",
		sound_event_name = "Play_enemy_combat_warpfire_backpack_explode",

		allow_friendly_fire_override = true,
	},
}

ExplosionTemplates.huge_boss_explosion = {
	explosion = {
		radius = 25,
		max_damage_radius = 2.5,
		difficulty_power_level = {
			easy = { power_level = 1000, power_level_glance = 1000 },
			normal = { power_level = 1000, power_level_glance = 1000 },
			hard = { power_level = 1000, power_level_glance = 1000 },
			harder = { power_level = 1000, power_level_glance = 1000 },
			hardest = { power_level = 1000, power_level_glance = 1000 },
			cataclysm = { power_level = 1000, power_level_glance = 1000 },
			cataclysm_2 = { power_level = 1000, power_level_glance = 1000 },
			cataclysm_3 = { power_level = 1000, power_level_glance = 1000 },
			versus_base = { power_level = 1000, power_level_glance = 1000 },
		},

		collision_filter = "filter_explosion_overlap",
		damage_profile = "huge_boss_explosion",

		effect_name = "fx/warpfire_explosion_huge_01",
		sound_event_name = "Play_enemy_combat_warpfire_backpack_explode",

		ignore_attacker_unit = true,
		only_line_of_sight = true,
	},
}


ExplosionTemplates.troll_chief_rage_explosion = {
	explosion = {
		radius = 24,
		max_damage_radius = 12,
		
		difficulty_power_level = {
			easy = { power_level = 800, power_level_glance = 800 },
			normal = { power_level = 800, power_level_glance = 800 },
			hard = { power_level = 800, power_level_glance = 800 },
			harder = { power_level = 800, power_level_glance = 800 },
			hardest = { power_level = 800, power_level_glance = 800 },
			cataclysm = { power_level = 800, power_level_glance = 800 },
			cataclysm_2 = { power_level = 800, power_level_glance = 800 },
			cataclysm_3 = { power_level = 800, power_level_glance = 800 },
			versus_base = { power_level = 800, power_level_glance = 800 },
		},
		damage_profile = "standard_bearer_explosion",
		attack_template = "loot_rat_explosion",
		effect_name = "fx/chr_beastmen_standard_bearer_start_01",
		allow_friendly_fire_override = true,

		catapult_players = true,
		catapult_force = 12,
		catapult_force_z = 4,

		camera_effect = {
			shake_name = "troll_chief_rage_explosion",
			near_distance = 12,
			far_distance = 24,
			near_scale = 1,
			far_scale = 0.5,
		},
	},
}


ExplosionTemplates.overcharge_explosion_dwarf = {
	explosion = {
		radius = 5,
		max_damage_radius = 4.0,
		power_level = 500,

		damage_profile = "overcharge_explosion",
		damage_profile_glance = "overcharge_explosion_glance",

		attack_template = "drakegun",

		effect_name = "fx/chr_overcharge_explosion_dwarf",
		sound_event_name = "emitter_dwarf_bomb_explosion",

		alert_enemies = true,
		alert_enemies_radius = 10,

		ignore_attacker_unit = true,
	},
}

ExplosionTemplates.overcharge_explosion_brw = {
	explosion = {
		radius = 5,
		max_damage_radius = 4.0,
		power_level = 500,

		damage_profile = "overcharge_explosion",
		damage_profile_glance = "overcharge_explosion_glance",

		attack_template = "drakegun",

		effect_name = "fx/wpnfx_staff_geiser_fire_large",
		sound_event_name = "player_combat_weapon_staff_overcharge_explosion",

		alert_enemies = true,
		alert_enemies_radius = 10,

		ignore_attacker_unit = true,
	},
}

ExplosionTemplates.overcharge_explosion_necromancer = table.clone(ExplosionTemplates.overcharge_explosion_brw)
ExplosionTemplates.overcharge_explosion_necromancer.explosion.effect_name = "fx/player_overcharge_explosion_necromancer"

ExplosionTemplates.explosion_bw_unchained_ability = {
	explosion = {
		radius = 5,
		max_damage_radius = 3.0,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.25,

		damage_profile = "overcharge_explosion_ability",
		damage_profile_glance = "overcharge_explosion_glance_ability",

		attack_template = "drakegun",

		effect_name = "fx/chr_unchained_living_bomb_3p",
		sound_event_name = "player_combat_weapon_staff_overcharge_explosion",

		alert_enemies = true,
		alert_enemies_radius = 10,

		ignore_attacker_unit = true,
		no_friendly_fire = true,
	},
}

ExplosionTemplates.explosion_bw_unchained_ability_increased_radius = {
	explosion = {
		radius = 5,
		max_damage_radius = 3.0,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.25,

		damage_profile = "overcharge_explosion_strong_ability",
		attack_template = "drakegun",


		effect_name = "fx/chr_unchained_living_bomb_3p",
		sound_event_name = "player_combat_weapon_staff_overcharge_explosion",

		alert_enemies = true,
		alert_enemies_radius = 15,
		no_friendly_fire = true,

		ignore_attacker_unit = true,
	},
}

ExplosionTemplates.fire_grenade = {
	is_grenade = true,
	explosion = {
		radius = 2,
		max_damage_radius = 1,

		difficulty_power_level = {
			easy = { power_level = 59, power_level_glance = 50 },
			normal = { power_level = 50, power_level_glance = 50 },
			hard = { power_level = 50, power_level_glance = 75 },
			harder = { power_level = 100, power_level_glance = 100 },
			hardest = { power_level = 200, power_level_glance = 150 },
			cataclysm = { power_level = 300, power_level_glance = 150 },
			cataclysm_2 = { power_level = 400, power_level_glance = 200 },
			cataclysm_3 = { power_level = 500, power_level_glance = 250 },
			versus_base = { power_level = 50, power_level_glance = 50 },
		},
		damage_profile = "explosive_barrel",
	
		dot_template_name = "burning_dot_1tick",

		alert_enemies = true,
		alert_enemies_radius = 15,

		dont_rotate_fx = true,
		effect_name = "fx/wpnfx_fire_grenade_impact",
		sound_event_name = "fireball_big_hit",

	},
	aoe = {
		attack_template = "fire_grenade_dot",
		dot_template_name = "burning_dot_fire_grenade",

		damage_interval = 1,
		radius = 6,
		duration = 5,
		player_screen_effect_name = nil,
		sound_event_name = "player_combat_weapon_fire_grenade_explosion",
		effect_name = nil,
		extra_effect_name = nil,
		nav_mesh_effect = {
			particle_name = "fx/wpnfx_fire_grenade_impact_remains",
			particle_spacing = 0.9,
			particle_radius = 2,
		},
		area_damage_template = "explosion_template_aoe",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "fire_grenade",
	},
}

ExplosionTemplates.frag_fire_grenade = {
	is_grenade = true,
	explosion = {
		radius = 5.0,
		max_damage_radius = 2.0,

		difficulty_power_level = {
			easy = { power_level = 200, power_level_glance = 100 },
			normal = { power_level = 400, power_level_glance = 200 },
			hard = { power_level = 600, power_level_glance = 300 },
			harder = { power_level = 800, power_level_glance = 400 },
			hardest = { power_level = 1000, power_level_glance = 500 },
			cataclysm = { power_level = 1100, power_level_glance = 550 },
			cataclysm_2 = { power_level = 1150, power_level_glance = 575 },
			cataclysm_3 = { power_level = 1200, power_level_glance = 600 },
			versus_base = { power_level = 400, power_level_glance = 200 },
		},

		attack_template = "grenade",
		dont_rotate_fx = true,

		damage_profile = "frag_grenade",
		damage_profile_glance = "frag_grenade_glance",

		alert_enemies = true,
		alert_enemies_radius = 20,

		effect_name = "fx/wpnfx_frag_grenade_impact",
		sound_event_name = "player_combat_weapon_grenade_explosion",

		camera_effect = {
			shake_name = "frag_grenade_explosion",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},
	},
	aoe = {
		attack_template = "fire_grenade_dot",
		dot_template_name = "burning_dot_fire_grenade",

		damage_interval = 1,
		radius = 6,
		duration = 5,
		player_screen_effect_name = nil,
		sound_event_name = "player_combat_weapon_fire_grenade_explosion",
		effect_name = nil,
		extra_effect_name = nil,
		nav_mesh_effect = {
			particle_name = "fx/wpnfx_fire_grenade_impact_remains",
			particle_spacing = 0.9,
			particle_radius = 2,
		},
		area_damage_template = "explosion_template_aoe",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "fire_grenade",
	},
}

ExplosionTemplates.conflag = {
	aoe = {
		attack_template = "wizard_staff_geiser",
		dot_template_name = "burning_dot_1tick",
		dot_balefire_variant = true,

		damage_interval = 1,
		radius = 4,
		duration = 2,
		player_screen_effect_name = nil,
		
		effect_name = nil,
		extra_effect_name = nil,
		nav_mesh_effect = {
			particle_name = "fx/wpnfx_fire_grenade_impact_remains_remap",
			particle_spacing = 0.9,
			particle_radius = 2,
		},
		area_damage_template = "explosion_template_aoe",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "fire_grenade",
	},
}

ExplosionTemplates.conflag_vs = {
	aoe = {
		attack_template = "wizard_staff_geiser",
		dot_template_name = "burning_dot_1tick_vs",
		dot_balefire_variant = true,

		damage_interval = 1,
		radius = 4,
		duration = 2,
		player_screen_effect_name = nil,
		
		effect_name = nil,
		extra_effect_name = nil,
		nav_mesh_effect = {
			particle_name = "fx/wpnfx_fire_grenade_impact_remains_remap",
			particle_spacing = 0.9,
			particle_radius = 2,
		},
		area_damage_template = "explosion_template_aoe",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "fire_grenade",
	},
}

ExplosionTemplates.portal_transformer = {
	explosion = {
		radius = 5,
		max_damage_radius = 2.0,
		power_level = 500,

		damage_profile = "default",
		damage_profile_glance = "default",

		alert_enemies = false,
		player_push_speed = 5,
		allow_friendly_fire_override = true,
		level_unit_damage = true,
	},
}

ExplosionTemplates.elven_ruins_finish = {
	explosion = {
		radius = 50,
		power_level = 2000,

		damage_profile = "elven_ruins_finish",
		collision_filter = "filter_simple_explosion_overlap",

		alert_enemies = false,
		no_aggro = true,
		player_push_speed = 5,
		level_unit_damage = true,
	},
}

ExplosionTemplates.military_finish = {
	explosion = {
		radius = 300,
		power_level = 1000,

		damage_profile = "military_finish",
		collision_filter = "filter_simple_explosion_overlap",

		alert_enemies = false,
		no_aggro = true,
		player_push_speed = 5,
		level_unit_damage = true,
	},
}

ExplosionTemplates.doomwheel_finish = {
	explosion = {
		radius = 5,
		power_level = 1000,

		damage_profile = "military_finish",
		collision_filter = "filter_simple_explosion_overlap",

		alert_enemies = false,
		no_aggro = true,
		player_push_speed = 5,
		level_unit_damage = true,
	},
}

ExplosionTemplates.bardin_slayer_activated_ability_landing_stagger = {
	explosion = {
		radius = 4,
		max_damage_radius = 2,

		damage_profile = "slayer_leap_landing",
		attack_template = "drakegun",

		attacker_power_level_offset = 0.25,
		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.bardin_slayer_activated_ability_landing_stagger_impact = table.clone(ExplosionTemplates.bardin_slayer_activated_ability_landing_stagger)
ExplosionTemplates.bardin_slayer_activated_ability_landing_stagger_impact.explosion.radius = 6
ExplosionTemplates.bardin_slayer_activated_ability_landing_stagger_impact.explosion.max_damage_radius = 3
ExplosionTemplates.bardin_slayer_activated_ability_landing_stagger_impact.explosion.damage_profile = "slayer_leap_landing_impact"

ExplosionTemplates.cannon_ball_throw = {
	explosion = {
		radius = 10,
		max_damage_radius = 5,
		power_level = 300,

		damage_profile = "cannonball_impact",
		attack_template = "drakegun",

		ignore_players = true,
		no_prop_damage = true,
		ignore_attacker_unit = true,
		level_unit_damage = true,

		effect_name = "fx/wpnfx_frag_grenade_impact",
		sound_event_name = "player_combat_weapon_grenade_explosion",

		camera_effect = {
			shake_name = "frag_grenade_explosion",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},

		
		
		on_death_func = function ( hit_unit )
			local stat_names = {"forest_fort_kill_cannonball", "forest_fort_kill_cannonball_cata"}
			for i = 1, #stat_names do
				local current_difficulty = Managers.state.difficulty:get_difficulty()
				local allowed_difficulties = QuestSettings.allowed_difficulties[stat_names[i]]
				local allowed_difficulty = allowed_difficulties[current_difficulty]

				local death_extension = ScriptUnit.extension(hit_unit, "death_system")

				if allowed_difficulty and not death_extension:has_death_started() then
					
					local local_player = Managers.player:local_player()
					local status_extension = ScriptUnit.has_extension( local_player.player_unit, "status_system" )

					if status_extension and not status_extension.completed_cannonball_challenge then
						status_extension.num_cannonball_kills = (status_extension.num_cannonball_kills and status_extension.num_cannonball_kills + 1) or 1

						if status_extension.num_cannonball_kills >= QuestSettings.forest_fort_kill_cannonball then
							local statistics_db = Managers.player:statistics_db()
							statistics_db:increment_stat_and_sync_to_clients(stat_names[i])





							status_extension.num_cannonball_kills = nil
							status_extension.completed_cannonball_challenge = true
						end




					end
				end
			end
		end
	},
}

ExplosionTemplates.victor_captain_activated_ability_stagger = {
	explosion = {
		radius = 10,
		max_damage_radius = 2,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.victor_captain_activated_ability_stagger_ping_debuff = {
	explosion = {
		radius = 10,
		max_damage_radius = 2,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		enemy_debuff = {"defence_debuff_enemies"}, 


		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.victor_captain_activated_ability_stagger_ping_debuff_improved = {
	explosion = {
		radius = 10,
		max_damage_radius = 2,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		enemy_debuff = {"defence_debuff_enemies", "victor_witchhunter_improved_damage_taken_ping"}, 


		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.sienna_adept_activated_ability_start_stagger = {
	explosion = {
		radius = 3,
		max_damage_radius = 1.5,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		effect_name = "fx/wpnfx_fireball_charged_impact",

		dot_template_name = "burning_dot_1tick",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.sienna_adept_activated_ability_step_stagger = {
	explosion = {
		radius = 4,
		max_damage_radius = 2,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		effect_name = "fx/brw_adept_skill_03",

		dot_template_name = "burning_dot_1tick",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.sienna_adept_activated_ability_end_stagger = {
	explosion = {
		radius = 4,
		max_damage_radius = 2,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		effect_name = "fx/brw_adept_skill_01",

		dot_template_name = "burning_dot_1tick",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.sienna_adept_activated_ability_end_stagger_improved = {
	explosion = {
		radius = 5,
		max_damage_radius = 3,

		damage_profile = "ability_push",
		attack_template = "drakegun",

		effect_name = "fx/brw_adept_skill_01",

		dot_template_name = "burning_dot",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		ignore_attacker_unit = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.kruber_mercenary_activated_ability_stagger = {
	explosion = {
		radius = 10,
		max_damage_radius = 3,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.01,

		damage_profile = "ability_push",

		no_friendly_fire = true,
		no_prop_damage = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.bardin_ranger_activated_ability_stagger = {
	explosion = {
		radius = 7,
		max_damage_radius = 2,

		damage_profile = "ability_push",

		sound_event_name = "Play_bardin_ranger_smoke_grenade_ability",
		effect_name = "fx/wpnfx_smoke_grenade_impact",

		attack_template = "drakegun",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		alert_enemies = true,
		alert_enemies_radius = 15,

		mechanism_overrides = {
			versus = {
				effect_name = "fx/wpnfx_smoke_grenade_impact_versus",
			},
		},
	},
}

ExplosionTemplates.bardin_ranger_activated_ability_upgraded_stagger = {
	explosion = {
		radius = 10,
		max_damage_radius = 3,
		use_attacker_power_level = true,
		attacker_power_level_offset = 0.01,

		damage_profile = "ability_push",

		no_friendly_fire = true,
		no_prop_damage = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.bardin_ironbreaker_gromril_stagger = {
	explosion = {
		radius = 5,
		max_damage_radius = 2,

		damage_profile = "ability_push",

		attack_template = "drakegun",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		alert_enemies = false,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.bardin_slayer_push_on_dodge = {
	explosion = {
		radius = 1.5,
		max_damage_radius = 1.5,

		damage_profile = "light_push",

		attack_template = "drakegun",

		use_attacker_power_level = true,
		no_friendly_fire = true,
		no_prop_damage = true,
		alert_enemies = false,
		alert_enemies_radius = 15,
	},
}

ExplosionTemplates.chaos_zombie_explosion = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
			max_damage_radius_max = 2.0,
		damage_interval = 0,
		power_level = 500,

		attack_template = "chaos_zombie_explosion",

		effect_name = "fx/chr_nurgle_explosion_01",
		sound_event_name = "Play_enemy_chaos_warrior_transform_explode",

		alert_enemies = true,
		alert_enemies_radius = 20,

		allow_friendly_fire_override = true,

		dot_template_name = "chaos_zombie_explosion",
		immune_breeds = { chaos_zombie = true, chaos_exalted_sorcerer = true }
	},
}

ExplosionTemplates.generic_mutator_explosion = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 2.0,
		damage_interval = 0,
		power_level = 0,

		attack_template = "chaos_zombie_explosion",

		effect_name = "fx/mutator_death_01",
		sound_event_name = "Play_mutator_enemy_split_small",

		alert_enemies = false,
		alert_enemies_radius = 20,

		dot_template_name = "chaos_zombie_explosion",
		immune_breeds = { chaos_zombie = true, chaos_exalted_sorcerer = true }
	},
}

ExplosionTemplates.generic_mutator_explosion_medium = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 2.0,
		damage_interval = 0,
		power_level = 0,

		attack_template = "chaos_zombie_explosion",

		effect_name = "fx/mutator_death_02",
		sound_event_name = "Play_mutator_enemy_split_medium",

		alert_enemies = false,
		alert_enemies_radius = 20,

		dot_template_name = "chaos_zombie_explosion",
		immune_breeds = { chaos_zombie = true, chaos_exalted_sorcerer = true }
	},
}

ExplosionTemplates.generic_mutator_explosion_large = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 2.0,
		damage_interval = 0,
		power_level = 0,

		attack_template = "chaos_zombie_explosion",

		effect_name = "fx/mutator_death_03",
		sound_event_name = "Play_mutator_enemy_split_large",

		alert_enemies = false,
		alert_enemies_radius = 20,

		dot_template_name = "chaos_zombie_explosion",
		immune_breeds = { chaos_zombie = true, chaos_exalted_sorcerer = true }
	},
}

ExplosionTemplates.chaos_magic_missile = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
			max_damage_radius_max = 1.0,
		damage_interval = 0,
		power_level = 500,

		attack_template = "chaos_magic_missile",

		effect_name = "fx/wpnfx_fireball_charged_impact",
		sound_event_name = "fireball_big_hit",

		alert_enemies = false,

		allow_friendly_fire_override = true,

		immune_breeds = {chaos_zombie = true, skaven_stormfiend = true, skaven_grey_seer = true}
	},
}

ExplosionTemplates.chaos_strike_missile_impact = {
	explosion = {
		radius = 2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 1.0,
		damage_interval = 0,
		difficulty_power_level = {
			easy = { power_level = 10, power_level_glance = 5 },
			normal = { power_level = 20, power_level_glance = 10 },
			hard = { power_level = 30, power_level_glance = 20 },
			harder = { power_level = 40, power_level_glance = 30 },
			hardest = { power_level = 50, power_level_glance = 40 },
			cataclysm = { power_level = 50, power_level_glance = 40 },
		},

		attack_template = "chaos_magic_missile",

		effect_name = "fx/chr_chaos_sorcerer_boss_strike_missile_impact",
		sound_event_name = "fireball_big_hit",

		alert_enemies = false,

		allow_friendly_fire_override = true,

		immune_breeds = {chaos_zombie = true, skaven_stormfiend = true, skaven_grey_seer = true, chaos_exalted_sorcerer = true }
	},
}

ExplosionTemplates.chaos_drachenfels_strike_missile_impact = {
	explosion = {
		radius = 2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 1.0,
		damage_interval = 0,
		difficulty_power_level = {
			easy = { power_level = 10, power_level_glance = 5 },
			normal = { power_level = 20, power_level_glance = 10 },
			hard = { power_level = 30, power_level_glance = 20 },
			harder = { power_level = 40, power_level_glance = 30 },
			hardest = { power_level = 50, power_level_glance = 40 },
			cataclysm = { power_level = 50, power_level_glance = 40 },
		},

		attack_template = "chaos_magic_missile",

		damage_profile = "nurgle_ball",

		effect_name = "fx/drachenfels_gas_projectile_impact",
		sound_event_name = "fireball_big_hit",

		alert_enemies = false,

		allow_friendly_fire_override = true,

		immune_breeds = {chaos_zombie = true, skaven_stormfiend = true, skaven_grey_seer = true, chaos_exalted_sorcerer = true }
	},
}

ExplosionTemplates.chaos_slow_bomb_missile_missed = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 1.0,
		damage_interval = 0,
		power_level = 500,

		attack_template = "chaos_magic_missile",


		effect_name = "fx/chr_chaos_sorcerer_boss_projectile_flies_impact",
		sound_event_name = "Play_enemy_boss_sorcerer_slow_bomb_hit",

		alert_enemies = false,
		allow_friendly_fire_override = true,

		immune_breeds = {chaos_zombie = true, chaos_spawn = true, skaven_grey_seer = true},
	},
}

ExplosionTemplates.chaos_slow_bomb_missile_missed_new = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 1.0,
		damage_interval = 0,
		power_level = 500,

		attack_template = "chaos_magic_missile",

		effect_name = "fx/drachenfels_flies_impact",
		sound_event_name = "Play_enemy_boss_sorcerer_slow_bomb_hit",

		alert_enemies = false,
		allow_friendly_fire_override = true,

		immune_breeds = {chaos_zombie = true, chaos_spawn = true, skaven_grey_seer = true},
	},
}

ExplosionTemplates.grey_seer_warp_lightning_impact = {
	explosion = {
		radius = 3.2,
		max_damage_radius_min = 0.5,
		max_damage_radius_max = 1.0,
		damage_interval = 0,
		power_level = 500,

		attack_template = "chaos_magic_missile",

		effect_name = "fx/warp_lightning_bolt_impact",
		sound_event_name = "fireball_big_hit",

		alert_enemies = false,

		allow_friendly_fire_override = true,

		immune_breeds = {chaos_zombie = true, skaven_stormfiend_boss = true, skaven_grey_seer = true}
	},
}

ExplosionTemplates.chaos_slow_bomb_missile = {
	server_hit_func = function( projectile_unit, damage_source, owner_unit, hit_position, recent_impacts, explosion_template )

		local hit_unit = recent_impacts[ ProjectileImpactDataIndex.UNIT ]
		local hit_player = false

		local attacker_side = Managers.state.side.side_by_unit[ owner_unit ]

		if attacker_side and attacker_side.VALID_ENEMY_PLAYERS_AND_BOTS[ hit_unit ] then
			local status_extension = ScriptUnit.has_extension( hit_unit, "status_system" )
			if status_extension and not status_extension:is_disabled() then
				hit_player = true
			end
		end

		if hit_player then
			local projectile_locomotion_extension = ScriptUnit.extension( projectile_unit, "projectile_locomotion_system" )
			local missile_template = projectile_locomotion_extension.true_flight_template
			local blob_unit = AiUtils.spawn_overpowering_blob( Managers.state.network, hit_unit, missile_template.overpowered_blob_health, missile_template.attached_life_time )

			local overpowered_template_name = "slow_bomb"
			StatusUtils.set_overpowered_network( hit_unit, true, overpowered_template_name, blob_unit )

			Managers.state.unit_spawner:mark_for_deletion( projectile_unit )
		else
			
			local blackboard = BLACKBOARDS[owner_unit]
			local missed_explosion_template = ExplosionTemplates[ "chaos_slow_bomb_missile_missed" ]
			AiUtils.ai_explosion(projectile_unit, owner_unit, blackboard, damage_source, missed_explosion_template )
		end
	end,
}

ExplosionTemplates.chaos_slow_bomb_missile_new = {
	server_hit_func = function( projectile_unit, damage_source, owner_unit, hit_position, recent_impacts, explosion_template )

		local hit_unit = recent_impacts[ ProjectileImpactDataIndex.UNIT ]
		local hit_player = false

		local attacker_side = Managers.state.side.side_by_unit[ owner_unit ]

		if attacker_side and attacker_side.VALID_ENEMY_PLAYERS_AND_BOTS[ hit_unit ] then
			local status_extension = ScriptUnit.has_extension( hit_unit, "status_system" )
			if status_extension and not status_extension:is_disabled() then
				hit_player = true
			end
		end

		if hit_player then
			local projectile_locomotion_extension = ScriptUnit.extension( projectile_unit, "projectile_locomotion_system" )
			local missile_template = projectile_locomotion_extension.true_flight_template
			local blob_unit = AiUtils.spawn_overpowering_blob( Managers.state.network, hit_unit, missile_template.overpowered_blob_health, missile_template.attached_life_time )

			local overpowered_template_name = "fly_bomb"
			StatusUtils.set_overpowered_network( hit_unit, true, overpowered_template_name, blob_unit )

			Managers.state.unit_spawner:mark_for_deletion( projectile_unit )
		else
			
			local blackboard = BLACKBOARDS[owner_unit]
			local missed_explosion_template = ExplosionTemplates[ "chaos_slow_bomb_missile_missed_new" ]
			AiUtils.ai_explosion(projectile_unit, owner_unit, blackboard, damage_source, missed_explosion_template )
		end
	end,
}

ExplosionTemplates.chaos_vortex_dummy_missile = {
	explosion = {
		radius = 0.1,
		max_damage_radius_min = 0.1,
			max_damage_radius_max = 0.1,
		damage_interval = 0,
		power_level = 0,

		attack_template = "chaos_magic_missile",

		alert_enemies = false,
		alert_enemies_radius = 20,

		allow_friendly_fire_override = true,
	},
}

ExplosionTemplates.lightning_strike = {
	explosion = {
		radius = 4,
		damage_interval = 0,
		buildup_effect_time = 1.5,

		damage_profile = "heavens_lightning_strike",

		effect_name = "fx/magic_wind_heavens_lightning_strike_01",
		buildup_effect_name = "fx/magic_wind_heavens_lightning_strike_02",
		sound_event_name = "Play_mutator_enemy_split_large",

		alert_enemies = true,
		alert_enemies_radius = 20,
		attack_template = "grenade",

		trigger_on_server_only = true,
		allow_friendly_fire_override = true,
		wind_mutator = true,
		different_power_levels_for_players = true,

		camera_effect = {
			shake_name = "lightning_strike",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},
	},
}

ExplosionTemplates.lightning_strike_twitch = {
	time_to_explode = 5,
	follow_time = 5,
	explosion = {
		radius = 4,
		damage_interval = 0,
		buildup_effect_time = 1.5,

		damage_profile = "heavens_lightning_strike",

		
		power_level = 250,

		effect_name = "fx/magic_wind_heavens_lightning_strike_01",
		buildup_effect_name = "fx/magic_wind_heavens_lightning_strike_02",
		sound_event_name = "Play_mutator_enemy_split_large",

		alert_enemies = true,
		alert_enemies_radius = 20,
		attack_template = "grenade",

		trigger_on_server_only = true,
		allow_friendly_fire_override = true,

		camera_effect = {
			shake_name = "lightning_strike",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},
	},
}

ExplosionTemplates.death_spirit_bomb = {
	explosion = {
		radius = 1,

		effect_name = "fx/magic_wind_death_spirit_explosion_01",
		power_level = 0,
		trigger_on_server_only = true,
		wind_mutator = true,
	},
}

ExplosionTemplates.bastion_light_spirit = {
	explosion = {
		radius = 1,

		effect_name = "fx/bastion_light_spirit_impact",
		power_level = 0,
		trigger_on_server_only = true,
		wind_mutator = true,
	},
}

ExplosionTemplates.light_pulse = {
	explosion = {
		radius = 5,
		
		buff_to_apply = "mutator_light_cleansing_curse_buff",
		effect_name = "fx/magic_wind_light_beacon_01",
		allow_friendly_fire_override = true,
		power_level = 0,
		trigger_on_server_only = true,
		immune_breeds = {all = true},
		wind_mutator = true,
	},
}

ExplosionTemplates.metal_mutator_blade_dance = {
	explosion = {
		radius = 4,
		damage_profile = "blade_storm",
		ignore_buffs = true,
		no_friendly_fire = true,
		wind_mutator = true,
		hit_sound_event = "Play_wind_metal_gameplay_mutator_wind_hit",
	}
}

ExplosionTemplates.fire_bomb = {
	explosion = {
		radius = 1,

		damage_profile = "ticking_bomb_explosion",
		bot_damage_profile = "ticking_bomb_explosion_bot",
		attack_template = "ticking_bomb_explosion",
		dot_template_name = "burning_dot_1tick",

		effect_name = "fx/magic_wind_fire_explosion_01",
		sound_event_name = "Play_mutator_ticking_bomb_explosion",

		alert_enemies = true,
		alert_enemies_radius = 10,

		allow_friendly_fire_override = true,

		camera_effect = {
			shake_name = "frag_grenade_explosion",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},
	},
}

ExplosionTemplates.twitch_pulse_explosion = {
	explosion = {
		radius = 10,
		max_damage_radius = 3,
		power_level = 600,
		
		damage_profile = "ability_push",
		effect_name = "fx/chr_kruber_shockwave",
		sound_event_name = "Play_mutator_ticking_bomb_explosion",
		
		no_friendly_fire = true,
		no_prop_damage = true,
		alert_enemies = true,
		alert_enemies_radius = 15,
	},
}



ExplosionTemplates.suicide_blast = {
	explosion = {
		radius = 4,
		max_damage_radius = 4,
		

		difficulty_power_level = {
			easy = { power_level = 100, power_level_glance = 50 },
			normal = { power_level = 200, power_level_glance = 100 },
			hard = { power_level = 300, power_level_glance = 150 },
			harder = { power_level = 400, power_level_glance = 200 },
			hardest = { power_level = 500, power_level_glance = 250 },
			survival_hard = { power_level = 300, power_level_glance = 150 },
			survival_harder = { power_level = 400, power_level_glance = 200 },
			survival_hardest = { power_level = 500, power_level_glance = 250 },
		},

		damage_profile = "explosive_barrel",

		attack_template = "fire_grenade_explosion",
		dot_template_name = "burning_3W_dot",


		alert_enemies = true,
		alert_enemies_radius = 15,

		effect_name = "fx/wpnfx_fire_grenade_impact",
		sound_event_name = "fireball_big_hit",

		allow_friendly_fire_override = true,
	},
	aoe = {
		attack_template = "fire_grenade_dot",
		dot_template_name = "burning_dot_1tick",

		damage_interval = 1,
		radius = 4,
		duration = 3,
		player_screen_effect_name = nil,
		sound_event_name = "player_combat_weapon_fire_grenade_explosion",
		effect_name = nil,
		extra_effect_name = nil,
		nav_mesh_effect = {
			particle_name = "fx/wpnfx_fire_grenade_impact_remains",
			particle_spacing = 0.9,
			particle_radius = 2,
		},
		area_damage_template = "explosion_template_aoe",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "bot_poison_wind",
	},
}

ExplosionTemplates.gutter_runner_foff = {
	explosion = {
		radius = 3,
		max_damage_radius = 2,
		duration = 1,

		power_level = 200,

		damage_profile = "ability_push",

		
		effect_name = "fx/chr_gutter_foff",

		attack_template = "drakegun",
	},
}

ExplosionTemplates.vs_rat_ogre_leap_landing = {
	explosion = {
		
		
		radius = 3.2,
		max_damage_radius = 3,
		power_level = 100,
		power_level_glance = 50,

		damage_profile = "playable_boss_rat_ogre_leap_explosion_vs",
		attack_template = "rat_ogre_leap_vs",
		allow_friendly_fire_override = true,
		player_push_speed = 100,
		no_prop_damage = true,
		ignore_attacker_unit = true,

		catapult_players = true,
		catapult_force = 10,
		catapult_force_z = 4,

		effect_name = "fx/chr_rat_ogre_land_3p",
		sound_event_name = "Play_vs_rat_ogre_jump_attack_impact",

		camera_effect = {
			shake_name = "frag_grenade_explosion",
			near_distance = 5,
			far_distance = 20,
			near_scale = 1,
			far_scale = 0.15,
		},
	},
}


ExplosionTemplates.shadow_flare = {
	spawn_unit = {
		unit_path = "units/weapons/player/wpn_shadow_gargoyle_head/wpn_shadow_gargoyle_head",
		unit_name = "shadow_flare_light",
		glow_time = 15,
	},
}



ExplosionTemplates.tower_wipe = {
	explosion = {
		radius = 300,
		power_level = 1000,

		damage_profile = "tower_wipe",
		collision_filter = "filter_simple_explosion_overlap",

		alert_enemies = false,
		no_aggro = true,
		player_push_speed = 5,
		level_unit_damage = true,
	},
}

ExplosionTemplates.claw_explosion_dwarf = {
	explosion = {
		radius = 5,
		max_damage_radius = 50.0,
		power_level = 1000,

		damage_profile = "overcharge_explosion",
		damage_profile_glance = "overcharge_explosion_glance",

		attack_template = "drakegun",

		effect_name = "fx/chr_warp_fire_explosion_01",
		sound_event_name = "emitter_dwarf_bomb_explosion",

		alert_enemies = true,
		alert_enemies_radius = 30,

		allow_friendly_fire_override = true,
		ignore_attacker_unit = true,
		level_unit_damage = true,
	},
}

DLCUtils.merge("explosion_templates", ExplosionTemplates)

for name, templates in pairs(ExplosionTemplates) do
	templates.name = name
end
