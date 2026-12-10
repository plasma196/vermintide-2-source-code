local ACTIONS = BreedActions.chaos_tether_sorcerer

BreedBehaviors.chaos_tether_sorcerer =
{
	"BTSelector", name = "chaos_tether_sorcerer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", enter_hook = "corruptor_enter", action_data = ACTIONS.spawn },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "climb_teleport", condition = "at_climb_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "jump_teleport", condition = "at_jump_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "door_teleport", condition = "at_door_smartobject" },
		},
		
		

		{ "BTSelector", name = "in_combat",
			{ "BTChaosSorcererTetherSkulkAction", name = "skulk_tether", action_data = ACTIONS.skulk_tether },
		},
		{ "BTIdleAction", name = "idle" },
}