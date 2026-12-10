ItemMasterList = ItemMasterList or Script.new_map(4096)



ItemMasterList.lamp_oil = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_oil_jug_01/wpn_oil_jug_01",
	temporary_template = "lamp_oil",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_cannon_ball_01 = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_cannon_ball_01/wpn_cannon_ball_01",
	temporary_template = "cannon_ball",
	slot_type = "healthkit", 
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}
ItemMasterList.wpn_trail_cog = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_trail_cog_02/wpn_trail_cog_02",
	temporary_template = "trail_cog",
	slot_type = "healthkit", 
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}
ItemMasterList.healthkit_first_aid_kit_01 = {
	item_type = "healthkit",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_first_aid_kit_02/wpn_first_aid_kit_02",
	temporary_template = "first_aid_kit_02",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_heal_01",
	gamepad_hud_icon = "hud_icon_heal_01",
	description = "description_healthkit_first_aid_kit_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_grimoire_01 = {
	item_type = "potion",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_grimoire_01/wpn_grimoire_01",
	temporary_template = "wpn_grimoire_01",
	slot_type = "potion",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_grimoire",
	gamepad_hud_icon = "hud_icon_grimoire",
	description = "description_wpn_grimoire_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_side_objective_tome_01 = {
	item_type = "healthkit",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_side_objective_tome/wpn_side_objective_tome_01",
	temporary_template = "wpn_side_objective_tome_01",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_tome",
	gamepad_hud_icon = "hud_icon_tome",
	description = "description_wpn_side_objective_tome_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.potion_healing_draught_01 = {
	item_type = "healthkit",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_potion_01/wpn_potion_healing_01",
	temporary_template = "healing_draught",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_heal_02",
	gamepad_hud_icon = "hud_icon_heal_02",
	description = "description_potion_healing_draught_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.grenade_frag_01 = {
	item_type = "grenade",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1",
	right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_01_t1",
	temporary_template = "frag_grenade_t1",
	slot_type = "grenade",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_bomb",
	gamepad_hud_icon = "hud_icon_bomb_01",
	description = "description_grenade_frag_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.grenade_frag_02 = {
	item_type = "grenade",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_lighter_01_t2",
	right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_01_t2",
	temporary_template = "frag_grenade_t2",
	slot_type = "grenade",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_bomb",
	gamepad_hud_icon = "hud_icon_bomb_01",
	description = "description_grenade_frag_02",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.grenade_fire_01 = {
	item_type = "grenade",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1",
	right_hand_unit = "units/weapons/player/wpn_emp_grenade_03_t1/wpn_emp_grenade_03_t1",
	temporary_template = "fire_grenade_t1",
	slot_type = "grenade",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_bomb_2",
	gamepad_hud_icon = "hud_icon_bomb_02",
	description = "description_grenade_fire_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.grenade_fire_02 = {
	item_type = "grenade",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_lighter_01_t2",
	right_hand_unit = "units/weapons/player/wpn_emp_grenade_03_t2/wpn_emp_grenade_03_t2",
	temporary_template = "fire_grenade_t2",
	slot_type = "grenade",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_bomb_2",
	gamepad_hud_icon = "hud_icon_bomb_02",
	description = "description_grenade_fire_02",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.grenade_engineer = {
	item_type = "grenade",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1",
	right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_01_t1",
	temporary_template = "engineer_grenade_t1",
	slot_type = "grenade",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_bomb_engineer",
	gamepad_hud_icon = "hud_icon_bomb_engineer",
	description = "description_grenade_frag_01",	
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.grain_sack = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_sacks/wpn_sacks_01",
	temporary_template = "sack",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.door_stick = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	right_hand_unit = "units/gameplay/timed_door_base_02/wpn_timed_door_stick",
	temporary_template = "door_stick",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.explosive_barrel = {
	item_type = "explosive_inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_explosive_barrel_01",
	temporary_template = "explosive_barrel",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.explosive_barrel_objective = {
	item_type = "explosive_inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_gun_powder_barrel_01",
	temporary_template = "explosive_barrel_objective",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.beer_barrel = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_explosive_barrel_01",
	temporary_template = "explosive_barrel_objective",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.magic_barrel = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/pup_magic_barrel/wpn_magic_barrel_01",
	temporary_template = "magic_barrel",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wizards_barrel = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/pup_wizards_barrel_01/wpn_wizards_barrel_01",
	temporary_template = "wizards_barrel",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.whale_oil_barrel = {
	item_type = "explosive_inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/pup_whale_oil_barrel/wpn_whale_oil_barrel_01",
	temporary_template = "whale_oil_barrel",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.dwarf_explosive_barrel = {
	item_type = "explosive_inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_dwarf_barrel_01/wpn_dwarf_barrel_01",
	temporary_template = "dwarf_explosive_barrel",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.dwarf_beer_barrel = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_dwarf_barrel_02/wpn_dwarf_barrel_02",
	temporary_template = "dwarf_beer_barrel",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_gargoyle_head = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_gargoyle_head/wpn_gargoyle_head",
	temporary_template = "gargoyle_head",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_waystone_piece = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/pup_waystone_piece_01/wpn_waystone_piece_01",
	temporary_template = "waystone_piece",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_magic_crystal = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_magic_crystal/wpn_magic_crystal",
	temporary_template = "magic_crystal",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.wpn_shadow_gargoyle_head = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_shadow_gargoyle_head/wpn_shadow_gargoyle_head",
	temporary_template = "shadow_gargoyle_head",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.torch = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	right_hand_unit = "units/weapons/player/wpn_torch/wpn_torch",
	temporary_template = "torch",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.mutator_torch = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	right_hand_unit = "units/weapons/player/wpn_torch/wpn_torch",
	temporary_template = "mutator_torch",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.shadow_torch = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	right_hand_unit = "units/weapons/player/wpn_shadow_torch/wpn_shadow_torch",
	temporary_template = "shadow_torch",
	slot_type = "healthkit",
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.packmaster_claw = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	right_hand_unit = "units/weapons/player/wpn_packmaster_claw/wpn_packmaster_claw",
	temporary_template = "packmaster_claw",
	slot_type = "slot_packmaster_claw",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.potion_damage_boost_01 = {
	item_type = "potion",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_potion_01/wpn_potion_strenght_01",
	temporary_template = "damage_boost_potion",
	slot_type = "potion",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_potion_strength",
	gamepad_hud_icon = "hud_icon_potion_strength",
	description = "description_potion_damage_boost_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.potion_speed_boost_01 = {
	item_type = "potion",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_potion_01/wpn_potion_speed_01",
	temporary_template = "speed_boost_potion",
	slot_type = "potion",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_potion_speed",
	gamepad_hud_icon = "hud_icon_potion_speed",
	description = "description_potion_speed_boost_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.potion_cooldown_reduction_01 = {
	item_type = "potion",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/weapons/player/wpn_potion_01/wpn_potion_extra_01",
	temporary_template = "cooldown_reduction_potion",
	slot_type = "potion",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_potion_cooldown_reduction",
	gamepad_hud_icon = "hud_icon_potion_cooldown_reduction",
	description = "description_potion_cooldown_reduction_01",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.shadow_flare = {
	item_type = "grenade",
	can_wield = CanWieldAllItemTemplates,
	right_hand_unit = "units/weapons/player/wpn_shadow_flare/wpn_shadow_flare",
	left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_lighter_01_t2",
	temporary_template = "shadow_flare",
	slot_type = "grenade",
	inventory_icon = "icons_placeholder",
	hud_icon = "hud_inventory_icon_bomb",
	gamepad_hud_icon = "hud_icon_bomb_01",
	description = "description_shadow_flare",
	rarity = "plentiful",
	is_local = true,
}



ItemMasterList.bardin_ranger_career_skill_weapon = {
	can_wield = {},
	right_hand_unit = "units/weapons/player/wpn_emp_grenade_02_t2/wpn_emp_grenade_02_t2",
	template = "bardin_ranger_career_skill_weapon",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.kerillian_waywatcher_career_skill_weapon = {
	can_wield = {},
	slot_to_use = "slot_ranged",
	valid_templates_to_replace = {
		shortbow_template_1 = true,
		longbow_template_1 = true,
		shortbow_hagbane_template_1 = true,
		we_deus_01_template_1 = true,
	},
	item_units_to_replace = {
		left_hand_unit = true,
		right_hand_unit = true,
		material_settings_name = true,
	},
	default_item_to_replace = "we_longbow",
	template = "kerillian_waywatcher_career_skill_weapon",
	left_hand_unit = "units/weapons/player/wpn_we_bow_01_t1/wpn_we_bow_01_t1",
	ammo_unit = "units/weapons/player/wpn_we_quiver_t1/wpn_we_tripple_arrow_t1",
	ammo_unit_3p = "units/weapons/player/wpn_we_quiver_t1/wpn_we_tripple_arrow_t1_3p",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.kerillian_waywatcher_career_skill_weapon_piercing_shot = {
	can_wield = {},
	slot_to_use = "slot_ranged",
	valid_templates_to_replace = {
		shortbow_template_1 = true,
		longbow_template_1 = true,
		shortbow_hagbane_template_1 = true,
		we_deus_01_template_1 = true,
	},
	item_units_to_replace = {
		left_hand_unit = true,
		right_hand_unit = true,
		material_settings_name = true,
	},
	default_item_to_replace = "we_longbow",
	left_hand_unit = "units/weapons/player/wpn_we_bow_01_t1/wpn_we_bow_01_t1",
	ammo_unit = "units/weapons/player/wpn_we_quiver_t1/wpn_we_arrow_t1",
	ammo_unit_3p = "units/weapons/player/wpn_we_quiver_t1/wpn_we_arrow_t1_3p",
	template = "kerillian_waywatcher_career_skill_weapon_piercing_shot",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.sienna_scholar_career_skill_weapon = {
	can_wield = {},
	left_hand_unit = "units/weapons/player/wpn_invisible_weapon",
	template = "sienna_scholar_career_skill_weapon",
	ammo_unit = "units/weapons/player/wpn_burning_head/wpn_burning_head",
	ammo_unit_3p = "units/weapons/player/wpn_burning_head/wpn_burning_head_3p",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.victor_bountyhunter_career_skill_weapon = {
	can_wield = {},
	left_hand_unit = "units/weapons/player/wpn_emp_shotgun/wpn_emp_shotgun",
	template = "victor_bountyhunter_career_skill_weapon",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.training_dummy_bob = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/gameplay/training_dummy/wpn_training_dummy",
	temporary_template = "training_dummy_bob",
	slot_type = "healthkit", 
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}

ItemMasterList.training_dummy_armored_bob = {
	item_type = "inventory_item",
	can_wield = CanWieldAllItemTemplates,
	left_hand_unit = "units/gameplay/training_dummy/wpn_training_dummy_armored",
	temporary_template = "training_dummy_armored_bob",
	slot_type = "healthkit", 
	inventory_icon = "icons_placeholder",
	hud_icon = "consumables_icon_defence",
	gamepad_hud_icon = "consumables_icon_defence",
	rarity = "plentiful",
	is_local = true,
}































































































