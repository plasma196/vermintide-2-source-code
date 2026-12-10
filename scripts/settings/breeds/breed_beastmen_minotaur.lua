local stagger_types = require "scripts/utils/stagger_types"

local default_bot_threat_difficulty_data = BotConstants and BotConstants.default.DEFAULT_BOT_THREAT_DIFFICULTY_DATA

local breed_data = {
	
	base_unit = "units/beings/enemies/beastmen_minotaur/chr_beastmen_minotaur",
	animation_sync_rpc = "rpc_sync_anim_state_5",
	unit_template = "ai_unit_beastmen_minotaur",
	animation_movement_template = "beastmen_minotaur",
	hit_effect_template = "HitEffectsChaosSpawn",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	boss = true,
	race = "beastmen",

	
	ai_toughness = 10,
	ai_strength = 10,

	
	behavior = "minotaur",
	boss_staggers = true,
	hit_reaction = "ai_default",
	death_reaction = "minotaur",
	proximity_system_check = true,

	is_always_spawnable = true,

	
	perception = "perception_rat_ogre",
	perception_continuous = "perception_continuous_rat_ogre",
	target_selection = "pick_rat_ogre_target_idle",
	target_selection_angry = "pick_rat_ogre_target_with_weights",
	distance_sq_can_detect_target = 45*45,
	distance_sq_idle_auto_detect_target = 7*7,
	use_aggro = true,
	detection_radius = 9999999,
	minion_detection_radius = 10,
	slot_template = "boss",
	infighting = InfightingSettings.boss,
	perception_weights = {
		aggro_decay_per_sec = 1,
		targeted_by_other_special = - 10,	
		target_stickyness_duration_a = 5,	
		target_stickyness_bonus_a = 50,		
		target_stickyness_duration_b = 20,	
		target_stickyness_bonus_b = 10,		
		
		max_distance = 50,					
		distance_weight = 100,				
				
		target_disabled_mul = 0.15,
		target_outside_navmesh_mul = 0.5,
		target_catapulted_mul = 1.5,		
		old_target_aggro_mul = 1,			
		target_disabled_aggro_mul = 0,		
		target_staggered_you_bonus = 100,   
	},

	
	patrol_passive_perception = "perception_rat_ogre",
	patrol_active_perception = "perception_rat_ogre",
	patrol_passive_target_selection = "patrol_passive_target_selection",
	patrol_active_target_selection = "pick_rat_ogre_target_with_weights",  
	patrol_detection_radius = 10,
	panic_close_detection_radius_sq = 3*3,

	passive_in_patrol = true,
	passive_in_patrol_start_anim = "move_fwd",

	
	walk_speed = 5,
	run_speed = 6,
	catch_up_speed = 12,
	
	patrol_walk_speed = 2.5,
	ignore_nav_propagation_box = true, 		
	disable_crowd_dispersion = true,
	use_navigation_path_splines = true, 			
	navigation_spline_distance_to_borders = 1.0, 	
	navigation_path_spline_config = {
		spline_distance_to_borders = 5,
		turn_sampling_angle = 25,
		channel_smoothing_anle = 20,
		min_distance_between_gates = 0.5,
		max_distance_between_gates = 5,
		max_distance_to_spline_position = 5,
		spline_recomputation_ratio = 0.5,
		navigation_channel_radius = 6,
	},

	
	radius = 2,
	aoe_height = 2.4,
	aoe_radius = 1,
	reach_distance = 3,
	player_locomotion_constrain_radius = 1.5,
	smart_targeting_width = 0.6,
	smart_targeting_height_multiplier = 1.5, 
	smart_targeting_outer_width = 1.4,
	override_mover_move_distance = 1.5,
	height = 3,

	
	has_inventory = true,
	default_inventory_template = "beastmen_minotaur_dual_axes",
	wield_inventory_on_spawn = true,
	
	max_health = BreedTweaks.max_health.rat_ogre, 
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	boost_curve_multiplier_override = 1.5,
	stagger_duration = { 0, 0, 0, 0, 0, 3, 0, 1 },
	boss_damage_reduction = true,
	hit_mass_count = 50,
	
	stagger_resistance = 100,
	stagger_threshold_light = 1,
	stagger_threshold_medium = 1,
	stagger_threshold_heavy = 1,
	stagger_threshold_explosion = 1,
	
	poison_resistance = 100,
	armor_category = 3,
	no_stagger_duration = false,

	
	is_bot_aid_threat = true,
	bot_opportunity_target_melee_range = 7,
	bot_opportunity_target_melee_range_while_ranged = 5,
	bots_should_flank = true,
	bot_hitbox_radius_approximation = 0.75,

	
	combat_music_state = "minotaur",
	trigger_dialogue_on_target_switch = true, 
	death_sound_event = "Play_enemy_minotaur_die_vce",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "large",
	},
	
	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 32,

	
	awards_positive_reinforcement_message = true,
	show_health_bar = true,

	
	debug_color = { 255, 20, 20, 20 },

	
	bone_lod_level = 0,

	
	smart_object_template = "rat_ogre",

	
	run_on_spawn = AiBreedSnippets.on_beastmen_minotaur_spawn,
	run_on_update = AiBreedSnippets.on_beastmen_minotaur_update,
	run_on_death = AiBreedSnippets.on_beastmen_minotaur_death,
	run_on_despawn = AiBreedSnippets.on_beastmen_minotaur_death,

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
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftupleg", "j_leftleg",  "j_leftfoot" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_rightupleg", "j_rightleg", "j_rightfoot" } },
		full = 		{ prio = 4, actors = { } },
		afro = 		{ prio = 5, actors = { "c_afro" } },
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
}

