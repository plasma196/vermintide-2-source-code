local ACTIONS = BreedActions.skaven_warpfire_thrower

BreedBehaviors.skaven_warpfire_thrower =
{
	"BTSelector", name = "skaven_warpfire_thrower",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTSequence", name = "enemy_spotted", condition = "can_see_player",
			{ "BTPackMasterSkulkAroundAction", name = "skulk", condition = "path_found", action_data = ACTIONS.skulk },
			{ "BTPackMasterFollowAction", name = "follow", condition = "path_found", action_data = ACTIONS.follow },
			{ "BTWarpfireThrowerShootAction", name = "shoot_warpfire_thrower", action_data = ACTIONS.shoot_warpfire_thrower },
		},
		{ "BTTriggerMoveToAction", condition = "can_trigger_move_to", name = "trigger_move_to" }, 
		{ "BTIdleAction", name = "idle" },
}