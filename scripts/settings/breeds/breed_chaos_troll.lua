local stagger_types = require "scripts/utils/stagger_types"

local pushed_data = {
	push_width = 1.25,
	push_forward_offset = 1.5,
	ahead_dist = 1.5,
	push_stagger_impact = {						
		stagger_types.medium,
		stagger_types.medium,
		stagger_types.none,
		stagger_types.none
	},
	push_stagger_duration = {1.5,1.0,0,0},		
	push_stagger_distance = 1,					
	player_pushed_speed = 7,
}

local running_pushed_data = {
	push_width = 1.25,
	push_forward_offset = 1.5,
	ahead_dist = 2.5,
	push_stagger_impact = {						
		stagger_types.medium,
		stagger_types.medium,
		stagger_types.none,
		stagger_types.none
	},
	push_stagger_duration = {1.5,1.0,0,0},		
	push_stagger_distance = 1,					
	player_pushed_speed = 9,
}

local default_bot_threat_difficulty_data = BotConstants and BotConstants.default.DEFAULT_BOT_THREAT_DIFFICULTY_DATA

local breed_data = {
	
	base_unit = "units/beings/enemies/chaos_troll/chr_chaos_troll",
	animation_sync_rpc = "rpc_sync_anim_state_6", 
	unit_template = "ai_unit_chaos_troll",
	hit_effect_template = "HitEffectsChaosTroll",
	animation_movement_template = "chaos_troll",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	boss = true,
	race = "chaos",

	
	ai_toughness = 10,
	ai_strength = 10,
    
    
	behavior = "troll",
	boss_staggers = true,
	has_running_attack = true,	
	initial_is_passive = false,
	hit_reaction = "ai_default",
	husk_hit_reaction_cooldown = 1,  		
	death_reaction = "ai_default",
	aim_template = "chaos_warrior",
	use_avoidance = false,
	proximity_system_check = true,
	displace_players_data = pushed_data,
	passive_in_patrol = true,
	scale_death_push = 1,
	passive_in_patrol_start_anim = "move_fwd",

	is_always_spawnable = true,
		
	
	perception = "perception_rat_ogre",
	perception_continuous = "perception_continuous_chaos_troll",
	target_selection = "pick_rat_ogre_target_idle",
	target_selection_angry = "pick_chaos_troll_target_with_weights",
	distance_sq_can_detect_target = 45*45,
	distance_sq_idle_auto_detect_target = 7*7,
	use_aggro = true,
	detection_radius = 9999999,
	minion_detection_radius = 10,
	slot_template = "boss",
	infighting = InfightingSettings.boss,
	always_look_at_target = true,
	perception_weights = {
		aggro_decay_per_sec = 4,
		targeted_by_other_special = - 10,	
		target_stickyness_duration_a = 3,	
		target_stickyness_bonus_a = 50,		
		target_stickyness_duration_b = 5,	
		target_stickyness_bonus_b = 10.0,		
		max_distance = 10,					
		distance_weight = 10,				
		target_disabled_mul = 0.0,
		target_outside_navmesh_mul = 0.5,
		target_catapulted_mul = 2.0,		
		old_target_aggro_mul = 0.5,			
		target_disabled_aggro_mul = 0,		
		target_is_in_vomit_multiplier = 10.0,
		target_staggered_you_bonus = 100,   
	},

	
	patrol_passive_perception = "perception_rat_ogre",
	patrol_active_perception = "perception_rat_ogre",
	patrol_passive_target_selection = "patrol_passive_target_selection",
	patrol_active_target_selection = "pick_rat_ogre_target_with_weights",  
	patrol_detection_radius = 10,
	panic_close_detection_radius_sq = 3*3,
	
	
	walk_speed = 4,
	run_speed = 5.25,
	catch_up_speed = 10,
	ignore_nav_propagation_box = true, 				
	use_big_boy_turning = true,
	big_boy_turning_dot = 0.4, 						
	use_navigation_path_splines = true, 			
	navigation_spline_distance_to_borders = 1.0, 	

	
	radius = 2,
	aoe_height = 2.4,
	aoe_radius = 1,
	reach_distance = 4.2,
	player_locomotion_constrain_radius = 1.5,
	height = 3,

	
	has_inventory = true,
	default_inventory_template = "chaos_troll",
	wield_inventory_on_spawn = true,
	keep_weapon_on_death = false,
	
	
	max_health = BreedTweaks.max_health.chaos_troll, 
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	stagger_duration = { 0, 0, 0, 0, 0, 2.5, 0, 1 },
	boss_damage_reduction = true,
	hit_mass_count = 50,
	poison_resistance = 100,
	armor_category = 3,
	no_stagger_duration = false,
	boost_curve_multiplier_override = 1.8,

	stagger_resistance = 100,
	stagger_threshold_light = 1,
	stagger_threshold_medium = 1,
	stagger_threshold_heavy = 1,
	stagger_threshold_explosion = 1,
	
	
	max_health_regen_per_sec  = {2,  4,  7, 14, 28, 32, 34, 36}, 
	max_health_regen_time = {12, 12, 10, 8, 6, 4, 3, 2}, 
	regen_pulse_interval = 2,
	regen_pulse_intensity = 0.05,
	regen_taken_damage_pause_time = 2,
	downed_pulse_interval = 1.0,
	downed_pulse_intensity = 0.2,

	
	is_bot_aid_threat = true,
	bot_opportunity_target_melee_range = 7,
	bot_opportunity_target_melee_range_while_ranged = 5,
	bots_should_flank = true,
	bot_hitbox_radius_approximation = 1,
	bot_melee_aim_node = "j_hips",
	
	
	combat_music_state = "troll",
	trigger_dialogue_on_target_switch = true, 
	dialogue_target_switch_attack_tag = "chaos_troll_target_changed",
	dialogue_target_switch_event = "enemy_target_changed",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "large",
	},

	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 32,

	
	awards_positive_reinforcement_message = true,
	show_health_bar = true,
	
	name_pool_by_level = {
		dlc_dwarf_fest = {
			"name_dwarf_fest_troll_004",
			"name_dwarf_fest_troll_005",
			"name_dwarf_fest_troll_007",
			"name_dwarf_fest_troll_008",
			"name_dwarf_fest_troll_009",
			"name_dwarf_fest_troll_010",
			"name_dwarf_fest_troll_011",
			"name_dwarf_fest_troll_012",
		},
	},
	

	
	debug_color = { 255, 20, 20 , 20 },
	
	
	bone_lod_level = 0,
	
	
	smart_object_template = "chaos_troll",

	
	run_on_spawn = AiBreedSnippets.on_chaos_troll_spawn,
	run_on_death = AiBreedSnippets.on_chaos_troll_death,
	run_on_despawn = AiBreedSnippets.on_chaos_troll_despawn,
	blackboard_init_data = { ladder_distance = math.huge, },
	
	hitzone_multiplier_types = {
		head = "headshot",
	},

	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_spine", "c_spine1", "c_hips", "c_leftshoulder", "c_rightshoulder" }, push_actors = { "j_spine1","j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_leftarm", "j_leftforearm", "j_lefthand" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_rightarm", "j_rightforearm", "j_righthand" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot" }, push_actors = { "j_leftupleg", "j_leftleg",  "j_leftfoot" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot" }, push_actors = { "j_rightupleg", "j_rightleg", "j_rightfoot" } },
		full = 		{ prio = 4, actors = { } },
		afro = 		{ prio = 5, actors = { "afro" } },
	},
	
	allowed_layers = {
		ledges = 1.5,
		ledges_with_fence = 1.5,
		teleporters = 5,
		jumps = 1.5,
		doors = 1.5,
		planks = 1.5,
		fire_grenade = 15,
		bot_ratling_gun_fire = 15,
		big_boy_destructible = 1.5,
		temporary_wall = 0,
		destructible_wall = 0,
	},

	nav_cost_map_allowed_layers = {
		lamp_oil_fire = 15,
		stormfiend_warpfire = 1,
		troll_bile = 1,
		plague_wave = 1,
		warpfire_thrower_warpfire = 1,
		vortex_danger_zone = 1,
		vortex_near = 1,
	},

	
	custom_death_enter_function = function ( unit, killer_unit, damage_type, death_hit_zone, t, damage_source )
		local blackboard = BLACKBOARDS[unit]

		if not Unit.alive(killer_unit) then
			return 
		end

		QuestSettings.check_chaos_troll_killed_without_regen( blackboard, killer_unit )
		QuestSettings.check_chaos_troll_killed_without_bile_damage( blackboard, killer_unit )
	end,
}

