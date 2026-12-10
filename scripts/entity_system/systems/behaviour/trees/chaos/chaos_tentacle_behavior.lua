BreedBehaviors.chaos_tentacle =
{
	"BTSelector", name = "chaos_tentacle",
		{ "BTTentacleSpawnAction", name = "spawn", condition = "spawn" },
		{ "BTTentacleAttackAction", name = "attack", condition = "tentacle_found_target", action_data = BreedActions.chaos_tentacle.attack },
		{ "BTTentacleIdleAction", name = "idle", action_data = BreedActions.chaos_tentacle.idle },
}