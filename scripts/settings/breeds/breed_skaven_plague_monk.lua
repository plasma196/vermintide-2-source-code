local stagger_types = require "scripts/utils/stagger_types"

local MOVING_STAGGERS = {"stagger_run_light_bwd","stagger_run_light_bwd_2"}
local MOVING_HVY_STAGGERS = {"stagger_run_heavy_bwd","stagger_run_heavy_bwd_2"}


local breed_data = {
	base_unit = "units/beings/enemies/skaven_plague_monk/chr_skaven_plague_monk",
	animation_sync_rpc = "rpc_sync_anim_state_9",
	unit_template = "ai_unit_plague_monk",
	hit_effect_template = "HitEffectsSkavenPlagueMonk",
	race = "skaven",
	elite = true,

	
	ai_toughness = 2,
	ai_strength = 3,

	has_inventory = true,
	default_inventory_template = "dual_sword",
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	passive_walk_speed = 2.0,
	walk_speed = 3.25,
	run_speed = 5.5,
	bone_lod_level = 1,
	size_variation_range = nil, 
	attack_start_slow_fraction = 0.25,
	attack_start_slow_factor_time = 0.2,
	dodge_timer = 0.15,
	exchange_order = 3,
	flingable = true,
	vortexable = true,

	is_always_spawnable = true,
	
	is_bot_threat = true,
	
	proximity_system_check = true,

	animation_merge_options = {
		idle_animation_merge_options 			= {},
		move_animation_merge_options 			= {},
		walk_animation_merge_options 			= {},
		interest_point_animation_merge_options 	= {},
	},

	hitzone_multiplier_types = {
		head = "headshot",
	},

	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_neck" , "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_neck" , "j_spine1" } },
		neck1 = 	{ prio = 1, actors = { "c_neck1" }, push_actors = { "j_head", "j_neck1" , "j_spine1" }}, 
		torso = 	{ prio = 2, actors = { "c_spine2", "c_spine", "c_hips" }, push_actors = { "j_neck" , "j_spine1" , "j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_spine1", "j_leftshoulder" , "j_leftarm" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_spine1", "j_rightshoulder" , "j_rightarm" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		tail = 		{ prio = 3, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = { "j_hips" , "j_taill" } },
		full = 		{ prio = 4, actors = {} },
		afro = 		{ prio = 5, actors = { "c_afro" } },
	},

	hitbox_ragdoll_translation = {
		c_hips = "j_hips",
		c_leftupleg = "j_leftupleg",
		c_leftleg = "j_leftleg",
		c_leftfoot = "j_leftfoot",
		c_lefttoebase = "j_lefttoebase",
		c_rightupleg = "j_rightupleg",
		c_rightleg = "j_rightleg",
		c_rightfoot = "j_rightfoot",
		c_righttoebase = "j_righttoebase",
		c_spine = "j_spine",
		c_spine2 = "j_spine1",
		c_leftarm = "j_leftarm",
		c_leftforearm = "j_leftforearm",
		c_lefthand = "j_lefthand",
		c_neck = "j_neck",
		c_neck1 = "j_neck1",
		c_head = "j_head",
		c_rightarm = "j_rightarm",
		c_rightforearm = "j_rightforearm",
		c_righthand = "j_righthand",
		c_tail1 = "j_taill",
		c_tail2 = "j_tail2",
		c_tail3 = "j_tail3",
		c_tail4 = "j_tail4",
		c_tail5 = "j_tail5",
		c_tail6 = "j_tail6",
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
		j_neck1 = 0.3,
		j_head = 0.3,
		j_rightshoulder = 0.3,
		j_rightarm = 0.2,
		j_rightforearm = 0.2,
		j_righthand = 0.2,
		j_taill = 0.05,
		j_tail2 = 0.05,
		j_tail3 = 0.05,
		j_tail4 = 0.05,
		j_tail5 = 0.05,
		j_tail6 = 0.05,

	},

	perception = "perception_regular",
	perception_exceptions = {
			poison_well = true,
			wizard_destructible = true,
		},
	perception_previous_attacker_stickyness_value = 0,

	target_selection = "pick_closest_target_with_spillover",
	horde_target_selection = "horde_pick_closest_target_with_spillover",

	behavior = "plague_monk",
	horde_behavior = "plague_monk",
	slot_template = "skaven_elite",
	infighting = InfightingSettings.small,

	max_health = BreedTweaks.max_health.plague_monk, 
	bloodlust_health = BreedTweaks.bloodlust_health["skaven_elite"],
	poison_resistance = 100,
	armor_category = 5,
	
	
	stagger_resistance = 1.5,
	diff_stagger_resist = BreedTweaks.diff_stagger_resist.plague_monk,
	
	stagger_reduction = BreedTweaks.stagger_reduction.plague_monk,
	
	
	stagger_threshold_light = 0.75,
	stagger_threshold_medium = 2.0,
	stagger_threshold_heavy = 3,
	stagger_threshold_explosion = 5,
	
	stagger_duration = BreedTweaks.stagger_duration.plague_monk,
	stagger_duration_difficulty_mod = BreedTweaks.stagger_duration_difficulty_mod.default,
	
	hit_mass_count = 2.5,
	hit_mass_counts = BreedTweaks.hit_mass_counts.plague_monk,

	radius = 2.0,
	weapon_reach = 2.0,	
	detection_radius = 24,
	during_horde_detection_radius = 12,

	num_push_anims = { push_backward=2 },
	smart_object_template = "special",
	
	wwise_voice_switch_group = "plague_monk_vce_variations",
	wwise_voices = {"plague_monk_high", "plague_monk_medium", "plague_monk_low"},
	dialogue_source_name = "skaven_plague_monk",

	
	attack_player_sound_event = "Play_plague_monk_frenzy_attack_vce",
	attack_general_sound_event = "Play_plague_monk_frenzy_attack_vce",
	backstab_player_sound_event = "Play_plague_monk_attack_player_back_vce",
	death_sound_event = "Play_enemy_plague_monk_death_new_vce",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "small",
	},
	


	aoe_height = 1.4,
	allow_aoe_push = true,
	height = 1.7,

	has_running_attack = true,
	debug_color = { 255, 200, 40 , 40 },
	player_locomotion_constrain_radius = 0.7,
	threat_value = 5,
	smart_targeting_width = 0.2,
		
	
	awards_positive_reinforcement_message = true,
	
	berzerking_stagger_time = 0.65,
	berzerker_alert = true,
	run_speed_interpolation_factor = 0.5,
	using_combo = true,

	use_backstab_vo = true,
	
	
	
	
	
	
	
}

