local stagger_types = require "scripts/utils/stagger_types"

local default_bot_threat_difficulty_data = BotConstants and BotConstants.default.DEFAULT_BOT_THREAT_DIFFICULTY_DATA

local breed_data = {
	
	base_unit = "units/beings/enemies/skaven_rat_ogre/chr_skaven_rat_ogre",
	animation_sync_rpc = "rpc_sync_anim_state_8",
	unit_template = "ai_unit_rat_ogre",
	hit_effect_template = "HitEffectsRatOgre",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	boss = true,
	race = "skaven",

	
	ai_toughness = 10,
	ai_strength = 10,

	
	behavior = "ogre",
	boss_staggers = true,
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	use_avoidance = false,
	jump_slam_gravity = 19,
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
		target_catapulted_mul = 0.5,		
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
	run_speed = 7,
	catch_up_speed = 12,
	
	patrol_walk_speed = 2.5,
	ignore_nav_propagation_box = true, 		
	use_big_boy_turning = true,
	big_boy_turning_dot = 0.4, 						
	
	
	radius = 2,
	aoe_height = 2.4,
	aoe_radius = 1,
	reach_distance = 3,
	player_locomotion_constrain_radius = 1.5,
	smart_targeting_width = 0.6,
	smart_targeting_height_multiplier = 1.5, 
	smart_targeting_outer_width = 1.4,
	override_mover_move_distance = 1.5,
	height = 2.5,

	
	has_inventory = true,
	default_inventory_template = "rat_ogre",

	
	max_health = BreedTweaks.max_health.rat_ogre, 
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	boost_curve_multiplier_override = 1.8,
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

	
	combat_music_state = "rat_ogre",
	trigger_dialogue_on_target_switch = true, 

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "medium",
	},
	
	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 32,

	
	awards_positive_reinforcement_message = true,
	show_health_bar = true,

	
	debug_color = { 255, 20, 20, 20 },

	
	bone_lod_level = 0,

	
	smart_object_template = "rat_ogre",

	
	run_on_spawn = AiBreedSnippets.on_rat_ogre_spawn,
	run_on_death = AiBreedSnippets.on_rat_ogre_death,
	run_on_despawn = AiBreedSnippets.on_rat_ogre_despawn,
	blackboard_init_data = { ladder_distance = math.huge, },

	blood_intensity = { mtr_skin = "blood_intensity", },
	blood_effect_name = "fx/impact_blood_ogre",
	blood_effect_nodes = {
		{ node = "fx_wound_001", triggered = false },
		{ node = "fx_wound_002", triggered = false },
		{ node = "fx_wound_003", triggered = false },
		{ node = "fx_wound_004", triggered = false },
		{ node = "fx_wound_005", triggered = false },
		{ node = "fx_wound_006", triggered = false },
		{ node = "fx_wound_007", triggered = false },
		{ node = "fx_wound_008", triggered = false },
		{ node = "fx_wound_009", triggered = false },
		{ node = "fx_wound_010", triggered = false },
		{ node = "fx_wound_011", triggered = false },
		{ node = "fx_wound_012", triggered = false },
		{ node = "fx_wound_013", triggered = false },
	},

	hitzone_multiplier_types = {
		head = "headshot",
	},

	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck1" }, push_actors = { "j_head", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_spine2", "c_spine", "c_spine1", "c_hips", "c_leftshoulder", "c_rightshoulder" }, push_actors = { "j_spine1","j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_leftarm", "j_leftforearm", "j_lefthand" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_rightarm", "j_rightforearm", "j_righthand" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftupleg", "j_leftleg",  "j_leftfoot" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_rightupleg", "j_rightleg", "j_rightfoot" } },
		tail = 		{ prio = 3, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = { "j_hips","j_tail1", "j_tail2", "j_tail3", "j_tail4" } },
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
		destructible_wall = 5,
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

		QuestSettings.check_rat_ogre_killed_mid_leap( blackboard, killer_unit )
		QuestSettings.check_rat_ogre_killed_without_dealing_damage( blackboard, killer_unit )
	end,
	before_stagger_enter_function = function(unit, blackboard, attacker_unit, is_push)
		Managers.state.achievement:trigger_event("rat_ogre_stagger", unit, blackboard, attacker_unit)
	end,

}

Breeds.skaven_rat_ogre = table.create_copy(Breeds.skaven_rat_ogre, breed_data)