Breeds.chaos_troll = table.create_copy(Breeds.chaos_troll, breed_data)

local AttackIntensityPerDifficulty = {
	cleave = {
		easy = { normal = 5.0, running = 2.0 },
		normal = { normal = 5.0, running = 2.0 },
		hard = { normal = 5.0, running = 2.0 },
		harder = { normal = 5.0, running = 2.0 },
		hardest = { normal = 5.0, running = 2.0 },
		cataclysm = { normal = 5.0, running = 2.0 },
		cataclysm_2 = { normal = 5.0, running = 2.0 },
		cataclysm_3 = { normal = 5.0, running = 2.0 },
		versus_base = { normal = 5.0, running = 2.0 },
	},
	sweep = {
		easy = { normal = 5.0, running = 2.0 },
		normal = { normal = 5.0, running = 2.0 },
		hard = { normal = 5.0, running = 2.0 },
		harder = { normal = 5.0, running = 2.0 },
		hardest = { normal = 5.0, running = 2.0 },
		cataclysm = { normal = 5.0, running = 2.0 },
		cataclysm_2 = { normal = 5.0, running = 2.0 },
		cataclysm_3 = { normal = 5.0, running = 2.0 },
		versus_base = { normal = 5.0, running = 2.0 },
	},
	shove = {
		easy = { normal = 1.0 },
		normal = { normal = 1.0 },
		hard = { normal = 1.0 },
		harder = { normal = 1.0 },
		hardest = { normal = 1.0 },
		cataclysm = { normal = 1.0 },
		cataclysm_2 = { normal = 1.0 },
		cataclysm_3 = { normal = 1.0 },
		versus_base = { normal = 1.0 },
	},
	vomit = {
		easy = { normal = 3.0, running = 0.5 },
		normal = { normal = 3.0, running = 0.5 },
		hard = { normal = 3.0, running = 0.5 },
		harder = { normal = 3.0, running = 0.5 },
		hardest = { normal = 3.0, running = 0.5 },
		cataclysm = { normal = 3.0, running = 0.5 },
		cataclysm_2 = { normal = 3.0, running = 0.5 },
		cataclysm_3 = { normal = 3.0, running = 0.5 },
		versus_base = { normal = 3.0, running = 0.5 },
	},
}

