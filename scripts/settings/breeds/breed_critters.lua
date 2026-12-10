local pig_data = {
	base_unit = "units/beings/critters/chr_critter_pig/chr_critter_pig",
	animation_sync_rpc = "rpc_sync_anim_state_1",
	unit_template = "ai_unit_critter",
	hit_effect_template = "HitEffectsCritterPig",
	race = "critter",

	not_bot_target = true,
	no_autoaim = true,
	
	has_inventory = false,
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	walk_speed = 4,
	run_speed = 6,
	bone_lod_level = 1,
	size_variation_range = {0.9, 1.1},
	cannot_far_path = true,
	exchange_order = 1,
	flingable = false,	
	vortexable = false,

	height = 1,

	is_always_spawnable = true,

	
	debug_spawn_category = "Misc",
	
	animation_merge_options = {
		idle_animation_merge_options = {},
	},

	hitzone_multiplier_types = {
	},

	hit_zones = {
		neck = 		{ prio = 1, actors = { "c_neck" } },
		torso = 	{ prio = 2, actors = { "c_neck", "c_hips", "c_spine", "c_spine1", "c_spine2" }, push_actors = { "c_spine2" } },
		full = 		{ prio = 3, actors = { } },
	},

	perception = "perception_no_seeing",
	perception_previous_attacker_stickyness_value = 0,
	target_selection = "pick_no_targets",
	infighting = InfightingSettings.small,

	behavior = "critter_pig",
	max_health = {3,3,3,3,3,3,3,3,3},
	poison_resistance = 70,
	armor_category = 1,
	threat_value = 0,
	
	radius = 1,
	weapon_reach = 2.0,	
	detection_radius = 10,	

	num_push_anims = { push_backward=4 },

	aoe_height = 0.5,
	aoe_radius = 0.25,
	debug_color = { 255, 40, 90 , 170 },

	allowed_layers = {
	},
	disable_local_hit_reactions = true,

	ignore_activate_unit = true,
}

Breeds.critter_pig = table.create_copy(Breeds.critter_pig, pig_data)

local rat_data = {
	base_unit = "units/beings/critters/chr_critter_common_rat/chr_critter_common_rat",
	animation_sync_rpc = "rpc_sync_anim_state_1",
	unit_template = "ai_unit_critter",
	hit_effect_template = "HitEffectsCritterRat",
	race = "critter",

	not_bot_target = true,
	no_autoaim = true,
	
	has_inventory = false,
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	walk_speed = 4,
	run_speed = 6,
	bone_lod_level = 1,
	size_variation_range = {0.9, 1.1},
	cannot_far_path = true,
	exchange_order = 1,
	flingable = false,
	vortexable = false,

	height = 0.4,

	
	debug_spawn_category = "Misc",

	animation_merge_options = {
		idle_animation_merge_options = {},
		move_animation_merge_options = {},
	},

	hitzone_multiplier_types = {
	},

	hit_zones = {
		full = 		{ prio=1, actors = {}},
		neck = 		{ prio=1, actors = { "c_head" }},
		torso = 	{ prio=1, actors = { "c_head", "c_hips", "c_spine", "c_spine1", "c_spine2"}, push_actors = {"c_spine2"}},
	},

	perception = "perception_regular",
	perception_previous_attacker_stickyness_value = 0,
	target_selection = "pick_closest_target",
	infighting = InfightingSettings.small,

	behavior = "critter_rat",
	max_health = {1,1,1,1,1,1,1,1,1},
	poison_resistance = 70,
	armor_category = 1,

	radius = 1,
	weapon_reach = 2.0,	
	detection_radius = 10,
	threat_value = 0,

	num_push_anims = { push_backward=4 },
	aoe_height = 0.1,
	aoe_radius = 0.1,
	debug_color = { 255, 40, 90 , 170 },
	disable_local_hit_reactions = true,
	allowed_layers = {
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 5,
		fire_grenade = 5,
		bot_ratling_gun_fire = 5,
		temporary_wall = 0,
		destructible_wall = 0,
	},
	ignore_activate_unit = true,
}

Breeds.critter_rat = table.create_copy(Breeds.critter_rat, rat_data)

