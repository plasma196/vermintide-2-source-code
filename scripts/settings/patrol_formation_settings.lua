require "scripts/settings/difficulty_settings"











local EMPTY = ""
PatrolFormationSettings = PatrolFormationSettings or {}

PatrolFormationSettings.default_settings = {
	sounds = { 	
		FORMATE = nil, 			
		FORMING = nil, 			
		FORMATED = nil, 		
		PLAYER_SPOTTED = nil,	
		CHARGE = nil,			
		CHARGE_EXTRA = nil,	 	
		FOLEY = nil,			
		FOLEY_EXTRA = nil, 		
		VOICE = nil,			
	},
	extra_breed_name = nil, 	
	offsets = {
		ANCHOR_OFFSET = { x = 1.4, y = 0.6 }, 
	},
	speeds = {
		WALK_SPEED = 2.12, 				
		MEDIUM_WALK_SPEED = 2.35,
		FAST_WALK_SPEED = 2.6, 	
		SPLINE_SPEED = 2.22,
		SLOW_SPLINE_SPEED = 0.1,
	}
}

PatrolFormationSettings.default_marauder_settings = {
	sounds = { 	
		FORMATE = "chaos_marauder_patrol_formate", 
		FORMING = "chaos_marauder_patrol_forming",
		FORMATED = "chaos_marauder_patrol_formated",
		PLAYER_SPOTTED = "chaos_marauder_patrol_player_spotted",
		CHARGE = "chaos_marauder_patrol_charge",
		FOLEY = "chaos_marauder_patrol_foley",
		VOICE = "chaos_marauder_patrol_voice",
	},	
	offsets = PatrolFormationSettings.default_settings.offsets,
	speeds = {
		WALK_SPEED = 2.12, 				
		MEDIUM_WALK_SPEED = 2.35,
		FAST_WALK_SPEED = 2.6, 	
		SPLINE_SPEED = 2.22,
		SLOW_SPLINE_SPEED = 0.1,
	}	
}

PatrolFormationSettings.chaos_warrior_default = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_raider"},{"chaos_raider"},
		{"chaos_marauder", "chaos_marauder"},		
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
	},
	hard = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_raider","chaos_raider"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	harder = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_raider","chaos_raider"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hardest = {
		{"chaos_raider"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_raider","chaos_raider"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	cataclysm = {
		{"chaos_raider"},
		{"chaos_warrior", "chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior", "chaos_warrior"},
		{"chaos_raider","chaos_raider"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_raider", "chaos_raider"},
		{"chaos_warrior","chaos_warrior"},
	},
}





PatrolFormationSettings.chaos_bulwark_default = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_raider"},{"chaos_raider"},
		{"chaos_marauder", "chaos_marauder"},		
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_bulwark"},
		{"chaos_marauder", "chaos_marauder"},
	},
	hard = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_bulwark"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_raider","chaos_raider"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	harder = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_raider","chaos_raider"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hardest = {
		{"chaos_raider"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_raider","chaos_raider"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	cataclysm = {
		{"chaos_raider"},
		{"chaos_bulwark", "chaos_bulwark"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_bulwark", "chaos_bulwark"},
		{"chaos_raider","chaos_raider"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_bulwark","chaos_bulwark"},
		{"chaos_raider", "chaos_raider"},
		{"chaos_bulwark","chaos_bulwark"},
	},
}

PatrolFormationSettings.chaos_bulwark = 
{
	normal = {
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },		
	},
	hard = {
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
	},
	harder = {
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
	},
	hardest = {
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
		{"chaos_bulwark", "chaos_bulwark", },
	},
}

PatrolFormationSettings.storm_vermin_two_column = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
		{"skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_clan_rat", "skaven_clan_rat"},
		{"skaven_clan_rat", "skaven_clan_rat"},
		{"skaven_clan_rat", "skaven_clan_rat"},
	},
	hard = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
	},
	harder = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
	},
	hardest = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
	},
	cataclysm = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
	},
}


