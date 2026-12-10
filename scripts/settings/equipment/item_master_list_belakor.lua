require("scripts/settings/dlcs/morris/tweak_data/buff_tweak_data")

local item_master_list = {
	
	belakor_crystal = {
		item_type = "inventory_item",
		can_wield = CanWieldAllItemTemplates,
		left_hand_unit = "units/weapons/player/wpn_belakor_crystal/wpn_belakor_crystal",
		temporary_template = "belakor_crystal",
		slot_type = "healthkit",
		inventory_icon = "icons_placeholder",
		hud_icon = "consumables_icon_defence",
		gamepad_hud_icon = "consumables_icon_defence",
		rarity = "plentiful",
		is_local = true,
	},

	frame_deus_portrait_belakor = {
		display_name = "frame_deus_portrait_belakor_name",
		description = "frame_deus_portrait_belakor_description",
		inventory_icon = "deus_icon_portrait_belakor",
		hud_icon = "unit_frame_02",
		item_type = "frame",
		temporary_template = "frame_deus_portrait_belakor", 
		can_wield = CanWieldAllItemTemplates,
	
		slot_type = "frame",
		information_text = "information_text_frame",
		rarity = "promo",
	}
}

table.merge(ItemMasterList, item_master_list)
