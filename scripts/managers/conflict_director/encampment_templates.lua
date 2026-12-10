
EncampmentTemplates = {
	[1] = {
		name = "mix_36_skaven",
		unit_compositions = {
			{
				light = "skaven_clan_rat",
				heavy = "skaven_storm_vermin",
				special = "skaven_clan_rat_with_shield"
			},
			{
				light = "skaven_slave",
				heavy = "skaven_storm_vermin",
				special = "skaven_gutter_runner"
			},
		},
		{ category = "light", 	size = {8,2}, x = 0, y = 2, dir = {0,1} },
		{ category = "light", 	size = {2,3}, x = 6, y = 2, dir = {0.3,1} },
		{ category = "light", 	size = {2,3}, x = -6, y = 2, dir = {-0.3,1} },
		{ category = "heavy", 	size = {4,1}, x = 0, y = -1},
		{ category = "special", size = {2,1}, x = -4, y = -1},
		{ category = "special", size = {2,1}, x = 4, y = -1},
	},
	[2] = {
		name = "square_81_skaven",
		unit_compositions = {
			{
				light = "skaven_clan_rat",
			},
			{
				light = "skaven_slave",
			},
		},
		{ category = "light", 	size = {9,9}, x = 0, y = 0, dir = {0,1} },
	},
	[3] = {
		name = "mix_2x8_2x8_2x8",
		unit_compositions = {
			{
				light = "skaven_clan_rat",
				heavy = "skaven_storm_vermin",
			},
		},
		{ category = "light", 	size = {2,8}, x = 4, y = 0, dir = {0,1} },
		{ category = "heavy", 	size = {2,8}, x = 0, y = 0, dir = {0,1} },
		{ category = "light", 	size = {2,8}, x = -4, y = 0, dir = {0,1} },
	},
	[4] = {
		name = "mix_4x3_8x2_4x3",
		unit_compositions = {
			{
				light = "skaven_slave",
				heavy = "skaven_storm_vermin",
			},
		},
		{ category = "light", 	size = {4,3}, x = 6, y = 0, dir = {0,1} },
		{ category = "heavy", 	size = {8,2}, x = 0, y = 0, dir = {0,1} },
		{ category = "light", 	size = {4,3}, x = -6, y = 0, dir = {0,1} },
	},
	[5] = {
		name = "mix_4x1",
		unit_compositions = {
			{
				light = "skaven_clan_rat",
				heavy = "skaven_storm_vermin",
			},
		},
		{ category = "light", 	size = {4,1}, x = 0, y = 0, dir = {0,1} },
	},
	[6] = {
		name = "boss_4x1",
		unit_compositions = {
			{
				boss = "skaven_rat_ogre",
			},
		},
		{ category = "boss", 	size = {4,1}, x = 0, y = 0, dir = {0,1} },
	},
	[7] = {
		name = "chaos_mix_2x8_2x8_2x8",
		unit_compositions = {
			{
				light = "chaos_fanatic",
				medium = "chaos_marauder",
				heavy = "chaos_warrior",
			},
		},
		{ category = "light", 	size = {4,3}, x = 6, y = 0, dir = {0,1} },
		{ category = "heavy", 	size = {3,1}, x = 0, y = -3, dir = {0,1} },
		{ category = "medium", 	size = {6,2}, x = 0, y = 0, dir = {0,1} },
		{ category = "light", 	size = {4,3}, x = -6, y = 0, dir = {0,1} },
	},
	[8] = {
		name = "chaos_fanatic_6x1",
		unit_compositions = {
			{
				light = "chaos_fanatic",
			},
			{
				light = "skaven_clan_rat",
			},			
		},
		{ category = "light", 	size = {6,1}, x = 0, y = 0, dir = {0,1} },
	},













}
