
local stagger_types = require "scripts/utils/stagger_types"

local hit_ai_func = function(unit, blackboard, hit_unit, action, attack)
	
	if hit_unit ~= blackboard.attacking_target then
		local damage = 0
		local buff_extension = ScriptUnit.extension(unit, "buff_system")
		buff_extension:trigger_procs("on_damage_dealt", hit_unit, unit, damage, nil, nil, nil, nil, nil, nil, nil, nil, nil)

		
		if not Managers.state.network:in_game_session() then
			Managers.state.achievement:trigger_event("on_damage_dealt", hit_unit, unit, damage, nil, nil, nil, nil, nil, nil, nil, nil, nil)
		end
	end
end

local breed_data = {
	
	base_unit = "units/beings/npcs/necromancer_skeleton/chr_npc_necromancer_skeleton",
	animation_sync_rpc = "rpc_sync_anim_state_7",
	unit_template = "ai_unit_pet_skeleton",  
	hit_effect_template = "HitEffectsChaosMarauder",
	exchange_order = 4,
	far_off_despawn_immunity = true,
	race = "undead",
	ignore_activate_unit = true,
	hit_effect = "fx/skull_shatter", 
	no_blood = true,
	uses_spawn_animation = true,

	
	strong_hit_reacts = {
		fwd = {"stun_fwd_sword"},
		bwd = {"stun_bwd_sword"},
		left = {"stun_left_sword"},
		right = {"stun_right_sword"},
	},
	ai_toughness = math.huge,
	ai_strength = 1, 

	 
	behavior = "pet_skeleton",
	horde_behavior = "pet_skeleton",
	pet_skeleton_type = "armored",
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	aim_template = "chaos_marauder",
	look_at_range = 40,
	has_running_attack = true,
	flingable = true,
	vortexable = true,
	die_on_vortex_land = false,
	is_always_spawnable = true,
	default_spawn_animation =  {"spawn_floor", "spawn_floor_2","spawn_floor_3","spawn_floor_4","spawn_floor_5","spawn_floor_6", "spawn_floor_7"},
	
											
	use_regular_horde_spawning = true,
	passive_in_patrol_start_anim = { "move_fwd_4", "move_fwd_5", "move_fwd_6" },
	slot_template = "chaos_elite",
	infighting = InfightingSettings.skeleton_pet,
	max_commander_distance = 28, 

	damage_multiplier_vs_ai = 0.37,

	
	perception = "perception_regular",
	target_selection = "pick_closest_target_near_detection_source_position",
	perception_previous_attacker_stickyness_value = -4.5,
	perception_exceptions = { poison_well = true, wizard_destructible = true, },
	detection_radius = 18,

	during_horde_detection_radius = 15,
	hesitation_timer = 5,
	
												
	
	patrol_passive_perception = "perception_regular",
	patrol_active_perception = "perception_regular",
	patrol_passive_target_selection = "patrol_passive_target_selection",
	patrol_active_target_selection = "pick_closest_target_with_spillover",
	patrol_detection_radius = 10,
	panic_close_detection_radius_sq = 3*3,
	
	wield_inventory_on_spawn = true,

	
	passive_walk_speed = 4, 
	walk_speed = 4,  
	run_speed = 6, 
	min_run_speed = 3, 
	run_min_speed_distance = 1.5, 
	run_max_speed_distance = 4, 
	enter_walk_distance = 0.25,
	leave_walk_distance = 5.0,
	disable_crowd_dispersion = true,
	use_slot_type = "medium",
	passive_in_patrol = false,
	force_walk_while_tired = true,
	
	
	radius = 1, 
	size_variation_range = {1.0, 1.0}, 
	aoe_height = 1.4,
	aoe_radius = 0.4,

	weapon_reach = 2.5, 
	follow_reach = 1.0,
	
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 2.5,
	smart_targeting_outer_width = 1.0,
	height = 1.75,

	
	has_inventory = true,
	default_inventory_template = "undead_npc_skeleton_armored",

	
	max_health = {37*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  37*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  55*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  65*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  100*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  150*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  150*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  150*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				  37*CareerConstants.bw_necromancer.pet_balance_health_modifier*CareerConstants.bw_necromancer.armored_pet_health_additional_modifier,
				}, 
	bloodlust_health = BreedTweaks.bloodlust_health["chaos_roamer"],
	armor_category = 1,
	disable_projectile_friendly_fire = true,

	hit_mass_count = 8, 
	hit_mass_counts = BreedTweaks.hit_mass_counts.raider, 
	using_inventory_weakspots = true,
	scale_death_push = 0.35,

	stagger_reduction = BreedTweaks.stagger_reduction.marauder, 
	stagger_multiplier = 0.45,
	stagger_threshold_light = 0.0,
	stagger_resistance = 2.0,
	diff_stagger_resist = BreedTweaks.diff_stagger_resist.marauder,
	stagger_duration_difficulty_mod = BreedTweaks.stagger_duration_difficulty_mod.fast,
	stagger_duration = BreedTweaks.stagger_duration.marauder, 

	poison_resistance = 100, 

	
	attack_general_sound_event = "Play_skeleton_minion_attack_vce",
	death_sound_event = "career_necro_skeleton_spawn",
	
	uses_attack_sfx_callback = true, 
	use_backstab_vo = true,
	push_sound_event = "Play_generic_pushed_impact_large",
	commanded_unit_aggro_sound = "Play_skeleton_minion_charge_vce",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.poisoned}),
		category = "small",
	},

	
	is_bot_threat = true,

	
	threat_value = 5,
	
	
	debug_color = {255, 200, 40 , 40},
	debug_despawn_immunity = true,
	debug_spawn_category = "Misc",
	
	
	bone_lod_level = 1,
	
	
	smart_object_template = "chaos_marauder",  

	stagger_modifier_function = function(stagger_type, duration, length, hit_zone_name, blackboard, breed)
		if blackboard.stagger_type == stagger_types.heavy then
			if (stagger_type == stagger_types.heavy and blackboard.heavy_stagger_immune_time) then
				stagger_type = stagger_types.none
				duration = 0
				length = 0
			elseif (stagger_type ~= stagger_types.heavy and blackboard.stagger_immune_time) then
				stagger_type = stagger_types.none
				duration = 0
				length = 0
			end
		end
		return stagger_type, duration, length
	end,

	hitzone_multiplier_types = {
		head = "headshot",
	},
	
	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_neck", "j_spine1", "j_spine" } },
		neck = 		{ prio = 1, actors = { "c_neck", "c_neck1" }, push_actors = { "j_head", "j_neck", "j_spine1", "j_spine" } },
		torso = 	{ prio = 2, actors = { "c_spine1", "c_spine", "c_spine2", "c_hips" }, push_actors = { "j_neck", "j_spine1", "j_hips", "j_spine" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand", "c_leftshoulder" }, push_actors = { "j_spine1", "j_leftshoulder", "j_leftarm", "j_spine" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand", "c_rightshoulder" }, push_actors = { "j_spine1", "j_rightshoulder", "j_rightarm", "j_spine" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot" }, push_actors = { "j_leftfoot", "j_leftleg", "j_hips", "j_spine" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot" }, push_actors = { "j_rightfoot", "j_rightleg", "j_hips", "j_spine" } },
		full = 		{ prio = 4, actors = { } },
		afro = 		{ prio = 5, actors = { "c_afro" } },
	},

	hitbox_ragdoll_translation = {
		c_hips = "j_hips",
		c_leftupleg = "j_leftupleg",
		c_leftleg = "j_leftleg",
		c_leftfoot = "j_leftfoot",
		c_rightupleg = "j_rightupleg",
		c_rightleg = "j_rightleg",
		c_rightfoot = "j_rightfoot",
		c_spine = "j_spine",
		c_spine1 = "j_spine1",
		c_spine2 = "j_spine1",
		c_leftshoulder = "j_leftshoulder",
		c_leftarm = "j_leftarm",
		c_leftforearm = "j_leftforearm",
		c_lefthand = "j_lefthand",
		c_neck = "j_neck",
		c_neck1 = "j_neck",
		c_head = "j_head",
		c_rightshoulder = "j_rightshoulder",
		c_rightarm = "j_rightarm",
		c_rightforearm = "j_rightforearm",
		c_righthand = "j_righthand",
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

	},

	commander_formation = {
		lead_dist_max = 2,
		lead_dist_min = 2,
		lead_dist_mult = math.huge,
		
		formation_type = "circle",
		dist = 2.3,
		angle_offset = math.pi * -0.1,
		initial_angle_offset = math.pi * 0.35,
		alternating = true,
		commander_avoid_radius = 1.2,
	},

	
	networked_animation_variables = {
		{
			anims = {"attack_run", "attack_run_2"},
			variables = {
				moving_attack_fwd_speed = {
					move_speed_variable_lerp_speed = 4,
					animation_move_speed_config = {
						{value=3, distance=6.50},
						{value=2, distance=3.00},
						{value=1, distance=1.25},
						{value=0, distance=0.0}
					},
				}
			}
		},
		{
			anims = {"attack_move", "attack_move_2", "attack_cleave_moving_01"},
			variables = {
				moving_attack_fwd_speed = {
					move_speed_variable_lerp_speed = 4,
					animation_move_speed_config = {
						{value=1, distance=3.00},
						{value=0, distance=0.0}
					},
				}
			}
		},
	},
}

