local HEALTH_MULTIPLIER = 2

local breed_data = {
	
	base_unit = "units/props/deus_pinata/deus_pinata_01",
	animation_sync_rpc = "rpc_sync_anim_state_1",
	unit_template = "ai_unit_greed_pinata",
	hit_effect_template = "HitEffectsChaosGreedPinata",
	exchange_order = 1,
	race = "chaos",

	
	behavior = "chaos_greed_pinata",
	hit_reaction = "ai_default",
	death_reaction = "chaos_greed_pinata",
	proximity_system_check = true,
	flingable = false,
	vortexable = false,
	infighting = InfightingSettings.none,

	
	perception = "perception_regular",
	target_selection = "pick_closest_target",
	target_selection_alerted =  "pick_closest_target_infinte_range",
	perception_previous_attacker_stickyness_value = 0,
	detection_radius = 12,

	
	run_speed = 3,

	
	radius = 1,
	aoe_height = 1.5,
	size_variation_range = nil,
	weapon_reach = 1, 
	player_locomotion_constrain_radius = 0.7,
	smart_targeting_width = 0.2,
	smart_targeting_height_multiplier = 3.5, 
	smart_targeting_outer_width = 0.6,
	height = 1,

	
	has_inventory = false,

	
	max_health = {25 * HEALTH_MULTIPLIER, 25 * HEALTH_MULTIPLIER, 37.5 * HEALTH_MULTIPLIER, 50 * HEALTH_MULTIPLIER, 75 * HEALTH_MULTIPLIER, 75 * HEALTH_MULTIPLIER, 75 * HEALTH_MULTIPLIER, 75 * HEALTH_MULTIPLIER},
	bloodlust_health = 0,
	armor_category = 1,
	poison_resistance = 70,
	stagger_duration = { 1, 1, 1, 1, 1, 1, 1, 1 },
	no_stagger_duration = true,

	
	threat_value = 0,

	
	awards_positive_reinforcement_message = true,

	
	debug_color = {255, 100, 200 , 200},
	debug_spawn_category = "Misc",
	
	
	bone_lod_level = 0,

	
	smart_object_template = "special",

	
	run_on_spawn = AiBreedSnippets.on_greed_pinata_spawned,
	
	hit_zones = {
		torso = 	{ prio = 1, actors = { "j_neck" } },
		neck = 		{ prio = 2, actors = { "j_neck" } },
		full = 		{ prio = 3, actors = { } },
	},

	bot_melee_aim_node = "j_neck",
	override_bot_target_node = "j_neck",
	target_head_node = "j_neck",

	allowed_layers = {
		ledges = 10,
		ledges_with_fence = 10,
		teleporters = 5,
		jumps = 10,
		doors = 1.5,
		planks = 1.5,
		bot_poison_wind = 10,
		fire_grenade = 10,
		bot_ratling_gun_fire = 10,
		temporary_wall = 1,
		destructible_wall = 0,
	},
}

Breeds.chaos_greed_pinata = table.create_copy(Breeds.chaos_greed_pinata, breed_data)

local action_data =
{
	flee = {
		escaped_players_distance_sq = 100*100,	
	},
	idle =
	{
		sound_when_near_event = "Play_loot_rat_near_sound",
		sound_when_near_distance_sqr = 30*30,
	},
	teleport = {
		teleport_effect = "fx/deus_prop_pinata_teleport"
	},
	
	stagger = {
		custom_exit_function = AiBreedSnippets.on_loot_rat_stagger_action_done,
		stagger_anims = {
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
			},
			{  
				fwd = {"stun_fwd_sword"},
				bwd = {"stun_bwd_sword"},
				left = {"stun_left_sword"},
				right = {"stun_right_sword"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
			{  
				fwd = { },
				bwd = { },
				left = { },
				right = { },
			},
			{  
				fwd = {"stagger_fwd_gather"},
				bwd = {"stagger_fwd_gather"},
				left = {"stagger_fwd_gather"},
				right = {"stagger_fwd_gather"}
			},
		}
	},
}

BreedActions.chaos_greed_pinata = table.create_copy(BreedActions.chaos_greed_pinata, action_data)