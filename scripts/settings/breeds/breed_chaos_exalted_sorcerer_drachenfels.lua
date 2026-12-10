local stagger_types = require "scripts/utils/stagger_types"

local base_health = 850

local breed_data = {
	
	base_unit = "units/beings/enemies/chaos_sorcerer_boss_drachenfels/chr_chaos_sorcerer_boss_drachenfels",
	animation_sync_rpc = "rpc_sync_anim_state_7",
	unit_template = "ai_unit_chaos_exalted_sorcerer_drachenfels",
	hit_effect_template = "HitEffectsChaosExaltedSorcererDrachenfels",
	exchange_order = 2,
	far_off_despawn_immunity = true,
	boss = true,
	race = "chaos",

	
	ai_toughness = 10,
	ai_strength = 10,

	
	behavior = "chaos_exalted_sorcerer_drachenfels",
	initial_is_passive = false,
	aim_template = "chaos_marauder",
	look_at_range = 30,
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	death_sound_event = "Play_sorcerer_boss_dead",
	proximity_system_check = true,
	flingable = true,
	vortexable = false,
	max_vortex_units = 3,
	is_of_interest_func = "is_of_interest_boss_sorcerer",

	
	perception = "perception_rat_ogre",
	perception_continuous = "perception_continuous_rat_ogre",
	target_selection = "pick_rat_ogre_target_with_weights",
	
	detection_radius = math.huge,
	minion_detection_radius = 20,
	perception_weights = {
		aggro_decay_per_sec = 1,
		targeted_by_other_special = - 10,	
		target_stickyness_duration_a = 6,	
		target_stickyness_bonus_a = 50,		
		target_stickyness_duration_b = 12,	
		target_stickyness_bonus_b = 25,
		
		max_distance = 50,					
		distance_weight = 20,				
				
		target_disabled_mul = 0.15,
		target_outside_navmesh_mul = 0.7,
		target_catapulted_mul = 1,		
		old_target_aggro_mul = 0.5,			
		target_disabled_aggro_mul = 0.1,	
	},
	infighting = InfightingSettings.boss,

	
	walk_speed = 6.5,
	run_speed = 6.5,
	max_chain_stagger_time = 2, 

	
	size_variation_range = {1.4, 1.4},
	radius = 1.5,
	aoe_height = 3,
	aoe_radius = 1,
	player_locomotion_constrain_radius = 0.7,
	smart_targeting_width = 0.3,
	smart_targeting_height_multiplier = 2.2, 
	smart_targeting_outer_width = 0.7,
	height = 1,

	
	has_inventory = true,
	default_inventory_template = "chaos_exalted_sorcerer_drachenfels",
	wield_inventory_on_spawn = true,




                                                                                                                                                                                                                
	
	
	
	max_health = { 
		base_health * 1,
		base_health * 1,
		base_health * 1.5,
		base_health * 2,
		base_health * 3,
		base_health * 5,
		base_health * 6.5,
		base_health * 8,
	},
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	boost_curve_multiplier_override = 1.8,
	poison_resistance = 100,
	armor_category = 5,
	lord_damage_reduction = true,
	server_controlled_health_bar = true,
	armored_on_no_damage = true,
	disable_second_hit_ragdoll = true,
	hit_mass_count = 100,
	
	stagger_modifier_function = function(stagger_type, duration, length, hit_zone_name, blackboard, breed)

		if blackboard.stagger_count >= stagger_types.heavy then
			stagger_type = stagger_types.none
			blackboard.stagger_ignore_anim_cb = true
		else
			blackboard.stagger_ignore_anim_cb = false
		end

		return stagger_type, duration, length
	end,

	
	is_bot_aid_threat = true,
	bot_hitbox_radius_approximation = 0.8,

	
	combat_music_state = "no_boss",
	dialogue_source_name = "chaos_exalted_sorcerer_drachenfels",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire, StatusEffectNames.poisoned}),
		category = "medium",
	},
	

	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 8,

	
	awards_positive_reinforcement_message = true,
	show_health_bar = true,

	
	debug_color = { 255, 200, 200 , 0 },

	
	bone_lod_level = 1,

	
	run_on_spawn = AiBreedSnippets.on_chaos_exalted_sorcerer_drachenfels_spawn,
	run_on_game_update = AiBreedSnippets.on_chaos_exalted_sorcerer_drachenfels_update,
	run_on_death = AiBreedSnippets.on_chaos_exalted_sorcerer_drachenfels_death,
	run_on_despawn = AiBreedSnippets.on_chaos_exalted_sorcerer_drachenfels_despawn,

	
	smart_object_template = "special",

	hitzone_multiplier_types = {
		head = "headshot",
	},

	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_hips", "c_spine", "c_spine1", "c_leftshoulder", "c_rightshoulder" }, push_actors = { "j_spine1" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_spine1" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_spine1" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		full = 		{ prio = 4, actors = { } },
		afro = 		{ prio = 5, actors = { "h_afro" } },
	},

	allowed_layers = {
		ledges = 5,
		ledges_with_fence = 5,
		teleporters = 5,
		jumps = 5,
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 2,
		fire_grenade = 10,
		bot_ratling_gun_fire = 10,
		temporary_wall = 2,
		destructible_wall = 0,
	},

	
	difficulty_kill_achievements = {"kill_chaos_exalted_sorcerer_difficulty_rank", "kill_chaos_exalted_sorcerer_scorpion_hardest"},

	
	custom_death_enter_function = function ( unit, killer_unit, damage_type, death_hit_zone, t, damage_source )
		
		if not Unit.alive(killer_unit) then
			return 
		end
		
		QuestSettings.check_killed_lord_as_last_player_standing( killer_unit )
	end,
}