Breeds.skaven_plague_monk = table.create_copy(Breeds.skaven_plague_monk, breed_data)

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
}

local DEFAULT_ALLOWED_STAGGERS = {	true, false, false, true, true, false, true }
local OPENING_ALLOWED_STAGGERS = {	true, true, true, true, true, true, true }
local JUMPATTACK_ALLOWED_STAGGERS = {	false, false, false, false, false, true, false }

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
	running_attack = {
		attack_intensity_type = "running",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		moving_attack = true,
		
		default_attack = {
			anims = "attack_move",
		},
		damage = 3,
		difficulty_damage = BreedTweaks.difficulty_damage.skaven_roamer_attack,
		considerations = UtilityConsiderations.clan_rat_running_attack,
		fatigue_type = BreedTweaks.fatigue_types.roamer.running_attack,
		damage_type = "cutting",
		action_weight = 10,
		diminishing_damage = {},
		difficulty_diminishing_damage = BreedTweaks.diminishing_damage_and_cooldown.berzerker,
		dodge_window_start = BreedTweaks.dodge_windows.running_attack,
		dodge_window_duration = BreedTweaks.dodge_window_durations.running_attack,
		player_push_speed = 3,
	},
	normal_attack = {
		attack_intensity_type = "normal",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		move_anim = "move_fwd",
		default_attack = {
			anims = "attack_pounce",
		},
		high_attack = {
			z_threshold = 1.5,
			anims = {"attack_pounce", "attack_pounce", "attack_pounce", "attack_pounce"},
			damage_box_range = { flat = 1.5, up = 3.80,	down = 0, }
		},
		mid_attack = {		
			z_threshold = -0.6,
			flat_threshold = 1.5,
			anims = {"attack_pounce", "attack_pounce", "attack_pounce"},
			damage_box_range = {flat = 2, up = 1.7, down = -2,}
		},
		low_attack = {
			z_threshold = -0.6,
			anims = {"attack_pounce", "attack_pounce", "attack_pounce"},
			damage_box_range = {flat = 1, up = 1.7,	down = -3,}
		},
		knocked_down_attack = {
			z_threshold = 0.6,
			anims ={"attack_pounce_down", "attack_pounce_down_2"},
			damage_box_range = {flat = 1, up = 1.7,	down = -3,}
		},
		target_type_exceptions = {
			poison_well = {
				anims = "poison_well",
				damage_box_range = { flat = 2, up = 1.7, down = -0.75 },
			}
		},
				
		damage = 3,
		cooldown = 3,
		difficulty_damage = BreedTweaks.difficulty_damage.skaven_roamer_attack,
		considerations = UtilityConsiderations.plague_monk_normal_attack,
		fatigue_type = BreedTweaks.fatigue_types.roamer.normal_attack,
		damage_type = "cutting",
		action_weight = 1,
		diminishing_damage = {},
		difficulty_diminishing_damage = BreedTweaks.diminishing_damage_and_cooldown.berzerker,
		dodge_window_start = BreedTweaks.dodge_windows.normal_attack,
		dodge_window_duration = BreedTweaks.dodge_window_durations.normal_attack,
		player_push_speed = 3,
		





















































 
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
		attack_anim = "attack_pounce",
		damage = 1,
		damage_type = "cutting",
		unblockable = true,
	},
	blocked = {
		blocked_anims = {"blocked", "blocked_2", "blocked_3"},
		difficulty_duration = BreedTweaks.blocked_duration.skaven_elite,
	},
	stagger = {
		moving_stagger_threshold = 3,
		moving_stagger_minimum_destination_distance = 3,
		custom_enter_function = function(unit, blackboard, t, action)
			local combo = blackboard.combo_attack_data
			if combo and combo.aborted then
				local berzerker_stagger_multiplier = blackboard.stagger_type <= stagger_types.heavy and math.clamp(blackboard.stagger_type-1,1,1.5) or 1
				if blackboard.stagger_type ~= stagger_types.explosion and blackboard.stagger_type ~= stagger_types.heavy then
					blackboard.stagger_ignore_anim_cb = true

					blackboard.stagger_time = t + (blackboard.breed.berzerking_stagger_time * berzerker_stagger_multiplier)
				end
			end
			local stagger_anims = action.stagger_anims[blackboard.stagger_type]
			return stagger_anims, "idle"
		end,
		scale_animation_speeds = true,
		stagger_anims = {
			{  
				fwd = {"stun_bwd_sword"},
				bwd = {"stun_fwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"},
				dwn = {"stun_bwd_sword"},
				moving_fwd = MOVING_STAGGERS,
				moving_bwd = MOVING_STAGGERS,
				moving_left = MOVING_STAGGERS,
				moving_right = MOVING_STAGGERS,
				moving_dwn = MOVING_STAGGERS,
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd", "stagger_bwd_2"},
				left = {"stagger_left"},
				right = {"stagger_right"},
				dwn = {"stun_bwd_sword"},
				moving_fwd = MOVING_STAGGERS,
				moving_bwd = MOVING_STAGGERS,
				moving_left = MOVING_STAGGERS,
				moving_right = MOVING_STAGGERS,
				moving_dwn = MOVING_STAGGERS,
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd", "stagger_bwd_2"},
				left = {"stagger_left"},
				right = {"stagger_right"},
				dwn = {"stun_bwd_sword"},
				moving_fwd = MOVING_HVY_STAGGERS,
				moving_bwd = MOVING_HVY_STAGGERS,
				moving_left = MOVING_HVY_STAGGERS,
				moving_right = MOVING_HVY_STAGGERS,
				moving_dwn = MOVING_HVY_STAGGERS,
			},
			{  
				fwd = {"stun_bwd_sword"},
				bwd = {"stun_fwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"},
				moving_fwd = MOVING_STAGGERS,
				moving_bwd = MOVING_STAGGERS,
				moving_left = MOVING_STAGGERS,
				moving_right = MOVING_STAGGERS,
				moving_dwn = MOVING_STAGGERS,
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_short_bwd", "stagger_short_bwd_2"},
				left = {"stagger_left"},
				right = {"stagger_right"},
				moving_fwd = MOVING_STAGGERS,
				moving_bwd = MOVING_STAGGERS,
				moving_left = MOVING_STAGGERS,
				moving_right = MOVING_STAGGERS,
				moving_dwn = MOVING_STAGGERS,
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_exp"},
				left = {"stagger_left_exp"},
				right = {"stagger_right_exp"},
				moving_fwd = MOVING_HVY_STAGGERS,
				moving_bwd = MOVING_HVY_STAGGERS,
				moving_left = MOVING_HVY_STAGGERS,
				moving_right = MOVING_HVY_STAGGERS,
				moving_dwn = MOVING_HVY_STAGGERS,
			},
			{  
				fwd = {"stun_bwd_sword"},
				bwd = {"stagger_short_bwd","stagger_short_bwd_2"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"},
				dwn = {"stun_bwd_sword"},
				moving_fwd = MOVING_STAGGERS,
				moving_bwd = MOVING_STAGGERS,
				moving_left = MOVING_STAGGERS,
				moving_right = MOVING_STAGGERS,
				moving_dwn = MOVING_STAGGERS,
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
				moving_fwd = { },
				moving_bwd = { },
				moving_left = { },
				moving_right = { },
				moving_dwn = { },
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd", "stagger_bwd_2"},
				left = {"stagger_left"},
				right = {"stagger_right"},
				dwn = {"stun_bwd_sword"},
				moving_fwd = MOVING_HVY_STAGGERS,
				moving_bwd = MOVING_HVY_STAGGERS,
				moving_left = MOVING_HVY_STAGGERS,
				moving_right = MOVING_HVY_STAGGERS,
				moving_dwn = MOVING_HVY_STAGGERS,
			},
		}
	}
}


