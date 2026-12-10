local mutator_base_curse_marked_enemies = require("scripts/settings/mutators/mutator_base_curse_marked_enemies")

local mutator = mutator_base_curse_marked_enemies (
	"curse_khorne_champions_name", 
	"curse_khorne_champions_desc", 
	"deus_curse_khorne_01",
	"curse_khorne_champions_aoe", 
	{ 
		normal = {
			max_marked_enemies = 2,
			mark_chance = 1,
		},
		hard = {
			max_marked_enemies = 3,
			mark_chance = 1,
		},
		harder = {
			max_marked_enemies = 4,
			mark_chance = 1,
		},
		hardest = {
			max_marked_enemies = 5,
			mark_chance = 1,
		},
		cataclysm = {
			max_marked_enemies = 6,
			mark_chance = 1,
		},
	},
	{ 
		skaven_storm_vermin = true,
		skaven_storm_vermin_commander = true,
		skaven_storm_vermin_champion = true,
		skaven_storm_vermin_with_shield = true,
		chaos_warrior = true,
		beastmen_bestigor = true,
		chaos_raider = true
	}
)

mutator.packages = {"resource_packages/mutators/mutator_curse_khorne_champions"}

return mutator