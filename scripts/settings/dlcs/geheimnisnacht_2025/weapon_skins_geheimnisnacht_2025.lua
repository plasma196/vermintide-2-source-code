local skins = {
	{
		name = "dw_2h_pick_skin_04_runed_03",
		data = {
			inventory_icon = "icon_dw_2h_pick_skin_04_runed_03",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_2h_picks",
			display_name = "dw_2h_pick_skin_04_runed_03_name",
			description = "dw_2h_pick_skin_04_runed_03_description",
			right_hand_unit = "units/weapons/player/wpn_dw_pick_01_t4/wpn_dw_pick_01_t4_runed_01",
			template = "two_handed_picks_template_1",
			material_settings_name = "golden_glow",
		},
	},
	{
		name = "we_2h_sword_skin_06_runed_03",
		data = {
			inventory_icon = "icon_we_2h_sword_skin_06_runed_03",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_2h_swords_wood_elf",
			display_name = "we_2h_sword_skin_06_runed_03_name",
			description = "we_2h_sword_skin_06_runed_03_description",
			right_hand_unit = "units/weapons/player/wpn_we_2h_sword_03_t2/wpn_we_2h_sword_03_t2_runed_01",
			template = "two_handed_swords_wood_elf_template",
			material_settings_name = "golden_glow",
		},
	},
	{
		name = "es_1h_sword_skin_02_runed_03",
		data = {
			inventory_icon = "icon_es_1h_sword_skin_02_runed_03",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_1h_swords",
			display_name = "es_1h_sword_skin_02_runed_03_name",
			description = "es_1h_sword_skin_02_runed_03_description",
			right_hand_unit = "units/weapons/player/wpn_emp_sword_02_t2/wpn_emp_sword_02_t2_runed_01",
			template = "one_handed_swords_template_1",
			material_settings_name = "golden_glow",
		},
	},
	{
		name = "bw_conflagration_staff_skin_02_runed_03",
		data = {
			inventory_icon = "icon_bw_conflagration_staff_skin_02_runed_03",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_staff",
			display_name = "bw_conflagration_staff_skin_02_runed_03_name",
			description = "bw_conflagration_staff_skin_02_runed_03_description",
			left_hand_unit = "units/weapons/player/wpn_fireball/wpn_fireball",
			right_hand_unit = "units/weapons/player/wpn_brw_staff_04/wpn_brw_staff_04_runed_01",
			template = "staff_fireball_geiser_template_1",
			material_settings_name = "golden_glow",
		},
	},
	{
		name = "wh_1h_axe_skin_04_runed_03",
		data = {
			inventory_icon = "icon_wh_1h_axe_skin_04_runed_03",
			hud_icon = "weapon_generic_icon_axe1h",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_1h_axes",
			display_name = "wh_1h_axe_skin_04_runed_03_name",
			description = "wh_1h_axe_skin_04_runed_03_description",
			right_hand_unit = "units/weapons/player/wpn_axe_03_t2/wpn_axe_03_t2_runed_01",
			template = "one_hand_axe_template_1",
			material_settings_name = "golden_glow",
		},
	},
}
local skin_combinations = {
	dr_2h_pick_skins = {
		unique = {
			"dw_2h_pick_skin_04_runed_03",
		},
	},
	we_2h_sword_skins = {
		unique = {
			"we_2h_sword_skin_06_runed_03",
		},
	},
	es_1h_sword_skins = {
		unique = {
			"es_1h_sword_skin_02_runed_03",
		},
	},
	bw_skullstaff_geiser_skins = {
		unique = {
			"bw_conflagration_staff_skin_02_runed_03",
		},
	},
	wh_1h_axe_skins = {
		unique = {
			"wh_1h_axe_skin_04_runed_03",
		},
	},
}

























for _, skin in ipairs(skins) do
	WeaponSkins.skins[skin.name] = skin.data
end

for weapon_name, skin_data in pairs(skin_combinations) do
	if not WeaponSkins.skin_combinations[weapon_name] then
		WeaponSkins.skin_combinations[weapon_name] = {}
	end
	for weapon_rarity, skin_names in pairs(skin_data) do
		if not WeaponSkins.skin_combinations[weapon_name][weapon_rarity] then
			WeaponSkins.skin_combinations[weapon_name][weapon_rarity] = {}
		end
		for _, skin_name in ipairs(skin_names) do
			WeaponSkins.skin_combinations[weapon_name][weapon_rarity][#WeaponSkins.skin_combinations[weapon_name][weapon_rarity] + 1] = skin_name
		end
	end
end