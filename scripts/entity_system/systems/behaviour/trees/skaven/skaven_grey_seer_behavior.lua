local ACTIONS = BreedActions.skaven_grey_seer

BreedBehaviors.grey_seer =
{
	"BTSelector", name = "grey_seer",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "intro_sequence", condition = "lord_intro", action_data = ACTIONS.intro_sequence, enter_hook = "on_grey_seer_intro_enter", leave_hook = "on_grey_seer_intro_leave",
			{ "BTDummyIdleAction", name = "intro_idle", action_data = ACTIONS.intro_idle, enter_hook = "to_combat"},
		},

		{ "BTMountUnitAction", name = "mount_unit", condition = "should_mount_unit", action_data = ACTIONS.mount_unit },
		{ "BTIdleAction", name = "waiting_for_pickup_idle", condition = "grey_seer_waiting_for_pickup"},
		{ "BTGreySeerMountedAction", name = "mounted_combat", condition = "is_mounted"},

		{ "BTDummyIdleAction", name = "wounded_idle", condition = "grey_seer_waiting_death", action_data = ACTIONS.wounded_idle},

		{ "BTSequence", name = "grey_seer_death_sequence", condition = "grey_seer_death", action_data = ACTIONS.grey_seer_death_sequence,
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport" },
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport_death, enter_hook = "grey_seer_death_sequence_teleport", leave_hook = "on_grey_seer_death_sequence_leave" },
		},

		{ "BTSequence", name = "grey_seer_call_stormfiend", condition = "grey_seer_call_stormfiend",
			{ "BTQuickTeleportAction", name = "quick_teleport", action_data = ACTIONS.quick_teleport, enter_hook = "grey_seer_call_stormfiend_enter" },
			{ "BTIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle},
		},
		
		{ "BTStaggerAction", name = "stagger", condition = "grey_seer_stagger", action_data = ACTIONS.stagger, enter_hook = "grey_seer_stagger_enter"},

		{ "BTSelector", name = "spell_casting", condition = "ready_to_cast_spell",
			{ "BTQuickTeleportAction", name = "quick_teleport", condition = "grey_seer_teleport_spell", action_data = ACTIONS.quick_teleport },
			{ "BTChaosSorcererSummoningAction", name = "spawn_plague_wave", condition = "grey_seer_vermintide_spell", action_data = ACTIONS.spawn_plague_wave },
			{ "BTCastMissileAction", name = "cast_missile", condition = "grey_seer_warp_lightning_spell", action_data = ACTIONS.cast_missile},
		},
		{ "BTGreySeerGroundCombatAction", name = "ground_combat", condition = "knocked_off_mount", action_data = ACTIONS.ground_combat},
		
		{ "BTIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle},
		{ "BTIdleAction", name = "idle" },
}