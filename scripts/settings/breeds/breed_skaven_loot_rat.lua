local breed_data = {
	
	base_unit = "units/beings/enemies/skaven_loot_rat/chr_skaven_loot_rat",
	animation_sync_rpc = "rpc_sync_anim_state_4",
	unit_template = "ai_unit_loot_rat",
	hit_effect_template = "HitEffectsSkavenLootRat",
	exchange_order = 1,
	race = "skaven",

	
	ai_toughness = 3,
	ai_strength = 1,

	
	behavior = "loot_rat",
	hit_reaction = "ai_default",
	death_reaction = "loot_rat",
	proximity_system_check = true,
	flingable = true,
	vortexable = true,
	
	dodge_cooldown = 2,
	dodge_crosshair_radius = 1,
	dodge_crosshair_delay = 0.1,			
	dodge_crosshair_min_distance = 4,		
	dodge_crosshair_max_distance = 30,		
	dodge_damage_points = 20, 				

	is_always_spawnable = true,

	
	perception = "perception_regular",
	target_selection = "pick_closest_target",
	target_selection_alerted =  "pick_closest_target_infinte_range",
	perception_previous_attacker_stickyness_value = 0,
	detection_radius = 12,
	infighting = InfightingSettings.small,

	
	walk_speed = 3,
	run_speed = 5,

	
	radius = 1,
	aoe_height = 1.5,
	size_variation_range = nil, 
	weapon_reach = 1.6, 
	player_locomotion_constrain_radius = 0.7,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 3.5, 
	smart_targeting_outer_width = 0.6,
	height = 1.4,

	
	has_inventory = true,
	default_inventory_template = "loot_rat_sack",
	wield_inventory_on_spawn = true,

	
	max_health = {25, 25, 37.5, 50, 75, 75, 75, 75, 25},
	bloodlust_health = BreedTweaks.bloodlust_health["skaven_special"],
	armor_category = 1,
	poison_resistance = 70,
	stagger_duration = { 1, 1, 1, 1, 1, 1, 1, 1 },
	no_stagger_duration = true,

	
	status_effect_settings = {
		category = "small",
	},

	
	threat_value = 0,

	
	awards_positive_reinforcement_message = true,

	
	debug_color = {255, 100, 200 , 200},
	debug_spawn_category = "Misc",
	
	
	bone_lod_level = 1,

	
	smart_object_template = "special",

	
	run_on_update = AiBreedSnippets.on_loot_rat_update,
	run_on_alerted = AiBreedSnippets.on_loot_rat_alerted,

	hitzone_multiplier_types = {
		head = "headshot",
	},
	
	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_neck", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_neck", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_spine2", "c_spine", "c_hips" }, push_actors = { "j_neck", "j_spine1", "j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_spine1", "j_leftshoulder", "j_leftarm" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_spine1", "j_rightshoulder", "j_rightarm" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		tail = 		{ prio = 3, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = { "j_hips", "j_taill" } },
		full = 		{ prio = 4, actors = { } },
		afro = 		{ prio = 5, actors = { "c_afro" } },
	},

	hitbox_ragdoll_translation = {
		c_hips = "j_hips",
		c_leftupleg = "j_leftupleg",
		c_leftleg = "j_leftleg",
		c_leftfoot = "j_leftfoot",
		c_lefttoebase = "j_lefttoebase",
		c_rightupleg = "j_rightupleg",
		c_rightleg = "j_rightleg",
		c_rightfoot = "j_rightfoot",
		c_righttoebase = "j_righttoebase",
		c_spine = "j_spine",
		c_spine2 = "j_spine1",
		c_leftarm = "j_leftarm",
		c_leftforearm = "j_leftforearm",
		c_lefthand = "j_lefthand",
		c_neck = "j_neck",
		c_head = "j_head",
		c_rightarm = "j_rightarm",
		c_rightforearm = "j_rightforearm",
		c_righthand = "j_righthand",
		c_tail1 = "j_taill",
		c_tail2 = "j_tail2",
		c_tail3 = "j_tail3",
		c_tail4 = "j_tail4",
		c_tail5 = "j_tail5",
		c_tail6 = "j_tail6",
	},

	ragdoll_actor_thickness = {
		j_hips = 0.3,
		j_leftupleg = 0.2,
		j_leftleg = 0.2,
		j_leftfoot = 0.2,
		j_lefttoebase = 0.2,
		j_rightupleg = 0.2,
		j_rightleg = 0.2,
		j_rightfoot = 0.2,
		j_righttoebase = 0.2,
		j_spine = 0.3,
		j_spine1 = 0.3,
		j_leftshoulder = 0.3,
		j_leftarm = 0.2,
		j_leftforearm = 0.2,
		j_lefthand = 0.2,
		j_neck = 0.3,
		j_head = 0.3,
		j_rightshoulder = 0.3,
		j_rightarm = 0.2,
		j_rightforearm = 0.2,
		j_righthand = 0.2,
		j_taill = 0.05,
		j_tail2 = 0.05,
		j_tail3 = 0.05,
		j_tail4 = 0.05,
		j_tail5 = 0.05,
		j_tail6 = 0.05,
	},
	
	allowed_layers = {
		ledges = 10,
		ledges_with_fence = 10,
		teleporters = 5,
		jumps = 10,
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 10,
		fire_grenade = 10,
		bot_ratling_gun_fire = 10,
		temporary_wall = 0,
		destructible_wall = 0,
	},
}

Breeds.skaven_loot_rat = table.create_copy(Breeds.skaven_loot_rat, breed_data)

local action_data =
{
	smash_door = {
		move_anim = "move_fwd",
		attack_anim = "smash_door",
		damage = 5,
		damage_type = "cutting",
		unblockable = true,
	},
	flee = {
		escaped_players_distance_sq = 100*100,	
	},
	idle =
	{
		sound_when_near_event = "Play_loot_rat_near_sound",
		sound_when_near_distance_sqr = 30*30,
	},
	dodge = {
		dodge_right_anim = nil,
		dodge_left_anim = nil,
		dodge_anim = "dodge_run_fwd",
		dodge_time = 1.9,
		dodge_distance = 2.0,
	},
	
	follow = {
		distance_to_attack = 3.0,
		start_anims_name =
		{
			fwd = "move_fwd",
			bwd = "move_fwd",
			left = "move_fwd",
			right = "move_fwd",
		},
		start_anims_data =
		{
			move_fwd 		= { rad = nil, 			dir = nil },
		},
	},
	explosion_attack = {
		action_weight = 10,
	},
	stagger = {
		custom_exit_function = AiBreedSnippets.on_loot_rat_stagger_action_done,
		stagger_anims = {
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
			},
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
		}
	},
}

BreedActions.skaven_loot_rat = table.create_copy(BreedActions.skaven_loot_rat, action_data)