local ACTIONS = BreedActions.chaos_dummy_troll

BreedBehaviors.dummy_troll =
{
	"BTSelector", name = "chaos_dummy_troll",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", },
		{ "BTSelector", name = "smartobject", condition = "ratogre_at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb},
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTTrollDownedAction", name = "downed", condition = "troll_downed", action_data = ACTIONS.downed },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow, enter_hook = "crouch_or_upright_on_enter" },
		{ "BTIdleAction", name = "idle", enter_hook = "crouch_or_upright_on_enter" },
}