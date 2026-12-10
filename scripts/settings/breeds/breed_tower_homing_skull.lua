local breed_data = {
	
	base_unit = "units/beings/enemies/undead_ethereal_skeleton/chr_undead_ethereal_skeleton_skull",
	animation_sync_rpc = "rpc_sync_anim_state_1",
	unit_template = "ethereal_skull_unit",
	hit_effect_template = "HitEffectsShadowSkull",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	is_bot_threat = false,
	threat_value = 0,
	bot_threat_start_time = 0,
	race = "chaos",
	ignore_activate_unit = true,
	no_blood_splatter_on_damage = true,
	
	not_bot_target = true,
	no_autoaim = true,

	
	behavior = "tower_homing_skull",
	max_health = BreedTweaks.max_health.marauder,
	poison_resistance = 100,
	infighting = InfightingSettings.small,

	
	radius = 1,
	aoe_height = 0.2,
	size_variation_range = {1, 1},
	
	perception = "perception_all_seeing",
	target_selection = "pick_closest_target",
	detection_radius = 9999999,

	
	walk_speed = 1.5,
	run_speed = 1.0,

	
	debug_color = { 255, 255, 255, 255 },
	debug_despawn_immunity = false,
	debug_spawn_category = "Misc",

	hit_zones = {
		full = 		{ prio=1, actors = {"c_hitbox"}, push_actors = { "c_skull", "c_jaw" } },
		head = 		{ prio = 2, actors = { "c_hitbox" }, push_actors = { "c_skull", "c_jaw" } },
		neck = 		{ prio = 3, actors = { "c_hitbox" }, push_actors = { "c_skull", "c_jaw" } },
		torso = 	{ prio = 4, actors = { "c_hitbox" }, push_actors = { "c_skull", "c_jaw" } },
	},

	flesh_material = "stone",
	
	impact_template_name = "no_owner_direct_impact",
	impact_explosion_name = "ethereal_skull_impact",
	collision_detection_sphere_radius = 0.2,
	impact_collision_filter = "filter_ray_projectile_enemy",
	only_one_impact = true,
	
	debug_spawn_func_name = "aim_spawning_air",
	
	inside_wall_spawn_distance = -1.0,
	air_spawning_distance = 20.0,

	target_head_node = "c_skull",
	death_reaction = "tower_homing_skull",
	hit_reaction = "ai_ethereal_skull_knock_back",

	modify_extension_init_data = function(breed, is_husk, extension_init_data)
		local impact_explosion_name = breed.impact_explosion_name
		local sphere_radius = breed.collision_detection_sphere_radius
		local only_one_impact = breed.only_one_impact
		local impact_collision_filter = breed.impact_collision_filter
		local impact_template_name = breed.impact_template_name
		local damage_source = "n/a"

		local projectile_impact_system_data = extension_init_data.projectile_impact_system or {}
		projectile_impact_system_data.sphere_radius = sphere_radius
		projectile_impact_system_data.only_one_impact = only_one_impact
		projectile_impact_system_data.collision_filter = impact_collision_filter
		extension_init_data.projectile_impact_system = projectile_impact_system_data

		local projectile_system_data = extension_init_data.projectile_system or {}
		
		projectile_system_data.damage_source = damage_source
		projectile_system_data.impact_template_name = impact_template_name
		projectile_system_data.explosion_template_name = impact_explosion_name
		extension_init_data.projectile_system = projectile_system_data
	end,

	debug_spawn_optional_data = {
		prepare_func = function( breed, extension_init_data )
			local is_husk = false
			breed.modify_extension_init_data(breed, is_husk, extension_init_data)
		end
	},
}

Breeds.tower_homing_skull = table.create_copy(Breeds.tower_homing_skull, breed_data)