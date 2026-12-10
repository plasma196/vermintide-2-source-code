local ACTIONS = BreedActions.beastmen_gor

BreedBehaviors.beastmen_dummy =
{
	"BTSelector", name = "beastmen_dummy",
		{ "BTSpawningAction", name = "spawn", condition = "spawn" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTIdleAction", name = "idle", condition = "no_target", action_data = ACTIONS.dummy_idle},
		{ "BTFallbackIdleAction", name = "fallback_idle" },
}