local AttackIntensityPerDifficulty = {
	sweep = {
		easy = { sweep = 3.0, normal = 1.5 },
		normal = { sweep = 3.0, normal = 1.5 },
		hard = { sweep = 3.0, normal = 1.5 },
		harder = { sweep = 3.0, normal = 1.5 },
		hardest = { sweep = 3.0, normal = 1.5 },
		cataclysm = { sweep = 3.0, normal = 1.5 },
		cataclysm_2 = { sweep = 3.0, normal = 1.5 },
		cataclysm_3 = { sweep = 3.0, normal = 1.5 },
	},
	cleave = {
		easy = { cleave = 3.0, normal = 1.5 },
		normal = { cleave = 3.0, normal = 1.5 },
		hard = { cleave = 3.0, normal = 1.5 },
		harder = { cleave = 3.0, normal = 1.5 },
		hardest = { cleave = 3.0, normal = 1.5 },
		cataclysm = { cleave = 3.0, normal = 1.5 },
		cataclysm_2 = { cleave = 3.0, normal = 1.5 },
		cataclysm_3 = { cleave = 3.0, normal = 1.5 },
	},
	push = {
		easy = { push = 1.5 },
		normal = { push = 1.5 },
		hard = { push = 1.5 },
		harder = { push = 1.5 },
		hardest = { push = 1.5 },
		cataclysm = { push = 1.5 },
		cataclysm_2 = { push = 1.5 },
		cataclysm_3 = { push = 1.5 },
	},
	running = {
		easy = { running = 3.5 },
		normal = { running = 3.5 },
		hard = { running = 3.5 },
		harder = { running = 3.5 },
		hardest = { running = 3.5 },
		cataclysm = { running = 3.5 },
		cataclysm_2 = { running = 3.5 },
		cataclysm_3 = { running = 3.5 },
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
	},
}

