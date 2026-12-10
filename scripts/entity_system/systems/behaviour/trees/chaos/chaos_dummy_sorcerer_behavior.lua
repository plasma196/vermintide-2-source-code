local ACTIONS = BreedActions.chaos_dummy_sorcerer

BreedBehaviors.dummy_sorcerer =
{
	"BTSelector", name = "chaos_dummy_sorcerer",
		{ "BTTentacleSpawnAction", name = "spawn", condition = "spawn" },
		{ "BTDummyIdleAction", name = "idle", action_data = ACTIONS.idle, enter_hook = "sorcerer_dummy_idle"},
}