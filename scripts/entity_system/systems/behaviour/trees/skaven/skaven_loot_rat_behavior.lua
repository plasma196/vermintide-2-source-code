local ACTIONS = BreedActions.skaven_loot_rat


BreedBehaviors.loot_rat =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "loot_rat_stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},

		{ "BTLootRatDodgeAction", name = "dodge", condition = "loot_rat_dodge", action_data = ACTIONS.dodge },
		{ "BTLootRatFleeAction", name = "flee", condition = "loot_rat_flee", action_data = ACTIONS.flee },
		{ "BTLootRatAlertedAction", name = "alerted", condition = "can_see_player" },
		{ "BTIdleAction", name = "idle", action_data = ACTIONS.idle },
}