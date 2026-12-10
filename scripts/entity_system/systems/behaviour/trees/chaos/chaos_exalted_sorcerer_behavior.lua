local ACTIONS = BreedActions.chaos_exalted_sorcerer

BreedBehaviors.chaos_exalted_sorcerer =
{
	"BTSelector", name = "chaos_exalted_sorcerer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },

		{ "BTSelector", name = "intro_sequence", condition = "lord_intro", action_data = ACTIONS.intro_sequence, enter_hook = "on_chaos_exalted_sorcerer_intro_enter", leave_hook = "on_lord_intro_leave",
			{ "BTQuickTeleportAction", name = "defensive_teleport", condition = "quick_teleport", action_data = ACTIONS.defensive_teleport },
			{ "BTDefensiveIdleAction", name = "intro_idle", action_data = ACTIONS.intro_idle},
		},

		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger, enter_hook = "block_stagger_start" },
		
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "climb_teleport", condition = "at_climb_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "jump_teleport", condition = "at_jump_smartobject" },
			{ "BTChaosSorcererTeleportAction", name = "door_teleport", condition = "at_door_smartobject" },
		},

		
		{ "BTSequence", name = "setup_mode", condition = "sorcerer_in_setup_mode", enter_hook = "teleport_to_center",
			
			{ "BTQuickTeleportAction", name = "defensive_teleport", action_data = ACTIONS.defensive_teleport, },
			{ "BTChaosSorcererSummoningAction", name = "spawn_flower_wave", action_data = ACTIONS.spawn_flower_wave, leave_hook = "sorcerer_setup_done" },
			
		},
		
		{ "BTSelector", name = "defensive_mode", condition = "sorcerer_in_defensive_mode",
			{ "BTSequence", name = "defensive_mode_starts", condition = "defensive_mode_starts", enter_hook = "sorcerer_begin_defensive_mode",
				{ "BTQuickTeleportAction", name = "defensive_teleport", action_data = ACTIONS.defensive_teleport },
				{ "BTSpawnAllies", name = "spawn_wave", action_data = ACTIONS.spawn_allies, leave_hook = "sorcerer_next_phase" },
			},

			{ "BTSelector", name = "smartobject", condition = "sorcerer_defensive_combat",
				{ "BTQuickTeleportAction", name = "defensive_escape_teleport", condition = "escape_teleport", action_data = ACTIONS.defensive_escape_teleport, enter_hook = "sorcerer_evade", leave_hook = "sorcerer_evade" },
				
				{ "BTUtilityNode", name = "sorcerer_defensive_combat", condition = "sorcerer_defensive_combat",
					{ "BTCastMissileAction", name = "defensive_seeking_bomb", action_data = ACTIONS.defensive_seeking_bomb, enter_hook = "sorcerer_defensive_seeking_bomb"},
					{ "BTCastMissileAction", name = "defensive_magic_missile", action_data = ACTIONS.defensive_magic_missile },
					{ "BTDefensiveIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle },
					
				},
			},

			
			{ "BTSequence", name = "defensive_mode_ends", condition = "defensive_mode_ends", enter_hook = "teleport_to_center",
				{ "BTSpawnAllies", name = "spawn_allies_horde", action_data = ACTIONS.spawn_allies_horde, enter_hook = "sorcerer_spawn_horde" },
				{ "BTQuickTeleportAction", name = "defensive_teleport", action_data = ACTIONS.defensive_teleport, },
				{ "BTRandom", name = "mega_attack", action_data = ACTIONS.mega_attack,
					{ "BTChaosSorcererSummoningAction", name = "spawn_flower_wave", weight = 1, action_data = ACTIONS.spawn_flower_wave },
					{ "BTChaosSorcererSummoningAction", name = "spawn_boss_vortex", weight = 1, action_data = ACTIONS.spawn_boss_vortex },
				},
				{ "BTDefensiveIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle, leave_hook = "sorcerer_next_phase" },
			},
		},
		{ "BTQuickTeleportAction", name = "quick_teleport", condition = "quick_teleport", action_data = ACTIONS.quick_teleport },

		{ "BTSelector", name = "has_target", condition = "can_see_player",
			{ "BTSelector", name = "ready_to_summon", condition = "ready_to_summon",  enter_hook = "summoning_starts", leave_hook = "summoning_ends",
						
						
						
				{ "BTChaosSorcererSummoningAction", name = "spawn_multiple_wave", condition = "ready_to_summon_plague_wave", action_data = ACTIONS.spawn_multiple_wave },
				{ "BTCastMissileAction", name = "cast_missile", condition = "ready_to_cast_missile", action_data = ACTIONS.cast_missile },
				{ "BTCastMissileAction", name = "cast_seeking_bomb_missile", condition = "ready_to_cast_seeking_bomb_missile", action_data = ACTIONS.cast_seeking_bomb_missile },
			},
			{ "BTUtilityNode", name = "in_combat",
				
				
				{ "BTChaosExaltedSorcererSkulkAction", name = "plague_wave_skulking", action_data = ACTIONS.plague_wave_skulking },
				{ "BTChaosExaltedSorcererSkulkAction", name = "magic_missile_skulking", action_data = ACTIONS.magic_missile_skulking },
				
				
			},
		},
		{ "BTIdleAction", name = "idle" },
}