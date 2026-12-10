local breed_data = {
	
	base_unit = "units/beings/enemies/skaven_stormvermin/chr_skaven_stormvermin",
	opt_base_unit = "units/beings/enemies/skaven_stormvermin/chr_skaven_stormvermin_baked",
	animation_sync_rpc = "rpc_sync_anim_state_5",
	unit_template = "ai_unit_storm_vermin",
	hit_effect_template = "HitEffectsStormVermin",
	exchange_order = 3,
	race = "skaven",
	elite = true,

	
	ai_toughness = 3,
	ai_strength = 6,

	
	behavior = "storm_vermin",
	horde_behavior ="horde_vermin",
	hit_reaction = "ai_default",
	death_reaction = "ai_default",
	has_running_attack = true,
	flingable = true,
	vortexable = true,
	slot_template = "skaven_elite",
	infighting = InfightingSettings.small,

	is_always_spawnable = true,
	
	
	perception = "perception_regular",
	target_selection = "pick_closest_target_with_spillover",
	horde_target_selection = "horde_pick_closest_target_with_spillover",
	perception_previous_attacker_stickyness_value = -4.5,
	perception_exceptions = { poison_well = true, wizard_destructible = true,	},
	detection_radius = 12,
	
	
	patrol_passive_perception = "perception_regular",
	patrol_active_perception = "perception_regular",
	patrol_passive_target_selection = "patrol_passive_target_selection",
	patrol_active_target_selection = "storm_patrol_death_squad_target_selection",
	patrol_detection_radius = 10,
	panic_close_detection_radius_sq = 3*3,

	
	walk_speed = 2.75,
	run_speed = 4.8,
	enter_walk_distance = 2.5,
	leave_walk_distance = 4.5,
	disable_crowd_dispersion = true,

	
	size_variation_range = {1.1, 1.175},
	aoe_height = 1.7,
	aoe_radius = 0.4,
	radius = 1,
	weapon_reach = 2.0,
	follow_reach = 1.0,
	player_locomotion_constrain_radius = 0.7,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 2.5, 
	smart_targeting_outer_width = 1.0,
	height = 1.65,

	
	has_inventory = true,
	default_inventory_template = "halberd",

	
	no_stagger_damage_reduction = true,
	max_health = BreedTweaks.max_health.stormvermin,
	bloodlust_health = BreedTweaks.bloodlust_health["skaven_elite"],
	stagger_resistance = 2.25,
	diff_stagger_resist = BreedTweaks.diff_stagger_resist.stormvermin,
	stagger_reduction = BreedTweaks.stagger_reduction.stormvermin,
	stagger_threshold_light = 0.5,
	
	stagger_duration = BreedTweaks.stagger_duration.stormvermin,
	poison_resistance = 100,
	armor_category = 2,
	hit_mass_count = 5,
	hit_mass_counts = BreedTweaks.hit_mass_counts.stormvermin,
	no_stagger_duration = false,
	scale_death_push = 1,

	
	bots_should_flank = true,
	is_bot_threat = true,
	is_bot_aid_threat = true,
	
	
	wwise_voice_switch_group = "stormvermin_vce",
	wwise_voices = {"low", "medium", "high"},
	death_sound_event = "Play_stormvermin_die_vce",
	backstab_player_sound_event = "Play_stormvermin_attack_player_back_vce",
	push_sound_event = "Play_generic_pushed_impact_small_armour",
	use_backstab_vo = true,

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "small",
	},

	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 5,
		
	

	
	awards_positive_reinforcement_message = true,

	
	debug_color = { 255, 200, 0 , 170 },

	
	bone_lod_level = 1,
	animation_merge_options = {
		idle_animation_merge_options = {},
		walk_animation_merge_options = {},
		move_animation_merge_options = {},
	},

	
	smart_object_template = "special",
	
	
	hitzone_multiplier_types = {
		head = "headshot",
	},
	
	hit_zones = {
		head = 		{ prio = 1, actors = { "c_head" }, push_actors = { "j_head", "j_neck", "j_spine1" } },
		neck = 		{ prio = 1, actors = { "c_neck" }, push_actors = { "j_head", "j_neck", "j_spine1" } },
		torso = 	{ prio = 2, actors = { "c_spine2", "c_spine", "c_hips" }, push_actors = { "j_neck", "j_spine1", "j_hips" } },
		left_arm = 	{ prio = 3, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = { "j_spine1", "j_leftshoulder", "j_leftarm" } },
		right_arm = { prio = 3, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = { "j_spine1", "j_rightshoulder", "j_rightarm" } },
		left_leg = 	{ prio = 3, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 3, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = { "j_leftfoot", "j_rightfoot", "j_hips" } },
		tail = 		{ prio = 3, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = { "j_hips", "j_taill" } },
		full = 		{ prio = 4, actors = { } },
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
}

