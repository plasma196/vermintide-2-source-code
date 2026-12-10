local ACTIONS = BreedActions.chaos_vortex

BreedBehaviors.chaos_vortex =
{
	"BTSelector", name = "chaos_vortex",
		{ "BTVortexSpawnAction", name = "spawn", condition = "spawn" },
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTVortexFlyAction", name = "fly", condition = "vortex_at_climb_or_jump" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS.smash_door },
		},
		{ "BTVortexWanderAction", name = "wander" },
}