local ACTIONS = BreedActions.chaos_exalted_champion

local CHAOS_EXALTED_CHAMPION_WARCAMP_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "can_see_player",
	{ "BTSequence", name = "spawn_sequence", action_data = ACTIONS.spawn_sequence,
		{ "BTChampionAttackAction", name = "special_attack_aoe", action_data = ACTIONS.special_attack_aoe_defensive },
		{ "BTSpawnAllies", name = "spawn_allies", action_data = ACTIONS.spawn_allies },
	},

	{ "BTSequence", name = "angry_charge_sequence", action_data = ACTIONS.angry_charge_sequence,
		{ "BTMeleeOverlapAttackAction", name = "angry_charge", action_data = ACTIONS.angry_charge },
		{ "BTMeleeOverlapAttackAction", name = "angry_charge", action_data = ACTIONS.angry_charge },
		{ "BTMeleeOverlapAttackAction", name = "angry_charge", action_data = ACTIONS.angry_charge },
	},

	{ "BTClanRatFollowAction", name = "follow",  action_data = ACTIONS.follow },
	{ "BTThrowWeaponAction", name = "throw_weapon", action_data = ACTIONS.throw_weapon },
	{ "BTMeleeOverlapAttackAction", name = "charge", action_data = ACTIONS.charge },

	{ "BTChampionAttackAction", name = "special_attack_aoe", action_data = ACTIONS.special_attack_aoe },
	{ "BTStormVerminAttackAction", name = "special_attack_cleave", action_data = ACTIONS.special_attack_cleave, enter_hook = "keep_target", leave_hook = "reset_keep_target"},
	{ "BTStormVerminAttackAction", name = "special_attack_sweep", action_data = ACTIONS.special_attack_sweep },
	{ "BTStormVerminAttackAction", name = "special_attack_launch", action_data = ACTIONS.special_attack_launch },
	{ "BTStormVerminAttackAction", name = "special_attack_kick", action_data = ACTIONS.special_attack_kick },
}

local CHAOS_EXALTED_CHAMPION_WARCAMP_DEFENSIVE =
{ "BTUtilityNode", name = "in_defensive", condition = "should_be_defensive",
	{ "BTChampionAttackAction", name = "special_attack_aoe_defensive", action_data = ACTIONS.special_attack_aoe_defensive },
	{ "BTThrowWeaponAction", name = "throw_weapon", action_data = ACTIONS.throw_weapon },
	{ "BTStormVerminAttackAction", name = "special_attack_launch_defensive", action_data = ACTIONS.special_attack_launch_defensive },
	{ "BTStormVerminAttackAction", name = "special_attack_kick", action_data = ACTIONS.special_attack_kick },
}

local CHAOS_EXALTED_CHAMPION_NORSCA_COMBAT =
{ "BTUtilityNode", name = "in_combat", condition = "can_see_player",
	{ "BTClanRatFollowAction", name = "follow",  action_data = ACTIONS.follow },
	{ "BTMeleeOverlapAttackAction", name = "norsca_charge", action_data = ACTIONS.norsca_charge },
	
	{ "BTStormVerminAttackAction", name = "special_attack_cleave", action_data = ACTIONS.special_attack_cleave },
	{ "BTStormVerminAttackAction", name = "special_attack_sweep", action_data = ACTIONS.special_attack_sweep },
	{ "BTStormVerminAttackAction", name = "special_attack_launch", action_data = ACTIONS.special_attack_launch },
}

local CHAOS_EXALTED_CHAMPION_SMART_OBJECT =
{ "BTSelector", name = "smartobject", condition = "at_smartobject",
	{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
	{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
	{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
	{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
}

BreedBehaviors.chaos_exalted_champion_warcamp =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },

		{ "BTSelector", name = "intro_sequence", condition = "lord_intro", action_data = ACTIONS.intro_sequence, enter_hook = "on_chaos_exalted_champion_intro_enter", leave_hook = "on_lord_intro_leave",
			{ "BTMoveToGoalAction", name = "move_to_goal", action_data = ACTIONS.follow, condition = "has_goal_destination" },
			{ "BTIdleAction", name = "intro_idle", action_data = ACTIONS.intro_idle },
		},
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		
		CHAOS_EXALTED_CHAMPION_SMART_OBJECT,

		{ "BTChampionAttackAction", name = "retaliation_aoe", action_data = ACTIONS.special_attack_retaliation_aoe, condition = "warcamp_retaliation_aoe", leave_hook = "reset_chain_stagger"},
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		
		CHAOS_EXALTED_CHAMPION_WARCAMP_DEFENSIVE,
		CHAOS_EXALTED_CHAMPION_WARCAMP_COMBAT,

		{ "BTIdleAction", name = "defensive_idle", action_data = ACTIONS.defensive_idle },
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}

BreedBehaviors.chaos_exalted_champion_norsca =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTTransformAction", name = "transform", action_data = ACTIONS.transform, condition = "boss_phase_two" },
		
		CHAOS_EXALTED_CHAMPION_SMART_OBJECT,

		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },

		CHAOS_EXALTED_CHAMPION_NORSCA_COMBAT,
		
		{ "BTIdleAction", name = "idle", condition = "no_target" },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}