require "scripts/unit_extensions/human/ai_player_unit/ai_utils"

PlayerBots = PlayerBots or {}
BotActions = BotActions or {}
BotConstants = BotConstants or {}

BotActions.default = {
	follow = {
		action_weight = 1,
	},
	successful_follow = {
		action_weight = 1,
	},
	goto_transport = {
		name = "goto_transport",
		move_anim = "move_start_fwd",
		considerations = UtilityConsiderations.follow,
		action_weight = 1,
		goal_selection = "new_goal_in_transport",
	},
	shoot = {
		action_weight = 1,
		minimum_obstruction_reevaluation_time = 0.2,
		maximum_obstruction_reevaluation_time = 0.3,
		evaluation_duration = 2,
		evaluation_duration_without_firing = 3,
	},
	shoot_ability = {
		action_weight = 1,
		minimum_obstruction_reevaluation_time = 0.2,
		maximum_obstruction_reevaluation_time = 0.3,
		evaluation_duration = 2,
		evaluation_duration_without_firing = 4,
		abort_input = "defend",
		charge_input = "activate_ability",
		fire_input = "none",
		slot_name = "slot_career_skill_weapon", 
	},
	switch_melee = {
		action_weight = 1,
		wanted_slot = "slot_melee"
	},
	switch_ranged = {
		action_weight = 1,
		wanted_slot = "slot_ranged"
	},
	switch_heal = {
		action_weight = 1,
		wanted_slot = "slot_healthkit"
	},
	switch_potion = {
		wanted_slot = "slot_potion"
	},
	switch_grenade = {
		wanted_slot = "slot_grenade"
	},
	switch_reload_slot = {
		wanted_slot_key = "wanted_slot_to_reload",
	},
	fight_melee_priority_target = {
		engage_range = math.huge,
		engage_range_threat = math.huge,
		engage_range_near_follow_pos = math.huge,
		engage_range_near_follow_pos_threat = math.huge,
		override_engage_range_to_follow_pos = math.huge,
		override_engage_range_to_follow_pos_threat = math.huge,
	},
	fight_melee = {
		engage_range = 6,
		engage_range_threat = 2,
		engage_range_near_follow_pos = 10,
		engage_range_near_follow_pos_threat = 3,
		override_engage_range_to_follow_pos = 10,
		override_engage_range_to_follow_pos_threat = 3,
	},
	destroy_object_melee = {
		destroy_object = true,
		do_not_update_engage_position = true,
		engage_range = math.huge,
		engage_range_threat = math.huge,
		engage_range_near_follow_pos = math.huge,
		engage_range_near_follow_pos_threat = math.huge,
		override_engage_range_to_follow_pos = math.huge,
		override_engage_range_to_follow_pos_threat = math.huge,
	},
	combat = {
		action_weight = 1,
	},
	revive = {
		aim_node = "j_head",
		use_block_interaction = true,
	},
	use_heal_on_player = {
		aim_node = "j_head",
		input = "charge_shot",
	},
	do_give_grenade = {
		aim_node = "j_head",
		input = "defend",
	},
	do_give_potion = {
		aim_node = "j_head",
		input = "defend",
	},
	do_give_heal_item = {
		aim_node = "j_head",
		input = "defend",
	},
	rescue_hanging_from_hook = {
		aim_node = "j_hips",
		use_block_interaction = true,
	},
	rescue_ledge_hanging = {
		aim_node = "j_head",
		use_block_interaction = true,
	},
	use_ability = {
		dr_ironbreaker = {
			activation = {},
			wait_action = {input="defend"},
			end_condition = {buffs={"bardin_ironbreaker_activated_ability", "bardin_ironbreaker_activated_ability_duration"}}
		},
		dr_slayer = {
			activation = {action="aim_at_target"},
			wait_action = nil,
			end_condition = nil,
		},
		dr_ranger = {
			activation = {},
			wait_action = nil,
			end_condition = { is_slot_not_wielded = {"slot_career_skill_weapon"} },
		},
		dr_engineer = {
			activation = {},
			wait_action = nil,
			end_condition = {},
		},
		es_mercenary = {
			activation = {},
			wait_action = nil,
			end_condition = nil,
		},
		es_huntsman = {
			activation = {},
			wait_action = nil,
			end_condition = {buffs={"markus_huntsman_activated_ability"}, done_when_arriving_at_destination=true},
		},
		es_knight = {
			activation = {action="aim_at_target"},
			wait_action = nil,
			end_condition = nil,
		},
		es_questingknight = {
			activation = {action="aim_at_target", dynamic_target_unit=true, move_to_target_unit=true, max_distance_sq=20},
			wait_action = nil,
			end_condition = { is_slot_not_wielded = {"slot_career_skill_weapon"} },
		},
		we_waywatcher = {
			
		},
		we_maidenguard = {
			activation = {action="aim_at_target"},
			wait_action = nil,
			end_condition = nil,
		},
		we_thornsister = {
			activation = {action="aim_at_target", fast_aim=true},
			wait_action = nil,
			end_condition = nil,
		},
		wh_captain = {
			activation = {},
			wait_action = nil,
			end_condition = nil,
		},
		wh_bountyhunter = {
			
		},
		wh_zealot = {
			activation = {action="aim_at_target"},
			wait_action = nil,
			end_condition = nil,
		},
		wh_priest = {
			activation = {action="aim_at_target", min_hold_time = 0.2},
			wait_action = nil,
			end_condition = { is_slot_not_wielded = {"slot_career_skill_weapon"} },
		},
		we_shade = {
			activation = {},
			wait_action = nil,
			end_condition = {buffs={"kerillian_shade_activated_ability", "kerillian_shade_activated_ability_duration"}, done_when_arriving_at_destination=true},
		},
		bw_adept = {
			activation = {action="aim_at_target", min_hold_time = 0.2},
			wait_action = nil,
			end_condition = nil,
		},
		bw_scholar = {
			
		},
		bw_unchained = {
			activation = {},
			wait_action = nil,
			end_condition = nil,
		},
		bw_necromancer = {
			activation = {},
			wait_action = nil,
			end_condition = nil,
		},
	}
}


