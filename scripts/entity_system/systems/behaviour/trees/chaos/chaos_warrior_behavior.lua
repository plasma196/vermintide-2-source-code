local ACTIONS = BreedActions.chaos_warrior

local CHAOS_WARRIOR_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
	
	{ "BTCombatStepAction", name = "combat_step", action_data = ACTIONS.combat_step },
	{ "BTClanRatFollowAction", name = "follow",  action_data = ACTIONS.follow },
	{ "BTStormVerminAttackAction", name = "running_attack_right", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack_right },
	{ "BTStormVerminAttackAction", name = "special_attack_cleave", condition = "ask_target_before_attacking", action_data = ACTIONS.special_attack_cleave },
	{ "BTStormVerminAttackAction", name = "special_attack_sweep", condition = "ask_target_before_attacking", action_data = ACTIONS.special_attack_sweep },
	{ "BTStormVerminAttackAction", name = "special_attack_launch", condition = "ask_target_before_attacking", action_data = ACTIONS.special_attack_launch },
	{ "BTStormVerminPushAction", name = "push_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.push_attack },
	{ "BTStormVerminAttackAction", name = "special_attack_quick", condition = "ask_target_before_attacking", action_data = ACTIONS.special_attack_quick },
}

local CHAOS_WARRIOR_SMART_OBJECT =
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.chaos_warrior =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked },
		CHAOS_WARRIOR_SMART_OBJECT,
		CHAOS_WARRIOR_COMBAT,
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}