Breeds.beastmen_minotaur = table.create_copy(Breeds.beastmen_minotaur, breed_data)

local pushed_data = {
	push_width = 3.0,
	push_forward_offset = 1.0,
	ahead_dist = 1.0,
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

local AttackIntensityPerDifficulty = {
	melee_slam = {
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
	combo = {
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
	jump_slam = {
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
		easy = { charge = 10 },
		normal = { charge = 10 },
		hard = { charge = 10 },
		harder = { charge = 10 },
		hardest = { charge = 10 },
		cataclysm = { charge = 10 },
		cataclysm_2 = { charge = 10 },
		cataclysm_3 = { charge = 10 },
		versus_base = { charge = 10 },
	},
}

local action_data =
{
	follow = {
		action_weight = 1,
		considerations = UtilityConsiderations.follow,

		follow_target_function_name = "_follow_target_rat_ogre",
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
		init_blackboard = {
			chasing_timer = -10,
		}
	},
	smash_door = {
		name = "smash_door",
		move_anim = "move_fwd",
		attack_anim = "attack_right",
		damage = 15,
		damage_type = "cutting",
		hit_react_type = "heavy",
		unblockable = true,
		door_attack_distance = 2,
		ignore_staggers = { false, true, true, true, false, true } 
	},
	target_rage = {
		rage_time = 0.55,
		rage_anim = "change_target_fwd",
		rotation_speed = 5,
		change_target_fwd_close_dist = 15,
	},
	charge_attack = {
		attack_intensity_type = "charge",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 6,
		considerations = UtilityConsiderations.minotaur_charge,
		fallback_to_idle = true,
		
		
		charge_rotation_speed = 7,
		charge_speed_min = 9, 					
		charge_speed_max = 12,					
		charge_max_speed_at = 2, 				
		charge_at_max_speed_duration = 30,		

		animation_move_speed = 9,				
		ran_past_target_duration = 0.25, 		
		slow_down_speed = 3,					
		slow_down_start_time = 0.55,			

		cancel_slow_down_speed = 2,				
		target_extrapolation_length_scale = 70, 

		
		min_slowdown_angle = 20,
		max_slowdown_angle = 40,
		max_slowdown_percentage = 0.15, 		

		
		charging_distance_thresholds = {
			short 	= 4,
			medium 	= 6,
			far 	= 10,
		},

		
		tracking_durations = {
			short 	= 1,
			medium 	= 1.5,
			far 	= 4,
		},

		lunge = {
			rotation_speed = 6.5,				
			rotation_slow_down_speed = 2,		
			max_angle_to_allow = 65,

			lean_speed = 2.30,
			get_position_at_distance = 4,				
			get_position_duration = 2,				

			
			enter_thresholds = {
				short 	= 4,
				medium 	= 9,
				far 	= 15,
			},

			
			velocity_scaling = {
				short 	= 0.6,
				medium 	= 1.0,
				far 	= 1.3,
			},
			
			lean_variables = {
				min = 2,
				max = 3,
			},
		},

		


		
		
		start_animation = "charge_start",

		
		charging_animations = {
			short 	= "charge_loop",
			medium 	= "charge_loop",
			far 	= "charge_loop",
		},


		impact_animation = "charge_impact",				
		cancel_animation = "charge_cancel",				
		charge_blocked_animation = "charge_blocked",	

		
		wall_collision_check_range = 0.75,
		radius = 1.75,
		head_radius = 1.75,
		hit_ai_radius = 1.2,
		target_dodged_radius = 0.75, 
		dodge_past_push_speed = 9.0,
		player_push_speed = 9.5,
		player_push_speed_blocked = 10.0,
		catapult_on_push_other_targets = true,
		catapult_on_push_z = 4,
		catapult_player = true,
		catapult_force_z = 6,
		hit_during_impact_t = 0.5,
		shield_blocked_fatigue_type = "ogre_shove",
		blocked_velocity_scale = 2,
		unblockable_by_normal_blocks = true,
		
		dodge_past_sound_event = "Play_enemy_minotaur_charge_attack_miss",

		push_ai = {
			stagger_impact = {						
				stagger_types.explosion,
				stagger_types.explosion,
				stagger_types.none,
				stagger_types.none,
				stagger_types.explosion
			},			
			stagger_duration = {3,1.0,0,0,4},		
			stagger_distance = 1.5,					
		},

		
		damage = 20,
		difficulty_damage = {
			easy = 10,
			normal = 10,
			hard = 15,
			harder = 20,
			hardest = 30,
			cataclysm = 40,
			cataclysm_2 = 40,
			cataclysm_3 = 40,
			versus_base = 10,
		},

		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		hit_react_type = "heavy",

		ignore_ai_damage = true,
		ignore_ledge_death = true,
		ignore_staggers = {
			true,
			true,
			false,
			true,
			true,
			false,
		},
	},
	melee_slam = {
		attack_intensity_type = "melee_slam",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.melee_slam,
		cooldown = -1,

		attack_anim = {"attack_slam", "attack_slam_2", "attack_slam_3", "attack_slam_4"},
		attack_time = 40/30,
		blocked_damage = 5,
		blocked_difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack_blocked,
		damage = 10, 
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		hit_react_type = "heavy",
		forward_offset = 1.75,
		radius = 1.2,
		height = 2.5,
		player_push_speed = 8,
		player_push_speed_blocked = 4,
		unblockable = false,
		stagger_impact = {
			stagger_types.weak,
			stagger_types.medium,
			stagger_types.none,
			stagger_types.none,
			stagger_types.weak
		},
		stagger_distance = 7,
		dodge_mitigation_radius_squared = 1.5*1.5,

		bot_threats = {
			{
				start_time = 5/30, 
				duration = 10/30,
			},
		},

		hit_player_func = function( unit, blackboard, hit_unit, damage )
			if damage then
				
				blackboard.has_dealt_damage = true
			end
		end,
	},
	combo_attack = {
		attack_intensity_type = "combo",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_spawn_combo,

		attacks = {
			{
				attack_anim = {"attack_melee_combo"},
				hit_multiple_targets = true,
				player_push_speed_blocked = 7,
				player_push_speed = 7,
				anim_driven = true,
				attack_time = 2.5,
				ignores_dodging = true,

				damage_done_time = 70/30,
				triggers_anim_cb_damage_multiple_times = true,

				range = 2.5,
				height = 2.5,
				width = 1.5,
				offset_forward = 1.5,
				offset_up = 0,
				rotation_time = 2.0,
				rotation_speed = 5,

				push_units_in_the_way = pushed_data,
				push_close_units_during_attack = true,
				bot_threats = {
					{
						start_time = 0/30, 
						duration = 10/30,
						width = 3,
						range = 3.5
					},
					{
						start_time = 8/30, 
						duration = 10/30,
						width = 3,
						range = 3.5
					},
					{
						start_time = 16/30, 
						duration = 10/30,
						width = 3,
						range = 3.5
					},
					{
						start_time = 28/30, 
						duration = 10/30,
						width = 3,
						range = 3.5
					},
					{
						start_time = 49/30, 
						duration = 10/30,
						width = 3,
						range = 3.5
					},
				}
			},
		},
		damage = 15,	
		difficulty_damage = BreedTweaks.difficulty_damage.boss_combo_attack,
		fatigue_type = BreedTweaks.fatigue_types.boss_combo.light_combo,
		shield_blocked_fatigue_type ="chaos_spawn_combo",
		damage_type = "cutting",
		hit_react_type = "medium",
		allow_friendly_fire = true,
	},
	melee_shove = {
		attack_intensity_type = "shove",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		target_running_velocity_threshold = 2.0, 
		considerations = UtilityConsiderations.minotaur_melee_shove,

		attacks = {
			{
				attack_anim = {"attack_left", "attack_right"},
				attack_time = 55/30,
				anim_driven = false,
				rotation_time = 0.3,
				ignores_dodging = true,
				rotation_speed = 8,
				hit_multiple_targets = true,
				player_push_speed = 12,
				player_push_speed_z = 4,
				player_push_speed_blocked = 5,
				player_push_speed_blocked_z = 3,
				catapult_player = false,
				hit_only_players = false,
				ignore_targets_behind = true,
				freeze_intensity_decay_time = 15,
				
				damage_done_time = {
					attack_left = 17/30,
					attack_right = 17/30,
				},

				range = 2,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0.5,

				continious_overlap = {
					attack_left 	= { start_time = 18/30, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
					attack_right 	= { start_time = 18/30, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none,
						stagger_types.explosion
					},			
					stagger_duration = {4.5,1.0,0,0,4},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					attack_left = {
						{
							collision_type = "cylinder",
							radius = 4.5,
							height = 4.0,
							offset_forward = 0.5,
							offset_right = 0,
							offset_up = 0,

							start_time = 0/30, 
							duration = 17/30,
						},
					},
					attack_right = {
						{
							collision_type = "cylinder",
							radius = 4.5,
							height = 4.0,
							offset_forward = 0.5,
							offset_right = 0,
							offset_up = 0,

							start_time = 0/30, 
							duration = 17/30,
						},
					},
				},
			}
		},

		fatigue_type = "blocked_sv_sweep",
		damage_type = "cutting",
		hit_react_type = "heavy",
		damage = 20, 
		difficulty_damage = BreedTweaks.difficulty_damage.boss_combo_attack,
		ignore_ai_damage = true,
		allow_friendly_fire = true,
	},
	headbutt_attack = {
		attack_intensity_type = "shove",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		target_running_velocity_threshold = 2.0, 
		considerations = UtilityConsiderations.minotaur_melee_shove,

		attacks = {
			{
				attack_anim = {"attack_headbutt"},
				attack_time = 70/30,
				anim_driven = false,
				rotation_time = 0.5,
				ignores_dodging = false,
				rotation_speed = 8,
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
					attack_headbutt = 50/30,
				},

				range = 2,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0.5,

				continious_overlap = {
					attack_headbutt 	= { start_time = 20/30, base_node_name = "j_head_end",	 tip_node_name = "j_jaw"	},
				},
				push_ai = {
					stagger_impact = {						
						stagger_types.explosion,
						stagger_types.heavy,
						stagger_types.none,
						stagger_types.none,
						stagger_types.explosion
					},			
					stagger_duration = {4.5,1.0,0,0,4},		
					stagger_distance = 3,					
				},

				bot_threat_difficulty_data = default_bot_threat_difficulty_data,
				bot_threats = {
					attack_headbutt = {
						{
							collision_type = "cylinder",
							radius = 4.5,
							height = 4.0,
							offset_forward = 0.5,
							offset_right = 0,
							offset_up = 0,

							start_time = 14/30, 
							duration = 20/30,
						},
					},
				},
			}
		},

		fatigue_type = "ogre_shove",
		damage_type = "cutting",
		hit_react_type = "heavy",
		damage = 20, 
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		ignore_ai_damage = true,
		allow_friendly_fire = true,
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
	stagger = {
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
				right = {},
			},
		}
	},
	walking = {
		move_anim = "walk_fwd",
	}
}

action_data.anti_ladder_melee_slam = table.clone(action_data.melee_slam)
action_data.anti_ladder_melee_slam.considerations = UtilityConsiderations.anti_ladder_melee_slam

action_data.fling_skaven = table.clone(action_data.melee_shove)
action_data.fling_skaven.self_running_speed_threshold = 2.0

BreedActions.beastmen_minotaur = table.create_copy(BreedActions.beastmen_minotaur, action_data)