local action_data =
{
	follow = {
		action_weight = 1,
		considerations = UtilityConsiderations.troll_follow,
		
		follow_target_function_name = "_follow_target_rat_ogre",
		move_anim = "move_start_fwd",
		override_move_speed = 4.25,
		start_anims_name = {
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
		init_blackboard = {
			chasing_timer = -10,
		}
	},
	follow_crouching = {
		action_weight = 1,
		considerations = UtilityConsiderations.troll_follow,
		
		crouching = true,
		follow_target_function_name = "_follow_target_rat_ogre",
		move_anim = "move_start_fwd",
		override_move_speed = 4,
		start_anims_name = {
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
		init_blackboard = {
			chasing_timer = -10,
		}
	},
	smash_door = {
		name = "smash_door",
		move_anim = "move_start_fwd",
		attack_anim = "smash_door",

		damage = 25,
		damage_type = "cutting",
		unblockable = true,
		door_attack_distance = 2,
	},
	attack_cleave = {
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.troll_cleave,
		target_running_velocity_threshold = 1, 
		target_running_distance_threshold = 4.5,
		attacks = {
			{
				multi_attack_anims =
				{
					fwd = "attack_cleave",
					bwd = nil,
					left = "attack_cleave_left",
					right = "attack_cleave_right",
				},
				multi_anims_data =
				{
					attack_cleave 	= { rad = nil, 			dir = nil },
					
					attack_cleave_left 	= { rad = math.pi/2, 	dir = 1   },
					attack_cleave_right 	= { rad = math.pi/2, 	dir = -1  }
				},

				attack_anim = {"attack_cleave"},
				anim_driven = false,
				hit_multiple_targets = true,
				player_push_speed_blocked = 8,
				player_push_speed = 8,
				attack_time = 80/30,
				ignores_dodging = true,
				rotation_time = 1.7,
				damage_done_time = 46/30,

				range = 2.75,
				height = 2.5,
				width = 1.75,
				offset_forward = 1.1,
				offset_up = 0,

				push_units_in_the_way = pushed_data,

				bot_threats = {
					{
						start_time = 30/30, 
						duration = 20/30,
					},
				},
			},
		},
		running_attacks = {
			{
				attack_anim = {"attack_move_cleave"},
				anim_driven = true,
				hit_multiple_targets = true,
				player_push_speed_blocked = 8,
				player_push_speed = 8,
				attack_time = 80/30,
				ignores_dodging = false,
				rotation_time = 2.2,
				rotation_speed = 20,

				damage_done_time = 30/30,

				range = 2.75,
				height = 2.5,
				width = 1.75,
				offset_forward = 1,
				offset_up = 0,

				push_units_in_the_way = running_pushed_data,

				bot_threats = {
					{
						start_time = 30/30, 
						duration = 20/30,
					},
				},
				
			},
		},

		damage = 30,	
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		
		blocked_damage = 15,
		blocked_difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack_blocked,
		fatigue_type = "chaos_cleave",
		damage_type = "cutting",
		
		ignore_staggers = {
			true,
			false,
			false,
			true,
			true,
			false,
		},
		
		allow_friendly_fire = true,
	},
	attack_crouch_sweep = {
		attack_intensity_type = "sweep",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		cooldown = -1,
		considerations = UtilityConsiderations.attack_crouch_sweep,
		
		attacks = {
			{
				attack_anim = {"attack_sweep", "attack_shove"},
				attack_time = 70/30,
				anim_driven = false,
				rotation_time = 1.0,
				ignores_dodging = true,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 12.8,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				damage_done_time = 40/30,

				range = 2,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0,

				continious_overlap = {
					attack_sweep = { start_time = 20/30, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand",	},
					attack_shove 	= { start_time = 20/30, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand",	},
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {4.5,1.0,0,0},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					{
						collision_type = "cylinder",
						radius = 3.5,
						height = 3.5,
						offset_forward = 0,
						offset_right = 0,
						offset_up = 0,

						start_time = 18/30, 
						duration = 22/30,
					},
				},
			},
		},

		damage = 8,	
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		
		fatigue_type = "ogre_shove",
		damage_type = "cutting",

		ignore_staggers = {
			true,
			false,
			false,
			true,
			true,
			false,
		},

		allow_friendly_fire = true,
	},
	melee_shove = {
		attack_intensity_type = "shove",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.troll_melee_shove,
		target_running_velocity_threshold = 0.75, 
		self_running_speed_threshold = 2,
		target_running_distance_threshold = 4,

		attacks = {
			{
				attack_anim = {"attack_shove"},
				attack_time = 50/30,
				anim_driven = false,
				rotation_time = 0.60,
				rotation_speed = 7,
				ignores_dodging = false,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 12.8,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				damage_done_time = {
					attack_shove = 27/30,
				},

				range = 0.7,
				height = 0.8,
				width = 0.8,
				offset_up = 0.5,
				offset_forward = 0.5,

				continious_overlap = {
					attack_shove 	= { start_time = 21/30, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand",	},
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {4.5,1.0,0,0},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					{
						collision_type = "cylinder",
						radius = 3.0,
						height = 3.5,
						offset_forward = 0,
						offset_right = 0,
						offset_up = 0,

						start_time = 5/30, 
						duration = 22/30,
					},
				},

			}
		},
		running_attacks = {
			{
				attack_anim = {"attack_pounce"},
				attack_time = 60/30,
				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 7,
				ignores_dodging = false,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 12.8,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				damage_done_time = {
					attack_pounce = 31/30,
				},

				range = 0.7,
				height = 0.9,
				width = 1.1,
				offset_up = 0.5,
				offset_forward = 1.2,

				continious_overlap = {
					attack_pounce 	= { start_time = 18/30, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand",	},
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none
					},				
					stagger_duration = {4.5,1.0,0,0},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					{
						collision_type = "cylinder",
						radius = 3.0,
						height = 3.7,
						offset_forward = 2.0,
						offset_right = 0,
						offset_up = 0,

						start_time = 5/30, 
						duration = 28/30,
					},
				},
			},
		},

		damage = 8, 
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
			
		fatigue_type = "ogre_shove",
		damage_type = "cutting",
		ignore_ai_damage = true,
		allow_friendly_fire = true,
	},
	melee_sweep = {
		attack_intensity_type = "sweep",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.troll_melee_sweep,
		target_running_velocity_threshold = 0.75, 
		self_running_speed_threshold = 2,
		target_running_distance_threshold = 4,

		attacks = {
			{
				attack_anim = {"attack_sweep"},
				attack_time = 50/30,
				anim_driven = false,
				rotation_time = 0.60,
				rotation_speed = 7,
				ignores_dodging = true,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 12.8,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				damage_done_time = {
					attack_sweep = 30/30,
				},

				range = 0.8,
				height = 0.8,
				width = 1.1,
				offset_up = 0.5,
				offset_forward = 1.0,

				continious_overlap = {
					attack_sweep 	= { start_time = 20/30, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand",	},
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none
					},				
					stagger_duration = {4.5,1.0,0,0},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					{
						collision_type = "cylinder",
						radius = 3.5,
						height = 3.5,
						offset_forward = 0,
						offset_right = 0,
						offset_up = 0,

						start_time = 10/30, 
						duration = 20/30,
					},
				},

			}
		},
		running_attacks = {
			{
				attack_anim = {"attack_move_sweep"},
				attack_time = 60/30,
				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 12,
				ignores_dodging = false,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 12.8,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				damage_done_time ={
					attack_move_sweep = 30/30,
				},

				range = 1.0,
				height = 0.9,
				width = 1.4,
				offset_up = 0.3,
				offset_forward = 1.8,

				continious_overlap = {
					attack_move_sweep 	= { start_time = 20/30, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand" },
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none
					},				
					stagger_duration = {4.5,1.0,0,0},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					{
						collision_type = "cylinder",
						radius = 4.25,
						height = 3.7,
						offset_forward = 2.6,
						offset_right = -0.4,
						offset_up = 0,

						start_time = 0/30, 
						duration = 30/30,
					},
				},
			},
		},

		damage = 8, 
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		
		blocked_damage = 2,
		blocked_difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack_blocked,
		fatigue_type = "ogre_shove",
		damage_type = "cutting",
		ignore_ai_damage = true,
		allow_friendly_fire = true,
	},
	vomit = {
		attack_intensity_type = "vomit",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.vomit,
		
		attack_anims = {
				near_vomit = "attack_vomit",
				ranged_vomit = "attack_vomit_high"
			},
		attack_time = 75/30,
		firing_time = 0.77,
		rotation_time = 0.8,
		near_vomit_distance = 5*5,

		bot_threat_difficulty_data = default_bot_threat_difficulty_data,
		bot_threats = {
			{
				range = 8,
				height = 3.0,
				width = 2.5,
				offset_up = 0,
				offset_forward = 1,
				start_time = 22/30, 
				duration = 30/30,
			},
		},
	},
	target_rage = {
		rage_time = 0.75,
		start_anims_name =
		{
			fwd = "change_target_fwd",
			bwd = "change_target_bwd",
			left = "change_target_left",
			right = "change_target_right",
		},
		start_anims_data =
		{
			change_target_fwd 	= { rad = nil, 			dir = nil },
			change_target_bwd 	= { rad = math.pi, 		dir = -1  },
			change_target_left 	= { rad = math.pi/2, 	dir = 1   },
			change_target_right	= { rad = math.pi/2, 	dir = -1  }
		},
	},
	target_unreachable = {
		move_anim = "move_start_fwd",
	},
	climb = {
		catapult_players = {
			radius = 2,
			speed = 7,
			angle = math.pi/6,
			collision_filter = "filter_player_hit_box_check",
		}
	},
	downed = {
		become_downed_hp_percent = 0.4,	
		respawn_hp_min_percent = 0.5,
		respawn_hp_max_percent = 0.8,
		
		downed_duration = 7,
		min_downed_duration = 3,	
		reset_duration = 5,
		standup_anim_duration = 5,	

		reduce_hp_permanently = true,
		freeze_healing = true,
	},
	stagger = {
		override_mover_move_distance = 2,
		scale_animation_speeds = true,
		stagger_animation_scale = 1,
		stagger_anims = {
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_exp"},
				left = {"stagger_left_exp"},
				right = {"stagger_right_exp"}
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {},
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
		}
	}
}

BreedActions.chaos_troll = table.create_copy(BreedActions.chaos_troll, action_data)