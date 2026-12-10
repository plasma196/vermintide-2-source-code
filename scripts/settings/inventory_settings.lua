
ItemType = {
	MELEE = "melee",
	RANGED = "ranged",
	HAT = "hat",
	NECKLACE = "necklace",
	RING = "ring",
	TRINKET = "trinket",
	LOOT_CHEST = "loot_chest",
	SKIN = "skin",
	FRAME = "frame",
	POSE = "weapon_pose", 
}

InventorySettings = {
	slots = {
		{ name= "slot_melee", 				category= "weapon", 			wield_input= "wield_1", 	type= ItemType.MELEE,	 	slot_index = 1, ui_slot_index = 1, hud_index = 1, stored_in_backend = true },
		{ name= "slot_ranged", 				category= "weapon", 			wield_input= "wield_2", 	type= ItemType.RANGED,		slot_index = 2, ui_slot_index = 2, hud_index = 2, stored_in_backend = true },
		{ name= "slot_necklace", 			category= "attachment",  		wield_input= nil,			type= ItemType.NECKLACE, 	slot_index = 3, ui_slot_index = 3, unequippable = true, stored_in_backend = true },
		{ name= "slot_ring", 				category= "attachment",  		wield_input= nil,			type= ItemType.RING, 		slot_index = 4, ui_slot_index = 4, unequippable = true, stored_in_backend = true },
		{ name= "slot_trinket_1", 			category= "attachment", 		wield_input= nil,			type= ItemType.TRINKET, 	slot_index = 5, ui_slot_index = 5, unequippable = true, stored_in_backend = true },
		{ name= "slot_hat", 				category= "attachment", 		wield_input= nil,			type= ItemType.HAT, 		slot_index = 6, cosmetic_index = 1, stored_in_backend = true },
		{ name= "slot_skin", 				category= "cosmetic", 			wield_input= nil,			type= ItemType.SKIN, 		slot_index = 8, cosmetic_index = 2, stored_in_backend = true },
		{ name= "slot_frame", 				category= "cosmetic", 			wield_input= nil,			type= ItemType.FRAME, 		slot_index = 9, cosmetic_index = 3, stored_in_backend = true },
		{ name= "slot_pose", 				category= "cosmetic", 			wield_input= nil,			type= ItemType.POSE, 		slot_index = 10, cosmetic_index = 4, layout_name = "pose_selection", stored_in_backend = true }, 

		{ name= "slot_healthkit", 			category= "weapon", 			wield_input= "wield_3",		type= nil,		 	inventory_button_index= nil,	drop_reasons = {death=true}, hud_index = 3, console_hud_index = 2, stored_in_backend = false},
		{ name= "slot_potion", 				category= "weapon", 			wield_input= "wield_4",		type= nil,		 	inventory_button_index= nil,	drop_reasons = {death=true}, hud_index = 4, console_hud_index = 4, wield_input_alt = "wield_4_alt", stored_in_backend = false },
		{ name= "slot_grenade", 			category= "weapon",				wield_input= "wield_5",		type= nil,		 	inventory_button_index= nil,	drop_reasons = {death=true}, hud_index = 5, console_hud_index = 3, stored_in_backend = false},
		{ name= "slot_packmaster_claw",		category= "enemy_weapon",	 	wield_input= nil,			type= nil,		 	inventory_button_index= nil,	drop_reasons = {death=true}, stored_in_backend = false },
		{ name= "slot_level_event",			category= "level_event", 		wield_input= nil,			type= nil,		 	inventory_button_index= nil,	drop_reasons = {death=true, knocked_down=true, grabbed_by_pack_master=true, grabbed_by_tentacle=true, grabbed_by_chaos_spawn = true, grabbed_by_corruptor = true, pounced_down=true, career_ability=true}, stored_in_backend = false },
		{ name= "slot_career_skill_weapon",	category= "career_skill_weapon",wield_input= nil,			type= nil,																		hud_index = 6, stored_in_backend = false }
	},
}

InventorySettings.customize_default_slot_types_allowed = {
	versus = {
		melee = true,
		ranged = true,
	},
	default = {},
}

