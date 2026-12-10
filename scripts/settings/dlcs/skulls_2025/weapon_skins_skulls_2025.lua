local skins = {
	{
		name = "dw_dual_axe_skin_06_runed_04",
		data = {
			inventory_icon = "icon_dw_dual_axe_skin_06_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_dual_axes",
			display_name = "dw_dual_axe_skin_06_runed_04_name",
			description = "dw_dual_axe_skin_06_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_dw_axe_03_t2/wpn_dw_axe_03_t2_runed_01",
			left_hand_unit = "units/weapons/player/wpn_dw_axe_03_t2/wpn_dw_axe_03_t2_runed_01",
			template = "dual_wield_axes_template_1",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "we_spear_skin_03_runed_04",
		data = {
			inventory_icon = "icon_we_spear_skin_03_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_2h_spears_wood_elf",
			display_name = "we_spear_skin_03_runed_04_name",
			description = "we_spear_skin_03_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_we_spear_03/wpn_we_spear_03_runed_01",
			template = "two_handed_spears_elf_template_1",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "es_halberd_skin_04_runed_04",
		data = {
			inventory_icon = "icon_es_halberd_skin_04_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_2h_halberds",
			display_name = "es_halberd_skin_04_runed_04_name",
			description = "es_halberd_skin_04_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_wh_halberd_04/wpn_wh_halberd_04_runed_01",
			template = "two_handed_halberds_template_1",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "bw_flamethrower_staff_skin_02_runed_04",
		data = {
			inventory_icon = "icon_bw_flamethrower_staff_skin_02_runed_04",
			hud_icon = "weapon_generic_icon_staff_3",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_staff",
			display_name = "bw_flamethrower_staff_skin_02_runed_04_name",
			description = "bw_flamethrower_staff_skin_02_runed_04_description",
			right_hand_unit = "units/weapons/player/wpn_brw_flame_staff_02/wpn_brw_flame_staff_02_runed_01",
			left_hand_unit = "units/weapons/player/wpn_fireball/wpn_fireball",
			template = "staff_flamethrower_template",
			material_settings_name = "deep_crimson",
		},
	},
	{
		name = "wh_repeating_crossbow_skin_03_runed_04",
		data = {
			inventory_icon = "icon_wh_repeating_crossbow_skin_03_runed_04",
			hud_icon = "weapon_generic_icon_fencing_sword",
			rarity = "unique",
			display_unit = "units/weapons/weapon_display/display_1h_crossbow",
			display_name = "wh_repeating_crossbow_skin_03_runed_04_name",
			description = "wh_repeating_crossbow_skin_03_runed_04_description",
			left_hand_unit = "units/weapons/player/wpn_wh_repeater_crossbow_t3/wpn_wh_repeater_crossbow_t3_runed_01",
			ammo_unit = "units/weapons/player/wpn_crossbow_quiver/wpn_crossbow_bolt_pile",
			ammo_unit_3p = "units/weapons/player/wpn_crossbow_quiver/wpn_crossbow_bolt_3p",
			template = "repeating_crossbow_template_1",
			material_settings_name = "deep_crimson",
		},
	},
}
local skin_combinations = {
	dr_dual_wield_axes_skins = {
		unique = {
			"dw_dual_axe_skin_06_runed_04",
		},
	},
	we_spear_skins = {
		unique = {
			"we_spear_skin_03_runed_04",
		},
	},
	es_halberd_skins = {
		unique = {
			"es_halberd_skin_04_runed_04",
		},
	},
	bw_skullstaff_flamethrower_skins = {
		unique = {
			"bw_flamethrower_staff_skin_02_runed_04",
		},
	},
	wh_crossbow_repeater_skins = {
		unique = {
			"wh_repeating_crossbow_skin_03_runed_04",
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