local pushed_data = {
	push_width = 3.0,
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

local pushed_data_continuous = {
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
	player_pushed_speed = 10,
}

Breeds.chaos_exalted_sorcerer_drachenfels = table.create_copy(Breeds.chaos_exalted_sorcerer_drachenfels, breed_data)

local MISSILE_RADIUS = 2

local num_flower_waves = 12
local angle_between_flower_waves = (2 * math.pi ) / ((num_flower_waves+1)*0.5)

local action_data =
{
	skulking = {
		close_distance = 7,								
		preferred_distance = 10,
		move_animation = "move_fwd",
		search_func_name = "update_portal_search",
		sorcerer_type = "exalted",
		part_hp_lost_to_teleport = 0.01,
		far_away_from_target_sq = 20*20,
		teleport_cooldown = {7,10},

		
		teleport_closer_range = 5,
		min_wave_distance = 13.0,
		max_wave_distance = 25.0,

		
		third_wave_min_distance = 1,
		third_wave_max_distance = 7,

		vanish_countdown = 7.5, 
		vanish_timer = 8.0, 

		
		missile_spawn_offset = { 0.1281, 1.1719, 1.3749 },

		
		max_cast_vortex_distance = 75,
		min_cast_vortex_distance = 0,
		min_player_vortex_distance = 0, 
		max_player_vortex_distance = 15, 

		vortex_check_timer = 2,
		vortex_spawn_timer = 3,

		available_spells = { "plague_wave" },

		after_casting_delay = {
			easy = 4,
			normal = 3,
			hard = 1.5,
			harder = 0.5,
			hardest = 0,
			cataclysm = 1.5,
			cataclysm_2 = 0.5,
			cataclysm_3 = 0,
		},
	},

 
 
 
 
 

	charge_attack = {
		num_charges = 5,
		attack_intensity_type = "charge",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 8,
		disable_path_splines_on_exit = true,
		catapult_player = true,
		catapult_force_z = 5,
		fallback_to_idle = true,
		
		
		charge_rotation_speed = 5,
		charge_speed_min = 25, 					
		charge_speed_max = 25,					
		charge_max_speed_at = 3, 				
		charge_at_max_speed_duration = 3,		

		animation_move_speed = 10,				
		slow_down_speed = 2.0,					
		cancel_slow_down_speed = 3,				
		hit_target_slow_down_speed = 3,			

		sound_event = "Play_sorcerer_boss_fly_charge",

		target_extrapolation_length_scale = 50, 

		charge_notification_sound_event = "Play_boss_aggro_enter", 
		
		min_slowdown_angle = 20,
		max_slowdown_angle = 40,
		max_slowdown_percentage = 0.25, 		

		
		charging_distance_thresholds = {
			short 	= 0,
			medium 	= 0,
			far 	= 0,
		},

		
		tracking_durations = {
			short 	= 1,
			medium 	= 1.5,
			far 	= 4,
		},

		lunge = {
			rotation_speed = 6.5,				
			rotation_slow_down_speed = 4,		
			max_angle_to_allow = 60,

			
			enter_thresholds = {
				short 	= 3,
				medium 	= 3,
				far 	= 3,
			},

			
			velocity_scaling = {
				short 	= 1,
				medium 	= 1,
				far 	= 1,
			},

			
			animations = {
				short 	= "attack_float_special",
				medium 	= "attack_float_special",
				far 	= "attack_float_special",
			},
		},

		
		
		start_animation = "float_start_fwd",

		
		charging_animations = {
			short 	= "float_fwd_special",
			medium 	= "float_fwd_special",
			far 	= "float_fwd_special",
		},

		impact_animation = "attack_float_special",				
		cancel_animation = "attack_float_special",				
		charge_blocked_animation = "attack_float_special",	
		align_to_target_animation = "turn_bwd",
		start_align_t = 5/30,							
		end_align_t = 17/30,							

		
		wall_collision_check_range = 0.75,
		radius = 1.25,
		hit_radius = 3,
		hit_ai_radius = 3,
		target_dodged_radius = 2, 
		dodge_past_push_speed = 8,
		player_push_speed = 9.5,
		player_push_speed_blocked = 10.0,
		dodge_past_sound_event = "Play_enemy_bestigor_charge_attack_miss",
		shield_blocked_fatigue_type = "blocked_sv_cleave",
		blocked_velocity_scale = 1.5,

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

		
		damage = 300,
		difficulty_damage = {
			easy = 75,
			normal = 75,
			hard = 105,
			harder = 150,
			hardest = 300,
			cataclysm = 300,
			cataclysm_2 = 300,
			cataclysm_3 = 300,
		},

		fatigue_type = "blocked_charge",
		damage_type = "cutting",
		hit_react_type = "heavy",

		ignore_ledge_death = false,
		
		ignore_staggers = {
			true,
			false,
			false,
			false,
			true,
			false,
		},
	},
	follow = {
		action_weight = 1,
		considerations = UtilityConsiderations.follow,

		follow_target_function_name = "_follow_target_rat_ogre",
		move_anim = "float_start_fwd",
		idle_anim = "float_idle",
		start_anims_name = {
			fwd = "float_start_fwd",
			bwd = "float_start_bwd",
			left = "float_start_left",
			right = "float_start_right",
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
	quick_teleport = {
		teleport_pos_func = function(unit, blackboard)
			local player_positions = Managers.state.side:get_side_from_name("heroes").PLAYER_POSITIONS
			local total_pos = Vector3.zero()

			local level_analysis = Managers.state.conflict.level_analysis
			local node_units = level_analysis.generic_ai_node_units[ "sorcerer_boss_drachenfels_center" ]
			local center_unit = node_units[1]
			local teleport_pos = Unit.local_position( center_unit, 0 )
			
			for _, player_pos in ipairs(player_positions) do
				if player_pos then
					total_pos = total_pos + player_pos
				end
			end
			local avarage_pos = total_pos / #player_positions
			local nav_world = blackboard.nav_world
			local arena_radius = 12
			local wanted_teleport_position = ConflictUtils.get_furthest_pos_from_pos_on_circle(nav_world, teleport_pos, arena_radius, 1, 15, avarage_pos )

			return wanted_teleport_position
		end,
		face_player_when_teleporting = true,
		action_weight = 10,
		considerations = {},
		ignore_staggers = {true, true, true, true, true, true},

		teleport_start_anim = "teleport_start",
		teleport_end_anim = "teleport_end",
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",

		force_teleport = true
	},
	teleport_behind_player = {
		teleport_pos_func = function(unit, blackboard)
			local nav_world = blackboard.nav_world
			local position = POSITION_LOOKUP[unit]
			local target_position = POSITION_LOOKUP[blackboard.target_unit]
			local direction = Vector3.normalize(target_position - position)

			target_position = target_position + (3 * direction)

			local success, altitude = GwNavQueries.triangle_from_position( nav_world, target_position, 2, 2 )

			if success then
				target_position.z = altitude
				return target_position
			end
		end,

		action_weight = 10,
		considerations = {},
		ignore_staggers = {true, true, true, true, true, true},

		teleport_start_anim = nil, 
		teleport_end_anim = nil ,
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",

		force_teleport = true
	},
	retaliation_aoe = {
		action_weight = 4,
		attack_anim = "attack_staff_floor",
		considerations = UtilityConsiderations.chaos_exalted_sorcerer_drachenfels_defensive_aoe,

		

		damage = 0,
		difficulty_damage = {
			easy = 0,
			normal = 0,
			hard = 0,
			harder = 0,
			hardest = 0,
			cataclysm = 0,
			cataclysm_2 = 0,
			cataclysm_3 = 0,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		collision_type = "cylinder",
		radius = 6,
		height = 3,
		offset_right = 0,
		offset_forward = -4,
		offset_up = -0.5,
		
		rotation_time = 0,
		ignore_staggers = {true, true, true, true, true, true, true, true},

		player_push_speed = 10,
		player_push_speed_blocked = 5,
		shove_speed = 5,
		shove_z_speed = 3,
		ignore_abort_on_blocked_attack = true,
	},
	death_explosion = {
		action_weight = 1,

		effect_name = "fx/drachenfels_shockwave",

		damage = 0,
		difficulty_damage = {
			easy = 0,
			normal = 0,
			hard = 0,
			harder = 0,
			hardest = 0,
			cataclysm = 0,
			cataclysm_2 = 0,
			cataclysm_3 = 0,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		collision_type = "cylinder",
		radius = 10,
		height = 3,
		offset_right = 0,
		offset_forward = -4,
		offset_up = -0.5,
		
		rotation_time = 0,
		ignore_staggers = {true, true, true, true, true, true, true, true},

		player_push_speed = 10,
		player_push_speed_blocked = 7,
		shove_speed = 5,
		shove_z_speed = 3,
		ignore_abort_on_blocked_attack = true,
	},
	spawn_boss_rings_1 = {
		init_func_name = "init_boss_rings",
		spawn_func_name = "spawn_boss_rings",
		update_func_name = "update_boss_rings",
		cleanup_func_name = "clean_up_boss_rings",

		damage_sound_event = "Play_sorcerer_boss_special_ability_burn",
		start_ability_sound_event = "Play_sorcerer_boss_special_ability_start",
		end_ability_sound_event = "Play_sorcerer_boss_special_windup_end",
		ring_info = {
			{ min_radius = 0, max_radius = 4, premonition_effect_name_short = "fx/drachenfels_boss_indicator_disc_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_disc_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_disc_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_disc_part_2" },
			{ min_radius = 4, max_radius = 8, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_small_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_small_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_small_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_small_part_2" },
			{ min_radius = 8, max_radius = 12, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_medium_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_medium_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_medium_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_medium_part_2" },
			{ min_radius = 12, max_radius = 15, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_large_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_large_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_large_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_large_part_2" },
		},
		damage_profile_name = "frag_grenade",
		power_level = { easy = 50, normal = 50, hard = 75, harder = 100, hardest = 150, cataclysm = 400, cataclysm_2 = 400, cataclysm_3 = 400, },
		ring_sequence = {
			{ delay = 3, position = 1, premination = "long", catapult_strength = 5, catapult_direction = "out" }, 
			{ delay = 0, position = 3, premination = "long", catapult_strength = 1, catapult_direction = "out" },
			{ delay = 0, position = 4, premination = "long", catapult_strength = 5, catapult_direction = "in" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0, position = 2, premination = "long", catapult_strength = 5, catapult_direction = "out" },
			{ delay = 0, position = 4, premination = "long", catapult_strength = 1, catapult_direction = "in" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0, position = 2, premination = "long", catapult_strength = 6, catapult_direction = "out" },
			{ delay = 0, position = 3, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "in" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "in" },
			{ delay = 0, position = 3, premination = "long", catapult_strength = 5, catapult_direction = "in" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "in" },
			{ delay = 0, position = 3, premination = "long", catapult_strength = 5, catapult_direction = "in" },
			{ delay = 0, position = 2, premination = "long", catapult_strength = 3, catapult_direction = "in" },
		},

		attack_anim = "attack_cast_spell_loop",

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_boss_rings_2 = {
		init_func_name = "init_boss_rings",
		spawn_func_name = "spawn_boss_rings",
		update_func_name = "update_boss_rings",
		cleanup_func_name = "clean_up_boss_rings",

		damage_sound_event = "Play_sorcerer_boss_special_ability_burn",
		start_ability_sound_event = "Play_sorcerer_boss_special_ability_start",
		end_ability_sound_event = "Play_sorcerer_boss_special_windup_end",
		ring_info = {
			{ min_radius = 0, max_radius = 4, premonition_effect_name_short = "fx/drachenfels_boss_indicator_disc_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_disc_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_disc_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_disc_part_2" },
			{ min_radius = 4, max_radius = 8, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_small_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_small_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_small_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_small_part_2" },
			{ min_radius = 8, max_radius = 12, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_medium_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_medium_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_medium_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_medium_part_2" },
			{ min_radius = 12, max_radius = 15, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_large_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_large_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_large_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_large_part_2" },
		},
		damage_profile_name = "frag_grenade",
		power_level = { easy = 50, normal = 50, hard = 75, harder = 100, hardest = 150, cataclysm = 400, cataclysm_2 = 400, cataclysm_3 = 400, },
		ring_sequence = {

			{ delay = 3, position = 1, premination = "long", catapult_strength = 6, catapult_direction = "out" },
			{ delay = 0, position = 3, premination = "long", catapult_strength = 6, catapult_direction = "in" },
			{ delay = 2, position = 2, premination = "long", catapult_strength = 6, catapult_direction = "out" },
			{ delay = 0, position = 4, premination = "long", catapult_strength = 6, catapult_direction = "in" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 6, catapult_direction = "out" },
			{ delay = 0, position = 3, premination = "long", catapult_strength = 6, catapult_direction = "in" },
			{ delay = 2, position = 2, premination = "long", catapult_strength = 6, catapult_direction = "out" },
			{ delay = 0, position = 4, premination = "long", catapult_strength = 6, catapult_direction = "in" },
		},

		attack_anim = "attack_cast_spell_loop",

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_boss_rings_3 = {
		init_func_name = "init_boss_rings",
		spawn_func_name = "spawn_boss_rings",
		update_func_name = "update_boss_rings",
		cleanup_func_name = "clean_up_boss_rings",

		damage_sound_event = "Play_sorcerer_boss_special_ability_burn",
		start_ability_sound_event = "Play_sorcerer_boss_special_ability_start",
		end_ability_sound_event = "Play_sorcerer_boss_special_windup_end",
		ring_info = {
			{ min_radius = 0, max_radius = 4, premonition_effect_name_short = "fx/drachenfels_boss_indicator_disc_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_disc_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_disc_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_disc_part_2" },
			{ min_radius = 4, max_radius = 8, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_small_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_small_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_small_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_small_part_2" },
			{ min_radius = 8, max_radius = 12, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_medium_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_medium_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_medium_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_medium_part_2" },
			{ min_radius = 12, max_radius = 15, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_large_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_large_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_large_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_large_part_2" },
		},
		damage_profile_name = "frag_grenade",
		power_level = { easy = 50, normal = 50, hard = 75, harder = 100, hardest = 150, cataclysm = 400, cataclysm_2 = 400, cataclysm_3 = 400, },
		ring_sequence = {
			{ delay = 3, position = 1, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 5, catapult_direction = "out" },
			{ delay = 0.0, position = 2, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 2, premination = "long", catapult_strength = 5, catapult_direction = "out" },
			{ delay = 0.0, position = 3, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 3, catapult_direction = "in" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 5, catapult_direction = "in" },
			{ delay = 0.0, position = 3, premination = "long", catapult_strength = 3, catapult_direction = "in" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "in" },
			{ delay = 0.0, position = 3, premination = "long", catapult_strength = 5, catapult_direction = "in" },
			{ delay = 0.0, position = 2, premination = "long", catapult_strength = 3, catapult_direction = "in" },
		},

		attack_anim = "attack_cast_spell_loop",

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_boss_rings_4 = {
		init_func_name = "init_boss_rings",
		spawn_func_name = "spawn_boss_rings",
		update_func_name = "update_boss_rings",
		cleanup_func_name = "clean_up_boss_rings",

		damage_sound_event = "Play_sorcerer_boss_special_ability_burn",
		start_ability_sound_event = "Play_sorcerer_boss_special_ability_start",
		end_ability_sound_event = "Play_sorcerer_boss_special_windup_end",
		ring_info = {
			{ min_radius = 0, max_radius = 4, premonition_effect_name_short = "fx/drachenfels_boss_indicator_disc_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_disc_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_disc_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_disc_part_2" },
			{ min_radius = 4, max_radius = 8, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_small_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_small_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_small_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_small_part_2" },
			{ min_radius = 8, max_radius = 12, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_medium_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_medium_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_medium_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_medium_part_2" },
			{ min_radius = 12, max_radius = 15, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_large_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_large_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_large_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_large_part_2" },
		},
		damage_profile_name = "frag_grenade",
		power_level = { easy = 50, normal = 50, hard = 75, harder = 100, hardest = 150, cataclysm = 400, cataclysm_2 = 400, cataclysm_3 = 400, },
		ring_sequence = {
			{ delay = 3, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 3, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 2, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 3, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 2, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 2, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 2, premination = "long", catapult_strength = 7, catapult_direction = "out" },
			{ delay = 0.0, position = 3, premination = "long", catapult_strength = 7, catapult_direction = "out" },
		},

		attack_anim = "attack_cast_spell_loop",

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_boss_rings_5 = {
		init_func_name = "init_boss_rings",
		spawn_func_name = "spawn_boss_rings",
		update_func_name = "update_boss_rings",
		cleanup_func_name = "clean_up_boss_rings",

		damage_sound_event = "Play_sorcerer_boss_special_ability_burn",
		start_ability_sound_event = "Play_sorcerer_boss_special_ability_start",
		end_ability_sound_event = "Play_sorcerer_boss_special_windup_end",
		ring_info = {
			{ min_radius = 0, max_radius = 4, premonition_effect_name_short = "fx/drachenfels_boss_indicator_disc_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_disc_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_disc_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_disc_part_2" },
			{ min_radius = 4, max_radius = 8, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_small_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_small_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_small_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_small_part_2" },
			{ min_radius = 8, max_radius = 12, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_medium_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_medium_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_medium_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_medium_part_2" },
			{ min_radius = 12, max_radius = 15, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_large_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_large_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_large_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_large_part_2" },
		},
		damage_profile_name = "frag_grenade",
		power_level = { easy = 50, normal = 50, hard = 75, harder = 100, hardest = 150, cataclysm = 400, cataclysm_2 = 400, cataclysm_3 = 400, },
		ring_sequence = {
			{ delay = 3, position = 1, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 0, position = 2, premination = "long", catapult_strength = 3, catapult_direction = "in" },
			{ delay = 2, position = 3, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 0, position = 4, premination = "long", catapult_strength = 3, catapult_direction = "in" },
			{ delay = 2, position = 1, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 0, position = 2, premination = "long", catapult_strength = 3, catapult_direction = "in" },
			{ delay = 2, position = 3, premination = "long", catapult_strength = 3, catapult_direction = "out" },
			{ delay = 0, position = 4, premination = "long", catapult_strength = 3, catapult_direction = "in" },
		},

		attack_anim = "attack_cast_spell_loop",

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_boss_rings_outer = {
		init_func_name = "init_boss_rings",
		spawn_func_name = "spawn_boss_rings",
		update_func_name = "update_boss_rings",
		cleanup_func_name = "clean_up_boss_rings",

		damage_sound_event = "Play_sorcerer_boss_special_ability_burn",
		start_ability_sound_event = "Play_sorcerer_boss_special_ability_start",
		end_ability_sound_event = "Play_sorcerer_boss_special_windup_end",
		ring_info = {
			{ min_radius = 0, max_radius = 4, premonition_effect_name_short = "fx/drachenfels_boss_indicator_disc_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_disc_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_disc_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_disc_part_2" },
			{ min_radius = 4, max_radius = 8, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_small_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_small_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_small_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_small_part_2" },
			{ min_radius = 8, max_radius = 12, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_medium_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_medium_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_medium_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_medium_part_2" },
			{ min_radius = 12, max_radius = 15, premonition_effect_name_short = "fx/drachenfels_boss_indicator_donut_large_part_1", premonition_effect_name_medium = "fx/drachenfels_boss_indicator_donut_large_part_1",
			premonition_effect_name_long = "fx/drachenfels_boss_indicator_donut_large_part_1", damage_effect_name = "fx/drachenfels_boss_indicator_donut_large_part_2" },
		},
		damage_profile_name = "frag_grenade",
		power_level = { easy = 50, normal = 50, hard = 75, harder = 100, hardest = 150, cataclysm = 400, cataclysm_2 = 400, cataclysm_3 = 400, },
		ring_sequence = {
			{ delay = 0, position = 4, premination = "long", catapult_strength = 7, catapult_direction = "in" },
			{ delay = 0, position = 3, premination = "long", catapult_strength = 7, catapult_direction = "in" },
		},

		ignore_staggers = {true, true, true, true, true, true},
	},
	swing_floating = {
		action_weight = 1,
		considerations = UtilityConsiderations.drachenfels_swing_floating_attack,
		attack_intensity_type = "sweep",
		target_running_velocity_threshold = 2.0,
		ignores_dodging = true,

		attacks = {
			{
				attack_anim = {"attack_float_01","attack_float_02"},
				difficulty_attack_intensity = AttackIntensityPerDifficulty,
				moving_attack = true,
				anim_driven = false,
				hit_multiple_targets = true,
				ignores_dodging = true,

				player_push_speed = 9,
				player_push_speed_blocked = 8,
				player_push_speed_z = 4,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				
				attack_time = 68/30,

				range = 5.0,
				height = 2,
				width = 2,
				offset_forward = 0,
				offset_up = 0,
				rotation_time = 2,
				
				reset_attack_animations = {"attack_float_01","attack_float_02"},
				reset_attack_animation_speed = 1.2,
				blocked_anim = "attack_float_01","attack_float_02",
				attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_sorcerer_drachenfels,
			}
		},
		running_attacks = {
			{
				anim_driven = true,
				attack_anim = {"attack_float_01_fwd","attack_float_02_fwd"},
				difficulty_attack_intensity = AttackIntensityPerDifficulty,
				moving_attack = true,
				hit_multiple_targets = true,

				player_push_speed = 9,
				player_push_speed_blocked = 8,
				player_push_speed_z = 4,
				player_push_speed_blocked_z = 4,
				catapult_player = true,
				ignores_dodging = true,

				attack_time = 68/30,
				
				range = 5.0,
				height = 2,
				width = 1.5,
				offset_forward = 0,
				offset_up = 0,
				rotation_time = 2,
	
				reset_attack_animations = {"attack_float_01_fwd","attack_float_02_fwd"},
				reset_attack_animation_speed = 1.2,
				blocked_anim = "attack_float_01_fwd","attack_float_02_fwd",
				attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_sorcerer_drachenfels,
			}
		},

		hit_react_type = "medium",
		fatigue_type = "blocked_sv_cleave",
		damage_type = "cutting",
		damage = 15,
		difficulty_damage = {
			easy = 5,
			normal = 10,
			hard = 15,
			harder = 25,
			hardest = 40,
			cataclysm = 50,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
		},
		hit_react_type = "medium",
		fatigue_type = "blocked_sv_cleave",
		damage_type = "cutting",
		
		range = 5.0,
		height = 2,
		width = 1.5,
		offset_forward = 0.5,
		offset_up = 0,
		rotation_time = 2,
		
		ignore_staggers = {
			false,	
			false,	
			false,	
			true,	
			true,	
			false,	
		},

		allow_friendly_fire = true,
	},
	combo_attack = {
		attack_intensity_type = "combo",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.drachenfels_floating_combo,

		attacks = {
			{
				attack_anim = {"attack_float_combo_01"},
				hit_multiple_targets = true,
				player_push_speed_blocked = 8,
				player_push_speed = 8,
				anim_driven = true,
				attack_time = 85/30,
				ignores_dodging = true,

				damage_done_time = 57/30,

				range = 2.5,
				height = 2.5,
				width = 1.5,
				offset_forward = 1.0,
				offset_up = 0,
				rotation_time = 2.0,
				rotation_speed = 6,

				push_units_in_the_way = pushed_data,
				push_units_in_the_way_continuous = pushed_data_continuous,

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
	overhead_floating = {
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.drachenfels_overhead_floating_attack,
		target_running_velocity_threshold = 2.0,
		
		attacks = {
			{
				anim_driven = false,
				attack_anim = {"attack_float_06", "attack_float_03"},
				difficulty_attack_intensity = AttackIntensityPerDifficulty,
				moving_attack = true,
				hit_multiple_targets = true,
				ignores_dodging = true,
				
				attack_time = 58/30,
				
				reset_attack_animations = {"attack_float_06", "attack_float_03"},
				reset_attack_animation_speed = 1.2,
				blocked_anim = "attack_float_06", "attack_float_03",

				no_block_stagger = true,
				
				range = 3.5,
				height = 2,
				width = 0.4,
				offset_forward = 0.6,
				offset_up = 0,
				bot_threat_duration = 1.0,
				bot_threat_start_time = 1.25,
				bot_threat_start_time_step = 1.45,
					
				dodge_rotation_time = 2.5,
				dodge_window_start = 0.75,
				
				rotation_time = 1.5,
				
				attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
			}
		},
		running_attacks = {
			{
				anim_driven = true,
				attack_anim = {"attack_float_03_fwd","attack_float_06_fwd"},
				difficulty_attack_intensity = AttackIntensityPerDifficulty,
				moving_attack = true,
				hit_multiple_targets = true,
				ignores_dodging = true,

				attack_time = 58/30,

				reset_attack_animations = {"attack_float_03_fwd","attack_float_06_fwd"},
				reset_attack_animation_speed = 1.2,
				blocked_anim = "attack_float_03_fwd","attack_float_06_fwd",
				
				range = 3.5,
				height = 2,
				width = 0.4,
				offset_forward = 0.6,
				offset_up = 0,
				bot_threat_duration = 1.0,
				bot_threat_start_time = 1.25,
				bot_threat_start_time_step = 1.45,

				dodge_rotation_time = 2.5,
				dodge_window_start = 0.75,

				rotation_time = 1.5,
	
				attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_sorcerer_drachenfels,
			}
		},

		blocked_damage = 5,
		blocked_difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack_blocked,
		damage = 10, 
		difficulty_damage = BreedTweaks.difficulty_damage.boss_slam_attack,
		hit_react_type = "heavy",
		fatigue_type = "chaos_cleave",
		damage_type = "cutting",

		ignore_staggers = {
			false,	
			false,	
			false,	
			true,	
			true,	
			false,	
		},
	},
	charge_swing = {
		action_weight = 1,
		considerations = {},
		attack_intensity_type = "sweep",
		push = true,
		attack_anim = {"attack_float_01","attack_float_02"},
		difficulty_attack_intensity = AttackIntensityPerDifficulty,

		damage = 15,
		difficulty_damage = {
			easy = 5,
			normal = 10,
			hard = 15,
			harder = 25,
			hardest = 40,
			cataclysm = 50,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
		},
		hit_react_type = "medium",
		fatigue_type = "blocked_sv_cleave",
		damage_type = "cutting",
		
		range = 5.0,
		height = 2,
		width = 3,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 0.8,
		
		ignore_staggers = {
			false,	
			false,	
			false,	
			true,	
			true,	
			false,	
		},
		reset_attack_animations = {"attack_float_01","attack_float_02"},
		reset_attack_animation_speed = 1.2,
		blocked_anim = "attack_float_01","attack_float_02",
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_sorcerer_drachenfels,
	},
	overhead_downed = {
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.drachenfels_overhead_downed_attack,
		
		no_block_stagger = true,
		attack_anim = {"attack_close_01"},

		damage = 30,	
		difficulty_damage = BreedTweaks.difficulty_damage.elite_attack_heavy,
		hit_react_type = "heavy",
		fatigue_type = "chaos_cleave",
		damage_type = "cutting",
		
		range = 3.0,
		height = 2,
		width = 0.4,
		offset_forward = 0.6,
		offset_up = 0,
		bot_threat_duration = 1.0,
		bot_threat_start_time = 1.25,
		bot_threat_start_time_step = 1.45,
			
		dodge_rotation_time = 2.5,
		dodge_window_start = 0.75,
		
		rotation_time = 1.5,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			true,
		},
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
	},
	cleave_downed = {
		attack_intensity_type = "sweep",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.drachenfels_cleave_downed_attack,
		
		no_block_stagger = true,
		attack_anim = {"attack_close_02"},

		damage = 30,	
		difficulty_damage = BreedTweaks.difficulty_damage.elite_attack,
		hit_react_type = "heavy",
		fatigue_type = "chaos_cleave",
		damage_type = "cutting",
		
		range = 3,
		height = 2,
		width = 3,
		offset_forward = 0.6,
		offset_up = 0,
		bot_threat_duration = 1.0,
		bot_threat_start_time = 1.25,
		bot_threat_start_time_step = 1.45,
			
		dodge_rotation_time = 2.5,
		dodge_window_start = 0.75,
		
		rotation_time = 1.5,
		ignore_staggers = {
			true,
			true,
			false,
			true,
			true,
			false,
		},
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
	},
	punch_downed = {
		attack_intensity_type = "push",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.drachenfels_punch_downed_attack,
		
		no_block_stagger = true,
		attack_anim = {"attack_close_03"},

		damage = 30,	
		difficulty_damage = BreedTweaks.difficulty_damage.elite_attack,
		hit_react_type = "heavy",
		fatigue_type = "chaos_cleave",
		damage_type = "cutting",
		
		range = 2,
		height = 2,
		width = 1.5,
		offset_forward = 0.6,
		offset_up = 0,
		bot_threat_duration = 1.0,
		bot_threat_start_time = 1.25,
		bot_threat_start_time_step = 1.45,
			
		dodge_rotation_time = 2.5,
		dodge_window_start = 0.75,
		
		rotation_time = 1.5,
		ignore_staggers = {
			true,
			true,
			false,
			true,
			true,
			false,
		},
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
	},
	swarm_players = {
		action_weight = 1,
		considerations = UtilityConsiderations.swarm_players,
		damage = 0,
		duration = 8,
		health = 5,
		damage_type = "poison",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "bot_poison_wind",

		cast_anim = "attack_shoot_hand"
	},
	

 
 
 
 
 
                                                                        
	defensive_magic_missile = {
		action_weight = 1,
		considerations = UtilityConsiderations.defensive_magic_missile_drachenfels,

		cast_anim = "attack_shoot_staff",

		only_cb = true,
		target_close_anim = "attack_shoot_staff",
		target_close_distance = 50,

		volleys = 1,
		volley_delay = 1,
		duration = 8,
		damage_type = "poison",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "bot_poison_wind",

		face_target_while_casting = true,
		missile_spawn_offset = { 0.1281, 1.1719, 1.3749 },

		init_spell_func = function( blackboard)
			blackboard.current_spell = blackboard.magic_missile_ground_data
		end,

		get_throw_position_func = function(  unit, blackboard, target_position )
			local ai_inventory_ext = ScriptUnit.has_extension( unit, "ai_inventory_system" )
			local weapon_unit = ai_inventory_ext.inventory_item_units[1]
			local throw_pos = Unit.world_position( weapon_unit, Unit.node(weapon_unit, "g_scythe" ))
			local target_dir = Vector3.normalize( target_position - throw_pos )
			return throw_pos, target_dir
		end,

		ignore_staggers = {true, true, true, true, true, true},
	},
	defensive_seeking_bomb = {
		action_weight = 1,
		considerations = UtilityConsiderations.defensive_seeking_bomb,
		
		cast_anim = "attack_shoot_staff",

		only_cb = true,
		volleys = 1,
		volley_delay = 0.3,

		duration = 8,
		damage_type = "poison",
		create_nav_tag_volume = true,
		nav_tag_volume_layer = "bot_poison_wind",

		face_target_while_casting = true,
		missile_spawn_offset = { 0.1281, 1.1719, 1.3749 },

		init_spell_func = function( blackboard ) blackboard.current_spell = blackboard.seeking_bomb_missile_data end,

		ignore_staggers = {true, true, true, true, true, true},
	},
	intro_idle =
	{
		animation = "intro_lord",
		duration = 21,
	},
	defensive_idle =
	{
		action_weight = 1,
		considerations = {},
		animation = "idle",
		duration = 1,
		ignore_staggers = {true, true, true, true, true, true},
	},
	exhausted =
	{
		action_weight = 1,
		considerations = {},
		idle_animation = "idle",
		duration = 6,
		dont_face_target = true,
		ignore_staggers = {true, true, true, true, true, true, true, true},
	},
	defensive_escape_teleport = {
		ignore_staggers = {true, true, true, true, true, true},

		teleport_start_anim = "teleport_start",
		teleport_end_anim = "teleport_defensive",
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",
		teleport_pos_func = function( unit, blackboard )
			local spawner = ConflictUtils.get_random_spawner_with_id( "sorcerer_boss_drachenfels", blackboard.defensive_spawner )
			blackboard.defensive_spawner = spawner
			return Unit.local_position( spawner, 0)
		end,
	},
	defensive_teleport = {
		ignore_staggers = {true, true, true, true, true, true},

		teleport_start_anim = "teleport_start",
		teleport_end_anim = "teleport_end",
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",
	},
	teleport_to_death = {
		ignore_staggers = {true, true, true, true, true, true},

		dont_face_target = true,  

		teleport_start_anim = "float_teleport_start",
		teleport_end_anim = "float_teleport_death_end",

		

		teleport_start_function = function(unit, blackboard)
			LevelHelper:flow_event( blackboard.world, "cs_boss_death" )
			LocomotionUtils.set_animation_driven_movement(unit, true)
		end,

		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",
	},
	teleport_to_aoe = {
		ignore_staggers = {true, true, true, true, true, true},

		teleport_start_anim = "teleport_start",
		teleport_end_anim = "teleport_to_aoe",
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",
	},
	teleport_to_float = {
		ignore_staggers = {true, true, true, true, true, true},

		teleport_start_anim = "teleport_start",
		teleport_end_anim = "teleport_to_flying",
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",
	},
	defensive_teleport_float = {
		ignore_staggers = {true, true, true, true, true, true},
		sound_event = "Play_sorcerer_boss_fly_stop",
		teleport_start_anim = "float_teleport_start",
		teleport_end_anim = "float_teleport_end",
		teleport_effect = "fx/chr_chaos_sorcerer_teleport",
		teleport_end_effect = "fx/drachenfels_boss_teleport_enter",
		teleport_effect_trail = "fx/chr_chaos_sorcerer_teleport_direction",
	},
	offensive_idle =
	{
		action_weight = 1,
		considerations = {},
		animation = "float_into",
		sound_event = "Play_sorcerer_boss_fly_start",
		duration = 1,
		ignore_staggers = {true, true, true, true, true, true},
	},
	exhausted_idle =
	{
		action_weight = 1,
		considerations = {},
		animation = "to_exhausted",
		duration = 3,
		ignore_staggers = {true, true, true, true, true, true, true, true},
	},
	offensive_idle_start =
	{
		action_weight = 1,
		considerations = {},
		animation = "float_into",
		sound_event = "Play_sorcerer_boss_fly_start",
		effect_name = "fx/drachenfels_boss_levitate",
		effect_offset = Vector3Box(0,0.2,1),
		duration = 1,
		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_trickle = {
		considerations = UtilityConsiderations.chaos_exalted_sorcerer_drachenfels_tp_trickle,
		action_weight = 20,
	},
	teleport_attack = {
		considerations = UtilityConsiderations.teleport_attack,
		action_weight = 20,
	},
	ring_spawn = {
		considerations = UtilityConsiderations.chaos_exalted_sorcerer_drachenfels_floating_trickle,
		action_weight = 20,
	},
	spawn_allies_defensive = {
		stay_still = true,
		find_spawn_points = false,
		animation = "idle_guard",
		duration = 5,
		terror_event_id = "sorcerer_boss_drachenfels_minion",
		dont_rotate = true,

		difficulty_spawn = {
			easy = "chaos_event_defensive",
			normal = "chaos_event_defensive",
			hard = "chaos_event_defensive",
			harder = "chaos_event_defensive",
			hardest = "chaos_event_defensive",
			cataclysm = "chaos_event_defensive",
			cataclysm_2 = "chaos_event_defensive",
			cataclysm_3 = "chaos_event_defensive",
			versus_base = "chaos_event_defensive",
		},

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_allies_devensive_intense = {
		stay_still = true,
		find_spawn_points = false,
		animation = "idle_guard",
		duration = 5,
		terror_event_id = "sorcerer_boss_drachenfels_minion",
		dont_rotate = true,

		difficulty_spawn = {
			easy = "chaos_event_defensive_intense",
			normal = "chaos_event_defensive_intense",
			hard = "chaos_event_defensive_intense",
			harder = "chaos_event_defensive_intense",
			hardest = "chaos_event_defensive_intense",
			cataclysm = "chaos_event_defensive_intense",
			cataclysm_2 = "chaos_event_defensive_intense",
			cataclysm_3 = "chaos_event_defensive_intense",
			versus_base = "chaos_event_defensive_intense",
		},

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_allies_offensive = {
		stay_still = true,
		find_spawn_points = false,
		animation = "idle_guard",
		duration = 1,
		terror_event_id = "sorcerer_boss_drachenfels_minion",
		use_closest_spawners = true,
		limit_spawners = 2,
		dont_rotate = true,
		
		difficulty_spawn = {
			easy = "chaos_event_offensive",
			normal = "chaos_event_offensive",
			hard = "chaos_event_offensive",
			harder = "chaos_event_offensive",
			hardest = "chaos_event_offensive",
			cataclysm = "chaos_event_offensive",
			cataclysm_2 = "chaos_event_offensive",
			cataclysm_3 = "chaos_event_offensive",
			versus_base = "chaos_event_offensive",
		},

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_allies_trickle = {
		stay_still = true,
		find_spawn_points = false,
		duration = 0,
		dont_rotate = true,
		action_weight = 5,
		considerations = {},
		terror_event_id = "sorcerer_boss_drachenfels_minion",
		
		difficulty_spawn = {
			easy = "chaos_event_offensive_small",
			normal = "chaos_event_offensive_small",
			hard = "chaos_event_offensive_small",
			harder = "chaos_event_offensive_small",
			hardest = "chaos_event_offensive_small",
			cataclysm = "chaos_event_offensive_small",
			cataclysm_2 = "chaos_event_offensive_small",
			cataclysm_3 = "chaos_event_offensive_small",
			versus_base = "chaos_event_offensive_small",
		},

		ignore_staggers = {true, true, true, true, true, true},
	},
	spawn_allies_offensive_intense = {
		stay_still = true,
		find_spawn_points = false,
		dont_rotate = true,
		animation = "idle_guard",
		duration = 1,
		terror_event_id = "sorcerer_boss_drachenfels_minion",
		use_closest_spawners = true,
		limit_spawners = 2,

		difficulty_spawn = {
			easy = "chaos_event_offensive_intense",
			normal = "chaos_event_offensive_intense",
			hard = "chaos_event_offensive_intense",
			harder = "chaos_event_offensive_intense",
			hardest = "chaos_event_offensive_intense",
			cataclysm = "chaos_event_offensive_intense",
			cataclysm_2 = "chaos_event_offensive_intense",
			cataclysm_3 = "chaos_event_offensive_intense",
			versus_base = "chaos_event_offensive_intense",
		},

		ignore_staggers = {true, true, true, true, true, true},
	},
	stagger = {
		custom_enter_function = function(unit, blackboard, t, action)
			blackboard.stagger_ignore_anim_cb = true
			local stagger_anims = action.stagger_anims[blackboard.stagger_type]
			return stagger_anims, "idle"
		end,
		stagger_anims = {
			{  
				fwd = {"stagger_fwd_light"},
				bwd = {"stagger_bwd_light"},
				right = {"stagger_left_light"},
				left = {"stagger_right_light"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				right = {"stagger_left"},
				left = {"stagger_right"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				right = {"stagger_left"},
				left = {"stagger_right"}
			},
			{  
				fwd = {"stagger_fwd_light"},
				bwd = {"stagger_bwd_light"},
				right = {"stagger_left_light"},
				left = {"stagger_right_light"}
			},
			{  
				fwd = {"stagger_fwd_light"},
				bwd = {"stagger_bwd_light"},
				right = {"stagger_left_light"},
				left = {"stagger_right_light"}
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_exp"},
				right = {"stagger_left_exp"},
				left = {"stagger_right_exp"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				right = {"stagger_left"},
				left = {"stagger_right"}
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
				right = {"stagger_left"},
				left = {"stagger_right"}
			},
		}
	}
}

local function copy_action_data( action_name, source_action, spell_name )
	local action = table.clone( source_action )
	action.considerations = UtilityConsiderations[ action_name ]
	action.action_weight = 1
	action.available_spells = { spell_name }
	return action
end

action_data.vortex_skulking = copy_action_data( "vortex_skulking", action_data.skulking, "vortex" )
action_data.vortex_skulking.search_func_name = "_update_vortex_search"
action_data.tentacle_skulking = copy_action_data( "tentacle_skulking", action_data.skulking, "tentacle" )
action_data.plague_wave_skulking = copy_action_data( "exalted_plague_wave_skulking", action_data.skulking, "plague_wave" )
action_data.magic_missile_skulking = copy_action_data( "magic_missile_skulking", action_data.skulking, "magic_missile" )
action_data.seeking_bomb_missile_skulking = copy_action_data( "seeking_bomb_missile_skulking", action_data.skulking, "seeking_bomb_missile" )

BreedActions.chaos_exalted_sorcerer_drachenfels = table.create_copy(BreedActions.chaos_exalted_sorcerer_drachenfels, action_data)