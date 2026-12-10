BreedBehaviors.critter_rat =
{
	"BTSelector", name = "critter_rat",
		{ "BTSpawningAction", name = "spawn", condition="spawn"},
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTCritterRatScurryUnderDoorAction", name = "under_door", condition = "at_smart_object_and_door", action_data = BreedActions.critter_rat.scurry_under_door },
		{ "BTSequence", name = "flee_sequence", condition = "is_fleeing",
			{ "BTCritterRatFleeAction", name = "flee", action_data = BreedActions.critter_rat.flee },
			{ "BTCritterRatDigAction", name = "dig" }
		},
		{ "BTIdleAction", name = "idle", action_data = BreedActions.critter_rat.idle },
}