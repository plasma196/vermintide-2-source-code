local ACTIONS = BreedActions.skaven_stormfiend_boss

BreedBehaviors.stormfiend_boss =
{
	"BTSelector", name = "stormfiend_boss",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "stormfiend_boss_intro_jump_down",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb, leave_hook = "stormfiend_boss_jump_down_leave" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
		},

		{ "BTMountUnitAction", name = "mount_unit", condition = "should_mount_unit", action_data = ACTIONS.mount_unit, leave_hook = "stormfiend_boss_mount_leave" },
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.pick_up_grey_seer },
		
		{ "BTStormfiendDualShootAction", name = "dual_shoot_intro", condition = "stormfiend_boss_rage", action_data = ACTIONS.dual_shoot_intro, enter_hook = "rage_on_enter", leave_hook = "stormfiend_boss_rage_leave" },

		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger},

		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTMeleeOverlapAttackAction", name = "fling_skaven", condition = "fling_skaven", action_data = ACTIONS.fling_skaven, leave_hook = "reset_fling_skaven" },
			{ "BTUtilityNode", name = "in_combat",
				{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
				{ "BTMeleeOverlapAttackAction", name = "melee_shove", action_data = ACTIONS.melee_shove },
				{ "BTStormfiendShootAction", name = "shoot", action_data = ACTIONS.shoot },
				{ "BTMeleeOverlapAttackAction", name = "charge", action_data = ACTIONS.charge, enter_hook = "stormfiend_boss_charge_enter" },
				{ "BTChampionAttackAction", name = "special_attack_aoe", action_data = ACTIONS.special_attack_aoe },
				

				{ "BTTargetUnreachableAction", name = "target_unreachable", action_data = ACTIONS.target_unreachable },
			},
		},
		{ "BTIdleAction", name = "idle" },
}