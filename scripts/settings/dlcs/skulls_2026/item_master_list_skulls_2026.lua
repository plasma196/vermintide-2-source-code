
ItemMasterList.dw_crossbow_skin_02_runed_04 = {
	matching_item_key = "dr_crossbow",
	item_type = "weapon_skin",
	can_wield = { "dr_ironbreaker", "dr_ranger" },
	slot_type = "weapon_skin",
	rarity = "unique",
	information_text = "information_weapon_skin",
	hud_icon = "weapon_generic_icon_staff_3",
	template = "crossbow_template_1",
}

ItemMasterList.we_longbow_skin_05_runed_04 = {
	matching_item_key = "we_longbow",
	item_type = "weapon_skin",
	can_wield = { "we_shade", "we_maidenguard", "we_waywatcher" },
	slot_type = "weapon_skin",
	rarity = "unique",
	information_text = "information_weapon_skin",
	hud_icon = "weapon_generic_icon_staff_3",
	template = "longbow_template_1",
}

ItemMasterList.es_blunderbuss_skin_04_runed_04 = {
	matching_item_key = "es_blunderbuss",
	item_type = "weapon_skin",
	can_wield = { "es_huntsman", "es_knight", "es_mercenary" },
	slot_type = "weapon_skin",
	rarity = "unique",
	information_text = "information_weapon_skin",
	hud_icon = "weapon_generic_icon_staff_3",
	template = "blunderbuss_template_1",
}

ItemMasterList.es_1h_flail_skin_05_runed_04 = {
	matching_item_key = "es_1h_flail",
	item_type = "weapon_skin",
	can_wield = { "wh_zealot", "wh_captain", "wh_bountyhunter" },
	slot_type = "weapon_skin",
	rarity = "unique",
	information_text = "information_weapon_skin",
	hud_icon = "weapon_generic_icon_mace",
	template = "one_handed_flail_template_1",
}

ItemMasterList.bw_dagger_skin_05_runed_04 = {
	matching_item_key = "bw_dagger",
	item_type = "weapon_skin",
	can_wield = { "bw_scholar", "bw_adept", "bw_unchained" },
	slot_type = "weapon_skin",
	rarity = "unique",
	information_text = "information_weapon_skin",
	hud_icon = "weapon_generic_icon_daggers",
	template = "one_handed_daggers_template_1",
}


ItemMasterList.frame_skulls_2026 = {
	display_name = "frame_skulls_2026_name",
	description = "frame_skulls_2026_description",
	inventory_icon = "icon_portrait_frame_skulls_2026",
	hud_icon = "unit_frame_02",
	item_type = "frame",
	temporary_template = "frame_skulls_2026",
	can_wield = CanWieldAllItemTemplates,
	slot_type = "frame",
	information_text = "information_text_frame",
	rarity = "promo",


	events = {"skulls", "dwarf_fest"},
	display_unit = "units/weapons/weapon_display/display_portrait_frame"
}