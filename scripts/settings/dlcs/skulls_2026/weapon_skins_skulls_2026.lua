local skins = {
	{
		name = "dw_crossbow_skin_02_runed_04",
		data = {
			inventory_icon = "icon_dw_crossbow_skin_02_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_1h_crossbow",
			display_name = "dw_crossbow_skin_02_runed_04_name",
			description = "dw_crossbow_skin_02_runed_04_description",
			left_hand_unit = "units/weapons/player/wpn_dw_xbow_01_t2/wpn_dw_xbow_01_t2_runed_01",
			ammo_unit = "units/weapons/player/wpn_crossbow_quiver/wpn_crossbow_bolt",
			template = "crossbow_template_1",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "we_longbow_skin_05_runed_04",
		data = {
			inventory_icon = "icon_we_longbow_skin_05_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_bow",
			display_name = "we_longbow_skin_05_runed_04_name",
			description = "we_longbow_skin_05_runed_04_description",
			left_hand_unit = "units/weapons/player/wpn_we_bow_03_t1/wpn_we_bow_03_t1_runed_01",
			ammo_unit = "units/weapons/player/wpn_we_quiver_t1/wpn_we_arrow_t1",
			template = "longbow_template_1",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "es_blunderbuss_skin_04_runed_04",
		data = {
			inventory_icon = "icon_es_blunderbuss_skin_04_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_blunderbusses",
			display_name = "es_blunderbuss_skin_04_runed_04_name",
			description = "es_blunderbuss_skin_04_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_empire_blunderbuss_t2/wpn_empire_blunderbuss_t2_runed_01",
			template = "blunderbuss_template_1",
			action_anim_overrides = {
				animation_variation_id = 0,
			},
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "es_1h_flail_skin_05_runed_04",
		data = {
			inventory_icon = "icon_es_1h_flail_skin_05_runed_04",
			hud_icon = "weapon_generic_icon_mace",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_1h_flail",
			display_name = "es_1h_flail_skin_05_runed_04_name",
			description = "es_1h_flail_skin_05_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_emp_flail_05_t1/wpn_emp_flail_05_t1_runed_01",
			template = "one_handed_flail_template_1",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "bw_dagger_skin_05_runed_04",
		data = {
			inventory_icon = "icon_bw_dagger_skin_05_runed_04",
			hud_icon = "weapon_generic_icon_daggers",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_1h_dagger_wizard",
			display_name = "bw_dagger_skin_05_runed_04_name",
			description = "bw_dagger_skin_05_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_brw_dagger_05/wpn_brw_dagger_05_runed_01",
			template = "one_handed_daggers_template_1",
			material_settings_name = "deep_crimson",
		},
	},
}

local skin_combinations = {
	dr_crossbow_skins = {
		unique = {
			"dw_crossbow_skin_02_runed_04",
		},
	},
	we_longbow_skins = {
		unique = {
			"we_longbow_skin_05_runed_04",
		},
	},
	es_blunderbuss_skins = {
		unique = {
			"es_blunderbuss_skin_04_runed_04",
		},
	},
	es_1h_flail_skins = {
		unique = {
			"es_1h_flail_skin_05_runed_04",
		},
	},
	bw_dagger_skins = {
		unique = {
			"bw_dagger_skin_05_runed_04",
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