PatrolFormationSettings.storm_vermin_shields_infront = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
					{"skaven_storm_vermin_with_shield"}, 
				{"skaven_storm_vermin", "skaven_storm_vermin"},
			{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_clan_rat", 		"skaven_clan_rat", "skaven_clan_rat", 		"skaven_clan_rat"},
	},
	hard = {
								{"skaven_storm_vermin_with_shield"}, 
					{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
			{"skaven_storm_vermin", 	"skaven_storm_vermin",		 "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
	harder = {
								{"skaven_storm_vermin_with_shield"}, 
					{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
					{EMPTY, "skaven_storm_vermin", "skaven_storm_vermin", EMPTY},
	},
	hardest = {
		{"skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", EMPTY, EMPTY, "skaven_storm_vermin"},
	},
	cataclysm = {
		{"skaven_storm_vermin_with_shield"}, 
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", EMPTY, EMPTY, "skaven_storm_vermin"},
		{"skaven_storm_vermin", EMPTY, EMPTY, "skaven_storm_vermin"},
	},
}

PatrolFormationSettings.offset = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
	},
	normal = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin"},		
	},
	hard = {
		{EMPTY, EMPTY, "skaven_storm_vermin"},
	},
	harder = {
		{EMPTY, EMPTY, "skaven_storm_vermin"},
	},
	hardest = {
		{EMPTY, EMPTY, "skaven_storm_vermin"},
	},
}

PatrolFormationSettings.single = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
	},
	normal = {
		{"skaven_storm_vermin"},
	},
	hard = {
		{"skaven_storm_vermin"},
	},
	harder = {
		{"skaven_storm_vermin"},
	},
	hardest = {
		{"skaven_storm_vermin"},
	},
}

PatrolFormationSettings.one_chaos_troll = 
{
	normal = {
		{"chaos_troll"}, 
	},
	hard = {
		{"chaos_troll"}, 
	},
	harder = {
		{"chaos_troll"}, 
	},
	hardest = {
		{"chaos_troll"}, 
	},
}

PatrolFormationSettings.escorted_troll = 
{

	settings = {
		sounds = { 	
			FORMATE = "chaos_marauder_patrol_formate", 
			FORMING = "chaos_marauder_patrol_forming",
			FORMATED = "chaos_marauder_patrol_formated",
			PLAYER_SPOTTED = "chaos_marauder_patrol_player_spotted",
			CHARGE = "chaos_marauder_patrol_charge",
			FOLEY = "chaos_marauder_patrol_foley",
			VOICE = "chaos_marauder_patrol_voice",
		},
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_marauder_settings.speeds,
	},
	normal = {
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, "chaos_troll", EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
	hard = {
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, "chaos_troll", EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
	harder = {
		{"chaos_marauder", "chaos_warrior", "chaos_marauder", "chaos_warrior", "chaos_marauder"},
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, "chaos_troll", EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
	hardest = {
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, "chaos_troll", EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, "chaos_troll", EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", EMPTY, EMPTY, EMPTY, "chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
}
		
PatrolFormationSettings.escorted_rat_ogre = 
{
	settings = {
		sounds = { 	
			FORMATE = "chaos_marauder_patrol_formate", 
			FORMING = "chaos_marauder_patrol_forming",
			FORMATED = "chaos_marauder_patrol_formated",
			PLAYER_SPOTTED = "chaos_marauder_patrol_player_spotted",
			CHARGE = "chaos_marauder_patrol_charge",
			FOLEY = "chaos_marauder_patrol_foley",
			VOICE = "chaos_marauder_patrol_voice",
		},
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_marauder_settings.speeds,
	},
	normal = {
		{"skaven_pack_master", "skaven_pack_master"},
		{"skaven_rat_ogre"}, 
		{"skaven_pack_master", "skaven_pack_master"},
	},
	hard = {
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_pack_master", EMPTY, "skaven_rat_ogre", EMPTY, "skaven_pack_master"}, 
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
	harder = {
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_pack_master", EMPTY, "skaven_rat_ogre", EMPTY, "skaven_pack_master"}, 
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
	hardest = {
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", EMPTY, "skaven_rat_ogre", EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_pack_master", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_pack_master"},
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", EMPTY, "skaven_rat_ogre", EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", EMPTY, EMPTY, EMPTY, "skaven_storm_vermin"}, 
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_pack_master", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
}


PatrolFormationSettings.broad_line = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
	},
	hard = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
	},
	harder = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
	},
	hardest = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
	},
}

PatrolFormationSettings.chaos_warrior = 
{
	normal = {
		{"chaos_warrior", "chaos_warrior", "chaos_warrior"},
		{"chaos_warrior", "chaos_warrior" },
		{"chaos_warrior"}, 
	},
	hard = {
		{"chaos_warrior"}, 
	},
	harder = {
		{"chaos_warrior"}, 
	},
	hardest = {
		{"chaos_warrior"}, 
	},
}

PatrolFormationSettings.chaos_marauders = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_raider"}, 
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
	hard = {
		{"chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
	harder = {
		{"chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
	hardest = {
		{"chaos_marauder"}, 
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder", "chaos_marauder"},
	},
}

PatrolFormationSettings.one_marauder = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder"}, 
	},
	hard = {
		{"chaos_marauder"}, 
	},
	harder = {
		{"chaos_marauder"}, 
	},
	hardest = {
		{"chaos_marauder"}, 
	},
}

PatrolFormationSettings.one_chaos_warrior = 
{
	normal = {
		{"chaos_warrior"}, 
	},
	hard = {
		{"chaos_warrior"}, 
	},
	harder = {
		{"chaos_warrior"}, 
	},
	hardest = {
		{"chaos_warrior"}, 
	},
}

PatrolFormationSettings.massive = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
	hard = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
	harder = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
	hardest = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
	},
}

