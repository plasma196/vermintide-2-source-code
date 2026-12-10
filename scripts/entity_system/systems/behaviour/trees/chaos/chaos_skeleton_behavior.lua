local ACTIONS = BreedActions.chaos_skeleton

BreedBehaviors.chaos_skeleton =
{
	"BTSelector", name = "chaos_skeleton",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTZombieExplodeAction", name = "explosion_attack", condition = "at_door_smartobject", action_data = ACTIONS.explosion_attack },
		},

		{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
			{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
			
		},

		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target", action_data = ACTIONS.idle },
		{ "BTFallbackIdleAction", name = "fallback_idle", action_data = ACTIONS.fallback_idle },
}