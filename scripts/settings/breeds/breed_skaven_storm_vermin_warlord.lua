local stagger_types = require "scripts/utils/stagger_types"

local pushed_data = {
	push_width = 1.25,
	push_forward_offset = 1.5,
	ahead_dist = 2,
	push_stagger_impact = {						
		stagger_types.medium,
		stagger_types.medium,
		stagger_types.none,
		stagger_types.none
	},
	push_stagger_duration = {1.5,1.0,0,0},		
	push_stagger_distance = 1,					
	player_pushed_speed = 8,
}




 
local WARLORD_ALLOWED_STAGGERS = {	true, true, true, true, true, true, true }

local breed_data = {
	
	base_unit =  "units/beings/enemies/skaven_stormvermin_champion/chr_skaven_stormvermin_warlord",
	animation_sync_rpc = "rpc_sync_anim_state_6",
	unit_template = "ai_unit_storm_vermin_warlord",
	hit_effect_template = "HitEffectsStormVerminChampion",
	exchange_order = 1,
	far_off_despawn_immunity = true,
	boss = true,
	race = "skaven",

	
	ai_toughness = 10,
	ai_strength = 10,
	
	
	behavior = "storm_vermin_warlord",
	boss_staggers = false, 
	has_running_attack = true, 
	initial_is_passive = false,
	hit_reaction = "ai_default",
	death_reaction = "storm_vermin_champion",
	proximity_system_check = true,
	displace_players_data = pushed_data,
	using_combo = true,
	can_dodge = true,
	disable_second_hit_ragdoll = true,
	passive_in_patrol = false,
	slot_template = "skaven_elite",
	infighting = InfightingSettings.boss,
	
	
	shield_stagger_mod = 1.0,
	no_effects_on_shield_block = true, 
	unbreakable_shield = true,
	
	
	perception = "perception_rat_ogre",
	perception_continuous = "perception_continuous_rat_ogre",
	target_selection = "pick_rat_ogre_target_with_weights",
	
	detection_radius = math.huge,
	minion_detection_radius = 20,
	perception_weights = {
		aggro_decay_per_sec = 15,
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
	
	
	walk_speed = 2*(1.4/1.1),
	run_speed = 4.8*(1.4/1.1),
	angry_run_speed = 6,
	disable_crowd_dispersion = true, 
	
	
	radius = 1,
	size_variation_range = {1.4, 1.4},
	aoe_height = 1.7,
	aoe_radius = 0.6,
	weapon_reach = 2.0,	
	player_locomotion_constrain_radius = 1,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 2.5, 
	smart_targeting_outer_width = 1.0,
	override_mover_move_distance = 1.5,
	height = 1.6,

	
	has_inventory = true,
	default_inventory_template = "warlord_dual_setups",
	wield_inventory_on_spawn = true,
	
	
	max_health = BreedTweaks.max_health.stormvermin_warlord, 
	bloodlust_health = BreedTweaks.bloodlust_health["monster"],
	boost_curve_multiplier_override = 1.8,
	armored_boss_damage_reduction = true,
	armor_category = 2,
	primary_armor_category = 6,

	stagger_resistance = 1.0,
	diff_stagger_resist = BreedTweaks.diff_stagger_resist.stormvermin,
	stagger_reduction = BreedTweaks.stagger_reduction.stormvermin_warlord, 
	




 
	
	stagger_duration = {0.35, 0.35, 0.35, 0.35, 0.35, 2.35, 0.35, 0.35},
	poison_resistance = 100,
	
	
	is_bot_aid_threat = true,
	bot_opportunity_target_melee_range = 7,
	bot_opportunity_target_melee_range_while_ranged = 5,
	bots_should_flank = true,
	bot_hitbox_radius_approximation = 1,
	
	
	combat_music_state = "champion_skaven_stormvermin_warlord",
	death_sound_event = "Play_stormvermin_die_vce",

	shield_blunt_block_sound = "weapon_stormvermin_champion_sword_block",
	shield_slashing_block_sound = "weapon_stormvermin_champion_sword_block",
	shield_stab_block_sound = "weapon_stormvermin_champion_sword_block",
	burning_hit_block_sound = "weapon_stormvermin_champion_sword_block",
	dialogue_source_name = "skaven_storm_vermin_warlord",

	
	status_effect_settings = {
		ignored_statuses = table.set({StatusEffectNames.burning_warpfire}),
		category = "medium",
	},

	
	headshot_coop_stamina_fatigue_type = "headshot_special",
	threat_value = 32,
	
	
	awards_positive_reinforcement_message = true,
	server_controlled_health_bar = true,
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

	stagger_modifier_function = function(stagger_type, duration, length, hit_zone_name, blackboard, breed)
		if not blackboard.unit then 
			return stagger_type, duration, length
		end
		
		local t = Managers.time:time( "game" )

		if t < (blackboard.intro_timer or 0) then
			stagger_type = stagger_types.none
			return stagger_type, duration, length
		end
		local ai_shield_extension = ScriptUnit.extension(blackboard.unit, "ai_shield_system")

		if not blackboard.dual_wield_mode and stagger_type ~= stagger_types.explosion then
			stagger_type = stagger_types.none	
			ai_shield_extension:set_is_blocking(false)
		elseif blackboard.dual_wield_mode and stagger_type ~= stagger_types.explosion then
			if not blackboard.next_stagger_block_t or t > blackboard.next_stagger_block_t then
				blackboard.stagger_block_timer = blackboard.stagger_block_timer or t + 3.0
			else
				ai_shield_extension:set_is_blocking(false)
				stagger_type = stagger_types.none
			end

			if blackboard.stagger_block_timer and t > blackboard.stagger_block_timer then
				blackboard.next_stagger_block_t = t + 10
				blackboard.stagger_block_timer = nil
				ai_shield_extension:set_is_blocking(false)
				stagger_type = stagger_types.none
			end
		end
		return stagger_type, duration, length
	end,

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

	allowed_layers = {
		ledges = 1.5,
		ledges_with_fence = 1.5,
		teleporters = 5,
		jumps = 1.5,
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 1.5,
		fire_grenade = 10.0,
		barrel_explosion = 10.0,
		bot_ratling_gun_fire = 3.0,
		big_boy_destructible = 0.0,
		end_zone = 0.0,
		temporary_wall = 1,
		destructible_wall = 0,
	},

	
	difficulty_kill_achievements = {"kill_skaven_storm_vermin_warlord_difficulty_rank", "kill_skaven_storm_vermin_warlord_scorpion_hardest"},

	
	custom_death_enter_function = function ( unit, killer_unit, damage_type, death_hit_zone, t, damage_source )
		if not Unit.alive(killer_unit) then
			return 
		end

		QuestSettings.check_killed_lord_as_last_player_standing( killer_unit )
	end,
}

local pushed_data = {
	push_width = 1.25,
	push_forward_offset = 0.5,
	ahead_dist = 2.5,
	push_stagger_impact = {						
		stagger_types.medium,
		stagger_types.medium,
		stagger_types.none,
		stagger_types.none
	},
	push_stagger_duration = {1.5,1.0,0,0},		
	push_stagger_distance = 1,					
	player_pushed_speed = 6,
}

Breeds.skaven_storm_vermin_warlord = table.create_copy(Breeds.skaven_storm_vermin_warlord, breed_data)

local action_data =
{
	follow = {
		action_weight = 1,
		considerations = UtilityConsiderations.storm_vermin_champion_follow,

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
	},
	special_attack_champion = {
		action_weight = 1,
		considerations = UtilityConsiderations.storm_vermin_champion_special_attack,
	},
	special_attack_champion_defensive = {
		action_weight = 2,
		considerations = UtilityConsiderations.storm_vermin_champion_special_attack_defensive,
	},
	special_attack_cleave = {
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
		hit_react_type = "heavy",

		range = 4,
		height = 3,
		width = 0.4,
		offset_forward = 0,
		offset_up = 0,
		bot_threat_duration = 22/30, 
		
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
		throw_dialogue_system_event_on_dodged_attack = true,
	},
	dual_attack_cleave = {
		action_weight = 1,
		considerations = UtilityConsiderations.storm_vermin_champion_special_attack,
		
		attack_anim = "attack_pounce",
		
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
		fatigue_type = "blocked_sv_sweep",
		damage_type = "cutting",
		hit_react_type = "medium",
		
		range = 3.2,
		height = 3,
		width = 2.25,
		offset_forward = 0.5,
		offset_up = 0,
		bot_threat_duration = 30/30, 
		
		rotation_time = 1.0,
		ignore_staggers = {
			true,
			false,
			false,
			false,
			false,
			false,
		},
		
		player_push_speed = 10,
		player_push_speed_blocked = 8,
		throw_dialogue_system_event_on_dodged_attack = true,
	},
	special_attack_spin = {
		action_weight = 4,
		considerations = UtilityConsiderations.storm_vermin_champion_spin,
		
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
		damage_type = "grenade",
		hit_react_type = "heavy",
		collision_filter = "filter_player_and_enemy_hit_box_check",
		collision_type = "cylinder",
		radius = 4.25,
		height = 4,
		offset_right = 0,
		offset_forward = -4,
		offset_up = 0,
		bot_threat_duration = 70/30, 
		
		rotation_time = 0,
		ignore_staggers = {
			true,
			true,
			true,
			false,
			false,
			false,
		},

		shove_speed = 9,
		shove_z_speed = 6,
		player_push_speed = 20,
		player_push_speed_blocked = 15,
		ignore_abort_on_blocked_attack = true,

		hit_ai_func = function( unit, blackboard, hit_unit )
			
			local stat_names = {"storm_vermin_warlord_kills_enemies", "storm_vermin_warlord_kills_enemies_cata"}

			for i = 1, #stat_names do
				local current_difficulty = Managers.state.difficulty:get_difficulty()
				local allowed_difficulties = QuestSettings.allowed_difficulties[stat_names[i]]
				local allowed_difficulty = allowed_difficulties[current_difficulty]

				if allowed_difficulty and not blackboard.kill_skaven_challenge_completed then
					local hit_unit_blackboard = BLACKBOARDS[hit_unit]
					local is_skaven = hit_unit_blackboard.breed.race == "skaven"
					local num_times_hit_skaven = blackboard.num_times_hit_skaven
					if is_skaven then
						blackboard.num_times_hit_skaven = num_times_hit_skaven + 1
					end

					if blackboard.num_times_hit_skaven >= QuestSettings.storm_vermin_warlord_kills_enemies then
						local statistics_db = Managers.player:statistics_db()
						statistics_db:increment_stat_and_sync_to_clients(stat_names[i])
						blackboard.kill_skaven_challenge_completed = true




					end
				end
			end
		end,
	},
	defensive_mode_spin = {
		action_weight = 4,
		considerations = UtilityConsiderations.storm_vermin_champion_defensive_spin,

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
			cataclysm_2 = 50,
			cataclysm_3 = 50,
			versus_base = 20,
		},
		fatigue_type = "blocked_slam",
		damage_type = "grenade",
		hit_react_type = "heavy",
		collision_filter = "filter_player_and_enemy_hit_box_check",
		collision_type = "cylinder",
		radius = 4.25,
		height = 4,
		offset_right = 0,
		offset_forward = -4,
		offset_up = 0,
		bot_threat_duration = 80/30, 
		
		rotation_time = 0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			true,
		},

		shove_speed = 9,
		shove_z_speed = 6,
		player_push_speed = 20,
		player_push_speed_blocked = 15,
		ignore_abort_on_blocked_attack = true,

		hit_ai_func = function( unit, blackboard, hit_unit )
			
			local stat_names = {"storm_vermin_warlord_kills_enemies", "storm_vermin_warlord_kills_enemies_cata"}

			for i = 1, #stat_names do
				local current_difficulty = Managers.state.difficulty:get_difficulty()
				local allowed_difficulties = QuestSettings.allowed_difficulties[stat_names[i]]
				local allowed_difficulty = allowed_difficulties[current_difficulty]

				if allowed_difficulty and not blackboard.kill_skaven_challenge_completed then
					local hit_unit_blackboard = BLACKBOARDS[hit_unit]
					local is_skaven = hit_unit_blackboard.breed.race == "skaven"
					local num_times_hit_skaven = blackboard.num_times_hit_skaven
					if is_skaven then
						blackboard.num_times_hit_skaven = num_times_hit_skaven + 1
					end

					if blackboard.num_times_hit_skaven >= QuestSettings.storm_vermin_warlord_kills_enemies then
						local statistics_db = Managers.player:statistics_db()
						statistics_db:increment_stat_and_sync_to_clients(stat_names[i])
						blackboard.kill_skaven_challenge_completed = true




					end
				end
			end
		end,
	},
	special_attack_sweep_left = {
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
		fatigue_type = BreedTweaks.fatigue_types.elite_sweep.normal_attack,
		damage_type = "cutting",
		hit_react_type = "medium",
		
		mode = "radial_cylinder",
		direction = "counter_clockwise",
		overlap_start_time = 17/(30*1.05), 
		overlap_end_time = 25/(30*1.05),
		overlap_start_angle_offset = -math.pi,
		overlap_end_angle_offset = 0.5*math.pi,
		collision_filter = "filter_player_and_husk_trigger",

		collision_type = "cylinder",
		radius = 2.4,
		height = 2,
		offset_right = 0,
		offset_forward = -1.5,
		offset_up = 0,
		bot_threat_duration = 30/30,
		
		rotation_time = 0,
		ignore_staggers = {true, false, false, true, true, false},
		
		player_push_speed = 12,
		player_push_speed_blocked = 10,
		throw_dialogue_system_event_on_dodged_attack = true,
	},
	special_attack_sweep_right = {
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
		fatigue_type = BreedTweaks.fatigue_types.elite_sweep.normal_attack,
		damage_type = "cutting",
		hit_react_type = "medium",
		
		mode = "radial_cylinder",
		direction = "clockwise",
		overlap_start_time = 11/30,
		overlap_end_time = 22/30,
		overlap_start_angle_offset = -0.5*math.pi,
		overlap_end_angle_offset = math.pi,
		collision_filter = "filter_player_and_husk_trigger",

		collision_type = "cylinder",
		radius = 2.4,
		height = 2,
		offset_right = 0,
		offset_forward = -1.1,
		offset_up = 0,
		bot_threat_duration = 25/30, 

		rotation_time = 0,
		ignore_staggers = {true, false, false, true, true, false},
		
		player_push_speed = 14,
		player_push_speed_blocked = 12,
		throw_dialogue_system_event_on_dodged_attack = true,
	},
	dual_lunge_attack = {
		action_weight = 5,
		considerations = UtilityConsiderations.storm_vermin_champion_running_attack,
		
		attack_sequence = {
			{ attack_anim = "attack_run_2"},
		},
		

		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 40,
			cataclysm = 40,
			cataclysm_2 = 40,
			cataclysm_3 = 40,
			versus_base = 20,
		},
		fatigue_type = "blocked_attack",
		damage_type = "cutting",
		hit_react_type = "medium",
		
		mode = "continuous_overlap",
		overlap_start_time = 25/30,
		overlap_end_time = 49/30,
		movement_controlled_rotation = false,
		animation_driven = true,
		
		range = 2.2,
		height = 2,
		width = 1.0,
		offset_forward = 0.15,
		offset_up = 0,
		
		rotation_time = 1.5,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		player_push_speed = 12,
		player_push_speed_blocked = 12,
	},
	special_running_attack = {
		action_weight = 5,
		considerations = UtilityConsiderations.storm_vermin_champion_running_attack,

		attack_sequence = {
			{ attack_anim = "charge_attack_step" },
			{ attack_anim = "attack_run_2", at=5/(30 * 1.3)},
		},
		
		damage = 20,
		difficulty_damage = {
			easy = 15,
			normal = 20,
			hard = 25,
			harder = 30,
			hardest = 40,
			cataclysm = 40,
			cataclysm_2 = 40,
			cataclysm_3 = 40,
			versus_base = 20,
		},
		fatigue_type = "blocked_attack",
		damage_type = "cutting",
		hit_react_type = "medium",
		
		mode = "continuous_overlap",
		overlap_start_time = 32/(30 * 1.3),
		overlap_end_time = 42/(30 * 1.3),
		movement_controlled_rotation = false,
		animation_driven = true,

		range = 2,
		height = 2,
		width = 1.0,
		offset_forward = 0.8,
		offset_up = 0,
		
		rotation_time = 1.2,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		player_push_speed = 16,
		player_push_speed_blocked = 12,
	},
	special_lunge_attack = {
		action_weight = 5,
		considerations = UtilityConsiderations.storm_vermin_champion_lunge_attack,
		
		attack_sequence = {
			{ attack_anim = "charge_attack_step" },
			{ attack_anim = "charge_attack_lunge", at=32/30, animation_drive_scale=0.40},
		},
		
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
		fatigue_type = "blocked_slam",
		damage_type = "cutting",
		hit_react_type = "medium",

		range = 2,
		height = 2,
		width = 1,
		offset_forward = 0.25,
		offset_up = 0,
		mode = "continuous_overlap",
		overlap_start_time = 33/30,
		overlap_end_time = (38+33)/30,
		animation_driven = true,
		
		rotation_time = 1.0,
		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			false,
		},

		player_push_speed = 18,
		player_push_speed_blocked = 14,

		throw_dialogue_system_event_on_missed_attack = true,
		
		overlap_check_walls_range = 2,
		overlap_check_walls_time = 1.75,
		wall_collision_stun_time = 35/30,
		wall_collision_anim = "charge_attack_lunge_miss",
	},
	smash_door = {
		move_anim = "move_fwd",
		attack_anim = "attack_pounce",
		damage = 3,
		damage_type = "cutting",
		unblockable = true,
	},
	stagger = {
		custom_enter_function = function(unit, blackboard, t, action)
			assert(ScriptUnit.has_extension(unit, "ai_shield_system"), "skaven_storm_vermin_warlord dont have ai_shield_user_extension")
			local stagger = blackboard.stagger
			local stagger_type = blackboard.stagger_type
			local ai_shield_extension = ScriptUnit.extension(unit, "ai_shield_system")
			local shield_user = not ai_shield_extension.shield_broken
			local is_dual_wield_mode = blackboard.dual_wield_mode
			local stagger_anims = action.stagger_anims[ stagger_type ]
			local idle_event = "idle"
			
			if stagger_type == stagger_types.explosion then
				return stagger_anims, idle_event
			end
			
			blackboard.stagger_ignore_anim_cb = false
			if shield_user and stagger and is_dual_wield_mode then
				if blackboard.stagger_block_timer and t < blackboard.stagger_block_timer then
					blackboard.stagger_time = blackboard.stagger_time + 0.35
					ai_shield_extension:set_is_blocking(true)
					stagger_anims = action.shield_block_anims[ stagger_type ]
				else
					blackboard.stagger_time = 0
					stagger_anims = action.stagger_anims[ stagger_type ]
					ai_shield_extension:set_is_blocking(false)
				end
			else
				blackboard.stagger_time = 0
				stagger_anims = action.stagger_anims[ stagger_type ]
				ai_shield_extension:set_is_blocking(false)
			end

			return stagger_anims, idle_event
		end,
		scale_animation_speeds = true,
		stagger_animation_scale = 3.5,
		ignore_block_on_leave = true,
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
		},
		
		shield_block_anims = {
			{  
				fwd = {"stagger_bwd_block_short"},
				bwd = {"stagger_bwd_block_short"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block_short"},
			},
			{  
				fwd = {"stagger_bwd_block"},
				bwd = {"stagger_bwd_block"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block"},
			},
			{  
				fwd = {"stagger_bwd_block"},
				bwd = {"stagger_bwd_block"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block"},
			},
			{  
				fwd = {"stagger_bwd_block"},
				bwd = {"stagger_bwd_block"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block"},
			},
			{  
				fwd = {"stagger_bwd_block"},
				bwd = {"stagger_bwd_block"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block"},
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_exp"},
				left = {"stagger_left_exp"},
				right = {"stagger_right_exp"},
				dwn = {"stagger_bwd_exp"}
			},
			{  
				fwd = {"stagger_bwd_block"},
				bwd = {"stagger_bwd_block"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block"},
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_bwd_block"},
				bwd = {"stagger_bwd_block"},
				left = {"stagger_left_block"},
				right = {"stagger_right_block"},
				dwn = {"stagger_bwd_block"},
			},
		},
		dodge_anims = {
			{  
				fwd = {"stagger_bwd_dodge"},
				bwd = {"stagger_bwd_dodge"},
				left = {"stagger_left_dodge"},
				right = {"stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge"},
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				bwd = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
				left = {"stagger_bwd_dodge", "stagger_left_dodge"},
				right = {"stagger_bwd_dodge", "stagger_right_dodge"},
				dwn = {"stagger_bwd_dodge", "stagger_left_dodge", "stagger_right_dodge"},
			},
		},
		
		shield_stagger_anims = {
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"},
				dwn = {"stun_down"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left"},
				right = {"stagger_right"},
				dwn = {"stagger_bwd"}
			},
			{  
				fwd = {"stagger_fwd"},
				bwd = {"stagger_bwd"},
				left = {"stagger_left"},
				right = {"stagger_right"},
				dwn = {"stagger_bwd"}
			},
			{  
				fwd = {"stun_ranged_fwd"},
				bwd = {"stun_ranged_bwd"},
				left = {"stun_ranged_left"},
				right = {"stun_ranged_right"},
				dwn = {"stun_ranged_bwd"}
			},
			{  
				fwd = {"stun_ranged_fwd"},
				bwd = {"stun_ranged_bwd"},
				left = {"stun_ranged_left"},
				right = {"stun_ranged_right"},
				dwn = {"stun_ranged_bwd"}
			},
			{  
				fwd = {"stagger_fwd_exp"},
				bwd = {"stagger_bwd_exp"},
				left = {"stagger_left_exp"},
				right = {"stagger_right_exp"},
				dwn = {"stagger_bwd_exp"}
			},
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"},
				dwn = {"stun_bwd_sword"}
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
				left = {"stagger_left"},
				right = {"stagger_right"},
				dwn = {"stagger_bwd"}
			},
		},
	},
	spawn_sequence = {
		action_weight = 20,
		considerations = UtilityConsiderations.storm_vermin_champion_spawn,
	},
	turn_to_face_target = {
		action_weight = 20,
		considerations = UtilityConsiderations.storm_vermin_champion_turn_to_face_target,
		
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
		find_spawn_points = true,
		spawn_group = "warlord_spawners", 
		spawn_list = {"skaven_storm_vermin", "skaven_storm_vermin"},

		difficulty_spawn_list = {
			easy = {"skaven_storm_vermin"},
			normal = {"skaven_clan_rat_with_shield", "skaven_clan_rat_with_shield"},
			hard = {"skaven_storm_vermin", "skaven_storm_vermin"},
			harder = {"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
			hardest = {"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
			cataclysm = {"skaven_storm_vermin", "skaven_storm_vermin"},
			cataclysm_2 = {"skaven_storm_vermin", "skaven_storm_vermin"},
			cataclysm_3 = {"skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin"},
			versus_base = {"skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin","skaven_storm_vermin", "skaven_storm_vermin"},
		},
		duration = 3,
		defensive_mode_duration = 25,
		animation = "call_allies",
		run_to_spawn_speed = 7,
		spawn = "stormdorf_boss_event_defensive_hard",
		stinger_name = "enemy_horde_stinger",
		
		difficulty_spawn = {
			easy = "stronghold_boss_event_defensive",
			normal = "stronghold_boss_event_defensive",
			hard = "stronghold_boss_event_defensive",
			harder = "stronghold_boss_event_defensive",
			hardest = "stronghold_boss_event_defensive",
			cataclysm = "stronghold_boss_event_defensive",
			cataclysm_2 = "stronghold_boss_event_defensive",
			cataclysm_3 = "stronghold_boss_event_defensive",
			versus_base = "stronghold_boss_event_defensive",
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

		ignore_staggers = {
			true,
			true,
			true,
			true,
			true,
			true,
		},
	},
	defensive_idle = {
		considerations = UtilityConsiderations.chaos_exalted_defensive_idle,
		action_weight = 1.0,
		idle_animation = "defensive_idle",
		force_idle_animation = false,
	},
	intro_idle = {
		idle_animation = {"defensive_idle"},
		force_idle_animation = false,
		action_weight = 0.5,
	},
	jump_to_position = {
		jump_animation = "intro_jump_down",
		land_animation = "intro_jump_down_land",
		horizontal_length = 15,
		action_weight = 1.0,
	},
	dual_combo_attack2 = {
		action_weight = 4,
		considerations = UtilityConsiderations.storm_vermin_warlord_dual_combo_attack,

		is_combo_attack = true,
		init_blackboard = {
			time_since_last_combo = math.huge,
		},

		attacks = {
			[1] = {
				attack_anim = {"attack_combo_1"},
				hit_multiple_targets = false,
				anim_driven = true,
				attack_time = 3,

				range = 2.5,
				height = 2.5,
				width = 1.2,
				offset_forward = 0,
				offset_up = 0,
				rotation_time = 0.4,
				rotation_speed = 0.2,
				next_combo_index = 2,

				staggers_allowed = WARLORD_ALLOWED_STAGGERS,
				player_push_speed = 10,
				player_push_speed_blocked = 8,
				push_units_in_the_way = pushed_data,
				push_close_units_during_attack = true,
				
				





 
			},
			[2] = {
				attack_anim = {"attack_combo_2"},
				hit_multiple_targets = false,
				anim_driven = true,
				attack_time = 3,
				triggers_anim_cb_damage_multiple_times = true,
				
				range = 2.5,
				height = 1.75,
				width = 2.0,
				offset_forward = 0.5,
				offset_up = 1,
				rotation_time = 3.0,
				rotation_speed = 10.0,
				next_combo_index = 3,

				staggers_allowed = WARLORD_ALLOWED_STAGGERS,
				player_push_speed = 10,
				player_push_speed_blocked = 8,
				push_units_in_the_way = pushed_data,
				push_close_units_during_attack = true,

				





 
			},
			[3] = {
				attack_anim = {"attack_combo_3"},
				hit_multiple_targets = false,
				anim_driven = true,
				attack_time = 3,

				damage_done_time = 20/(30*1.25),
				
				range = 2.5,
				height = 2.2,
				width = 1.2,
				offset_forward = 0,
				offset_up = 0,
				rotation_time = 1.5,
				rotation_speed = 20,
				staggers_allowed = WARLORD_ALLOWED_STAGGERS,
				player_push_speed = 10,
				player_push_speed_blocked = 8,
				push_units_in_the_way = pushed_data,
				push_close_units_during_attack = true,

				





 
			},
		},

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
		fatigue_type = "blocked_sv_sweep",
		damage_type = "cutting",
		hit_react_type = "medium",
		unblockable = false,
		
		player_push_speed = 10,
		player_push_speed_blocked = 6,
		stagger_impact = {
			stagger_types.weak,
			stagger_types.medium,
			stagger_types.none,
			stagger_types.none
		},
		stagger_distance = 2,
	
		allow_friendly_fire = true,
	},
}

BreedActions.skaven_storm_vermin_warlord = table.create_copy(BreedActions.skaven_storm_vermin_warlord, action_data)