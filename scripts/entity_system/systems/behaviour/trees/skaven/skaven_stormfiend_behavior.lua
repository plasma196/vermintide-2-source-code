local ACTIONS = BreedActions.skaven_stormfiend

BreedBehaviors.stormfiend =
{
	"BTSelector", name = "stormfiend",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "ratogre_at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTTargetRageAction", name = "target_rage", condition = "target_changed_and_distant", action_data = ACTIONS.target_rage, enter_hook = "rage_on_enter"},
			{ "BTMeleeOverlapAttackAction", name = "fling_skaven", condition = "fling_skaven", action_data = ACTIONS.fling_skaven, leave_hook = "reset_fling_skaven" },
			{ "BTUtilityNode", name = "in_combat",
				{ "BTMeleeOverlapAttackAction", name = "charge", action_data = ACTIONS.charge, leave_hook = "reset_stormfiend_charge"},
				{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
				{ "BTMeleeOverlapAttackAction", name = "melee_shove", action_data = ACTIONS.melee_shove },
				{ "BTStormfiendShootAction", name = "shoot", action_data = ACTIONS.shoot },
				{ "BTTargetUnreachableAction", name = "target_unreachable", action_data = ACTIONS.target_unreachable },
			},
		},
		{ "BTIdleAction", name = "idle" },
}