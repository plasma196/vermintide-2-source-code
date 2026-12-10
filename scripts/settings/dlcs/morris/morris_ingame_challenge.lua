require "scripts/managers/challenges/boon_reactivation_rules"
require "scripts/managers/challenges/pickup_spawn_type"

local dlc_settings = DLCSettings.morris

local function only_on_travel_and_signature_levels()
	local mechanism = Managers.mechanism:game_mechanism()

	local run_controller = mechanism:get_deus_run_controller()

	if not run_controller then
		return false
	end

	local current_node = run_controller:get_current_node()
	return current_node.level_type == "TRAVEL" or current_node.level_type == "SIGNATURE"
end

dlc_settings.questing_knight_challenges = {
	deus = {
		always_reset_quest_pool = true,
		possible_challenges = {
			{ type = "kill_elites", reward = "deus_markus_questing_knight_passive_power_level", amount = { 1, 7, 7, 10, 10, 15, 15, 15 } },
			{ type = "kill_specials", reward = "deus_markus_questing_knight_passive_attack_speed", amount = { 1, 5, 5, 7, 7, 10, 10, 10 } },
			{ type = "kill_monsters", reward = "deus_markus_questing_knight_passive_cooldown_reduction", amount = { 1, 1, 1, 1, 1, 1, 1, 1 } },
			{ type = "find_deus_soft_currency", reward = "deus_markus_questing_knight_passive_damage_taken", amount = { 1, 5, 5, 5, 5, 5, 5, 5 }, condition = only_on_travel_and_signature_levels },
			{ type = "cleanse_cursed_chest", reward = "deus_markus_questing_knight_passive_health_regen", amount = { 1, 1, 1, 1, 1, 1, 1, 1 }, condition = only_on_travel_and_signature_levels },
		},
		side_quest_challenge = {
			type = "kill_enemies",
			reward = "markus_questing_knight_passive_strength_potion",
			amount = {1, 50, 60, 75, 85, 100, 100, 100},
		},
	},
}

dlc_settings.ingame_challenge_templates = {
	find_deus_soft_currency = {
		description = "challenge_description_find_deus_soft_currency_01",
		default_target = 1,
		events = {
			player_pickup_deus_soft_currency = function(t, data, player)
				return 1
			end,
		},
	},
	find_deus_weapon_chest = {
		description = "challenge_description_find_deus_weapon_chest_01",
		default_target = 1,
		events = {
			player_pickup_deus_weapon_chest = function(t, data, player)
				return 1
			end,
		},
	},
	cleanse_cursed_chest = {
		description = "challenge_description_cleansed_deus_curse_chest_01",
		default_target = 1,
		events = {
			player_cleansed_deus_cursed_chest = function(t, data, player)
				return 1
			end,
		},
	},
}

dlc_settings.ingame_challenge_rewards = {
	deus_markus_questing_knight_passive_cooldown_reduction = {
		type = "boon",
		icon = "icon_objective_cdr",
		sound = "Play_hud_grail_knight_stamina",
		target = "party",
		reward_id = "markus_questing_knight_passive_cooldown_reduction_buff",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},
	deus_markus_questing_knight_passive_cooldown_reduction_improved = {
		type = "boon",
		icon = "icon_objective_cdr",
		sound = "Play_hud_grail_knight_stamina",
		target = "party",
		reward_id = "markus_questing_knight_passive_cooldown_reduction_buff_improved",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},

	deus_markus_questing_knight_passive_attack_speed = {
		type = "boon",
		icon = "icon_objective_attack_speed",
		sound = "Play_hud_grail_knight_attack",
		target = "party",
		reward_id = "markus_questing_knight_passive_attack_speed_buff",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},
	deus_markus_questing_knight_passive_attack_speed_improved = {
		type = "boon",
		icon = "icon_objective_attack_speed",
		sound = "Play_hud_grail_knight_attack",
		target = "party",
		reward_id = "markus_questing_knight_passive_attack_speed_buff_improved",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},

	deus_markus_questing_knight_passive_power_level = {
		type = "boon",
		icon = "icon_objective_power_level",
		sound = "Play_hud_grail_knight_power",
		target = "party",
		reward_id = "markus_questing_knight_passive_power_level_buff",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},
	deus_markus_questing_knight_passive_power_level_improved = {
		type = "boon",
		icon = "icon_objective_power_level",
		sound = "Play_hud_grail_knight_power",
		target = "party",
		reward_id = "markus_questing_knight_passive_power_level_buff_improved",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},

	deus_markus_questing_knight_passive_damage_taken = {
		type = "boon",
		icon = "icon_objective_damage_taken",
		sound = "Play_hud_grail_knight_tank",
		target = "party",
		reward_id = "markus_questing_knight_passive_damage_taken_buff",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},
	deus_markus_questing_knight_passive_damage_taken_improved = {
		type = "boon",
		icon = "icon_objective_damage_taken",
		sound = "Play_hud_grail_knight_tank",
		target = "party",
		reward_id = "markus_questing_knight_passive_damage_taken_buff_improved",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},

	deus_markus_questing_knight_passive_health_regen = {
		type = "boon",
		icon = "icon_objective_health_regen",
		sound = "Play_hud_grail_knight_heal",
		target = "party",
		reward_id = "markus_questing_knight_passive_health_regen_buff",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},
	deus_markus_questing_knight_passive_health_regen_improved = {
		type = "boon",
		icon = "icon_objective_health_regen",
		sound = "Play_hud_grail_knight_heal",
		target = "party",
		reward_id = "markus_questing_knight_passive_health_regen_buff_improved",
		consume_type = "round",
		consume_value = 1,
		reactivation_rule = BoonReactivationRules.questing_knight,
	},
}
dlc_settings.ingame_challenge_rewards_description = {
	deus_markus_questing_knight_passive_cooldown_reduction = "markus_questing_knight_passive_cooldown_reduction",
	deus_markus_questing_knight_passive_attack_speed = "markus_questing_knight_passive_attack_speed",
	deus_markus_questing_knight_passive_power_level = "markus_questing_knight_passive_power_level",
	deus_markus_questing_knight_passive_damage_taken = "markus_questing_knight_passive_damage_taken",
}