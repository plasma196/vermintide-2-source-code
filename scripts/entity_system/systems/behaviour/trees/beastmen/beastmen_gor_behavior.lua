local ACTIONS = BreedActions.beastmen_gor

local GOR_COMBAT = 
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting",
	{ "BTCombatStepAction", name = "combat_step", action_data = ACTIONS.combat_step },
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
	{ "BTAttackAction", name = "headbutt_attack", condition="ask_target_before_attacking", action_data = ACTIONS.headbutt_attack },
	{ "BTAttackAction", name = "running_attack", condition = "ask_target_before_attacking", action_data = ACTIONS.running_attack },
	{ "BTAttackAction", name = "normal_attack", condition="ask_target_before_attacking", action_data = ACTIONS.normal_attack },
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS.combat_shout },
}

local GOR_SMART_OBJECT = 
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.gor =
{	
	"BTSelector", name = "gor",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTInGravityWellAction", name = "in_gravity_well", condition = "in_gravity_well" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked},
		GOR_SMART_OBJECT,
		{ "BTHesitateAction", name = "hesitate", condition = "is_alerted", action_data = ACTIONS.alerted },
		GOR_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target", action_data = ACTIONS.idle},
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}