local pushed_data = {
	push_width = 4.0,
	push_forward_offset = 1.0,
	ahead_dist = 2.0,
	push_stagger_impact = {						
		stagger_types.medium,
		stagger_types.medium,
		stagger_types.none,
		stagger_types.none
	},
	push_stagger_duration = {1.5,1.0,0,0},		
	push_stagger_distance = 1,					
	player_pushed_speed = 10,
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
		attack_anim = "attack_slam",
		damage = 15,
		damage_type = "cutting",
		hit_react_type = "heavy",
		unblockable = true,
		door_attack_distance = 2,
		ignore_staggers = { false, true, true, true, false, true } 
	},
	target_rage = {
		rage_time = 1.75,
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
		change_target_fwd_close_anims = { "roar", "roar_2" },
		change_target_fwd_close_dist = 15,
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
		blocked_difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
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
		considerations = UtilityConsiderations.rat_ogre_combo,

		attacks = {
			{
				attack_anim = {"attack_combo_fwd"},
				hit_multiple_targets = true,
				player_push_speed_blocked = 10,
				player_push_speed = 10,
				anim_driven = true,
				attack_time = 95/30,
				ignores_dodging = true,

				damage_done_time = 68/30,
				triggers_anim_cb_damage_multiple_times = true,

				range = 2.5,
				height = 2.5,
				width = 1.5,
				offset_forward = 1.0,
				offset_up = 0,
				rotation_time = 2.0,
				rotation_speed = 2.5,

				push_units_in_the_way = pushed_data,

				bot_threats = {
					{
						start_time = 10/30, 
						duration = 10/30,
						range = 3.5
					},
					{
						start_time = 35/30, 
						duration = 10/30,
						range = 3.5
					},
					{
						start_time = 25/30, 
						duration = 10/30,
						range = 3.5
					},
					{
						start_time = 58/30, 
						duration = 10/30,
						range = 3.5
					},
				},

				
				hit_player_func = function( unit, blackboard, hit_unit, action, attack, dealt_damage )
					if dealt_damage then
						blackboard.has_dealt_damage = true
					end
				end,
			}
		},
		damage = 15,	
		difficulty_damage = BreedTweaks.difficulty_damage.boss_combo_attack,
		fatigue_type = "chaos_spawn_combo",
		shield_blocked_fatigue_type = "chaos_spawn_combo",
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
		target_running_velocity_threshold = 2.0, 
		considerations = UtilityConsiderations.melee_shove,

		attacks = {
			{
				attack_anim = {"attack_shove_left", "attack_shove_right"},
				attack_time = 63/30,
				anim_driven = false,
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
					attack_shove_left = 28/30,
					attack_shove_right = 18/30,
				},

				range = 2,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0,

				continious_overlap = {
					attack_shove_left 	= { start_time = 18/30, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
					attack_shove_right 	= { start_time = 10/30, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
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
					attack_shove_left = {
						{
							collision_type = "cylinder",
							radius = 4.5,
							height = 4.0,
							offset_forward = 0,
							offset_right = 0,
							offset_up = 0,

							start_time = 10/30, 
							duration = 18/30,
						},
					},
					attack_shove_right = {
						{
							collision_type = "cylinder",
							radius = 4.5,
							height = 4.0,
							offset_forward = 0,
							offset_right = 0,
							offset_up = 0,

							start_time = 0/30, 
							duration = 18/30,
						},
					},
				},

				
				hit_player_func = function( unit, blackboard, hit_unit, action, attack, dealt_damage )
					if dealt_damage then
						blackboard.has_dealt_damage = true
					end
				end,
			}
		},
		running_attacks = {
			{
				attack_anim = {"attack_shove_left_run", "attack_shove_right_run"},
				attack_time = 53/30,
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
					attack_shove_left_run = 22/30,
					attack_shove_right_run = 24/30,
				},

				range = 2,
				height = 2,
				width = 0.4,
				offset_up = 0,
				offset_forward = 0,

				continious_overlap = {
					attack_shove_left_run 	= { start_time = 0.40, base_node_name = "j_leftforearm",	 tip_node_name = "j_lefthand"	},
					attack_shove_right_run 	= { start_time = 0.40, base_node_name = "j_rightforearm",	 tip_node_name = "j_righthand"	},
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


				
				hit_player_func = function( unit, blackboard, hit_unit, action, attack, dealt_damage )
					if dealt_damage then
						blackboard.has_dealt_damage = true
					end
				end,

				
			},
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
	jump_slam = {
		attack_intensity_type = "jump_slam",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.jump_slam,
		
		
		bot_threats = {
			{
				collision_type = "sphere",
				radius = 7,
				offset_forward = 0,
				start_time_before_landing = 40/30, 
				duration = 45/30, 
			},
		},
	},
	jump_slam_impact = {
		damage = 10,
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		
		damage_type = "blunt",
		hit_react_type = "heavy",
		max_damage_radius = 2.5,			
		stagger_radius = 7.5,		 		
		stagger_distance = 7,	 			
		stagger_impact = {
			stagger_types.weak,
			stagger_types.medium,
			stagger_types.none,
			stagger_types.none
		},
		fatigue_type = "blocked_jump_slam",
		catapult_players = true,
		catapult_within_radius = 7,			
		catapulted_player_speed = 7,		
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

BreedActions.skaven_rat_ogre = table.create_copy(BreedActions.skaven_rat_ogre, action_data)