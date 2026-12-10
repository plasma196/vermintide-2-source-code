local ACTIONS = BreedActions.chaos_troll_chief

BreedBehaviors.troll_chief =
{
	"BTSelector", name = "chaos_troll_chief",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "ratogre_at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject", action_data = ACTIONS.climb },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTSequence", name = "downed_sequence", condition = "troll_downed",
			{ "BTSpawnAllies", name = "spawn_allies", action_data = ACTIONS.spawn_allies_defensive, enter_hook = "troll_chief_on_downed" },
			{ "BTTrollDownedAction", name = "downed", action_data = ACTIONS.downed, },
			{ "BTSpawnAllies", name = "spawn_allies", action_data = ACTIONS.spawn_allies_rage, condition = "troll_chief_phase_success", enter_hook = "troll_chief_on_downed" },
		},
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTTargetRageAction", name = "target_rage", condition = "target_changed", action_data = ACTIONS.target_rage, enter_hook = "rage_on_enter"},
			
			
			
			
			
			{ "BTUtilityNode", name = "in_combat", enter_hook = "upright_on_enter", condition = "ratogre_target_reachable",
				{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
				{ "BTMeleeOverlapAttackAction", name = "melee_shove", action_data = ACTIONS.melee_shove },
				{ "BTMeleeOverlapAttackAction", name = "melee_sweep", action_data = ACTIONS.melee_sweep },
				{ "BTVomitAction", name = "vomit", action_data = ACTIONS.vomit },
				{ "BTMeleeOverlapAttackAction", name = "attack_cleave", action_data = ACTIONS.attack_cleave },
			},
			{ "BTTargetUnreachableAction", name = "target_unreachable", action_data = ACTIONS.target_unreachable },
		},
		{ "BTMoveToGoalAction", name = "move_to_goal", condition = "has_goal_destination", action_data = ACTIONS.follow },
		{ "BTIdleAction", name = "idle", enter_hook = "crouch_or_upright_on_enter" },
}