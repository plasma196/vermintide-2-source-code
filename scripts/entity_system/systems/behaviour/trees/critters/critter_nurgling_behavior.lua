BreedBehaviors.critter_nurgling =
{
	"BTSelector", name = "critter_nurgling",
		{ "BTSpawningAction", name = "spawn", condition = "spawn"},
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTCritterNurglingFleeAction", name = "flee_sequence", condition = "is_fleeing", action_data = BreedActions.critter_nurgling.flee},
		{ "BTSequence", name = "roam_sequence", condition = "nurgling_spawned_by_altar",
			{ "BTCritterNurglingRoamAction", name = "roam", action_data = BreedActions.critter_nurgling.roam },
			{ "BTCritterNurglingWaitAction", name = "wait", action_data = BreedActions.critter_nurgling.wait },
		},
		{ "BTIdleAction", name = "idle" },
}