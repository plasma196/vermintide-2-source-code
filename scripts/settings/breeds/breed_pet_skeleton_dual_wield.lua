local stagger_types = require "scripts/utils/stagger_types"

local ABILITY_STAGGERS_IGNORED = {
	[stagger_types.none] = false,
	[stagger_types.weak] = false,
	[stagger_types.medium] = false,
	[stagger_types.heavy] = false,
	[stagger_types.ranged_weak] = false,
	[stagger_types.ranged_medium] = false,
	[stagger_types.explosion] = true,
	[stagger_types.weakspot] = false,
	[stagger_types.pulling] = false
}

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
	ai_strength = 0.8,

	 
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
	infighting = InfightingSettings.skeleton_pet,
	max_commander_distance = 28, 

	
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

	damage_multiplier_vs_ai = 0.125,

	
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
	height = 1.6,

	
	has_inventory = true,
	default_inventory_template = "undead_npc_skeleton_dual_wield",

	
	max_health = {37*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  37*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  55*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  65*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  100*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  150*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  150*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  150*CareerConstants.bw_necromancer.pet_balance_health_modifier,
				  37*CareerConstants.bw_necromancer.pet_balance_health_modifier,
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

Breeds.pet_skeleton_dual_wield = table.create_copy(Breeds.pet_skeleton_dual_wield, breed_data)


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
	frenzy = {
		easy = { frenzy = 5.0, normal = 2.5 },
		normal = { frenzy = 5.0, normal = 2.5 },
		hard = { frenzy = 5.0, normal = 2.5 },
		harder = { frenzy = 5.0, normal = 2.5 },
		hardest = { frenzy = 5.0, normal = 2.5 },
		cataclysm = { frenzy = 5.0, normal = 2.5 },
		cataclysm_2 = { frenzy = 5.0, normal = 2.5 },
		cataclysm_3 = { frenzy = 5.0, normal = 2.5 },
		versus_base = { frenzy = 5.0, normal = 2.5 },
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
	explode = {
		action_weight = 1,
		considerations = UtilityConsiderations.pet_skeleton_explode,
	},
	explode_fallback = {
		action_weight = 1,
		considerations = UtilityConsiderations.pet_skeleton_explode_follow,
	},
	follow_explode = {
		action_weight = 1,
		considerations = UtilityConsiderations.pet_skeleton_explode_follow,

		skip_start_anim_if_moving = true,
		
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
			if blackboard.stagger_type == 3  then
				blackboard.stagger_immune_time = t + 2.25
				blackboard.heavy_stagger_immune_time = t + 1.5
			elseif blackboard.stagger_type == 6 then
				blackboard.stagger_immune_time = t + 3.5
				blackboard.heavy_stagger_immune_time = t + 3.0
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
				fwd = {"stagger_fwd", "stagger_fwd_2", "stagger_fwd_3", "stagger_fwd_4"},
				bwd = {"stagger_bwd", "stagger_bwd_2", "stagger_bwd_3", "stagger_bwd_4"},
				left = {"stagger_left", "stagger_left_2", "stagger_left_3", "stagger_left_4", "stagger_left_5"},
				right = {"stagger_right", "stagger_right_2", "stagger_right_3", "stagger_right_4", "stagger_right_5"},
				dwn = {"stagger_medium_downward","stagger_medium_downward_2","stagger_medium_downward_3"},
			},
		},
	},

	follow_owner = {

	},

	sweep_attack = {
		attack_intensity_type = "normal",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.marauder_attack,
		

		attacks = {
			{		
				attack_anim = {"attack_double_cross_01", "attack_double_cross_02"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				triggers_anim_cb_damage_multiple_times = true,

				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 2*math.pi,

				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.5,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0,0,0},	
					stagger_distance = 0.,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{		
				attack_anim = {"attack_double_slash_01"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				triggers_anim_cb_damage_multiple_times = true,

				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 2*math.pi,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.5,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0,0,0},	
					stagger_distance = 0.5,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{		
				attack_anim = { "attack_double_slash_02", "attack_stab_slash_01"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				triggers_anim_cb_damage_multiple_times = true,

				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 2*math.pi,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.5,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0,0,0},	
					stagger_distance = 0.5,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{		
				attack_anim = {"attack_cross_01", "attack_cross_02", "attack_slash_01"},
				attack_time = math.huge,
				lock_attack_time = 2.1,

				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 2*math.pi,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 2.5,
				offset_up = 0,
				offset_forward = 0,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0,0,0},	
					stagger_distance = 0.5,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{		
				attack_anim = {"attack_stab_01", "attack_stab_02"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				triggers_anim_cb_damage_multiple_times = true,

				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 2*math.pi,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 1,
				offset_up = 0,
				offset_forward = 0.5,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0,0,0},	
					stagger_distance = 0.5,				
				},
				immune_breeds = {skaven_grey_seer = true},
			},
			{		
				attack_anim = {"attack_tripple_slash_01"},
				attack_time = math.huge,
				lock_attack_time = 2.1,
				triggers_anim_cb_damage_multiple_times = true,

				anim_driven = true,
				rotation_time = 1,
				rotation_speed = 2*math.pi,
				hit_multiple_targets = true,

				range = 4,
				height = 1.5,
				width = 1,
				offset_up = 0,
				offset_forward = 0.5,

				push_ai = {
					stagger_impact = {					
						stagger_types.weak,
						stagger_types.none,
						stagger_types.none,
						stagger_types.none
					},
					stagger_duration = {1,0,0,0},	
					stagger_distance = 0.5,				
				},
				immune_breeds = {skaven_grey_seer = true},
			}
		},

		fatigue_type = BreedTweaks.fatigue_types.roamer.normal_attack,
		damage_type = "cutting",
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
			versus_base  = {6, 3, 9, 0, 5, 2},
		},
		ignore_ai_damage = true,

		hit_ai_func = hit_ai_func,
	},
}


action_data.command_attack = table.clone(action_data.sweep_attack)
action_data.command_attack.considerations = UtilityConsiderations.command_attack

action_data.fallback_idle = action_data.idle 

BreedActions.pet_skeleton_dual_wield = table.create_copy(BreedActions.pet_skeleton_dual_wield, action_data)