InventorySettings.loadouts = {
	{   loadout_type = "default",   loadout_index = 1, },
    {   loadout_type = "default",   loadout_index = 2, },

    {   loadout_type = "custom",    loadout_index = 1, loadout_icon = "loadout_icon_1" },
    {   loadout_type = "custom",    loadout_index = 2, loadout_icon = "loadout_icon_2" },
    {   loadout_type = "custom",    loadout_index = 3, loadout_icon = "loadout_icon_3" },
	{   loadout_type = "custom",    loadout_index = 4, loadout_icon = "loadout_icon_4" },
    {   loadout_type = "custom",    loadout_index = 5, loadout_icon = "loadout_icon_5" },
    {   loadout_type = "custom",    loadout_index = 6, loadout_icon = "loadout_icon_6" },
}

local max_num_custom_loadouts = 0
for _, loadout_data in ipairs( InventorySettings.loadouts ) do
	if loadout_data.loadout_type == "custom" then
		max_num_custom_loadouts = max_num_custom_loadouts + 1
	end
end
InventorySettings.MAX_NUM_CUSTOM_LOADOUTS = max_num_custom_loadouts

InventorySettings.default_loadout_allowed_game_modes = {
	versus = true,

}

InventorySettings.save_local_loadout_selection = {
	inn_vs = true,
	versus = true
}

InventorySettings.inventory_loadout_access_supported_game_modes = {
	inn = true,
	inn_vs = true,
	inn_deus = true,
}

InventorySettings.bot_loadout_allowed_game_modes = {
	inn = true,
	adventure = true,
	inn_deus = true,
	deus = true,
	map_deus = true,
	weave = true,
}

InventorySettings.bot_loadout_allowed_mechanisms = {
	adventure = true,
	deus = true,
}

InventorySettings.weapon_slots = {}
InventorySettings.enemy_weapon_slots = {}
InventorySettings.attachment_slots = {}
InventorySettings.career_skill_weapon_slots = {}

