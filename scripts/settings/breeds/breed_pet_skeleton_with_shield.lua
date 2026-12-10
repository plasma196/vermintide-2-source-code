local stagger_types = require "scripts/utils/stagger_types" 


local breed_data = {
	
	base_unit = "units/beings/npcs/necromancer_skeleton/chr_npc_necromancer_skeleton",
	animation_sync_rpc = "rpc_sync_anim_state_7",
	unit_template = "ai_unit_pet_skeleton_with_shield",  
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
	slot_template = "chaos_roamer",
	infighting = InfightingSettings.skeleton_pet_shield,
	max_commander_distance = 28, 

	
	shield_user = true,
	shield_opening_event = "idle",

	damage_multiplier_vs_ai = 0.37,

	
	perception = "perception_regular",
	target_selection = "pick_closest_target_near_detection_source_position",
	perception_previous_attacker_stickyness_value = -7.75,
	perception_exceptions = {poison_well = true, wizard_destructible = true},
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
	use_slot_type = "normal",
	passive_in_patrol = false,
	force_walk_while_tired = true,
	
	
	radius = 1.0, 
	size_variation_range = {0.90, 1.0}, 
	aoe_height = 1.4,
	weapon_reach = 2.5,
	follow_reach = 1.0,
	
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 2.0,
	smart_targeting_outer_width = 0.75,
	height = 1.9,

	
	has_inventory = true,
	default_inventory_template = "undead_npc_skeleton_with_shield",

	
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

	hit_mass_count = 3,
	hit_mass_counts = {3,3,4.5,6,9},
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
	
	
	threat_value = 2.5,
	
	
	debug_color = {255, 200, 40 , 40},
	debug_despawn_immunity = true,
	debug_spawn_category = "Misc",
	
	
	bone_lod_level = 1,
	
	
	smart_object_template = "chaos_marauder",

	stagger_modifier_function = function(stagger, duration, length, hit_zone_name, blackboard, breed)
		if blackboard.stagger_type == 3 then
			if stagger == 3 and blackboard.heavy_stagger_immune_time then
				stagger = 0
				duration = 0
				length = 0
			elseif stagger ~= 3 and blackboard.stagger_immune_time then
				stagger = 0
				duration = 0
				length = 0
			end
		end
		return stagger, duration, length
	end,

	BTHesitationVariations = {
		hesitate = {
			"outnumbered_1",
			"outnumbered_2",
			"outnumbered_4",
			"outnumbered_5",
			"outnumbered_6",
			"outnumbered_7",
			"outnumbered_8",
			"outnumbered_9",
		},
		hesitate_bwd = {
			"hesitate_bwd_2",
			"hesitate_bwd_3",
			"hesitate_bwd_4",
			"hesitate_bwd_5",
			"hesitate_bwd_6",
			"hesitate_bwd",
		}
	},
	
	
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
			anims = {"attack_run", "attack_run_2", "attack_run_3"},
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
			anims = {"attack_move", "attack_move_2", "attack_move_3", "attack_move_4"},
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

Breeds.pet_skeleton_with_shield = table.create_copy(Breeds.pet_skeleton_with_shield, breed_data)


local AttackIntensityPerDifficulty = {
	normal = {
		easy = { normal = 2.0 },
		normal = { normal = 2.0 },
		hard = { normal = 2.0 },
		harder = { normal = 2.0 },
		hardest = { normal = 2.0 },
		cataclysm = { normal = 2.0 },
		cataclysm_2 = { normal = 2.0 },
		cataclysm_3 = { normal = 2.0 },
		versus_base = { normal = 2.0 },
	},
	running = {
		easy = { running = 2.5 },
		normal = { running = 2.5 },
		hard = { running = 2.5 },
		harder = { running = 2.5 },
		hardest = { running = 2.5 },
		cataclysm = { running = 2.5 },
		cataclysm_2 = { running = 2.5 },
		cataclysm_3 = { running = 2.5 },
		versus_base = { running = 2.5 },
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
}


local action_data =
{
	idle = {
		
		animations = {"idle"}, 
		combat_animations = {"idle"}, 
		alerted_anims = {"alerted", "alerted_3"},
		anim_cycle_index = 0,	
	},
	combat_shout = {
		cooldown = -1,
		shout_anim = "shout",
		considerations = UtilityConsiderations.clan_rat_shout,
		action_weight = 1,
	},
	alerted = {
		alerted_anims = {"alerted", "alerted_3", "alerted_4"},
		easter_egg_alerted_anims = { "alerted_2"},
		start_anims_name =
		{
			fwd = {"alerted_fwd", "alerted_fwd_2", "alerted_fwd_3"},
			bwd = {"alerted_bwd_2", "alerted_bwd_3"},
			left = {"alerted_left", "alerted_left_2", "alerted_left_3"},
			right = {"alerted_right", "alerted_right_2", "alerted_right_3"},
		},
		start_anims_data =
		{
			alerted_fwd 	= { rad = nil, 			dir = nil },
			alerted_bwd 	= { rad = math.pi, 		dir = -1  },
			alerted_left 	= { rad = math.pi/2, 	dir = 1   },
			alerted_right 	= { rad = math.pi/2, 	dir = -1  },
			alerted_fwd_2 	= { rad = nil, 			dir = nil },
			alerted_bwd_2 	= { rad = math.pi, 		dir = -1  },
			alerted_left_2 	= { rad = math.pi/2, 	dir = 1   },
			alerted_right_2 = { rad = math.pi/2, 	dir = -1},
			alerted_fwd_3 	= { rad = nil, 			dir = nil },
			alerted_bwd_3 	= { rad = math.pi, 		dir = -1  },
			alerted_left_3 	= { rad = math.pi/2, 	dir = 1   },
			alerted_right_3 = { rad = math.pi/2, 	dir = -1}
		},
		no_hesitation = true,
	},
	reposition_on_slot = {
		action_weight = 2,
		considerations = UtilityConsiderations.reposition_on_slot,
		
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
		walk_anims = {"move_fwd_walk", "move_fwd_walk_2", "move_fwd_walk_3", "move_fwd_walk_4"},
	},
	ability_shield_bash = {
		attack_intensity_type = "push",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_warrior_push_attack,

		anims = {"ability_shield_bash"},
		impact_push_speed = 22,
		max_impact_push_speed = 18,
		damage_type = "blunt",
		damage = 0,
		range = 3.5,
		damage_angle = math.pi,
		hit_react_type = "heavy",
		fatigue_type = "blocked_slam",
		attack_direction = "right",

		push_data = {
			stagger_impact = {					
				stagger_types.heavy,
				stagger_types.medium,
				stagger_types.none,
				stagger_types.weak
			},
			stagger_duration = {1,0.5,0,0},	
			stagger_distance = 1,				
		},
		
		ignore_staggers = {
			[stagger_types.none] = true,
			[stagger_types.weak] = true,
			[stagger_types.medium] = true,
			[stagger_types.heavy] = true,
			[stagger_types.ranged_weak] = true,
			[stagger_types.ranged_medium] = true,
			[stagger_types.explosion] = false,
			[stagger_types.weakspot] = true,
			[stagger_types.pulling] = true
		},
		unblockable = true,
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,
	},
	shield_bash = {
		attack_intensity_type = "push",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_warrior_push_attack,

		attacks = {
			{
				attack_anim = {"attack_shield_bash"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				
				anim_driven = true,
				rotation_time = 0.8,
				hit_multiple_targets = true,

				range = 3.5,
				height = 1.5,
				width = 3.5,
				offset_up = 0,
				offset_forward = -1,

				push_ai = {
					stagger_impact = {					
						stagger_types.medium,
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {2,1,0,0},	
					stagger_distance = 2,				
				},
				immune_breeds = {skaven_grey_seer = true},
			}
		},

		impact_push_speed = 22,
		max_impact_push_speed = 18,
		damage_type = "blunt",
		damage = 0,
		hit_react_type = "heavy",
		fatigue_type = "blocked_slam",
		
		unblockable = true,
		attack_finished_duration = BreedTweaks.attack_finished_duration.chaos_elite,

		ignore_staggers = {
			[stagger_types.none] = true,
			[stagger_types.weak] = true,
			[stagger_types.medium] = true,
			[stagger_types.heavy] = true,
			[stagger_types.ranged_weak] = true,
			[stagger_types.ranged_medium] = true,
			[stagger_types.explosion] = false,
			[stagger_types.weakspot] = true,
			[stagger_types.pulling] = true
		},
		ignore_ai_damage = true,
	},
	taunt = {
		action_weight = 1,
		considerations = UtilityConsiderations.pet_skeleton_taunt,
		radius = 11,
		duration = 8,

		effect_name = "fx/chr_kruber_shockwave",
		sound_event = "Play_career_necro_ability_skeleton_taunt",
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
	climb = {
		
	},
	smash_door = {
		move_anim = "move_fwd",
		attack_anim = {"attack_blocker", "attack_blocker_2", "attack_blocker_3"},
		damage = 4,
		damage_type = "cutting",
		unblockable = true,
		door_attack_distance = 1,
	},
	blocked = {
		blocked_anims = {"blocked"},
		difficulty_duration = BreedTweaks.blocked_duration.chaos_roamer,
	},
	special_attack = {
		considerations = UtilityConsiderations.chaos_raider_special_attack,
		action_weight = 1,
	},
	moving_attack = {
		considerations = UtilityConsiderations.chaos_raider_moving_attack,
		action_weight = 10,
	},
	stagger = {
		scale_animation_speeds = true,
		
		custom_enter_function = function(unit, blackboard, t, action)
			assert(ScriptUnit.has_extension(unit, "ai_shield_system"), "chaos_marauder_with_shield dont have ai_shield_user_extension")

			if blackboard.shield_breaking_hit then
				blackboard.shield_breaking_hit = false
				return action.shield_break_anims[ blackboard.stagger_type ], "idle", "to_sword"
			end
			
			local ai_shield_extension = ScriptUnit.extension(unit, "ai_shield_system")
			local stagger_anims, idle_event
			local blocked_stagger = false
			local blocked_previous_attack = ai_shield_extension.blocked_previous_attack
			local using_shield = not ai_shield_extension.shield_broken
			if using_shield and not blackboard.stagger_immune_time and blocked_previous_attack then
				local is_blocking = blackboard.stagger <= 2
				ai_shield_extension:set_is_blocking(is_blocking)

				if not is_blocking then
					blackboard.stagger_time = blackboard.stagger_time + math.clamp(0.2 * blackboard.stagger,0,0.6)
				end
				if not blackboard.blocked and blackboard.stagger < 3 and action.shield_block_anims then
					blocked_stagger = true
					stagger_anims = action.shield_block_anims[ blackboard.stagger_type ]
					idle_event = "idle"
				elseif not blackboard.blocked and blackboard.stagger < 4 and action.shield_stagger_anims then
					blocked_stagger = true
					stagger_anims = action.shield_stagger_anims[ blackboard.stagger_type ]
					idle_event = blackboard.breed.shield_opening_event or "idle"
				else
					stagger_anims = action.stagger_anims[ blackboard.stagger_type ]
					idle_event = blackboard.breed.shield_opening_event or "idle"
				end
			else
				ai_shield_extension:set_is_blocking(false)
				stagger_anims = action.stagger_anims[ blackboard.stagger_type ]
				idle_event = "idle"
			end

			if blackboard.stagger_type == 3  then
				blackboard.stagger_immune_time = t + 2.25
				blackboard.heavy_stagger_immune_time = t + 1.5
			elseif blackboard.stagger_type == 6 then
				blackboard.stagger_immune_time = t + 3.5
				blackboard.heavy_stagger_immune_time = t + 3.0
			end

			if blocked_previous_attack then
				ai_shield_extension.blocked_previous_attack = false
			end
			
			return stagger_anims, idle_event
		end,
		custom_exit_function = function(unit, blackboard, t)
			local ai_shield_extension = ScriptUnit.has_extension(unit, "ai_shield_system") and ScriptUnit.extension(unit, "ai_shield_system")
			ai_shield_extension:set_is_blocking(true)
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
				fwd = {"stagger_fwd", "stagger_fwd_2", "stagger_fwd_3", "stagger_fwd_4"},
				bwd = {"stagger_bwd", "stagger_bwd_2", "stagger_bwd_3", "stagger_bwd_4"},
				left = {"stagger_left", "stagger_left_2", "stagger_left_3", "stagger_left_4", "stagger_left_5"},
				right = {"stagger_right", "stagger_right_2", "stagger_right_3", "stagger_right_4", "stagger_right_5"},
				dwn = {"stagger_medium_downward","stagger_medium_downward_2","stagger_medium_downward_3"},
			},
		},
		shield_block_anims = {
			{  
				fwd = {"stagger_shield_light"},
				bwd = {"stagger_shield_light"},
				left = {"stagger_left_shield_light"},
				right = {"stagger_right_shield_light"},
				dwn = {"stagger_shield_light"}
			},
			{  
				fwd = {"stagger_shield_medium"},
				bwd = {"stagger_shield_medium"},
				left = {"stagger_left_shield"},
				right = {"stagger_right_shield"},
				dwn = {"stagger_shield_medium"},
			},
			{  
				fwd = {"stagger_shield_medium"},
				bwd = {"stagger_shield_medium"},
				left = {"stagger_left_shield"},
				right = {"stagger_right_shield"},
				dwn = {"stagger_shield_medium"},
			},
			{  
				fwd = {"stagger_shield_light"},
				bwd = {"stagger_shield_light"},
				left = {"stagger_left_shield_light"},
				right = {"stagger_right_shield_light"}
			},
			{  
				fwd = {"stagger_shield_medium"},
				bwd = {"stagger_shield_medium"},
				left = {"stagger_left_shield"},
				right = {"stagger_right_shield"}
			},
			{  
				fwd = {"stagger_explosion_back", "stagger_explosion_back_2"},
				bwd = {"stagger_explosion_front"},
				left = {"stagger_explosion_left"},
				right = {"stagger_explosion_right"},
			},
			{  
				fwd = {"stagger_shield_medium"},
				bwd = {"stagger_shield_medium"},
				left = {"stagger_left_shield"},
				right = {"stagger_right_shield"},
				dwn = {"stagger_shield_medium"},
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_shield_medium"},
				bwd = {"stagger_shield_medium"},
				left = {"stagger_left_shield"},
				right = {"stagger_right_shield"},
				dwn = {"stagger_shield_medium"},
			},
		},
		shield_break_anims = {
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
			{  
				fwd = {"stagger_explosion_back", "stagger_explosion_back_2"},
				bwd = {"stagger_explosion_front"},
				left = {"stagger_explosion_left"},
				right = {"stagger_explosion_right"},
			},
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_shield_medium_break"},
				bwd = {"stagger_shield_medium_break"},
				left = {"stagger_shield_medium_break"},
				right = {"stagger_shield_medium_break"},
				dwn = {"stagger_shield_medium_break"}
			},
		},
		shield_stagger_anims = {
			{  
				fwd = {"stagger_bwd_shield_light"},
				bwd = {"stagger_bwd_shield_light"},
				left = {"stagger_bwd_shield_light"},
				right = {"stagger_bwd_shield_light"},
				dwn = {"stagger_bwd_shield_light"}
			},
			{  
				fwd = {"stagger_bwd_shield"},
				bwd = {"stagger_bwd_shield"},
				left = {"stagger_bwd_shield"},
				right = {"stagger_bwd_shield"},
				dwn = {"stagger_bwd_shield"}
			},
			{  
				fwd = {"stagger_bwd_shield_heavy"},
				bwd = {"stagger_bwd_shield_heavy"},
				left = {"stagger_bwd_shield_heavy"},
				right = {"stagger_bwd_shield_heavy"},
				dwn = {"stagger_bwd_shield_heavy"}
			},
			{  
				fwd = {"stagger_bwd_shield_light"},
				bwd = {"stagger_bwd_shield_light"},
				left = {"stagger_bwd_shield_light"},
				right = {"stagger_bwd_shield_light"},
				dwn = {"stagger_bwd_shield_light"}
			},
			{  
				fwd = {"stagger_bwd_shield"},
				bwd = {"stagger_bwd_shield"},
				left = {"stagger_bwd_shield"},
				right = {"stagger_bwd_shield"},
				dwn = {"stagger_bwd_shield"}
			},
			{  
				fwd = {"stagger_explosion_back", "stagger_explosion_back_2"},
				bwd = {"stagger_explosion_front"},
				left = {"stagger_explosion_left"},
				right = {"stagger_explosion_right"},
			},
			{  
				fwd = {"stagger_bwd_shield"},
				bwd = {"stagger_bwd_shield"},
				left = {"stagger_bwd_shield"},
				right = {"stagger_bwd_shield"},
				dwn = {"stagger_bwd_shield"}
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_bwd_shield_heavy"},
				bwd = {"stagger_bwd_shield_heavy"},
				left = {"stagger_bwd_shield_heavy"},
				right = {"stagger_bwd_shield_heavy"},
				dwn = {"stagger_bwd_shield_heavy"}
			},
		},
	},
	follow_owner = {

	},
}
action_data.fallback_idle = action_data.idle 

BreedActions.pet_skeleton_with_shield = table.create_copy(BreedActions.pet_skeleton_with_shield, action_data)