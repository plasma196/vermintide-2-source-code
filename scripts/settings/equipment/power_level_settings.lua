MIN_POWER_LEVEL = 0
MAX_POWER_LEVEL = 1000*2

MIN_POWER_LEVEL_CAP = 200
MAX_POWER_LEVEL_CAP = 800*2
		
POWER_LEVEL_DIFF_RATIO = {
	attack = 6.625,
	impact = 4.375,
	cleave = 6.625,
}
BoostCurves = {
	default = {
		[1] = 0,
		[2] = 0.30,
		[3] = 0.6,
		[4] = 0.8,
		[5] = 1,
	},
	linesman_curve = {
		[1] = 0,
		[2] = 0.2,
		[3] = 0.4,
		[4] = 0.7,
		[5] = 1,
	},
	smiter_curve = {
		[1] = 0,
		[2] = 0.25,
		[3] = 0.5,
		[4] = 0.75,
		[5] = 1,
	},
	tank_curve = {
		[1] = 0,
		[2] = 0.25,
		[3] = 0.5,
		[4] = 0.75,
		[5] = 1,
	},
	ninja_curve = {
		[1] = 0,
		[2] = 0.50,
		[3] = 0.70,
		[4] = 0.85,
		[5] = 1,
	},
}

Cleave = {
	min = 0,
	max = 50*2,
}

SweepRangeMod = 1.1
SweepWidthMod = 1.25
SweepHeigthMod = 1.0

ImpactTypeOutput = {
	{ min = 0.0,	max = 100.0*2	},
	{ min = 0.0,	max = 100.0*2},
	{ min = 0.0,	max = 100.0*2	},
	{ min = 0.0,	max = 100.0*2	},
	{ min = 0.0,	max = 100.0*2	},
}

ImpactDurationOutput = {
	{ min = 1.0,	max = 10.0*2	},
	{ min = 1.0,	max = 10.0*2	},
	{ min = 1.0,	max = 10.0*2	},
	{ min = 1.0,	max = 10.0*2	},
	{ min = 1.0,	max = 10.0*2	},
}

DefaultAttackerPowerLevelOffset = 0.25
DefaultStaggerDurationModifier = 1
DefaultStaggerDistanceModifier = 1

DefaultBoostCurveType = "default"
DefaultBoostCurveCoefficient = 1.0

DefaultPowerLevel = 195

MinFallDistanceForBonus = 3
FallingPowerLevelBonusMultiplier = 1.15

DefaultCleaveDistribution = {
	attack = 0.15,
	impact = 0.15,
}

DefaultArmorPowerModifier = {
	attack = { 1.0, 0.5, 2.5, 1.0, 0.75 },
	impact = { 1.0, 0.5, 2.5, 1.0, 0.75 },
}

DefaultCriticalArmorPowerModifier = { 1.0, 1.0, 3.0, 0.5, 1.0 }

DefaultPowerDistribution = {
	attack = 0.5,
	impact = 0.5,
}

DefaultStaggerDuration = 1

DefaultRangeDropoffSettings = {
	dropoff_start = 10,
	dropoff_end = 30,
}

DamageOutput = {
	{ min = 0.0,	max = 100*2 },
	{ min = 0.0,	max = 100*2 },
	{ min = 0.0,	max = 100*2 },
	{ min = 0.0,	max = 100*2 },
	{ min = 0.0,	max = 100*2 },
}

PowerLevelThresholds = {
	{ min = 10,  max = 100 }, 
	{ min = 10,  max = 100 }, 
	{ min = 10,  max = 100 }, 
	{ min = 10,  max = 100 }, 
	{ min = 10,  max = 100 }, 
	{ min = 10,  max = 100 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
	{ min = 10,  max = 300 }, 
}

PowerLevelMaximums = {
	weapon = 300,
	jewellery = 300,
}

PowerLevelFromLevelSettings = {
	starting_power_level = 185,
	power_level_per_level = 10,
}

PowerLevelFromMagicLevel = {
	starting_power_level = 200,
	power_level_per_magic_level = 30, 
	amulet_power_level_per_magic_level = 0,
	max_power_level = 2000
}