for index, slot in ipairs(InventorySettings.slots) do
	if slot.category == "enemy_weapon" then
		InventorySettings.enemy_weapon_slots[#InventorySettings.enemy_weapon_slots +1] = slot
	elseif slot.category == "weapon" then
		InventorySettings.weapon_slots[#InventorySettings.weapon_slots +1] = slot
	elseif slot.category == "attachment" then
		InventorySettings.attachment_slots[#InventorySettings.attachment_slots +1] = slot
	elseif slot.category == "career_skill_weapon" then
		InventorySettings.career_skill_weapon_slots[#InventorySettings.career_skill_weapon_slots +1] = slot
	end
end

InventorySettings.slots_by_name = {}
for index, slot in ipairs(InventorySettings.slots) do
	InventorySettings.slots_by_name[slot.name] = slot
end


InventorySettings.slot_names_by_type = {}
for index, slot in ipairs(InventorySettings.slots) do
	if slot.type then
		if not InventorySettings.slot_names_by_type[slot.type] then
			InventorySettings.slot_names_by_type[slot.type] = {}
		end
		local slot_names_table = InventorySettings.slot_names_by_type[slot.type]
		slot_names_table[#slot_names_table + 1] = slot.name
	end
end

InventorySettings.slots_by_wield_input = {}

for index, slot in ipairs(InventorySettings.slots) do
	if slot.wield_input then
		local index_string = string.sub(slot.wield_input, 7)
		local index = tonumber(index_string)
		
		slot.wield_index = index
		InventorySettings.slots_by_wield_input[index] = slot

	end
end

InventorySettings.slots_by_inventory_button_index = {}
for index, slot in ipairs(InventorySettings.slots) do
	if slot.inventory_button_index then
		InventorySettings.slots_by_inventory_button_index[slot.inventory_button_index] = slot
	end	
end

InventorySettings.slots_by_ui_slot_index = {}
for index, slot in ipairs(InventorySettings.slots) do
	if slot.ui_slot_index then
		InventorySettings.slots_by_ui_slot_index[slot.ui_slot_index] = slot
	end	
end

InventorySettings.slots_by_cosmetic_index = {}
for index, slot in ipairs(InventorySettings.slots) do
	if slot.cosmetic_index then
		InventorySettings.slots_by_cosmetic_index[slot.cosmetic_index] = slot
	end	
end

InventorySettings.slots_by_slot_index = {}
for index, slot in ipairs(InventorySettings.slots) do
	if slot.slot_index then
		InventorySettings.slots_by_slot_index[slot.slot_index] = slot
	end	
end

InventorySettings.slots_by_console_hud_index = {}
for index, slot in ipairs(InventorySettings.slots) do
	if slot.console_hud_index then
		InventorySettings.slots_by_console_hud_index[slot.console_hud_index] = slot
	end	
end

local equipment_slots = {
	default = {
		slot_melee = true,
		slot_ranged = true,
		slot_necklace = true,
		slot_ring = true,
		slot_trinket_1 = true,
	},
	deus = {
		slot_melee = true,
		slot_ranged = true,
	},
	
	versus = {
		slot_melee = true,
		slot_ranged = true,
	},
	
}

InventorySettings.equipment_slots = {} 
InventorySettings.equipment_slots_by_mechanism = {}
for mechanism, mechanism_equipment_slots in pairs( equipment_slots) do
	for index, slot in ipairs(InventorySettings.slots) do 
		InventorySettings.equipment_slots_by_mechanism[mechanism] = InventorySettings.equipment_slots_by_mechanism[mechanism] or {}
		local equipment_slots_by_mechanism = InventorySettings.equipment_slots_by_mechanism[mechanism]
		if mechanism_equipment_slots[ slot.name ] then
			equipment_slots_by_mechanism[ #equipment_slots_by_mechanism + 1 ] = slot
		end
	end
end

InventorySettings.equipment_slots = InventorySettings.equipment_slots_by_mechanism["default"]

local jewellery_slots = {
	slot_necklace = true,
	slot_ring = true,
	slot_trinket_1 = true,
}

InventorySettings.jewellery_slots = {}
for index, slot in ipairs(InventorySettings.slots) do
	if jewellery_slots[ slot.name ] then
		InventorySettings.jewellery_slots[ #InventorySettings.jewellery_slots + 1 ] = slot
	end
end

InventorySettings.item_types = {
	"bw_1h_sword",
	"bw_flame_sword",
	"bw_morningstar",
	"bw_staff_beam",
	"bw_staff_firball",
	"bw_staff_geiser",
	"bw_staff_spear",
	"dr_1h_axe_shield",
	"dr_1h_axes",
	"dr_1h_hammer ",
	"dr_1h_hammer_shield",
	"dr_2h_axes",
	"dr_2h_picks",
	"dr_2h_hammer",
	"dr_crossbow",
	"dr_drakefire_pistols",
	"dr_drakegun",
	"dr_grudgeraker",
	"dr_handgun",
	"es_1h_mace",
	"es_1h_mace_shield",
	"es_1h_sword",
	"es_1h_sword_shield",
	"es_2h_sword",
	"es_2h_war_hammer",
	"es_blunderbuss",
	"es_handgun",
	"es_repeating_handgun",
	"wh_1h_axes",
	"wh_1h_falchions",
	"wh_2h_sword",
	"wh_brace_of_pisols",
	"wh_crossbow",
	"wh_fencing_sword",
	"wh_repeating_pistol",
	"wh_repeating_crossbow",
	"ww_1h_sword ",
	"ww_2h_axe",
	"ww_dual_daggers",
	"ww_dual_swords",
	"ww_hagbane",
	"ww_longbow",
	"ww_shortbow",
	"ww_sword_and_dagger",
	"ww_trueflight",
}

InventorySettings.slots_per_affiliation = {
	heroes = {
		"slot_ranged",
		"slot_melee",
		"slot_hat",
		"slot_skin",
		"slot_necklace",
		"slot_trinket_1",
		"slot_ring",
		"slot_frame",
		"slot_pose" 
	},
	dark_pact = {
		"slot_melee",
		"slot_skin",
		"slot_frame",
	},
	spectators = {}
}

DLCUtils.require_list("inventory_settings")