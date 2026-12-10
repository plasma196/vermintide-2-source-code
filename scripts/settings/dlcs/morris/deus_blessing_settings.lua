require("scripts/settings/dlcs/morris/deus_cost_settings")


local NORMAL = 2
local HARD = 3
local HARDER = 4
local HARDEST = 5
local CATACLYSM = 6


local POWER_LEVEL_BONUSES = {
	[NORMAL] = 50,
	[HARD] = 50,
	[HARDER] = 50,
	[HARDEST] = 50,
	[CATACLYSM] = 50,
}

DeusBlessingSettings = DeusBlessingSettings or {
	
	
	
	
	

	blessing_of_power = {
		display_name = "blessing_of_power_name",
		description = "blessing_of_power_desc",
		icon = "blessing_power_01",
		shop_icon = "blessing_power_02",
		improve_all_weapons = POWER_LEVEL_BONUSES,
		lifetime = 1,
	},
	blessing_of_shallya = {
		display_name = "blessing_of_shallya_name",
		description = "blessing_of_shallya_desc",
		icon = "blessing_shallya_01",
		shop_icon = "blessing_shallya_02",
		mutators = {
			"blessing_of_shallya",
		},
		lifetime = 1,
	},
	blessing_of_grimnir = {
		display_name = "blessing_of_grimnir_name",
		description = "blessing_of_grimnir_desc",
		icon = "blessing_grimnir_01",
		shop_icon = "blessing_grimnir_02",
		mutators = {
			"blessing_of_grimnir",
		},
		lifetime = 1,
	},
	blessing_of_isha = {
		display_name = "blessing_of_isha_name",
		description = "blessing_of_isha_desc",
		icon = "blessing_isha_01",
		shop_icon = "blessing_isha_02",
		mutators = {
			"blessing_of_isha",
		},
		is_permanent = true,
	},
	blessing_of_ranald = {
		display_name = "blessing_of_ranald_name",
		description = "blessing_of_ranald_desc",
		icon = "blessing_ranald_01",
		shop_icon = "blessing_ranald_02",
		mutators = {
			"blessing_of_ranald",
		},
		lifetime = 1,
	},
	blessing_of_abundance = {
		display_name = "blessing_of_abundance_name",
		description = "blessing_of_abundance_desc",
		icon = "blessing_abundance_01",
		shop_icon = "blessing_abundance_02",
		mutators = {
			"blessing_of_abundance",
		},
		lifetime = 1,
	},
	blessing_holy_hand_grenade = {
		display_name = "blessing_holy_hand_grenade_name",
		description = "blessing_holy_hand_grenade_desc",
		icon = "blessing_holygrenade_01",
		shop_icon = "blessing_holygrenade_02",
		lifetime = 1,

		grant_item = {
			item_name = "holy_hand_grenade",
			slot_name = "slot_grenade",
		},
	},
	blessing_rally_flag = {
		display_name = "blessing_rally_flag_name",
		description = "blessing_rally_flag_desc",
		icon = "blessing_jadecenser_01",
		shop_icon = "blessing_jadecenser_02",
		lifetime = 1,

		grant_item = {
			item_name = "deus_rally_flag",
			slot_name = "slot_healthkit",
		},
	},
}









































