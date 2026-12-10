local ACTIONS = BreedActions.chaos_vortex_sorcerer

BreedBehaviors.chaos_vortex_sorcerer =
{
	"BTSelector", name = "chaos_vortex_sorcerer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "climb_teleport", condition = "at_climb_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "jump_teleport", condition = "at_jump_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "door_teleport", condition = "at_door_smartobject" },
		},
		{ "BTQuickTeleportAction", name = "quick_teleport", condition = "quick_teleport", action_data = ACTIONS.quick_teleport },
		{ "BTChaosSorcererSummoningAction", name = "spawn_vortex", condition = "ready_to_summon", action_data = ACTIONS.spawn_vortex },
		{ "BTChaosSorcererSkulkApproachAction", name = "skulk_approach", condition = "can_see_player", action_data = ACTIONS.skulk_approach },
		{ "BTIdleAction", name = "idle" },
}