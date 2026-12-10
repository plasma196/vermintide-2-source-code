local ACTIONS = BreedActions.skaven_dummy_clan_rat

BreedBehaviors.dummy_clan_rat =
{
	"BTSelector", name = "skaven_dummy_clan_rat",
		{ "BTSpawningAction", name = "spawn", condition="spawn", },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition="is_falling", },
		{ "BTStaggerAction", name = "stagger", condition="stagger", action_data = ACTIONS.stagger},
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle" },
}