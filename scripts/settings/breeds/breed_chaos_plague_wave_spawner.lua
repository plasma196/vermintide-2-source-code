local breed_data = {
	
	base_unit = "units/hub_elements/empty",
	animation_sync_rpc = "rpc_sync_anim_state_1",
	unit_template = "ai_unit_plague_wave_spawner",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	special = true,
	
	race = "chaos",
	
	not_bot_target = true,
	no_autoaim = true,

	
	behavior = "chaos_plague_wave_spawner",

	
	perception = "perception_all_seeing",
	target_selection = "pick_closest_vortex_target",
	detection_radius = 90,
	infighting = InfightingSettings.small,

	poison_resistance = 1;
	
	
	has_inventory = false,

	
	debug_color = { 255, 255, 255, 255 },
	debug_spawn_category = "Misc",

	
	bone_lod_level = 0,
	threat_value = 0,

	hitzone_multiplier_types = {
	},

	hit_zones = {
	},
}

Breeds.chaos_plague_wave_spawner = table.create_copy(Breeds.chaos_plague_wave_spawner, breed_data)

local action_data =
{
	plague_wave_spawn = {
		is_spawner = true,
		spawn_func_name = "spawn_plague_wave_from_spawner",
	},

	spawning_pattern = {
		plague_wave_spawn_cooldown = 8,
		anticipation_fx = "fx/catacombs_end_event_water_bubble",
		anticipation_fx_offset_time = 3,
		external_event_name = "catacombs_end_event",
		event_delete_state = 100, 
	},
}

BreedActions.chaos_plague_wave_spawner = table.create_copy(BreedActions.chaos_plague_wave_spawner, action_data)