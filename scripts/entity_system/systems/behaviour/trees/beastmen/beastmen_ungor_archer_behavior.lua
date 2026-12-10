local ACTIONS = BreedActions.beastmen_ungor_archer

local UNGOR_ARCHER_RANGED_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
	{ "BTFindRangedPositionAction", name = "find_ranged_position", action_data = ACTIONS.find_ranged_position },
	{ "BTMoveToRangedPositionAction", name = "move_to_ranged_position", action_data = ACTIONS.move_to_ranged_position },
	{ "BTFireProjectileAction", name = "fire_projectile", weight = 2, action_data = ACTIONS.fire_projectile },
}

local UNGOR_ARCHER_MELEE_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "ungor_archer_enter_melee_combat",
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
	
	{ "BTAttackAction", name = "running_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack },
	{ "BTAttackAction", name = "normal_attack", condition="ask_target_before_attacking", action_data = ACTIONS.normal_attack },
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS.combat_shout },
}


local UNGOR_ARCHER_SMART_OBJECT =
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.ungor_archer =
{
	"BTSelector", name = "ungor_archer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked},
		{ "BTSwitchWeaponsAction", name = "switch_weapons", condition = "switch_to_melee_weapon", action_data = ACTIONS.switch_weapons },
		UNGOR_ARCHER_SMART_OBJECT,
		UNGOR_ARCHER_MELEE_COMBAT,
		UNGOR_ARCHER_RANGED_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}