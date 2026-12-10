local ACTIONS = BreedActions.chaos_corruptor_sorcerer

BreedBehaviors.chaos_corruptor_sorcerer =
{
	"BTSelector", name = "chaos_corruptor_sorcerer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", enter_hook = "corruptor_enter"},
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
		{ "BTCorruptorGrabAction", condition = "ready_to_summon", name = "attack", action_data = ACTIONS.grab_attack },

		{ "BTSelector", name = "in_combat", condition = "can_see_player",
			{ "BTChaosSorcererPlagueSkulkAction", name = "skulk_approach", action_data = ACTIONS.skulk_approach },
		},
		{ "BTIdleAction", name = "idle" },
}