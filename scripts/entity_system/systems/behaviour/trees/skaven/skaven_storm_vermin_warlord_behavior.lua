local ACTIONS = BreedActions.skaven_storm_vermin_warlord

local WARLORD_DEFENSIVE =
{ "BTUtilityNode", name = "in_defensive", condition = "should_be_defensive",
	{ "BTChampionAttackAction", name = "defensive_mode_spin", condition = "can_see_player", action_data = ACTIONS.defensive_mode_spin },
}

local WARLORD_OFFENSIVE =
{ "BTSelector", name = "has_target", condition = "can_see_player",

	{ "BTUtilityNode", name = "dual_wield_combat", condition = "warlord_dual_wielding", enter_hook = "on_warlord_dual_wield",
		{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
		{ "BTMeleeOverlapAttackAction", name = "dual_combo_attack2", action_data = ACTIONS.dual_combo_attack2, enter_hook = "on_warlord_disable_blocking" },
		{ "BTChampionAttackAction", name = "dual_attack_cleave", action_data = ACTIONS.dual_attack_cleave, enter_hook = "on_warlord_disable_blocking" },
		{ "BTChampionAttackAction", name = "dual_lunge_attack", action_data = ACTIONS.dual_lunge_attack, enter_hook = "on_warlord_disable_blocking" },
	},
	{ "BTUtilityNode", name = "halberd_combat", enter_hook = "on_warlord_halberd", condition = "warlord_halberding",
		{ "BTSequence", name="spawn_sequence", action_data = ACTIONS.spawn_sequence, enter_hook = "warlord_defensive_on_enter",
			{ "BTChampionAttackAction", name = "special_attack_spin_pre_spawn", action_data = ACTIONS.special_attack_spin },
			{ "BTSpawnAllies", name = "spawn", action_data = ACTIONS.spawn_allies },
		},
		{ "BTTargetRageAction", name = "turn_to_face_target", condition = "target_changed", action_data = ACTIONS.turn_to_face_target },
		
		{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
		{ "BTChampionAttackAction", name = "special_running_attack", action_data = ACTIONS.special_running_attack },
		{ "BTChampionAttackAction", name = "special_lunge_attack", action_data = ACTIONS.special_lunge_attack },
		{ "BTRandom", name = "special_attack_champion", action_data = ACTIONS.special_attack_champion,
			{ "BTChampionAttackAction", name = "special_attack_cleave", weight=1, action_data = ACTIONS.special_attack_cleave },
			{ "BTChampionAttackAction", name = "special_attack_sweep_left", weight=0.5, action_data = ACTIONS.special_attack_sweep_left },
			{ "BTChampionAttackAction", name = "special_attack_sweep_right", weight=0.5, action_data = ACTIONS.special_attack_sweep_right },
		},
		{ "BTChampionAttackAction", name = "special_attack_spin", action_data = ACTIONS.special_attack_spin },
	},
}


BreedBehaviors.storm_vermin_warlord =
{
	"BTSelector", name = "storm_vermin_warlord",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", enter_hook = "on_warlord_disable_blocking" },
		{ "BTSelector", name = "intro_sequence", condition = "lord_intro", action_data = ACTIONS.intro_sequence, enter_hook = "on_skaven_warlord_intro_enter", leave_hook = "on_lord_warlord_intro_leave",
			{ "BTMoveToGoalAction", name = "move_to_goal", action_data = ACTIONS.follow, condition = "has_goal_destination" },
			{ "BTIdleAction", name = "intro_idle", action_data = ACTIONS.intro_idle },
		},
		{ "BTSwitchWeaponsAction", name = "switch_weapons", condition = "switching_weapons", action_data = ACTIONS.switch_weapons },

		{ "BTJumpToPositionAction", name = "jump_to_position", condition = "warlord_jump_down", action_data = ACTIONS.jump_to_position},

		

		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},

		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
	
		WARLORD_DEFENSIVE,
		WARLORD_OFFENSIVE,
		
		{ "BTIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle },
		{ "BTIdleAction", name = "idle" },
}