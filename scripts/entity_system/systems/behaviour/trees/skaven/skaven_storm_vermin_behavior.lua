local ACTIONS = BreedActions.skaven_storm_vermin
local ACTIONS_SHIELD = BreedActions.skaven_storm_vermin_with_shield

local STORM_VERMIN_COMBAT_DESTRUCTIBLE_STATIC =
{ "BTSelector", name = "combat_destructible", condition = "has_destructible_as_target",
	{ "BTClanRatFollowAction", name = "move_to_destructible", action_data = ACTIONS.follow },
	{ "BTStormVerminAttackAction", name = "cleave_destructible", action_data = ACTIONS.special_attack_cleave },
}

local STORM_VERMIN_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
	{ "BTRandom", name = "running_attack", action_data = ACTIONS.running_attack,
		{ "BTStormVerminAttackAction", name = "running_special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_sweep },
	},
	{ "BTRandom", name = "special_attack", action_data = ACTIONS.special_attack,
		{ "BTStormVerminAttackAction", name = "special_attack_cleave", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_cleave },
		{ "BTStormVerminAttackAction", name = "special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS.special_attack_sweep },
	},
	{ "BTStormVerminPushAction", name = "push_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.push_attack },
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS.combat_shout },
}
local STORM_VERMIN_SHIELD_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS_SHIELD.follow },
	{ "BTRandom", name = "special_attack", action_data = ACTIONS_SHIELD.special_attack,
		{ "BTStormVerminAttackAction", name = "special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS_SHIELD.special_attack_sweep },
	},
	{ "BTStormVerminPushAction", name = "push_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_SHIELD.push_attack },
	{ "BTStormVerminPushAction", name = "push_attack_wake_up", condition = "ask_target_before_attacking", action_data = ACTIONS_SHIELD.push_attack_wake_up },
	{ "BTComboAttackAction", name = "frenzy_attack_ranged", condition = "ask_target_before_attacking", action_data = ACTIONS_SHIELD.frenzy_attack_ranged  },
	{ "BTComboAttackAction", name = "frenzy_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_SHIELD.frenzy_attack },
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS_SHIELD.combat_shout },
}

local STORM_VERMIN_SMART_OBJECT =
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.storm_vermin =
{
	"BTSelector", name = "storm_vermin",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked},
		STORM_VERMIN_SMART_OBJECT,
		STORM_VERMIN_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}

BreedBehaviors.storm_vermin_commander =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition="spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		STORM_VERMIN_SMART_OBJECT,
		STORM_VERMIN_COMBAT_DESTRUCTIBLE_STATIC,
		STORM_VERMIN_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}

BreedBehaviors.horde_vermin =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked},
		STORM_VERMIN_SMART_OBJECT,
		STORM_VERMIN_COMBAT_DESTRUCTIBLE_STATIC,
		STORM_VERMIN_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}

BreedBehaviors.shield_vermin =
{
	"BTSelector", name = "shield_vermin",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS_SHIELD.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS_SHIELD.blocked},
		STORM_VERMIN_SMART_OBJECT,
		STORM_VERMIN_SHIELD_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS_SHIELD.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS_SHIELD.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}