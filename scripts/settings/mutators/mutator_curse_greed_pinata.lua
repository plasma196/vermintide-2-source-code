local mutator_base_curse_marked_enemies = require("scripts/settings/mutators/mutator_base_curse_marked_enemies")

local mutator_config = mutator_base_curse_marked_enemies (
	"curse_greed_pinata_name", 
	"curse_greed_pinata_desc", 
	"deus_curse_slaanesh_01", 
	"curse_greed_pinata_spawner", 
	{ 
		normal = {
			max_marked_enemies = 2,
			mark_chance = 1,
		},
		hard = {
			max_marked_enemies = 2,
			mark_chance = 1,
		},
		harder = {
			max_marked_enemies = 2,
			mark_chance = 1,
		},
		hardest = {
			max_marked_enemies = 2,
			mark_chance = 1,
		},
		cataclysm = {
			max_marked_enemies = 2,
			mark_chance = 1,
		},
	},
	{ 
		skaven_storm_vermin = true,
		skaven_storm_vermin_commander = true,
		skaven_storm_vermin_with_shield = true,
		skaven_gutter_runner = true,
		skaven_plague_monk = true,
		skaven_pack_master = true,
		skaven_poison_wind_globadier = true,
		skaven_ratling_gunner = true,
		skaven_warpfire_thrower = true,
		skaven_rat_ogre = true,
		skaven_stormfiend = true,

		
		chaos_berzerker = true,
		chaos_raider = true,
		chaos_warrior = true,
		chaos_troll = true,
		chaos_vortex_sorcerer = true,
		chaos_corruptor_sorcerer = true,
		chaos_spawn = true,

		
		beastmen_gor = true,
		beastmen_bestigor = true,
		beastmen_standard_bearer = true,
		beastmen_minotaur = true,
	}
)

mutator_config.pickup_system_multipliers = {
	healing = 0, 
	deus_soft_currency = 0,
	deus_potions = 0,
	potions = 0,
	grenades = 0,
	ammo = 0,
	level_events = 0,
}

mutator_config.packages = {"resource_packages/mutators/mutator_curse_greed_pinata"}
mutator_config.marked_enemy_killed_dialogue_event = "curse_see_objective"

return mutator_config