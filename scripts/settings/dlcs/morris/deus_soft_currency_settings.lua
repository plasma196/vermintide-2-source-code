local DEFAULT_BOSS_RANGE = {
	[1] = { 
		min = 43,
		max = 104,
	},
	[2] = { 
		min = 37,
		max = 90,
	},
	[3] = { 
		min = 32,
		max = 78,
	},
	[4] = { 
		min = 28,
		max = 68,
	},
}

local DEFAULT_RANGE = {
	[1] = { 
		min = 28,
		max = 59,
	},
	[2] = { 
		min = 24,
		max = 51,
	},
	[3] = { 
		min = 21,
		max = 44,
	},
	[4] = { 
		min = 18,
		max = 38,
	},
}

DeusSoftCurrencySettings = DeusSoftCurrencySettings or {
	loot_amount = {
		["n/a"] = DEFAULT_RANGE, 

		beastmen_minotaur = DEFAULT_BOSS_RANGE,
		chaos_exalted_champion_norsca = DEFAULT_BOSS_RANGE,
		chaos_exalted_champion_warcamp = DEFAULT_BOSS_RANGE,
		chaos_exalted_sorcerer = DEFAULT_BOSS_RANGE,
		chaos_exalted_sorcerer_drachenfels = DEFAULT_BOSS_RANGE,
		chaos_spawn = DEFAULT_BOSS_RANGE,
		chaos_spawn_exalted_champion_warcamp = DEFAULT_BOSS_RANGE,
		chaos_troll = DEFAULT_BOSS_RANGE,
		skaven_grey_seer = DEFAULT_BOSS_RANGE,
		skaven_rat_ogre = DEFAULT_BOSS_RANGE,
		skaven_storm_vermin_champion = DEFAULT_BOSS_RANGE,
		skaven_storm_vermin_warlord = DEFAULT_BOSS_RANGE,
		skaven_stormfiend = DEFAULT_BOSS_RANGE,
		skaven_stormfiend_boss = DEFAULT_BOSS_RANGE,
		skaven_loot_rat = DEFAULT_BOSS_RANGE,
	},
	types = {
		GROUND = 1, 
		MONSTER = 2
	}
}
