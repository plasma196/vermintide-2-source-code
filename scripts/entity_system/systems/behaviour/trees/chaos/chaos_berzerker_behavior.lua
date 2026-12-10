local ACTIONS = BreedActions.chaos_berzerker

BreedBehaviors.berzerker =
{
	"BTSelector", name = "berzerker",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTHesitateAction", name = "hesitate", condition = "is_alerted", action_data = ACTIONS.alerted },
		{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting", action_data = ACTIONS.utility_action,
			{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
			{ "BTAttackAction", name = "running_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack },
			{ "BTComboAttackAction", name = "frenzy_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.frenzy_attack },
			{ "BTAttackAction", name = "normal_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.normal_attack },
		},
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}