local ACTIONS = BreedActions.chaos_bulwark

BreedBehaviors.chaos_bulwark =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex", leave_hook = "bulwark_vortex_leave" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger_activated", action_data = ACTIONS.stagger, leave_hook = "bulwark_stagger_leave" },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
		},
		{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
			{ "BTTargetRageAction", name = "target_changed", action_data = ACTIONS.target_changed },
			{ "BTStormVerminAttackAction", name = "special_attack_quick", condition = "ask_target_before_attacking", action_data = ACTIONS.special_attack_quick },
			{ "BTMeleeOverlapAttackAction", name = "running_attack_charging", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack_charging },
			{ "BTMeleeOverlapAttackAction", name = "running_attack_right", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack_right },
			{ "BTStormVerminAttackAction", name = "special_attack_sweep", condition = "ask_target_before_attacking", action_data = ACTIONS.special_attack_sweep },
			{ "BTBulwarkFollowAction", name = "follow",  action_data = ACTIONS.follow },
		},
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow, leave_hook = "remove_goal_destination" },
		{ "BTIdleAction", name = "idle", condition = "no_target", action_data = ACTIONS.idle},
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}