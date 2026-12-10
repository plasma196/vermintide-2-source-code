local settings = DLCSettings.mutators_batch_02

settings.item_master_list_file_names = {
	"scripts/settings/equipment/item_master_list_mutators_batch_02",
}
settings.weapon_template_file_names = {
	"scripts/settings/equipment/weapon_templates/mutator_statue_01",
}

settings.damage_profile_template_files_names = {
	"scripts/settings/equipment/damage_profile_templates_dlc_mutators_batch_02",
}
settings.attack_template_files_names = {
	"scripts/settings/equipment/attack_templates_dlc_mutators_batch_02",
}

settings.explosion_templates = {
	loot_rat_explosion = {
		explosion = {
			radius = 4.0,
			max_damage_radius = 1.5,
			
			
			difficulty_power_level = {
				easy = { power_level = 200, power_level_glance = 100 },
				normal = { power_level = 400, power_level_glance = 200 },
				hard = { power_level = 600, power_level_glance = 300 },
				harder = { power_level = 800, power_level_glance = 400 },
				hardest = { power_level = 1000, power_level_glance = 500 },
				cataclysm = { power_level = 600, power_level_glance = 300 },
				cataclysm_2 = { power_level = 800, power_level_glance = 400 },
				cataclysm_3 = { power_level = 1000, power_level_glance = 500 },
			},
			damage_profile = "loot_rat_explosion",

			attack_template = "loot_rat_explosion",
			dot_template_name = "burning_dot_1tick",

			effect_name = "fx/mutator_warp_explosion_01",
			sound_event_name = "Play_enemy_combat_warpfire_backpack_explode",

			alert_enemies = true,
			alert_enemies_radius = 10,

			allow_friendly_fire_override = true,

			immune_breeds = { skaven_explosive_loot_rat = true },
			camera_effect = {
				shake_name = "frag_grenade_explosion",
				near_distance = 5,
				far_distance = 20,
				near_scale = 1,
				far_scale = 0.15,
			},

			catapult_players = true,
			catapult_force = 10,
			catapult_force_z = 5,
		},
	},
	mutator_statue_explosion_01 = {
		explosion = {
			radius = 6.0,
			max_damage_radius = 2,
			level_unit_damage = true,
			
			
			difficulty_power_level = {
				easy = { power_level = 200, power_level_glance = 100 },
				normal = { power_level = 400, power_level_glance = 200 },
				hard = { power_level = 600, power_level_glance = 300 },
				harder = { power_level = 800, power_level_glance = 400 },
				hardest = { power_level = 1000, power_level_glance = 500 },
				cataclysm = { power_level = 600, power_level_glance = 300 },
				cataclysm_2 = { power_level = 800, power_level_glance = 400 },
				cataclysm_3 = { power_level = 1000, power_level_glance = 500 },
			},
			damage_profile = "mutator_statue_explosion_01",
			attack_template = "mutator_statue_explosion_01",
			dot_template_name = "burning_dot_1tick",

			effect_name = "fx/ticking_bomb_explosion_01",
			sound_event_name = "Play_mutator_ticking_bomb_explosion",

			alert_enemies = true,
			alert_enemies_radius = 10,

			allow_friendly_fire = true,

			camera_effect = {
				shake_name = "frag_grenade_explosion",
				near_distance = 5,
				far_distance = 20,
				near_scale = 1,
				far_scale = 0.15,
			},

			catapult_players = true,
			catapult_force = 10,
			catapult_force_z = 5,
			ignore_attacker_unit = true,
		},
	}
}