for category_name, category_table in pairs(BotActions) do
	for action_name, action_table in pairs(category_table) do
		action_table.name = action_name
		action_table.considerations = UtilityConsiderations["player_bot_" .. category_name .. "_" .. action_name] or nil
	end
end

PlayerBots.default = {
	behavior = "default",
}

BotConstants.default = {
	FLAT_MOVE_TO_EPSILON = 0.05,
	FLAT_MOVE_TO_PREVIOUS_POS_EPSILON = 0.25,
	Z_MOVE_TO_EPSILON = 0.3,

	
	DEFAULT_BOT_THREAT_DIFFICULTY_DATA = {
		normal = 			{max_start_delay=0.35},
		hard = 				{max_start_delay=0.00},
		harder = 			{max_start_delay=0.00},
		hardest = 			{max_start_delay=0.00},
		cataclysm =			{max_start_delay=0.00},
		cataclysm_2 =		{max_start_delay=0.00},
		cataclysm_3 =		{max_start_delay=0.00},
		versus_base =		{max_start_delay=0.00},

	},

	
	OPPORTUNITY_TARGET_REACTION_TIMES = {
		normal = 			{min=10.0, max=20.0},
		hard = 				{min=0.20, max=0.65},
		harder = 			{min=0.20, max=0.65},
		hardest = 			{min=0.20, max=0.65},
		cataclysm =			{min=0.20, max=0.65},
		cataclysm_2 =		{min=0.20, max=0.65},
		cataclysm_3 =		{min=0.20, max=0.65},
		versus_base =		{min=0.20, max=0.65},
	},
}