PatrolFormationSettings.fatshark = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	
	normal = {
		
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin",},
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ",},
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ",},
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"                   ","skaven_storm_vermin", "skaven_storm_vermin",  "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"skaven_storm_vermin","                   ", "                   ",  "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin","                   ", "                   ",  "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"                   ","skaven_storm_vermin", "skaven_storm_vermin",  "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "                   ", "                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "                   ", "                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"skaven_storm_vermin", "                   ", "                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "                   ", "                   ", "                   ", "                   ", "                   ", "                   ", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", },
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", },
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", },
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"                   ", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"                   ", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"                   ","skaven_storm_vermin", "skaven_storm_vermin",  "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"skaven_storm_vermin","                   ", "                   ",  "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin","                   ", "                   ",  "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"                   ","skaven_storm_vermin", "skaven_storm_vermin",  "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "skaven_storm_vermin", "                   ", "                   ", },
		{"                   ", "skaven_storm_vermin", "skaven_storm_vermin", "                   ", "                   ", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "                   ", "                   ", },
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin", },
		{"                   ", "                   ", "                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ", },
		{"                   ", "                   ", "skaven_storm_vermin", "                   ", "skaven_storm_vermin", "                   ", "                   ", },
		{"                   ", "skaven_storm_vermin", "                   ", "                   ", "                   ", "skaven_storm_vermin", "                   ", },
		{"skaven_storm_vermin", "                   ", "                   ", "                   ", "                   ", "                   ", "skaven_storm_vermin", },
	},
	
}



PatrolFormationSettings.roaming_size_9 = 
{	
	{""},			
	{"", ""},
	{"", "", ""},
	{"", "", },	
	{"" },			
}

PatrolFormationSettings.roaming_size_16 = 
{	
	{"" },			
	{"", ""},
	{"", "", ""},
	{"", "", "", ""},
	{"", "", ""},
	{"", "", },	
	{"" },			
}

PatrolFormationSettings.roaming_size_25 = 
{	
	{"" },			
	{"", ""},
	{"", "", ""},
	{"", "", "", ""},
	{"", "", "", "", ""},
	{"", "", "", ""},
	{"", "", ""},
	{"", "", },	
	{"" },			
}














PatrolFormationSettings.small_stormvermins = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
	},
	hard = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
	},
	harder = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
	},
	hardest = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
	},
	cataclysm = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
	},
}

PatrolFormationSettings.small_stormvermins_long = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
		{"skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},    
	},
	hard = {
		{"skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},     
	},
	harder = {
		{"skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},    
	},
	hardest = {
		{"skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},     
	},
	cataclysm = {
		{"skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield"},     
	},
}

PatrolFormationSettings.medium_stormvermins = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
	   {"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
	},
	hard = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},     
	},
	harder = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},     
	},
	hardest = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},     
	},
	cataclysm = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},     
	},
}