local frenzy_attack = {
	attack_intensity_type = "frenzy",
	difficulty_attack_intensity = AttackIntensityPerDifficulty,
	action_weight = 10,
	considerations = UtilityConsiderations.plague_monk_frenzy_attack,

	moving_attack = true,
	cooldown = -1,
	move_anim = "move_fwd",
	attack_anim = "attack_pounce",
	start_sound_event = "Play_enemy_plague_monk_start_frenzy",
	combo_anim_variations = 2,
	ignore_staggers = DEFAULT_ALLOWED_STAGGERS,

	attack_directions = {
		attack_pounce = "left",
		attack_pounce_2 = "right",
		attack_quick_2 = "left",
		attack_quick_3 = "right",
		attack_medium = "right",
		attack_2_quick_2 = "left",
		attack_2_quick_3 = "right",
		attack_2_medium = "left",
		attack_run_quick_2 = "left",
		attack_run_quick_3 = "right",
		attack_run_medium = "right",
		attack_2_run_quick_2 = "right",
		attack_2_run_quick_3 = "left",
		attack_run_medium_2 = "left",
		
	},
	init_blackboard = {
		time_since_last_combo = math.huge,
	},
	
	combo_attacks = {
		attack_1b = {
			anim = {"attack_quick_1", "attack_2_quick_1"},
			move_anim = {"attack_run_quick_1", "attack_2_run_quick_1"},
			ignore_staggers = DEFAULT_ALLOWED_STAGGERS,
			
			rotation_scheme = "continuous", 
			no_abort_attack = true,
			fatigue_type = "blocked_berzerker",
			run_speed = 5.0,
			combo_cooldown_start = true,
			
			next = "attack_2",
			
		},
		attack_2 =  {
			anim = {"attack_quick_2", "attack_2_quick_2"},
			move_anim = {"attack_run_quick_2", "attack_2_run_quick_2"},
			ignore_staggers = DEFAULT_ALLOWED_STAGGERS,
			no_abort_attack = true,
			fatigue_type = "blocked_berzerker",
			
			rotation_scheme = "continuous",
			run_speed = 5.0,
			
			next = "attack_3",
			
			
		},
		attack_2b =  {
			anim = {"attack_quick_1", "attack_2_quick_1"},
			move_anim = {"attack_run_quick_2", "attack_2_run_quick_2"},
			ignore_staggers = DEFAULT_ALLOWED_STAGGERS,
			no_abort_attack = true,
			fatigue_type = "blocked_berzerker",
			
			rotation_scheme = "continuous",
			run_speed = 5.0,
			
			next = "attack_3",
			
		},
		attack_3 =  {
			anim = {"attack_quick_3", "attack_2_quick_3"},
			move_anim = {"attack_run_quick_3", "attack_2_run_quick_3"},
			ignore_staggers = DEFAULT_ALLOWED_STAGGERS,
			no_abort_attack = true,
			fatigue_type = "blocked_berzerker",
			
			rotation_scheme = "continuous",
			run_speed = 5.0,
			
			next = "attack_medium",
			
			next_hit = "attack_3b",
		},
		attack_3b=  {
			anim = {"attack_quick_2", "attack_2_quick_2"},
			move_anim = {"attack_run_quick_3", "attack_2_run_quick_3"},
			ignore_staggers = DEFAULT_ALLOWED_STAGGERS,
			no_abort_attack = true,
			fatigue_type = "blocked_berzerker",
			
			rotation_scheme = "continuous",
			run_speed = 5.0,
			
			next = "attack_medium",
			
		},
		attack_medium =  {
			anim = {"attack_medium", "attack_medium_2"},
			move_anim = {"attack_run_medium", "attack_run_medium_2"},
			ignore_staggers = DEFAULT_ALLOWED_STAGGERS,
			no_abort_attack = true,
			allow_push_stagger = true,
			
			rotation_scheme = "continuous",
			
				
				
				
				
				
			
			
			block_interrupts = true,
			fatigue_type = "blocked_sv_sweep",
			
			run_speed = 2.0,
			
			next = "attack_wild_flailing",
			next_blocked = "attack_heavy",
			next_hit = "attack_heavy",
		},
		attack_heavy = {
			anim = "attack_heavy",
			move_anim = "attack_heavy",
			staggers_allowed = OPENING_ALLOWED_STAGGERS,
			
			rotation_scheme = "continuous",
			
				
				
				
				
				
			
			
			block_interrupts = true,
			is_animation_driven = true,
			fatigue_type = "blocked_sv_cleave",

			damage_done_time = 33/30,
			
			damage = 10,
			difficulty_damage = BreedTweaks.difficulty_damage.elite_attack,
			bot_threat_duration = 0.2,
			next = "done",
		},
		attack_wild_flailing = {
			anim = "attack_wild_flailing",
			move_anim = "attack_wild_flailing",
			staggers_allowed = OPENING_ALLOWED_STAGGERS,
			
			rotation_scheme = "continuous",
			fatigue_type = "blocked_sv_sweep",
			run_speed = 0.0,

			damage_done_time = 27/30,
			
			is_animation_driven = true,
			push_non_targets = {
				close_impact_radius = 1.5,
				far_impact_radius = 2,
				forward_impact_speed = 1.0,
				lateral_impact_speed = 1.75,
			},
			bot_threat_duration = 0.4,
			next = "done",
		},
	},
	
	num_attacks = 3,
	
	damage = 4,
	difficulty_damage = BreedTweaks.difficulty_damage.berzerker_frenzy_attack,
	fatigue_type = "blocked_attack",
	damage_type = "cutting_berserker",
	diminishing_damage = {},
	difficulty_diminishing_damage = BreedTweaks.diminishing_damage_and_cooldown.berzerker,
	target_type_exceptions = {
		poison_well = {
			attack_anim = "poison_well",
		}
	},
	player_push_speed = 4,
}

