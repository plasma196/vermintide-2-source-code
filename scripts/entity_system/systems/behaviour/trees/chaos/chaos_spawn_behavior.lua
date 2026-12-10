









 

local ACTIONS = BreedActions.chaos_spawn

BreedBehaviors.chaos_spawn =
{
	"BTSelector", name = "chaos_spawn",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "ratogre_at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "victim_grabbed", condition = "victim_grabbed",
			{ "BTUtilityNode", name = "in_grabbed_combat", condition = "chaos_spawn_grabbed_combat",
				{ "BTMeleeOverlapAttackAction", name = "attack_grabbed_smash", action_data = ACTIONS.attack_grabbed_smash, enter_hook = "attack_grabbed_smash", leave_hook = "leave_attack_grabbed" },
				{ "BTChewAttackAction", name = "attack_grabbed_chew", action_data = ACTIONS.attack_grabbed_chew, leave_hook = "leave_attack_grabbed" },
				
			},
			{ "BTVictimGrabbedThrowAwayAction", name = "attack_grabbed_throw", condition = "chaos_spawn_grabbed_throw" },
			
		},
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTTargetRageAction", name = "target_rage", condition = "target_changed", action_data = ACTIONS.target_rage },
			{ "BTUtilityNode", name = "in_combat", condition = "ratogre_target_reachable",
				{ "BTErraticFollowAction", name = "erratic_follow", action_data = ACTIONS.erratic_follow },
				{ "BTMeleeOverlapAttackAction", name = "combo_attack", action_data = ACTIONS.combo_attack },
				{ "BTMeleeOverlapAttackAction", name = "melee_shove", action_data = ACTIONS.melee_shove },
				{ "BTMeleeSlamAction", name = "melee_slam", action_data = ACTIONS.melee_slam },
				{ "BTMeleeOverlapAttackAction", name = "tentacle_grab", action_data = ACTIONS.tentacle_grab, leave_hook = "check_if_victim_was_grabbed" },
			},
			{ "BTTargetUnreachableAction", name = "target_unreachable", action_data = ACTIONS.target_unreachable },
		},
		{ "BTIdleAction", name = "idle" },
}