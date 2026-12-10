BreedBehaviors.chaos_plague_wave_spawner =
{
	"BTSelector", name = "chaos_plague_wave_spawner",
		{ "BTTentacleSpawnAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "in_combat", condition = "can_see_player",
			{ "BTChaosSorcererSummoningAction", name = "spawn_plague_wave", condition="ready_to_summon", action_data = BreedActions.chaos_plague_wave_spawner.plague_wave_spawn },

			{ "BTSequence", name = "attack_pattern",
				{ "BTChaosPlagueWaveSpawnerSummoningAction", name = "spawning_pattern", action_data = BreedActions.chaos_plague_wave_spawner.spawning_pattern },
			},
		},
}