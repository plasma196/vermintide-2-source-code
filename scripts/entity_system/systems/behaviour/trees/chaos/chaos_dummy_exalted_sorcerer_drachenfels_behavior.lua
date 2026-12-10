local ACTIONS = BreedActions.chaos_dummy_exalted_sorcerer_drachenfels

BreedBehaviors.dummy_exalted_sorcerer_drachenfels =
{
	"BTSelector", name = "chaos_dummy_exalted_sorcerer_drachenfels",
		{ "BTTentacleSpawnAction", name = "spawn", action_data = ACTIONS.spawn, condition = "spawn" },
		{ "BTUtilityNode", name = "cast_seeking_bomb", condition = "dummy_not_escaped",
			{ "BTCastMissileAction", name = "defensive_seeking_bomb", action_data = ACTIONS.defensive_seeking_bomb},
		},
		{ "BTDummyIdleAction", name = "idle", action_data = ACTIONS.idle, enter_hook = "sorcerer_dummy_idle"},
}