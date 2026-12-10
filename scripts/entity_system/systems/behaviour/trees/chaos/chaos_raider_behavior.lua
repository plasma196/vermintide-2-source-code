local ACTIONS = BreedActions.chaos_raider

local CHAOS_RAIDER_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
	{ "BTStormVerminAttackAction", name = "running_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack },
	{ "BTRandom", name = "moving_attack", action_data = ACTIONS.moving_attack,
		{ "BTStormVerminAttackAction", name = "running_special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_sweep },
		{ "BTStormVerminAttackAction", name = "running_special_attack_cleave", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_cleave },
	},
	{ "BTRandom", name = "special_attack", action_data = ACTIONS.special_attack,
		{ "BTStormVerminAttackAction", name = "special_attack_cleave", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_cleave },
		{ "BTStormVerminAttackAction", name = "special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_sweep },
	},
	{ "BTStormVerminPushAction", name = "push_attack", action_data = ACTIONS.push_attack },
}

local CHAOS_RAIDER_SMART_OBJECT =
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.raider =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		CHAOS_RAIDER_SMART_OBJECT,
		CHAOS_RAIDER_COMBAT,
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}

BreedBehaviors.raider_tutorial =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		CHAOS_RAIDER_SMART_OBJECT,
		{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
			{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
			{ "BTStormVerminAttackAction", name = "special_attack_cleave_tutorial", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_cleave_tutorial },
		},
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}