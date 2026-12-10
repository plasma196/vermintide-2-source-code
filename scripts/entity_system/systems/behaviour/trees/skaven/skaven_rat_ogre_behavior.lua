local ACTIONS = BreedActions.skaven_rat_ogre

BreedBehaviors.ogre =
{
	"BTSelector", name = "rat_ogre",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "ratogre_at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTMeleeOverlapAttackAction", name = "fling_skaven", condition = "fling_skaven", action_data = ACTIONS.fling_skaven, leave_hook = "reset_fling_skaven" },
			{ "BTTargetRageAction", name = "target_rage", condition = "target_changed", action_data = ACTIONS.target_rage },
			
			






 
			
			{ "BTUtilityNode", name = "in_combat", condition = "ratogre_target_reachable",
				{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
				{ "BTMeleeSlamAction", name = "melee_slam", action_data = ACTIONS.melee_slam },
				{ "BTMeleeSlamAction", name = "anti_ladder_melee_slam", action_data = ACTIONS.anti_ladder_melee_slam },
				{ "BTMeleeOverlapAttackAction", name = "melee_shove", action_data = ACTIONS.melee_shove },
				{ "BTMeleeOverlapAttackAction", name = "combo_attack", action_data = ACTIONS.combo_attack },

				{ "BTSequence", name = "jump_slam", action_data = ACTIONS.jump_slam,
					{ "BTPrepareJumpSlamAction", name = "prepare_jump_slam" },
					{ "BTJumpSlamAction", name = "attack_jump", action_data = ACTIONS.jump_slam },
					{ "BTJumpSlamImpactAction", name = "jump_slam_impact", action_data = ACTIONS.jump_slam_impact },
				},
				
			},
			{ "BTTargetUnreachableAction", name = "target_unreachable", action_data = ACTIONS.target_unreachable },
		},
		{ "BTRatOgreWalkAction", name = "walking", condition = "ratogre_walking", action_data = ACTIONS.walking },
		{ "BTIdleAction", name = "idle" },
}