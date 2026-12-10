local ACTIONS = BreedActions.beastmen_standard_bearer

local STANDARD_BEARER_COMBAT = 
{ "BTUtilityNode", name = "in_combat", condition = "confirmed_player_sighting_standard_bearer",
	{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
	{ "BTRandom", name = "running_attack", action_data = ACTIONS.running_attack,
		{ "BTStormVerminAttackAction", name = "running_special_attack_sweep", weight=1, action_data = ACTIONS.special_attack_sweep },
	},
	{ "BTRandom", name = "special_attack", action_data = ACTIONS.special_attack, 
		{ "BTStormVerminAttackAction", name = "special_attack_cleave", weight=1, action_data = ACTIONS.special_attack_cleave },
		{ "BTStormVerminAttackAction", name = "special_attack_sweep", weight=1, action_data = ACTIONS.special_attack_sweep },
	},
	{ "BTStormVerminPushAction", name = "push_attack", action_data = ACTIONS.push_attack },
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS.combat_shout },
}

local STANDARD_BEARER_SMART_OBJECT = 
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

local STANDARD_BEARER_MOVE_AND_PLANT_STANDARD =
{ "BTSelector", name = "move_and_place_standard", condition = "beastmen_standard_bearer_move_and_place_standard",
	{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow, enter_hook = "add_invincibility"},
	{ "BTPlaceStandardAction", name = "place_standard_stagger_immune", action_data = ACTIONS.place_standard_stagger_immune, leave_hook = "beastmen_standard_bearer_leave_move_and_plant_standard"},
}

BreedBehaviors.standard_bearer =
{
	"BTSelector", name = "standard_bearer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTInGravityWellAction", name = "in_gravity_well", condition = "in_gravity_well" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTSwitchWeaponsAction", name = "switch_weapons", condition = "switching_weapons", action_data = ACTIONS.switch_weapons},
		
		STANDARD_BEARER_SMART_OBJECT,
		STANDARD_BEARER_MOVE_AND_PLANT_STANDARD,

		{ "BTPickupStandardAction", name = "pick_up_standard", condition = "beastmen_standard_bearer_pickup_standard", action_data = ACTIONS.pick_up_standard },
		
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS.blocked},
		
		{ "BTUtilityNode", name = "enemy_spotted", condition = "beastmen_standard_bearer_place_standard",
			{ "BTClanRatFollowAction", name = "place_standard_follow", action_data = ACTIONS.place_standard_follow },
			{ "BTPlaceStandardAction", name = "place_standard", action_data = ACTIONS.place_standard },
		},
	
		{ "BTDefendStandardAction", name = "defend_standard", condition = "standard_bearer_should_be_defensive"},
		
		STANDARD_BEARER_COMBAT,

		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTAlertedAction", name = "alerted", condition = "player_spotted", action_data = ACTIONS.alerted },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}


