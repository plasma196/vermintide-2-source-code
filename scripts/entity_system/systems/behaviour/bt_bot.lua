BotBehaviors = BotBehaviors or {}

local ACTIONS_DEFAULT = BotActions.default

BotBehaviors.default =
{
	"BTSelector", name = "default",
		{ "BTNilAction", name = "disabled", condition = "is_disabled" },
		
		{ "BTSelector", name = "revive", condition = "can_revive",
			{ "BTBotInventorySwitchAction", name = "switch_melee", condition = "is_slot_not_wielded", condition_args = {"slot_melee"}, action_data = ACTIONS_DEFAULT.switch_melee },
			{ "BTBotInteractAction", name = "do_revive", action_data = ACTIONS_DEFAULT.revive },
		},
		
		{ "BTNilAction", name = "transported_idle", condition = "is_transported" },

		{ "BTSelector", name = "rescue_hanging_from_hook", condition = "can_rescue_hanging_from_hook",
			{ "BTBotInventorySwitchAction", name = "switch_melee", condition = "is_slot_not_wielded", condition_args = {"slot_melee"}, action_data = ACTIONS_DEFAULT.switch_melee },
			{ "BTBotInteractAction", name = "do_rescue_hanging_from_hook", action_data = ACTIONS_DEFAULT.rescue_hanging_from_hook },
		},
		{ "BTSelector", name = "rescue_leadge_hanging", condition = "can_rescue_ledge_hanging",
			{ "BTBotInventorySwitchAction", name = "switch_melee", condition = "is_slot_not_wielded", condition_args = {"slot_melee"}, action_data = ACTIONS_DEFAULT.switch_melee },
			{ "BTBotInteractAction", name = "do_rescue_leadge_hanging", action_data = ACTIONS_DEFAULT.rescue_ledge_hanging },
		},

		{ "BTSelector", name = "heal_other", condition = "can_heal_player",
			{ "BTBotInventorySwitchAction", name = "switch_healing_kit", condition = "is_slot_not_wielded", condition_args = {"slot_healthkit"}, action_data = ACTIONS_DEFAULT.switch_heal },
			{ "BTBotInteractAction", name = "use_other_heal", action_data = ACTIONS_DEFAULT.use_heal_on_player },
		},

		{ "BTSelector", name = "give_heal_item", condition = "can_help_in_need_player", condition_args = {"can_accept_heal_item"},
			{ "BTBotInventorySwitchAction", name = "switch_healing_draught", condition = "is_slot_not_wielded", condition_args = {"slot_healthkit"}, action_data = ACTIONS_DEFAULT.switch_heal },
			{ "BTBotInteractAction", name = "do_give_heal_item", action_data = ACTIONS_DEFAULT.do_give_heal_item },
		},
		{ "BTSelector", name = "give_grenade", condition = "can_help_in_need_player", condition_args = {"can_accept_grenade"},
			{ "BTBotInventorySwitchAction", name = "switch_grenade", condition = "is_slot_not_wielded", condition_args = {"slot_grenade"}, action_data = ACTIONS_DEFAULT.switch_grenade },
			{ "BTBotInteractAction", name = "do_give_grenade", action_data = ACTIONS_DEFAULT.do_give_grenade },
		},
		{ "BTSelector", name = "give_potion", condition = "can_help_in_need_player", condition_args = {"can_accept_potion"},
			{ "BTBotInventorySwitchAction", name = "switch_potion", condition = "is_slot_not_wielded", condition_args = {"slot_potion"}, action_data = ACTIONS_DEFAULT.switch_potion },
			{ "BTBotInteractAction", name = "do_give_potion", action_data = ACTIONS_DEFAULT.do_give_potion },
		},

		{ "BTSelector", name = "drop_grimoire", condition = "should_drop_grimoire",
			{ "BTBotInventorySwitchAction", name = "switch_grimoire", condition = "is_slot_not_wielded", condition_args = {"slot_potion"}, action_data = ACTIONS_DEFAULT.switch_potion },
			{ "BTBotDropPickupAction", name = "do_drop_grimoire" },
		},
		
		{ "BTBotInteractAction", name = "loot", condition = "can_loot" },
		{ "BTSelector", name = "heal_self", condition = "bot_should_heal",
			{ "BTBotInventorySwitchAction", name = "switch_healing_kit", condition = "is_slot_not_wielded", condition_args = {"slot_healthkit"}, action_data = ACTIONS_DEFAULT.switch_heal },
			{ "BTBotHealAction", name = "use_heal" },
		},

		{ "BTSelector", name = "activate_normal_ability", condition = "can_activate_ability", condition_args = {"activate_ability"},
			{ "BTBotInventorySwitchAction", name = "switch_melee", condition = "is_slot_not_wielded", condition_args = {"slot_melee", "slot_career_skill_weapon"}, action_data = ACTIONS_DEFAULT.switch_melee },
			{ "BTBotActivateAbilityAction", name = "use_ability", action_data = ACTIONS_DEFAULT.use_ability },
		},
		{ "BTSelector", name = "activate_ranged_shot_ability", condition = "can_activate_ability", condition_args = {"shoot_ability"},
			{ "BTBotShootAction", name = "shoot_ability", action_data = ACTIONS_DEFAULT.shoot_ability },
		},

		{ "BTSelector", name = "attack_priority_target", condition = "has_priority_or_opportunity_target",
			{ "BTSelector", name = "ability_weapon", condition = "can_activate_ability", condition_args = {"ranged_weapon"},
				{ "BTBotActivateAbilityAction", name = "switch_ability_priority_target", condition = "is_slot_not_wielded", condition_args = {"slot_career_skill_weapon"}, action_data = ACTIONS_DEFAULT.use_ability },
				{ "BTBotShootAction", name = "ability_shoot_priority_target", action_data = ACTIONS_DEFAULT.shoot },
			},
			{ "BTSelector", name = "melee_priority_target", condition = "bot_in_melee_range",
				{ "BTBotInventorySwitchAction", name = "switch_melee_priority_target", condition = "is_slot_not_wielded", condition_args = {"slot_melee"}, action_data = ACTIONS_DEFAULT.switch_melee },
				{ "BTBotMeleeAction", name = "fight_melee_priority_target", action_data = ACTIONS_DEFAULT.fight_melee_priority_target },
			},
			{ "BTSelector", name = "ranged_priority_target", condition = "has_target_and_ammo_greater_than", condition_args = {ammo_percentage = 0, overcharge_limit_type = "maximum", overcharge_limit = 0.9},
				{ "BTBotInventorySwitchAction", name = "switch_ranged_priority_target", condition = "is_slot_not_wielded", condition_args = {"slot_ranged"}, action_data = ACTIONS_DEFAULT.switch_ranged },
				{ "BTBotShootAction", name = "shoot_priority_target", action_data = ACTIONS_DEFAULT.shoot },
			},
		},
		
		
			
			
			
		{ "BTBotTeleportToAllyAction", name = "teleport_out_of_range", condition = "should_teleport" },
		{ "BTUtilityNode", name = "in_combat",
			{ "BTSelector", name = "combat", action_data = ACTIONS_DEFAULT.combat,
				{ "BTSelector", name = "ability_weapon", condition = "can_activate_ability", condition_args = {"ranged_weapon"},
					{ "BTBotActivateAbilityAction", name = "switch_ability", condition = "is_slot_not_wielded", condition_args = {"slot_career_skill_weapon"}, action_data = ACTIONS_DEFAULT.use_ability },
					{ "BTBotShootAction", name = "ability_shoot", action_data = ACTIONS_DEFAULT.shoot },
				},
				{ "BTSelector", name = "melee", condition = "bot_in_melee_range",
					{ "BTSelector", name = "pick_weapon_slot", condition = "needs_weapon_swap", condition_args = {"slot_melee", "slot_ranged"},
						{ "BTBotInventorySwitchAction", name = "switch_alt_melee", condition = "has_better_alt_weapon", condition_args = {"slot_melee", "slot_ranged"}, action_data = ACTIONS_DEFAULT.switch_ranged },
						{ "BTBotInventorySwitchAction", name = "switch_melee", condition = "is_slot_not_wielded", condition_args = {"slot_melee"}, action_data = ACTIONS_DEFAULT.switch_melee },
					},
					{ "BTBotMeleeAction", name = "fight_melee", action_data = ACTIONS_DEFAULT.fight_melee },
				},
				{ "BTSelector", name = "ranged", condition = "has_target_and_ammo_greater_than", condition_args = {ammo_percentage = 0.5, overcharge_limit_type = "threshold", overcharge_limit = 0.9},
					{ "BTBotInventorySwitchAction", name = "switch_ranged", condition = "is_slot_not_wielded", condition_args = {"slot_ranged"}, action_data = ACTIONS_DEFAULT.switch_ranged },
					{ "BTBotShootAction", name = "shoot", action_data = ACTIONS_DEFAULT.shoot },
				},
			},
			{ "BTSelector", name = "follow", action_data = ACTIONS_DEFAULT.follow,
				{ "BTBotInteractAction", name = "open_door", condition = "can_open_door" },
				{ "BTSelector", name = "melee_break_object", condition = "bot_at_breakable",
					{ "BTBotInventorySwitchAction", name = "switch_melee_breakable", condition = "is_slot_not_wielded", condition_args = {"slot_melee"}, action_data = ACTIONS_DEFAULT.switch_melee },
					{ "BTBotMeleeAction", name = "destroying_object", action_data = ACTIONS_DEFAULT.destroy_object_melee },
				},
				{ "BTBotTeleportToAllyAction", name = "teleport_no_path", condition = "cant_reach_ally" },
				{ "BTSelector", name = "reload_weapon", condition = "wants_to_reload_weapon",
					{ "BTBotInventorySwitchAction", name = "switch_reload", condition = "is_wanted_slot_not_wielded", condition_args = {"wanted_slot_to_reload", "slot_ranged"}, action_data = ACTIONS_DEFAULT.switch_reload_slot },
					{ "BTBotActivateAbilityAction", name = "switch_ability", condition = "is_wanted_slot_not_wielded", condition_args = {"wanted_slot_to_reload", "slot_career_skill_weapon"}, action_data = ACTIONS_DEFAULT.use_ability },
					{ "BTBotReloadAction", name = "reload"},
				},
				{ "BTSelector", name = "vent_overcharge", condition = "should_vent_overcharge", condition_args = {overcharge_limit_type = "threshold", start_min_percentage = 0.5, start_max_percentage = 0.99, stop_percentage = 0.1},
					{ "BTBotInventorySwitchAction", name = "switch_ranged_vent", condition = "is_slot_not_wielded", condition_args = {"slot_ranged"}, action_data = ACTIONS_DEFAULT.switch_ranged },
					{ "BTBotReloadAction", name = "vent"},
				},

				{ "BTBotFollowAction", name = "successful_follow", action_data = ACTIONS_DEFAULT.successful_follow },
			},
		},
		{ "BTNilAction", name = "idle" },
}

BotBehaviors.dead =
{
	"BTNilAction", name = "dead",
}