PatrolFormationSettings.medium_stormvermins_wide = 
{
	settings = {
		sounds = { 	
			FORMATE = "storm_vermin_patrol_formate", 
			FORMING = "Play_stormvermin_patrol_forming",
			FORMATED = "Play_stormvemin_patrol_formated",
			PLAYER_SPOTTED = "storm_vermin_patrol_player_spotted",
			CHARGE = "storm_vermin_patrol_charge",
			FOLEY = "Play_stormvermin_patrol_foley",
			FOLEY_EXTRA = "Play_stormvermin_patrol_shield_foley",
			VOICE = "Play_stormvermin_patrol_voice",
		},
		extra_breed_name = "skaven_storm_vermin_with_shield",
		offsets = PatrolFormationSettings.default_settings.offsets,
		speeds = PatrolFormationSettings.default_settings.speeds,
		use_controlled_advance = true,
	},
	normal = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"}, 
	},
	hard = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},      
	},
	harder = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},   
	},
	hardest = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},     
	},
	cataclysm = {
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},    
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin", "skaven_storm_vermin", "skaven_storm_vermin"},
		{"skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield", "skaven_storm_vermin_with_shield"},     
	},
}

PatrolFormationSettings.double_dragon = 
{
	normal = {
		{"chaos_warrior", "chaos_warrior"}, 
		{"chaos_warrior", "chaos_warrior"}, 
	},
	hard = {
		{"chaos_warrior", "chaos_warrior"}, 
		{"chaos_warrior", "chaos_warrior"}, 
	},
	harder = {
		{"chaos_warrior", "chaos_warrior"}, 
		{"chaos_warrior", "chaos_warrior"}, 
	},
	hardest = {
		{"chaos_warrior", "chaos_warrior"}, 
		{"chaos_warrior", "chaos_warrior"}, 
	},
}

local slaves = {
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
	{"skaven_slave", "skaven_slave", "skaven_slave"},
}

PatrolFormationSettings.skaven_slave_patrol = 
{

	settings = PatrolFormationSettings.default_settings,

	normal = slaves,
	hard = slaves,
	harder = slaves,
	hardest = slaves,
}

PatrolFormationSettings.chaos_warrior_small = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"}, 
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
	},
	hard = {
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"}, 
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
	},
	harder = {
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"}, 
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
	},
	hardest = {
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"}, 
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
	},
	cataclysm = {
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"}, 
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
	},
}

PatrolFormationSettings.chaos_warrior_long = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hard = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	harder = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hardest = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	cataclysm = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_warrior"},
		{"chaos_warrior"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
}

PatrolFormationSettings.chaos_warrior_wide = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hard = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	harder = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hardest = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	cataclysm = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
}

PatrolFormationSettings.prologue_skittergate_patrol = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hard = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	harder = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	hardest = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
	cataclysm = {
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_marauder", "chaos_marauder", "chaos_marauder", "chaos_marauder"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_warrior","chaos_warrior"},
		{"chaos_marauder_with_shield", "chaos_marauder_with_shield", "chaos_marauder_with_shield"},
	},
}



PatrolFormationSettings.prologue_marauder = 
{
	settings = PatrolFormationSettings.default_marauder_settings,
	normal = {
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
	},
	hard = {
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
	},
	harder = {
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
	},
	hardest = {
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
	},
	cataclysm = {
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
		{"chaos_marauder", "chaos_marauder" },
	},
}

















































DLCUtils.merge("patrol_formation_settings", PatrolFormationSettings)
DLCUtils.merge("patrol_formations",         PatrolFormationSettings)

function PatrolFormationSettings.random_roaming_formation(breed_pack)
	local members = breed_pack.members
	local num_members = #members
	local formation_name 
	if num_members > 9 then
		formation_name = "roaming_size_25"
	elseif num_members > 4 then
		formation_name = "roaming_size_16"
	else
		formation_name = "roaming_size_9"	
	end
	local formation = table.clone(PatrolFormationSettings[formation_name])
	
	formation.speeds = {
		WALK_SPEED = 1.8, 				
		MEDIUM_WALK_SPEED = 1.9,
		FAST_WALK_SPEED = 2.0, 	
		SPLINE_SPEED = 1.8,
		SLOW_SPLINE_SPEED = 0.1,
	}
	local num_formation_slots = 0
	
	for _, row in ipairs(formation) do
		for _, column in ipairs(row) do
			num_formation_slots = num_formation_slots + 1
		end
	end

	local slots_left = num_formation_slots
	for _, breed in ipairs(members) do
		local slot = math.random(slots_left)
		local breed_name = breed.name
		
		local index = 0
		for _, row in ipairs(formation) do
			for j, column in ipairs(row) do
				local slot_is_free = column == ""
				if slot_is_free then
					index = index + 1
					if index == slot then
						row[j] = breed_name
						slots_left = slots_left - 1
						break
					end
				end
			end
		end
	end

	return formation
end