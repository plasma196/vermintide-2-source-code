local ACTIONS = BreedActions.skaven_clan_rat

BreedBehaviors.horde_rat =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", },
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
		{ "BTUtilityNode", name = "in_combat", condition = "can_see_player",
			{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
			{ "BTAttackAction", name = "running_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack },
			{ "BTAttackAction", name = "normal_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.normal_attack },
			{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS.combat_shout },
		},
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}