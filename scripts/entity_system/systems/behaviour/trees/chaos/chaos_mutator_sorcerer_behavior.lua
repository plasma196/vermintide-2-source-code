local ACTIONS = BreedActions.chaos_mutator_sorcerer

BreedBehaviors.chaos_mutator_sorcerer =
{
	"BTSelector", name = "chaos_mutator_sorcerer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", enter_hook = "sorcerer_dummy_idle"},
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTQuickTeleportAction", name = "quick_teleport", condition = "quick_teleport", action_data = ACTIONS.quick_teleport, leave_hook = "destroy_unit_leave_hook" },

		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTVortexFlyAction", name = "fly", condition = "vortex_at_climb_or_jump" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTSequence", name = "in_combat", condition = "can_see_player",
			{ "BTMutatorSorcererFollowAction", name = "follow", action_data = ACTIONS.follow },
			{ "BTCorruptorGrabAction", name = "attack", action_data = ACTIONS.grab_attack, enter_hook = "remove_invincibility", leave_hook = "mutator_sorcerer_activate_teleport" },
		},
		{ "BTIdleAction", name = "idle", action_data = ACTIONS.idle },
}