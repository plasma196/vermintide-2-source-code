local stagger_types = require "scripts/utils/stagger_types"

local breed_data = {
	
	base_unit = "units/beings/enemies/skaven_stormfiend/chr_skaven_stormfiend_boss",
	animation_sync_rpc = "rpc_sync_anim_state_9",
	unit_template = "ai_unit_stormfiend_boss",
	hit_effect_template = "HitEffectsStormfiend",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	boss = true,
	race = "skaven",

	
	ai_toughness = 10,
	ai_strength = 10,

	
	behavior = "stormfiend_boss",
	boss_staggers = true,
	initial_is_passive = false,
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	aim_template = "stormfiend",
	use_avoidance = false,
	proximity_system_check = true,
	passive_in_patrol = false,
	default_spawn_animation = "to_stormfiend_rasknitt_boss",

	
	perception = "perception_rat_ogre",
	perception_continuous = "perception_continuous_rat_ogre",
	target_selection = "pick_rat_ogre_target_idle",
	target_selection_angry = "pick_rat_ogre_target_with_weights",
	distance_sq_can_detect_target = 45*45,
	distance_sq_idle_auto_detect_target = 7*7,
	always_look_at_target = true,
	detection_radius = math.huge,
	minion_detection_radius = 10,
	slot_template = "boss",
	infighting = InfightingSettings.boss,
	perception_weights = {
		aggro_decay_per_sec = 25,
		targeted_by_other_special = - 10,	
		target_stickyness_duration_a = 1,	
		target_stickyness_bonus_a = 50,		
		target_stickyness_duration_b = 2,	
		target_stickyness_bonus_b = 10,		
		
		max_distance = 50,					
		distance_weight = 20,				
				
		target_disabled_mul = 0.15,
		target_outside_navmesh_mul = 0.7,
		target_catapulted_mul = 0.1,		
		old_target_aggro_mul = 0.5,			
		target_disabled_aggro_mul = 0,		
	},

	
	walk_speed = 5,
	run_speed = 5,
	ignore_nav_propagation_box = true, 		
	
	
	radius = 2,
	aoe_height = 2.4,
	aoe_radius = 1,
	reach_distance = 3,
	player_locomotion_constrain_radius = 1.5,
	smart_targeting_width = 0.6,
	smart_targeting_height_multiplier = 1.5, 
	smart_targeting_outer_width = 1.4,
	override_mover_move_distance = 2,
	height = 2.5,

	
	has_inventory = true,
	default_inventory_template = "rat_ogre",

	
	max_health = BreedTweaks.max_health.stormfiend_boss, 
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	armor_category = 3,
	stagger_reduction = 1,
	stagger_resistance = 5,
	stagger_count_reset_time = 5,
	stagger_duration = {1, 1, 1, 1, 1, 3, 1, 1 },
	poison_resistance = 100,
	no_stagger_duration = true,
	hit_mass_count = 20,
	armored_on_no_damage = true,
	lord_damage_reduction = true,
	boost_curve_multiplier_override = 1.8,

	
	is_bot_aid_threat = true,
	bot_opportunity_target_melee_range = 7,
	bot_opportunity_target_melee_range_while_ranged = 5,
	bots_should_flank = true,
	bots_flank_while_targeted = true,
	bot_hitbox_radius_approximation = 1,

	
	combat_music_state = "no_boss",
	trigger_dialogue_on_target_switch = true, 

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire, StatusEffectNames.poisoned}),
		category = "medium",
	},

	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 32,

	
	awards_positive_reinforcement_message = true,
	server_controlled_health_bar = true,
	show_health_bar = true,

	
	debug_color = {255, 20, 20 , 20},

	
	bone_lod_level = 0,

	
	smart_object_template = "stormfiend",

	
	run_on_spawn = AiBreedSnippets.on_stormfiend_boss_spawn,
	run_on_update = AiBreedSnippets.on_stormfiend_boss_update,
	run_on_death = AiBreedSnippets.on_stormfiend_death,
	run_on_despawn = AiBreedSnippets.on_stormfiend_despawn,

	hitzone_multiplier_types = {
		head = "headshot",
		weakspot = "weakspot",
	},

	hitzone_armor_categories = {
		aux = 2,
		left_arm = 2,
		right_arm = 2,
		head = 2,
	},

	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck1", "c_spine1" }, push_actors = { "j_head", "j_spine1" }},
		torso = 	{ prio = 2, actors = { "c_spine2", "c_spine", "c_hips", "c_leftshoulder", "c_rightshoulder" }, push_actors = { "j_spine1","j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftforearm_ammo", "c_leftarm", "c_leftforearm" }, push_actors = { "j_spine1" } },
		right_arm = { prio = 3, actors = { "c_rightforearm_ammo", "c_rightarm", "c_rightforearm" }, push_actors = { "j_spine1" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg", "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		tail = 		{ prio = 3, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = { "j_hips" } },
		weakspot = 	{ prio = 3, actors = { "c_packmaster_sling_02" }, push_actors = { "j_spine1" } },
		aux = 		{ prio = 4, actors = { "c_packmaster_sling", "c_back_pack" } },
		full = 		{ prio = 5, actors = { } },
		afro = 		{ prio = 6, actors = { "c_afro" } },
	},

	allowed_layers = {
		ledges = 1.5,
		ledges_with_fence = 1.5,
		teleporters = 5,
		jumps = 1.5,
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 1.5,
		fire_grenade = 15,
		bot_ratling_gun_fire = 15,
		big_boy_destructible = 1.5,
		temporary_wall = 2,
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
	before_stagger_enter_function = function(unit, blackboard, attacker_unit, is_push)
		QuestSettings.handle_charge_stagger(unit,blackboard,attacker_unit)
	end,
}

Breeds.skaven_stormfiend_boss = table.create_copy(Breeds.skaven_stormfiend_boss, breed_data)

local AttackIntensityPerDifficulty = {
	aoe = {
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
	charge = {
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
}

local action_data =
{
	climb = {
		sync_with_linked_unit = false,
		catapult_players = {
			radius = 2,
			speed = 7,
			angle = math.pi/6,
			collision_filter = "filter_player_hit_box_check",
		}
	},
	mount_unit = {
		animation = "back_up_on_back",
	},
	charge = {
		attack_intensity_type = "charge",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 20,
		considerations = UtilityConsiderations.stormfiend_boss_charge,
		
		attacks = {
			{
				attack_anim = {"attack_charge_fwd"},
				attack_time = 5.92,
				anim_driven = true,
				rotation_time = 75/30,
				ignores_dodging = false,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 8,
				player_push_speed_blocked = 9.6,
				player_push_speed_blocked_z = 6,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				range = 2,
				height = 2.3,
				width = 1.2,
				offset_up = 0,
				offset_forward = 0.25,

				continious_overlap = {
					attack_charge_fwd = { start_time = 60/30, base_node_name = "root_point", tip_node_name = "root_point" },
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.explosion,
						stagger_types.none,
						stagger_types.none,
						stagger_types.explosion
					},			
					stagger_duration = {4.5,1.0,0,0,4},		
					stagger_distance = 3,					
				},
				wall_collision = {
					animation = "attack_charge_end",
					check_range = 1.5,
					start_check_time = 50/30,
					stun_time = 25/30,
				},
				immune_breeds = {skaven_grey_seer = true},
			},
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		blocked_damage = 5,
		blocked_difficulty_damage = {
			easy = 4,
			normal = 5,
			hard = 7,
			harder = 9,
			hardest = 10,
			cataclysm = 12,
			cataclysm_2 = 15,
			cataclysm_3 = 20,
			versus_base = 5,
		},
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 25,
			cataclysm_2 = 30,
			cataclysm_3 = 75,
			versus_base = 20,
		},
		ignore_ai_damage = true,
		ignore_staggers = {true, true, true, true, true, false, true, true}, 
		allow_friendly_fire = true,
	},
	fling_skaven = {
		attack_intensity_type = "shove",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		sync_with_linked_unit = false,
		attacks = {
			{
				multi_attack_anims =
				{
					fwd = "attack_melee_fwd",
					bwd = "attack_melee_bwd",
					left = "attack_melee_left",
					right = "attack_melee_right",
				},
				multi_anims_data =
				{
					attack_melee_fwd 	= { rad = nil, 			dir = nil },
					attack_melee_bwd 	= { rad = math.pi, 		dir = 1   },
					attack_melee_left 	= { rad = math.pi/2, 	dir = 1   },
					attack_melee_right 	= { rad = math.pi/2, 	dir = -1  }
				},

				attack_time = 2.17,
				anim_driven = true,
				rotation_time = 0.3,
				ignores_dodging = false,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 9.6,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 0,

				range = 2,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0,

				continious_overlap = {
					attack_melee_fwd 	= { start_time = 0.60, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
					attack_melee_bwd 	= { start_time = 1.20, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
					attack_melee_left 	= { start_time = 0.97, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
					attack_melee_right 	= { start_time = 0.97, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
				},
				push_ai = {
					stagger_impact = {					
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none
					},			
					stagger_duration = {4.5,1.0,0,0},	
					stagger_distance = 4,				
				},
				immune_breeds = {skaven_grey_seer = true},
			}
		},

		fatigue_type = "ogre_shove",
		damage_type = "cutting",
		damage = 20, 
		difficulty_damage = {
			easy = 20,
			normal = 30,
			hard = 40,
			harder = 50,
			hardest = 75,
			cataclysm = 100,
			cataclysm_2 = 100,
			cataclysm_3 = 100,
			versus_base = 30,
		},
		ignore_ai_damage = true,
		allow_friendly_fire = true,
	},
	follow = {
		action_weight = 1,
		considerations = UtilityConsiderations.stormfiend_follow,
		
		move_anim = "move_start_fwd",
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
		follow_target_function_name = "_follow_target_stormfiend",
		follow_target_function_data = {
			check_ray_can_go_to_target			= true,	
			check_distance 						= 4,	
			min_wanted_distance					= 1.0,	
			max_wanted_distance					= 10,	
			min_angle_step 						= 0,	
			max_angle_step 						= 2,	
			failed_move_attempt_angle_increment = 45, 	

		},
		init_blackboard = {
			chasing_timer = -10,
			next_rage_time = 0,
		},
		sync_with_linked_unit = false, 
	},
	pick_up_grey_seer = {
		action_weight = 1,
		considerations = UtilityConsiderations.stormfiend_follow,
		
		move_anim = "move_start_fwd",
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
		follow_target_function_name = "_follow_target_stormfiend",
		follow_target_function_data = {
			check_ray_can_go_to_target			= true,	
			check_distance 						= 12,	
			min_wanted_distance					= 8,	
			max_wanted_distance					= 10,	
			min_angle_step 						= 0,	
			max_angle_step 						= 2,	
			failed_move_attempt_angle_increment = 45, 	

		},
		init_blackboard = {
			chasing_timer = -10,
			next_rage_time = 0,
		},
		override_move_speed = 8.0,
	},
	melee_shove = {
		attack_intensity_type = "shove",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.stormfiend_boss_melee_shove,

		attacks = {
			{
				multi_attack_anims =
				{
					fwd = "attack_melee_fwd",
					bwd = "attack_melee_bwd",
					left = "attack_melee_left",
					right = "attack_melee_right",
				},
				multi_anims_data =
				{
					attack_melee_fwd 	= { rad = nil, 			dir = nil },
					attack_melee_bwd 	= { rad = math.pi, 		dir = 1   },
					attack_melee_left 	= { rad = math.pi/2, 	dir = 1   },
					attack_melee_right 	= { rad = math.pi/2, 	dir = -1  }
				},

				attack_time = 2.17,
				anim_driven = true,
				rotation_time = 0.3,
				ignores_dodging = false,
				hit_multiple_targets = true,
				player_push_speed = 16,
				player_push_speed_z = 4,
				player_push_speed_blocked = 9.6,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,

				damage_done_time = {
					attack_melee_fwd = 40/30,
					attack_melee_bwd = 50/30,
					attack_melee_left = 48/30,
					attack_melee_right = 49/30,
				},

				range = 2.5,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0,

				continious_overlap = {
					attack_melee_fwd 	= { start_time = 0.60, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
					attack_melee_bwd 	= { start_time = 1.20, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
					attack_melee_left 	= { start_time = 0.97, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
					attack_melee_right 	= { start_time = 0.97, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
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
				immune_breeds = {skaven_grey_seer = true},

				bot_threats = {
					attack_melee_fwd = {
						{
							collision_type = "cylinder",
							radius = 3.5,
							height = 3.5,
							offset_forward = 0,
							offset_right = 0,
							offset_up = 0,

							start_time = 5/30, 
							duration = 35/30,
						},
					},
					attack_melee_bwd = {
						{
							collision_type = "cylinder",
							radius = 3.75,
							height = 3.75,
							offset_forward = 0,
							offset_right = 0,
							offset_up = 0,

							start_time = 23/30, 
							duration = 27/30,
						},
					},
					attack_melee_left = {
						{
							collision_type = "cylinder",
							radius = 3.75,
							height = 3.5,
							offset_forward = 0,
							offset_right = 0,
							offset_up = 0,

							start_time = 16/30, 
							duration = 32/30,
						},
					},
					attack_melee_right = {
						{
							collision_type = "cylinder",
							radius = 3.5,
							height = 2.5,
							offset_forward = 0,
							offset_right = 0,
							offset_up = 0,

							start_time = 16/30, 
							duration = 33/30,
						},
					}
				},
			}
		},

		fatigue_type = "ogre_shove",
		damage_type = "cutting",
		damage = 20, 
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 30,
			harder = 40,
			hardest = 60,
			cataclysm = 75,
			cataclysm_2 = 100,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		ignore_ai_damage = true,
		sync_with_linked_unit = false,
		allow_friendly_fire = true,
	},
	special_attack_aoe = {
		attack_intensity_type = "aoe",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 4,
		considerations = UtilityConsiderations.stormfiend_boss_aoe,

		attack_anim = "attack_push_back",

		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 10,
			hard = 15,
			harder = 25,
			hardest = 30,
			cataclysm = 45,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 10,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		collision_type = "cylinder",
		radius = 4.5,
		height = 4,
		offset_right = 0,
		offset_forward = -4,
		offset_up = -0.6,
		
		rotation_time = 0,
		ignore_staggers = {true, true, true, true, true, true, true, true}, 

		player_push_speed = 20,
		player_push_speed_blocked = 15,
		shove_speed = 10,
		shove_z_speed = 4,
		ignore_abort_on_blocked_attack = true,
		bot_threat_duration = 36/30, 
	},
	shoot = {
		action_weight = 1,
		considerations = UtilityConsiderations.stormfiend_boss_shoot,
		
		weapon_setup = "ratling_gun",

		warpfire_switch_range = 8,
		ratling_gun_switch_range = math.huge,

		
		aim_constraint_target = {
			attack_left = "left_arm_aim_target",
			attack_right = "right_arm_aim_target",
		},
		aim_constraint_animations = {
			attack_left = 	{ on = "aim_at_left_on", off = "aim_at_left_off" },
			attack_right = 	{ on = "aim_at_right_on", off = "aim_at_right_off" },
		},
		attack_anims = {
			fwd = 	{ attack_left = "attack_fire_left_arm", attack_right = "attack_fire_right_arm" },
			bwd = 	{ attack_left = "attack_fire_turn_bwd" },
			left = 	{ attack_left = "attack_fire_turn_left" },
			right = { attack_right = "attack_fire_turn_right" },
		},
		attack_anims_data = {
			attack_fire_left_arm 	= { rad = 0, 			dir = 1,	aim_start_t = 0.2,	start_firing_t = 0.3, 	stop_firing_t = 2.7,	full_animation_t = 3.0	},
			attack_fire_right_arm 	= { rad = 0, 			dir = 1, 	aim_start_t = 0.2,	start_firing_t = 0.3, 	stop_firing_t = 2.7,	full_animation_t = 3.0	},
			attack_fire_turn_bwd 	= { rad = math.pi, 		dir = 1, 	aim_start_t = 0.2,	start_firing_t = 1.0,	stop_firing_t = 2.7,	full_animation_t = 3.0 	},
			attack_fire_turn_left 	= { rad = math.pi/2, 	dir = 1, 	aim_start_t = 0.2,	start_firing_t = 0.8,	stop_firing_t = 2.7,	full_animation_t = 3.0	},
			attack_fire_turn_right	= { rad = math.pi/2, 	dir = -1,	aim_start_t = 0.2,	start_firing_t = 0.8,	stop_firing_t = 2.7,	full_animation_t = 3.0	},
		},
		shoulder_nodes = {
			attack_left = "j_leftshoulder",
			attack_right = "j_rightshoulder",
		},
		muzzle_nodes = {
			attack_left = "fx_left_muzzle",
			attack_right = "fx_right_muzzle",
		},
		firing_time = 3.5,
		
		beam_sfx_start_event = "Play_stormfiend_torch_loop",
		beam_sfx_stop_event = "Stop_stormfiend_torch_loop",

		global_sound_parameter = "stormfiend_mood",
		environment_intensity_increase_per_firewall = 10, 
		environment_max_intensity = 100,

		
		damage = {10.0, 10.0, 0, 0, 10.0}, 
		difficulty_damage = {
			easy = 				{10.0, 10.0, 0, 0, 10.0},
			normal = 			{10.0, 10.0, 0, 0, 10.0},
			hard = 				{10.0, 10.0, 0, 0, 10.0},
			harder = 			{10.0, 10.0, 0, 0, 10.0},
			hardest = 			{10.0, 10.0, 0, 0, 10.0},
			cataclysm = 	{10.0, 10.0, 0, 0, 10.0},
			cataclysm_2 = 	{10.0, 10.0, 0, 0, 10.0},
			cataclysm_3 = 	{10.0, 10.0, 0, 0, 10.0},
			versus_base = 	{10.0, 10.0, 0, 0, 10.0},
		},
		immune_breeds = {skaven_grey_seer = true, chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true, skaven_warpfire_thrower = true},
		damage_type = "warpfire_ground",
		sync_with_linked_unit = false, 

		aim_start_offset = -1.0, 
		start_distance = 4.0,
		minimum_length = 2,
		maximum_length = 15,

		
		fire_rate_at_start			= 20, 						
		fire_rate_at_end			= 40, 						
		max_fire_rate_at_percentage = 0.75,						
		
		light_weight_projectile_template_name = "stormfiend_boss",

		bot_threats = {
			attack_fire_left_arm = {
				{
					height = 2.0,
					width = 4.5,
					offset_up = 0,
					offset_forward = 1,
					start_time = 0/30, 
				}
			},
			attack_fire_right_arm = {
				{
					height = 2.0,
					width = 4.5,
					offset_up = 0,
					offset_forward = 1,
					start_time = 0/30, 
				}
			},
			attack_fire_turn_bwd = {
				{
					height = 2.0,
					width = 4.5,
					offset_up = 0,
					offset_forward = 1,
					start_time = 18/30, 
				}
			},
			attack_fire_turn_left = {
				{
					height = 2.0,
					width = 4.5,
					offset_up = 0,
					offset_forward = 1,
					start_time = 14/30, 
				}
			},
			attack_fire_turn_right = {
				{
					height = 2.0,
					width = 4.5,
					offset_up = 0,
					offset_forward = 1,
					start_time = 18/30, 
				}
			},
		},
	},
	dual_shoot_intro = {
		action_weight = 2,
		considerations = UtilityConsiderations.stormfiend_boss_shoot,
		
		weapon_setup = "ratling_gun",

		warpfire_switch_range = 8,
		ratling_gun_switch_range = math.huge,

		
		attack_animation = "intro_frenzy",
		attack_duration = 4.0,
		firing_duration = 2.0,
		rotation_time = 2.0,
		start_firing_t = 1.06,

		
		damage = {10.0, 10.0, 0, 0, 10.0}, 
		difficulty_damage = {
			easy = 				{10.0, 10.0, 0, 0, 10.0},
			normal = 			{10.0, 10.0, 0, 0, 10.0},
			hard = 				{10.0, 10.0, 0, 0, 10.0},
			harder = 			{10.0, 10.0, 0, 0, 10.0},
			hardest = 			{10.0, 10.0, 0, 0, 10.0},
			cataclysm = 	{10.0, 10.0, 0, 0, 10.0},
			cataclysm_2 = 	{10.0, 10.0, 0, 0, 10.0},
			cataclysm_3 = 	{10.0, 10.0, 0, 0, 10.0},
			versus_base = 	{10.0, 10.0, 0, 0, 10.0},
		},

		immune_breeds = {skaven_grey_seer = true, chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true, skaven_warpfire_thrower = true},
		damage_type = "warpfire_ground",

		aim_start_offset = -1.0, 
		start_distance = 4.0,
		minimum_length = 2,
		maximum_length = 15,

		
		fire_rate_at_start			= 25, 						
		fire_rate_at_end			= 35, 						
		max_fire_rate_at_percentage = 0.35,						
		
		light_weight_projectile_template_name = "stormfiend_boss_dual_intro",
		
		shoot_sfx 					= "Play_stormfiend_shooting_loop",
		stop_shoot_sfx 				= "Stop_stormfiend_shooting_loop",
	},
	dual_shoot_narrow = {
		action_weight = 2,
		considerations = UtilityConsiderations.stormfiend_boss_dual_shoot,
		
		weapon_setup = "ratling_gun",

		warpfire_switch_range = 8,
		ratling_gun_switch_range = math.huge,

		
		attack_animation = "attack_fire_dual_narrow",
		attack_time = 3.0,
		firing_time = 1.2,
		rotation_time = 1.0,

		
		damage = {10.0, 10.0, 0, 0, 10.0}, 
		difficulty_damage = {
			easy = 				{10.0, 10.0, 0, 0, 10.0},
			normal = 			{10.0, 10.0, 0, 0, 10.0},
			hard = 				{10.0, 10.0, 0, 0, 10.0},
			harder = 			{10.0, 10.0, 0, 0, 10.0},
			hardest = 			{10.0, 10.0, 0, 0, 10.0},
			cataclysm = 	{10.0, 10.0, 0, 0, 10.0},
			cataclysm_2 = 	{10.0, 10.0, 0, 0, 10.0},
			cataclysm_3 = 	{10.0, 10.0, 0, 0, 10.0},
			versus_base = 	{10.0, 10.0, 0, 0, 10.0},

		},

		immune_breeds = {skaven_grey_seer = true, chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true, skaven_warpfire_thrower = true},
		damage_type = "warpfire_ground",

		aim_start_offset = -1.0, 
		start_distance = 4.0,
		minimum_length = 2,
		maximum_length = 15,

		
		fire_rate_at_start			= 35, 						
		fire_rate_at_end			= 35, 						
		max_fire_rate_at_percentage = 0.35,						
		
		light_weight_projectile_template_name = "stormfiend_boss_narrow",
		
		shoot_sfx 					= "Play_stormfiend_shooting_loop",
		stop_shoot_sfx 				= "Stop_stormfiend_shooting_loop",
	},
	smash_door = {
		move_anim = "move_fwd",
		attack_anim = "attack_slam",
		damage = 25,
		damage_type = "cutting",
		unblockable = true,
		door_attack_distance = 2,
		ignore_staggers = {false, true, true, true, false, true, true, true} 
	},
	stagger = {
		stagger_animation_scale = 1.3,
		scale_animation_speeds = true,
		sync_with_linked_unit = false,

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
				fwd = {"stagger_weakspot"},
				bwd = {"stagger_weakspot"},
				left = {"stagger_weakspot"},
				right = {"stagger_weakspot"}
			},
			{  
				fwd = {},
				bwd = {},
				left = {},
				right = {}
			},
		},
	},
	target_rage = {
		rage_time = 3.8,
		sync_with_linked_unit = false,

		start_anims_name =
		{
			fwd = "intro_frenzy",
			bwd = "intro_frenzy",
			left = "intro_frenzy",
			right = "intro_frenzy",
		},
		start_anims_data =
		{
			change_target_fwd 	= { rad = nil, 			dir = nil },
			intro_frenzy 		= { rad = math.pi, 		dir = 1   },
		},
	},
	target_unreachable = {
		action_weight = 1,
		considerations = UtilityConsiderations.target_outside_navmesh,
		move_anim = "move_start_fwd",
	},
}

BreedActions.skaven_stormfiend_boss = table.create_copy(BreedActions.skaven_stormfiend_boss, action_data)