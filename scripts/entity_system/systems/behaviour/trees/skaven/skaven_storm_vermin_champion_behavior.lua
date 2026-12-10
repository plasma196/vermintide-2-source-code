local ACTIONS = BreedActions.skaven_storm_vermin_champion

BreedBehaviors.storm_vermin_champion =
{
	"BTSelector", name = "storm_vermin_champion",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTIdleAction", name = "defensive_idle", condition = "should_defensive_idle", action_data = ACTIONS.defensive_idle },
		
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTUtilityNode", name = "combat",
				{ "BTTargetRageAction", name = "turn_to_face_target", condition = "target_changed", action_data = ACTIONS.turn_to_face_target },
				
				
				
				
				{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
				{ "BTChampionAttackAction", name = "special_running_attack", action_data = ACTIONS.special_running_attack },
				{ "BTChampionAttackAction", name = "special_lunge_attack", action_data = ACTIONS.special_lunge_attack },
				
				{ "BTRandom", name = "special_attack_champion", action_data = ACTIONS.special_attack_champion,
					{ "BTChampionAttackAction", name = "special_attack_cleave", weight=1, action_data = ACTIONS.special_attack_cleave },
					{ "BTChampionAttackAction", name = "special_attack_sweep_left", weight=0.5, action_data = ACTIONS.special_attack_sweep_left },
					{ "BTChampionAttackAction", name = "special_attack_sweep_right", weight=0.5, action_data = ACTIONS.special_attack_sweep_right },
				},
				{ "BTChampionAttackAction", name = "special_attack_spin", action_data = ACTIONS.special_attack_spin},
				{ "BTChampionAttackAction", name = "defensive_mode_spin", action_data = ACTIONS.defensive_mode_spin},
				{ "BTChampionAttackAction", name = "special_attack_shatter", action_data = ACTIONS.special_attack_shatter},
				{ "BTChampionAttackAction", name = "defensive_attack_shatter", action_data = ACTIONS.defensive_attack_shatter},
			},
		},
		{ "BTIdleAction", name = "idle" },
}