local nurgling_data = {
	base_unit = "units/beings/critters/chr_critter_nurgling/chr_critter_nurgling",
	animation_sync_rpc = "rpc_sync_anim_state_1",
	unit_template = "ai_unit_critter_nurgling",
	hit_effect_template = "HitEffectsCritterRat",
	race = "critter",

	not_bot_target = true,
	no_autoaim = true,
	
	has_inventory = true,
	default_inventory_template = "critter_nurgling",
	hit_reaction = "ai_default",
	death_reaction = "critter_nurgling",
	walk_speed = 1.6,
	run_speed = 4,
	bone_lod_level = 1,
	size_variation_range = {0.9, 1.1},
	cannot_far_path = true,
	exchange_order = 1,
	flingable = false,
	vortexable = false,

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire, StatusEffectNames.poisoned}),
		category = "small",
	},

	
	debug_spawn_category = "Misc",

	animation_merge_options = {
		idle_animation_merge_options = {},
		move_animation_merge_options = {},
	},

	hitzone_multiplier_types = {
	},

	hit_zones = {
		full = 		{ prio=1, actors = {}},
		neck = 		{ prio=1, actors = {"c_head" }},
		torso = 	{ prio=1, actors = {"c_hips", "c_spine", "c_leftarm", "c_leftforearm", "c_lefthand", "c_rightarm", "c_rightforearm", "c_righthand", "c_leftupleg", "c_leftleg", "c_leftfoot", "c_rightupleg", "c_rightleg", "c_rightfoot"}, push_actors = {"c_spine"}},
	},

	perception = "perception_regular",
	perception_previous_attacker_stickyness_value = 0,
	target_selection = "pick_closest_target",
	infighting = InfightingSettings.small,

	behavior = "critter_nurgling",
	max_health = {1,1,1,1,1,1,1,1,1},
	poison_resistance = 70,
	armor_category = 1,

	radius = 1,
	weapon_reach = 2.0,	
	detection_radius = 10,
	threat_value = 0,
	height = 0.5,

	num_push_anims = { push_backward=4 },
	aoe_height = 0.1,
	aoe_radius = 0.1,
	debug_color = { 255, 40, 90 , 170 },
	disable_local_hit_reactions = true,
	allowed_layers = {
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 5,
		fire_grenade = 5,
		bot_ratling_gun_fire = 5,
		temporary_wall = 0,
		destructible_wall = 0,
	},
	ignore_activate_unit = true,
}

Breeds.critter_nurgling = table.create_copy(Breeds.critter_nurgling, nurgling_data)

BreedActions.critter_nurgling =
{
	roam =
	{
		check_overlap_radius = 0.3,

		find_move_pos =
		{
			radius = 5,
			spread = 3,
			tries = 15,
		},
	},

	wait =
	{
		wait_time_min = 2,
		wait_time_max  = 12,
	},

	flee =
	{
		random_point_check =
		{
			min_random_point_check_dist = 5,
			max_random_point_check_dist = 10,
			max_tries 					= 30,
			above 						= 1,
			below 						= 2,
		},

		has_escaped_players =
		{
			despawn_distance_sq = 40*40,
		},
	},
}

BreedActions.critter_pig =
{
	alerted = {
		cooldown = -1,
		start_anims_name =
		{
			fwd = "run",
			bwd = "run",
			left = "run",
			right = "run",
		},
		start_anims_data =
		{
			alerted_fwd   = { rad = nil,      dir = nil },
			alerted_bwd   = { rad = math.pi,    dir = -1  },
			alerted_left  = { rad = math.pi/2,  dir = 1   },
			alerted_right   = { rad = math.pi/2,  dir = -1  }
		},
		action_weight = 1,
	},
	flee =
	{
		start_anims_name =
		{
			fwd = "run",
			bwd = "run",
			left = "run",
			right = "run",
		},
		start_anims_data =
		{
			move_start_fwd    = { rad = nil,      dir = nil },
			move_start_bwd    = { rad = math.pi,    dir = -1  },
			move_start_left   = { rad = math.pi/2,  dir = 1   },
			move_start_right  = { rad = math.pi/2,  dir = -1  }
		},
		considerations = UtilityConsiderations.clan_rat_follow,
		action_weight = 1,
		time_to_next_look = 6,
	},
	look_for_players =
	{
		despawn_radius = 30,
		anim_event = "idle",
		anim_length = 4,
		look_time = 2,
	},
	idle =
	{
		
		
	},
}

BreedActions.critter_rat =
{
	alerted = {
		cooldown = -1,
		start_anims_name =
		{
			fwd = "run",
			bwd = "run",
			left = "run",
			right = "run",
		},
		start_anims_data =
		{
			alerted_fwd   = { rad = nil,      	dir = nil },
			alerted_bwd   = { rad = math.pi,    dir = -1  },
			alerted_left  = { rad = math.pi/2,  dir = 1   },
			alerted_right = { rad = math.pi/2,  dir = -1  }
		},
		action_weight = 1,
	},
	flee =
	{
		considerations = UtilityConsiderations.clan_rat_follow,

		cover_point_check =
		{
			min_cover_point_check_dist 	= 5,
			max_cover_point_check_dist 	= 25,
			max_height_diff				= 2,
		},

		min_far_along_path_pos_distance_sq = 100,

		random_point_in_front_check =
		{
			min_random_point_in_front_check_dist 	= 10,
			max_random_point_in_front_check_dist 	= 15,
			max_tries 								= 30,
			above 									= 1,
			below 									= 2,
			min_width 								= 1,
			max_width 								= 5,
		},

		random_point_check =
		{
			min_random_point_check_dist = 5,
			max_random_point_check_dist = 10,
			max_tries 					= 30,
			above 						= 1,
			below 						= 2,
		},

		dig_timer =
		{
			min_time_before_dig	= 5,
			max_time_before_dig	= 10,
		}
	},
	look_for_players =
	{
		despawn_radius = 30,
		anim_event = "idle",
		anim_length = 4,
		look_time = 2,
	},
	idle =
	{
		
		
	},
}







































































