Breeds.skaven_storm_vermin = table.create_copy(Breeds.skaven_storm_vermin, breed_data)
Breeds.skaven_storm_vermin_commander = table.create_copy(Breeds.skaven_storm_vermin_commander, breed_data)
Breeds.skaven_storm_vermin_commander.behavior = "storm_vermin_commander"
Breeds.skaven_storm_vermin_commander.killfeed_fold_with = "skaven_storm_vermin"

local AttackIntensityPerDifficulty = {
	sweep = {
		easy = { sweep = 2.0, normal = 1.0 },
		normal = { sweep = 2.0, normal = 1.0 },
		hard = { sweep = 2.0, normal = 1.0 },
		harder = { sweep = 2.0, normal = 1.0 },
		hardest = { sweep = 2.0, normal = 1.0 },
		cataclysm = { sweep = 2.0, normal = 1.0 },
		cataclysm_2 = { sweep = 2.0, normal = 1.0 },
		cataclysm_3 = { sweep = 2.0, normal = 1.0 },
		versus_base = { sweep = 2.0, normal = 1.0 },
	},
	cleave = {
		easy = { cleave = 2.0, normal = 1.0 },
		normal = { cleave = 2.0, normal = 1.0 },
		hard = { cleave = 2.0, normal = 1.0 },
		harder = { cleave = 2.0, normal = 1.0 },
		hardest = { cleave = 11.0, normal = -10.0 },
		cataclysm = { cleave = 11.0, normal = -10.0 },
		cataclysm_2 ={ cleave = 11.0, normal = -10.0 },
		cataclysm_3 = { cleave = 11.0, normal = -10.0 },
		versus_base = { cleave = 11.0, normal = -10.0 },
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
	special_attack = {
		considerations = UtilityConsiderations.storm_vermin_special_attack,
		action_weight = 1,
	},
	running_attack = {
		considerations = UtilityConsiderations.storm_vermin_running_attack,
		action_weight = 10,
	},
	special_attack_cleave = {
		attack_intensity_type = "cleave",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		cooldown = 1.0,
		move_anim = "move_fwd",
		attack_anim = "attack_special",
		knocked_down_attack_threshold = 0.6,
		knocked_down_attack_anim ={"attack_downed", "attack_downed_2"},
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
		attack_finished_duration = BreedTweaks.attack_finished_duration.skaven_elite,
	},
	special_attack_sweep = {
		attack_intensity_type = "sweep",
		difficulty_attack_intensity = AttackIntensityPerDifficulty,
		cooldown = 1.0,
		move_anim = "move_fwd",
		attack_anim = {"attack_pounce","attack_pounce_2"},
		step_attack_anim = {"attack_move","attack_move_2"},
		knocked_down_attack_threshold = 0.6,
		knocked_down_attack_anim = {"attack_downed", "attack_downed_2"},
		damage = 20,
		difficulty_damage = BreedTweaks.difficulty_damage.elite_attack,
		fatigue_type = BreedTweaks.fatigue_types.elite_sweep.normal_attack,
		damage_type = "cutting",
		hit_react_type = "medium",
		range = 2.2,
		height = 0.1,
		width = 2,
		offset_forward = 0.5,
		offset_up = 1,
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
		attack_finished_duration = BreedTweaks.attack_finished_duration.skaven_elite,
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
		attack_finished_duration = BreedTweaks.attack_finished_duration.skaven_elite,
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
		damage = 3,
		damage_type = "cutting",
		hit_react_type = "medium",
		unblockable = true,
	},
	blocked = {
		blocked_anims = {"blocked", "blocked_2"},
		difficulty_duration = BreedTweaks.blocked_duration.skaven_elite,
	},
	stagger = {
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
				right = {"stagger_right_heavy","stagger_right_heavy_2","stagger_right_heavy_3"}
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
				left = {"stagger_left"},
				right = {"stagger_right"} ,
				
			},
		}
	}
}

BreedActions.skaven_storm_vermin = table.create_copy(BreedActions.skaven_storm_vermin, action_data)
BreedActions.skaven_storm_vermin_commander = table.create_copy(BreedActions.skaven_storm_vermin_commander, action_data)
BreedActions.skaven_storm_vermin_commander.give_command = {}
