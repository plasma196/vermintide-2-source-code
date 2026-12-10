BreedBehaviors.critter_pig =
{
	"BTSelector", name = "critter_pig",
		{ "BTSpawningAction", name = "spawn", condition="spawn", },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTIdleAction", name = "idle", action_data = BreedActions.critter_pig.idle },
}