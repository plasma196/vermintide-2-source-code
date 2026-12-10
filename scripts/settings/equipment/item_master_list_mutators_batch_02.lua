local item_master_list = {
	mutator_statue_01 = {
		item_type = "inventory_item",
		can_wield = CanWieldAllItemTemplates,
		left_hand_unit = "units/weapons/player/pup_mutator_statue_01/wpn_mutator_statue_01",
		temporary_template = "mutator_statue_01",
		slot_type = "healthkit",
		inventory_icon = "icons_placeholder",
		hud_icon = "consumables_icon_defence",
		gamepad_hud_icon = "consumables_icon_defence",
		rarity = "plentiful",
		is_local = true,
	}
}

table.merge_recursive(ItemMasterList, item_master_list)