Breeds.pet_skeleton_armored = table.create_copy(Breeds.pet_skeleton_armored, breed_data)

local increased_armor_damage = 1.5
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
		normal = { sweep = 3.0, normal = 1.5 },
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
		versus_base = { cleave = 3.0, normal = 1.5 },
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
		versus_base = { push = 1.5 },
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
		versus_base = { running = 3.5 },
	},
}


local action_data =
{
	idle = {
		
		animations = {"idle"}, 
		combat_animations = {"idle"}, 
		alerted_anims = {"alerted", "alerted_3"},
		anim_cycle_index = 0,	
	},
	alerted = {
		cooldown = -1,
		override_time_alerted = 1.8,
		close_range_alert_idle = false,
		alerted_anims = {"alerted"},
		easter_egg_alerted_anims = { "alerted_2"},
		start_anims_name =
		{
			fwd = {"alerted_fwd"},
			bwd = {"alerted_bwd"},
			left = {"alerted_left"},
			right = {"alerted_right"},
		},
		start_anims_data =
		{
			alerted_fwd 	= { rad = nil, 			dir = nil },
			alerted_bwd 	= { rad = math.pi, 		dir = -1  },
			alerted_left 	= { rad = math.pi/2, 	dir = 1   },
			alerted_right 	= { rad = math.pi/2, 	dir = -1  },
		},
		action_weight = 1,
		no_hesitation = true,
	},
	special_attack = {
		considerations = UtilityConsiderations.chaos_raider_special_attack,
		action_weight = 1,
	},
	moving_attack = {
		considerations = UtilityConsiderations.chaos_raider_moving_attack,
		action_weight = 10,
	},
	running_sweep_attack = {
		attack_intensity_type = "running",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 10,
		cooldown = 1.0,
		considerations = UtilityConsiderations.chaos_raider_running_attack,
		self_running_speed_threshold = 1.0,
		target_running_distance_threshold = math.huge, 
		
		running_attacks = {
			{
				attack_anim = {"attack_run"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.6,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{
				attack_anim = {"attack_run_2"},
				attack_time = math.huge,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.2,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
		},
		attacks = {
			{
				attack_anim = {"attack_move"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.6,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{
				attack_anim = {"attack_move_2"},
				attack_time = math.huge,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.2,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
		},

		ignore_staggers = {
			true,
			false,
			false,
			false,
			false,
			false,
		},
		ignore_ai_damage = true,

		moving_attack = true,
		attack_intensity = 1.0,
		damage = 3, 
		difficulty_damage = {
			easy		 = {5, 2, 8, 0, 4, 1},
			normal 	     = {6, 3, 9, 0, 5, 2},
			hard 	     = {7, 4, 10, 0, 6, 3},
			harder 	     = {8, 5, 11, 0, 7, 4},
			hardest 	 = {9, 6, 12, 0, 8, 4},
			cataclysm 	 = {11, 7, 14, 0, 10, 5},
			cataclysm_2  = {11, 7, 14, 0, 10, 5},
			cataclysm_3  = {11, 7, 14, 0, 10, 5},
			versus_base 	     = {6, 3, 9, 0, 5, 2},
		},
		fatigue_type = BreedTweaks.fatigue_types.elite_sweep.running_attack,
		damage_type = "cutting",
		hit_react_type = "heavy",

		hit_ai_func = hit_ai_func,
	},
	special_attack_cleave = {
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		cooldown = 1.0,

		attacks = {
			{
				attack_anim = {"attack_cleave", "attack_cleave_02"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 2.8,
				height = 2,
				width = 1,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
		},

		

		damage = 5,	
		difficulty_damage = {
			easy		 = {5, 2, 8, 0, 4, 1},
			normal 	     = {6, 3, 9, 0, 5, 2},
			hard 	     = {7, 4, 10, 0, 6, 3},
			harder 	     = {8, 5, 11, 0, 7, 4},
			hardest 	 = {9, 6, 12, 0, 8, 4},
			cataclysm 	 = {11, 7, 14, 0, 10, 5},
			cataclysm_2  = {11, 7, 14, 0, 10, 5},
			cataclysm_3  = {11, 7, 14, 0, 10, 5},
			versus_base 	     = {6, 3, 9, 0, 5, 2},
		},

		fatigue_type = BreedTweaks.fatigue_types.elite_cleave.normal_attack,
		damage_type = "cutting",
		hit_react_type = "heavy",
		
		no_block_stagger = true,
		
		range = 2.75,
		height = 2,
		width = 0.4,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 1.0,

		ignore_staggers = {
			true,
			false,
			false,
			false,
			false,
			false,
		},
		ignore_ai_damage = true,

		hit_ai_func = hit_ai_func,
	},
	special_attack_sweep = {
		attack_intensity_type = "sweep",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		cooldown = 1.0,

		attacks = {
			{
				attack_anim = {"attack_pounce", "attack_pounce_3", "attack_pounce_4"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 3,
				height = 2,
				width = 2.5,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{
				attack_anim = {"attack_pounce_2"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 3,
				height = 2,
				width = 2.2,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0.5,0,0},	
					stagger_distance = 1,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
		},

		damage = 5,
		difficulty_damage = {
			easy		 = {5, 2, 8, 0, 4, 1},
			normal 	     = {6, 3, 9, 0, 5, 2},
			hard 	     = {7, 4, 10, 0, 6, 3},
			harder 	     = {8, 5, 11, 0, 7, 4},
			hardest 	 = {9, 6, 12, 0, 8, 4},
			cataclysm 	 = {11, 7, 14, 0, 10, 5},
			cataclysm_2  = {11, 7, 14, 0, 10, 5},
			cataclysm_3  = {11, 7, 14, 0, 10, 5},
			versus_base 	     = {6, 3, 9, 0, 5, 2},
		},

		fatigue_type = BreedTweaks.fatigue_types.elite_sweep.normal_attack,
		damage_type = "cutting",
		
		no_block_stagger = true,
		
		range = 2.75,
		height = 2,
		width = 0.4,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 1.0,

		ignore_staggers = {
			true,
			false,
			false,
			false,
			false,
			false,
		},
		ignore_ai_damage = true,

		hit_ai_func = hit_ai_func,
	},
	push_attack = {
		attack_intensity_type = "push",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_raider_push_attack,
		
		attack_anim = "attack_push",
		step_attack_anim = "attack_push_moving",
		fatigue_type = "sv_push",
		damage_type = "blunt",
		
		impact_push_speed = 7,
		damage = 0,
		hit_react_type = "heavy",
		max_impact_push_speed = 8,
		
		ignore_staggers = {
			true,
			false,
			false,
			true,
			true,
			false,
		},
		unblockable = true,
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
	},
	combat_step = {
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_marauder_combat_step,
		move_speed = 4,
		start_anims_data =
		{
			combat_step_fwd 	= { rad = nil, 			dir = nil },
			combat_step_bwd 	= { rad = math.pi, 		dir = -1  },
			combat_step_left 	= { rad = math.pi/2, 	dir = 1   },
			combat_step_right 	= { rad = math.pi/2, 	dir = -1  },
		},
	},
	combat_shout = {
		cooldown = -1,
		shout_anim = "shout",
		considerations = UtilityConsiderations.clan_rat_shout,
		action_weight = 1,
	},
	smash_door = {
		name = "smash_door",
		move_anim = "move_fwd",
		attack_anim = "attack_blocker",
		damage = 3,
		damage_type = "cutting",
		unblockable = true,
	},
	blocked = {
		blocked_anims = {"blocked", "blocked_2"},
		difficulty_duration = BreedTweaks.blocked_duration.chaos_elite,
	},
	ability_charge = {
		
		start_animation = "charge_start",
		charging_animations = {
			short 	= "ability_test_charge",
			medium 	= "ability_test_charge",
			far 	= "ability_test_charge",
		},
		charge_blocked_animation = "ability_test_charge_finish",
		impact_animation = {"ability_test_charge_finish"},
		cancel_animation = "ability_test_charge_finish",

		
		charge_rotation_speed = 10,
		min_slowdown_angle = 20,
		max_slowdown_angle = 40,
		max_slowdown_percentage = 0.25, 			
		charge_speed_min = 6, 						
		charge_speed_max = 10,						
		charge_max_speed_at = 1.5, 					
		charge_at_max_speed_duration = math.huge,	
		charge_distance = 11,
		hit_target_slow_down_speed = 3,
		target_extrapolation_length_scale = 50, 
		slow_down_speed = 1,
		cancel_slow_down_speed = 2,
		max_charge_t = 15, 

		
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


		
		radius = 1,
		head_radius = 1.3,
		target_dodged_radius = 0.5, 
		hit_ai_radius = 0.5,
		ignore_friendly_ai = true,
		dodge_past_push_speed = 8,
		fatigue_type = "blocked_charge",
		shield_blocked_fatigue_type = "blocked_sv_cleave",
		wall_collision_check_range = 0.75,

		damage = 5,
		difficulty_damage = {
			easy = 2,
			normal = 3,
			hard = 4,
			harder = 5,
			hardest = 6,
			cataclysm = 10,
			cataclysm_2 = 10,
			cataclysm_3 = 10,
			versus_base = 3,
		},

		push_ai = {
			stagger_impact = {						
				stagger_types.heavy,
				stagger_types.heavy,
				stagger_types.none,
				stagger_types.none,
				stagger_types.medium
			},
			stagger_duration = {1,0.5,0,0,4},		
			stagger_distance = 1.5,					
		},

		player_push_speed = 9.5,
		player_push_speed_blocked = 10.0,
		ignore_ledge_death = true,
	},
	special_attack_cleave_tutorial = {
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_raider_special_attack,
		cooldown = 1.0,
		move_anim = "move_fwd",
		attack_anim = {"attack_cleave_02"},

		
		
		damage = 5,	
		difficulty_damage = {
			easy		 = {5, 2, 8, 0, 4, 1},
			normal 	     = {6, 3, 9, 0, 5, 2},
			hard 	     = {7, 4, 10, 0, 6, 3},
			harder 	     = {8, 5, 11, 0, 7, 4},
			hardest 	 = {9, 6, 12, 0, 8, 4},
			cataclysm 	 = {11, 7, 14, 0, 10, 5},
			cataclysm_2  = {11, 7, 14, 0, 10, 5},
			cataclysm_3  = {11, 7, 14, 0, 10, 5},
			versus_base 	     = {6, 3, 9, 0, 5, 2},
		},
		fatigue_type = "chaos_cleave",
		damage_type = "cutting",
		hit_react_type = "heavy",
		
		no_block_stagger = true,
		
		range = 3.1,
		height = 2,
		width = 0.4,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 1.0,
		rotation_time_step = 2.1,

		ignore_staggers = {
			true,
			false,
			false,
			false,
			false,
			false,
		},
		bot_threat_duration = 0.7,
		bot_threat_start_time = 0.7,
		bot_threat_start_time_step = 1.6,
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
	},
	stagger = {
		scale_animation_speeds = true,
		
		custom_enter_function = function(unit, blackboard, t, action)
			if blackboard.stagger_type == stagger_types.heavy  then
				blackboard.stagger_immune_time = t + 2.25
				blackboard.heavy_stagger_immune_time = t + 1.5
			elseif blackboard.stagger_type == stagger_types.explosion then
				blackboard.stagger_immune_time = t + 3.5
			end
			local stagger_anims = action.stagger_anims[blackboard.stagger_type]
			return stagger_anims, "idle"
		end,
		
		stagger_anims = {
			{  
				fwd = {"stagger_fwd_light","stagger_fwd_light_2","stagger_fwd_light_3","stagger_fwd_light_4","stagger_fwd_light_5","stagger_fwd_light_6"},
				bwd = {"stagger_bwd_light","stagger_bwd_light_2","stagger_bwd_light_3","stagger_bwd_light_4","stagger_bwd_light_5","stagger_bwd_light_6","stagger_bwd_light_7","stagger_bwd_light_8"},
				left = {"stagger_left_light","stagger_left_light_2","stagger_left_light_3","stagger_left_light_4"},
				right = {"stagger_right_light","stagger_right_light_2","stagger_right_light_3","stagger_right_light_4"},
				dwn = {"stun_down"}
			},
			{  
				fwd = {"stagger_fwd", "stagger_fwd_2", "stagger_fwd_3", "stagger_fwd_4"},
				bwd = {"stagger_bwd", "stagger_bwd_2", "stagger_bwd_3", "stagger_bwd_4"},
				left = {"stagger_left", "stagger_left_2", "stagger_left_3", "stagger_left_4", "stagger_left_5"},
				right = {"stagger_right", "stagger_right_2", "stagger_right_3", "stagger_right_4", "stagger_right_5"},
				dwn = {"stagger_medium_downward","stagger_medium_downward_2","stagger_medium_downward_3"},
			},
			{  
				fwd = {"stagger_fwd_heavy", "stagger_fwd_heavy_2", "stagger_fwd_heavy_3", "stagger_fwd_heavy_4"},
				bwd = {"stagger_up_heavy", "stagger_up_heavy_2", "stagger_up_heavy_3", "stagger_bwd_heavy", "stagger_bwd_heavy_2", "stagger_bwd_heavy_3", "stagger_bwd_heavy_4"},
				left = {"stagger_left_heavy", "stagger_left_heavy_2", "stagger_left_heavy_3", "stagger_left_heavy_4"},
				right = {"stagger_right_heavy", "stagger_right_heavy_2", "stagger_right_heavy_3", "stagger_right_heavy_4"},
				dwn = {"stagger_dwn_heavy", "stagger_dwn_heavy_2", "stagger_dwn_heavy_3"}
			},
			{  
				fwd = {"stun_fwd_ranged_light","stun_fwd_ranged_light_2","stun_fwd_ranged_light_3"},
				bwd = {"stun_bwd_ranged_light","stun_bwd_ranged_light_2","stun_bwd_ranged_light_3"},
				left = {"stun_left_ranged_light","stun_left_ranged_light_2","stun_left_ranged_light_3"},
				right = {"stun_right_ranged_light","stun_right_ranged_light_2","stun_right_ranged_light_3"}
			},
			{  
				fwd = {"stagger_fwd", "stagger_fwd_2", "stagger_fwd_3", "stagger_fwd_4"},
				bwd = {"stagger_bwd", "stagger_bwd_2", "stagger_bwd_3", "stagger_bwd_4"},
				left = {"stagger_left", "stagger_left_2", "stagger_left_3", "stagger_left_4", "stagger_left_5"},
				right = {"stagger_right", "stagger_right_2", "stagger_right_3", "stagger_right_4", "stagger_right_5"},
				dwn = {"stagger_medium_downward","stagger_medium_downward_2","stagger_medium_downward_3"},
			},
			{  
				fwd = {"stagger_explosion_back","stagger_explosion_back_2"},
				bwd = {"stagger_explosion_front"},
				left = {"stagger_explosion_left"},
				right = {"stagger_explosion_right"},
			},
			{  
				fwd = {"stagger_fwd_light","stagger_fwd_light_2","stagger_fwd_light_3","stagger_fwd_light_4","stagger_fwd_light_5","stagger_fwd_light_6"},
				bwd = {"stagger_bwd_light","stagger_bwd_light_4","stagger_bwd_light_5","stagger_bwd_light_6","stagger_bwd_light_7","stagger_bwd_light_8"},
				left = {"stagger_left_light","stagger_left_light_2","stagger_left_light_3","stagger_left_light_4"},
				right = {"stagger_right_light","stagger_right_light_2","stagger_right_light_3","stagger_right_light_4"},
				dwn = {"stun_down"}
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_fwd_light","stagger_fwd_light_2","stagger_fwd_light_3","stagger_fwd_light_4","stagger_fwd_light_5","stagger_fwd_light_6"},
				bwd = {"stagger_bwd_light","stagger_bwd_light_2","stagger_bwd_light_3","stagger_bwd_light_4","stagger_bwd_light_5","stagger_bwd_light_6","stagger_bwd_light_7","stagger_bwd_light_8"},
				left = {"stagger_left_light","stagger_left_light_2","stagger_left_light_3","stagger_left_light_4"},
				right = {"stagger_right_light","stagger_right_light_2","stagger_right_light_3","stagger_right_light_4"},
				dwn = {"stun_down"}
			},
		}
	},
	follow_owner = {

	},
}
action_data.moving_special_attack_sweep = table.clone(action_data.special_attack_sweep)
action_data.moving_special_attack_sweep.target_running_velocity_threshold = 2.0
action_data.moving_special_attack_sweep.running_attacks = {
	{
		anim_driven = true,
		attack_anim = {"attack_move", "attack_move_2"},
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		hit_multiple_targets = true,
		lock_attack_time = 2.1,

		range = 5.0,
		height = 2,
		width = 1,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 2,

		attack_time = 41/30,
	},
	{
		anim_driven = true,
		attack_anim = {"attack_move_2"},
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		hit_multiple_targets = true,
		lock_attack_time = 2.1,

		range = 5.0,
		height = 2,
		width = 1,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 2,

		attack_time = 48/30,
	}
}

action_data.moving_special_attack_cleave = table.clone(action_data.special_attack_cleave)
action_data.moving_special_attack_cleave.target_running_velocity_threshold = 2.0
action_data.moving_special_attack_cleave.running_attacks = {
	{
		anim_driven = true,
		attack_anim = {"attack_cleave_moving_01"},
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		hit_multiple_targets = true,

		range = 5.0,
		height = 2,
		width = 1,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 2,

		attack_time = 83/30,
	}
}


action_data.command_attack = table.clone(action_data.special_attack_sweep)
action_data.command_attack.considerations = UtilityConsiderations.command_attack
action_data.command_attack.action_weight = 1

action_data.running_command_attack = table.clone(action_data.running_sweep_attack)
action_data.running_command_attack.considerations = UtilityConsiderations.running_command_attack

action_data.fallback_idle = action_data.idle 

BreedActions.pet_skeleton_armored = table.create_copy(BreedActions.pet_skeleton_armored, action_data)