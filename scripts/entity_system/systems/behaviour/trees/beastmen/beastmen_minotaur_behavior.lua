local ACTIONS = BreedActions.beastmen_minotaur

BreedBehaviors.minotaur =
{
	"BTSelector", name = "minotaur",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "ratogre_at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			
			

			{ "BTUtilityNode", name = "in_combat", condition = "ratogre_target_reachable",
				{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
				
				{ "BTMeleeOverlapAttackAction", name = "headbutt_attack", action_data = ACTIONS.headbutt_attack },
				{ "BTMeleeOverlapAttackAction", name = "melee_shove", action_data = ACTIONS.melee_shove },
				{ "BTMeleeOverlapAttackAction", name = "combo_attack", action_data = ACTIONS.combo_attack },
				{ "BTChargeAttackAction", name = "charge_attack", action_data = ACTIONS.charge_attack},
			},
			{ "BTTargetUnreachableAction", name = "target_unreachable", action_data = ACTIONS.target_unreachable },
		},
		{ "BTIdleAction", name = "idle" },
}