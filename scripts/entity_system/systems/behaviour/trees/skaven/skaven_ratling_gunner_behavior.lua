local ACTIONS = BreedActions.skaven_ratling_gunner

BreedBehaviors.skaven_ratling_gunner =
{
	"BTSelector", name = "skaven_ratling_gunner",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS.stagger },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTSequence", name = "attack_pattern",
			{ "BTSelector", name = "movement_method",
				{ "BTMoveToPlayersAction", 	name = "move_to_players", 	condition = "ratling_gunner_skulked_for_too_long", action_data = ACTIONS.move_to_players },
				{ "BTSequence", 			name = "skulk_movement",
					{ "BTRatlingGunnerApproachAction", 		name = "lurk", 				action_data = ACTIONS.lurk },
					{ "BTRatlingGunnerApproachAction", 		name = "engage",			action_data = ACTIONS.engage },
				},
			},
			{ "BTRatlingGunnerWindUpAction",		name = "wind_up_ratling_gun", 		action_data = ACTIONS.wind_up_ratling_gun },
			{ "BTRatlingGunnerShootAction", 		name = "shoot_ratling_gun", 		action_data = ACTIONS.shoot_ratling_gun },
			{ "BTRatlingGunnerMoveToShootAction", 	name = "move_to_shoot_position", 	action_data = ACTIONS.move_to_shoot_position },
		},
		{ "BTIdleAction", name = "idle" },
}