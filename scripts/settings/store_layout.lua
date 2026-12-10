require("scripts/settings/store_dlc_settings")

if not StoreLayoutConfig then

StoreLayoutConfig = {
	menu_options = {
		"featured",
		"cosmetics",
		"bundles",
		"dlc",
		"versus",
		
	},
	pages = {},
	structure = {},
	global_shader_flag_overrides = {
		NECROMANCER_CAREER_REMAP = false,
	},
	base_filter = "( not is_event_item or is_active_event_item )",
}

StoreLayoutConfig.structure = {
	featured = 1,
	cosmetics = {
		bardin = {
			ranger = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			ironbreaker = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			slayer = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			engineer = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
		},
		kruber = {
			mercenary = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			huntsman = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			knight = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			questingknight = {
				
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
		},
		kerillian = {
			waywatcher = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			maidenguard = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			shade = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			
			
			
			
			
		},
		victor = {
			captain = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			bountyhunter = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			zealot = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			priest = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
		},
		sienna = {
			scholar = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			adept = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
			unchained = {
				hats = "item_details",
				skins = "item_details",
				weapon_skins = "item_details",
			},
		},
		frames = "item_details",
		event = {
			hats = "item_details",
			skins = "item_details",
			weapon_skins = "item_details",
			frames = "item_details",
		}
		






 
	},
	bundles = 1,
	dlc = 1,
	
	versus = {

		
		weapon_skins_versus = {
			bardin_versus = "item_list",
			kruber_versus = "item_list",
			kerillian_versus = "item_list",
			victor_versus = "item_list",
			sienna_versus = "item_list",
		},
		
		poses = {
			bardin_poses = "pose_items",
			kruber_poses = "pose_items",
			kerillian_poses = "pose_items",
			victor_poses = "pose_items",
			sienna_poses = "pose_items",
		},
		
		frames = "item_details",
		
		pactsworn = "item_details",
	},
	
	
}


StoreLayoutConfig.pages.featured = { 
	display_name = "menu_store_panel_title_featured",
	layout = "featured",
	sound_event_enter = "Play_hud_store_category_front",
	slideshow = {},
	grid = {},
	rotation_timer = false,
}

StoreLayoutConfig.pages.cosmetics = { 
	display_name = "menu_store_panel_title_cosmetics",
	layout = "category",
	item_filter = "item_type ~= bundle and default_selection",
	sound_event_enter = "Play_hud_store_category_cosmetics",
	global_shader_flag_overrides = {
		NECROMANCER_CAREER_REMAP = false,
	},
}


StoreLayoutConfig.pages.discount_tab = { 
	display_name = "menu_store_panel_title_discounts",
	layout = "item_list",
	item_filter = "discounted_items",
	sound_event_enter = "Play_hud_store_category_cosmetics",
	type = "item",
}



local dlc_content = {}
local bundle_dlc_content = {}
local bundle_lookup_table = {}
local platform = PLATFORM
for _, settings in ipairs(StoreDlcSettings) do
	local available_platforms = settings.available_platforms
	if not available_platforms or table.find(available_platforms, platform) then
		if settings.is_bundle then
			bundle_dlc_content[#bundle_dlc_content+1] = settings.dlc_name
			bundle_lookup_table[settings.dlc_name] = settings
		else
			dlc_content[#dlc_content+1] = settings.dlc_name
		end
	end
end

if IS_CONSOLE then
	StoreLayoutConfig.pages.bundles = {
		display_name = "menu_store_category_title_bundles",
		layout = "dlc_list",
		type = "dlc",
		content = bundle_dlc_content,
		sound_event_enter = "Play_hud_store_category_button",
		category_button_texture = "store_category_icon_weapons",
		sort_order = 3,
	}

	for bundle_dlc_name, dlc_settings in pairs( bundle_lookup_table ) do
		StoreLayoutConfig.pages[bundle_dlc_name] = {
			dlc_name = dlc_settings.dlc_name,
			bundle_contains = dlc_settings.bundle_contains,
			display_name = dlc_settings.name,
			layout = "item_list",
			type = "bundle_items",
			sort_order = 1,
		}		
	end
else
	StoreLayoutConfig.pages.bundles = {
		display_name = "menu_store_category_title_bundles",
		layout = "bundle_list",
		type = "item",
		item_filter = "item_type == bundle",
		sound_event_enter = "Play_hud_store_category_button",
		category_button_texture = "store_category_icon_weapons",
		sort_order = 3,
	}
end

StoreLayoutConfig.pages.dlc = { 
	display_name = "menu_store_panel_title_dlcs",
	layout = "dlc_list",
	type = "dlc",
	content = dlc_content,
	sound_event_enter = "Play_hud_store_category_dlc",
}


if not IS_CONSOLE then
	StoreLayoutConfig.pages.versus = { 
		display_name = "menu_store_panel_title_versus",
		layout = "category",
		item_filter = "selection == versus and item_type ~= weapon_pose_bundle",
		sound_event_enter = "Play_hud_store_category_cosmetics",
		global_shader_flag_overrides = {
			NECROMANCER_CAREER_REMAP = false,
		},
	}
end





StoreLayoutConfig.pages.item_details = {
	display_name = "item_details",
	layout = "item_detailed",
	type = "item",
}



StoreLayoutConfig.pages.all_items = {
	display_name = "menu_store_category_title_all",
	layout = "item_list",
	type = "item",
}



StoreLayoutConfig.pages.hats = {
	display_name = "menu_store_category_title_character_hats",
	layout = "item_list",
	type = "item",
	item_filter = "item_type == hat",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_hats",
	sort_order = 1,
}
StoreLayoutConfig.pages.skins = {
	display_name = "menu_store_category_title_character_skins",
	layout = "item_list",
	type = "item",
	item_filter = "item_type == skin and not is_pactsworn_item", 

	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_skins",
	sort_order = 2,
}
StoreLayoutConfig.pages.weapon_skins = {
	display_name = "menu_store_category_title_weapon_illusions",
	layout = "item_list",
	type = "item",
	item_filter = "item_type == weapon_skin",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_weapons",
	sort_order = 3,
}

StoreLayoutConfig.pages.frames = {
	display_name = "frame",
	layout = "item_list",
	type = "item",
	item_filter = "item_type == frame",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_portrait_frames",
	sort_order = 99,
}

if not IS_CONSOLE then











	StoreLayoutConfig.pages.pose_items = {
		display_name = "weapon_pose",
		layout = "category",
		type = "collection_item",
		item_filter = "item_type == weapon_pose_bundle and selection == versus",
		exclusive_filter = true,
		sound_event_enter = "Play_hud_store_category_button",
		category_button_texture = "store_category_icon_poses",
		sort_order = 6,
	}

	StoreLayoutConfig.pages.weapon_skins_versus = {
		display_name = "menu_store_category_title_weapon_illusions",
		layout = "category",
		type = "item",
		item_filter = "item_type == weapon_skin and selection == versus",
		sound_event_enter = "Play_hud_store_category_button",
		category_button_texture = "store_category_icon_weapons",
		sort_order = 3,
	}

	StoreLayoutConfig.pages.poses = {
		display_name = "weapon_pose",
		layout = "category",
		item_filter = "item_type == weapon_pose_bundle and selection == versus",
		exclusive_filter = true,
		sound_event_enter = "Play_hud_store_category_button",
		category_button_texture = "store_category_icon_poses",
		global_shader_flag_overrides = {
			NECROMANCER_CAREER_REMAP = false,
		},
	}

	StoreLayoutConfig.pages.kerillian_poses = {
		display_name = "inventory_name_wood_elf",
		item_filter = "item_type == weapon_pose_bundle and selection == versus and can_wield_wood_elf",
		layout = "category",
		type = "collection_item",
		sound_event_enter = "Play_hud_store_kerillian",
		category_button_texture = "store_category_icon_kerillian_waystalker",
		sort_order = 3,
	}

	StoreLayoutConfig.pages.kruber_poses = {
		display_name = "inventory_name_empire_soldier",
		item_filter = "item_type == weapon_pose_bundle and selection == versus and can_wield_empire_soldier",
		layout = "category",
		type = "collection_item",
		sound_event_enter = "Play_hud_store_kruber",
		category_button_texture = "store_category_icon_kruber_mercenary",
		sort_order = 1,
	}

	StoreLayoutConfig.pages.bardin_poses = {
		display_name = "inventory_name_dwarf_ranger",
		item_filter = "item_type == weapon_pose_bundle and selection == versus and can_wield_dwarf_ranger",
		layout = "category",
		type = "collection_item",
		sound_event_enter = "Play_hud_store_bardin",
		category_button_texture = "store_category_icon_bardin_ranger",
		sort_order = 2,
	}

	StoreLayoutConfig.pages.victor_poses = {
		display_name = "inventory_name_witch_hunter",
		item_filter = "item_type == weapon_pose_bundle and selection == versus and can_wield_witch_hunter",
		layout = "category",
		type = "collection_item",
		sound_event_enter = "Play_hud_store_saltzpyre",
		category_button_texture = "store_category_icon_victor_captain",
		sort_order = 4,
	}

	StoreLayoutConfig.pages.sienna_poses = {
		display_name = "inventory_name_bright_wizard",
		item_filter = "item_type == weapon_pose_bundle and selection == versus and can_wield_bright_wizard",
		layout = "category",
		type = "collection_item",
		sound_event_enter = "Play_hud_store_sienna",
		category_button_texture = "store_category_icon_sienna_scholar",
		sort_order = 5,
	}

	StoreLayoutConfig.pages.kerillian_versus = {
		display_name = "inventory_name_wood_elf",
		item_filter = "item_type == weapon_skin and selection == versus and can_wield_wood_elf",
		layout = "item_list",
		type = "item",
		sound_event_enter = "Play_hud_store_kerillian",
		category_button_texture = "store_category_icon_kerillian_waystalker",
		sort_order = 3,
	}

	StoreLayoutConfig.pages.kruber_versus = {
		display_name = "inventory_name_empire_soldier",
		item_filter = "item_type == weapon_skin and selection == versus and can_wield_empire_soldier",
		layout = "item_list",
		type = "item",
		sound_event_enter = "Play_hud_store_kruber",
		category_button_texture = "store_category_icon_kruber_mercenary",
		sort_order = 1,
	}

	StoreLayoutConfig.pages.bardin_versus = {
		display_name = "inventory_name_dwarf_ranger",
		item_filter = "item_type == weapon_skin and selection == versus and can_wield_dwarf_ranger",
		layout = "item_list",
		type = "item",
		sound_event_enter = "Play_hud_store_bardin",
		category_button_texture = "store_category_icon_bardin_ranger",
		sort_order = 2,
	}

	StoreLayoutConfig.pages.victor_versus = {
		display_name = "inventory_name_witch_hunter",
		item_filter = "item_type == weapon_skin and selection == versus and can_wield_witch_hunter",
		layout = "item_list",
		type = "item",
		sound_event_enter = "Play_hud_store_saltzpyre",
		category_button_texture = "store_category_icon_victor_captain",
		sort_order = 4,
	}

	StoreLayoutConfig.pages.sienna_versus = {
		display_name = "inventory_name_bright_wizard",
		item_filter = "item_type == weapon_skin and selection == versus and can_wield_bright_wizard",
		layout = "item_list",
		type = "item",
		sound_event_enter = "Play_hud_store_sienna",
		category_button_texture = "store_category_icon_sienna_scholar",
		sort_order = 5,
	}

	StoreLayoutConfig.pages.pactsworn = {
		display_name = "dark_pact_skin",
		layout = "item_list",
		type = "item",
		item_filter = "is_pactsworn_item",
		sound_event_enter = "Play_hud_store_category_button",
		category_button_texture = "store_category_icon_pactsworn",
		sort_order = 5,
	}

	
	
	
	
	
	
	
	
	
	
end

StoreLayoutConfig.pages.event = {
	display_name = "achv_menu_event_category_title",
	layout = "item_list",
	type = "item",
	item_filter = "is_active_event_item",
	exclusive_filter = true,
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_event",
	sort_order = 100,
}






StoreLayoutConfig.pages.bardin = {
	display_name = "inventory_name_dwarf_ranger",
	item_filter = "can_wield_dwarf_ranger and item_type ~= frame",
	layout = "category",
	sound_event_enter = "Play_hud_store_bardin",
	category_button_texture = "store_category_icon_bardin_ranger",
	sort_order = 2,
}
StoreLayoutConfig.pages.ironbreaker = {
	display_name = "dr_ironbreaker",
	item_filter = "can_wield_dr_ironbreaker",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_bardin_ironbreaker",
	sort_order = 2,
}
StoreLayoutConfig.pages.slayer = {
	display_name = "dr_slayer",
	item_filter = "can_wield_dr_slayer",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_bardin_slayer",
	sort_order = 3,
}
StoreLayoutConfig.pages.ranger = {
	display_name = "dr_ranger",
	item_filter = "can_wield_dr_ranger",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_bardin_ranger",
	sort_order = 1,
}
StoreLayoutConfig.pages.engineer = {
	display_name = "dr_engineer",
	item_filter = "can_wield_dr_engineer",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_bardin_engineer",
	sort_order = 4,
}




StoreLayoutConfig.pages.kruber = {
	display_name = "inventory_name_empire_soldier",
	item_filter = "can_wield_empire_soldier and item_type ~= frame",
	layout = "category",
	sound_event_enter = "Play_hud_store_kruber",
	category_button_texture = "store_category_icon_kruber_mercenary",
	sort_order = 1,
}
StoreLayoutConfig.pages.huntsman = {
	display_name = "es_huntsman",
	item_filter = "can_wield_es_huntsman",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kruber_huntsman",
	sort_order = 2,
}
StoreLayoutConfig.pages.knight = {
	display_name = "es_knight",
	item_filter = "can_wield_es_knight",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kruber_knight",
	sort_order = 3,
}
StoreLayoutConfig.pages.mercenary = {
	display_name = "es_mercenary",
	item_filter = "can_wield_es_mercenary",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kruber_mercenary",
	sort_order = 1,
}
StoreLayoutConfig.pages.questingknight = {
	display_name = "es_questingknight",
	item_filter = "can_wield_es_questingknight",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kruber_questingknight",
	sort_order = 4,
}




StoreLayoutConfig.pages.kerillian = {
	display_name = "inventory_name_wood_elf",
	item_filter = "can_wield_wood_elf and item_type ~= frame",
	layout = "category",
	sound_event_enter = "Play_hud_store_kerillian",
	category_button_texture = "store_category_icon_kerillian_waystalker",
	sort_order = 3,
}
StoreLayoutConfig.pages.waywatcher = {
	display_name = "we_waywatcher",
	item_filter = "can_wield_we_waywatcher",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kerillian_waystalker",
	sort_order = 1,
}
StoreLayoutConfig.pages.maidenguard = {
	display_name = "we_maidenguard",
	item_filter = "can_wield_we_maidenguard",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kerillian_handmaiden",
	sort_order = 2,
}
StoreLayoutConfig.pages.shade = {
	display_name = "we_shade",
	item_filter = "can_wield_we_shade",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kerillian_shade",
	sort_order = 3,
}
StoreLayoutConfig.pages.thornsister = {
	display_name = "we_thornsister",
	item_filter = "can_wield_we_thornsister",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_kerillian_thornsister",
	sort_order = 4,
}




StoreLayoutConfig.pages.victor = {
	display_name = "inventory_name_witch_hunter",
	item_filter = "can_wield_witch_hunter and item_type ~= frame",
	layout = "category",
	sound_event_enter = "Play_hud_store_saltzpyre",
	category_button_texture = "store_category_icon_victor_captain",
	sort_order = 4,
}
StoreLayoutConfig.pages.captain = {
	display_name = "wh_captain",
	item_filter = "can_wield_wh_captain",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_victor_captain",
	sort_order = 1,
}
StoreLayoutConfig.pages.bountyhunter = {
	display_name = "wh_bountyhunter",
	item_filter = "can_wield_wh_bountyhunter",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_victor_bountyhunter",
	sort_order = 2,
}
StoreLayoutConfig.pages.zealot = {
	display_name = "wh_zealot",
	item_filter = "can_wield_wh_zealot",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_victor_zealot",
	sort_order = 3,
}
StoreLayoutConfig.pages.priest = {
	display_name = "wh_priest",
	item_filter = "can_wield_wh_priest",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_priest",
	sort_order = 4,
}




StoreLayoutConfig.pages.sienna = {
	display_name = "inventory_name_bright_wizard",
	item_filter = "can_wield_bright_wizard and item_type ~= frame",
	layout = "category",
	sound_event_enter = "Play_hud_store_sienna",
	category_button_texture = "store_category_icon_sienna_scholar",
	sort_order = 5,
}
StoreLayoutConfig.pages.scholar = {
	display_name = "bw_scholar",
	item_filter = "can_wield_bw_scholar",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_sienna_scholar",
	sort_order = 2,
}
StoreLayoutConfig.pages.adept = {
	display_name = "bw_adept",
	item_filter = "can_wield_bw_adept",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_sienna_adept",
	sort_order = 1,
}
StoreLayoutConfig.pages.unchained = {
	display_name = "bw_unchained",
	item_filter = "can_wield_bw_unchained",
	layout = "category",
	sound_event_enter = "Play_hud_store_category_button",
	category_button_texture = "store_category_icon_sienna_unchained",
	sort_order = 3,
}



StoreLayoutConfig.pages.discounts = {
	display_name = "inventory_discounts",
	item_filter = "discounted_items",
	layout = "category",
	sound_event_enter = "Play_hud_store_kruber",
	category_button_texture = "store_category_icon_kruber_mercenary",
	sort_order = 6,
}


for dlc_name, dlc_settings in pairs( DLCSettings ) do
	local store_layout = dlc_settings.store_layout
	if store_layout then
		table.append_recursive(StoreLayoutConfig, store_layout)
	end
end

end



function StoreLayoutConfig.make_sort_key(item)
	Profiler.start("StoreLayoutConfig.make_sort_key")
	local backend_items = Managers.backend:get_interface("items")
	local data = item.data
	local key = item.key
	local item_type = key
	local prio = item.prio or 0
	local price = 0
	local rarity = item.rarity or "plentiful"
	local part_of_active_event = ""
	local owned = (
		backend_items:has_item(key) or
		backend_items:has_weapon_illusion(key)
	) and 2 or 0

	
	
	
	

	if data then
		local live_events_interface = Managers.backend:get_interface("live_events")
		local live_events = live_events_interface and live_events_interface:get_active_events()
		if live_events then
			local best_event = nil
			if data and data.events then
				live_events = table.mirror_array_inplace(live_events)
				for i=1, #data.events do
					local event = data.events[i]
					if table.contains(live_events, event) then
						best_event = math.min(best_event or math.huge, live_events[event])
					end
				end
			end
			
			part_of_active_event = (best_event or (#live_events+1)) .. ".event"
		end

		item_type = data.item_type or item.item_type
		if item_type == "weapon_skin" then
			item_type = data.matching_item_key or "weapon_skin"
		elseif item_type == "bundle" then
			item_type = "2.bundle"
		elseif item_type == "skin" then
			item_type = "1.skin"
		elseif item_type == "hat" then
			item_type = "0.hat"
		else
			item_type = key
		end


		prio = data.prio or prio
		rarity = data.rarity or rarity

		local current_prices = item.current_prices
		if current_prices then
			price = current_prices.SM or 0
		end

		if not owned and backend_items:has_bundle_contents(data.bundle_contains) then
			owned = 1
		end
	end

	
	
	
	
	
	
	
	prio = 0x10000 - prio
	if prio <= 0 then

		prio = 1
	end
	local sort_key = string.format("%01x%s%-16.16s%03x%04x%01x", owned, part_of_active_event, item_type, prio, price, ORDER_RARITY[rarity] or 0)
	Profiler.stop("StoreLayoutConfig.make_sort_key")
	return sort_key
end


function StoreLayoutConfig.compare_sort_key(a, b)
	return a.sort_key < b.sort_key
end

function StoreLayoutConfig.get_item_filter(path, temporary_page_func)
	local structure = StoreLayoutConfig.structure
	local pages = StoreLayoutConfig.pages

	local item_filter = StoreLayoutConfig.base_filter
	local added_filters = item_filter == "" and 0 or 1
	for index, path_name in ipairs( path ) do
		local page = pages[ path_name ] or temporary_page_func(path_name)
		local page_item_filter = page.item_filter
		local page_exclusive_filter = page.exclusive_filter
		if page_exclusive_filter then
			item_filter = StoreLayoutConfig.base_filter .. " and " .. page_item_filter
			added_filters = 1
		elseif page_item_filter then
			item_filter = item_filter .. " and " .. page_item_filter
			added_filters = added_filters + 1
		end

		if type(structure) == "table" then
			structure = structure[path_name]
		end
	end

	if type(structure) == "table" then
		local sub_filter = StoreLayoutConfig._get_sub_filter(structure)
		if sub_filter then
			item_filter = item_filter .. " and ( " .. sub_filter .. " ) "
		end
	end

	return item_filter
end

function StoreLayoutConfig._get_sub_filter(structure)
	local pages = StoreLayoutConfig.pages

	local sub_filter
	for path_name, sub_structure_or_string in pairs(structure) do
		local page_filter

		local page = pages[path_name]
		if page then
			page_filter = page.item_filter
		end

		if type(sub_structure_or_string) == "table" then
			local sub_sub_filter = StoreLayoutConfig._get_sub_filter(sub_structure_or_string)
			if sub_sub_filter then
				if page_filter then
					page_filter = page_filter .. " and ( " .. sub_sub_filter .. " ) "
				else
					page_filter = sub_sub_filter
				end
			end
		end

		if page_filter then
			if sub_filter then
				sub_filter = sub_filter .. " or ( " .. page_filter .. " ) "
			else
				sub_filter = " ( " .. page_filter .. " ) "
			end
		end
	end
	return sub_filter
end