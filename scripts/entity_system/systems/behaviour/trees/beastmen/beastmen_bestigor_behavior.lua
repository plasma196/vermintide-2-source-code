local ACTIONS = BreedActions.beastmen_bestigor

local BESTIGOR_COMBAT = 
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting", action_data = ACTIONS.utility_action,
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
	{ "BTCombatStepAction", name = "combat_step", action_data = ACTIONS.combat_step },
	{ "BTChargeAttackAction", name = "charge_attack", action_data = ACTIONS.charge_attack, condition = "ask_target_before_attacking" },

	{ "BTRandom", name = "running_attack", action_data = ACTIONS.running_attack,
		{ "BTStormVerminAttackAction", name = "running_special_attack_sweep", weight=1, action_data = ACTIONS.special_attack_sweep },
	},

	{ "BTStormVerminAttackAction", name = "special_attack_cleave", action_data = ACTIONS.special_attack_cleave, condition = "ask_target_before_attacking" },
	{ "BTStormVerminAttackAction", name = "special_attack_sweep", action_data = ACTIONS.special_attack_sweep, condition = "ask_target_before_attacking" },
	
	{ "BTStormVerminPushAction", name = "push_attack", action_data = ACTIONS.push_attack },
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS.combat_shout },
}

local BESTIGOR_SMART_OBJECT = 
{ "BTSelector", name = "smartobject", condition = "bestigor_at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.bestigor =
{	
	"BTSelector", name = "bestigor",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTInGravityWellAction", name = "in_gravity_well", condition = "in_gravity_well" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked},
		BESTIGOR_SMART_OBJECT,
		BESTIGOR_COMBAT,
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}


