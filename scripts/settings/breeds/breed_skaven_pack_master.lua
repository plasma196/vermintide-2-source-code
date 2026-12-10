local breed_data = {
	
	base_unit = "units/beings/enemies/skaven_pack_master/chr_skaven_pack_master", 




	animation_sync_rpc = "rpc_sync_anim_state_6",
	unit_template = "ai_unit_pack_master",
	hit_effect_template = "HitEffectsSkavenPackMaster",
	exchange_order = 2,
	special = true,						
	race = "skaven",

	
	has_inventory = true,
	default_inventory_template = "pack_master", 





	wield_inventory_on_spawn = true,

	
	ai_toughness = 3,
	ai_strength = 1,

	
	behavior = "pack_master",
	aim_template = "pack_master",
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	proximity_system_check = true,
	flingable = false,
	vortexable = true,

	is_always_spawnable = true,
	is_resurrectable = false, 
	
	
	perception = "perception_pack_master",
	target_selection = "pick_pack_master_target",
	detection_radius = 12,
	infighting = InfightingSettings.small,

	
	patrol_passive_perception = "perception_regular",
	patrol_active_perception = "perception_regular",
	patrol_passive_target_selection = "patrol_passive_target_selection",
	patrol_active_target_selection = "pick_pack_master_target",
	patrol_detection_radius = 10,
	panic_close_detection_radius_sq = 3*3,

	
	walk_speed = 2.4,
	run_speed = 5,

	
	radius = 1,
	aoe_height = 1.2,
	size_variation_range = nil, 
	player_locomotion_constrain_radius = 0.7,
	weapon_reach = 5,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 3.0, 
	smart_targeting_outer_width = 0.6,
	height = 1.45,

	
	max_health = BreedTweaks.max_health.pack_master, 
	bloodlust_health = BreedTweaks.bloodlust_health["skaven_special"],
	armor_category = 3,
	stagger_reduction = BreedTweaks.stagger_reduction.packmaster,
	stagger_resistance = 4,
	stagger_threshold_light = 2,
	stagger_threshold_medium = 4,
	stagger_threshold_heavy = 4,
	stagger_threshold_explosion = 100,
	diff_stagger_resist = BreedTweaks.diff_stagger_resist.packmaster, 
	stagger_duration = {0.25, 1.0, 1, 1, 1, 1, 1, 1},
	poison_resistance = 100,
	boss_staggers = false,

	
	is_bot_aid_threat = true,
	bot_opportunity_target_melee_range = 5,
	bot_opportunity_target_melee_range_while_ranged = 4,

	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 8,

	
	awards_positive_reinforcement_message = true,

	
	debug_color = {255, 200, 200 , 0},
	disabled = Development.setting("disable_pack_master") or false,

	
	backstab_player_sound_event = "Play_clan_rat_attack_player_back_vce",
	death_sound_event = "Play_packmaster_vce_death",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "small",
	},

	
	bone_lod_level = 1,

	
	smart_object_template = "special",

	
	dialogue_source_name = "skaven_pack_master",

	hitzone_multiplier_types = {
		head = "headshot",
	},
	
	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_spine2", "c_spine", "c_hips", "c_leftshoulder", "c_rightshoulder" }, push_actors = { "j_spine1" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_spine1" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_spine1" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		tail = 		{ prio = 3, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = { "j_hips" } },
        aux =       { prio = 4, actors = { "c_backpack" }, push_actors = { "j_backpack" } },
		full = 		{ prio = 5, actors = {} },
		afro = 		{ prio = 6, actors = { "c_afro" } },
	},

	allowed_layers = {
		ledges = 1.5,
		ledges_with_fence = 1.5,
		teleporters = 5,
		jumps = 1.5,
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 15,
		fire_grenade = 15,
		bot_ratling_gun_fire = 15,
		temporary_wall = 0,
		destructible_wall = 0,
	},

	custom_death_enter_function = function ( unit, killer_unit, damage_type, death_hit_zone )
		local blackboard = BLACKBOARDS[unit]
		
		QuestSettings.check_pack_master_kill_abducting_ally( blackboard, killer_unit )
	end,
}

Breeds.skaven_pack_master = table.create_copy(Breeds.skaven_pack_master, breed_data)

local action_data =
{
	skulk = {
		skulk_time = 1,                   
		skulk_time_force_attack = 10,     
		dogpile_aggro_needed = 2,         
		melee_override_distance_sqr = 4*4,
	},
	follow = {
		distance_to_attack = 3.0,
		start_anims_name =
		{
			fwd = "move_start_fwd",
			bwd = "move_start_bwd",
			left = "move_start_left",
			right = "move_start_right",
		},
		start_anims_data =
		{
			move_start_fwd 		= { rad = nil, 			dir = nil },
			move_start_bwd 		= { rad = math.pi, 		dir = -1  },
			move_start_left 	= { rad = math.pi/2, 	dir = 1   },
			move_start_right 	= { rad = math.pi/2, 	dir = -1  }
		},
	},
	grab_attack = {
		attack_anim = "attack_grab",
		damage = 0,
		fatigue_type = "blocked_attack",
		damage_type = "pack_master_grab",
		unblockable = true,
		cooldown = 4,
		dodge_angle = 12.5, 
		dodge_distance = 4, 
		attack_anim_duration = 1,
		bot_threat_start_time = 0.1,
	},
	initial_pull = {
		pull_time = 1.733,
		pull_distance = 4,
		cooldown = 4,
		ignore_staggers = {
			true,
			true,
			false,
			true,
			true,
			false,
		},
	},
	drag = {
		time_to_damage = 1,
		damage_amount = 3,
		hit_zone_name = "full",
		damage_type = "cutting",
		cooldown = 4,
		force_hoist_time = 15,
		safe_hoist_dist_squared_from_humans = 10*10,
		safe_hoist_max_height_differance = 1,
		ignore_staggers = {
			true,
			true,
			false,
			true,
			true,
			false,
		}
	},
	hoist = {
		hoist_anim_length = 3.5,
		cooldown = 4,
		ignore_staggers = {
			true,
			true,
			false,
			true,
			true,
			false,
		},
	},
	smash_door = {
		move_anim = "move_fwd",
		attack_anim = "smash_door",
		damage = 5,
		damage_type = "cutting",
		unblockable = true,
	},
	stagger = {
		scale_animation_speeds = true,
		stagger_anims = {
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd",},
				left = {"stagger_left"},
				right = {"stagger_right"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left"},
				right = {"stagger_right"}
			},
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd_stab"},
				left = {"stagger_left"},
				right = {"stagger_right"}
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_exp"},
				left = {"stagger_left_exp"},
				right = {"stagger_right_exp"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left"},
				right = {"stagger_right"}
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left"},
				right = {"stagger_right"}
			},
		}
	},
}

BreedActions.skaven_pack_master = table.create_copy(BreedActions.skaven_pack_master, action_data)