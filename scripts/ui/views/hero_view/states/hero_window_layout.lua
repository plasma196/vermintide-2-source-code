
local windows = {
	options = {
		name = "options",
		class_name = "HeroWindowOptions",
	},
	character_preview = {
		name = "character_preview",
		class_name = "HeroWindowCharacterPreview",
	},
	inventory = {
		name = "inventory",
		class_name = "HeroWindowInventory",
	},
	loadout_inventory = {
		name = "loadout_inventory",
		class_name = "HeroWindowLoadoutInventory",
	},
	loadout = {
		name = "loadout",
		class_name = "HeroWindowLoadout",
		alignment_index = 2,
	},
	talents = {
		name = "talents",
		class_name = "HeroWindowTalents",
	},
	crafting = {
		name = "crafting",
		class_name = "HeroWindowCrafting",
	},
	prestige = {
		name = "prestige",
		class_name = "HeroWindowPrestige",
	},
	cosmetics_loadout = {
		name = "cosmetics_loadout",
		class_name = "HeroWindowCosmeticsLoadout",
		alignment_index = 2,
	},
	cosmetics_inventory = {
		name = "cosmetics_inventory",
		class_name = "HeroWindowCosmeticsInventory",
	},
}

local window_layouts = {
	[1] = {
		name = "equipment",
		close_on_exit = true,
		windows = {
			options = 1,
			character_preview = 2,
			loadout_inventory = 3,
			loadout = 4,
		},
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	[2] = {
		name = "talents",
		close_on_exit = true,
		windows = {
			options = 1,
			talents = 2,
		},
		sound_event_enter = "play_gui_talents_button",
		sound_event_exit = "play_gui_talents_close",
	},
	[3] = {
		name = "forge",
		close_on_exit = true,
		windows = {
			options = 1,
			crafting = 2,
			inventory = 3,
		},
		sound_event_enter = "play_gui_craft_button",
		sound_event_exit = "play_gui_craft_close",
		can_add_function = function(mechanism_name)
			return mechanism_name ~= "versus" and mechanism_name ~= "inn_vs"
		end,
	},
	[4] = {
		name = "cosmetics",
		close_on_exit = true,
		windows = {
			options = 1,
			character_preview = 2,
			cosmetics_inventory = 3,
			cosmetics_loadout = 4,
		},
		sound_event_enter = "play_gui_cosmetics_button",
		sound_event_exit = "play_gui_cosmetics_close",
	},
	[5] = {
		name = "prestige",
		close_on_exit = true,
		windows = {
			options = 1,
			prestige = 2,
		},
	},
}

local MAX_ACTIVE_WINDOWS = 5

return {
	max_active_windows = MAX_ACTIVE_WINDOWS,
	windows = windows,
	window_layouts = window_layouts,
}