local breed_data = {
	
	base_unit =  "units/beings/enemies/skaven_stormvermin_champion/chr_skaven_stormvermin_champion",
	animation_sync_rpc = "rpc_sync_anim_state_6",
	unit_template = "ai_unit_storm_vermin_champion",
	hit_effect_template = "HitEffectsStormVerminChampion",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	boss = true,
	race = "skaven",

	
	ai_toughness = 3,
	ai_strength = 6,

	
	behavior = "storm_vermin_champion",
	boss_staggers = true,
	has_running_attack = true, 
	initial_is_passive = false,
	disable_second_hit_ragdoll = true,
	hit_reaction = "ai_default",
	death_reaction = "storm_vermin_champion",
	proximity_system_check = true,
	slot_template = "skaven_elite",
	infighting = InfightingSettings.boss,
	
	
	perception = "perception_rat_ogre",
	perception_continuous = "perception_continuous_rat_ogre",
	target_selection = "pick_rat_ogre_target_with_weights",
	detection_radius = math.huge,
	minion_detection_radius = 20,
	perception_weights = {
		aggro_decay_per_sec = 10,
		targeted_by_other_special = - 10,	
		target_stickyness_duration_a = 5,	
		target_stickyness_bonus_a = 50,		
		target_stickyness_duration_b = 20,	
		target_stickyness_bonus_b = 10,		
		aggro_multipliers = {
			ranged = 3,
			melee = 1,
			grenade = 2,
		},
		max_distance = 50,					
		distance_weight = 10,				
		target_disabled_mul = 0.15,
		target_outside_navmesh_mul = 0.5,
		target_catapulted_mul = 0.5,		
		old_target_aggro_mul = 1,			
		target_disabled_aggro_mul = 0,		
	},
	
	
	walk_speed = 2,
	run_speed = 4.8*(1.4/1.1),
	angry_run_speed = 6,
	disable_crowd_dispersion = true, 
	
	
	size_variation_range = {1.4, 1.4},
	aoe_height = 1.7,
	aoe_radius = 0.6,
	radius = 1,
	weapon_reach = 2.0,	
	player_locomotion_constrain_radius = 1,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 2.5, 
	smart_targeting_outer_width = 1.0,
	override_mover_move_distance = 1.5,
	height = 1.6,

	
	has_inventory = true,
	default_inventory_template = "halberd",
	wield_inventory_on_spawn = true,
	
	
	max_health = {150*2,175*2,200*2,250*2,400*2, 400*2, 400*2, 400*2},
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	stagger_duration = BreedTweaks.stagger_duration.stormvermin,
	poison_resistance = 100,
	armor_category = 2,
	stagger_immune = true,
	no_stagger_duration = true,
	
	
	is_bot_aid_threat = true,
	bot_opportunity_target_melee_range = 7,
	bot_opportunity_target_melee_range_while_ranged = 5,
	bots_should_flank = true,
	bot_hitbox_radius_approximation = 1,
	
	
	dialogue_source_name = "skaven_storm_vermin_champion",
	death_sound_event = "Play_stormvermin_die_vce",
	combat_music_state = "champion_skaven_stormvermin",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "medium",
	},
	
	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 32,
	
	
	awards_positive_reinforcement_message = true,
	show_health_bar = true,

	
	debug_color = { 255, 200, 0 , 170 },
	
	
	bone_lod_level = 1,
	
	
	smart_object_template = "special",

	
	run_on_spawn = AiBreedSnippets.on_storm_vermin_champion_spawn,
	run_on_death = AiBreedSnippets.on_storm_vermin_champion_death,
	run_on_update = AiBreedSnippets.on_storm_vermin_champion_update,
	run_on_husk_spawn = AiBreedSnippets.on_storm_vermin_champion_husk_spawn,
	run_on_despawn = AiBreedSnippets.on_storm_vermin_champion_despawn,
	hot_join_sync = AiBreedSnippets.on_storm_vermin_hot_join_sync,

	hitzone_multiplier_types = {
		head = "headshot",
		ward = "protected_spot",
	},

	hit_zones = {
		ward = 		{ prio = 1, actors = { "c_trophy_rack_ward" }, push_actors = { "j_hips" } },
		head = 		{ prio = 2, actors = { "c_head" }, push_actors = {"j_head", "j_neck", "j_spine1" } },
		neck = 		{ prio = 2, actors = { "c_neck" }, push_actors = {"j_head", "j_neck", "j_spine1" } },
		torso = 	{ prio = 3, actors = { "c_spine2", "c_spine", "c_hips" }, push_actors = {"j_neck", "j_spine1", "j_hips" } },
		left_arm = 	{ prio = 4, actors = { "c_leftarm", "c_leftforearm", "c_lefthand" }, push_actors = {"j_spine1", "j_leftshoulder", "j_leftarm" } },
		right_arm = { prio = 4, actors = { "c_rightarm", "c_rightforearm", "c_righthand" }, push_actors = {"j_spine1", "j_rightshoulder", "j_rightarm" } },
		left_leg = 	{ prio = 4, actors = { "c_leftupleg", "c_leftleg",  "c_leftfoot", "c_lefttoebase" }, push_actors = {"j_leftfoot", "j_rightfoot", "j_hips" } },
		right_leg = { prio = 4, actors = { "c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase" }, push_actors = {"j_leftfoot", "j_rightfoot", "j_hips" } },
		tail = 		{ prio = 4, actors = { "c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6" }, push_actors = {"j_hips", "j_taill" } },
		full = 		{ prio = 5, actors = { } },
		afro = 		{ prio = 6, actors = { "c_afro" } },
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

Breeds.skaven_storm_vermin_champion = table.create_copy(Breeds.skaven_storm_vermin_champion, breed_data)

local action_data =
{
	follow = {
		cooldown = -1,
		follow_target_function_name = "_follow_target_rat_ogre",
		move_anim = "move_fwd",
		start_anims =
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
		considerations = UtilityConsiderations.storm_vermin_champion_follow,
		action_weight = 1,
	},
	special_attack_champion = {
		considerations = UtilityConsiderations.storm_vermin_champion_special_attack,
		action_weight = 1,
	},
	running_attack = {
		considerations = UtilityConsiderations.storm_vermin_champion_running_attack,
		action_weight = 2,
	},
	special_attack_cleave = {
		cooldown = 1.5,
		move_anim = "move_fwd",
		attack_anim = "attack_special",
		
		blocked_damage = 0,
		blocked_difficulty_damage = {
			easy = 0,
			normal = 0,
			hard = 2,
			harder = 5,
			hardest = 10,
			cataclysm = 15,
			cataclysm_2 = 20,
			cataclysm_3 = 30,
			versus_base = 0,
		},
		damage = 30,	
		difficulty_damage = {
			easy = 20,
			normal = 30,
			hard = 40,
			harder = 50,
			hardest = 100,
			cataclysm = 100,
			cataclysm_2 = 100,
			cataclysm_3 = 100,
			versus_base = 30,
		},
		fatigue_type = "blocked_sv_cleave",
		damage_type = "cutting",
		range = 4,
		height = 3,
		width = 0.4,
		offset_forward = 0,
		offset_up = 0,
		rotation_time = 1.0,
		
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},
		
		player_push_speed = 10,
		player_push_speed_blocked = 8,
		bot_threat_duration = 0.75,
		throw_dialogue_system_event_on_dodged_attack = true,
		increment_stat_on_attack_dodged = "dodged_storm_vermin_champion",
	},
	special_attack_spin = {
		cooldown = 0.25,
		move_anim = "move_fwd",
		attack_anim = "attack_spin_charge",
		attack_sequence = {
			{ attack_anim = "attack_spin_charge" },
			{ attack_anim = "attack_spin", at=60/30},
		},
		
		blocked_damage = 0,
		blocked_difficulty_damage = {
			easy = 0,
			normal = 0,
			hard = 2,
			harder = 5,
			hardest = 10,
			cataclysm = 10,
			cataclysm_2 = 10,
			cataclysm_3 = 10,
			versus_base = 0,
		},
		
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 60,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		collision_type = "cylinder",
		radius = 4.5,
		height = 4,
		offset_right = 0,
		offset_forward = -6,
		offset_up = 0,
		
		rotation_time = 0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		player_push_speed = 20,
		player_push_speed_blocked = 15,

		shove_speed = 9,
		shove_z_speed = 6,
		action_weight = 4,
		considerations = UtilityConsiderations.storm_vermin_champion_spin,
		bot_threat_duration = 2,
	},
	defensive_mode_spin = {
		cooldown = 0.25,
		move_anim = "move_fwd",
		attack_anim = "attack_spin_charge",
		attack_sequence = {
			{ attack_anim = "attack_spin_charge" },
			{ attack_anim = "attack_spin", ready_function =
				function(unit, blackboard, t)
					local charge_t = t - blackboard.attack_sequence_start_time
					
					return (charge_t > 1.5 and blackboard.surrounding_players > 0) or charge_t > 2.5
				end
			},
		},
		
		blocked_damage = 0,
		blocked_difficulty_damage = {
			easy = 0,
			normal = 0,
			hard = 2,
			harder = 5,
			hardest = 10,
			cataclysm = 10,
			cataclysm_2 = 10,
			cataclysm_3 = 10,
			versus_base = 0,
		},
		
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 50,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		collision_type = "cylinder",
		radius = 6,
		height = 4,
		offset_right = 0,
		offset_forward = -6,
		offset_up = 0,
		
		rotation_time = 0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		player_push_speed = 20,
		player_push_speed_blocked = 15,

		shove_speed = 9,
		shove_z_speed = 6,
		action_weight = 4,
		considerations = UtilityConsiderations.storm_vermin_champion_defensive_spin,
		bot_threat_duration = 2,
		
		exit_flow_event = "lua_disable_weapon_fx",
	},
	special_attack_sweep_left = {
		cooldown = 0.25,
		move_anim = "move_fwd",
		attack_anim = "attack_sweep_left",
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 60,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		mode = "radial_cylinder",
		direction = "counter_clockwise",
		overlap_start_time = 17/(30*1.1),
		overlap_end_time = 25/(30*1.1),
		overlap_start_angle_offset = -math.pi,
		overlap_end_angle_offset = 0.5*math.pi,
		collision_filter = "filter_player_and_husk_trigger",
		
		fatigue_type = "blocked_sv_sweep",
		damage_type = "cutting",
		collision_type = "cylinder",
		radius = 2.25,
		height = 2,
		offset_right = 0,
		offset_forward = -1.5,
		offset_up = 0,
		rotation_time = 0,
		ignore_staggers = {true, true, true, true, true, false},
		player_push_speed = 8,
		player_push_speed_blocked = 6,
		bot_threat_duration = 1,
		throw_dialogue_system_event_on_dodged_attack = true,
	},
	special_attack_sweep_right = {
		cooldown = 0.25,
		move_anim = "move_fwd",
		attack_anim = "attack_sweep_right",
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 50,
			cataclysm_2 = 50,
			cataclysm_3 = 50,
			versus_base = 20,
		},
		mode = "radial_cylinder",
		direction = "clockwise",
		overlap_start_time = 11/(30),
		overlap_end_time = 22/(30),
		overlap_start_angle_offset = -0.5*math.pi,
		overlap_end_angle_offset = math.pi,
		collision_filter = "filter_player_and_husk_trigger",
		
		fatigue_type = "blocked_sv_sweep",
		damage_type = "cutting",
		collision_type = "cylinder",
		radius = 2.25,
		height = 2,
		offset_right = 0,
		offset_forward = -1.1,
		offset_up = 0,
		rotation_time = 0,
		ignore_staggers = {true, true, true, true, true, false},
		player_push_speed = 8,
		player_push_speed_blocked = 6,
		bot_threat_duration = 1,
		throw_dialogue_system_event_on_dodged_attack = true,
	},
	special_lunge_attack = {
		animation_driven = true,
		action_weight = 5,
		considerations = UtilityConsiderations.storm_vermin_champion_lunge_attack,
		cooldown = 0.25,
		move_anim = "move_fwd",
		attack_sequence = {
			{ attack_anim = "charge_attack_step" },
			{ attack_anim = "charge_attack_lunge", at=32/30, animation_drive_scale=0.40},
		},
		
		blocked_damage = 5,
		blocked_difficulty_damage = {
			easy = 4,
			normal = 5,
			hard = 7,
			harder = 9,
			hardest = 15,
			cataclysm = 17,
			cataclysm_2 = 19,
			cataclysm_3 = 21.25,
			versus_base = 5,
		},
		
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 69,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		range = 2,
		height = 2,
		width = 1,
		offset_forward = 0.25,
		offset_up = 0,
		mode = "continuous_overlap",
		overlap_start_time = 33/30,
		overlap_end_time = (38+33)/30,
		
		rotation_time = 1.0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},
		player_push_speed = 12,
		player_push_speed_blocked = 8,

		throw_dialogue_system_event_on_missed_attack = true,
		
		overlap_check_walls_range = 2,
		overlap_check_walls_time = 1.75,
		wall_collision_stun_time = 35/30,
		wall_collision_anim = "charge_attack_lunge_miss",
	},
	special_running_attack = {
		action_weight = 5,
		cooldown = 0.5,
		considerations = UtilityConsiderations.storm_vermin_champion_running_attack,
		
		attack_sequence = {
			{ attack_anim = "charge_attack_step" },
			{ attack_anim = "attack_run_2", at=5/30},
		},
		
		blocked_damage = 0,
		blocked_difficulty_damage = {
			easy = 0,
			normal = 0,
			hard = 2,
			harder = 5,
			hardest = 10,
			cataclysm = 20,
			cataclysm_2 = 25,
			cataclysm_3 = 35,
			versus_base = 0,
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
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},
		fatigue_type = "blocked_attack",
		damage_type = "cutting",
		
		range = function(t_value)
			if t_value < 0.65 then
				return 0.4
			else
				local scaled_t = math.min((t_value - 0.65)*4, 1)
				return math.lerp(0.4, 2.95, scaled_t)
			end
		end,
		height = 2,
		width = 0.3,
		offset_forward = 0.15,
		offset_up = 0,
		mode = "continuous_overlap",
		overlap_start_time = 0.2,
		overlap_start_damage = 0.0,
		overlap_end_time = 1.1,
		rotation_time = 1.1,
		movement_controlled_rotation = false,
		animation_driven = true,
		
		player_push_speed = 12,
		player_push_speed_blocked = 12,
		
	},
	special_attack_shatter = {
		cooldown = 1.0,
		action_weight = 5,
		considerations = UtilityConsiderations.storm_vermin_champion_shatter_attack,
		move_anim = "move_fwd",
		attack_sequence = {
			{ attack_anim = "attack_charge_special" },
			{ attack_anim = "attack_charge_shatter", at=45/30, },
		},
		blocked_damage = 5,
		blocked_difficulty_damage = {
			easy = 4,
			normal = 5,
			hard = 7,
			harder = 9,
			hardest = 12,
			cataclysm = 17,
			cataclysm_2 = 25,
			cataclysm_3 = 35,
			versus_base = 5,
		},
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 60,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		mode = "nav_mesh_wave",
		anticipation_fx = "fx/chr_stormvermin_champion_beam_anticipation_dot",
		wave_fx = "fx/chr_stormvermin_champion_beam_impact_dot",
		wave_sfx = "Play_enemy_stormvermin_champion_electric_floor",
		overlap_start_time = 65/30,
		num_wave_points = 15,
		wave_point_distance = 1,
		wave_speed = 20,
		height = 2,
		width = 2,
		offset_forward = 0.5,
		rotation_time = 0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		shove_speed = 4,
		shove_z_speed = 10,
	},
	defensive_attack_shatter = {
		cooldown = 1.0,
		action_weight = 5,
		considerations = UtilityConsiderations.storm_vermin_champion_defensive_shatter_attack,
		move_anim = "move_fwd",
		attack_sequence = {
			{ attack_anim = "attack_charge_special" },
			{ attack_anim = "attack_charge_shatter", at=45/30, },
		},
		blocked_damage = 5,
		blocked_difficulty_damage = {
			easy = 4,
			normal = 5,
			hard = 7,
			harder = 9,
			hardest = 12,
			cataclysm = 15,
			cataclysm_2 = 20,
			cataclysm_3 = 30,
			versus_base = 5,
		},
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 50,
			cataclysm = 60,
			cataclysm_2 = 75,
			cataclysm_3 = 100,
			versus_base = 20,
		},
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		
		mode = "nav_mesh_wave",
		anticipation_fx = "fx/chr_stormvermin_champion_beam_anticipation_dot",
		wave_fx = "fx/chr_stormvermin_champion_beam_impact_dot",
		wave_sfx = "Play_enemy_stormvermin_champion_electric_floor",
		overlap_start_time = 65/30,
		num_wave_points = 9,
		wave_point_distance = 1,
		wave_speed = 20,
		height = 2,
		width = 2,
		offset_forward = 0.5,
		rotation_time = 0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		shove_speed = 4,
		shove_z_speed = 10,
	},
	smash_door = {
		name = "smash_door",
		move_anim = "move_fwd",
		attack_anim = "attack_pounce",
		damage = 3,
		damage_type = "cutting",
		unblockable = true,
	},
	blocked = {
		blocked_anims = {"blocked", "blocked_2"},
	},
	stagger = {
		stagger_anims = {
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"} ,
				dwn = {"stun_bwd_sword"},
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left"},
				right = {"stagger_right"} ,
				dwn = {"stagger_bwd"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left_heavy"},
				right = {"stagger_right_heavy"}
			},
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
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
				bwd = {"stagger_bwd"},
				left = {"stagger_left_heavy"},
				right = {"stagger_right_heavy"}
			},
		}
	},
	spawn_sequence = {
		action_weight = 20,
		considerations = UtilityConsiderations.storm_vermin_champion_spawn,
	},
	turn_to_face_target = {
		considerations = UtilityConsiderations.storm_vermin_champion_turn_to_face_target,
		action_weight = 20,
		rage_time = 18/30,
		start_anims_name =
		{
			bwd = "turn_bwd",
			left = "turn_left",
			right = "turn_right",
		},
		start_anims_data =
		{
			turn_bwd 	= { rad = math.pi, 		dir = -1  },
			turn_left 	= { rad = math.pi/2, 	dir = 1   },
			turn_right	= { rad = math.pi/2, 	dir = -1  }
		},
	},
	spawn_allies = {
		spawn_group = "default", 
		spawn_list = {"skaven_storm_vermin", "skaven_storm_vermin"},
		difficulty_spawn_list = {
			easy = {"skaven_storm_vermin"},
			normal = {"skaven_storm_vermin", "skaven_storm_vermin"},
			hard = {"skaven_storm_vermin", "skaven_storm_vermin"},
			harder = {"skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin"},
			hardest = {"skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin"},
			cataclysm = {"skaven_storm_vermin", "skaven_storm_vermin"},
			cataclysm_2 = {"skaven_storm_vermin", "skaven_storm_vermin"},
			cataclysm_3 = {"skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin"},
			versus_base = {"skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin"},
		},
		duration = 150/30,
		animation = "call_allies",
		run_to_spawn_speed = 7,
		spawn = "stormdorf_boss_event_defensive_hard",
		
		difficulty_spawn = {
			easy = "stormdorf_boss_event_defensive_easy",
			normal = "stormdorf_boss_event_defensive_normal",
			hard = "stormdorf_boss_event_defensive_hard",
			harder = "stormdorf_boss_event_defensive_harder",
			hardest = "stormdorf_boss_event_defensive_hardest",
			cataclysm = "stormdorf_boss_event_defensive_hard",
			cataclysm_2 = "stormdorf_boss_event_defensive_hard",
			cataclysm_3 = "stormdorf_boss_event_defensive_hard",
			versus_base = "stormdorf_boss_event_defensive_hard",
		},
		move_anim = "move_fwd",
		start_anims =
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
	},
	defensive_idle = {
		idle_animation = "defensive_idle",
		force_idle_animation = true,
	}
}

BreedActions.skaven_storm_vermin_champion = table.create_copy(BreedActions.skaven_storm_vermin_champion, action_data)