action_data.frenzy_attack = table.create_copy(action_data.frenzy_attack, frenzy_attack)
action_data.frenzy_attack.considerations = UtilityConsiderations.plague_monk_frenzy_attack
action_data.frenzy_attack.combo_attacks.attack_1 = {
	attack_intensity_type = "frenzy",
	difficulty_attack_intensity = AttackIntensityPerDifficulty,
	anim = "attack_run_quick_1",
	move_anim = "attack_run_quick_1",
	staggers_allowed = DEFAULT_ALLOWED_STAGGERS,
	
	rotation_scheme = "continuous", 
	run_speed = 5.0,
	no_abort_attack = true,
	fatigue_type = "blocked_berzerker",
	combo_cooldown_start = true,
	
	bot_threat_duration = 0.2,
	next = "attack_2",
	
	
}


action_data.frenzy_attack_ranged = table.create_copy(action_data.frenzy_attack_ranged, frenzy_attack)
action_data.frenzy_attack_ranged.considerations = UtilityConsiderations.plague_monk_frenzy_attack_ranged
action_data.frenzy_attack_ranged.combo_attacks.attack_1 = {
	attack_intensity_type = "frenzy",
	difficulty_attack_intensity = AttackIntensityPerDifficulty,
	anim = "attack_run_lunge",
	staggers_allowed = JUMPATTACK_ALLOWED_STAGGERS,
	
	rotation_scheme = "continuous", 

	no_abort_attack = true,
	fatigue_type = "blocked_berzerker",
	combo_cooldown_start = true,
	
	run_speed = 6,
	
	push_non_targets = {
		close_impact_radius = 1.5,
		far_impact_radius = 2,
		forward_impact_speed = 1.0,
		lateral_impact_speed = 1.75,
	},
	bot_threat_duration = 0.2,
	
	next = "attack_2",
}

BreedActions.skaven_plague_monk = table.create_copy(BreedActions.skaven_plague_monk, action_data)

