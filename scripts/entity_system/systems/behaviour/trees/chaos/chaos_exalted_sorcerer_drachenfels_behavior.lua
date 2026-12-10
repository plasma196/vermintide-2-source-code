local ACTIONS = BreedActions.chaos_exalted_sorcerer_drachenfels

BreedBehaviors.chaos_exalted_sorcerer_drachenfels =
{
	"BTSelector", name = "chaos_exalted_sorcerer_drachenfels",
		
		
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		

		
		
		{ "BTSequence", name = "intro_sequence", condition = "lord_intro", action_data = ACTIONS.intro_sequence, enter_hook = "on_chaos_exalted_sorcerer_drachenfels_intro_enter", leave_hook = "on_drachenfels_sorcerer_intro_leave",
			
			{ "BTDefensiveIdleAction", name = "intro_idle", action_data = ACTIONS.intro_idle, leave_hook = "sorcerer_drachenfels_go_defensive"},
		},
		

		
		
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "climb_teleport", condition = "at_climb_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "jump_teleport", condition = "at_jump_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "door_teleport", condition = "at_door_smartobject" },
		},
		

		
		
		{ "BTSelector", name = "defensive_mode", condition = "sorcerer_in_defensive_mode",
			
			
			{ "BTSelector", name = "defensive_mode_third", condition = "transitioned_one_third_health",
				
				{ "BTSequence", name = "defensive_mode_starts", condition = "defensive_mode_starts", enter_hook = "sorcerer_drachenfels_begin_defensive_mode",
					{ "BTSpawnAllies", name = "spawn_wave_defensive_intense", action_data = ACTIONS.spawn_allies_devensive_intense, leave_hook = "sorcerer_next_phase" },
				},

				
				{ "BTSequence", name = "defensive_mode_ends", condition = "spawned_allies_dead_or_time", enter_hook = "teleport_to_center_drachenfels",
					{ "BTDefensiveIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle },
					{ "BTQuickTeleportAction", name = "teleport_to_float", action_data = ACTIONS.teleport_to_float, leave_hook = "sorcerer_drachenfels_go_offensive_intense"},
				},
				
				
				{ "BTSelector", name = "smartobject", condition = "sorcerer_defensive_combat",
					{ "BTCastMissileAction", name = "defensive_seeking_bomb", action_data = ACTIONS.defensive_seeking_bomb, enter_hook = "sorcerer_defensive_seeking_bomb"},
				},

				{ "BTDefensiveIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle },
			},
			
			
			{ "BTSelector", name = "defensive_mode_second", condition = "transitioned_two_thirds_health",
				
				{ "BTSequence", name = "defensive_mode_starts", condition = "defensive_mode_starts", enter_hook = "sorcerer_drachenfels_begin_defensive_mode",
					{ "BTSpawnAllies", name = "spawn_wave_defensive", action_data = ACTIONS.spawn_allies_defensive, leave_hook = "sorcerer_next_phase" },
				},
				
				
				{ "BTSequence", name = "defensive_mode_ends", condition = "spawned_allies_dead_or_time", enter_hook = "teleport_to_center_drachenfels",
					{ "BTDefensiveIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle, leave_hook = "sorcerer_drachenfels_go_offensive" },
				},

				
				{ "BTSequence", name = "smartobject", condition = "sorcerer_defensive_combat",
					{ "BTCastMissileAction", name = "defensive_seeking_bomb", action_data = ACTIONS.defensive_seeking_bomb, enter_hook = "sorcerer_defensive_seeking_bomb"},
					
				},
			},
			
			
			{ "BTSelector", name = "defensive_mode_first",
				
				{ "BTSequence", name = "defensive_mode_starts", condition = "defensive_mode_starts", enter_hook = "sorcerer_drachenfels_begin_defensive_mode",
					{ "BTSpawnAllies", name = "spawn_wave_defensive", action_data = ACTIONS.spawn_allies_defensive, leave_hook = "sorcerer_next_phase" },
				},
				
				
				{ "BTSequence", name = "defensive_mode_ends", condition = "spawned_allies_dead_or_time", enter_hook = "teleport_to_center_drachenfels",
					{ "BTDefensiveIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle, leave_hook = "sorcerer_drachenfels_go_offensive" },
				},

				
				{ "BTSequence", name = "smartobject", condition = "sorcerer_defensive_combat",
					{ "BTCastMissileAction", name = "defensive_seeking_bomb", action_data = ACTIONS.defensive_seeking_bomb, enter_hook = "sorcerer_defensive_seeking_bomb"},
					
				},
			},
		},
		

		
		
		{ "BTSelector", name = "has_target", condition = "can_see_player",
			
			
			{ "BTSelector", name = "final offense phase", condition = "transitioned_one_third_health",

				{ "BTSequence", name = "death_sequence", condition = "less_than_one_health", enter_hook = "teleport_to_center_drachenfels", leave_hook = "kill_unit",
					{ "BTQuickTeleportAction", name = "teleport_to_death", action_data = ACTIONS.teleport_to_death, enter_hook = "drop_items" },
					{ "BTChampionAttackAction", name = "death_explosion", action_data = ACTIONS.death_explosion, leave_hook = "unclamp_health"},
				},

				{ "BTUtilityNode", name = "combat",
					{ "BTSequence", name = "ring_spawn", condition = "sorcerer_allow_tricke_spawn", action_data = ACTIONS.ring_spawn,
						{ "BTSpawnAllies", name = "spawn_allies_trickle", enter_hook = "trickle_spawn_drachenfels", action_data = ACTIONS.spawn_allies_trickle },
					},
					{ "BTBossFollowAction", name = "follow", action_data = ACTIONS.follow },
					{ "BTMeleeOverlapAttackAction", name = "swing_floating", action_data = ACTIONS.swing_floating },
					{ "BTMeleeOverlapAttackAction", name = "combo_attack", action_data = ACTIONS.combo_attack },
				},
			},
			
			
			{ "BTSelector", name = "first offensive phase",

				{ "BTSequence", name = "back_to_defensive", condition = "can_transition_one_third_health", enter_hook = "sorcerer_drachenfels_re_enter_defensive_mode", leave_hook = "transition_at_one_third",
					{ "BTQuickTeleportAction", name = "defensive_teleport_init_p3", action_data = ACTIONS.defensive_escape_teleport, leave_hook = "sorcerer_drachenfels_re_enter_defensive"},
				},

				{ "BTSequence", name = "back_to_defensive", condition = "can_transition_two_thirds_health", enter_hook = "sorcerer_drachenfels_re_enter_defensive_mode", leave_hook = "transition_at_two_thirds",
					{ "BTQuickTeleportAction", name = "defensive_teleport_init_p2", action_data = ACTIONS.defensive_escape_teleport, leave_hook = "sorcerer_drachenfels_re_enter_defensive"},
				},

				{ "BTSequence", name = "summon_rings", condition = "first_ring_summon", enter_hook = "teleport_to_center_drachenfels",
					{ "BTQuickTeleportAction", name = "defensive_teleport_p1", action_data = ACTIONS.teleport_to_aoe, },
					{ "BTChaosSorcererSummoningAction", name = "spawn_boss_rings_1", action_data = ACTIONS.spawn_boss_rings_1},
					{ "BTDefensiveIdleAction", name = "exhausted_idle", action_data = ACTIONS.exhausted_idle, leave_hook = "ring_summoning_ends" },
				},

				{ "BTSequence", name = "defensive_mode_ends", condition = "ready_to_summon_rings", enter_hook = "teleport_to_center_drachenfels", leave_hook = "ring_summoning_ends",
					{ "BTQuickTeleportAction", name = "defensive_teleport_p1", action_data = ACTIONS.teleport_to_aoe, },
					{ "BTRandom", name = "random_ring_summon",
						{ "BTChaosSorcererSummoningAction", name = "spawn_boss_rings_1", weight=1, action_data = ACTIONS.spawn_boss_rings_1 },
						{ "BTChaosSorcererSummoningAction", name = "spawn_boss_rings_2", weight=5, action_data = ACTIONS.spawn_boss_rings_2 },
						{ "BTChaosSorcererSummoningAction", name = "spawn_boss_rings_3", weight=5, action_data = ACTIONS.spawn_boss_rings_3 },
						{ "BTChaosSorcererSummoningAction", name = "spawn_boss_rings_5", weight=5, action_data = ACTIONS.spawn_boss_rings_5 },
					},
					{ "BTDefensiveIdleAction", name = "exhausted_idle", action_data = ACTIONS.exhausted_idle },
				},

				{ "BTUtilityNode", name = "attack_and_teleport",
					{ "BTChampionAttackAction", name = "retaliation_aoe", action_data = ACTIONS.retaliation_aoe},
					{ "BTStormVerminAttackAction", name = "overhead_downed", condition = "ask_target_before_attacking", action_data = ACTIONS.overhead_downed },
					{ "BTStormVerminAttackAction", name = "cleave_downed", condition = "ask_target_before_attacking", action_data = ACTIONS.cleave_downed },
					{ "BTSequence", name = "spawn_trickle", action_data = ACTIONS.spawn_trickle,
						{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport, enter_hook = "quick_teleport", leave_hook = "teleport_ends" },
						{ "BTSpawnAllies", name = "spawn_wave_offensive", enter_hook = "teleport_spawn_sequence_drachenfels", action_data = ACTIONS.spawn_allies_offensive },
					},
					{ "BTCastMissileAction", name = "defensive_magic_missile", action_data = ACTIONS.defensive_magic_missile },
				},
			}
		},
		

		
		
		{ "BTIdleAction", name = "idle" },
}