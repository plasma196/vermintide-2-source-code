local ACTIONS = BreedActions.skaven_pack_master

BreedBehaviors.pack_master =
{
	"BTSelector", name = "pack_master",
		{ "BTSpawningAction", name = "spawn", condition = "spawn"},
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger",  action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTPackMasterGetHookAction", name = "get_new_hook", condition = "pack_master_needs_hook" },
		{ "BTSequence", name = "enemy_spotted", condition = "can_see_player",
			{ "BTPackMasterSkulkAroundAction", name = "skulking", condition = "path_found", action_data = ACTIONS.skulk },
			{ "BTPackMasterFollowAction", name = "follow", condition = "path_found", action_data = ACTIONS.follow },
			{ "BTPackMasterAttackAction", name = "attack", action_data = ACTIONS.grab_attack },
			{ "BTPackMasterInitialPullAction", name = "pull", action_data = ACTIONS.initial_pull },
			{ "BTPackMasterDragAction", name = "drag", action_data = ACTIONS.drag },
			{ "BTPackMasterHoistAction", name = "hoist", action_data = ACTIONS.hoist },
		},
		{ "BTPackMasterEscortRatOgreAction", name = "escorting_ogre", condition = "escorting_rat_ogre" },
		
		{ "BTTriggerMoveToAction", condition = "can_trigger_move_to", name = "trigger_move_to" },
		{ "BTIdleAction", name = "idle" },
}