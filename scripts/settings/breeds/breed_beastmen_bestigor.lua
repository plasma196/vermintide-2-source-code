local stagger_types = require "scripts/utils/stagger_types"

local breed_data = {
	
	base_unit = "units/beings/enemies/beastmen_bestigor/chr_beastmen_bestigor",

	animation_sync_rpc = "rpc_sync_anim_state_5",
	unit_template = "ai_unit_beastmen_bestigor", 
	hit_effect_template = "HitEffectsBeastmenGor", 
	animation_movement_template = "beastmen_bestigor",

	
	ai_toughness = 4,
	ai_strength = 3,

	exchange_order = 3,
	race = "beastmen",
	elite = true,

	
	proximity_system_check = true, 

	
	behavior = "bestigor",
	horde_behavior ="bestigor",
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	has_running_attack = true,
	flingable = true,
	vortexable = true,

	is_always_spawnable = true,

	
	perception = "perception_regular_update_aggro",
	target_selection = "pick_bestigor_target_with_weights",
	perception_previous_attacker_stickyness_value = 0,
	perception_exceptions = { poison_well = true, wizard_destructible = true,	},
	detection_radius = 30,
	line_of_sight_distance_sq = 30*30,
	perception_weights = {
		aggro_decay_per_sec = 1,
		targeted_by_other_special = - 10,	
		target_stickyness_duration_a = 2,	
		target_stickyness_bonus_a = 50,		
		target_stickyness_duration_b = 10,	
		target_stickyness_bonus_b = 10,		
		max_distance = 50,					
		distance_weight = 100,				
		target_disabled_mul = 0.15,
		target_outside_navmesh_mul = 0.5,
		target_catapulted_mul = 0.5,		
		old_target_aggro_mul = 1,			
		target_disabled_aggro_mul = 0,		
		target_targeted_by_other_charge = 0.2,
		target_is_charged = 0.2,		
	},
	
	
	patrol_passive_perception = "perception_regular",
	patrol_active_perception = "perception_regular_update_aggro",
	patrol_passive_target_selection = "patrol_passive_target_selection",
	patrol_active_target_selection = "storm_patrol_death_squad_target_selection",
	patrol_detection_radius = 10,
	panic_close_detection_radius_sq = 3*3,

	
	walk_speed = 2.75,
	run_speed = 4.8,
	enter_walk_distance = 2.5,
	leave_walk_distance = 4.5,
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
	slot_template = "beastmen_elite",
	infighting = InfightingSettings.small,
	passive_in_patrol_start_anim = "move_fwd",
	passive_in_patrol = true,
	
	
	size_variation_range = {1.35, 1.375},
	aoe_height = 1.7,
	aoe_radius = 0.4,
	radius = 1,
	weapon_reach = 2.0,
	follow_reach = 1.0,
	player_locomotion_constrain_radius = 0.7,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 2.5, 
	smart_targeting_outer_width = 1.0,
	height = 1.75,
	
	
	has_inventory = true,
	default_inventory_template = "beastmen_bestigor_2h_axe",

	
	no_stagger_damage_reduction = true,
	max_health = BreedTweaks.max_health.bestigor,
	stagger_resistance = 2.25,
	diff_stagger_resist = BreedTweaks.diff_stagger_resist.bestigor,
	hit_mass_counts = BreedTweaks.hit_mass_counts.bestigor,
	stagger_duration = BreedTweaks.stagger_duration.bestigor,
	stagger_reduction = BreedTweaks.stagger_reduction.bestigor,
	stagger_threshold_light = 0.5,
	bloodlust_health = BreedTweaks.bloodlust_health["beastmen_elite"],
	poison_resistance = 100,
	armor_category = 2,
	hit_mass_count = 5,
	no_stagger_duration = false,
	scale_death_push = 0.7,

	
	bots_should_flank = true,
	is_bot_threat = true,
	is_bot_aid_threat = true,

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "medium",
	},
	
	
	wwise_voice_switch_group = "beastmen_bestigor_vce",
	wwise_voices = {"bestigor_vce_profile_a", "bestigor_vce_profile_b","bestigor_vce_robert_vernon"},
	death_sound_event = "Play_enemy_bestigor_die_short_vce",
	attack_player_sound_event = "Play_enemy_bestigor_attack_short_vce",
	attack_general_sound_event = "Play_enemy_bestigor_attack_short_husk_vce",
	backstab_player_sound_event = "Play_enemy_bestigor_attack_player_back_vce",
	push_sound_event = "Play_generic_pushed_impact_large",
	use_backstab_vo = true,
	dialogue_source_name = "beastmen_bestigor",
	uses_attack_sfx_callback = true, 
	trigger_dialogue_on_target_switch = true,
	
	
	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 8,

	
	awards_positive_reinforcement_message = true,

	
	debug_color = { 255, 200, 0 , 170 },

	
	bone_lod_level = 1,
	animation_merge_options = {
		idle_animation_merge_options = {},
		walk_animation_merge_options = {},
		move_animation_merge_options = {},
	},

	
	smart_object_template = "special",

	stagger_modifier_function = function(stagger_type, duration, length, hit_zone_name, blackboard, breed)
		if blackboard.stagger_type == stagger_types.heavy then
			if stagger_type == stagger_types.heavy and blackboard.heavy_stagger_immune_time then
				stagger_type = stagger_types.none
				duration = 0
				length = 0
			elseif stagger_type ~= stagger_types.heavy and blackboard.stagger_immune_time then
				stagger_type = stagger_types.none
				duration = 0
				length = 0
			end
		end
		return stagger_type, duration, length
	end,
	
	
	run_on_spawn = AiBreedSnippets.on_beastmen_bestigor_spawn,
	run_on_update = AiBreedSnippets.on_beastmen_bestigor_update,
	
	

	hitzone_multiplier_types = {
		head = "headshot",
	},
	
	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_neck", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_neck", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_spine1", "c_spine", "c_hips" }, push_actors = { "j_neck", "j_spine1", "j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftshoulder", "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_spine1", "j_leftshoulder", "j_leftarm" } },
		right_arm = { prio = 3, actors = { "c_rightshoulder", "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_spine1", "j_rightshoulder", "j_rightarm" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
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
		c_leftshoulder = "j_leftshoulder",
		c_leftarm = "j_leftarm",
		c_leftforearm = "j_leftforearm",
		c_lefthand = "j_lefthand",
		c_neck = "j_neck",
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
}

Breeds.beastmen_bestigor = table.create_copy(Breeds.beastmen_bestigor, breed_data)
Breeds.beastmen_bestigor_dummy = table.create_copy(Breeds.beastmen_bestigor_dummy, breed_data)
Breeds.beastmen_bestigor_dummy.behavior = "beastmen_dummy"
Breeds.beastmen_bestigor_dummy.horde_behavior = "beastmen_dummy"
Breeds.beastmen_bestigor_dummy.debug_spawn_category = "Misc"
Breeds.beastmen_bestigor_dummy.perception = "perception_no_seeing"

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
		versus_base = { sweep = 3.0, normal = 1.5 },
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
	alerted = {
		cooldown = -1,
		start_anims_name =
		{
			fwd = "alerted_fwd",
			bwd = "alerted_bwd",
			left = "alerted_left",
			right = "alerted_right",
		},
		start_anims_data =
		{
			alerted_fwd 	= { rad = nil, 			dir = nil },
			alerted_bwd 	= { rad = math.pi, 		dir = -1  },
			alerted_left 	= { rad = math.pi/2, 	dir = 1   },
			alerted_right 	= { rad = math.pi/2, 	dir = -1  }
		},
		action_weight = 1,
		no_hesitation = true,
	},
	follow = {
		cooldown = -1,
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
		considerations = UtilityConsiderations.clan_rat_follow,
		action_weight = 1,
	},
	combat_step = {
		action_weight = 1,
		considerations = UtilityConsiderations.chaos_warrior_combat_step,
		start_anims_data =
		{
			combat_step_fwd 	= { rad = nil, 			dir = nil },
			combat_step_bwd 	= { rad = math.pi, 		dir = -1  },
			combat_step_left 	= { rad = math.pi/2, 	dir = 1   },
			combat_step_right 	= { rad = math.pi/2, 	dir = -1  },
		},
	},
	special_attack = {
		considerations = UtilityConsiderations.storm_vermin_special_attack,
		action_weight = 1,
	},
	running_attack = {
		considerations = UtilityConsiderations.storm_vermin_running_attack,
		action_weight = 10,
	},
	special_attack_cleave = {
		action_weight = 1,
		considerations = UtilityConsiderations.bestigor_cleave_attack,
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		cooldown = 1.0,
		move_anim = "move_fwd",
		attack_anim = "attack_special",
		knocked_down_attack_threshold = 0.6,
		knocked_down_attack_anim ={"attack_downed"},
		damage = 30,	
		difficulty_damage = BreedTweaks.difficulty_damage.elite_attack_heavy,
		fatigue_type = BreedTweaks.fatigue_types.elite_cleave.normal_attack,
		damage_type = "cutting",
		hit_react_type = "heavy",
		range = 3,
		height = 3,
		width = 0.4,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 1.0,
		ignore_staggers = {
			true,
			false,
			false,
			true,
			true,
			false,
		},
		bot_threat_duration = 0.7,
		bot_threat_start_time = 0.5,
		attack_finished_duration = BreedTweaks.attack_finished_duration.beastmen_elite,
	},
	special_attack_sweep = {
		action_weight = 1,
		considerations = UtilityConsiderations.bestigor_sweep_attack,
		attack_intensity_type = "sweep",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		cooldown = 1.0,
		move_anim = "move_fwd",
		attack_anim = {"attack_pounce","attack_pounce_2"},
		step_attack_anim = {"attack_move","attack_move_2"},
		knocked_down_attack_threshold = 0.6,
		knocked_down_attack_anim = {"attack_downed"},
		damage = 20,
		difficulty_damage = BreedTweaks.difficulty_damage.elite_attack,
		fatigue_type = BreedTweaks.fatigue_types.elite_sweep.normal_attack,
		damage_type = "cutting",
		hit_react_type = "medium",
		range = 2.4,
		height = 0.5,
		width = 2,
		offset_forward = 0.5,
		offset_up = 0.7,
		rotation_time = 1.0,
		ignore_staggers = {
			false,
			false,
			false,
			false,
			false,
			false,
		},
		bot_threat_duration = 0.7,
		bot_threat_start_time = 0.5,
		attack_finished_duration = BreedTweaks.attack_finished_duration.beastmen_elite,
	},
	push_attack = {
		attack_intensity_type = "push",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 1,
		considerations = UtilityConsiderations.storm_vermin_push_attack,
		
		attack_anim = "attack_push",
		fatigue_type = "sv_push",
		damage_type = "blunt",
		impact_push_speed = 7,
		max_impact_push_speed = 8,
		damage = 0,
		hit_react_type = "heavy",
		ignore_staggers = {
			true,
			false,
			false,
			true,
			true,
			false,
		},
		unblockable = true,
		attack_finished_duration = BreedTweaks.attack_finished_duration.beastmen_elite,
	},
	utility_action = {
		name = "utility_action",
		fail_cooldown = 0.1,
	},
	charge_attack = {
		cooldown = -1,
		attack_intensity_type = "charge",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		action_weight = 8,
		considerations = UtilityConsiderations.beastmen_charge,
		disable_path_splines_on_exit = true,
		fallback_to_idle = true,
		
		
		charge_rotation_speed = 5,
		charge_speed_min = 8, 					
		charge_speed_max = 10,					
		charge_max_speed_at = 3, 				
		charge_at_max_speed_duration = 3,		

		animation_move_speed = 10,				
		slow_down_speed = 1.0,					
		slow_down_start_time = 0.55,			
		cancel_slow_down_speed = 2,				
		hit_target_slow_down_speed = 3,			

		target_extrapolation_length_scale = 50, 

		charge_notification_sound_event = "Play_boss_aggro_enter", 
		
		min_slowdown_angle = 20,
		max_slowdown_angle = 40,
		max_slowdown_percentage = 0.25, 		

		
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
			max_angle_to_allow = 60,

			
			enter_thresholds = {
				short 	= 4,
				medium 	= 7.5,
				far 	= 10,
			},
			
			velocity_scaling = {
				short 	= 0.6,
				medium 	= 1.1,
				far 	= 1.7,
			},
			
			animations = {
				short 	= "charge_lunge_short",
				medium 	= "charge_lunge_medium",
				far 	= "charge_lunge_far",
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
		align_to_target_animation = "turn_bwd",
		start_align_t = 5/30,							
		end_align_t = 17/30,							

		
		wall_collision_check_range = 0.75,
		radius = 1.25,
		head_radius = 1.3,
		hit_ai_radius = 1,
		target_dodged_radius = 0.5, 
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

		
		damage = 20,
		difficulty_damage = {
			easy = 5,
			normal = 5,
			hard = 7,
			harder = 10,
			hardest = 20,
			cataclysm = 20,
			cataclysm_2 = 20,
			cataclysm_3 = 20,
			versus_base = 5,
		},

		fatigue_type = "blocked_charge",
		damage_type = "cutting",
		hit_react_type = "heavy",

		ignore_ai_damage = true,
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
		damage = 10,
		damage_type = "cutting",
		hit_react_type = "medium",
		unblockable = true,
	},
	blocked = {
		blocked_anims = {"blocked", "blocked_2"},
		difficulty_duration = BreedTweaks.blocked_duration.beastmen_elite,
	},
	stagger = {
		custom_enter_function = function(unit, blackboard, t, action)
			local charge_stagger = blackboard.charge_stagger
			local stagger_anims, override_rotation

			if blackboard.standard_bearer_stagger then
				local stagger_anims = action.standard_stagger_anims[blackboard.stagger_type]
				blackboard.standard_bearer_stagger = nil
				return stagger_anims, "idle"
			end

			if charge_stagger and not (blackboard.stagger_type == stagger_types.explosion or blackboard.stagger_type == stagger_types.weak ) then
				stagger_anims = action.charge_stagger_anims[blackboard.stagger_type]
				blackboard.charge_stagger = nil
				local impact_dir = blackboard.stagger_direction:unbox()
				local new_impact_dir = Quaternion.forward(Unit.local_rotation(unit, 0)) + Vector3.flat(impact_dir) * 0.5

				blackboard.stagger_direction:store(Vector3.normalize(new_impact_dir))
				override_rotation = Quaternion.look(Vector3.normalize(new_impact_dir))

			else
				stagger_anims = action.stagger_anims[blackboard.stagger_type]
			end
			
			if blackboard.stagger_type == stagger_types.heavy  then
				blackboard.stagger_immune_time = t + 2.25
				blackboard.heavy_stagger_immune_time = t + 1.5
			elseif blackboard.stagger_type == stagger_types.explosion then
				blackboard.stagger_immune_time = t + 3.5
				blackboard.heavy_stagger_immune_time = t + 3.0
			end

			return stagger_anims, "idle", nil, override_rotation
		end,
		stagger_anims = {
			{  
				fwd = {"stun_fwd_sword","stun_fwd_sword_2"},
				bwd = {"stun_bwd_sword","stun_bwd_sword_2","stun_bwd_sword_3"},
				left = {"stun_left_sword","stun_left_sword_2"},
				right = {"stun_right_sword","stun_right_sword_2","stun_right_sword_3"} ,
				
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd","stagger_bwd_2","stagger_bwd_3","stagger_bwd_4"},
				left = {"stagger_left"},
				right = {"stagger_right"} ,
				
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd","stagger_bwd_2","stagger_bwd_3","stagger_bwd_4"},
				left = {"stagger_left_heavy","stagger_left_heavy_2","stagger_left_heavy_3"},
				right = {"stagger_right_heavy_3"},
			},
			{  
				fwd = {"stun_ranged_fwd"},
				bwd = {"stun_ranged_bwd"},
				left = {"stun_ranged_left"},
				right = {"stun_ranged_right"}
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
				bwd = {"stagger_bwd","stagger_bwd_2","stagger_bwd_3","stagger_bwd_4"},
				left = {"stagger_left_heavy","stagger_left_heavy_2","stagger_left_heavy_3"},
				right = {"stagger_right_heavy_3"},
			},
		},
		charge_stagger_anims = {
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_charge"},
				left = {"stagger_left_charge"},
				right = {"stagger_right_charge"},
			},
		},
		standard_stagger_anims = {
			{  
				fwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				bwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				left = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				right = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"} ,
				
			},
			{  
				fwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				bwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				left = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				right = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"} ,
				
			},
			{  
				fwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				bwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				left = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				right = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"}
			},
			{  
				fwd = {"stun_ranged_fwd"},
				bwd = {"stun_ranged_bwd"},
				left = {"stun_ranged_left"},
				right = {"stun_ranged_right"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd_stab"},
				left = {"stagger_left"},
				right = {"stagger_right"}
			},
			{  
				fwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				bwd = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				left = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"},
				right = {"stagger_fwd_cheer_1","stagger_fwd_cheer_2","stagger_fwd_cheer_3"}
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
				bwd = {"stagger_bwd","stagger_bwd_2","stagger_bwd_3","stagger_bwd_4"},
				left = {"stagger_left","stagger_left_heavy_2"},
				right = {"stagger_right","stagger_right_heavy_2"} ,
				
			},
		}
	}
}

BreedActions.beastmen_bestigor = table.create_copy(BreedActions.beastmen_bestigor, action_data)
