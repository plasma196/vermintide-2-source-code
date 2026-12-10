
CraftingData = {}

CraftingData.dust_material_names = {
	"crafting_material_dust_1",
	"crafting_material_dust_2",
	"crafting_material_dust_3",
}

CraftingData.act_materials = {
	"crafting_material_act_1",
	"crafting_material_act_2",
	"crafting_material_act_3",
}

CraftingData.item_materials = {
	"crafting_material_weapon",
	"crafting_material_jewellery",
}

CraftingData.weapon_slot_types = {
	"ranged",
	"melee",
}

CraftingData.jewellery_slot_types = {
	"ring",
	"necklace",
	"trinket",
}

CraftingData.weapon_skin_slot_types = {
	"weapon_skin",
}

CraftingData.equipment_slot_types = {
	"ranged",
	"melee",
	"ring",
	"necklace",
	"trinket",
}

CraftingData.salvage_data = {

	materials_from_rarity = {
		plentiful = { { name = "crafting_material_scrap", amount = 1 } 	},
		common = 	{ { name = "crafting_material_scrap", amount = 2 }, { name = "crafting_material_dust_1", amount = 1 }, },
		rare = 		{ { name = "crafting_material_scrap", amount = 3 }, { name = "crafting_material_dust_2", amount = 1 }, },
		exotic = 	{ { name = "crafting_material_scrap", amount = 4 }, { name = "crafting_material_dust_3", amount = 1 }, },
		unique = 	{ { name = "crafting_material_scrap", amount = 5 }, { name = "crafting_material_dust_3", amount = 3 }, },
	},

	materials_from_slot_type = {
		ring = { { name = "crafting_material_jewellery", amount = 1, chance = 0.2 } },
		necklace = { { name = "crafting_material_jewellery", amount = 1, chance = 0.2 } },
		trinket = { { name = "crafting_material_jewellery", amount = 1, chance = 0.2 } },
		ranged = { { name = "crafting_material_weapon", amount = 1, chance = 0.2 } },
		melee = { { name = "crafting_material_weapon", amount = 1, chance = 0.2 } },
	}
}

CraftingData.craft_jewellery_data = {
	
	rarity_weights = {
		plentiful = 10,
		common = 7,
		rare = 4,
		exotic = 2,
	},
	
	items = {
		necklace = {
			plentiful = {
				"necklace",
			},
			common = {
				"necklace",
			},
			rare = {
				"necklace",
			},
			exotic = {
				"necklace",
			},
		},
		ring = {
			plentiful = {
				"ring",
			},
			common = {
				"ring",
			},
			rare = {
				"ring",
			},
			exotic = {
				"ring",
			},
		},
		trinket = {
			plentiful = {
				"trinket",
			},
			common = {
				"trinket",
			},
			rare = {
				"trinket",
			},
			exotic = {
				"trinket",
			},
		},
	},
}

CraftingData.craft_weapon_data = {
	
	rarity_weights = {
		plentiful = 10,
		common = 7,
		rare = 2,
		exotic = 1,
	},
	
	items = {},
}





	






						


				



				

				



				

				



				

				




