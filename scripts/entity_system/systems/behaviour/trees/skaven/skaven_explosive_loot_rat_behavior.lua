local ACTIONS = BreedActions.skaven_explosive_loot_rat

local EXPLOSIVE_LOOT_RAT_BEHAVIOR =
		{ "BTUtilityNode", name = "in_combat", condition = "can_see_player", action_data = ACTIONS.utility_action,
			{ "BTClanRatFollowAction", name = "follow", action_data = ACTIONS.follow },
			{ "BTZombieExplodeAction", name = "explosion_attack", action_data = ACTIONS.explosion_attack },
		}


BreedBehaviors.explosive_loot_rat =
{
	"BTSelector", name = "horde",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling" },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},

		EXPLOSIVE_LOOT_RAT_BEHAVIOR,
		{ "BTIdleAction", name = "idle", condition = "no_target", action_data = ACTIONS.idle },
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}