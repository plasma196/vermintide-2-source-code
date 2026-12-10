local mutator_base_curse_marked_enemies = require("scripts/settings/mutators/mutator_base_curse_marked_enemies")

local mutator = mutator_base_curse_marked_enemies (
		"curse_corrupted_flesh_name", 
		"curse_corrupted_flesh_desc", 
		"deus_curse_nurgle_01", 
		"mark_of_nurgle", 
		{ 
			normal = {
				max_marked_enemies = 2,
				mark_chance = 0.3,
			},
			hard = {
				max_marked_enemies = 3,
				mark_chance = 0.3,
			},
			harder = {
				max_marked_enemies = 3,
				mark_chance = 0.3,
			},
			hardest = {
				max_marked_enemies = 3,
				mark_chance = 0.3,
			},
			cataclysm = {
				max_marked_enemies = 3,
				mark_chance = 0.3,
			},
		},
		{ 
			skaven_slave = true,
			skaven_clan_rat = true,
			skaven_clan_rat_with_shield = true,
			skaven_plague_monk = true,
			skaven_storm_vermin = true,
			skaven_storm_vermin_commander = true,
			skaven_storm_vermin_champion = true,
			skaven_storm_vermin_with_shield = true,

			
			chaos_fanatic = true,
			chaos_marauder = true,
			chaos_marauder_with_shield = true,
			chaos_berzerker = true,
			chaos_raider = true,
			chaos_warrior = true,

			
			beastmen_ungor = true,
			beastmen_gor = true,
			beastmen_bestigor = true,
		}
)

mutator.packages = {"resource_packages/mutators/mutator_curse_corrupted_flesh"}

return mutator
